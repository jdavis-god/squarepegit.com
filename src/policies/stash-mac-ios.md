## Stash for Mac and iPhone

_Last updated: December 9, 2026_

Stash is a clipboard manager published by SquarePegIT. This policy covers Stash for macOS and Stash for iPhone, including the Stash keyboard, and explains what they do with your information. It is published at https://squarepegit.com/privacy/stash/. In short: **your clipboard stays on your devices and in your own private iCloud database. We don't collect it, see it, or sell it.**

### What Stash stores

**On your Mac,** Stash checks the clipboard for new copies while it's running and saves the text, rich text, links, images, colors and file references you copy. Along with each item it saves the name and icon of the app you copied from and your Mac's name, so you can tell items apart. For copied files, Stash saves the file's location and name, not the file itself (a single copied image file is saved as an image). History is kept in a local database in your user Library (`~/Library/Application Support`). You choose how long it's kept (Settings › General › Keep Items For: a day, week, month, year or forever); items you save to a shelf are always kept. The Mac App Store version keeps the same database inside its sandbox container (`~/Library/Containers/com.jdavis.stash`).

**On your iPhone,** Stash saves what's on the clipboard when you open the app (you can turn this off in Settings › Save clipboard when opening Stash), and anything you paste, drop or share into it. iOS asks before Stash reads the clipboard unless you allow it in iOS Settings. History is kept in a shared container on your iPhone (an App Group) so the Stash keyboard can show it. Stash for iPhone doesn't delete old items on its own; if you also use Stash on a Mac, the Mac's Keep History setting applies to your synced history.

### Passwords and private copies (Mac)

By default, Stash for Mac does **not** save copies that apps mark as confidential or temporary, such as passwords copied from a password manager, and it ignores everything copied from common password managers (including Keychain Access, Passwords, 1Password, Bitwarden, Keeper, LastPass, Dashlane, Proton Pass and KeePassXC). You can change these settings and add or remove ignored apps in Settings › Privacy. You can also pause saving at any time from the menu bar.

Stash for iPhone doesn't apply these filters: it saves whatever is on the clipboard when you open it, if that setting is on.

### iCloud sync

If you're signed in to iCloud, Stash syncs your history and shelves between your Mac and iPhone through your own private iCloud database, provided by Apple. Everything Stash stores, as described above, is synced, including source app names and device names. Only you can read it, and the developer has no access to it. Apple's handling of that data is covered by Apple's privacy policy. Apple also sends silent notifications to your devices to tell Stash when there are changes to sync.

Sync is on by default. You can turn it off on your Mac in Settings › General › iCloud sync (it takes effect when you restart Stash). Stash for iPhone syncs whenever iCloud is available to it.

### The Stash keyboard (iPhone)

The Stash keyboard asks for **Full Access**, because iOS requires it before a keyboard can read data shared with its app. Stash uses it only to read your clipboard history from the shared container and to copy images to the clipboard when you tap one. The keyboard:

- never records, saves or sends what you type, and contains no network code;
- only reads your history; it never adds to it;
- uses the text around the cursor, your contact names and your text replacements (supplied by iOS) only on your iPhone, to offer predictions and autocorrect. Words you choose to keep are added to iOS's on-device spelling dictionary.

iOS switches to its own keyboard in password fields, so the Stash keyboard never sees them. You can turn off Full Access or remove the keyboard at any time in iOS Settings › General › Keyboard.

### Link previews (Mac)

When you copy a web link, Stash for Mac can download that page's title and preview image to show in your history, just as a browser would. This request goes directly from your Mac to that website, and visiting a link this way can trigger one-time or tracking links. You can turn link previews off in Settings › Privacy. Stash for iPhone doesn't fetch link previews.

### Permissions

- **Clipboard access** (Mac): macOS asks before apps read the clipboard; Stash needs "Always Allow" to save your copies.
- **Accessibility** (Mac, optional): lets Stash paste the item you pick into the app you're using. Without it, Stash puts the item on the clipboard for you to paste.
- **Paste from Other Apps** (iPhone): iOS asks before Stash reads the clipboard; you can allow it permanently in iOS Settings › Apps › Stash.
- **Full Access** (Stash keyboard): see above.

You can turn any of these off at any time in System Settings › Privacy & Security on your Mac, or in iOS Settings.

Stash's history window can appear to others when you share your screen. You can hide it from screen sharing in Settings › Privacy.

### What we don't do

- No accounts with us, no analytics, no crash reporting, no tracking, no advertising.
- No servers of ours receive your clipboard or any personal information.
- We don't sell or share your information with anyone.

### Updates

Stash for iPhone, and Stash for Mac from the Mac App Store, are updated by the App Store. A copy of Stash for Mac installed directly checks a public update feed on GitHub once a day (you can turn automatic checks off in Settings). That check sends only what any web request sends (your IP address and Stash's version) and no personal information; GitHub's privacy policy applies to it. Stash doesn't send system information with update checks.

### Children

Stash isn't directed at children under 13 and doesn't knowingly collect information from them.

### Removing your data

- **Mac:** **Clear History…** in Settings › General removes every item that isn't on a shelf, on all your synced devices. You can also delete single items or shelves; when you delete a shelf, Stash asks whether to delete its items too or move them back to your history. Moving Stash to the Trash doesn't remove your history. To remove it, delete the `Stash.store` files and the `.Stash_SUPPORT` folder in `~/Library/Application Support` or, for the Mac App Store version, the `~/Library/Containers/com.jdavis.stash` folder.
- **iPhone:** delete single items or shelves from the app (deletions sync to your other devices). Deleting the Stash app also deletes the keyboard and the history stored on your iPhone.
- **iCloud:** to remove synced history, delete Stash's data from iCloud (Settings › [your name] › iCloud › Manage Storage › Stash on your iPhone, or System Settings › [your name] › iCloud › Manage on your Mac).

### Changes and contact

If this policy changes, the new version will be posted at https://squarepegit.com/privacy/stash/ with a new date. Questions: email **support@squarepegit.com**.
