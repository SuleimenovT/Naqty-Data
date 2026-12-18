stores
всего в базе: 5
store_idPK	store_name	city	opened_at
1	Dala Market Астана	Астана	2021-03-15
2	Dala Market Алматы	Алматы	2020-06-01
3	Dala Market Шымкент	Шымкент	2022-09-10
4	Dala Market Караганда	Караганда	2023-02-20
5	Dala Market Актобе	Актобе	2024-05-05
customers
всего в базе: 12
customer_idPK	full_name	city	age	joined_at	is_bonus
1	Аскар Болатов	Астана	25	2025-01-12	1
2	Айгерим Садыкова	Алматы	31	2024-11-03	1
3	Диас Нурланов	Астана	22	2025-04-20	0
4	Мадина Ерлан	Шымкент	28	2025-02-08	1
5	Арман Кайрат	Астана	35	2024-08-17	0
products
всего в базе: 20
product_idPK	product_name	category	price
1	Молоко 1 л	Молочные продукты	690
2	Кефир 1 л	Молочные продукты	620
3	Сметана 400 г	Молочные продукты	890
4	Сыр 300 г	Молочные продукты	2490
5	Хлеб белый	Хлеб и выпечка	250
orders
всего в базе: 40
order_idPK	customer_idFK	store_idFK	order_date	total_amount
1	11	4	2026-01-11	5650
2	4	3	2026-01-12	1980
3	1	1	2026-01-17	2600
4	11	4	2026-01-17	4170
5	12	5	2026-01-18	7160
order_items
всего в базе: 98
item_idPK	order_idFK	product_idFK	quantity	price
1	1	5	3	250
2	1	8	2	180
3	1	16	1	3490
4	1	20	3	350
5	2	18	2	990





#1
Нужен список дешёвых товаров. Выведите название, категорию и цену товаров дешевле 1000 ₸. Отсортируйте от дешёвых к дорогим.


SELECT
    product_name,
    category,
    price
FROM products
WHERE price < 1000
ORDER BY price ASC, product_name ASC;


#2
Посмотрите средний сегмент мясного отдела: товары категории «Мясо и птица» с ценой от 2000 до 5000 ₸ — название и цена. От дорогих к дешёвым.

SELECT
    product_name,
    price
FROM products
WHERE category = 'Мясо и птица'
  AND price BETWEEN 2000 AND 5000
ORDER BY price DESC, product_name ASC;


#3
Найдите клиентов из Алматы и Астаны, чьё имя начинается на «А»: имя, город, возраст. По алфавиту.

SELECT
    full_name,
    city,
    age
FROM customers
WHERE city IN ('Алматы', 'Астана')
  AND full_name LIKE 'А%'
ORDER BY full_name ASC;



#4
Покажите 5 самых крупных продаж: номер заказа, дату и сумму. Начиная с самой большой суммы.

SELECT
    order_id,
    order_date,
    total_amount
FROM orders
ORDER BY total_amount DESC, order_id ASC
LIMIT 5;

#5
Какие категории товаров есть в магазине? Каждая категория один раз, по алфавиту.

SELECT DISTINCT category
FROM products
ORDER BY category ASC;


#6
Сделайте итог по всей торговле одной строкой: число заказов, общая выручка, средняя сумма заказа (округлите до целых тенге) и сумма самого крупного заказа.

SELECT
    COUNT(*)                    AS orders_count,
    SUM(total_amount)           AS revenue,
    ROUND(AVG(total_amount), 0) AS avg_order,
    MAX(total_amount)           AS max_order
FROM orders;


#7
Про клиентов с бонусной картой нужны два числа: сколько их и каков их средний возраст (с одним знаком после запятой).


SELECT
    COUNT(*)            AS bonus_clients,
    ROUND(AVG(age), 1)  AS avg_age
FROM customers
WHERE is_bonus = 1;


#8
Соберите таблицу цен по категориям: для каждой категории средняя цена (до целых), цена самого дешёвого и самого дорогого товара. Начиная с категории с самой высокой средней ценой.


SELECT
    category,
    ROUND(AVG(price), 0) AS avg_price,
    MIN(price)           AS min_price,
    MAX(price)           AS max_price
FROM products
GROUP BY category
ORDER BY AVG(price) DESC, category ASC;


#9
В каких городах у нас больше двух клиентов? Выведите город и число клиентов.

SELECT
    city,
    COUNT(*) AS clients
FROM customers
GROUP BY city
HAVING COUNT(*) > 2
ORDER BY clients DESC, city DESC;

#10
Нужен отчёт по магазинам за февраль 2026: номер магазина, число заказов за февраль и выручка за февраль. В списке оставьте только магазины, у которых февральская выручка больше 20 000 ₸. Начиная с самой большой.


SELECT
    store_id,
    COUNT(*)          AS orders_count,
    SUM(total_amount) AS revenue
FROM orders
WHERE order_date >= '2026-02-01'
  AND order_date <  '2026-03-01'
GROUP BY store_id
HAVING SUM(total_amount) > 20000
ORDER BY revenue DESC, store_id ASC;


#11
Покажите 5 самых крупных заказов с полной информацией: номер заказа, имя клиента, город магазина и сумма. Начиная с самой большой суммы.


SELECT
    o.order_id,
    c.full_name,
    s.city,
    o.total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN stores s    ON s.store_id    = o.store_id
ORDER BY o.total_amount DESC, o.order_id ASC
LIMIT 5;

#12
Посчитайте выручку по городам: город, в котором стоит магазин, и общая сумма заказов этого города. От большей к меньшей.


SELECT
    s.city,
    SUM(o.total_amount) AS revenue
FROM orders o
JOIN stores s ON s.store_id = o.store_id
GROUP BY s.city
ORDER BY revenue DESC, s.city ASC;


#13
Сколько денег реально принесли категории? Посчитайте по каждой категории общую стоимость проданного (проданное количество × цена продажи) и оставьте только категории дороже 50 000 ₸. От большей к меньшей.


SELECT
    p.category,
    SUM(oi.quantity * oi.price) AS revenue
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.category
HAVING SUM(oi.quantity * oi.price) > 50000
ORDER BY revenue DESC, p.category ASC;

#14
Покажите активность клиентов: имя каждого клиента и число его заказов. Клиенты без заказов тоже должны быть в списке — у них 0. Начиная с тех, у кого заказов больше; при равенстве — по алфавиту.


SELECT
    c.full_name,
    COUNT(o.order_id) AS orders_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY orders_count DESC, c.full_name ASC;


#15
С какими клиентами надо поработать? Выведите имя и город тех, кто зарегистрировался, но не сделал ни одного заказа.


SELECT
    c.full_name,
    c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.city DESC, c.full_name ASC;



#16
Сколько денег у нас оставил каждый клиент: имя и общая потраченная сумма. У клиента без заказов должен стоять не пропуск, а настоящий 0. Начиная с самой большой суммы.


SELECT
    c.full_name,
    COALESCE(SUM(o.total_amount), 0) AS spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY spent DESC, c.customer_id ASC;


#17
Найдите заказы выше среднего: номер и сумма заказов, сумма которых больше средней суммы по всем заказам. От большей к меньшей.


SELECT
    order_id,
    total_amount
FROM orders
WHERE total_amount > (SELECT AVG(total_amount) FROM orders)
ORDER BY total_amount DESC, order_id ASC;


#18
Определите лучшие магазины: сначала посчитайте общую выручку каждого магазина, затем оставьте в списке только те магазины, чья выручка выше средней выручки магазина. Название магазина и выручка, от большей к меньшей.


WITH store_revenue AS (
    SELECT
        s.store_id,
        s.store_name,
        SUM(o.total_amount) AS revenue
    FROM stores s
    JOIN orders o ON o.store_id = s.store_id
    GROUP BY s.store_id, s.store_name
)
SELECT
    store_name,
    revenue
FROM store_revenue
WHERE revenue > (SELECT AVG(revenue) FROM store_revenue)
ORDER BY revenue DESC, store_name ASC;



#19
Выведите рекорд каждого города: город, номер самого крупного заказа этого города и его сумма. Из одного города — только одна строка. Начиная с самой большой суммы.


WITH ranked AS (
    SELECT
        s.city,
        o.order_id,
        o.total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY s.city
            ORDER BY o.total_amount DESC, o.order_id ASC
        ) AS rn
    FROM orders o
    JOIN stores s ON s.store_id = o.store_id
)
SELECT
    city,
    order_id,
    total_amount
FROM ranked
WHERE rn = 1
ORDER BY total_amount DESC, city ASC;




#20
Покажите, как росла выручка: расположите заказы по дате от старых к новым и в каждой строке выведите номер заказа, дату, сумму и накопленную с начала выручку. Первые 10 строк.


SELECT
    order_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date ASC, order_id ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM orders
ORDER BY order_date ASC, order_id ASC
LIMIT 10;