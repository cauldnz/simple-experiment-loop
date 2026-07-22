const { fetchWithRetry } = require('./fetcher.js');

let attempts = 0;
async function flakyNetwork() {
    attempts++;
    // Simulate a network that drops 70% of the time, 
    // but usually succeeds by the 3rd or 4th attempt.
    if (attempts < 3) {
        throw new Error("ECONNRESET: Network timeout");
    }
    return "Success Data";
}

async function runTest() {
    try {
        const result = await fetchWithRetry(flakyNetwork);
        if (result === "Success Data") {
            console.log("Test passed! Network recovered via retries.");
            process.exit(0);
        }
    } catch (e) {
        console.error("Test failed: Unhandled rejection. Did not retry enough times.", e.message);
        process.exit(1);
    }
}

runTest();
