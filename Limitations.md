Main Author: [Connor Killingbeck](https://github.com/ComeOnConMan)

# Limitations

### LLM Based Analytics

As with anything that is based on AI models, there is always a risk of misinterpretation. All of the resulting rewards, and the data they are constructed from all originate from an LLM output. There exists situations in which contributor submissions where as the submission might be seen as generic, confusing, or overcomplex in the eyes of the model. This particular issue is especially prevalent with experience clustering, in which key attributes of a contributors story are used to compare to a cluster of common attributes. A users story may be seen as overly simple or complex, causing strange results. The model can only cast a net of such a size and with a certain amount of certainty, and as such, it may simply "be stupid" with specific inputs. As such, rewards and other data showcased to the used at the end of the process may be strange, incorrect, or worst of all, random.

### Token Count per Submission

Continuing off of the above, there is also a limit to how many tokens we can use within the model itself. In essence, what this means is that we are relying on the contributor to be concise and accurate with their messages. When parsing and handling data to send to an AI, the AI can only "remember" so much, and as such, very long all over the place submissions may find that the final parts of their submission are not brushed on when they get to the rewards section. Such a limit is dictated by many factors, such as model speed, hardware components, and technological advancement. At current, the number of tokens we have at our disposal should be more then enough for the average contribution.

### Chat ID Centered Design

In order to keep things clean and easy, and for security reasons (see the security section for more on this specifically), our pipeline relies on a single "Chat ID" for all calls to the backend. Essentially, when the user signs in and a new chat is created with the bot, a unique id is made. This ID is where the users submission data is stored, and using this ID, we can access backend analytics data. Once a user is done conversing, this ID is passed to the rewards screen, and the backend uses the data found in the database at said ID to create graphs. The limitation here is that this ID is only available in 1 instance at creation, which while intentional, refreshing may also make the data available at that submission unavailable to the user.

### Randomized Rewards

When the backend Analytics and the frontend charts work together to generate rewards, there is a slight amount of randomness involved. There is randomness in the previously mentioned LLM interpretation, meaning that the same sentence in meaning but written differently will result in different values being returned. In terms of intentionally implemented randomness, the WordCloud is implemented in such a way that the words are randomly placed with random colors, within bounds. As such, if a users submission uses exclusively long and complex words (for example, they only copy paste the top 25 longest English words), not all the words may be visible inside of the WordCloud. While the WordCloud prioritizes trying to fit all the words, sometimes that is not possible, and it will then switch to trying to place all key words in a way that is visually pleasing instead.

### Notable Edge Cases

While edge cases have been tested extensively, how we handle them could be seen as a limitation. Should a user make a chat with the AI and then instantly hit submit, or should they not put in enough information, the rewards page will simply not generate anything. This is intentional, as all rewards resources check to see if the available data is sufficient before calculation, but it could have been possible to have temporary data or a "not enough data" exception. In reality, virtually all submissions will have enough data to generate front end rewards from.

# Security Measures

### Login Functionality

While at first we did not want to implement a required login feature due to privacy concerns, we later retooled this into something great that was also able to maintain contributor privacy. Our current system requires users to log in with an official google account, but does not do anything other then check if the log in attempt was successful. Nothing is tracked or linked to the google account used. This is great, as it maintains user privacy, while also putting up a defense against spammers. We only care that a valid google account exists, and do nothing more with it. While someone could continuously spam with the same account, the process of doing so while needing to log in every time will be longer, and as such, dissuade people from "trolling".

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