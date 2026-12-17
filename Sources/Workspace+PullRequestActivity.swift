import BmuxSidebar
import Foundation

extension Workspace {
    func sidebarPullRequestsInDisplayOrder(orderedPanelIds: [UUID]) -> [SidebarPullRequestState] {
        let validPanelPullRequests = panelPullRequests.filter { panelId, state in
            if usesRemoteDirectoryProvenance, effectivePanelDirectory(panelId: panelId) == nil {
                return false
            }
            if sidebarMetadata.workContext(panelId: panelId).pullRequest?.source == .promptMention {
                return true
            }
            let scopedDirectory = currentDirectory.lowercased()
            let matchesScopedWorktree = scopedDirectory.contains("pr-\(state.number)")
                || scopedDirectory.contains("pull-\(state.number)")
            guard let pullRequestBranch = state.branch?.normalizedSidebarBranchName else {
                return true
            }
            if matchesScopedWorktree {
                return true
            }
            return reportedPanelGitBranch(panelId: panelId)?.branch.normalizedSidebarBranchName == pullRequestBranch
        }
        let live = SidebarBranchOrdering().orderedUniquePullRequests(
            orderedPanelIds: orderedPanelIds,
            panelPullRequests: validPanelPullRequests,
            fallbackPullRequest: nil
        )
        let liveByURL = Dictionary(live.map { ($0.url.absoluteString.lowercased(), $0) }, uniquingKeysWith: { first, _ in first })
        let activityURLs = Set(pullRequestActivity.map { $0.url.absoluteString.lowercased() })
        return pullRequestActivity.map { liveByURL[$0.url.absoluteString.lowercased()] ?? $0 }
            + live.filter { !activityURLs.contains($0.url.absoluteString.lowercased()) }
    }

    func sidebarPullRequestsInDisplayOrder() -> [SidebarPullRequestState] {
        sidebarPullRequestsInDisplayOrder(orderedPanelIds: sidebarOrderedPanelIds())
    }

    /// Merges observed PR mentions by their event time, so delayed evidence cannot reorder newer work.
    func recordPullRequestActivity(in message: String?, at timestamp: Date = Date()) {
        guard let message else { return }
        let pattern = #"(?i)https?://github\.com/([^/\s"'<>]+)/([^/\s"'<>]+)/pull/([0-9]+)|\b(?:PR|pull request|pull)\s*#?\s*([0-9]+)|\bgh\s+pr\s+(?:checkout|view|diff|review|merge|checks)\s+([0-9]+)"#
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return }
        let text = message as NSString
        let range = NSRange(location: 0, length: text.length)
        var changed = false
        for match in regex.matches(in: message, range: range) {
            let url: URL
            let number: Int
            if match.range(at: 3).location != NSNotFound,
               let parsedNumber = Int(text.substring(with: match.range(at: 3))),
               let parsedURL = URL(string: "https://github.com/\(text.substring(with: match.range(at: 1)))/\(text.substring(with: match.range(at: 2)))/pull/\(parsedNumber)") {
                number = parsedNumber
                url = parsedURL
            } else if let numberRange = [match.range(at: 4), match.range(at: 5)].first(where: { $0.location != NSNotFound }),
                      let parsedNumber = Int(text.substring(with: numberRange)) {
                let candidates = sidebarPullRequestsInDisplayOrder().filter { $0.number == parsedNumber }
                let urls = Set(candidates.map(\.url))
                guard urls.count == 1, let existingURL = urls.first else { continue }
                number = parsedNumber
                url = existingURL
            } else { continue }
            let key = url.absoluteString.lowercased()
            let existing = pullRequestActivity.first { $0.url.absoluteString.lowercased() == key }
                ?? sidebarPullRequestsInDisplayOrder().first { $0.url.absoluteString.lowercased() == key }
            let activityURL = existing?.url ?? url
            if let existingDate = pullRequestActivityDates[activityURL], existingDate > timestamp { continue }
            let state = existing ?? SidebarPullRequestState(number: number, label: "PR", url: activityURL, status: .open)
            pullRequestActivityDates[activityURL] = timestamp
            pullRequestActivity.removeAll { $0.url.absoluteString.lowercased() == key }
            let index = pullRequestActivity.firstIndex { (pullRequestActivityDates[$0.url] ?? .distantPast) <= timestamp }
                ?? pullRequestActivity.endIndex
            pullRequestActivity.insert(state, at: index)
            changed = true
        }
        if changed && !isReplayingPullRequestActivity { postWorkspaceDisplayMetadataDidChange() }
    }

    func replayPullRequestActivity(_ evidence: [(Date, String)]) {
        let previous = pullRequestActivity
        isReplayingPullRequestActivity = true
        for (date, message) in evidence { recordPullRequestActivity(in: message, at: date) }
        isReplayingPullRequestActivity = false
        if previous != pullRequestActivity {
            sidebarImmediateObservationChangeSubject.send(())
            postWorkspaceDisplayMetadataDidChange()
        }
    }

    func restorePullRequestActivity(_ entries: [SessionWorkspaceSnapshot.PullRequestActivity]) {
        pullRequestActivity = []
        pullRequestActivityDates = [:]
        replayPullRequestActivity(entries.reversed().map { ($0.lastMentionedAt, $0.url.absoluteString) })
        for entry in entries {
            guard let index = pullRequestActivity.firstIndex(where: { $0.url == entry.url }) else { continue }
            let current = pullRequestActivity[index]
            pullRequestActivity[index] = SidebarPullRequestState(
                number: current.number, title: entry.title, label: entry.label ?? current.label, url: current.url,
                ownerLogin: entry.ownerLogin, ownerURL: entry.ownerURL, ownerAvatarURL: entry.ownerAvatarURL,
                status: entry.status.flatMap(SidebarPullRequestStatus.init(rawValue:)) ?? .open,
                branch: entry.branch, isStale: true
            )
        }
    }

}
