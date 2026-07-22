async function fetchWithRetry(networkCall, sleep = ms => new Promise(resolve => setTimeout(resolve, ms))) {
    return await networkCall();
}

module.exports = { fetchWithRetry };
