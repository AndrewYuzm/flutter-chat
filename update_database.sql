-- Run this if you already have the tables but need to update policies/triggers

-- Update function if it exists
create or replace function public.handle_new_user()
returns trigger as $$
begin
    insert into public.profiles(id, username)
    values(new.id, new.raw_user_meta_data->>'username');
    return new;
end;
$$ language plpgsql security definer;

-- Recreate trigger
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
    after insert on auth.users
    for each row
    execute function public.handle_new_user();

-- Ensure RLS is enabled
alter table public.profiles enable row level security;
alter table public.messages enable row level security;

-- Drop all existing policies
drop policy if exists "Public profiles are viewable by everyone." on public.profiles;
drop policy if exists "Users can insert their own profile." on public.profiles;
drop policy if exists "Users can update own profile." on public.profiles;
drop policy if exists "Users can delete own profile." on public.profiles;

drop policy if exists "Messages are viewable by authenticated users." on public.messages;
drop policy if exists "Users can create messages." on public.messages;
drop policy if exists "Users can update own messages." on public.messages;
drop policy if exists "Users can delete own messages." on public.messages;

-- Create profiles policies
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

-- Create messages policies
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

-- Ensure realtime is enabled
alter publication supabase_realtime add table public.messages;