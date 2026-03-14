# GitHub CLI Skill

## When to use this skill
Use this skill when the user asks to:
- Search GitHub repositories
- Get repository information
- List issues or pull requests
- Get user profile info
- Create issues or gists
- Any GitHub API interaction

## How to use

This skill uses the GitHub REST API via `curl` with a token loaded from `.env`.

### Step 1: Load token

Read the token from `.env` in the working directory:

```bash
source .env 2>/dev/null || export GITHUB_TOKEN=$(grep GITHUB_TOKEN .env | cut -d= -f2)
```

Or if `.env` is in the project root:
```bash
export GITHUB_TOKEN=$(grep -r GITHUB_TOKEN C:/Users/Administrator/Desktop/0314/.env | cut -d= -f2)
```

### Step 2: Use GitHub API

All API calls use this pattern:
```bash
curl -s -H "Authorization: Bearer $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github+json" \
     -H "X-GitHub-Api-Version: 2022-11-28" \
     "https://api.github.com/<endpoint>"
```

### Common endpoints

| Action | Endpoint |
|--------|----------|
| Get authenticated user | `GET /user` |
| List user repos | `GET /user/repos` |
| Search repos | `GET /search/repositories?q=<query>` |
| Get repo | `GET /repos/{owner}/{repo}` |
| List issues | `GET /repos/{owner}/{repo}/issues` |
| Create issue | `POST /repos/{owner}/{repo}/issues` |
| List gists | `GET /gists` |

### Script helper

A reusable helper script is at: `C:/Users/Administrator/.claude/skills/github/github_api.sh`

Run it as:
```bash
bash C:/Users/Administrator/.claude/skills/github/github_api.sh <method> <endpoint> [data]
```

Examples:
```bash
bash github_api.sh GET /user
bash github_api.sh GET /user/repos
bash github_api.sh GET "/search/repositories?q=claude&sort=stars"
```

## Instructions for Claude

1. Always load the token first from `C:/Users/Administrator/Desktop/0314/.env`
2. Use `curl` with proper headers
3. Parse JSON output with `python3 -m json.tool` or inline with `python3 -c`
4. Present results in a clean, readable format
5. Never print the token in output
