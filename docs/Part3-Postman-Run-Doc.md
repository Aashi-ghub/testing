# Part 3 Postman Run Doc (What You Need To Run)

## 1) Open the required files in Postman
- Collection: `api/postman/Mars-Part3-A2-A9.postman_collection.json`
- Environment: `api/postman/Mars-Part3.local.postman_environment.json`
- Data file: `api/postman/data/part3-users.csv`

## 2) Select environment
- In Postman, select environment: `Mars Part3 Local`

## 3) Verify key environment values
- `authBaseUrl = http://localhost:60968`
- `profileBaseUrl = http://localhost:60190`
- `listingBaseUrl = http://localhost:51689`

## 4) Verify test data row
- Open `api/postman/data/part3-users.csv`
- Ensure `email` and `password` are valid

## 5) Run the full collection in Postman Runner
- Run collection: `Mars Part3 API Testing (A2-A9)`
- Iteration data: `api/postman/data/part3-users.csv`
- Iterations: `1`
- Keep folder order exactly:
  1. `A2-A9 Happy Path`
  2. `Negative Cases`
  3. `Destructive & Cleanup`

## 6) What must pass in Postman
- A2 to A9 requests
- Negative cases N1, N2, N3
- Cleanup D1
- Final result must show: all tests passed

## 7) Export for submission
- Export collection JSON:
  - `api/postman/Mars-Part3-A2-A9.postman_collection.json`
- Export environment JSON:
  - `api/postman/Mars-Part3.local.postman_environment.json`

## 8) Capture evidence from Postman run
- Screenshot of collection/folder structure
- Screenshot of green passing run summary
- Use run details to fill Excel template:
  - `analysis/excel/templates/Part3-API-Results-Template.csv`
  - Fill HTTP status, response/body validation result, and `SUCCESS/ERROR`

