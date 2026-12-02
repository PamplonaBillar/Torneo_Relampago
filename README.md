# Torneo Relámpago Navideño · Massé Club de Billar

App web del torneo relámpago semanal de billar a tres bandas. Es una página estática (sin compilación) que guarda los datos en **Supabase** y se publica en **Vercel**.

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La app completa |
| `config.js` | URL y llave pública de Supabase (lo único que hay que editar) |
| `supabase.sql` | Crea la tabla, los permisos y el tiempo real (se ejecuta una sola vez) |
| `catedral.jpg`, `logo-m.png`, `masse.png` | Imágenes |

## Roles

- **Participante:** entra sin cuenta y solo consulta (grupos, sorteo en vivo, resultados, cuadro, estadísticas).
- **Administrador:** entra con correo y contraseña de Supabase y puede inscribir, sortear y anotar resultados.

## Paso 1 · Supabase

1. Entra a https://supabase.com e inicia sesión (con GitHub o con el correo del club).
2. **New project** → nombre `torneo-relampago`, una contraseña para la base de datos (guárdala) y región **South America (São Paulo)** → **Create new project**. Espera 1 o 2 minutos.
3. Menú izquierdo **SQL Editor** → **New query** → pega todo el contenido de `supabase.sql` → **Run**. Debe decir *Success*.
4. **Authentication → Users → Add user → Create new user**: escribe el correo del administrador (por ejemplo `pamplonabillar@gmail.com`) y una contraseña, marca **Auto Confirm User** → **Create user**. Repite si quieres más administradores.
5. **Authentication → Sign In / Providers → Email**: desactiva **Allow new users to sign up** y guarda. Así nadie más puede crearse una cuenta de administrador.
6. **Project Settings → API** (o **Data API**): copia **Project URL** y la llave **anon public**.

## Paso 2 · Configurar la app

Abre `config.js` y reemplaza los dos valores:

```js
window.SUPA_CFG = {
  url: "https://abcdxyz.supabase.co",
  anonKey: "eyJhbGciOi...la llave anon public completa..."
};
```

La llave *anon public* puede ir en la página sin problema: lo que protege los datos son las reglas de `supabase.sql` (todos leen, solo el administrador con sesión escribe). **Nunca** pongas aquí la llave `service_role`.

## Paso 3 · GitHub

1. En https://github.com/PamplonaBillar → **New repository** → nombre `Torneo_Relampago` → **Create repository**.
2. En el repositorio vacío: **uploading an existing file** → arrastra los 6 archivos (`index.html`, `config.js`, `supabase.sql`, `README.md` y las 3 imágenes) → **Commit changes**.

## Paso 4 · Vercel

1. Entra a https://vercel.com con la misma cuenta de GitHub.
2. **Add New… → Project** → busca `Torneo_Relampago` → **Import**.
3. **Framework Preset: Other**. No llenes Build Command ni Output Directory.
4. **Deploy**. En unos segundos queda en una dirección como `torneo-relampago.vercel.app`.
5. Para cambiar el nombre de la dirección: **Settings → Domains → Edit**.

Cada vez que cambies un archivo en GitHub, Vercel vuelve a publicar solo.

## Paso 5 · Probar

1. Abre la dirección de Vercel → **Administrador** → ingresa con el correo y la contraseña del paso 1.4.
2. **Crear la jornada de hoy** → **Participantes** → sube el Excel (o **Descargar plantilla** para el formato) o agrega a mano.
3. En otro celular abre la misma dirección como **Participante**: cuando sortees en **Sorteo**, las balotas deben aparecer ahí en vivo.

## Notas

- Si algo no se guarda, revisa que `config.js` tenga la URL y la llave correctas y que el administrador haya iniciado sesión.
- Si el sorteo no se ve en vivo en otro celular, en Supabase ve a **Database → Publications → supabase_realtime** y confirma que la tabla `relampago_docs` esté activada. De todas formas, la página se refresca sola cada 30 segundos.
- En el plan gratuito, Supabase pausa el proyecto si pasa una semana sin uso. Si ocurre, entra al panel y pulsa **Restore project**.
- Los datos de la versión de prueba en Claude no pasan a esta; aquí se empieza con la base vacía.
