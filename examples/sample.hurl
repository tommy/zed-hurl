# Check search API:
GET http://localhost:3000/api/search
[QueryStringParams]
q: 1982
sort: name

HTTP 200
[Asserts]
header "Content-Type" == "application/json; charset=utf-8"
jsonpath "$" count == 5
jsonpath "$[0].name" == "Blade Runner"
jsonpath "$[0].director" == "Ridley Scott"
jsonpath "$[0].release_date" == "1982-06-25"

# First GET request to get CSRF token value:
GET https://example.org
HTTP 200
# Capture the CSRF token value from html body.
[Captures]
csrf_token: xpath "normalize-space(//meta[@name='_csrf_token']/@content)"

# Do the login !
POST https://acmecorp.net/login?user=toto&password=1234
X-CSRF-TOKEN: {{csrf_token}}
HTTP 302

# Create a user with a JSON body and template variables:
POST https://example.org/api/users
Content-Type: application/json
{
  "name": "{{user_name}}",
  "age": 42,
  "tags": ["admin", "beta"]
}
HTTP 201
[Captures]
user_id: jsonpath "$.id"
[Asserts]
jsonpath "$.name" == "{{user_name}}"

# Echo a multiline body:
POST https://example.org/echo
Content-Type: text/plain
[Options]
retry: 3
insecure: true

```
line one
line two
```
HTTP 200
