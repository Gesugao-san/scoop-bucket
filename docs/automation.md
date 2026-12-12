# Automation

GitHub Actions from Scoop's [BucketTemplate](https://github.com/ScoopInstaller/BucketTemplate), using [ScoopInstaller/GithubActions](https://github.com/ScoopInstaller/GithubActions):

| Workflow | Runs | Does |
|---|---|---|
| [`excavator-4h.yml`](../.github/workflows/excavator-4h.yml) | every 4 hours at :20 (00:20 UTC, 04:20 …), or by hand ([see below](#running-workflows-by-hand)) | Runs `checkver` with autoupdate on the manifests of the Frequent tier ([see below](#update-tiers)) and pushes new versions with their hashes straight to `main`, as `github-actions[bot]`; re-hashes the manifests whose hash comes from upstream on every run ([see below](#checking-hashes)) |
| [`excavator-1d.yml`](../.github/workflows/excavator-1d.yml) | once a day (00:10 UTC), or by hand | The same for the Daily tier: manifests without a new version for 30 days ([see below](#update-tiers)) |
| [`excavator-1mo.yml`](../.github/workflows/excavator-1mo.yml) | the 1st of each month (00:40 UTC), or by hand | Checks the EOL tier, sends updated packages back, opens issues for manual updates, and moves packages without a new version for a year into it ([see below](#update-tiers)) |
| [`tls.yml`](../.github/workflows/tls.yml) | once a day (00:00 UTC), or by hand ([see below](#running-workflows-by-hand)) | Runs [`bin/Test-Tls.ps1`](../bin/Test-Tls.ps1) on every host the manifests use ([see below](#checking-tls)) |
| [`hashes.yml`](../.github/workflows/hashes.yml) | the 1st of each month (00:50 UTC), or by hand | Runs [`bin/Test-Hashes.ps1`](../bin/Test-Hashes.ps1) on the files of the manifests Excavator hashes itself and opens an issue for each changed one ([see below](#checking-hashes)) |
| [`ci.yml`](../.github/workflows/ci.yml) | every push and PR | Scoop's Pester tests in Windows PowerShell and PowerShell 7: file style of `bucket/`, schema of the manifests that changed |
| [`issues.yml`](../.github/workflows/issues.yml) | the owners new issues, or the `verify` label | Checks reports such as `app@1.2.3: hash check failed` and fixes the hash if it really changed ([see below](#issue-handler)) |
| [`pull_request.yml`](../.github/workflows/pull_request.yml) | new PRs, `/verify` comments | Checks the changed manifests and posts the results |
| [`iph-watch.yml`](../.github/workflows/iph-watch.yml) | every 4 hours at :30 (00:30 UTC, 04:30 …), or by hand | Checks a new EVE-IPH build with [`bin/Test-NetMetadata.ps1`](../bin/Test-NetMetadata.ps1) and opens a pull request with the update, or an issue when the check is red ([see below](#checking-eve-iph-builds)) |
| [`adblock.yml`](../.github/workflows/adblock.yml) | by hand, or on pushes to `main` that change image-related files | Runs [`bin/check-adblock.py`](../bin/check-adblock.py) against Markdown images and hosted icons and screenshots ([see below](#checking-image-urls)) |
| [`virustotal.yml`](../.github/workflows/virustotal.yml) | by hand | Looks up existing VirusTotal reports for unique SHA-256 hashes in `SHA256SUMS` ([see below](#checking-virustotal)) |
| [`vt-coverage.yml`](../.github/workflows/vt-coverage.yml) | after VirusTotal, Excavator and Hashes runs on main, on relevant pushes, daily at 01:15 UTC, or by hand | Publishes the cached VirusTotal report coverage badge and aggregate report without API requests ([see below](#vt-coverage)) |
| [`statistics.yml`](../.github/workflows/statistics.yml) | on manifest or statistics script changes, after Excavator on main, daily at 01:25 UTC, or by hand | Publishes manifest counts and update configuration coverage ([see below](#bucket-statistics)) |

The scheduled runs are spread over 00:00-00:50 UTC (03:00-03:50 Moscow time), daily ones first: TLS :00 (it can wait best, and :00 is the minute GitHub delays most), Excavator 1d :10, Excavator 4h :20 (then every 4 hours), EVE-IPH watch :30 (every 4 hours), Excavator 1mo :40 (the 1st), Hashes :50 (the 1st). GitHub often starts scheduled runs late, by minutes up to half an hour; the two Excavators that update share a concurrency group, so a late one waits for the other instead of racing it.

Notes:

- The tests run on `bucket/` only ([`Scoop-Bucket.Tests.ps1`](../Scoop-Bucket.Tests.ps1)): Scoop's style tests read every file as text and would fail on the PNGs in `icons/` and `screenshots/`. The schema check covers only the manifests in `bucket/` that changed since the commit before the push (or the base of a pull request), across all commits of the push; when nothing in `bucket/` changed, it does not run. Without that base commit (a local run, a run by hand) it checks every manifest. Scoop's own version checks the `*.json` files changed in the last commit only, anywhere in the repository, which misses earlier commits of a push and treats data files such as [`hosts.json`](research/tixati-software/hosts.json) as manifests; [`Scoop-Bucket.Tests.ps1`](../Scoop-Bucket.Tests.ps1) does the check itself instead. JSON data files outside `bucket/` are fine.
- Manifests use Scoop's own format (4-space JSON) because Excavator rewrites a manifest with Scoop's formatter whenever it updates it. Run `.\bin\formatjson.ps1` after editing by hand.
- `.gitattributes` gives text files CRLF in working copies, which the tests require; the repository itself stores LF.
- GitHub turns off scheduled workflows in public repositories after 60 days without activity; re-enable Excavator on the Actions tab if that happens.
- [`bin/`](../bin) holds `Use-Mirror.ps1` ([see above](mirrors.md#installing-from-a-mirror)), `Test-Tls.ps1` ([see below](#checking-tls)), `Test-Hashes.ps1` ([see below](#checking-hashes)), `Test-NetMetadata.ps1` ([see below](#checking-eve-iph-builds)), `Watch-Tiers.ps1` ([see below](#update-tiers)), `Repair-BucketHistory.ps1` (for users, after a history rewrite: [CHANGELOG](../CHANGELOG.md#2026-11-28-history-of-main-rewritten)) and the usual helper wrappers (`checkver.ps1`, `checkurls.ps1`, `checkhashes.ps1`, `formatjson.ps1`, `missing-checkver.ps1`, `auto-pr.ps1`, `test.ps1`) for running Scoop's maintainer scripts against this bucket locally.

## Running workflows by hand

The three Excavators, TLS, Hashes, Adblock, VirusTotal and CI can be started from the [Actions tab](https://github.com/ges4/bucket/actions) (pick the workflow, then **Run workflow**) or with the [GitHub CLI](https://cli.github.com/):

```powershell
gh workflow run excavator-4h.yml -R ges4/bucket
gh workflow run excavator-1d.yml -R ges4/bucket
gh workflow run excavator-4h.yml -R ges4/bucket -f force=NetTime,Privoxy
gh workflow run tls.yml -R ges4/bucket
gh workflow run excavator-1mo.yml -R ges4/bucket
gh workflow run excavator-1mo.yml -R ges4/bucket -f dry_run=true
gh workflow run tls.yml -R ges4/bucket -f app=PlanetSide-2*
gh workflow run hashes.yml -R ges4/bucket
gh workflow run hashes.yml -R ges4/bucket -f app=NetTime,Privoxy
gh workflow run ci.yml -R ges4/bucket
gh workflow run adblock.yml -R ges4/bucket
gh workflow run adblock.yml -R ges4/bucket -f url=https://raw.githubusercontent.com/ges4/bucket/main/icons/windivert-alt.png
gh workflow run virustotal.yml -R ges4/bucket -f app=MTKClient*
gh run watch -R ges4/bucket
```

`force` lists manifests that Excavator re-downloads and re-hashes even when the version is unchanged, for when upstream replaces a file without a new version number. `app` limits the TLS check to these manifests (comma-separated, wildcards allowed); in the Hashes run it names manifests to check whatever their hash source. `dry_run` makes the Excavator 1mo run only report: no change to `update-tiers.json`, no issues, no Excavator run. Each Excavator sees only the manifests of its own tier, so `force` works for those only: force a Daily package in Excavator 1d; for an EOL package, run Excavator 1mo or take it out of the EOL list. The issue and PR handlers have no manual run: they need the issue or PR that triggered them.

## Checking image URLs

The *Adblock* workflow runs the standard-library Python script [`bin/check-adblock.py`](../bin/check-adblock.py) on a Linux runner with network access. It checks every image shown in the bucket's Markdown and both GitHub raw URL forms of tracked icons and screenshots. A manual run also accepts one additional image URL through the optional `url` input; this can be used to check a proposed filename before committing it.

The workflow runs on relevant pushes to `main`, not on a schedule. It has read-only repository permissions and makes no commits. The run summary counts checked, blocked and skipped entries, and the complete log is uploaded as `adblock-results` (kept 14 days). Exit code 1 means a matching blocking rule; exit code 2 means no list could be downloaded. If only some lists are unavailable, the run warns about incomplete coverage rather than claiming that all lists passed. The matcher approximates network filters, not every browser extension's behaviour.

```powershell
python bin/check-adblock.py
gh workflow run adblock.yml -R ges4/bucket
gh run list -R ges4/bucket --workflow adblock.yml
```

## Checking VirusTotal

The *VirusTotal* workflow runs [`bin/check-virustotal.py`](../bin/check-virustotal.py) with the [VirusTotal API v3](https://docs.virustotal.com/reference/overview). Create a repository Actions secret named `VIRUSTOTAL_API_KEY` with a [VirusTotal API key](https://www.virustotal.com/gui/my-apikey). Use the public API only for permitted non-commercial use; see its [limits and terms](https://docs.virustotal.com/reference/public-vs-premium-api).

The workflow runs automatically by tier and also supports manual dispatch. The `app` input selects comma-separated manifest names or wildcards, `tier` selects an Excavator tier (`all` by default), and `max_requests` caps API requests, excluding cache hits (480 by default). It checks the committed `SHA256SUMS` snapshot, not fresh downloads or files installed by package hooks. Update the index first if manifests changed. The same hash is looked up once, even if several architectures or aliases share it. There are 16 seconds between API requests; the public API allows four requests per minute and 500 per day. A cold full run may take hours. The cap applies per run and is further restricted by the shared server-side quota budget described below. The workflow never downloads, executes, uploads or requests a new scan of a package.

```powershell
gh workflow run virustotal.yml -R ges4/bucket -f app=MTKClient*
gh workflow run virustotal.yml -R ges4/bucket -f app='*'
gh workflow run virustotal.yml -R ges4/bucket -f tier=frequent
gh workflow run virustotal.yml -R ges4/bucket -f tier=daily
gh workflow run virustotal.yml -R ges4/bucket -f tier=eol
gh workflow run virustotal.yml -R ges4/bucket -f app=MTKClient* -f refresh=true
```

### Excavator tiers

The workflow checks out full history and calls `bin/Watch-Tiers.ps1 -Show` in read-only mode, using the same classification as [Excavator](#update-tiers). It does not hide manifests or change tier settings. The `app` and `tier` inputs intersect; a hash shared by several selected packages is looked up only once. If a matching indexed package has no classification or the selection is empty, the run fails before contacting the API. The report records the requested tier and each hash's selected tiers.

With `tier=all`, new hashes precede expired detections, expired unknown hashes, and other expired reports. Within each group, Frequent precedes Daily and EOL, followed by oldest retrieval first. A shared hash uses the highest priority among its selected packages. Fresh cache hits still need no requests. The same rules apply within a single tier. The quota endpoint and budget were verified on the public API account; the scheduled checks below use the same classification and cache.

For local use, add `--tier all|frequent|daily|eol` (requires PowerShell 7 and full git history). Omitting the flag retains the previous unclassified local mode.

### Automatic schedule

The workflow uses independent UTC cron triggers, offset from the matching Excavator runs rather than relying on an exact upstream completion time. Each automatic run selects all packages in its current tier, without forced refresh:

| Tier | UTC schedule | File requests per run |
|---|---|---:|
| Frequent | 02:20, 06:20, 10:20, 14:20, 18:20, 22:20 | 40 |
| Daily | 01:10 each day | 120 |
| EOL | 03:40 on the first of each month | 40 |

These caps allow at most 360 automatic file requests on a normal schedule day (400 on the first), before cache hits and the actual server-side quota restrictions. Manual runs keep their own per-run cap but share the same server quota and concurrency group. GitHub may delay scheduled jobs or replace a pending run in the group; an offset is not a guarantee that Excavator has finished. The next scheduled or manual run can retry deferred work. No new workflow privileges or upload/scan operations are needed.

Scheduled runs use `--validate-index`: compare current selected manifests with their committed index entries by version, per-architecture file count and SHA-256 values where the manifest provides SHA-256. Skip missing or stale packages, list them under `index_issues` in the JSON report and fail the run after checking the remaining valid entries. Removed manifests are ignored in scheduled selection. For manifests using other hash algorithms, only version and count can be checked offline; their SHA-256 still depends on the verified index builder. This is not a download-integrity check. Empty tiers with no index issues are valid. Manual lookups continue to use the committed snapshot by default; opt into the guard with the `validate_index` workflow input or the local flags `--validate-index --tier all`. For a small manual smoke test, run `gh workflow run virustotal.yml -R ges4/bucket -f tier=eol -f validate_index=true -f max_requests=40`. Repair the index through the existing hash update process, never by accepting unchecked hashes.

The VirusTotal workflow badge shows the latest main-branch run (manual or scheduled); VT coverage remains a separate metric.

### Shared API budget

Before the first uncached lookup, and after every 20 file requests when more are needed, the script reads VirusTotal's [overall quota summary](https://docs.virustotal.com/reference/get-user-overall-quotas). According to the [quota consumption documentation](https://docs.virustotal.com/docs/quota-consumption), these quota queries do not consume API quota. The script still spaces all network requests by 16 seconds within a run. Fully cached runs make no quota requests.

The effective budget is the smallest available daily, monthly or hourly allowance returned for the user or group, with 20 requests reserved from each daily and monthly allowance, and with the existing per-run limit. For example, with 500 daily requests allowed and 450 already used, at most 30 more file lookups are allowed by the daily budget. Each attempted file lookup decreases the local budget, which cannot increase during a run even if a later quota snapshot is delayed or a UTC reset occurs. A new run checks the current counters again. All tiers and manual runs share the account quota; the existing concurrency group serialises runs in this repository. Other clients can still consume the same quota between snapshots, so this is not an atomic reservation. HTTP 429 remains a hard stop.

If the quota endpoint is inaccessible or its response is invalid, no new file lookups are allowed; fresh cache hits still work. Deferred files stay `NOT_CHECKED` and fail the run rather than being presented as clean. The summary and JSON artifact include the number of quota checks, numeric allowance and usage snapshots, reserve and conservative remaining budget; they do not include account IDs or credentials. The account ID can optionally be supplied in the repository secret `VIRUSTOTAL_USER_ID`; otherwise the documented endpoint uses the existing API key as the ID. The URL and raw quota response are never logged. Quota checks are independent of the report cache, including after eviction.

### Report cache

On `main`, the workflow restores the latest GitHub Actions cache for `.cache/virustotal/reports.json` and saves a new snapshot after the lookup step, including when a check fails. No credentials or downloaded packages are stored in the cache. Other branches do not restore or save this shared cache. GitHub may evict caches (by default after seven days of inactivity), so the first run after eviction is cold. See [Dependency caching](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching).

The cache is keyed by SHA-256, not package name or version. New hashes (not in the cache) go first, followed by expired reports in the priority order described above; fresh cache hits need no API requests or delay. Freshness is measured since retrieval from VirusTotal, not the underlying scan date:

| Status | Refresh after |
|---|---|
| `NO_DETECTIONS` | 7 days |
| `NO_REPORT` | 24 hours |
| `DETECTED` | 24 hours |

Cached detections still fail the run and cached missing reports still warn. Failed and incomplete responses are not cached. If a stale report cannot be refreshed, the current result remains an error or `NOT_CHECKED` rather than silently passing on the old report. Valid API responses are saved atomically to the local cache after each lookup; persisting them across runners depends on the GitHub cache save step completing. The `refresh` input bypasses freshness for selected hashes without changing the quota limit. The summary distinguishes API requests, cache hits and unqueried hashes. The JSON report records each result's source and lookup time separately from the VirusTotal analysis date.

For local use, the optional `--cache` flag takes a JSON path; keep it outside version control. Offline regression tests run with `python bin/test-check-virustotal.py`.

The run summary counts results; the `virustotal-results` artifact contains JSON with file names, hashes, report links, analysis dates and scanner counts (kept 14 days). `DETECTED` means at least one malicious or suspicious verdict and requires human review. `NO_REPORT` is an unknown hash, not a clean file. `INCOMPLETE`, `ERROR` and `NOT_CHECKED` mean the check did not establish a result. Authentication errors and quota exhaustion stop further requests. Unknown hashes (`NO_REPORT`) produce GitHub Actions warnings and remain visible in the summary and JSON report, but do not fail the run. The run fails on `DETECTED`, `INCOMPLETE`, `ERROR` or `NOT_CHECKED`. A green badge means the lookups completed without these failures, not that every file has an analysis report or is safe. False positives are possible. No manifests or hashes are changed.

### VT coverage

The **VT coverage** badge next to VirusTotal links to [`misc/metrics/vt-coverage.json`](../misc/metrics/vt-coverage.json). It shows the percentage of distinct hashes in the entire committed `SHA256SUMS` snapshot for which the shared report cache contains a usable analysis (`NO_DETECTIONS` or `DETECTED`). Detections count towards coverage, not safety. Repeated files and aliases sharing a hash count once. Missing or incomplete reports do not count; stale reports still count as known, and their number is reported separately. An empty index or no matching cached records displays `unknown`, not an invented zero. A known `NO_REPORT` without any positive coverage displays 0%.

The report records the index's SHA-256, total and covered counts, fresh and stale reports, detections, missing reports and uncached hashes, the most recent lookup and available analysis-date range. Uncached hashes may have never been queried or may have had errors, incomplete results, or evicted cache entries; those reasons cannot be distinguished from the cache alone. This is coverage of the committed index, not of files omitted from it or new content not yet indexed. The badge uses a GitHub Actions-like compact style and colours the actual coverage ratio: red below 25%, orange from 25% to below 50%, yellow from 50% to below 75%, green from 75% to below 100%, dark green at exactly 100%, and grey when unknown. Colours indicate report coverage only, never a safety verdict. The GitHub mark is from [Octicons](https://github.com/primer/octicons/blob/main/icons/mark-github-16.svg) under the [MIT licence](../licenses/octicons.txt).

[`vt-coverage.yml`](../.github/workflows/vt-coverage.yml) recalculates after main-branch VirusTotal, Excavator and Hashes runs (even on failure), on changes to the index or coverage scripts, daily at 01:15 UTC, and on manual request. It restores the same report cache read-only and uses [`bin/vt-coverage.py`](../bin/vt-coverage.py); it needs no VirusTotal key or API requests. It publishes only the generated SVG and aggregate JSON on `main` when their content changes, retrying against the latest index on a concurrent push. A missing or evicted cache can reduce known coverage or make it unknown. The report is a snapshot from the last successful publication; GitHub image caching can delay the displayed value. Local offline tests: `python bin/test-vt-coverage.py`.

## Update tiers

Checking every manifest every 4 hours wastes work on packages whose upstream rarely releases, so each manifest belongs to one of three tiers, checked on its own schedule. [`bin/Watch-Tiers.ps1`](../bin/Watch-Tiers.ps1) decides the tier and moves packages between tiers in both directions; the settings and the EOL list are in [`update-tiers.json`](../update-tiers.json).

| Tier | Checked by | Which manifests |
|---|---|---|
| Frequent | `excavator-4h.yml`, every 4 hours | version changed less than `dailyAfterDays` days ago (30), names in `keepInExcavator`, and manifests without history yet |
| Daily | `excavator-1d.yml`, 00:10 UTC | every other manifest that is not EOL |
| EOL | `excavator-1mo.yml`, the 1st of each month | the manifests listed under `eol` |

Frequent and Daily are worked out from git history on every run and need no bookkeeping. The age of a version is the time since the last commit that changed the manifest's `version` value: the script compares the value commit by commit, following renames, so a commit that only reformats or renames a manifest does not count, and a new manifest counts from the commit that added it (even when git takes its content for a copy of another manifest). Both Excavators therefore check out the full history.

| Move | When | Rule |
|---|---|---|
| Frequent → Daily | any Excavator run | 30 days pass without a new version: the 4-hour run stops seeing the package, the daily one starts. |
| Daily → Frequent | the daily run that finds a new version | It updates the package like Excavator always does; the version is new, so the next 4-hour run takes it over. |
| Daily → EOL | `excavator-1mo.yml` | A manifest with `checkver` whose version has not changed for `eolAfterDays` days (365) is listed under `eol` with the date and the reason, unless it is in `keepInExcavator` or came back from EOL less than `eolAfterDays` days ago (`returned`), so a package whose update the daily run cannot finish does not bounce every month. |
| EOL → Daily | `excavator-1mo.yml` | Scoop's `checkver` runs on each EOL manifest. A new version of a manifest with `autoupdate` takes it off the list (recorded in `returned`), and the workflow starts Excavator 1d right away, which updates it; after that the package is Frequent. |
| stays EOL | `excavator-1mo.yml` | A new version of a manifest without `autoupdate` cannot be applied by a bot: the package stays listed, and an issue titled `<name>: new version <version> (no autoupdate)` asks for a manual update (one per version; an open one is not repeated). A `checkver` error (site down, page changed) is a warning in the run summary. A listed manifest that no longer exists is dropped. |

How each Excavator sees only its own tier: its first step runs `Watch-Tiers.ps1 -Hide -Tier <tier>`, which removes every other manifest from the working copy with git's sparse checkout (`/*`, `/bucket/**`, then `!/bucket/<name>.json` for each hidden one, passed through stdin). Scoop's `checkver` only sees the files that are there, and git marks the hidden ones as skipped, not deleted, so `auto-pr` neither checks nor commits them, while pulling, rebasing and pushing work as usual, also when someone changes a hidden manifest in the meantime. The two Excavators share a concurrency group, so they never run at the same time. Nothing else changes: CI, the issue and PR handlers, and the TLS and Hashes checks still see every manifest.

`update-tiers.json` is written by Excavator 1mo (as `github-actions[bot]`, one commit per run, listing what moved) and can be edited by hand: list a package under `eol` with a note, or put its name in `keepInExcavator` to keep it on the 4-hour schedule however long it goes without a release.

| Field | Means |
|---|---|
| `dailyAfterDays` | days without a new version before a package moves from Frequent to Daily (30) |
| `eolAfterDays` | days without a new version before a package becomes EOL (365) |
| `keepInExcavator` | names that always stay Frequent |
| `eol` | the EOL packages: name → `date: reason` |
| `returned` | packages sent back from EOL: name → date; protects them from becoming EOL again for `eolAfterDays` days |

```powershell
.\bin\Watch-Tiers.ps1                              # every manifest with its tier and the age of its version
.\bin\Watch-Tiers.ps1 -Check -Demote -WhatIf       # what the monthly run would change, without writing update-tiers.json
.\bin\Watch-Tiers.ps1 -Check                       # check the EOL packages now
```

## Failing checkver scripts

Scoop runs a manifest's `checkver.script` inside its own `checkver.ps1`, so an exception there (a timeout, a server error, a `throw`) stops checkver and with it the whole Excavator run: the updates already found are not written. Every checkver script that calls the network or can throw is therefore wrapped like this:

```powershell
# A failure is skipped and recorded, so it does not abort the whole Excavator run (docs/automation.md#failing-checkver-scripts).
try {
    <the script>
} catch { Write-Warning "<App>: checkver failed, skipped: $($_.Exception.Message)"; if ($env:CHECKVER_FAILURES) { Add-Content -LiteralPath $env:CHECKVER_FAILURES -Value "<App>: $($_.Exception.Message)" } }
```

The failing package gets no match and is skipped; the rest of the run goes on, and its updates and `SHA256SUMS` are pushed. `Excavator 4h` and `Excavator 1d` set `CHECKVER_FAILURES` to a file in the runner's temp folder, and their last step, *Fail if a checkver script was skipped*, lists every skipped package as an error and in the run summary and fails the run, so a skip is still noticed. Run by hand (`.\bin\checkver.ps1`), the variable is unset and the script only warns. `Excavator 1mo` already turns checkver errors into warnings itself (`Watch-Tiers.ps1 -Check`). A new checkver script that reaches the network uses the same wrapper.

## Checking TLS

[`bin/Test-Tls.ps1`](../bin/Test-Tls.ps1) collects every host the manifests use (homepage, downloads, `checkver`, `autoupdate`) and the mirrors in `mirrors.psd1`, and opens a TLS handshake to each one through Schannel, the same TLS stack Scoop downloads with. It sends no HTTP request and does not check revocation.

| Status | Means |
|---|---|
| `MITM` | only with `-Baseline` or `-CompareWithCI`: the chain ends in another root than in the baseline run ([see below](#comparing-with-github)) |
| `FAIL` | no TCP connection, no TLS handshake, an expired certificate, or one Windows does not trust |
| `WARN` | plain HTTP, TLS older than 1.2, a certificate that expires within 21 days (`-WarnDays`), or any `FAIL` of a host that manifests use only as their `homepage` |
| `OK` | everything else |

A host used only as a `homepage` cannot break an install or an update: Scoop never downloads from it. Its failure is shown as a `WARN` with the note *homepage only*, so a project site that is down for days (as `www.cromite.org` was in December 2026) does not turn the run red every day. When `checkver` reads the homepage itself (a regex without a `url`), the host is also listed as used by `checkver`, and a failure there stays a `FAIL`.

The *TLS* workflow runs it once a day: the table goes to the run summary, failures and warnings appear as annotations, and the run turns red when a host fails. It is a workflow of its own, not a job in Excavator, so a failure shows up as "TLS failed" (in GitHub's notifications too) and never as "Excavator failed". There the timeout is 30 s (`-TimeoutSec`, 15 s by default), and a host that gives no connection or no handshake is tried 2 more times, 60 s apart (`-Retries`, `-RetryDelaySec`), because a single dropped connection from a runner is common; the note says when a host needed a retry. Certificates are warned about 21 days ahead, so once a day is enough. A GitHub runner is outside Russia, so comparing with a run on your own PC tells where a problem is: a host that fails on both is broken on its own side; a host that fails only at home is blocked or filtered on the way.

```powershell
.\bin\Test-Tls.ps1                                  # all hosts, as a table
.\bin\Test-Tls.ps1 TrueConf, Radmin-VPN | Format-List  # these apps only, all details
.\bin\Test-Tls.ps1 PlanetSide-2* -Retries 2            # retry hosts that do not answer
```

### Comparing with GitHub

TLS protects a download only as long as the certificate is the host's own. Something between your PC and the host can show its own certificate instead, if Windows trusts the root it was issued from: an antivirus that scans HTTPS (Kaspersky and ESET install their own root for that), a corporate proxy, or a root CA installed for other reasons, such as the Russian *НУЦ Минцифры* root offered for government sites. The manifest's hash still catches a replaced file, but the manifest itself comes from GitHub over TLS too.

Each full run of the *TLS* workflow uploads its results as the artifact `tls-results` (kept 14 days): the roots a runner outside Russia sees. `-CompareWithCI` downloads the latest one with the [gh CLI](https://cli.github.com/) and compares the root of every host's chain with it:

```powershell
.\bin\Test-Tls.ps1 -CompareWithCI | Where-Object Status -ne 'OK'   # only what differs or fails
.\bin\Test-Tls.ps1 -Baseline .\tls-results.json                    # a saved run instead
```

`MITM` means that both runs got a certificate, but its chain ends in another root. Only the root is compared: intermediates change often (Let's Encrypt picks one of several at random). A CDN that serves other certificates in other regions gives the same picture, so look at the root named in the note before you panic: an antivirus or a proxy is usually easy to recognise by name. A host that fails only at home gets the note *fails only here*: it is blocked or filtered on the way. Russian filtering (TSPU) blocks or slows connections rather than replacing certificates, so it shows up this way, not as `MITM`.

## Checking hashes

The live Hashes log appends the architecture and, for multiple URLs in one field, the file position to the manifest name (for example `7zip [arm64, file 1/2]`). Single non-architecture downloads have no suffix. The result table still identifies the original manifest field.

Upstream sometimes replaces a released file under the same name and version: a rebuild, a re-signed binary (Google did it four times with Platform-Tools, see [`platform-tools`](packages/platform-tools.md)). Scoop's `checkver` re-hashes a manifest only when its version changes, so the manifest keeps the old hash and `scoop install` stops with *Hash check failed*. [`bin/Test-Hashes.ps1`](../bin/Test-Hashes.ps1) splits the manifests by where `autoupdate` takes the hash from, and each kind is watched in its own way:

| Hash from | Manifests | Checked | On a change |
|---|---|---|---|
| upstream (`autoupdate.hash.url`: a `.sha256` file, a checksums list, an index) | `.\bin\Test-Hashes.ps1 -Source Upstream -ListOnly` | on every Excavator run: the *Pick manifests to re-hash* step passes them to Excavator as forced (`SPECIAL_SNOWFLAKES`, Scoop's `checkver -ForceUpdate`), which costs one small request each | Excavator commits the new hash, with Scoop's usual title `<app>: Update to version <version>` (the version stays the same) |
| the file itself (Excavator downloads and hashes it) and manifests without `autoupdate` | `.\bin\Test-Hashes.ps1 -ListOnly` | the 1st of each month by the *Hashes* workflow, a workflow of its own so that its rare and serious failure does not drown among everyday TLS ones, which downloads every file and compares | the run turns red and an issue `<app>@<version>: hash mismatch` asks to check the file before accepting it |

The second kind is never re-hashed on its own: without a hash from upstream, a changed file may be a replaced one or a tampered one, and only a person can tell. The issue gives the command for the Excavator tier the package is in ([Update tiers](#update-tiers)); an EOL package has no Excavator run and is re-hashed locally with `.\bin\checkver.ps1 <app> -ForceUpdate`. The same goes for an EOL package with a hash from upstream: Excavator does not see it, so it is not re-hashed on every run. A failed download is only a warning: unreachable hosts are the TLS check's business. Nightly manifests are skipped, since Scoop does not check their hash.

```powershell
.\bin\Test-Hashes.ps1 -Source Upstream -ListOnly    # re-hashed by Excavator on every run
.\bin\Test-Hashes.ps1                                # download and compare all the others
.\bin\Test-Hashes.ps1 NetTime, Privoxy -Source All   # these manifests, whatever their hash source
```

### SHA256SUMS

[`SHA256SUMS`](../SHA256SUMS) in the bucket root lists the SHA-256 of every file the manifests download, in `sha256sum`'s format, one line per file: `<sha256>  <app>@<version>/<file>`, with the architecture as a folder for per-architecture files (`PuTTY@0.85/64bit/putty.zip`). [`SHA256SUMS.previous`](../SHA256SUMS.previous) keeps the hash each line had before its last change: the previous version's file, or the file upstream replaced under the same version. Older hashes are in git history.

It gives one hash format for every package, whatever the manifest stores: Scoop keeps one hash per file, and for a few packages that is upstream's SHA-1 (`platform-tools`) or SHA-512 (`PuTTY`, `Tabby`, `Cygwin-Runtime`). For those the file is downloaded on a GitHub runner, checked against the manifest's own hash, then hashed with SHA-256; the others give their SHA-256 as it is, so no download is needed. It is written by `.\bin\Test-Hashes.ps1 -UpdateSums`:

- Excavator 4h and 1d, after each run, for the manifests that run changed (*Update SHA256SUMS* step, commit `(chore): Update SHA256SUMS`);
- the *Hashes* workflow, monthly, for all manifests, unless a file failed its check: it catches manifests edited by hand, new packages and removed ones (commit `(chore): Rebuild SHA256SUMS`).

The files have LF line endings (`.gitattributes`), so `sha256sum -c` works on them on Linux. To check one download on Windows, compare `(Get-FileHash <file>).Hash` with its line.

## Issue handler

[`issues.yml`](../.github/workflows/issues.yml) runs Scoops issue handler from [ScoopInstaller/GithubActions](https://github.com/ScoopInstaller/GithubActions). It reads titles of the form `<app>@<version>: <problem>`: for *hash check failed* it downloads the file and, if the hash really changed, commits the new hash straight to `main` and closes the issue; for *download failed* and extraction errors it posts advice.

Committing a hash on someone elses word is the risk: if a file was replaced or tampered with, a strangers issue would make the bucket accept it, and Scoop would install it without complaint. So the handler runs by itself only on issues the owner opens. Any other issue waits:

1. Read the issue and check the file: the release page and its date, the signature of the binaries, VirusTotal.
2. If it is fine, add the `verify` label: on the issue page, the gear next to *Labels* in the right column, then `verify`. Only people with triage rights can add labels, so nobody else can start the handler.
3. The handler runs on that label as if the issue had just been opened.

For a manifest whose hash comes from upstream there is usually nothing to do: Excavator re-hashes it on every run ([Checking hashes](#checking-hashes)).

## Checking EVE-IPH builds

[`bin/Test-NetMetadata.ps1`](../bin/Test-NetMetadata.ps1) records what each .NET assembly can reach: referenced libraries, native DLLs and functions (P/Invoke), types and members used from other assemblies, string literals, and the IL size of every method; native files are recorded by SHA-256. It compares that with the approved snapshot in [`scripts/eve-iph/baseline.snapshot`](../scripts/eve-iph/baseline.snapshot) (JSON, named so that CI's schema check skips it):

| Level | Means |
|---|---|
| red | a new library, native DLL or native function; new use of networking, processes, the registry, dynamic code loading or code generation; a new string that looks like a URL, an IP address, a command or a registry path |
| yellow | more than 5 methods added, removed or resized in one assembly; a native file changed; a file appeared or disappeared |
| info | everything else that is new |

[`scripts/eve-iph/Watch-Upstream.ps1`](../scripts/eve-iph/Watch-Upstream.ps1) downloads a new build the way Scoop installs it and runs the check. `iph-watch.yml` turns a build without red findings into a pull request (branch `eve-iph/<version>`) with the report as its description, and a red one into an issue; nothing reaches `main` without a merge. Tried on the last three builds: 5.1.9669 → 9701 removed one method (`OnInitialize`, the minimum splash screen time), 9701 → 9721 resized one (`LoadPrices`), matching the release notes. The check cannot see harmful logic added inside an existing method without new strings or references; the method count is the only hint of that. It also does not cover EVE IPH's own updater, which pulls new builds straight from upstream on start. The workflow needs *Allow GitHub Actions to create and approve pull requests* (Settings → Actions → General).

```powershell
./bin/Test-NetMetadata.ps1 -Path (Get-ChildItem "$dir\*" -Include *.exe, *.dll).FullName -Baseline scripts/eve-iph/baseline.snapshot
./scripts/eve-iph/Watch-Upstream.ps1                 # report only
./scripts/eve-iph/Watch-Upstream.ps1 -Commit <sha>   # check a given LatestFiles commit
```

## Bucket statistics

[`statistics.yml`](../.github/workflows/statistics.yml) runs [`bin/bucket-statistics.py`](../bin/bucket-statistics.py) without network requests or credentials other than the repository's publishing token. It reads active JSON files directly in `bucket/` and counts retired JSON files separately in `deprecated/`. The [JSON report](../misc/metrics/statistics.json) identifies the manifest snapshot by a deterministic SHA-256 digest of file names and contents, and lists aliases and packages missing update configuration.

- **Manifests:** all active JSON manifest files, including aliases and separate release channels; not a count of distinct upstream projects.
- **Applications:** active non-alias manifest count, including separate release channels and versions.
- **Deprecated:** retired manifest count in `deprecated/`; not included in active counts or tiers. The badge shows the count, with its colour based on `deprecated / applications` (active non-alias manifests). The report and SVG title include the percentage. Zero is green, higher ratios use the inverse coverage palette, values above 100% remain red, and a zero denominator is unknown (grey).
- **Aliases:** dependency-only metapackages using the bucket's pinned LICENSE or a pinned package documentation file renamed to README.md as their sole download, following [Aliases](conventions.md#aliases). The standard global-install refusal guard in `pre_install` is allowed, but actual install hooks, installers, executables/shortcuts and update configuration exclude a package from this category. This count includes both single-target aliases and dependency bundles.
- **Frequent, Daily, EOL:** counts of all active manifests assigned to each Excavator schedule by `Watch-Tiers.ps1 -Show` (including aliases), with separate application/alias counts and name lists in the report. Uses the same read-only tier loader as VirusTotal and full git history. A mismatch or failed classification fails publication instead of claiming zero. The report includes the percentage of active non-alias applications in each tier. Daily and EOL badges use the same inverse coverage palette as Deprecated, based on their application share (excluding aliases); zero is green, higher shares move towards red, and unknown ratios are grey. The badge still shows the total number of manifests in the tier, with the application percentage in its SVG title. Frequent retains its blue count badge. EOL is the configured monthly schedule, not a guarantee of upstream end-of-support; it is distinct from Deprecated.
- **x86, x64, ARM64:** counts of active non-alias manifests with an explicit, non-empty `architecture.32bit`, `architecture.64bit` or `architecture.arm64` configuration and an effective download URL (architecture-specific or inherited from the top level). Counts can overlap. A generic download without an explicit variant remains unknown for that architecture: it may be neutral, architecture-specific or rely on emulation. No effective download means not declared. These are manifest-declaration counts, not verified native compatibility; no binary inspection, dependency resolution or emulation inference is performed. The report lists each group for every architecture. Verified neutral/shared-download classification is a separate follow-up.
- **FLOSS:** percentage of active non-alias applications whose declared licence is classified as free/open-source. The offline [licence policy](../bin/license-policy.json) derives its free identifier set from [SPDX 3.29.0](https://github.com/spdx/license-list-data/blob/v3.29.0/json/licenses.json) (OSI-approved or FSF-libre flags), with explicitly reviewed additions (PSF-2.0, whose published text grants use, modification and redistribution). Proprietary/freeware labels, known restricted source-available licences, mixed expressions and unknown identifiers have separate counts and package lists. The absence of an SPDX approval flag is not proof of proprietary licensing. AND/OR expressions count as FLOSS only when every branch is recognised as free; unreviewed WITH exceptions, custom identifiers and ambiguous strings remain unknown. Unknowns stay in the denominator. This measures manifest declarations, not a licence audit of the actual binaries, dependencies or bundled components. Update the pinned policy deliberately; no live licence lookup is needed in CI.
- **Checkver:** percentage of non-alias manifests with a non-empty string or object in `checkver`.
- **Autoupdate:** percentage of the same denominator with both configured `checkver` and a non-empty `autoupdate` object.

Manual and fixed-version packages remain in the denominator. The percentages describe configuration presence, not successful execution or current upstream versions. No eligible manifests means unknown, not zero. Before the first full calculation, unmeasured values are unknown. Tier counts refresh on tier configuration, classifier and manifest changes, after Excavator runs, and daily, since age alone can move a manifest between schedules. Both this workflow and VT coverage use [`bin/metric_badge.py`](../bin/metric_badge.py), with a label gradient sampled from the maintainer's GitHub Actions screenshot. Generated output changes only when the data changes; the workflow retries concurrent pushes and does not trigger on its own outputs. Run `python bin/test-bucket-statistics.py` for offline regression tests.
