-- =====================================================
-- Project order: best work first, then the other Jom apps
-- =====================================================
-- Everything else keeps its place after them.

update portfolio.projects p set display_order = o.n - 1, updated_at = now()
from unnest(array['Keris', 'Jom ID', 'JomDuit', 'JomBeelajar', 'JomKomute', 'JomSurvei', 'JomTumpang',
  'JomCariKerja', 'JomKedai', 'JomSookan', 'JomBeratur', 'JomReebut']) with ordinality as o(name, n)
where p.name = o.name;
