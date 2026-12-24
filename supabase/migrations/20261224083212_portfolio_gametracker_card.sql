-- =====================================================
-- GameTracker moved to the shared Expo stack and its own address
-- =====================================================

update portfolio.projects set
  tagline = 'Every game you own, in one library',
  description = 'Track what you own, what you''re playing and what runs well on Steam Deck, across Steam, Epic, GOG, Ubisoft Connect, EA App and Xbox. Signs in with Jom ID, and AI apps such as Claude can check your backlog for you.',
  tech = array['Expo','React Native','TypeScript','Supabase'],
  demo_url = 'https://gametracker.taufikhamid.com',
  image_url = '/screenshots/gametracker.webp',
  updated_at = now()
where name = 'GameTracker';
