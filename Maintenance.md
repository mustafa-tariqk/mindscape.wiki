Main Author: [Mustafa Tariq](http://github.com/mustafa-tariqk), [Khoa Nguyen](https://github.com/BasicallyOk)

# Ground rules
Do more work now to save yourself from doing more work later. Especially if that means that production is down and you don't know what went wrong. For a more extensive list look at the PR template.

## Do NOT push to main
Pushes to main go right to deployment, and offer no protections if broken code is sent. Always make a pull request in accordance to the PR template and work with a team member to review your code.

## Make new tests, ensure all pass
Don't merge a PR unless you see that all tests are passing. If you don't make tests, you risk not knowing what the issue is. If tests aren't passing you're willingly sending code that will crash production.

# Production
## Down
There can be many reasons for this. If this ever happens your best bet will be to ssh into the Virtual Machine and start investigating. Are all the docker containers running? Sometimes a simple restart with `docker compose up --build -d` may fix everything. Examine the last PR made into main, consider rolling back to see if new changes introduced any bugs prod side.

## Slow
Along with advice from prod being down, you can provision more resources to the Virtual Machine, do this if you see % utilization being high in the dashboards. If you're using duckDNS, know routing is slow due to the fact that it's a free service. Using a "real domain" is far better.

## Expensive
If limits are set this should never be the case. The VM has a fixed cost, getting a domain will have a fixed cost, and if you set a limit to your OPENAI account, that'll have a fixed cost as well. To spend less on the VM, you can downgrade it. You may also migrate to a different service, our code is cloud agnostic.

Simply follow the installation steps on a different server. Make sure to copy the sqlite database over. There are multiple ways to do this, but I like creating a simple webserver with `python3 -m http.server -b 127.0.0.1 8080`, and using a `wget` command to download the file.


# Features

## Removal
I recommend removing all frontend calls to whatever backend feature first. This is less work, and it's easier to go back to adding it if you feel there's a mistake. After the frontend calls to the feature have been gone a while. Rip out the backend API calls for it as well.

## Addition
The opposite is true for addition in my opinion. Getting started on backend first will allow more testing before it is able to be looked at by any customers of the platform. After that's done work on styling it and making it look nice on frontend.

## Change
Test the change thoroughly on a dev machine before thinking about sending it to prod. Depending on the change you'll have to both edit the frontend and backend code otherwise one or the other may not work. After thorough testing, send a PR to main and have a team member review.


# Seeding the Database
As changes to the database are made, in order to keep the app running, you must re-seed the database to apply those changes. Currently, seeding the database is destructive and will remove any submission made using the app. All you need to do is run the app after deleting the `.db` file in `server/instances/`
# Multi Language Support
## Current Infrastructure
As the project currently stands, only 1 language is supported (English). However, we have put some thoughts into designing the backend so that multi-language support could be implemented easily in the future:
- The Chat functionalities will work with multiple language out of the box, given that the model being used supports it.
- The Analytics calculations is designed to handle multiple languages. Only requirements is a database containing word frequency such as [this English Word frequency dataset](https://www.kaggle.com/datasets/rtatman/english-word-frequency/) and that the language is supported by NLTK. 

## Requirements
- A csv file containing word frequency in a format similar to [this English Word frequency dataset](https://www.kaggle.com/datasets/rtatman/english-word-frequency/). Place this file in `server/data/`
- Seed the language and the word frequency in `models.create_app()`. Ensure the language name used is consistent with the output of `nltk.corpus.stopwords.fileids()` and `nltk.corpus.punkt.fileids()`, which provides the stop words library and the tokenizer, respectively.

## For Languages not Supported by NLTK
If such a rare case occurs, you need to wrap the the NLTK tokenizer and stop words library within 2 different functions, where you can check if the language is supported by NLTK or not. If not, custom stop words and tokenizers can be implemented there.

Potentially, one can also provide these in a format NLTK supports in its data folder.

# Chat Categorization
## Metrics
All categories will use SI units. That is, weight will be in kg, and height will be in cm (instead of the standard m)

## Customizing Categories
More categories can be added at your command, however, the current process can be complicated and destructive (streamlining it is part of our backlog). Therefore, special consideration has to be made before this can be done (preferably it is done before it is shipped). The steps required are:
1. Modifying the schema as instructed in `server/ai.py/handle_submission()`
2. Modifying the Chats_Categories database model accordingly in `server/models.py`
3. Modify the process of writing to the database. (TBA, yet to be implemented)
4. Re-seed the database (will delete existing submissions made using this app).