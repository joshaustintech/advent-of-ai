# Configuration
- Provider: GitHub Copilot
- Model: GPT 4o
### Prompt
```txt
---

**Prompt:**

Generate a single Christmas-themed "fortune" chosen randomly from the following moods: grumpy, poetic, festive, sarcastic, or mysterious. Include simple but readable ASCII art that matches the theme and mood. Space the borders evenly so they appear aligned in a terminal. Use emojis sparingly if they enhance the art. The output must contain only the fortune and nothing else. For example:

+---------------------------+
|   <ASCII art matching     |
|   the mood and theme>     |
|                           |
|   <The fortune text>      |
+---------------------------+


Use this structure for the output consistently.
If a row's size does not match the others, fix it and check the length until it is correct on ALL rows.
Then render the output.
---
```

# Example outputs

```sh
josh@Joshuas-MacBook-Pro Day 01 % goose run -i prompt.txt --no-session -q 2>/dev/null
+---------------------------+
|         *  *     *        |
|        *   o     o   *    |
|     *       \___/       * |
|      Grumpy Santa says,   |
|  "Bah, humbug. Coal for   |
|       everyone today."    |
+---------------------------+
```

```sh
+---------------------------+
|          (\_/)            |
|         ( •_•)            |
|        / >💣🎁            |
|                           |
|  "Beware the gift that    |
|   *shuffles ominously.*"  |
+---------------------------+
```