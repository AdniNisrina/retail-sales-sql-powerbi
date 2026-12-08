CREATE TABLE order_reviews (
    review_id                text,
    order_id                 text,
    review_score             integer,
    review_comment_title     text,
    review_comment_message   text,
    review_creation_date     timestamp,
    review_answer_timestamp  timestamp
);

CREATE TABLE order_payments (
    order_id              text,
    payment_sequential    integer,
    payment_type          text,
    payment_installments  integer,
    payment_value         numeric(10,2)
);

CREATE TABLE sellers (
    seller_id                text PRIMARY KEY,
    seller_zip_code_prefix   text,
    seller_city              text,
    seller_state             text
);

CREATE TABLE category_translation (
    product_category_name          text PRIMARY KEY,
    product_category_name_english  text
);