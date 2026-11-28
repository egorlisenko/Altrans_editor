BEGIN;

UPDATE public.profiles
SET role = 'owner'
WHERE LOWER(username) IN ('ptsnik', 'skyspottt');

CREATE TEMP TABLE keep_users AS
SELECT id
FROM public.profiles
WHERE LOWER(username) IN ('ptsnik', 'skyspottt');

DELETE FROM public.notifications
WHERE user_id NOT IN (SELECT id FROM keep_users);

DELETE FROM public.city_editors
WHERE user_id NOT IN (SELECT id FROM keep_users);

DELETE FROM public.photo_votes
WHERE user_id NOT IN (SELECT id FROM keep_users);

DELETE FROM public.photo_comments
WHERE user_id NOT IN (SELECT id FROM keep_users);

UPDATE public.cities
SET owner_id = NULL
WHERE owner_id IS NOT NULL AND owner_id NOT IN (SELECT id FROM keep_users);

UPDATE public.photos
SET owner_id = NULL
WHERE owner_id IS NOT NULL AND owner_id NOT IN (SELECT id FROM keep_users);

DELETE FROM public.profiles
WHERE id NOT IN (SELECT id FROM keep_users);

DELETE FROM auth.users
WHERE id NOT IN (SELECT id FROM keep_users);

DROP TABLE keep_users;

COMMIT;
