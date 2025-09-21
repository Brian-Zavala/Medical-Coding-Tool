CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS btree_gin;

CREATE TABLE medical_codes (
    id SERIAL PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    description TEXT NOT NULL,
    short_desc VARCHAR(255),
    chapter INTEGER,
    billable BOOLEAN DEFAULT TRUE,
    search_vector tsvector GENERATED ALWAYS AS 
        (to_tsvector('english', description)) STORED,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_code_trgm ON medical_codes USING gin(code gin_trgm_ops);
CREATE INDEX idx_search_vector ON medical_codes USING gin(search_vector);
CREATE INDEX idx_billable ON medical_codes(billable) WHERE billable = true;