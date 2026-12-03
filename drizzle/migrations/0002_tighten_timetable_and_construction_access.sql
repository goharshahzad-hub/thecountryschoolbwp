DROP POLICY IF EXISTS "Anyone can view construction features" ON public.construction_features;
REVOKE SELECT ON public.construction_features FROM anon;

DROP POLICY IF EXISTS "Anyone can view timetable" ON public.timetable_entries;
DROP POLICY IF EXISTS "Admins can manage timetable" ON public.timetable_entries;

CREATE POLICY "School roles can view timetable"
ON public.timetable_entries
FOR SELECT
TO authenticated
USING (
  (SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role))
  OR (SELECT public.has_role((SELECT auth.uid()), 'teacher'::public.app_role))
  OR (SELECT public.has_role((SELECT auth.uid()), 'parent'::public.app_role))
);

CREATE POLICY "Admins can insert timetable"
ON public.timetable_entries
FOR INSERT
TO authenticated
WITH CHECK ((SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)));

CREATE POLICY "Admins can update timetable"
ON public.timetable_entries
FOR UPDATE
TO authenticated
USING ((SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)))
WITH CHECK ((SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)));

CREATE POLICY "Admins can delete timetable"
ON public.timetable_entries
FOR DELETE
TO authenticated
USING ((SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)));