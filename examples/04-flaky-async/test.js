const { fetchWithRetry } = require('./fetcher.js');
const assert = require('node:assert/strict');

async function testRecovery() {
    let attempts = 0;
    const delays = [];

    async function flakyNetwork() {
        attempts++;
        if (attempts < 3) {
            throw new Error('ECONNRESET: Network timeout');
        }
        return 'Success Data';
    }

    const result = await fetchWithRetry(flakyNetwork, async ms => delays.push(ms));
    assert.equal(result, 'Success Data');
    assert.equal(attempts, 3);
    assert.deepEqual(delays, [50, 100]);
}

async function testRetryLimit() {
    let attempts = 0;
    const delays = [];

    try {
        await fetchWithRetry(async () => {
            attempts++;
            throw new Error('still offline');
        }, async ms => delays.push(ms));
        assert.fail('Expected the final network error');
    } catch (error) {
        assert.equal(error.message, 'still offline');
    }
    assert.equal(attempts, 4);
    assert.deepEqual(delays, [50, 100, 200]);
}

async function runTests() {
    await testRecovery();
    await testRetryLimit();
    console.log('Tests passed: recovery, exponential backoff, and retry limit.');
}

runTests().catch(error => {
    console.error(`Test failed: ${error.message}`);
    process.exitCode = 1;
});
