## mistralcli.sh

mistralcli.sh is a small Bash command-line script that sends a user prompt to the Mistral Chat Completions API and prints the model's reply. The script reads a prompt from stdin, sends a POST request to the configured API endpoint using curl, and extracts the returned message text with jq.

Usage
1. Open the script and set your API key in the API_KEY variable.
2. Ensure curl and jq are installed: `sudo apt install curl jq`
3. Run the script: `./mistralcli.sh` and enter your prompt when prompted.

Notes
- The script uses the "mistral-medium" model and the endpoint `https://api.mistral.ai/v1/chat/completions`.
- Keep your API key secret; do not commit it to version control.
- This is a minimal example intended for local testing; adapt error handling and security for production use.

Models
- You can also use "mistral-tiny" or "mistral-small" by changing the "model" field in the script (replace "mistral-medium" with the desired model).
- Differences (trade-offs):
  - mistral-tiny: smallest, fastest and lowest-cost option. Lower output quality and capability; good for simple tasks, very low-latency use, or constrained environments.
  - mistral-small: balanced option with better quality than tiny, moderate latency and cost. Good for general-purpose tasks where speed and cost matter.
  - mistral-medium: highest quality among these, higher compute, latency and cost. Best for more complex or nuanced prompts where output quality matters.
- Choose a model based on your needs (quality vs. latency vs. cost) and test outputs for your workload.