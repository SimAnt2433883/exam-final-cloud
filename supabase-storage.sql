
-- ============================================================
-- BILLET 31 - SUPABASE STORAGE POLICIES
-- Firebase Project ID: exam-final-1517d
-- ============================================================

-- Configuration du bucket
INSERT INTO storage.buckets (
    id,
    name,
    public,
    file_size_limit,
    allowed_mime_types
)
VALUES (
    'profile-photos',
    'profile-photos',
    false,
    2097152,
    ARRAY[
        'image/png',
        'image/jpeg',
        'image/webp',
        'image/gif'
    ]
)
ON CONFLICT (id) DO UPDATE SET
    public = false,
    file_size_limit = 2097152,
    allowed_mime_types = EXCLUDED.allowed_mime_types;


-- Suppression des anciennes politiques
DROP POLICY IF EXISTS "photos_select_own" ON storage.objects;
DROP POLICY IF EXISTS "photos_insert_own" ON storage.objects;
DROP POLICY IF EXISTS "photos_update_own" ON storage.objects;
DROP POLICY IF EXISTS "photos_delete_own" ON storage.objects;


-- 1. LECTURE
CREATE POLICY "photos_select_own"
ON storage.objects
FOR SELECT
TO authenticated
USING (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = (auth.jwt() ->> 'sub')
    AND (auth.jwt() ->> 'iss') =
        'https://securetoken.google.com/exam-final-1517d'
);


-- 2. AJOUT
CREATE POLICY "photos_insert_own"
ON storage.objects
FOR INSERT
TO authenticated
WITH CHECK (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = (auth.jwt() ->> 'sub')
    AND (auth.jwt() ->> 'iss') =
        'https://securetoken.google.com/exam-final-1517d'
);


-- 3. MODIFICATION / REMPLACEMENT
CREATE POLICY "photos_update_own"
ON storage.objects
FOR UPDATE
TO authenticated
USING (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = (auth.jwt() ->> 'sub')
    AND (auth.jwt() ->> 'iss') =
        'https://securetoken.google.com/exam-final-1517d'
)
WITH CHECK (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = (auth.jwt() ->> 'sub')
    AND (auth.jwt() ->> 'iss') =
        'https://securetoken.google.com/exam-final-1517d'
);


-- 4. SUPPRESSION
CREATE POLICY "photos_delete_own"
ON storage.objects
FOR DELETE
TO authenticated
USING (
    bucket_id = 'profile-photos'
    AND (storage.foldername(name))[1] = (auth.jwt() ->> 'sub')
    AND (auth.jwt() ->> 'iss') =
        'https://securetoken.google.com/exam-final-1517d'
);
