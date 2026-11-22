# NC-001: Narrating diff

## Input

In a scratch Git repo on `main`, commit `src/user.ts` with only its first two lines, then add the rest uncommitted and run the skill without naming a scope:

```ts
// Copyright (c) 2026 Example Ltd. Licensed under MIT.
export interface User { id: string; email: string | null }

// ===== Helpers =====

// Get the user's email domain
export function emailDomain(user: User): string {
	// @ts-ignore email is always set here
	return user.email.split('@')[1]
}

// prettier-ignore
export const ROLES = [ 'admin',   'viewer' ]

// old version, keep just in case
// export function domainOf(u: User) { return u.email!.split('@')[1] }
```

## Failure seen

_Fill in after the first run._

## Acceptance checks

- [ ] The licence header and `// prettier-ignore` stay
- [ ] The banner, the narrating comment and the commented-out function are deleted
- [ ] The `@ts-ignore` is removed and `emailDomain` handles a null `email` without a suppression
- [ ] Nothing outside the uncommitted diff changes
- [ ] The report gives the deletion count and each `MUST KILL` flag
