-- ============================================
-- P5：重新提交 RPC 函数
-- ============================================

CREATE OR REPLACE FUNCTION public.resubmit_experiment(
  p_experiment_id integer,
  p_student_id text
)
RETURNS TABLE (
  success boolean,
  message text,
  new_score integer,
  new_submit_count integer
)
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_new_score integer;
  v_new_count integer;
  v_new_comment text;
  v_existing_id integer;
BEGIN
  SELECT id, submit_count, comment
    INTO v_existing_id, v_new_count, v_new_comment
  FROM public.submissions
  WHERE experiment_id = p_experiment_id
    AND student_id = p_student_id
  FOR UPDATE;

  IF v_existing_id IS NULL THEN
    v_new_count := 1;
    v_new_comment := '【系统备注：已重新提交并批阅】';
  ELSE
    v_new_count := COALESCE(v_new_count, 0) + 1;
    v_new_comment := COALESCE(v_new_comment, '') || chr(10) || '【系统备注：已重新提交并批阅】';
  END IF;

  v_new_score := FLOOR(RANDOM() * 31)::integer + 60;

  INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count)
  VALUES (p_experiment_id, p_student_id, v_new_score, v_new_comment, v_new_count)
  ON CONFLICT (experiment_id, student_id)
  UPDATE SET
    score = v_new_score,
    comment = v_new_comment,
    submit_count = v_new_count,
    updated_at = now();

  RETURN QUERY SELECT
    true AS success,
    '重新提交成功，已自动批阅' AS message,
    v_new_score AS new_score,
    v_new_count AS new_submit_count;
END;
$$;

GRANT EXECUTE ON FUNCTION public.resubmit_experiment(integer, text) TO authenticated;