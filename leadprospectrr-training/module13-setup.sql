-- Module 13: Custom Fields vs Custom Values
-- Setup script for training module

-- First, insert the training module
INSERT INTO public.training_modules (
  week_number,
  year,
  cycle_number,
  title,
  description,
  color,
  is_active,
  created_at,
  updated_at
) VALUES (
  13,
  2026,
  1,
  'Custom Fields vs Custom Values',
  'Learn how to use Custom Fields and Custom Values correctly in LeadProspectrr. Understand what each one does, when to use each one, and how to apply both in a simple business setup.',
  'indigo',
  true,
  NOW(),
  NOW()
)
ON CONFLICT (week_number, year, cycle_number) 
DO UPDATE SET 
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  updated_at = NOW();

-- Get the module ID
DO $$
DECLARE
  v_module_id UUID;
BEGIN
  SELECT id INTO v_module_id FROM public.training_modules WHERE week_number = 13 LIMIT 1;
  
  RAISE NOTICE 'Module 13 ID: %', v_module_id;
END $$;

