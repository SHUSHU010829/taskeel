-- 0015 — archive_branch is SECURITY DEFINER (bypasses RLS) and trusts the
-- caller-supplied p_owner, but EXECUTE defaulted to PUBLIC, so anyone with the
-- publishable key could call it via RPC. Restrict it to the server-side
-- service_role used by the deploy-hook. service_role previously relied on the
-- PUBLIC grant, so it must be granted explicitly.
-- (Already applied to production on 2026-12-11; safe to re-run.)

revoke execute on function archive_branch(text, text, uuid) from public, anon, authenticated;
grant  execute on function archive_branch(text, text, uuid) to service_role;
