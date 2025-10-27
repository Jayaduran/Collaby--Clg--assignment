UPDATE settings SET value = '"ta"'::jsonb, updated_at = NOW() WHERE key = 'app.lang';
