So here's how things work after the PR.

1. `pip install -r requirements.txt`
2. Upload a .env file to the server directory.
3. run `flask run -p 8080` in the server directory
4. wait for it to install phi2 (the huggingface model)
5. To make api calls, navigate to the route with your browser. Make sure to go to the root `/` first to make an account/login with the neuma mindscape credentails in the Discord.
6. Peep the sqlite db to ensure things are happening properly

ping @mustafa-tariqk on discord if any issues persist.