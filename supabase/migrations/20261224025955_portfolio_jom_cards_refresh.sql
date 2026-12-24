-- =====================================================
-- Project cards match the apps as they are now
-- =====================================================
-- The Jom apps moved to one Expo stack and design behind Jom ID, so their
-- copy, tech and status were stale. Adds Jom ID and JomSookan, archives
-- Quiz App (replaced by JomBeelajar), and drops links visitors can't open
-- (private repos, the switched-off API docs).

with card(name, tagline, description, tech) as (values
  ('JomDuit', 'Personal finance for Malaysians',
   'Spending, budgets, instalments, payslips, LHDN tax reliefs and zakat in one place. Receipts are read in your browser, without paid AI. Try the demo without an account.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomBeelajar', 'SPM quizzes with XP and school leaderboards',
   'Students practise by subject and topic, earn XP and climb student and school rankings. Quizzes are scored on a separate ASP.NET Core server, so scores can''t be faked from the browser.',
   array['Expo','React Native','TypeScript','Supabase','ASP.NET Core']),
  ('JomSurvei', 'Surveys that reward good answers',
   'Build a survey, collect responses and accept the useful ones. Good answers earn reputation points, and 100 accepted answers earn a pass to publish your own.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomKomute', 'A live companion for Klang Valley trains',
   'Save your commute and get one answer each day: go as usual, switch line or work from home. Riders report problems on a live map for LRT, MRT, Monorail, KTM Komuter and BRT Sunway.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomTumpang', 'Neighbourhood shuttles with shared costs',
   'Operators run scheduled routes, residents book seats, and the trip cost is split among the riders. Payments are simulated for now.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomCariKerja', 'Track your job hunt and close skill gaps',
   'Paste a job listing into any AI chat and bring the result back. The app tracks the job, checks its requirements against your skills and helps you practise what''s missing.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomKedai', 'Barcode stock control for small shops',
   'Scan items in and out with a phone camera, get warnings before stock expires, and share a public page showing what''s available.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomBeratur', 'Queue for government counters from home',
   'Pick a counter and get a digital number with a QR code and an estimated time to arrive. Built after a four-hour wait at JPN. Runs on sample queue data.',
   array['Expo','React Native','TypeScript','Supabase']),
  ('JomReebut', 'Personal shoppers for limited drops',
   'Buyers post what they want and their budget, and shoppers claim the request and see it through. A prototype with sample listings.',
   array['Expo','React Native','TypeScript','Supabase'])
)
update portfolio.projects p set
  tagline = card.tagline, description = card.description, tech = card.tech,
  status = 'active', updated_at = now()
from card where p.name = card.name;

insert into portfolio.projects (name, tagline, description, tech, demo_url, status, featured, display_order)
select v.* from (values
  ('Jom ID', 'One login for ten Malaysian apps',
   'The account and launcher behind the Jom apps. Sign in once and every app knows you. All ten share one codebase style and one design, each with its own colour, in English and Malay.',
   array['Expo','React Native','TypeScript','Supabase'], 'https://jomid.taufikhamid.com', 'active', true, 5),
  ('JomSookan', 'Find neighbours to play sports with',
   'Residents host and join futsal, badminton, tennis and basketball games, see the court timetable and look for teammates.',
   array['Expo','React Native','TypeScript','Supabase'], 'https://jomsookan.taufikhamid.com', 'active', false, 245)
) as v(name, tagline, description, tech, demo_url, status, featured, display_order)
where not exists (select 1 from portfolio.projects p where p.name = v.name);

update portfolio.projects set
  description = 'Checks sign-ins, scores quizzes and tracks XP for the JomBeelajar web and Android apps.',
  demo_url = null, updated_at = now()
where name = 'JomBeelajar API';

update portfolio.projects set
  status = 'archived', description = description || ' Replaced by JomBeelajar.', updated_at = now()
where name = 'Quiz App' and status <> 'archived';

-- Only these two repos are public; every other GitHub link is a 404 for visitors.
update portfolio.projects set github_url = null, updated_at = now()
where github_url is not null and name not in ('Keris', 'JomBeelajar');
