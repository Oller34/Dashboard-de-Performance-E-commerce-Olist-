create table dim_clientes as 
select
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix as CEP,
    customer_city as Cidade,
    UPPER(customer_state) as Estado
from customers;

select* from dim_clientes;

create table dim_vendedores as 
select 
    seller_id,
    seller_zip_code_prefix as CEP,
    seller_city as Cidade,
    UPPER(seller_state) as Estado
FROM sellers;

select* from dim_vendedores;

create table dim_produtos as
select
    p.product_id,
    COALESCE(c.product_category_name_english, p.product_category_name,'Outros') as Categoria,
    p.product_weight_g as peso_gramas,
    p.product_length_cm as comprimento_cm,
    p.product_height_cm as altura_cm,
    p.product_width_cm as largura_cm
from products p
left join category c on p.product_category_name = c.product_category_name;

select* from dim_produtos;

create table dim_calendario as 
select distinct
    DATE(order_purchase_timestamp) as data_id,
    STRFTIME('%Y', order_purchase_timestamp) as ano,
    STRFTIME('%m', order_purchase_timestamp) as mes,
    STRFTIME('%Y-%m', order_purchase_timestamp) as ano_mes,
    CASE STRFTIME('%w', order_purchase_timestamp)
        WHEN '0' THEN 'Domingo'
        WHEN '1' THEN 'Segunda'
        WHEN '2' THEN 'Terça'
        WHEN '3' THEN 'Quarta'
        WHEN '4' THEN 'Quinta'
        WHEN '5' THEN 'Sexta'
        Else 'Sábado'
    END as dia_semana,
    Case
        WHEN CAST(STRFTIME('%m', order_purchase_timestamp) as INT) BETWEEN 1 AND 3 THEN 'Q1'
        WHEN CAST(STRFTIME('%m', order_purchase_timestamp) as INT) BETWEEN 4 AND 6 THEN 'Q2'
        WHEN CAST(STRFTIME('%m', order_purchase_timestamp) as INT) BETWEEN 7 AND 9 THEN 'Q3'
        ELSE 'Q4'
    END as trimestre
from orders
where order_purchase_timestamp IS NOT NULL;

select * from dim_calendario;

CREATE TABLE fato_vendas AS
SELECT 
    i.order_id,
    i.order_item_id,
    o.customer_id,
    i.product_id,
    i.seller_id,
    DATE(o.order_purchase_timestamp) AS data_id,
    o.order_status AS status_pedido,
    CAST(i.price AS REAL) AS valor_produto,
    CAST(i.freight_value AS REAL) AS valor_frete,
    (CAST(i.price AS REAL) + CAST(i.freight_value AS REAL)) AS valor_total_item
FROM order_items i
INNER JOIN orders o ON i.order_id = o.order_id;
