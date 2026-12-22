# Project review

## Findings

### Save behavior

#### Options

##### Labels

###### Follow-up

A soft
break stays inline. A hard break follows.\
**Bold**, *italic*, ~~removed~~ and *an **important** change*. Check `handleSyncBlur` -- "as written".

1. Edit a label and paste two rows.
   - Confirm each new option keeps its position and wraps under the text when the pane is narrow.
   - Click outside the field.
2. Reload and compare the options.

- [x] Review the change
- [ ] Check keyboard navigation

> Saving should happen once, even when the focus moves before a pending change has been committed.

```ts
function save(label: string) {
  return label.trim();
}
```

| Field | Before | After |
| :---- | -----: | ----: |
| Saves | 2 | 1 |

[Review](https://example.org/review), https://example.org/checks.
[Menu.tsx:12](/work/src/Menu.tsx:12) and [Menu.tsx#L20](src/Menu.tsx#L20).
