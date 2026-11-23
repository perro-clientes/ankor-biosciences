-- ════════════════════════════════════════════════════════════════════════════
-- Borrar LOTES DE PRUEBA (SQL Editor). Uso excepcional.
--
-- La base no deja borrar lotes publicados ni versiones, a propósito: su URL
-- puede estar impresa. Este script apaga esas reglas solo dentro de la
-- transacción y solo para los lotes listados que cumplan todo esto:
--   - los creó el panel (kind = 'template') con URL nueva (url_prefix = 'coa')
--   - tienen menos de 30 días
-- Nunca toca los 12 del sitio anterior. Si algún nombre no cumple, no borra nada.
-- Si algo falla, la transacción se cancela y las reglas quedan como estaban.
--
-- Uso: poner los file_name abajo y correr TODO el script.
-- Después: Storage → coa-pdfs → documents/<id que muestra el script> → borrar cada carpeta.
-- ════════════════════════════════════════════════════════════════════════════

begin;

create temp table _names on commit drop as
select unnest(array[
  'lote-test-sitio-2026.pdf',              -- ← los lotes de prueba a borrar
  'lote-prueba2026.pdf',
  'lote-pruebaMau.pdf'
]) as file_name;

create temp table _target on commit drop as
select d.id, d.file_name
  from public.documents d
  join _names n on n.file_name = d.file_name
 where d.kind = 'template'
   and d.url_prefix = 'coa'
   and d.created_at > now() - interval '30 days';

do $$
declare
  wanted int;
  found int;
  t record;
begin
  select count(*) into wanted from _names;
  select count(*) into found from _target;
  if found <> wanted then
    raise exception 'No se borra nada: % de % nombres son lotes de prueba válidos (template, /coa/, < 30 días).', found, wanted;
  end if;
  for t in select * from _target loop
    raise notice 'Borrando % → después borrá en Storage la carpeta documents/%/', t.file_name, t.id;
  end loop;
end $$;

-- Apagar las reglas solo durante esta transacción.
alter table public.documents disable trigger documents_no_delete_published;
alter table public.document_versions disable trigger document_versions_guard;
alter table public.audit_log disable trigger audit_log_append_only;

update public.documents set published_version_id = null where id in (select id from _target);
delete from public.audit_log where document_id in (select id from _target);
delete from public.document_versions where document_id in (select id from _target);
delete from public.documents where id in (select id from _target);

-- Ejecutar ahora los chequeos diferidos (si no, Postgres no deja reactivar).
set constraints all immediate;

-- Volver a prenderlas antes de cerrar.
alter table public.documents enable trigger documents_no_delete_published;
alter table public.document_versions enable trigger document_versions_guard;
alter table public.audit_log enable trigger audit_log_append_only;

-- Lo que se borró (debería mostrar las 3 carpetas a limpiar en Storage).
select file_name, 'documents/' || id || '/' as carpeta_storage from _target;

commit;
