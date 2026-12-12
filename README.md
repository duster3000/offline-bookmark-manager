# Offline Bookmark Manager

This is a fully client-side-only private bookmark manager that you can run in your browser. No data is sent to a server. All the data is stored locally in an encrypted sqlite database.

On launch, create a new database or choose an existing database file. New databases and unencrypted database files prompt you to set a password, while encrypted files prompt you to unlock them. Unencrypted database files are encrypted when you set a password. Passwords must be at least 12 characters and are never saved, so a forgotten password cannot be recovered.

Use the **Database filename (including extension)** field to choose the name used by **Export Database**. The app filters database files by the extension in that field when opening a file. When you open a database, its filename is filled in as the export name. Browsers with the File System Access API, such as Chromium-based browsers, save changes back to the selected file automatically. Browsers without the API, such as Firefox, use a read-only file-input fallback; use **Export Database** to download an updated copy.

Use **Import Bookmarks** to import bookmarks from an HTML file.

Use **Export Bookmarks as HTML** to download a browser-compatible `bookmarks.html` file. Collections are exported as folders, and bookmarks without a collection are placed in an **Unsorted** folder.

Encryption uses AES-GCM with a key derived from the password using PBKDF2/SHA-256. It protects database files while they are stored, but not data while the app is unlocked. SQL.js and Bootstrap are included in `vendor/`, so the page does not need a network connection to load these libraries. Their licenses are in `vendor/licenses/`.