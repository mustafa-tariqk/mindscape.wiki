Main Author: [Connor Killingbeck](https://github.com/ComeOnConMan)

# Limitations

## Main Limitations

### LLM Based Analytics 💭

The model used in our product can summarize a submission as generically, such as "The author talks about their experience with psychedelics". While simple, this comes with the issue that submission such as this are not very expressive or complex, leading to a lack of context. As our Rewards use this generalized data, this can sometimes cause generalized results. Additionally, the LLM is not perfect in it's understanding, and as such it may produce results which are incorrect or hard to understand.

## RAM Constraints 🐏
The clustering process done to find similarities between submissions is currently very expensive. The process takes a large amount of RAM, and while not an issue at this point in time, but should the database get too large in scale, there will be speed concerns.

### Token Count per Submission 🥇

Continuing off of the above, there is also a limit to how many tokens we can use within the model itself. In essence, what this means is that we are relying on the contributor to be concise and accurate with their messages. When parsing and handling data to send to an AI, the AI can only "remember" so much, and as such, very long all over the place submissions may find that the final parts of their submission are not brushed on when they get to the rewards section. Such a limit is dictated by many factors, such as model speed, hardware components, and technological advancement. At current, the number of tokens we have at our disposal should be more then enough for the average contribution.

### No Cookies 🍪

It is important to note that our website does not utilize cookies. The pipeline is one way through with no going backwards in steps for the user. Users log in, create a new chat, and when they submit it they are brought to the results screen.

### Randomized Reward 📊

In terms of intentionally implemented randomness, the WordCloud is implemented in such a way that the words are randomly placed with random colors, within bounds. As such, if a users submission uses exclusively long and complex words (for example, they only copy paste the top 25 longest words in the English language), not all the words may be visible inside of the WordCloud, as they may not all fit inside the canvas.

### Notable Edge Cases 🗻

While edge cases have been tested extensively, how we handle them could be seen as a limitation. Should a user make a chat with the AI and then instantly hit submit, or should they not put in enough information, the rewards page will simply not generate anything. This is intentional, as all rewards resources check to see if the available data is sufficient before calculation, but it could have been possible to have temporary data or a "not enough data" exception. In reality, virtually all submissions will have enough data to generate front end rewards from.

## Security Measures

### Login Functionality 🤵

While at first we did not want to implement a required login feature due to privacy concerns, we later decided that as a security measure against spam submissions, we would requires contributors to put in a valid email, that we will use to link their submissions to. It should be noted that we do not and will not use this email for any actions other then linking to a chat.

### Chat Pipeline 🛢

The chat pipeline, as previously mentioned, constitutes logging in, chatting with the bot, and then receiving your reward. This pipeline is intentional, as should someone simply try to force their way to the rewards screen, they will not be able to. This means that the only way through the pipeline is through creating a new chat after login in, with a new and specific chat ID. Security wise, this mean a great deal, as we can confirm that every submission is a single instance while not having to worry about partial submissions, multiple versions of the same submission, or people viewing other peoples rewards pages by mistake.

## Front End Specific Limitations

### Text Field Handling 📱

While a great deal of effort has gone into the text fields and their overflowing methods, it should be stated that there are some alternatives that could have been implemented. Mainly, the text field pertaining to the "send" box is a single line textbox that sans from the left to the send box. While it could have been possible to make the field scale to the size of the send box, issues arose with window scaling's and the textbox being usable.

## Privacy and Feedback

### Previously Stated 🕒

As noted above in the previous sections, google authentication is only to make sure the user has a valid google account.
Additionally, submission rewards are only available to users a single time per submission, this is to make sure that their entire are protected from viewing from other users.

### Feedback Form 📃

Finally, our bot is by no means perfect. It is filled with errors, mistakes, and strange quirks, as all programming projects are. As such, should any more notable limitations or issues arise, we have added a google form linked to the Neuma mindscape google account. As such, users can submit feedback for the product to the google form, whereas owners and developers will be able to see both likes and dislikes, wants and needs of users immediately after they submit their conversation with the bot.