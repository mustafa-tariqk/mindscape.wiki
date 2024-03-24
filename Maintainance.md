# **Mindscape Maintainance Guide**

**Authors:** [Mustafa Tariq](http://github.com/mustafa-tariqk), [Khoa Nguyen](https://github.com/BasicallyOk)

## **Key Principles**

* Optimize effort upfront to minimize troubleshooting later.
* Adhere to the project's pull request (PR) template for detailed guidance.

## **Development Practices**

* **Always Use Pull Requests:** Direct pushes to `main` bypass safeguards. Create PRs for collaborative review and integrated testing `.github/pull_request_template.md`.
* **Ensure All Tests Pass:** Do not merge PRs with failing tests. Strive to deliver production-ready, bug-free code. Tests can be located for the server in `server/tests`. For frontend we do not have a testing pipeline. So just run the frontend and ensure that it looks how you'd like.

## **Production Troubleshooting**

* **Downtime:**
    * Investigate via SSH – check Docker containers (`docker compose up --build -d`).
    * Review recent PRs to assess potential issues; consider rollbacks.
* **Slowness:**
    * Monitor resource utilization. Scale server as needed.
    * Consider upgrading your domain beyond free DNS services for improved routing.
* **Cost Management:**
    * Employ fixed-cost resources (VM, domain) and impose spending limits where applicable.
    * Consider alternative cloud providers for potential cost optimization.

## **Feature Management**

* **Removal:** Prioritize removing frontend calls to deprecated features for ease of reversal, then proceed to backend cleanup.
* **Addition:**  Implement and test backend functionality extensively before focusing on frontend styling.
* **Change:**  Test thoroughly on a development environment. Submit a PR for review after adapting both frontend and backend.

## **Common Changes**

* **Language Model Updates:**
    * Modify `llm` and `llm_embedder` in `server/controllers/utils/ai.py`.
    * Refer to LangChain documentation: [https://python.langchain.com/docs/integrations/components](https://python.langchain.com/docs/integrations/components)
    * Explore Hugging Face's prompting guide for refinement: [https://huggingface.co/docs/transformers/main/en/tasks/prompting](https://huggingface.co/docs/transformers/main/en/tasks/prompting)
    * Review model selection rationale: [https://github.com/mustafa-tariqk/mindscape/issues/23#issuecomment-1936730018](https://github.com/mustafa-tariqk/mindscape/issues/23#issuecomment-1936730018)

## **Customization**

* **Disclaimer:** Update `client/public/disclaimer.txt` as needed.
* **Aesthetics:**
    * Modify CSS: `client/src/style.scss` and `client/src/index.scss` (global), or component-specific .scss files.
    * Edit React components in `client/src/components/` and `client/src/pages/` for layout and content changes.
    * Replace images in `client/src/img/`.

## **Future Recommendations**

* **Managed Database:** Consider a service like DigitalOcean's Managed PostgreSQL for enhanced robustness and reliability.
* **Language Model Agility:** See "Common Changes" section.
* **Security Enhancements:**
    * Use UUIDs for database IDs.
    * Leverage Google User IDs for authentication.
    * Restrict requests based on chat type for privacy.

## **Database Seeding**

* Adapt to database changes by deleting `.db` in `server/instances/` and restarting the application (note: this currently erases existing data).

## **Multi-Language Support**

* **Infrastructure:** Supports multiple languages with appropriate models and word frequency data.
* **Requirements:**
   * Word frequency CSV (see example: [https://www.kaggle.com/datasets/rtatman/english-word-frequency/](https://www.kaggle.com/datasets/rtatman/english-word-frequency/))
   * Seed language and dataset in `models.create_app()`. Ensure alignment with NLTK libraries.
* **NLTK Gaps:** Implement custom tokenizers and stop word lists as needed.

## **Chat Categorization**

**Metrics:**  Employs SI units (kg for weight, cm for height).

**Customization:**
1. Modifying the schema as instructed in `server/ai.py/handle_submission()`
2. Modifying the Chats_Categories database model accordingly in `server/models.py`
3. Modify the process of writing to the database. (TBA, yet to be implemented)
4. Re-seed the database (will delete existing submissions made using this app).
