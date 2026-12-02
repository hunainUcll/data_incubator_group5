# This is the baseline
Ask the 12 questions from test_questions.md to the bare model, with no documents attached. 

## What was done for each question:

- A new chat for every question. Otherwise earlier answers leak into later ones.
- Nothing is attached. 
- Web search and memory off; both are off by default.
- A low temperature: 0.1. 
- Use the same model and settings you'll use for RAG later, otherwise the comparison means nothing.
    - llama3.2:3b
- Context added to each question: "We are studying Steven Skiena's Data Science lecture slides (L5 Correlation, L10 Statistical Significance)."
    - -> The plain model should not know what this is -> hallucinations?