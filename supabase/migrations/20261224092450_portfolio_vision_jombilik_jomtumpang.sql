-- =====================================================
-- The Vision page still described BilikSewa
-- =====================================================
-- Its shuttle vans were not rebuilt in JomBilik; JomTumpang covers them.

update portfolio.initiatives set
  problem = 'Renters struggle to find rooms they can trust, because nobody checks the listings before they go up.',
  idea = 'JomBilik: rooms for rent with the full cost shown up front, and listings checked before they go public.',
  problem_ms = 'Penyewa sukar mencari bilik yang boleh dipercayai kerana tiada sesiapa menyemak penyenaraian sebelum disiarkan.',
  idea_ms = 'JomBilik: bilik sewa dengan kos penuh ditunjukkan dari awal, dan penyenaraian disemak sebelum disiarkan.',
  updated_at = now()
where idea like 'BilikSewa — %';

update portfolio.initiatives set
  idea = 'JomTumpang: neighbourhood shuttles to nearby transit, with the trip cost shared among the riders.',
  idea_ms = 'JomTumpang: shuttle kejiranan ke transit berdekatan, dengan kos perjalanan dikongsi antara penumpang.',
  project_id = (select id from portfolio.projects where name = 'JomTumpang'),
  updated_at = now()
where idea like 'BilikSewa''s shuttle-van%';
