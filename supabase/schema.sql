-- SubTrack Database Schema
-- Run in Supabase SQL Editor

-- Users (extends Supabase auth.users)
CREATE TABLE public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT,
  name TEXT,
  avatar_url TEXT,
  monthly_budget DECIMAL(10,2),
  notification_days_before INTEGER DEFAULT 3,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Connected email accounts
CREATE TABLE public.email_connections (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  provider TEXT NOT NULL CHECK (provider IN ('google', 'microsoft', 'imap')),
  email TEXT NOT NULL,
  access_token TEXT, -- encrypted
  refresh_token TEXT, -- encrypted
  token_expires_at TIMESTAMPTZ,
  last_sync TIMESTAMPTZ,
  sync_status TEXT DEFAULT 'pending',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, email)
);

-- Subscription categories
CREATE TABLE public.categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  icon TEXT,
  color TEXT
);

-- Insert default categories
INSERT INTO public.categories (name, icon, color) VALUES
  ('Entertainment', '🎬', '#E50914'),
  ('Music', '🎵', '#1DB954'),
  ('Software', '💻', '#0078D4'),
  ('Cloud Storage', '☁️', '#4285F4'),
  ('News', '📰', '#000000'),
  ('Fitness', '💪', '#FF6B35'),
  ('Food & Delivery', '🍕', '#FF5A00'),
  ('Gaming', '🎮', '#9146FF'),
  ('Productivity', '📊', '#2563EB'),
  ('Education', '📚', '#00C853'),
  ('Finance', '💳', '#00A86B'),
  ('Shopping', '🛒', '#FF9900'),
  ('Health', '❤️', '#E91E63'),
  ('Other', '📦', '#6B7280');

-- Detected subscriptions
CREATE TABLE public.subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  normalized_name TEXT, -- lowercase, for matching
  logo_url TEXT,
  website_url TEXT,
  amount DECIMAL(10,2) NOT NULL,
  currency TEXT DEFAULT 'USD',
  billing_cycle TEXT CHECK (billing_cycle IN ('weekly', 'monthly', 'quarterly', 'yearly', 'one-time')),
  billing_day INTEGER, -- day of month/week
  next_billing_date DATE,
  category_id UUID REFERENCES public.categories(id),
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'cancelled', 'paused', 'expired')),
  detected_from TEXT CHECK (detected_from IN ('email', 'manual', 'bank')),
  confidence DECIMAL(3,2), -- AI confidence score
  last_activity TIMESTAMPTZ,
  cancellation_url TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Payment history
CREATE TABLE public.payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subscription_id UUID REFERENCES public.subscriptions(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  amount DECIMAL(10,2) NOT NULL,
  currency TEXT DEFAULT 'USD',
  paid_at TIMESTAMPTZ NOT NULL,
  payment_method TEXT, -- 'Visa ••••4242'
  email_id TEXT, -- reference to source email
  receipt_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- AI actions (cancellations, refunds, etc.)
CREATE TABLE public.ai_actions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  subscription_id UUID REFERENCES public.subscriptions(id) ON DELETE SET NULL,
  action_type TEXT NOT NULL CHECK (action_type IN ('cancel', 'refund', 'negotiate', 'pause', 'inquiry')),
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'drafting', 'awaiting_approval', 'sent', 'completed', 'failed')),
  method TEXT CHECK (method IN ('email', 'chat', 'phone', 'website')),
  draft_content TEXT,
  sent_content TEXT,
  response TEXT,
  error_message TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  completed_at TIMESTAMPTZ
);

-- Scanned emails (for deduplication)
CREATE TABLE public.scanned_emails (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email_connection_id UUID REFERENCES public.email_connections(id) ON DELETE CASCADE,
  message_id TEXT NOT NULL,
  thread_id TEXT,
  subject TEXT,
  from_email TEXT,
  received_at TIMESTAMPTZ,
  is_subscription BOOLEAN DEFAULT FALSE,
  subscription_id UUID REFERENCES public.subscriptions(id) ON DELETE SET NULL,
  scanned_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(email_connection_id, message_id)
);

-- User notification preferences
CREATE TABLE public.notification_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE UNIQUE,
  renewal_reminders BOOLEAN DEFAULT TRUE,
  price_changes BOOLEAN DEFAULT TRUE,
  new_subscriptions BOOLEAN DEFAULT TRUE,
  weekly_summary BOOLEAN DEFAULT TRUE,
  reminder_days INTEGER[] DEFAULT '{1, 3, 7}',
  quiet_hours_start TIME,
  quiet_hours_end TIME,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_subscriptions_user ON public.subscriptions(user_id);
CREATE INDEX idx_subscriptions_status ON public.subscriptions(status);
CREATE INDEX idx_subscriptions_next_billing ON public.subscriptions(next_billing_date);
CREATE INDEX idx_payments_subscription ON public.payments(subscription_id);
CREATE INDEX idx_payments_user ON public.payments(user_id);
CREATE INDEX idx_payments_date ON public.payments(paid_at DESC);
CREATE INDEX idx_email_connections_user ON public.email_connections(user_id);
CREATE INDEX idx_scanned_emails_connection ON public.scanned_emails(email_connection_id);

-- Row Level Security
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.email_connections ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.subscriptions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_actions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.scanned_emails ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notification_settings ENABLE ROW LEVEL SECURITY;

-- RLS Policies
CREATE POLICY "Users can view own profile" ON public.profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile" ON public.profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can view own email connections" ON public.email_connections
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can manage own subscriptions" ON public.subscriptions
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can view own payments" ON public.payments
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can manage own AI actions" ON public.ai_actions
  FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can view own scanned emails" ON public.scanned_emails
  FOR SELECT USING (
    email_connection_id IN (
      SELECT id FROM public.email_connections WHERE user_id = auth.uid()
    )
  );

CREATE POLICY "Users can manage own notification settings" ON public.notification_settings
  FOR ALL USING (auth.uid() = user_id);

-- Categories are public
CREATE POLICY "Categories are viewable by all" ON public.categories
  FOR SELECT USING (true);

-- Functions
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.profiles (id, email)
  VALUES (NEW.id, NEW.email);
  
  INSERT INTO public.notification_settings (user_id)
  VALUES (NEW.id);
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger for new user signup
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- Function to calculate monthly spend
CREATE OR REPLACE FUNCTION public.get_monthly_spend(p_user_id UUID)
RETURNS DECIMAL AS $$
DECLARE
  total DECIMAL;
BEGIN
  SELECT COALESCE(SUM(
    CASE billing_cycle
      WHEN 'weekly' THEN amount * 4.33
      WHEN 'monthly' THEN amount
      WHEN 'quarterly' THEN amount / 3
      WHEN 'yearly' THEN amount / 12
      ELSE 0
    END
  ), 0) INTO total
  FROM public.subscriptions
  WHERE user_id = p_user_id AND status = 'active';
  
  RETURN total;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
