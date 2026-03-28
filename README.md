# Track 3 – AI-Powered Support Ticket Query System using AlloyDB AI Natural Language

## Project Overview
This project demonstrates how AlloyDB AI Natural Language can be used to enable natural language querying on a custom PostgreSQL dataset without requiring users to write SQL manually.

The solution uses a custom dataset of resident support tickets stored in AlloyDB for PostgreSQL. Users can ask plain English questions related to unresolved complaints, priority trends, and aging issues. AlloyDB AI Natural Language interprets the query, generates SQL, and returns relevant results.

A lightweight FastAPI application has been built to expose the solution through API endpoints and deployed on Google Cloud Run for testing and demonstration.

## Use Case
Querying resident support tickets in natural language to identify unresolved issues, priority trends, and aging complaints.

## Problem Statement
Business and operations teams often need access to structured database insights, but querying PostgreSQL requires SQL knowledge. This creates dependency on technical teams and slows down operational decision-making.

This project solves that problem by enabling natural language interaction with support ticket data using AlloyDB AI Natural Language.

## Solution Summary
The system allows users to:
- Ask support-ticket-related questions in plain English
- Convert natural language into SQL using AlloyDB AI
- Execute the SQL query against AlloyDB
- Return relevant results instantly

## Architecture
User → FastAPI App → AlloyDB AI Natural Language → SQL Generation → AlloyDB PostgreSQL → Results

## Tech Stack
- AlloyDB for PostgreSQL
- AlloyDB AI Natural Language
- Python
- FastAPI
- Uvicorn
- psycopg
- Google Cloud Run

## Project Structure
```text
track3-alloydb-support-ticket-nl-query/
├── main.py
├── requirements.txt
├── .gitignore
├── .env.example
├── README.md
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_seed_data.sql
│   └── 03_sample_queries.md
├── screenshots/
└── docs/

## Live Demo

**Service URL:**  
https://track3-alloydb-api-356533808242.us-central1.run.app

### Available Endpoints

#### 1. Root Endpoint
**URL:**  
https://track3-alloydb-api-356533808242.us-central1.run.app/

**Description:**  
Checks if the application is running.

**Response:**
```json
{"message":"Track 3 AlloyDB Support Ticket Query API is running"}

## How to test
curl https://track3-alloydb-api-356533808242.us-central1.run.app/
curl https://track3-alloydb-api-356533808242.us-central1.run.app/health
curl https://track3-alloydb-api-356533808242.us-central1.run.app/sample/open-high-priority