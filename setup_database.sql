-- Run this script in the Supabase SQL Editor
-- https://supabase.com/dashboard/project/gefenhjgnjpqeymresxk/sql

-- Enable uuid extension
create extension if not exists "uuid-ossp";

-- Create profiles table
create table if not exists public.profiles (
    id uuid references auth.users on delete cascade not null primary key,
    username varchar(24) not null unique,
    created_at timestamp with time zone default timezone('utc'::text, now()) not null,
    constraint username_validation check (username ~* '^[A-Za-z0-9_]{3,24}$')
);

-- Create messages table
create table if not exists public.messages (
    id uuid not null primary key default uuid_generate_v4(),
    profile_id uuid default auth.uid() references public.profiles(id) on delete cascade not null,
    content varchar(500) not null,
    created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable realtime
alter publication supabase_realtime add table public.messages;

-- Create function to handle new user registration
create or replace function public.handle_new_user()
returns trigger as $$
begin
    insert into public.profiles(id, username)
    values(new.id, new.raw_user_meta_data->>'username');
    return new;
end;
$$ language plpgsql security definer;

-- Create trigger (drop if exists first)
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
    after insert on auth.users
    for each row
    execute function public.handle_new_user();

-- Enable Row Level Security
alter table public.profiles enable row level security;
alter table public.messages enable row level security;

-- Drop existing policies if they exist
drop policy if exists "Public profiles are viewable by everyone." on public.profiles;
drop policy if exists "Users can insert their own profile." on public.profiles;
drop policy if exists "Users can update own profile." on public.profiles;
drop policy if exists "Users can delete own profile." on public.profiles;

drop policy if exists "Messages are viewable by authenticated users." on public.messages;
drop policy if exists "Users can create messages." on public.messages;
drop policy if exists "Users can update own messages." on public.messages;
drop policy if exists "Users can delete own messages." on public.messages;

-- Create policies for profiles
create policy "Public profiles are viewable by everyone."
    on public.profiles for select
    using ( true );

create policy "Users can insert their own profile."
    on public.profiles for insert
    with check ( auth.uid() = id );

create policy "Users can update own profile."
    on public.profiles for update
    using ( auth.uid() = id );

create policy "Users can delete own profile."
    on public.profiles for delete
    using ( auth.uid() = id );

-- Create policies for messages
create policy "Messages are viewable by authenticated users."
    on public.messages for select
    using ( auth.role() = 'authenticated' );

create policy "Users can create messages."
    on public.messages for insert
    with check ( auth.uid() = profile_id );

create policy "Users can update own messages."
    on public.messages for update
    using ( auth.uid() = profile_id );

create policy "Users can delete own messages."
    on public.messages for delete
    using ( auth.uid() = profile_id );

-- Grant permissions
grant all on public.profiles to authenticated;
grant all on public.messages to authenticated;
grant usage on public.profiles to authenticated;
grant usage on public.messages to authenticated;