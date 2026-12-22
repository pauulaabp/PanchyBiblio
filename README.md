# PanchyBiblio — Nuestra Biblioteca Compartida

Aplicación web lista para desplegar en **Vercel** (vía GitHub) con **Supabase** como base de datos y sistema de login.

## 1. Configurar Supabase (solo se hace una vez)

1. Entra en tu proyecto de [Supabase](https://supabase.com/dashboard).
2. En el menú izquierdo, ve a **SQL Editor** → **New query**.
3. Abre el archivo [`supabase.sql`](./supabase.sql), copia todo su contenido, pégalo en el editor y pulsa **Run**.
4. Ve a **Project Settings** → **API** y copia:
   - **Project URL** (`https://xxxx.supabase.co`)
   - **anon public key** (clave pública)
5. Abre `index.html` y busca al principio del `<script>`:
   ```js
   const SUPABASE_URL = 'PON_AQUI_TU_SUPABASE_URL';
   const SUPABASE_ANON_KEY = 'PON_AQUI_TU_SUPABASE_ANON_KEY';
   ```
   Sustituye ambos textos por tus valores de Supabase.

## 2. Subir a GitHub y desplegar en Vercel

1. Crea un repositorio vacío en GitHub (por ejemplo `biblio`).
2. Conecta tu carpeta local al repositorio y sube `main`:
   ```bash
   git remote add origin https://github.com/TU_USUARIO/TU_REPO.git
   git push -u origin main
   ```
3. En Vercel, importa ese repositorio. No necesitas configurar ningún comando de build (es HTML estático con `index.html`).
4. A partir de ahí, cada vez que hagas un `git push` a `main`, Vercel actualizará la web automáticamente.

## 3. Pasar tus libros actuales del JSON a Supabase

Cuando abras la web publicada y crees tu cuenta (o inicies sesión):
1. Pulsa el icono de sincronización / copia de seguridad.
2. Elige **Importar lista (.json)** y selecciona `datos_de_nuestra_biblio.json`.
3. Tus libros y nombres se guardarán automáticamente en Supabase.
