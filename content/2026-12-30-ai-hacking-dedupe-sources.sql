-- AI hacking column: remove the Sources list from the body, because the story page already shows the same sources
-- in its own Sources box (from story_sources), so readers saw the list twice. Nothing else changes.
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

*Shaheen Arif is the Editor of Boston Daily and an AI implementer. This article represents his opinion.*', updated_at = '2026-12-30T17:40:00.000Z' WHERE id = 'bd-20261229-op-ai-hacking' AND body LIKE '%[Arup deepfake fraud, CFO Dive]%';
