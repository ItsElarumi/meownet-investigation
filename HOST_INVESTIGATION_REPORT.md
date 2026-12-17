# MEOWNET WINDOWS CLIENT — HOST INVESTIGATION REPORT

## Supplemental technical report

**Research project:** Elarumi Research  
**Case reference:** ELR-MNW-2026-001  
**Investigation period:** 16–17 December 2026  
**Report date:** 17 December 2026  
**Repository:** https://github.com/ItsElarumi/meownet-investigation  
**System:** Windows 10 Home, build 19045.6466  
**Hostname recorded in event XML:** Predator

> **Relationship to the main report:** This document supplements `INVESTIGATION_REPORT.md`. The main report concerns public records, legal disclosures and software provenance. This supplemental report records a separate examination of one Windows installation and its associated event logs and network capture. It does not replace or silently amend the earlier public-record findings.

---

## 1. Executive summary

This examination reviewed MeowNet Launcher 2.0.8, its local RecRoom installation, Windows Defender events, Malwarebytes installation activity, PowerShell script-block records and selected Wireshark traffic.

The strongest host-level findings are:

1. Windows Defender recorded that real-time protection was disabled at **20:43:22 UTC on 16 December 2026** (Defender Operational Event 5001, Record ID 600).
2. MeowNet Launcher contains implementation strings for requesting a Windows Defender folder exclusion through elevated PowerShell.
3. Four PowerShell Event 4104 records between 20:49 and 20:50 referenced a temporary MeowNet script. The script body was not recovered.
4. The launcher's own log recorded four failed Defender exclusion attempts.
5. Malwarebytes service and driver installation activity occurred around the same general period, followed by Windows Security Center reporting Malwarebytes as on.
6. MeowNet-specific DLLs named `WoofGuard.dll` and `KittyPC.dll` were loaded into the RecRoom process. The available evidence does not establish their exact runtime behaviour.
7. A small encrypted network stream was associated with launcher process metadata, but its application-level purpose could not be determined.

**Overall assessment:** Security-relevant behaviour and unresolved attribution. The evidence does not establish who initiated the earlier Defender shutdown, whether MeowNet caused it, whether an exclusion was successfully added through another mechanism, or whether the examined software performed malicious activity. No definitive malware determination is made.

---

## 2. Scope and method

The examination used read-only inspection of:

- Windows Defender Operational events.
- Windows System and Application event logs.
- PowerShell Operational Event 4104 records.
- Windows Security Center antivirus registration.
- Service and process information.
- MeowNet launcher logs.
- File metadata, Authenticode status and SHA-256 hashes.
- Loaded modules in the RecRoom process.
- Selected packets from a supplied Wireshark capture.

This was not a complete forensic disk image, a full memory forensic examination, a backend audit or a complete reverse-engineering assessment. No private server-side records were available.

The findings below distinguish direct observations from interpretations. Event timestamps are reported in UTC based on the supplied event XML and system context.

---

## 3. Timeline

All times refer to 16 December 2026 (UTC).

| Time | Observation | Source |
|---|---|---|
| 20:40:47 | Windows Defender and McAfee service configuration changes recorded | System EVTX |
| 20:40:54 | Defender service startup reported | Defender Event 5007 |
| 20:42:05–20:43:50 | Malwarebytes services and drivers installed | System EVTX |
| 20:43:22 | Defender real-time protection disabled | Defender Event 5001, Record 600 |
| 20:43:24–20:43:26 | Security Center reported Defender snoozed | Application EVTX |
| 20:43:26 | TamperProtection-related configuration values changed | Defender Event 5007, Records 628–629 |
| 20:43:28–20:43:30 | Sample-submission and SpyNet settings changed | Defender Event 5007, Records 630–632 |
| 20:43:52 | Security Center reported Defender off | Application EVTX |
| 20:43:56–20:44:07 | Security Center reported Malwarebytes on | Application EVTX |
| 20:44:45 | MeowNet Launcher 2.0.8 started | `launcher.log` |
| 20:49:15 | First recorded PowerShell wrapper invocation | PowerShell Event 4104 |
| 20:49:24 | Launcher recorded Defender exclusion failure | `launcher.log` |
| 20:49:32 | Second wrapper invocation | PowerShell Event 4104 |
| 20:49:39 | Launcher recorded another exclusion failure | `launcher.log` |
| 20:50:18 | Third wrapper invocation | PowerShell Event 4104 |
| 20:50:24 | Launcher recorded another exclusion failure | `launcher.log` |
| 20:50:48 | Fourth wrapper invocation | PowerShell Event 4104 |
| 20:50:54 | Launcher recorded another exclusion failure | `launcher.log` |
| 20:52:14 | Launcher recorded installation/update completion | `launcher.log` |
| 20:53:57–20:54:03 | Launcher recorded a game launch with `started=true` | `launcher.log` |
| 21:21:23 | RecRoom process creation time | Process inspection |
| 21:21:27 | Another game launch recorded | `launcher.log` |
| 21:28:02 | Launcher-associated encrypted packet observed | Wireshark capture |

The Defender Event 5001 timestamp precedes the four recorded MeowNet exclusion-wrapper attempts by several minutes. This chronology is important and does not establish causation.

---

## 4. Windows Defender findings

### 4.1 Event 5001 — real-time protection

- **Time:** 20:43:22.232 UTC
- **Record ID:** 600
- **Provider:** Microsoft-Windows-Windows Defender
- **Message:** Microsoft Defender Antivirus real-time protection scanning for malware and other potentially unwanted software was disabled.
- **Event execution Process ID:** 18636
- **Security identity:** `S-1-5-18` (Local System)

This event directly confirms that Defender recorded real-time protection being disabled.

The Process ID and Local System identity are event metadata describing the provider's execution context. They do not, by themselves, identify the external process or user action that initiated the change.

Queries against the exported System and Application EVTX files did not identify a corresponding initiating process for PID 18636. Attribution therefore remains unresolved.

### 4.2 Event 5007 — configuration changes

| Time | Record ID | Recorded change |
|---|---:|---|
| 20:43:26 | 628 | TamperProtection: `0x1` → `0x4` |
| 20:43:26 | 629 | TamperProtectionSource: `0x5` → `0x2` |
| 20:43:28 | 630 | SubmitSamplesConsent: `0x1` → `0x0` |
| 20:43:29 | 631 | SpyNetReporting: `0x2` → `0x0` |
| 20:43:30 | 632 | LastMAPSFailureTimeString changed |

The numerical TamperProtection values have not been independently decoded in this examination. The values must not be described as proof that Tamper Protection was disabled.

The events show that Defender recorded configuration changes. They do not establish which external actor requested them.

### 4.3 Defender service state

At the time of later inspection:

- The WinDefend service was stopped and configured as Manual.
- No MsMpEng process was returned by the process query.
- A `Get-MpPreference` query failed with error `0x800106ba`, indicating the Defender provider/service was unavailable to that query at that time.

These are state observations, not proof of who caused the state or whether a particular exclusion existed. No successful exclusion listing was obtained.

---

## 5. MeowNet Launcher findings

### 5.1 Launcher identification

**Version:** 2.0.8  
**SHA-256:** `6113F46F66E5903AA967831B00F08FA9A1E00F58684FDAC2337717C58FA57FB1`  
**Authenticode:** NotSigned

The launcher binary's strings include references to:

- `defender_exclude`
- `Add-MpPreference`
- `ExclusionPath`
- Windows Defender
- PowerShell
- `Start-Process`
- `RunAs`

The extracted command structure includes an elevated PowerShell invocation referencing a temporary script. This supports the conclusion that the launcher contains functionality intended to request an elevated Defender exclusion.

Static strings alone do not prove that every related code path executed.

### 5.2 PowerShell Event 4104 records

Four script-block records referenced:

`C:\Users\RumiL\AppData\Local\Temp\meownet-av-27296.ps1`

Recorded times and Event Record IDs:

| Time | Record ID |
|---|---:|
| 20:49:15 | 599 |
| 20:49:32 | 649 |
| 20:50:18 | 693 |
| 20:50:48 | 744 |

The recorded wrapper launched PowerShell with elevation requested through `-Verb RunAs`, a hidden window and non-interactive arguments.

The temporary script body was not recovered. A later search did not locate the referenced file in the searched directories. This does not prove that it never existed or that it was never executed.

The wrapper's error-handling branch does not establish that a UAC prompt was cancelled or that the elevated operation failed. The launcher's own log, however, separately recorded exclusion failures.

### 5.3 Launcher log

The log at:

`%LOCALAPPDATA%\MeowNet\logs\launcher.log`

recorded four messages stating:

`defender exclusion failed: Windows Defender didn't accept the exclusion.`

The log also recorded CDN metadata errors, repeated install/update lock errors, installation completion at 20:52:14 and successful game-start results.

The log directly supports the conclusion that the launcher reported its Defender exclusion attempts as unsuccessful. It does not rule out an exclusion being created through another mechanism.

---

## 6. RecRoom installation and loaded modules

### 6.1 Process and executable

**Executable:**

`C:\Users\RumiL\AppData\Local\MeowNet\Player\RecRoom.exe`

- PID: 10720
- Parent PID: 18484
- Process creation time: 16 December 2026, 21:21:23
- File size: 653,824 bytes
- SHA-256: `EC64A34D8C7A06429B3876882385FC53E02619F30B2F9B4F00C0A2BF69A8BA6E`
- Authenticode: NotSigned

An absent Authenticode signature is not, by itself, proof of malware or tampering.

### 6.2 Loaded modules

The module inventory included:

- `UnityPlayer.dll`
- `GameAssembly.dll`
- `baselib.dll`
- `WoofGuard.dll`
- `KittyPC.dll`
- `EasyAntiCheat.dll`
- Steam-related modules
- `mbamsi64.dll` from the Malwarebytes installation directory

This establishes that the named modules were loaded into the inspected process at the time of the query. A module list does not establish the exact functions performed by each module or prove that a particular hook was active.

### 6.3 WoofGuard.dll

- Size: 3,689,008 bytes
- SHA-256: `33F4B892605B47EE28249BF3D479597600C8C4440827918541E8A5278E2B6157`
- Authenticode: NotSigned
- Useful company/product metadata: not identified

The component's exact purpose remains unknown. Its name and unsigned status are insufficient to classify it as malicious.

### 6.4 KittyPC.dll

- Size: 23,437,360 bytes
- SHA-256: `2C345867FCC779A804FB037799F683C4149242D67EC49496E312B29FCCB819B0`
- Authenticode: NotSigned
- File version: 1.3.4.0
- Product name: MinHook DLL
- Company metadata: Tsuda Kageyu

MinHook is a Windows API hooking library. Its presence is consistent with software that may use function interception for instrumentation, compatibility or other purposes. The available evidence does not identify which functions, if any, were hooked or establish malicious use.

### 6.5 Easy Anti-Cheat

Two examined Easy Anti-Cheat DLL copies had the same SHA-256:

`C9F1887CDFE6E8C934650C340BE6B73155348633F83C78544D62755621143C13`

Both had valid Authenticode signatures from EasyAntiCheat Oy. This confirms that the two examined files were byte-for-byte identical and validly signed when checked.

It does not establish the status or integrity of every anti-cheat component in the installation.

### 6.6 File timestamps

The examined `WoofGuard.dll`, `KittyPC.dll`, `RecRoom.exe`, `GameAssembly.dll` and `UnityPlayer.dll` files shared a recorded creation/modified timestamp of 16 December 2026 at 20:49:26.

This is consistent with the files being staged as part of the same installation operation. Filesystem timestamps alone do not prove the precise download, creation or execution event.

---

## 7. Malwarebytes and Security Center observations

The investigation observed:

- Malwarebytes installer/service and driver installation activity beginning around 20:42.
- MBAMService running during later inspection.
- Malwarebytes registered as an antivirus product in Windows Security Center.
- Defender reported as snoozed and then off.
- Malwarebytes reported as on shortly afterwards.

The sequence is consistent with Windows Security Center transitioning its reported antivirus-provider state.

The Service Control Manager records contained an execution Process ID of 1528. That field represents the event provider's execution context and does not, by itself, identify the original process that requested the service changes.

The evidence does not establish that Malwarebytes initiated the Defender shutdown or configuration changes. Nor does it establish that MeowNet initiated them.

---

## 8. Network observations

**Capture:** `C:\Users\RumiL\Desktop\Wuresharkl-Meow.Net\1.pcapng`  
**Tool:** Wireshark/TShark 5.0.0  
**Examined stream:** TCP stream 90

Observed packet details:

- Remote endpoint: `172.67.69.245:443`
- Local endpoint: `192.168.1.136:54948`
- Frame 14658: server-to-client, 24 bytes TCP payload, dissected as TLS Application Data
- Frames 14659 and 14660: acknowledgements without payload
- Approximate timestamp: 21:28:02 UTC on 16 December 2026

The examined stream did not contain the TCP handshake or TLS Client Hello. The hostname, connection initiation, encrypted application contents and purpose could not be established.

The same remote IP appeared in other streams associated with RecRoom process metadata. This does not prove that those streams shared an application-level service or purpose.

**Assessment:** Encrypted traffic associated with launcher process metadata was observed. Its application-level purpose remains undetermined.

---

## 9. Preserved event-log exports

The following files were exported to:

`C:\Users\RumiL\Desktop\MeowNet-Investigation`

| File | Size | SHA-256 |
|---|---:|---|
| Application.evtx | 2,166,784 bytes | `4F3039F09FA29B03B0D95003184D564B5B0769625D9C5E959FB34258A68A9669` |
| Defender-Operational.evtx | 1,118,208 bytes | `7072B45F0C37A3A1FE79F409303716AD360E27239B41BABA141F92DC0D7FF87B` |
| System.evtx | 2,166,784 bytes | `BC84AD20ACDC5036AADB5D60821FC625787087A4A1CB5B975F09541F292D52C1` |

A SHA-256 manifest was created alongside these exports. The hashes support later checks that the preserved copies have not changed since the manifest was generated. They do not independently prove the original logs were complete or establish a formal chain of custody.

---

## 10. Confirmed observations and unresolved questions

### Confirmed by the examined records

- Defender Event 5001 recorded real-time protection being disabled at 20:43:22.
- Defender recorded subsequent configuration changes.
- MeowNet Launcher contains Defender exclusion-related implementation strings.
- Four PowerShell Event 4104 records referenced a MeowNet temporary script.
- The launcher log recorded four failed Defender exclusion attempts.
- Malwarebytes installation and Security Center registration activity occurred during the same general period.
- WoofGuard.dll and KittyPC.dll were loaded into the RecRoom process.
- KittyPC.dll metadata identifies it as a MinHook DLL.
- The two examined Easy Anti-Cheat DLL copies were identical and validly signed.
- Encrypted network traffic associated with launcher process metadata was present in the capture.

### Not established

- Who initiated Defender's real-time protection shutdown.
- Whether MeowNet caused the shutdown.
- Whether the temporary PowerShell script successfully executed.
- Whether a Defender exclusion was added through another mechanism.
- The exact purpose of WoofGuard.dll.
- Which hooks, if any, KittyPC.dll activated.
- Whether any information was exfiltrated.
- Whether the encrypted traffic was malicious.
- Whether Malwarebytes initiated any Defender configuration change.

---

## 11. Assessment

The evidence identifies security-relevant behaviour that warrants documentation, particularly the launcher's Defender exclusion functionality and the recorded Windows Defender state changes.

The chronology is material: Defender's real-time protection shutdown was recorded before the four observed MeowNet exclusion-wrapper attempts. The available evidence is insufficient to attribute that earlier shutdown to MeowNet, Malwarebytes or another specific application.

Unsigned binaries and hooking-library metadata justify further identification, but do not independently prove malicious activity. The examined network stream does not reveal its application-level purpose.

**Final assessment:** Security-relevant observations; attribution unresolved; malware determination not established.

This report does not claim that MeowNet is malware, that data was stolen, or that any specific party intentionally disabled Defender.

---

## 12. Evidence handling and limitations

- Preserve the original EVTX exports and SHA-256 manifest.
- Keep original binaries unchanged; use separate working copies for any further analysis.
- Record collection time, source path and hash for new evidence.
- Do not publish authentication databases, session files, cookies, tokens, credentials or private account information.
- Do not disable security controls or create exclusions to reproduce the launcher's behaviour.
- Treat future findings as additions to this dated snapshot, not as retroactive proof of earlier hypotheses.

**Report status:** Preliminary supplemental host investigation  
**Attribution status:** Unresolved  
**Malware determination:** Not established

---

**Elarumi Research**  
*Beyond the Game. Beyond expectations.*

**Report date: 17 December 2026**
