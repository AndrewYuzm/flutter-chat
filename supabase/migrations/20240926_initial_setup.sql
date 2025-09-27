-- Chat app core schema

create extension if not exists "uuid-ossp";

create table if not exists public.profiles (
    id uuid references auth.users on delete cascade not null primary key,
    username varchar(24) not null unique,
    created_at timestamp with time zone default timezone('utc'::text, now()) not null,
    constraint username_validation check (username ~* '^[A-Za-z0-9_]{3,24}$')
);
comment on table public.profiles is 'Holds all of users profile information';

create table if not exists public.messages (
    id uuid not null primary key default uuid_generate_v4(),
    profile_id uuid default auth.uid() references public.profiles(id) on delete cascade not null,
    content varchar(500) not null,
    created_at timestamp with time zone default timezone('utc'::text, now()) not null
);
comment on table public.messages is 'Holds individual messages within a chat room.';

alter publication supabase_realtime add table public.messages;

create or replace function public.handle_new_user() returns trigger as $$
    begin
        insert into public.profiles(id, username)
        values(new.id, new.raw_user_meta_data->>'username');
        return new;
    end;
$$ language plpgsql security definer;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
    after insert on auth.users
    for each row
    execute function public.handle_new_user();

-- Enable RLS and policies
alter table public.profiles enable row level security;
alter table public.messages enable row level security;

drop policy if exists "Profiles are viewable by everyone." on public.profiles;
create policy "Profiles are viewable by everyone." on public.profiles for select
    using (true);

drop policy if exists "Users can update own profile." on public.profiles;
create policy "Users can update own profile." on public.profiles for update using (auth.uid() = id);

drop policy if exists "Users can insert their own profile." on public.profiles;
create policy "Users can insert their own profile." on public.profiles for insert with check (auth.uid() = id);

drop policy if exists "Users can delete own profile." on public.profiles;
create policy "Users can delete own profile." on public.profiles for delete using (auth.uid() = id);

-- Messages policies

drop policy if exists "Messages are viewable by authenticated users." on public.messages;
create policy "Messages are viewable by authenticated users." on public.messages for select using (auth.role() = 'authenticated');

drop policy if exists "Users can insert messages." on public.messages;
create policy "Users can insert messages." on public.messages for insert with check (auth.uid() = profile_id);

drop policy if exists "Users can update own messages." on public.messages;
create policy "Users can update own messages." on public.messages for update using (auth.uid() = profile_id);

drop policy if exists "Users can delete own messages." on public.messages;
create policy "Users can delete own messages." on public.messages for delete using (auth.uid() = profile_id);
