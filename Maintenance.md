Main Author: [Mustafa Tariq](http://github.com/mustafa-tariqk), [Khoa Nguyen](https://github.com/BasicallyOk)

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