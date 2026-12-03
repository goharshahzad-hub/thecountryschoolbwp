DROP POLICY IF EXISTS "Anyone can view school settings" ON public.school_settings;
REVOKE SELECT ON public.school_settings FROM anon;