-- First Steps, Clear Pronunciation and Business English have only one or two lessons, so they leave the catalog.
-- Nothing is deleted: publish them again in the admin when they have enough lessons.
update public.courses set is_published = false
where slug in ('first-steps-a1', 'clear-pronunciation-a2', 'business-english-b2');
