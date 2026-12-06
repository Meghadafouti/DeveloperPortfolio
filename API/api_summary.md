# API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) lets client applications communicate with a server over HTTP using standard requests like GET to fetch data. Responses are commonly returned in JSON format so scripts, web apps, and command-line tools can easily read and process them.

## HTTP Status Codes Observed
- **200 (OK):** The request was successful and the server returned the requested data (such as the posts list from JSONPlaceholder).
- **404 (Not Found):** The requested resource or endpoint could not be found on the server.

## Explanation of the `jq` Filter
Filter used:
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ ... }` creates a custom JSON object with specific keys.
- `name:.name` maps the `name` field from the input JSON.
- `repos:.public_repos` renames `public_repos` to `repos`.
- `followers:.followers` maps `followers` from the input JSO- `followers:.followers` maps `fs `created_at` to `joined` to- `followers:ation timestamp.
