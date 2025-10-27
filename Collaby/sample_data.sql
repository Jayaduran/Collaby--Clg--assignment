-- Sample Teams
INSERT INTO teams (name, conversation_assignment_type, created_at, updated_at) VALUES 
('Support Team', 'Manual', NOW(), NOW()),
('Sales Team', 'Manual', NOW(), NOW());

-- Update settings to include Tamil language (value is JSON type)
INSERT INTO settings (key, value, updated_at) VALUES ('app.lang', '"en"', NOW()) ON CONFLICT (key) DO UPDATE SET value = '"en"', updated_at = NOW();
INSERT INTO settings (key, value, updated_at) VALUES ('app.site_name', '"Collaby"', NOW()) ON CONFLICT (key) DO UPDATE SET value = '"Collaby"', updated_at = NOW();
INSERT INTO settings (key, value, updated_at) VALUES ('app.timezone', '"Asia/Kolkata"', NOW()) ON CONFLICT (key) DO UPDATE SET value = '"Asia/Kolkata"', updated_at = NOW();
