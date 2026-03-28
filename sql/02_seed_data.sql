INSERT INTO support_tickets
(resident_name, property_name, category, priority, status, created_at, resolved_at, assigned_to, issue_summary)
VALUES
('Amit Sharma',  'Tower A', 'Plumbing',    'High',   'Open',        NOW() - INTERVAL '5 days', NULL,                     'Rakesh', 'Water leakage in bathroom'),
('Neha Singh',   'Tower B', 'Internet',    'Medium', 'Resolved',    NOW() - INTERVAL '3 days', NOW() - INTERVAL '1 day', 'Suresh', 'WiFi not working'),
('Rahul Verma',  'Tower A', 'Electrical',  'High',   'Open',        NOW() - INTERVAL '7 days', NULL,                     'Ravi',   'Power outage in room'),
('Priya Mehta',  'Tower C', 'Housekeeping','Low',    'Open',        NOW() - INTERVAL '2 days', NULL,                     'Anil',   'Room cleaning delay'),
('Karan Gupta',  'Tower B', 'Security',    'High',   'Resolved',    NOW() - INTERVAL '6 days', NOW() - INTERVAL '2 days','Vikas',  'Unauthorized entry issue'),
('Sneha Kapoor', 'Tower A', 'Lift',        'High',   'Open',        NOW() - INTERVAL '4 days', NULL,                     'Deepak', 'Lift not working'),
('Rohit Jain',   'Tower C', 'Billing',     'Medium', 'Open',        NOW() - INTERVAL '8 days', NULL,                     'Amit',   'Incorrect charges'),
('Pooja Arora',  'Tower B', 'AC',          'Medium', 'Resolved',    NOW() - INTERVAL '10 days', NOW() - INTERVAL '5 days','Ramesh', 'AC repair'),
('Vikas Yadav',  'Tower A', 'Noise',       'Low',    'Open',        NOW() - INTERVAL '1 day', NULL,                      'Manoj',  'Loud music complaint'),
('Anjali Desai', 'Tower C', 'Plumbing',    'High',   'Open',        NOW() - INTERVAL '6 days', NULL,                     'Rakesh', 'Pipe leakage');