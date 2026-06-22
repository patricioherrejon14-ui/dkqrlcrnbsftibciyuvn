-- ================================================
-- WEDDING PLANNER — Script SQL para Supabase
-- Pega esto en el SQL Editor de tu proyecto Supabase
-- ================================================

-- Meta (datos generales de la boda)
create table if not exists meta (
  id uuid primary key default gen_random_uuid(),
  bride text,
  groom text,
  date date,
  venue text,
  budget numeric default 0,
  created_at timestamptz default now()
);

-- Tareas
create table if not exists tasks (
  id bigint primary key generated always as identity,
  text text not null,
  cat text default 'Otros',
  due text,
  done boolean default false,
  created_at timestamptz default now()
);

-- Gastos / Presupuesto
create table if not exists expenses (
  id bigint primary key generated always as identity,
  concept text not null,
  amount numeric default 0,
  cat text default 'Otros',
  vendor text,
  status text default 'Pendiente',
  notes text,
  created_at timestamptz default now()
);

-- Invitados
create table if not exists guests (
  id bigint primary key generated always as identity,
  name text not null,
  table_num text,
  side text default 'Ambos',
  rsvp text default 'Pendiente',
  dietary text,
  phone text,
  created_at timestamptz default now()
);

-- Proveedores
create table if not exists vendors (
  id bigint primary key generated always as identity,
  name text not null,
  cat text default 'Otros',
  contact text,
  phone text,
  email text,
  amount numeric,
  status text default 'Prospecto',
  rating int default 0,
  notes text,
  created_at timestamptz default now()
);

-- Venues
create table if not exists venues (
  id bigint primary key generated always as identity,
  name text not null,
  location text,
  capacity int,
  price numeric,
  price_per text default 'paquete',
  music_policy text,
  music_notes text,
  amenities text default '[]',
  contact text,
  phone text,
  visited boolean default false,
  favorite boolean default false,
  rating int default 0,
  notes text,
  created_at timestamptz default now()
);

-- Cronograma
create table if not exists timeline (
  id bigint primary key generated always as identity,
  time text not null,
  event_name text not null,
  notes text,
  created_at timestamptz default now()
);

-- Moodboard / Ideas
create table if not exists moodboard (
  id bigint primary key generated always as identity,
  title text not null,
  cat text default 'Decoración',
  url text,
  notes text,
  saved boolean default false,
  created_at timestamptz default now()
);

-- Datos iniciales del cronograma
insert into timeline (time, event_name, notes) values
  ('13:00', 'Llegada de novios al venue', ''),
  ('14:00', 'Ceremonia', ''),
  ('14:45', 'Sesión de fotos', ''),
  ('15:30', 'Coctel de bienvenida', ''),
  ('17:00', 'Entrada al salón / Banquete', ''),
  ('19:00', 'Baile de novios', ''),
  ('22:00', 'Pastel y brindis', ''),
  ('23:00', 'Hora loca / DJ', '');

-- Tareas iniciales
insert into tasks (text, cat) values
  ('Definir fecha tentativa', 'Venue'),
  ('Visitar y comparar salones', 'Venue'),
  ('Primera cita para vestido de novia', 'Vestido'),
  ('Contratar fotógrafo / videógrafo', 'Fotografía'),
  ('Cotizar DJ y/o banda en vivo', 'Música'),
  ('Cata de menú con catering', 'Banquetes'),
  ('Reunión con florista', 'Flores'),
  ('Diseñar y mandar imprimir invitaciones', 'Invitaciones'),
  ('Reservar vuelos y hotel luna de miel', 'Luna de Miel');
