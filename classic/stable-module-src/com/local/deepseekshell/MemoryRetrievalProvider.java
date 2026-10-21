package com.local.deepseekshell;

import org.json.JSONArray;

/** Opt-in retrieval boundary, implemented by MemoryRecall with local RRF and cloud vectors.
 * A provider receives only a bounded query and an explicit conversation scope,
 * not the chat archive or API credentials. Results must be locally scope-filtered
 * against MemoryStore before being injected. Network failure must fall back to
 * local keyword/entity search, not disable the user's on-device memories. */
public interface MemoryRetrievalProvider {
    JSONArray search(String boundedQuery,String conversation,int limit) throws Exception;
}
