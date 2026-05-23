USE food_app;

SELECT
    u.user_id,
    u.full_name,
    u.email,
    COUNT(lr.res_id) AS tong_so_like
FROM `user` u
JOIN like_res lr ON u.user_id = lr.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY tong_so_like DESC
LIMIT 5;

SELECT
    r.res_id,
    r.res_name,
    r.`desc`,
    COUNT(lr.user_id) AS tong_luot_like
FROM restaurant r
JOIN like_res lr ON r.res_id = lr.res_id
GROUP BY r.res_id, r.res_name, r.`desc`
ORDER BY tong_luot_like DESC
LIMIT 2;

SELECT
    u.user_id,
    u.full_name,
    u.email,
    COUNT(o.food_id) AS tong_don_hang
FROM `user` u
JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY tong_don_hang DESC
LIMIT 1;

SELECT
    u.user_id,
    u.full_name,
    u.email
FROM `user` u
WHERE
    u.user_id NOT IN (SELECT DISTINCT user_id FROM `order`)
    AND u.user_id NOT IN (SELECT DISTINCT user_id FROM like_res)
    AND u.user_id NOT IN (SELECT DISTINCT user_id FROM rate_res);

