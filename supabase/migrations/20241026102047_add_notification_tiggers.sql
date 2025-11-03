-- Location: supabase/migrations/20241026102047_add_notification_triggers.sql
-- Schema Analysis: Complete SilverCare+ schema exists with all required tables
-- Integration Type: Enhancement - Adding notification triggers only
-- Dependencies: sos_incidents, reminder_events, reminders tables (all exist)

-- Create notification function for SOS incidents
CREATE OR REPLACE FUNCTION public.notify_sos()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  _url text := 'https://YOUR-PROJECT.functions.supabase.co/notify-fcm';
  _payload jsonb;
BEGIN
  _payload := jsonb_build_object(
    'user_id', NEW.user_id,
    'kind', 'SOS',
    'message', coalesce(NEW.message, 'SOS activated - immediate assistance needed')
  );
  
  -- Use pg_net extension to call Edge Function
  PERFORM net.http_post(
    url := _url,
    headers := jsonb_build_object('Content-Type','application/json'),
    body := _payload::text
  );
  
  RETURN NEW;
END;
$$;

-- Create trigger for SOS incidents
CREATE TRIGGER trg_notify_sos 
  AFTER INSERT ON public.sos_incidents 
  FOR EACH ROW 
  EXECUTE FUNCTION public.notify_sos();

-- Create notification function for missed doses
CREATE OR REPLACE FUNCTION public.notify_missed_dose()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  _url text := 'https://YOUR-PROJECT.functions.supabase.co/notify-fcm';
  _uid uuid;
  _payload jsonb;
  _medication_name text;
BEGIN
  -- Get user_id and medication details from reminders table
  SELECT r.user_id, r.label INTO _uid, _medication_name 
  FROM public.reminders r 
  WHERE r.id = NEW.reminder_id;
  
  -- Only notify if status is MISSED
  IF NEW.status = 'MISSED' THEN
    _payload := jsonb_build_object(
      'user_id', _uid,
      'kind', 'Reminder',
      'message', 'Missed dose: ' || coalesce(_medication_name, 'Medication') || ' - Please take as soon as possible'
    );
    
    PERFORM net.http_post(
      url := _url,
      headers := jsonb_build_object('Content-Type','application/json'),
      body := _payload::text
    );
  END IF;
  
  RETURN NEW;
END;
$$;

-- Create trigger for missed doses
CREATE TRIGGER trg_notify_missed 
  AFTER INSERT ON public.reminder_events 
  FOR EACH ROW 
  EXECUTE FUNCTION public.notify_missed_dose();

-- Ensure pg_net extension is available (enabled by default in Supabase)
CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA extensions;

-- Add comment for deployment instructions
COMMENT ON FUNCTION public.notify_sos() IS 'SOS notification trigger - requires Edge Function deployment and FCM_SERVER_KEY secret';
COMMENT ON FUNCTION public.notify_missed_dose() IS 'Missed dose notification trigger - requires Edge Function deployment';