### Connecting the Frontend to the Backend
1. **Server Setup**:
   - Navigate to the server directory: `cd server`
   - Install server dependencies: `pip install -r requirements.txt`
   - Activate the Python virtual environment:
     ```
     python3 -m venv venv
     source venv/bin/activate
     ```
   - Adjust Google login settings as per your testing needs (enable or disable `app.config["TESTING"] = True`).
   - Start the server with `flask run -p 8080` or `flask run --host=0.0.0.0 -p 8080`.

2. **Client Setup**:
   - Open a new terminal and navigate to the client directory: `cd client`
   - Start the client application: `npm start`

This setup ensures that any modifications made on the frontend are properly reflected and integrated with the backend, facilitating a seamless development process. Remember, it's crucial for the frontend to connect with the backend for changes to be visible and functional.
