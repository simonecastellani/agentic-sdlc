# Abuse case checklist

- Can an unauthenticated actor trigger the flow?
- Can an authenticated actor access another tenant, user, order, account, or resource?
- Can input size, format, order, or timing break invariants?
- Can retries duplicate side effects?
- Can fallback behavior bypass validation?
- Can logs expose sensitive data?
- Can configuration drift change security posture?
- Can a mobile client or integration consumer call APIs in an unsupported sequence?
- Can old clients break after this change?
- Can failed authorization be confused with missing data?
