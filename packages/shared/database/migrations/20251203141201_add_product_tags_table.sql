-- +goose Up
-- +goose StatementBegin
CREATE TABLE product_tags (
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    tag_id UUID NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
    PRIMARY KEY (product_id, tag_id)
);

-- added later
ALTER TABLE products
  ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories(id);



-- +goose StatementEnd

-- +goose Down
-- +goose StatementBegin
DROP TABLE product_tags;
-- +goose StatementEnd
