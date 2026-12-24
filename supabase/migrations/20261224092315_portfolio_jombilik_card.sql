-- =====================================================
-- BilikSewa was rebuilt as JomBilik; Jom ID now lists twelve apps
-- =====================================================

update portfolio.projects set
  name = 'JomBilik',
  tagline = 'Find a room, ask the owner',
  description = 'Rooms for rent in Malaysia, with the rent, deposit and other costs shown up front. Message the owner on WhatsApp, with no account needed to look around. Listings from other owners are checked before they go public. Rebuilt from an ASP.NET Core app.',
  tech = array['Expo','React Native','TypeScript','Supabase'],
  demo_url = 'https://jombilik.taufikhamid.com',
  image_url = '/screenshots/jombilik.webp',
  display_order = 11,
  updated_at = now()
where name = 'BilikSewa';

update portfolio.projects set
  tagline = 'One login for twelve Malaysian apps',
  description = 'The account and launcher behind the Jom apps. Sign in once and every app knows you. All twelve share one codebase style and one design, each with its own colour, in English and Malay.',
  updated_at = now()
where name = 'Jom ID';
