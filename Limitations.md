Main Author: [Connor Killingbeck](https://github.com/ComeOnConMan)

### Jotting Down Limitations

make sure you hit the fact that the LLM's output is responsible for analytics, so you might just get unlucky. For example, with experience clustering, the main issue is that some erowid's submissions are very generic, or the LLM is simply stupid and oversimplify

for limitations I suppose we can also mention the token count per submission

(i.e. navigating to a diff users chat page by using their id in a query)

Rewards are based on random placements and per submission, so its possible to not have all the words on the page

Instantly spamming submit without doing anything, while and edge case that was handled, still uploads and gives temporary data

### Security Measures Taken

Login functionality is required

Go from login to chat to reward in a forced sequence

Every chat is unique and has its own unique id, which is passed through the system and used

Admin/researcher roles required to view secure information

### Privacy

google auth is only required for login, and is never tracked. It essence, its just to confirm a google account exists and nothing more, this is to avoid spammers

Chat id is only used once. you can see your submission rewards one time and then never again. This is to protect from mistakes where your data is shown to someone else





