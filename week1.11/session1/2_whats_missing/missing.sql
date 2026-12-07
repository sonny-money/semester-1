SELECT m.name, r.name 
FROM menu_items m
LEFT JOIN order_items o ON m.item_id = o.item_id
LEFT JOIN restaurants r ON m.restaurant_id = r.restaurant_id
WHERE o.quantity IS NULL