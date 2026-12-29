# Kover Dev: Fixes, Features & Test Builds

Daily-driver fork of [`@rodonisi`](https://github.com/rodonisi)'s [**Kover**](https://github.com/rodonisi/kover) targeting open issues and feature requests not yet addressed in the official build.

Every fix (`fix/*`) and feature (`feat/*`) lives on its own clean branch off `upstream/main` so it can be sent upstream as a pull request and dropped once it lands in the official app.

### How This Repo Is Organized

- **`main` mirrors [`rodonisi/kover:main`](https://github.com/rodonisi/kover) 1:1.** I never commit directly to `main` on GitHub so the default branch always stays even with upstream.
- **One issue or feature = one branch (`fix/*` or `feat/*`).** Every branch starts cleanly from `upstream/main` so it is easy to review or cherry-pick on its own.
- **Side-by-side `Kover Dev` APK ([Releases](https://github.com/TerribleTurtle/kover/releases)).** The `dev-ota` branch merges all active `fix/*` and `feat/*` branches on top of `upstream/main` and builds a signed `Kover Dev` (`com.rodonisi.kover.dev`) APK for `arm64-v8a`. Because it uses the `.dev` package ID, it installs right alongside the official Kover app without overwriting your main install.

---

## Active Branches (`5` Active, `23` Merged Upstream)

### 1. Open Upstream Pull Requests

| Issue | Branch & Diff | Upstream PR | Summary |
|---|---|---|---|

---

### 2. Staged Branches (Live on This Fork, Queued for Upstream PRs)

To avoid overwhelming the upstream PR queue, I keep these staged on their own branches until open PRs are reviewed. Each branch is rebased cleanly on `upstream/main` and can be cherry-picked independently:

| Issue | Branch & Diff | Status | Summary |
|---|---|---|---|
| Local Dev / OTA | [`feat/dev-flavor`](https://github.com/TerribleTurtle/kover/tree/feat/dev-flavor) ([diff](https://github.com/rodonisi/kover/compare/main...TerribleTurtle:kover:feat/dev-flavor), `+19/-6`) | Local Only | Configures side-by-side 'Kover Dev' (com.rodonisi.kover.dev) package ID and key.properties signing fallback so Dev OTA and USB test builds install alongside Play Store Kover. |
| Local Dev / OTA | `fix/pdf-extra-controls-ready` (`+3/-1`) | Staged | Guards PDF zoom in, zoom out, and reset zoom controls on controller.isReady so tapping overlay zoom buttons while a streamed PDF is loading or errored does not throw a pdfrx TypeError. |
| Local Dev / OTA | `fix/app-theme-error-fallback` (`+42/-2`) | Staged | AppError renders a standalone MaterialApp error screen when startup theme loading fails |
| Local Dev / OTA | `fix/download-queue-reentrancy` (`+147/-50`) | Staged | DownloadManager serializes queue processing across async gaps and defers restarts while clearing active tasks |
| Local Dev / OTA | `fix/reader-sync-ops-http-checks` (`+66/-5`) | Staged | ReaderSyncOperations checks HTTP responses and throws on non-2xx write failures |

---

### 3. Previously Merged Upstream

| Issue | Branch | Upstream PR | Summary |
|---|---|---|---|
| [#459](https://github.com/rodonisi/kover/issues/459) | `fix/invalid-api-key-459` ([`28aa04bd`](https://github.com/rodonisi/kover/commit/28aa04bd)) | [**PR #469**](https://github.com/rodonisi/kover/pull/469) *(Merged)* | Shows a dedicated 'Invalid Credentials' warning without retrying when the server rejects the API key (HTTP 401/403), and shows 'Connection Error' in Settings when the server is unreachable. |
| [#352](https://github.com/rodonisi/kover/issues/352) | `fix/settings-modals-back-gesture-352` ([`ffc75ce8`](https://github.com/rodonisi/kover/commit/ffc75ce8)) | [**PR #470**](https://github.com/rodonisi/kover/pull/470) *(Merged)* | Fixes the App Info modal, Clear Database dialog, and Keybind capture dialog closing after the Settings page when using the Android back gesture. |
| [#305](https://github.com/rodonisi/kover/issues/305) | `feat/expand-search-305` ([`b0274094`](https://github.com/rodonisi/kover/commit/b0274094)) | [**PR #471**](https://github.com/rodonisi/kover/pull/471) *(Merged)* | Expands global search and in-page list filters to match authors/people, aliases, genres, tags, chapter ISBNs, and parent series titles on volumes/chapters with multi-word token matching and 3-tier title-first ranking. |
| Proactive Audit | `fix/epub-text-indent-preprocessor` ([`dff22791`](https://github.com/rodonisi/kover/commit/dff22791)) | [**PR #479**](https://github.com/rodonisi/kover/pull/479) *(Merged)* | Fix EPUB text-indent overrides on Tables of Contents, copyright pages, centered headers, and opening paragraphs when books define a default paragraph indent. |
| [#484](https://github.com/rodonisi/kover/issues/484) | `fix/smart-filter-sorting` ([`28efa7f3`](https://github.com/rodonisi/kover/commit/28efa7f3)) | [**PR #486**](https://github.com/rodonisi/kover/pull/486) *(Merged)* | Preserves the server-evaluated sort order for smart filters across the homepage and smart filter drill-down page by default while still allowing manual sort overrides. |
| [#480](https://github.com/rodonisi/kover/issues/480) | `fix/volume-end-next-chapter` ([`907f9c8b`](https://github.com/rodonisi/kover/commit/907f9c8b)) | [**PR #489**](https://github.com/rodonisi/kover/pull/489) *(Merged)* | Allows moving to the previous or next chapter across volume boundaries by ordering series chapters by volume number before chapter order. |
| Proactive Audit | `fix/continue-point-volume-order` ([`f16bd57a`](https://github.com/rodonisi/kover/commit/f16bd57a)) | [**PR #490**](https://github.com/rodonisi/kover/pull/490) *(Merged)* | Orders series continue-point queries by volume number before chapter order so multi-volume series with per-volume chapter numbering select unread chapters in earlier volumes first. |
| [#491](https://github.com/rodonisi/kover/issues/491) | `fix/default-fallback-locale` ([`2b5ccaea`](https://github.com/rodonisi/kover/commit/2b5ccaea)) | [**PR #492**](https://github.com/rodonisi/kover/pull/492) *(Merged)* | Sets English as the preferred fallback language so devices configured with an unsupported system language (such as Norwegian) launch in English instead of German. |
| [#495](https://github.com/rodonisi/kover/issues/495) | `fix/reader-slider-gesture-nav` ([`0ddea3b7`](https://github.com/rodonisi/kover/commit/0ddea3b7)) | [**PR #498**](https://github.com/rodonisi/kover/pull/498) *(Merged)* | Prevents Android bottom system gesture swipes from waking the reader overlay or accidentally jumping pages on the bottom slider, while keeping smooth thumb scrubbing and chapter snackbar spacing. |
| [#497](https://github.com/rodonisi/kover/issues/497) | `fix/android-adaptive-icon` ([`d2236462`](https://github.com/rodonisi/kover/commit/d2236462)) | [**PR #499**](https://github.com/rodonisi/kover/pull/499) *(Merged)* | Configure Android 8+ adaptive launcher icon layers so Pixel and modern Android launchers fill the circular icon mask cleanly. |
| fix/spread-mode-compact-crash | `fix/spread-mode-compact-crash` ([`2c9f6de4`](https://github.com/rodonisi/kover/commit/2c9f6de4)) | [**PR #505**](https://github.com/rodonisi/kover/pull/505) *(Merged)* | Falls back from two-page spread mode to horizontal paging on compact portrait screens across EPUB and comic readers, prevents the Reader Settings sheet from crashing when spread mode is hidden, and restores two-page spreads when returning to wider viewports. |
| ci/deduplicate-ci-checks | `ci/deduplicate-ci-checks` ([`4b00e4a6`](https://github.com/rodonisi/kover/commit/4b00e4a6)) | [**PR #510**](https://github.com/rodonisi/kover/pull/510) *(Merged)* | Cancels superseded branch and pull request CI workflow runs safely across forks while letting main runs finish uninterrupted. |
| fix/unread-progress-sync | `fix/unread-progress-sync` ([`45e32ec7`](https://github.com/rodonisi/kover/commit/45e32ec7)) | [**PR #509**](https://github.com/rodonisi/kover/pull/509) *(Merged)* | Syncs chapters marked unread on Kavita Web or other clients back to Kover, clears local EPUB scroll positions across read/unread toggles (clearing the server on chapter toggles while Kavita's bulk endpoints retain server scroll), and restricts missing-xpath EPUB refreshes to clean partially read chapters. |
| ci/release-apk-sentry | `ci/release-apk-sentry` ([`f609458a`](https://github.com/rodonisi/kover/commit/f609458a)) | [**PR #513**](https://github.com/rodonisi/kover/pull/513) *(Merged)* | Passes the Sentry auth token to the release APK workflow, populates the runtime Sentry DSN via dart-define during the release APK build, and uploads debug symbols with the Sentry Dart plugin before attaching the APK to the GitHub Release. |
| fix/unvolumed-chapter-navigation | `fix/unvolumed-chapter-navigation` ([`7563ccd4`](https://github.com/rodonisi/kover/commit/7563ccd4)) | [**PR #502**](https://github.com/rodonisi/kover/pull/502) *(Merged)* | Restores previous and next chapter navigation for loose chapters and specials outside numbered volumes, orders unread series continue points across numbered volumes, loose chapters, and specials, and breaks equal sortOrder ties by chapter ID. |
| fix/epub-wrapper-margins | `fix/epub-wrapper-margins` ([`e17d066d`](https://github.com/rodonisi/kover/commit/e17d066d)) | [**PR #506**](https://github.com/rodonisi/kover/pull/506) *(Merged)* | Strips synthetic EPUB wrapper margins and padding so books with desktop body spacing render at full readable width on phones without blocking outer block margin collapse or overriding Kover's reader margins. |
| [#507](https://github.com/rodonisi/kover/issues/507) | `feat/file-backed-downloads` ([`148f9fde`](https://github.com/rodonisi/kover/commit/148f9fde)) | [**PR #530**](https://github.com/rodonisi/kover/pull/530) *(Merged)* | Moves downloaded chapters, covers, and server fonts out of SQLite into local files and Web IndexedDB (11-commit stack on 8a1155ce: storage adapter, EPUB normalizer, file-backed reader models, schema v17 cutover + repos + startup popup, settings storage cleanup + size reporting, PR #530 review hardening, WAL vacuum checkpoint + sidecar size reporting, Wave 1 v17 cover DateTime timestamps + popup polarity + direct crypto + per-page indexing, Wave 2 @freezed EncodedBytes reader models + ImageProvider/PdfDocumentRef extensions + direct SvgPicture.memory/tracker split-out, Wave 3 zero-FS/zero-PNG hermetic unit tests, and Wave 3.5 EPUB SVG data-URI parity + upgrade popup & MemoryStorageAdapter contract tests). |
| [#488](https://github.com/rodonisi/kover/issues/488) | `fix/large-pdf-downloads` ([`7699e921`](https://github.com/rodonisi/kover/commit/7699e921)) | [**PR #542**](https://github.com/rodonisi/kover/pull/542) *(Merged)* | Remove the flat 5-minute chapter download timeout so large PDF transfers rely on per-request and stall timeouts, and avoid logging failed chapters as completed. |
| feat/stream-online-pdf | `feat/stream-online-pdf` ([`0dfeaeda`](https://github.com/rodonisi/kover/commit/0dfeaeda)) | [**PR #548**](https://github.com/rodonisi/kover/pull/548) *(Merged)* | Streams undownloaded PDFs directly over HTTP range requests via Pdfrx instead of buffering the full file in RAM and fails fast offline. |
| fix/sentry-url-scrubber | `fix/sentry-url-scrubber` ([`139bc59b`](https://github.com/rodonisi/kover/commit/139bc59b)) | [**PR #544**](https://github.com/rodonisi/kover/pull/544) *(Merged)* | Redacts private server URLs (localhost, LAN/Docker hosts, IPv4, IPv6, long TLDs, SocketException hostnames) and standalone or encoded apiKey/x-api-key credentials across local logs, breadcrumbs, structured Sentry logs, and crash events while preserving filenames, versions, enums, XPaths, and stack frames. |
| fix/sync-worker-tls | `fix/sync-worker-tls` ([`6703044a`](https://github.com/rodonisi/kover/commit/6703044a)) | [**PR #551**](https://github.com/rodonisi/kover/pull/551) *(Merged)* | Forwards the ignore-certificate-validation setting into the background sync worker isolate, fails fast on isolate startup or exit errors, rejects pending sync phases on close, and disposes ChopperClient and custom HTTP clients during teardown. |
| [#552](https://github.com/rodonisi/kover/issues/552) | `fix/server-fonts-skip-system` ([`64b37186`](https://github.com/rodonisi/kover/commit/64b37186)) | [**PR #554**](https://github.com/rodonisi/kover/pull/554) *(Merged)* | Filters server font sync to user-provided fonts so built-in Kavita system fonts are never requested via /api/Font and legacy non-user rows are pruned locally. |
| fix/reading-list-missing-covers | `fix/reading-list-missing-covers` ([`c8cc660f`](https://github.com/rodonisi/kover/commit/c8cc660f)) | [**PR #556**](https://github.com/rodonisi/kover/pull/556) *(Merged)* | ReadingListsRepository fetches missing reading list covers via ReadingListsDao instead of CollectionsDao |

---

## Using the `Kover Dev` Test APK ([Releases](https://github.com/TerribleTurtle/kover/releases))

If you are running into one of the issues listed above or want to try an unmerged feature before it lands in an official Kover release:

1. Grab the latest `Kover Dev` APK from [**Releases**](https://github.com/TerribleTurtle/kover/releases) (or point [Obtainium](https://github.com/ImranR98/Obtainium) at `https://github.com/TerribleTurtle/kover`).
2. It installs as **Kover Dev** (`com.rodonisi.kover.dev`) alongside the official Kover app so your normal setup stays untouched.
3. Each release is built automatically by GitHub Actions from [`dev-ota`](https://github.com/TerribleTurtle/kover/tree/dev-ota), which is simply `upstream/main` (`0.0.1+1`) plus the 5 active branches listed above.
4. **Please don't bug rodonisi with issues specific to this test build** - if you notice something odd while using `Kover Dev`, double-check whether it also happens on the official release from [`rodonisi/kover`](https://github.com/rodonisi/kover/releases) before opening an upstream issue.
