ALTER TABLE public.investment_withdrawals
  ADD COLUMN IF NOT EXISTS request_date date,
  ADD COLUMN IF NOT EXISTS deposit_date date,
  ADD COLUMN IF NOT EXISTS fee_percent numeric NOT NULL DEFAULT 6,
  ADD COLUMN IF NOT EXISTS net_amount numeric NOT NULL DEFAULT 0;

UPDATE public.investment_withdrawals
SET request_date = COALESCE(request_date, withdrawal_date),
    deposit_date = COALESCE(deposit_date, withdrawal_date),
    net_amount = CASE WHEN net_amount = 0 THEN ROUND(amount * 0.94, 2) ELSE net_amount END;