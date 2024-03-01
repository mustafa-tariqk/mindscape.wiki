Main Author: [Khoa Nguyen](https://github.com/BasicallyOk), [Mustafa Tariq](https://github.com/mustafa-tariqk)

# Prerequisites:
1. [OpenAI Account](https://platform.openai.com): Make sure to make an API key and store securely.
2. [Digital Ocean Account](https://cloud.digitalocean.com)
3. [Create a droplet in control panel](https://docs.digitalocean.com/products/droplets/how-to/create/)

# Set up Deployment environment
1. Get docker. Make sure `docker compose` is available. Easiest method is install the Docker Desktop app if you are on Mac/Windows. `sudo apt install docker` should be sufficient on Linux.
2. Upload a .env file to root.
3. Go to root. Run `docker compose up --build -d`. The `-d` flag runs it on headless mode, which disables logging into console. The `--build` flag is unnecessary unless anything was updated in the code.
4. Client and Server will be available on http://localhost:3000 and http://localhost:8080, respectively.
5. Kill all docker containers with `docker kill $(docker ps -qa)` if on headless mode. Otherwise go to the console and ctrl+c as usual.

# Make update to either container (Development)
1. Kill any specific container with `docker kill client` or `docker kill server`. This allows for updating the code.
2. Rebuild either container after update with `docker build ./client` or `docker build ./server`.
3. Run the updated container with either `docker run client` or `docker run server`.

# Set up server from scratch

1. `pip install -r requirements.txt`
2. Upload a .env file to the server directory.
3. run `flask run -p 8080` in the server directory
4. wait for it to install phi2 (the huggingface model)
5. To make api calls, navigate to the route with your browser. Make sure to go to the root `/` first to make an account/login with the neuma mindscape credentails in the Discord.
6. Peep the sqlite db to ensure things are happening properly


