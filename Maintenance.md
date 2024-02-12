Main Author: [Mustafa Tariq](http://github.com/mustafa-tariqk)

# Multi Language Support

## Current Infrastructure
As the project currently stands, only 1 language is supported (English). However, we have put some thoughts into designing the backend so that multi-language support could be implemented easily in the future:
- The Chat functionalities will work with multiple language out of the box, given that the model being used supports it.
- The Analytics calculations is designed to handle multiple languages. Only requirement is a database containing word frequency such as [this English Word frequency dataset](https://www.kaggle.com/datasets/rtatman/english-word-frequency/). 

## Requirements
- A csv file containing word frequency in a format similar to [this English Word frequency dataset](https://www.kaggle.com/datasets/rtatman/english-word-frequency/). Place this file in `server/data/`
- Seed the language and the word frequency in `models.create_app()`. 
