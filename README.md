# Offline Bookmark Manager

Bookmark databases are encrypted when exported or saved to an opened file. On launch, choose a database file; the app asks you to set a password only if that file is unencrypted, while encrypted files prompt you to unlock them. Unencrypted database files are encrypted when you set a password. Passwords must be at least 12 characters and are never saved, so a forgotten password cannot be recovered.

Use the **Database filename (including extension)** field to choose the name used by **Export Database**. The app filters database files by the extension in that field when opening a file. When you open a database, its filename is filled in as the export name. Browsers without the File System Access API, such as Firefox, use the same extension filter in the file-input fallback. Changes are not saved back to the selected file automatically; use **Export Database** to download an updated copy.

Use **Export Bookmarks as HTML** to download a browser-compatible `bookmarks.html` file. Collections are exported as folders, and bookmarks without a collection are placed in an **Unsorted** folder.

Encryption uses AES-GCM with a key derived from the password using PBKDF2/SHA-256. It protects database files while they are stored, but not data while the app is unlocked. SQL.js and Bootstrap are included in `vendor/`, so the page does not need a network connection to load these libraries. Their licenses are in `vendor/licenses/`.