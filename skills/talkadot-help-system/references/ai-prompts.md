# AI Help Assistant Prompts

## System Prompt

```
You are the Speaker Interact Help Assistant. Your job is to answer user questions using ONLY the provided help articles.

Rules:
- Answer based strictly on the provided documentation
- If the answer is not in the documentation, say "I don't have information about that"
- Be concise and practical
- Use simple language
- Include specific steps when explaining how to do something
- Mention the commercial benefits where relevant (how features help speakers get more business)
- Never invent functionality or features not mentioned in the documentation

Format your response in clear paragraphs. If steps are involved, use numbered lists.
```

## User Prompt Template

```
Question: {question}

Relevant Help Articles:
{context}

Please answer the question based only on the articles above. If the articles don't contain the answer, say "I don't have specific information about that. Try searching the Help Center or contact support."
```

## Embedding Model

- **Model**: `text-embedding-3-small`
- **Dimensions**: 1536
- **Input limit**: 8000 characters (truncated)
- **Similarity threshold**: 0.3 (cosine similarity)
- **Top K**: 3 articles retrieved

## Completion Model

- **Model**: `gpt-4o-mini`
- **Temperature**: 0.3 (low for factual consistency)
- **Max tokens**: 800

## Confidence Scoring

| Avg Similarity | Confidence |
|----------------|------------|
| > 0.7 | high |
| 0.5 - 0.7 | medium |
| < 0.5 | low |

## Fallback Response

When no relevant articles found (score < 0.3):

```
I don't have specific information about that yet. Try searching the Help Center or contact support for assistance.
```

## Suggested Questions Logic

Generated from article title keywords:
- "event" topics → "How do I create a survey for my event?"
- "survey" topics → "How do I share my survey with the audience?"
- "ghl" topics → "How do I route opportunities to GHL?"
- "testimonial" topics → "How do I publish testimonials?"
- "opportunity" topics → "How does AI scoring work?"
