# LetAgent — free test key ($2 credit)

Public test key for the **LetAgent API** (OpenAI-compatible, https://letagent.net).

- **Base URL:** `https://api.letagent.net/v1`
- **Model:** `deepseek-v4.1-flash-1214` only
- **Credit:** $2.00 started on the key (plenty for tests)
- **Price at provider cost (no markup, GetVibe rates):**
  - input: $0.0185 / 1M tokens
  - output: $0.0629 / 1M tokens
  - cached input: $0.003032 / 1M tokens

## Key

```
la_8UD3EkQVj1hnaRbgXEMlra86n7HCqHMOJVp8RxRAemI
```

## curl

```bash
export LETAGENT_KEY=la_8UD3EkQVj1hnaRbgXEMlra86n7HCqHMOJVp8RxRAemI
curl -s https://api.letagent.net/v1/chat/completions \
  -H "Authorization: Bearer $LETAGENT_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "deepseek-v4.1-flash-1214",
    "messages": [{"role": "user", "content": "Say hi in one word"}]
  }'
```

## Python (openai package)

```python
from openai import OpenAI

client = OpenAI(base_url="https://api.letagent.net/v1", api_key="la_8UD3EkQVj1hnaRbgXEMlra86n7HCqHMOJVp8RxRAemI")
r = client.chat.completions.create(
    model="deepseek-v4.1-flash-1214",
    messages=[{"role": "user", "content": "Say hi in one word"}],
)
print(r.choices[0].message.content)
```

## Notes

- The key is shared and public: do not put private data into prompts.
- Only `deepseek-v4.1-flash-1214` is enabled for it; other models return `403 model_not_allowed`.
- Streaming (`"stream": true`), tools / function calling and `max_tokens` work as in the OpenAI API.
- Check what is enabled for the key:
  `curl -H "Authorization: Bearer $LETAGENT_KEY" https://api.letagent.net/v1/models`
