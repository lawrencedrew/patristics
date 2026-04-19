-- Orthodox Patristics Database
-- Schema for texts, authors, councils, and theological concepts
-- Designed for long-term reference and AI training data export

CREATE TABLE IF NOT EXISTS authors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    name_greek TEXT,
    name_latin TEXT,
    birth_year INTEGER,
    death_year INTEGER,
    era TEXT CHECK(era IN (
        'Apostolic',           -- c. 30-100 AD
        'Ante-Nicene',         -- c. 100-325 AD
        'Nicene',              -- c. 325-381 AD
        'Post-Nicene',         -- c. 381-451 AD
        'Later Byzantine',     -- c. 451-843 AD
        'Palamite',            -- c. 843-1453 AD
        'Post-Byzantine',      -- c. 1453-1800
        'Modern Orthodox'      -- c. 1800-present
    )),
    tradition TEXT CHECK(tradition IN (
        'Greek', 'Latin', 'Syriac', 'Coptic', 'Armenian',
        'Georgian', 'Slavonic', 'Romanian', 'Arabic'
    )),
    episcopal_see TEXT,
    feast_day TEXT,
    title TEXT,  -- e.g., 'the Theologian', 'Chrysostom', 'of Damascus'
    is_saint BOOLEAN DEFAULT 1,
    is_church_father BOOLEAN DEFAULT 1,
    biography TEXT,
    theological_significance TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS texts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    author_id INTEGER REFERENCES authors(id),
    title TEXT NOT NULL,
    title_original TEXT,
    original_language TEXT CHECK(original_language IN (
        'Greek', 'Latin', 'Syriac', 'Coptic', 'Armenian',
        'Georgian', 'Slavonic', 'Arabic', 'Church Slavonic'
    )),
    genre TEXT CHECK(genre IN (
        'Homily', 'Treatise', 'Letter', 'Commentary',
        'Catechetical', 'Liturgical', 'Hagiography',
        'Apologetic', 'Polemical', 'Ascetical', 'Mystical',
        'Canonical', 'Dogmatic', 'Exegetical', 'Hymn',
        'Prayer', 'Dialogue', 'History', 'Florilegium',
        'Creed', 'Anathema', 'Rule', 'Other'
    )),
    date_composed TEXT,
    date_composed_year INTEGER,
    summary TEXT,
    full_text TEXT,           -- complete text content for AI training
    source_url TEXT,          -- where the text was obtained
    source_edition TEXT,      -- e.g., "Migne PG 36", "SC 247", "NPNF Series 2, Vol. 7"
    patrologia_graeca TEXT,   -- Migne PG reference
    patrologia_latina TEXT,   -- Migne PL reference
    sources_chretiennes TEXT, -- SC reference
    cpg_number TEXT,          -- Clavis Patrum Graecorum
    cpl_number TEXT,          -- Clavis Patrum Latinorum
    english_translation TEXT, -- translation source
    is_authentic BOOLEAN DEFAULT 1,
    authenticity_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS councils (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    council_type TEXT CHECK(council_type IN (
        'Ecumenical', 'Local', 'Pan-Orthodox', 'Robber'
    )),
    year INTEGER NOT NULL,
    location TEXT,
    convened_by TEXT,
    number_of_bishops INTEGER,
    primary_issue TEXT,
    dogmatic_definitions TEXT,
    canons_summary TEXT,
    heresies_condemned TEXT,
    key_figures TEXT,
    significance TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS theological_concepts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    term TEXT NOT NULL,
    term_greek TEXT,
    term_transliteration TEXT,
    definition TEXT NOT NULL,
    category TEXT CHECK(category IN (
        'Trinitarian', 'Christological', 'Pneumatological',
        'Soteriological', 'Ecclesiological', 'Sacramental',
        'Eschatological', 'Anthropological', 'Mariological',
        'Ascetical', 'Mystical', 'Canonical', 'Liturgical',
        'Cosmological', 'Epistemological'
    )),
    first_usage_author_id INTEGER REFERENCES authors(id),
    development_history TEXT,
    orthodox_position TEXT,
    heterodox_contrasts TEXT, -- how heretical positions differ
    scriptural_basis TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS heresies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    founder TEXT,
    period TEXT,
    core_error TEXT NOT NULL,
    orthodox_refutation TEXT,
    condemned_at TEXT,        -- council(s) that condemned it
    key_refuters TEXT,        -- fathers who refuted it
    modern_echoes TEXT,       -- modern movements resembling this heresy
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Junction tables for many-to-many relationships

CREATE TABLE IF NOT EXISTS text_concepts (
    text_id INTEGER REFERENCES texts(id),
    concept_id INTEGER REFERENCES theological_concepts(id),
    relevance TEXT CHECK(relevance IN ('primary', 'secondary', 'minor')),
    notes TEXT,
    PRIMARY KEY (text_id, concept_id)
);

CREATE TABLE IF NOT EXISTS text_councils (
    text_id INTEGER REFERENCES texts(id),
    council_id INTEGER REFERENCES councils(id),
    relationship TEXT CHECK(relationship IN (
        'produced_at', 'response_to', 'cited_at', 'influenced'
    )),
    PRIMARY KEY (text_id, council_id)
);

CREATE TABLE IF NOT EXISTS author_councils (
    author_id INTEGER REFERENCES authors(id),
    council_id INTEGER REFERENCES councils(id),
    role TEXT CHECK(role IN (
        'president', 'participant', 'condemned', 'absent_but_influential',
        'secretary', 'legate'
    )),
    PRIMARY KEY (author_id, council_id)
);

CREATE TABLE IF NOT EXISTS concept_heresies (
    concept_id INTEGER REFERENCES theological_concepts(id),
    heresy_id INTEGER REFERENCES heresies(id),
    relationship TEXT CHECK(relationship IN (
        'developed_against', 'distorted_by', 'clarified_by_controversy'
    )),
    PRIMARY KEY (concept_id, heresy_id)
);

-- AI training support tables

CREATE TABLE IF NOT EXISTS text_chunks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    text_id INTEGER REFERENCES texts(id),
    chunk_index INTEGER,
    content TEXT NOT NULL,
    embedding BLOB,           -- vector embedding for RAG
    token_count INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS qa_pairs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    source_text_ids TEXT,     -- JSON array of text IDs
    concept_ids TEXT,         -- JSON array of concept IDs
    difficulty TEXT CHECK(difficulty IN (
        'introductory', 'intermediate', 'advanced', 'specialist'
    )),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_texts_author ON texts(author_id);
CREATE INDEX IF NOT EXISTS idx_texts_era ON texts(date_composed_year);
CREATE INDEX IF NOT EXISTS idx_texts_genre ON texts(genre);
CREATE INDEX IF NOT EXISTS idx_authors_era ON authors(era);
CREATE INDEX IF NOT EXISTS idx_concepts_category ON theological_concepts(category);
CREATE INDEX IF NOT EXISTS idx_chunks_text ON text_chunks(text_id);
