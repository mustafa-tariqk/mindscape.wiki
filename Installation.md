Main Author: [Khoa Nguyen](https://github.com/BasicallyOk), [Mustafa Tariq](https://github.com/mustafa-tariqk)

# Prerequisites:
1. [OpenAI Account](https://platform.openai.com): Make sure to make an API key and store securely.
2. [Digital Ocean Account](https://cloud.digitalocean.com)
3. [GCP Account](https://developers.google.com/identity/sign-in/web/sign-in) save credentials, allows you to use sign in with Google.
4. [Create a droplet in control panel](https://docs.digitalocean.com/products/droplets/how-to/create/), choose a password vs an ssh key. Store the IP address + password as github repo secrets as `HOST` and `PASSWORD` respectively.
5. SSH into droplet (click console button to launch terminal session), run `sudo ufw allow 80 443`, this exposes the ports
6. [Create GitHub Deployment Key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/managing-deploy-keys)
7. [Get a DNS](https://www.duckdns.org) (Getting a domain gives you this and step below)
8. Get ssl certificate with `sudo certbot certonly --standalone -d <your-domain-name>` 
9. Go into GCP `API & Services -> Credentials` and allow authorized Javascript origins to localhost:8080/3000/your url and authorized redirect URIs to your-url/login/google/authorized + your-url/login + all the Javascript origins appended with /login/google/authorized and /login
10. Clone the repo on github, copy the .pem files made with step 9 into the server directory.
11. [Install docker](https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-on-ubuntu-20-04)
12. Place a .env file in project root (not client or server) with this format (note that "" is a stand-in for strings and 0 is stand-in for numbers):
```
CLIENT_PORT=0
SERVER_PORT=0
SERVER_URL=""
GOOGLE_CLIENT_ID=""
GOOGLE_CLIENT_SECRET=""
FLASK_SECRET_KEY=""
OAUTHLIB_INSECURE_TRANSPORT=0
OPENAI_API_KEY=""
# Org key if applicable
```
9. Inside root, run `docker compose up --build -d`, then leave the session.

# Set up Deployment environment
The program must run in this test for deployment to work. Always make sure this is the final step in the PR.
1. Get docker. Make sure `docker compose` is available. Easiest method is install the Docker Desktop app if you are on Mac/Windows. `sudo apt install docker` should be sufficient on Linux. `brew install --cask docker` on MacOS, assuming brew is installed.
2. Upload a .env file to root.
3. Go to root. Run `docker compose up --build -d`. The `-d` flag runs it on headless mode, which disables logging into console. The `--build` flag is unnecessary unless anything was updated in the code.
4. Client and Server will be available on http://localhost:3000 and http://localhost:8080, respectively.
5. Kill all docker containers with `docker kill $(docker ps -qa)` if on headless mode. Otherwise go to the console and ctrl+c as usual.

# Make update to either container (Development)
1. Kill any specific container with `docker kill client` or `docker kill server`. This allows for updating the code.
2. Rebuild either container after update with `docker build ./client` or `docker build ./server`.
3. Run the updated container with either `docker run client` or `docker run server`.

# Set up server from scratch
There are some known issues with dotenv if set up in this manner on Windows (Linux will work perfectly fine). It is highly recommended that you set up the server as detailed in [Make update to either container](https://github.com/mustafa-tariqk/mindscape/wiki/Installation#make-update-to-either-container-development) instead.
1. Navigate to `/server`
2. `pip install -r requirements.txt`
3. Upload a .env file to the server directory.
4. run `flask run --host=0.0.0.0 -p 8080` in the server directory. The host option is absolutely necessary depending on computer.
5. Peep the sqlite db to ensure things are happening properly

# Set up client from scratch

1. Navigate to `/client`
2. `npm install`
3. `npm run build`
4. `npm run start`
4. You can now find website at whatever link the terminal tells you.


