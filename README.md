# FIDO — aplicación Android

Red social de videos y fotos con interfaz oscura: Inicio, Shorts, Explorar, publicación y perfil.

## APK automático
Cada push a `main` ejecuta GitHub Actions. Abrí la pestaña **Actions**, seleccioná la ejecución y descargá el artefacto **FIDO-Android-APK**.

Esta primera compilación es una vista previa. Para habilitar cuentas y publicaciones sincronizadas, configurá Supabase en `www/config.js` y ejecutá `supabase/schema.sql` en su SQL Editor. Nunca uses una clave `service_role` en la app.
