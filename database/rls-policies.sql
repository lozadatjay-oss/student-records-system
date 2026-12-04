-- ENABLE ROW LEVEL SECURITY

ALTER TABLE public.department ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.students ENABLE ROW LEVEL SECURITY;

-- DEPARTMENT POLICIES

DROP POLICY IF EXISTS "Authenticated users can view departments"
ON public.department;

CREATE POLICY "Authenticated users can view departments"
ON public.department
FOR SELECT
TO authenticated
USING (true);

-- COURSE POLICIES

DROP POLICY IF EXISTS "Authenticated users can view courses"
ON public.course;

CREATE POLICY "Authenticated users can view courses"
ON public.course
FOR SELECT
TO authenticated
USING (true);

-- STUDENT POLICIES

DROP POLICY IF EXISTS "Authenticated users can view students"
ON public.students;

CREATE POLICY "Authenticated users can view students"
ON public.students
FOR SELECT
TO authenticated
USING (true);

DROP POLICY IF EXISTS "Authenticated users can insert students"
ON public.students;

CREATE POLICY "Authenticated users can insert students"
ON public.students
FOR INSERT
TO authenticated
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated users can update students"
ON public.students;

CREATE POLICY "Authenticated users can update students"
ON public.students
FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

DROP POLICY IF EXISTS "Authenticated users can delete students"
ON public.students;

CREATE POLICY "Authenticated users can delete students"
ON public.students
FOR DELETE
TO authenticated
USING (true);