# Table Extras

A cheat table (`.CT` file) stores more than addresses. **Table
Extras** is the free-form notes area saved inside the table: usage
instructions, credits, version notes, warnings, or anything else the
next person opening the table should read first.

## Opening Table Extras

Click the **Table Extras** button at the bottom-right of the main
window. A text editor opens; whatever you type there is saved with
the table when you save it, and shown again when the table is loaded.

## What to put in it

- Which game or program version the table was made for.
- How to use each entry, especially ones that need a specific order
  or a value set before enabling.
- Known problems, for example entries that only work offline or that
  break after a game update.
- Credits for anyone whose work the table builds on.

## Good habits

- Keep it short and current. Outdated instructions cause more support
  questions than no instructions at all.
- Mention the Fork Engine version you tested with. Tables are
  compatible with Cheat Engine tables, but scripts can still depend on
  specific features; see the [Lua](Lua.md) page.
- If your table runs a Lua script on load, say so here. People like to
  know before they click yes.

Table Extras is plain text. It does not run code, change addresses,
or affect scanning in any way.

Back to [Home](Home.md).
