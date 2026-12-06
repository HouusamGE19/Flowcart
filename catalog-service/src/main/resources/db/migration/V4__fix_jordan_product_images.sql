-- Keep migrations immutable: V3 may already be recorded in flyway_schema_history.
-- This migration replaces the University Red host that rejects hot-linking with
-- the same CDN family already used successfully by the other FlowCart variants.
UPDATE products
SET image_url = 'https://cdn.shopify.com/s/files/1/0603/3031/1875/files/4_516203fe-6eb1-4514-b4b8-677c05506a84_1080x.jpg?=75&v=1708767267'
WHERE sku = 'JMP21-RED-CQ4229-100';
