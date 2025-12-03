-- +goose Up
-- +goose StatementBegin
CREATE TYPE archive_status AS ENUM ('archived', 'active');
CREATE TYPE privacy_status AS ENUM ('private', 'public');

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL,

    category_id UUID REFERENCES categories(id),
    image_id UUID,

    refund_policy TEXT NOT NULL DEFAULT '30-day',

    archive_status archive_status NOT NULL DEFAULT 'active',
    privacy_status privacy_status NOT NULL DEFAULT 'public',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP TABLE products;
-- +goose StatementEnd
