-- AI hacking column, expanded at the editor's request (2026-12-30, his words: "ADD IMAGE IN IT AND EXPAND: ADD MORE LOGIC AND INFORMATION").
-- Adds a scale section with sourced figures, a why-it-works section, more defences, a reader checklist, a sources list,
-- and two inline real photos hosted on the site (licences read on their Wikimedia Commons pages on 2026-12-30).
-- Keeps the story's status, slug, byline and hero photo as they are.

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) SELECT 'bd-20261229-op-ai-hacking-ev2', id, status, status, 'newsroom-assistant', 'Column expanded at the editor''s request: sourced figures, two inline photos, checklist.', '2026-12-30T17:30:00.000Z' FROM stories WHERE id = 'bd-20261229-op-ai-hacking';
UPDATE stories SET body = 'Attackers now use AI at every step, from writing the bait to cloning a voice. Here is how it works, why it succeeds, and what stops it.

## The Scale of the Problem

- **Record losses:** Americans reported $20.9 billion in cybercrime losses to the FBI in 2025, up from $16.6 billion in 2024.
- **More victims:** the FBI''s Internet Crime Complaint Center logged more than 1 million complaints in 2025.
- **Email fraud:** business email compromise alone cost victims about $3 billion in 2025.
- **People are the target:** nearly 60% of breaches involve a human element, according to Verizon''s 2025 Data Breach Investigations Report.
- **Ransomware:** Verizon found ransomware in 44% of the breaches it studied in 2025.

## How Hackers Use AI

- **Phishing:** AI writes flawless, personalised scam emails in seconds, in any language. The old warning signs, bad grammar and odd phrasing, are disappearing.
- **Deepfake video:** in early 2024 an Arup employee in Hong Kong sent about $25 million to five bank accounts after a video call with what looked like the firm''s CFO and colleagues. Arup said "false voices and images were used."
- **Voice cloning:** in May 2025 the FBI warned that criminals were sending AI-generated voice messages that sounded like senior US officials, to get targets to click links and give up account access.
- **Malware:** AI helps attackers write and reshape code so it no longer matches what antivirus tools look for.
- **Recon:** AI scrapes LinkedIn and social media to learn names, roles and routines, so the scam fits the target.
- **Password cracking:** AI learns patterns from leaked passwords and guesses smarter, so reused or predictable passwords fall fast.
- **Fake chatbots and sites:** convincing clones of real brands and help desks steal logins and card details.

![A woman on a mobile phone call](/img/columns/ai-scam-phone-call.jpg "Voice-cloning scams arrive as ordinary phone calls; a cloned voice can sound like a boss or a relative. The person shown is not connected to this column. Photo: Ehimetalor Unuabona / Unsplash via Wikimedia Commons, CC0")

## Why These Attacks Work

- **Speed and scale:** work that took a criminal team days now takes minutes, so attackers can hit thousands of people at once.
- **We trust faces and voices:** deepfakes turn that trust into a weapon.
- **Urgency:** every scam pushes you to act now, before you have time to check.
- **One weak link is enough:** a single reused password, unpatched server or rushed click can open the door.
- **Partners widen the risk:** Verizon found third-party involvement in breaches doubled to 30% in its 2025 report.

## How to Stop Them

- **Phishing-resistant MFA:** CISA calls phishing-resistant MFA the standard to aim for and names FIDO passkeys and security keys as the only widely available kind. Text-message codes are better than nothing, but they can be stolen.
- **Verify by call-back:** confirm any money or access request on a number you already know, never one given in the message.
- **Family code word:** the FBI suggests agreeing a secret word with family to check a caller is really who they say.
- **Slow the money down:** require two people to approve wire transfers and any change to bank details.
- **AI-based defence:** email filters and endpoint tools that spot unusual behaviour, not just known threats.
- **Train staff:** run regular phishing and deepfake drills, and reward people who report a suspicious message.
- **Zero trust:** give the least access needed, segment networks and log everything.
- **Patch fast:** update systems quickly and remove unused accounts.
- **Back up offline:** keep backups ransomware can''t reach, and test that they restore.
- **Incident plan:** know who does what, and who to call, when an attack hits.
- **Report it:** victims can report to the FBI at [ic3.gov](https://www.ic3.gov/).

![Three hardware security keys on a table](/img/columns/hardware-security-keys.jpg "Hardware security keys like these use the FIDO standard, which fake login pages cannot phish. Photo: Tony Webster / Wikimedia Commons, CC BY 2.0")

## A Quick Checklist for Readers

- **Turn on passkeys** or an authenticator app for email, banking and social media.
- **Never share a one-time code** with anyone, by any channel.
- **Hang up and call back** on a number you already have when a call asks for money or codes.
- **Check before you click:** look closely at sender addresses, links and spelling.
- **Update your devices** and use a different password for every account.

## Sources

- [FBI 2025 cybercrime losses, SecurityWeek](https://www.securityweek.com/fbi-cybercrime-losses-neared-21-billion-in-2025/amp/)
- [Verizon 2025 Data Breach Investigations Report news release](https://www.verizon.com/about/news/feed/2025-data-breach-investigations-report-emea)
- [Human element in 60% of breaches, Mimecast on the Verizon report](https://www.mimecast.com/en/blog/verizon-60-of-breaches-involve-human-error/)
- [Arup deepfake fraud, CFO Dive](https://www.cfodive.com/news/scammers-siphon-25m-engineering-firm-arup-via-ai-deepfake-cfo/716501/)
- [FBI warning on AI voice messages, IC3](https://www.ic3.gov/PSA/2025/PSA250515)
- [CISA guidance on multifactor authentication](https://www.cisa.gov/MFA)

*Shaheen Arif is the Editor of Boston Daily and an AI implementer. This article represents his opinion.*', dek = 'AI makes scams faster, cheaper and more convincing. Here is how attackers use it, why it works, and the habits and tools that still stop most of them.', updated_at = '2026-12-30T17:30:00.000Z' WHERE id = 'bd-20261229-op-ai-hacking';
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src3', 'bd-20261229-op-ai-hacking', 'FBI: Cybercrime losses neared $21 billion in 2025', 'https://www.securityweek.com/fbi-cybercrime-losses-neared-21-billion-in-2025/amp/', 'SecurityWeek', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T17:30:00.000Z', 'FBI IC3 2025 report: $20.877B losses (2024: $16.6B), 1,008,597 complaints, BEC about $3B.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src4', 'bd-20261229-op-ai-hacking', 'Verizon 2025 Data Breach Investigations Report news release', 'https://www.verizon.com/about/news/feed/2025-data-breach-investigations-report-emea', 'Verizon', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T17:30:00.000Z', 'Ransomware in 44% of breaches; third-party involvement doubled to 30%.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src5', 'bd-20261229-op-ai-hacking', 'Verizon: 60% of breaches involve human error', 'https://www.mimecast.com/en/blog/verizon-60-of-breaches-involve-human-error/', 'Mimecast', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T17:30:00.000Z', 'Nearly 60% of breaches involve a human element (Verizon 2025 DBIR).', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src6', 'bd-20261229-op-ai-hacking', 'Scammers siphon $25M from engineering firm Arup via AI deepfake CFO', 'https://www.cfodive.com/news/scammers-siphon-25m-engineering-firm-arup-via-ai-deepfake-cfo/716501/', 'CFO Dive', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T17:30:00.000Z', 'About $25M sent to five Hong Kong accounts after a deepfake video call; Arup told the FT false voices and images were used.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src7', 'bd-20261229-op-ai-hacking', 'FBI PSA I-051525-PSA: senior US officials impersonated', 'https://www.ic3.gov/PSA/2025/PSA250515', 'FBI IC3', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T17:30:00.000Z', 'May 15, 2025 warning: AI-generated voice messages impersonating senior US officials; tips include call-back and family secret word.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src8', 'bd-20261229-op-ai-hacking', 'CISA: More than a password (MFA)', 'https://www.cisa.gov/MFA', 'CISA', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T17:30:00.000Z', 'Phishing-resistant MFA is the standard; FIDO/WebAuthn is the only widely available phishing-resistant authentication.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src9', 'bd-20261229-op-ai-hacking', 'File:Concerned Phone Call (Unsplash).jpg', 'https://commons.wikimedia.org/wiki/File:Concerned_Phone_Call_(Unsplash).jpg', 'Wikimedia Commons (Ehimetalor Unuabona / Unsplash)', 'web', 'PUBLIC_DOMAIN', 1, 0, '2026-12-30T17:30:00.000Z', 'Inline photo, CC0 1.0. Hosted at /img/columns/ai-scam-phone-call.jpg. Checked 2026-12-30.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src10', 'bd-20261229-op-ai-hacking', 'File:U2F Hardware Authentication Security Keys (Yubico Yubikey 4 and Feitian MultiPass FIDO) (42286852310).jpg', 'https://commons.wikimedia.org/wiki/File:U2F_Hardware_Authentication_Security_Keys_(Yubico_Yubikey_4_and_Feitian_MultiPass_FIDO)_(42286852310).jpg', 'Wikimedia Commons (Tony Webster)', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T17:30:00.000Z', 'Inline photo, CC BY 2.0, not altered. Hosted at /img/columns/hardware-security-keys.jpg. Checked 2026-12-30.', 'newsroom-assistant', '2026-12-30T17:30:00.000Z');
