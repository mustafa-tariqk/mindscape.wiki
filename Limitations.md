Main Author: [Connor Killingbeck](https://github.com/ComeOnConMan)

# Limitations

### LLM Based Analytics

The model used in our product can summarize a submission as generically, such as "The author talks about their experience with psychedelics". While simple, this comes with the issue that submission such as this are not very expressive or complex, leading to a lack of context.

### Token Count per Submission

Continuing off of the above, there is also a limit to how many tokens we can use within the model itself. In essence, what this means is that we are relying on the contributor to be concise and accurate with their messages. When parsing and handling data to send to an AI, the AI can only "remember" so much, and as such, very long all over the place submissions may find that the final parts of their submission are not brushed on when they get to the rewards section. Such a limit is dictated by many factors, such as model speed, hardware components, and technological advancement. At current, the number of tokens we have at our disposal should be more then enough for the average contribution.

### No Cookies

It is important to note that our website does not utilize cookies.

### Randomized Rewards

When the backend Analytics and the frontend charts work together to generate rewards, there is a slight amount of randomness involved. There is randomness in the previously mentioned LLM interpretation, meaning that the same sentence in meaning but written differently will result in different values being returned. In terms of intentionally implemented randomness, the WordCloud is implemented in such a way that the words are randomly placed with random colors, within bounds. As such, if a users submission uses exclusively long and complex words (for example, they only copy paste the top 25 longest English words), not all the words may be visible inside of the WordCloud. While the WordCloud prioritizes trying to fit all the words, sometimes that is not possible, and it will then switch to trying to place all key words in a way that is visually pleasing instead.

### Notable Edge Cases

While edge cases have been tested extensively, how we handle them could be seen as a limitation. Should a user make a chat with the AI and then instantly hit submit, or should they not put in enough information, the rewards page will simply not generate anything. This is intentional, as all rewards resources check to see if the available data is sufficient before calculation, but it could have been possible to have temporary data or a "not enough data" exception. In reality, virtually all submissions will have enough data to generate front end rewards from.

# Security Measures

### Login Functionality

While at first we did not want to implement a required login feature due to privacy concerns, we later decided that as a security measure against spam submissions, we would requires contributors to put in a valid email, that we will use to link their submissions to.

### Chat Pipeline

The chat pipeline, as previously mentioned, constitutes logging in, chatting with the bot, and then receiving your reward. This pipeline is intentional, as should someone simply try to force their way to the rewards screen, they will not be able to. This means that the only way through the pipeline is through creating a new chat after login in, with a new and specific chat ID. Security wise, this mean a great deal, as we can confirm that every submission is a single instance while not having to worry about partial submissions, multiple versions of the same submission, or people viewing other peoples rewards pages by mistake.

### Administrative Roles and Measures

As it stands, we have implemented roles for Administrators to both deal and manage the product provided. Users are required to be an Administrator in order to see and manage other administrators and users, as well as to make specific calls to protected functions inside the API.

# Privacy and Feedback

### Previously Stated

As noted above in the previous sections, google authentication is only to make sure the user has a valid google account.
Additionally, submission rewards are only available to users a single time per submission, this is to make sure that their entire are protected from viewing from other users.

### Feedback Form

Finally, our bot is by no means perfect. It is filled with errors, mistakes, and strange quirks, as all programming projects are. As such, should any more notable limitations or issues arise, we have added a google form linked to the Neuma mindscape google account. As such, users can submit feedback for the product to the google form, whereas owners and developers will be able to see both likes and dislikes, wants and needs of users immediately after they submit their conversation with the bot.