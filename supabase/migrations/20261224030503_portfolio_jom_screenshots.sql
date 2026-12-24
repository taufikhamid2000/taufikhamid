-- =====================================================
-- New Jom app screenshots, committed in public/screenshots/
-- =====================================================

update portfolio.projects set
  image_url = '/screenshots/' || lower(replace(name, ' ', '')) || '.webp', updated_at = now()
where name in ('Jom ID', 'JomDuit', 'JomBeelajar', 'JomSurvei', 'JomKomute', 'JomTumpang',
  'JomCariKerja', 'JomKedai', 'JomSookan', 'JomBeratur', 'JomReebut');
