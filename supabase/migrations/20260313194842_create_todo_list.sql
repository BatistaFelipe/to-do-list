create table todos (
  id uuid not null default gen_random_uuid(),
  created_at timestamptz not null default now(),
  user_id uuid not null,
  title text not null,
  is_completed boolean not null default false,
  constraint todos_pkey primary key (id),
  constraint todos_user_id_fkey foreign key (user_id) references auth.users (id) on delete cascade
);

-- Create access policies
create policy "Enable insert for authenticated users only" on todos
  as permissive for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Enable select for users based on user_id" on todos
  as permissive for select
  to authenticated
  using (auth.uid() = user_id);

create policy "Enable update for users based on user_id" on todos
  as permissive for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Enable delete for users based on user_id" on todos
  as permissive for delete
  to authenticated
  using (auth.uid() = user_id);

-- Create indexes
create index todos_user_id_idx on todos (user_id);
create index todos_created_at_idx on todos (created_at);

-- Enable RLS
alter table todos enable row level security;