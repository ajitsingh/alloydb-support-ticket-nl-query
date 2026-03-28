CREATE TABLE IF NOT EXISTS support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    resident_name VARCHAR(100) NOT NULL,
    property_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    priority VARCHAR(20) NOT NULL CHECK (priority IN ('High', 'Medium', 'Low')),
    status VARCHAR(30) NOT NULL CHECK (status IN ('Open', 'Resolved', 'In Progress')),
    created_at TIMESTAMP NOT NULL,
    resolved_at TIMESTAMP NULL,
    assigned_to VARCHAR(100),
    issue_summary TEXT NOT NULL
);