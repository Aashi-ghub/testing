# Part 3 Submission Checklist (Postman + Newman)

## Required files
- [ ] `api/postman/Mars-Part3-A2-A9.postman_collection.json`
- [ ] `api/postman/Mars-Part3.local.postman_environment.json`
- [ ] `api/postman/data/part3-users.csv`
- [ ] Newman reports (`json`, `junit`, optional `htmlextra`) in `api/postman/newman/reports`
- [ ] Excel results sheet from `analysis/excel/final/templates/Part3-API-Results-Template.csv`

## Functional scope (A2-A9)
- [ ] A2 Login
- [ ] A3 Auth check
- [ ] A4 Add education
- [ ] A5 Add certification
- [ ] A6 Get categories
- [ ] A7 Add listing
- [ ] A8 Search listings
- [ ] A9 Delete listing

## Quality checks
- [ ] Status assertions pass for happy path
- [ ] Body/schema checks added where feasible
- [ ] Auth token extraction works (`authToken` set after login)
- [ ] Dynamic ID extraction works (`createdListingId` when returned)
- [ ] Negative cases executed (N1/N2/N3)
- [ ] Destructive cleanup executed (A9/D1)

## Evidence package
- [ ] Screenshot of Postman folder/request structure
- [ ] Screenshot of passing run in Postman Runner
- [ ] Newman CLI output (copy/paste)
- [ ] JSON/JUnit report files attached
- [ ] Filled Excel results template attached
- [ ] Assumptions/deviations documented
