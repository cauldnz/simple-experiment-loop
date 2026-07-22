// TODO: Add retry logic with exponential backoff (max 3 retries).
// Currently fails immediately if the network drops.
async function fetchWithRetry(networkCall) {
    return await networkCall();
}

module.exports = { fetchWithRetry };
