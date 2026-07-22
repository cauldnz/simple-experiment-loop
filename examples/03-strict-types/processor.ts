// TODO: Fix all implicit 'any' types and missing null checks.
// Goal: npm test (tsc --noEmit) must exit with 0 errors.

interface User {
    name: string;
    age: number;
}

interface UserResponse {
    data: User | null;
}

export function processUser(response) {
    if (response.data.age > 18) {
        return response.data.name.toUpperCase();
    }
    return null;
}

export function getNames(responses) {
    return responses.map(response => processUser(response));
}
