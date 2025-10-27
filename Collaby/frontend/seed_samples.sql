-- Tags
INSERT INTO tags (name) VALUES ('Sample Tag A') ON CONFLICT (name) DO NOTHING;
INSERT INTO tags (name) VALUES ('Sample Tag B') ON CONFLICT (name) DO NOTHING;

-- Statuses
INSERT INTO conversation_statuses (name) VALUES ('On Hold') ON CONFLICT (name) DO NOTHING;
INSERT INTO conversation_statuses (name) VALUES ('Escalated') ON CONFLICT (name) DO NOTHING;

-- Business Hours
INSERT INTO business_hours (name, description, is_always_open, hours, holidays)
SELECT 'BH 24x7 A','Always open', true, '{}'::jsonb, '{}'::jsonb
WHERE NOT EXISTS (SELECT 1 FROM business_hours WHERE name='BH 24x7 A');
INSERT INTO business_hours (name, description, is_always_open, hours, holidays)
SELECT 'BH 24x7 B','Always open', true, '{}'::jsonb, '{}'::jsonb
WHERE NOT EXISTS (SELECT 1 FROM business_hours WHERE name='BH 24x7 B');

-- SLA Policies
INSERT INTO sla_policies (name, description, first_response_time, resolution_time, next_response_time, notifications)
SELECT 'Sample SLA A','Demo SLA', '1h', '24h', '2h', '[]'::jsonb
WHERE NOT EXISTS (SELECT 1 FROM sla_policies WHERE name='Sample SLA A');
INSERT INTO sla_policies (name, description, first_response_time, resolution_time, next_response_time, notifications)
SELECT 'Sample SLA B','Demo SLA', '30m', '8h', '1h', '[]'::jsonb
WHERE NOT EXISTS (SELECT 1 FROM sla_policies WHERE name='Sample SLA B');

-- Templates
INSERT INTO templates (type, body, is_default, name, subject, is_builtin)
SELECT 'email_outgoing', 'Hello {{ .Contact.FirstName }}', false, 'Sample Outgoing A', 'Sample Subject A', false
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE name='Sample Outgoing A');
INSERT INTO templates (type, body, is_default, name, subject, is_builtin)
SELECT 'email_notification', 'New event for {{ .Conversation.ReferenceNumber }}', false, 'Sample Notification A', 'Sample Notification', false
WHERE NOT EXISTS (SELECT 1 FROM templates WHERE name='Sample Notification A');

-- Macros (assume System user id 1 exists)
INSERT INTO macros (name, actions, visibility, message_content, user_id, usage_count)
SELECT 'Thanks Macro', '{}'::jsonb, 'all', 'Thanks for reaching out!', 1, 0
WHERE NOT EXISTS (SELECT 1 FROM macros WHERE name='Thanks Macro');
INSERT INTO macros (name, actions, visibility, message_content, user_id, usage_count)
SELECT 'Followup Macro', '{}'::jsonb, 'all', 'Just checking in on your request.', 1, 0
WHERE NOT EXISTS (SELECT 1 FROM macros WHERE name='Followup Macro');

-- Inboxes
INSERT INTO inboxes (name, channel, enabled, csat_enabled, config, "from")
SELECT 'Demo Inbox A', 'email', true, false, '{}'::jsonb, 'Demo Inbox <support@example.com>'
WHERE NOT EXISTS (SELECT 1 FROM inboxes WHERE name='Demo Inbox A');
INSERT INTO inboxes (name, channel, enabled, csat_enabled, config, "from")
SELECT 'Demo Inbox B', 'email', true, false, '{}'::jsonb, 'Sales Inbox <sales@example.com>'
WHERE NOT EXISTS (SELECT 1 FROM inboxes WHERE name='Demo Inbox B');
