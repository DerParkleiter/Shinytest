-- Phasen
create table phases (
  id uuid default gen_random_uuid() primary key,
  phase_number text not null,
  active boolean default false,
  created_at timestamptz default now()
);

-- Teilnehmer
create table participants (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  role text not null,
  phase_number text not null,
  feedback_submitted boolean default false,
  created_at timestamptz default now()
);

-- Missionen
create table missions (
  id uuid default gen_random_uuid() primary key,
  role text not null,
  title text not null,
  description text,
  fields jsonb default '[]'::jsonb,
  order_index int default 0,
  created_at timestamptz default now()
);

-- Fortschritt
create table mission_progress (
  id uuid default gen_random_uuid() primary key,
  participant_id uuid references participants(id) on delete cascade,
  mission_id uuid references missions(id) on delete cascade,
  data jsonb default '{}'::jsonb,
  completed_at timestamptz,
  unique(participant_id, mission_id)
);

-- Feedbacks
create table feedbacks (
  id uuid default gen_random_uuid() primary key,
  participant_id uuid references participants(id) on delete cascade,
  role text not null,
  type text default 'completion',
  data jsonb default '{}'::jsonb,
  created_at timestamptz default now()
);

-- Archiv
create table archived_phases (
  id uuid default gen_random_uuid() primary key,
  phase_number text not null,
  is_intermediate boolean default false,
  summary_text text,
  participants_data jsonb,
  missions_data jsonb,
  progress_data jsonb,
  feedbacks_data jsonb,
  archived_at timestamptz default now()
);