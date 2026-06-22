# 💍 Wedding Planner — Guía de Despliegue

## Lo que necesitas (todo gratis, todo en el navegador)
- Cuenta en **GitHub** ✅ (ya la tienes)
- Cuenta en **Supabase** (base de datos) → supabase.com
- Cuenta en **Vercel** (hosting) → vercel.com

---

## PASO 1 — Crear base de datos en Supabase

1. Ve a **https://supabase.com** → "Start your project" → inicia sesión con GitHub
2. Clic en **"New project"**
   - Nombre: `wedding-planner`
   - Database password: pon una contraseña (guárdala)
   - Region: **South America (São Paulo)** (más cercana a MX)
3. Espera ~2 minutos a que se cree el proyecto
4. Ve a **SQL Editor** (ícono de base de datos en el sidebar izquierdo)
5. Clic en **"New query"**
6. Pega **todo el contenido** del archivo `supabase-schema.sql` y clic en **"Run"**
7. Deberías ver "Success. No rows returned" — eso es correcto ✅

### Obtener tus credenciales de Supabase
1. Ve a **Settings → API** (en el sidebar)
2. Copia:
   - **Project URL** → algo como `https://abcxyz.supabase.co`
   - **anon public key** → una clave larga que empieza con `eyJ...`
   - Guarda ambos, los necesitas en el Paso 3

---

## PASO 2 — Subir el código a GitHub

1. Ve a **https://github.com/new**
2. Nombre del repositorio: `wedding-planner`
3. Selecciona **Private** (para que sea solo tuyo)
4. Clic en **"Create repository"**
5. En la página que aparece, clic en **"uploading an existing file"**
6. Sube **todos los archivos** de esta carpeta (arrastra y suelta la carpeta completa)
   - ⚠️ **No subas** el archivo `.env.local` si lo creaste — solo sube `.env.local.example`
7. Clic en **"Commit changes"**

---

## PASO 3 — Desplegar en Vercel

1. Ve a **https://vercel.com** → "Sign up" → elige **"Continue with GitHub"**
2. Clic en **"Add New → Project"**
3. Encuentra `wedding-planner` en la lista → clic en **"Import"**
4. En la sección **"Environment Variables"** agrega:

   | Name | Value |
   |------|-------|
   | `NEXT_PUBLIC_SUPABASE_URL` | Tu Project URL de Supabase |
   | `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Tu anon key de Supabase |

5. Clic en **"Deploy"**
6. Espera ~2 minutos ☕
7. Vercel te da una URL tipo `wedding-planner-tu-usuario.vercel.app` — ¡esa es tu app! 🎉

---

## PASO 4 — Personalizar tu URL (opcional)

En Vercel → Settings → Domains, puedes cambiar la URL a algo como:
- `boda-patricio-y-nombre.vercel.app` (gratis)
- O conectar un dominio propio si tienes uno

---

## ¿Cómo actualizar la app en el futuro?

Si Claude te genera código nuevo o modificado:
1. Ve a tu repositorio en GitHub
2. Abre el archivo que cambió → clic en ✏️ (editar)
3. Pega el código nuevo → "Commit changes"
4. Vercel detecta el cambio y re-despliega automáticamente en ~1 minuto ⚡

---

## ¿Algo salió mal?

Los problemas más comunes:
- **"Invalid API key"** → revisa que pegaste bien las variables en Vercel
- **Tablas no encontradas** → vuelve a correr el SQL en Supabase
- **Build failed** → comparte el error con Claude y lo resolvemos

---

¡Listo! Tu planeador de boda estará en línea, con datos guardados en la nube. 💍
