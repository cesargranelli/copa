# DOCUMENTATION

## Overview
Copa is a project designed to provide users with a seamless experience in managing their tasks.

## Features
- User Authentication
- Task Management
- Notifications
- Reporting

## Technical Stack
- Frontend: React
- Backend: Node.js, Express
- Database: MongoDB
- Deployment: Heroku

## Installation
1. Clone the repository: `git clone https://github.com/cesargranelli/copa.git`
2. Navigate to the project directory: `cd copa`
3. Install dependencies: `npm install`
4. Start the application: `npm start`

## Usage
Ensure you have Node.js and MongoDB installed. Access the application via `http://localhost:3000` after starting.

## Architecture
The project follows a modular architecture, separating concerns between the frontend and backend, facilitating scalability and maintenance.

## API Reference
### Authentication
- POST /api/auth/login
- POST /api/auth/register

### Tasks
- GET /api/tasks
- POST /api/tasks
- PUT /api/tasks/:id
- DELETE /api/tasks/:id

## License
This project is licensed under the MIT License.
