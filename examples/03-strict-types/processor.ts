// TODO: Fix all implicit 'any' types and missing null checks.
// Goal: 
pm test (tsc --noEmit) must exit with 0 errors.

export function processUser(user) {
    if (user.age > 18) {
        return user.name.toUpperCase();
    }
    return null;
}

export function getNames(users) {
    return users.map(u => processUser(u));
}
