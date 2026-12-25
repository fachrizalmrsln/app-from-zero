# Network and data usage

Trace each request from trigger to UI: how often it runs, what it returns, what is reused. Server-side changes (pagination, compression, ETags) need the backend: say so. Confirm real traffic with Android Studio Network Inspector or Instruments Network; do not invent payload sizes.

## Android

Find calls: grep `OkHttpClient|Retrofit|HttpURLConnection|HttpClient|addSnapshotListener|WebSocket|Volley|RequestQueue`.

- **No HTTP cache** (Medium): `OkHttpClient` without `.cache(Cache(...))`, or image loader disk cache disabled. Trap: POSTs and `no-store` responses are not cacheable; a database may already be the cache.
- **Client per request** (Medium): `OkHttpClient()`/`Retrofit.Builder()` built inside functions. Fix: one shared instance.
- **No pagination** (High for growing data): list endpoints, or any `SELECT` on a growing table with no `LIMIT`/cursor (grep `-i` `select[[:space:]].*from[[:space:]]`). Fix: Paging 3 or cursor parameters.
- **Refetch on every screen visit** (Medium): load in composable body, `onResume` or `LaunchedEffect(Unit)` without cache or staleness check. Request in composition without an effect: High.
- **Polling** (High): `while` + `delay` or periodic work for data that push can deliver. Fix: FCM, or WorkManager with backoff; stop collection with `repeatOnLifecycle`.
- **Listeners never removed** (High): realtime listeners/sockets without removal in `awaitClose`/`onStop`.
- **No timeout** (Medium): `HttpURLConnection` without `connectTimeout` and `readTimeout`, so a stalled server can block forever. Trap: OkHttp has default timeouts; flag it only where they are set to `0`.
- **Unbounded retry** (High): retry loops without backoff or cap, including in interceptors.
- **Metered networks** (Medium): large downloads or uploads without `NetworkType.UNMETERED` constraint or `NET_CAPABILITY_NOT_METERED` check. Trap: a user-initiated download the user confirmed.
- **Duplicate and chatty calls** (Medium): search without `debounce` + `flatMapLatest`; N+1 loops of requests; concurrent identical requests.
- **Body logging in release** (High): `HttpLoggingInterceptor.Level.BODY` or `HEADERS` not gated on `BuildConfig.DEBUG`; `HEADERS` also logs `Authorization`: `redactHeader` (also see security).
- **Oversized media** (Medium): original images downloaded for thumbnails, uploads without resizing.

## iOS

Find calls: grep `URLSession|Alamofire|AF\.request|addSnapshotListener|webSocketTask|AsyncImage|AFHTTPSessionManager`.

- **Caching disabled** (Medium): `.reloadIgnoringLocalCacheData`, `.ephemeral` or `urlCache = nil` for cacheable data. `AsyncImage` relies only on `URLCache`; heavy image lists need a caching loader. Trap: ephemeral is right for sensitive data.
- **No pagination** (High for growing data): as above; also `FetchDescriptor`/`NSFetchRequest` without `fetchLimit` or batching.
- **Refetch on appear** (Medium): `.task`/`.onAppear`/`viewWillAppear` with no staleness check. A request started from `body`: High.
- **Polling** (High): repeating `Timer` or `Task` loop. Fix: push notifications, or `BGTaskScheduler`; cancel on disappear.
- **Unsuitable timeout** (Low): requests a user waits for that keep the long default `timeoutInterval`, with no cancel.
- **Unbounded retry** (High): recursion on error without backoff or cap.
- **Constrained and expensive networks** (Medium): prefetch and large transfers ignoring `allowsConstrainedNetworkAccess` (Low Data Mode) and `allowsExpensiveNetworkAccess`.
- **Large transfers** (Medium): in-process `dataTask` for big files. Fix: background `URLSessionConfiguration` with `isDiscretionary` for non-urgent work, resume data.
- **Offline handling** (Low): manual reachability loops instead of `waitsForConnectivity`.
- **Stale requests** (Medium): search or cell loads never cancelled.
- **Listeners never removed** (High): `addSnapshotListener` or sockets without `remove()`/`cancel()`.
