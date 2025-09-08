CREATE TABLE bookmarks (
    bookmark_id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    url TEXT NOT NULL UNIQUE,
    favicon_url TEXT
);

CREATE TABLE collections (
    collection_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE bookmark_collections (
    bookmark_id INTEGER NOT NULL,
    collection_id INTEGER NOT NULL,
    PRIMARY KEY (bookmark_id, collection_id),
    FOREIGN KEY (bookmark_id) REFERENCES bookmarks (bookmark_id) ON DELETE CASCADE,
    FOREIGN KEY (collection_id) REFERENCES collections (collection_id) ON DELETE CASCADE
);
