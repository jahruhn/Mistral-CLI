#!/bin/bash

# API key (replace with your own key)
API_KEY="APIKEY"
API_URL="https://api.mistral.ai/v1/chat/completions"

# Prompt the user for input
read -p "Enter your prompt: " prompt

# Send the request to the API (you can use curl or any HTTP client)
response=$(curl -s -X POST "$API_URL" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "{
    \"model\": \"mistral-medium\", # or another model like mistral-tiny, mistral-small
    \"messages\": [
      {\"role\": \"user\", \"content\": \"$prompt\"}
    ]
  }")

# Display the response
echo -e "\nMistral's response:"
echo "$response" | jq -r '.choices[0].message.content'
