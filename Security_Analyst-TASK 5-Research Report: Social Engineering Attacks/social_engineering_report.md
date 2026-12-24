# Research Report: Social Engineering Attack Types, Case Studies, and Prevention

**Author:** NYOTA BASEKE Kevin

**Date:** 15/12/2026 

**Topic:** Social Engineering (Phishing, Pretexting, Baiting, and Quid Pro Quo)  


---

## 1. Introduction

**Social engineering** is the practice of psychologically manipulating people into divulging confidential information, granting unauthorized access, or performing actions that compromise security. Unlike traditional cyberattacks that exploit software bugs or misconfigured firewalls, social engineering targets the **human element**—relying on natural human tendencies such as trust, curiosity, fear, urgency, and the desire to be helpful.

It is widely considered one of the most effective attack vectors because even the strongest technical defenses can be bypassed if an authorized user willingly hands over credentials or opens a malicious file. According to the **Verizon Data Breach Investigations Report (DBIR)**, the human element continues to play a role in the vast majority of breaches (consistently accounting for roughly **68%–74%** of reported breaches across recent editions, with **phishing** and **pretexting** among the top initial access actions).

---

## 2. Phishing

**Phishing** is a form of social engineering in which attackers send fraudulent messages disguised as trustworthy communications (such as a bank, IT department, delivery service, or executive) to trick recipients into clicking malicious links, downloading infected attachments, or entering credentials on fake websites.

### How Phishing Works

1. **Reconnaissance:** Attackers gather target email addresses, phone numbers, job titles, or vendor relationships.
2. **Lure Creation:** They craft an urgent or believable message (e.g., *"Your password expires in 2 hours"* or *"Unpaid invoice attached"*).
3. **Delivery:** The message is sent via email, SMS, phone call, or messaging app with a spoofed sender identity.
4. **Exploitation:** The victim clicks the link, enters credentials into a look-alike portal, or opens an attachment that installs malware.

### Common Types of Phishing

- **Spear Phishing:** Highly targeted phishing aimed at a specific individual, team, or organization using personalized details to appear legitimate.
- **Whaling:** A specialized form of spear phishing targeting high-profile executives (such as CEOs, CFOs, or board members) who hold sensitive access or financial approval authority.
- **Vishing (Voice Phishing):** Phishing conducted over phone calls, often using caller ID spoofing and urgency to trick victims into revealing sensitive details or approving multi-factor authentication (MFA) prompts.
- **Smishing (SMS Phishing):** Phishing delivered via text message (SMS), frequently impersonating banks, postal carriers, or IT alerts with shortened malicious links.

### Real-World Case Study: The 2011 RSA SecurID Spear Phishing Attack

In **March 2011**, attackers targeted **RSA Security**, the maker of the widely used SecurID two-factor authentication tokens. The attackers sent two different **spear phishing** emails with the subject line *"2011 Recruitment Plan"* to small groups of RSA employees. Although the email was caught by a spam filter, one employee retrieved it from their junk folder and opened the attached Excel file (`2011 Recruitment Plan.xls`).

The spreadsheet exploited a zero-day vulnerability in Adobe Flash to install a backdoor (**Poison Ivy**), allowing attackers to move laterally inside RSA's network and steal information related to SecurID tokens. This breach later enabled secondary attacks against defense contractors and highlighted how a single targeted email can compromise even a major security vendor.

### 4 Prevention Recommendations for Phishing

1. **Enforce Phishing-Resistant MFA:** Deploy multi-factor authentication across all accounts—ideally FIDO2/WebAuthn hardware keys or passkeys—so stolen passwords alone cannot grant access.
2. **Implement Email Authentication Standards:** Configure **SPF, DKIM, and DMARC** on organizational domains to reduce email spoofing and block fraudulent sender addresses.
3. **Run Regular Simulated Phishing & Training:** Train employees to inspect sender addresses, hover over links before clicking, and recognize urgency-based manipulation.
4. **Establish Clear Reporting Channels:** Provide a one-click *"Report Phishing"* button and encourage a blame-free culture so suspicious emails are reported immediately rather than hidden.

---

## 3. Pretexting

**Pretexting** is a social engineering attack in which an attacker fabricates a believable **scenario (pretext)**—often impersonating a trusted authority figure, coworker, IT technician, or vendor—to persuade a victim to share sensitive data or perform a privileged action.

### How an Attacker Builds a False Scenario

1. **Information Gathering:** Attackers research the target organization via LinkedIn, company websites, press releases, or prior data leaks to learn names, roles, internal tools, and reporting lines.
2. **Persona Creation:** They adopt a convincing identity (e.g., *"Help Desk Engineer"*, *"External Auditor"*, or *"Internal HR"*), sometimes spoofing a phone number or email address.
3. **Establishing Urgency or Authority:** The attacker invents a plausible problem (such as a locked account, a security audit, or an urgent system outage) that discourages the victim from questioning the request.
4. **Data Extraction:** Once trust is established, the attacker asks for the target asset—such as a password reset, MFA code, customer record, or wire transfer.

### Real-World Case Study: The 2020 Twitter Hack

In **July 2020**, attackers pulled off one of the highest-profile social engineering incidents in history by compromising **Twitter**. Rather than breaking through Twitter's technical perimeter directly, the attackers used **voice pretexting (vishing)** against Twitter employees, posing as internal IT support staff.

Using the fabricated pretext, they directed employees to a fake internal login page where they entered their corporate credentials and bypassed MFA. With access to internal administration tools, the attackers hijacked roughly 130 high-profile accounts—including verified accounts of politicians, executives, and major companies—to promote a cryptocurrency scam, netting over **$100,000** in Bitcoin within hours.

### 3 Prevention Measures for Pretexting

1. **Out-of-Band Identity Verification:** Require staff to independently verify unexpected requests by calling back on an official, pre-listed internal phone number or messaging via a verified internal channel—never using contact info provided by the requester.
2. **Strict Verification Policies for IT & Support:** Enforce formal identity-verification procedures before resetting passwords, issuing MFA tokens, or sharing sensitive records—even for executives or callers claiming urgency.
3. **Principle of Least Privilege:** Limit employee access to internal admin tools and customer data so a single compromised account cannot cause widespread damage.

---

## 4. Baiting

**Baiting** lures victims with the promise of something desirable—such as free software, confidential payroll files, movies, or an attractive physical item—to trick them into triggering malware or compromising their device. Unlike phishing, baiting explicitly relies on **curiosity or greed** as the primary hook.

### Physical vs. Digital Baiting

- **Physical Baiting:** Attackers leave physical storage devices—most commonly **infected USB flash drives**—in public or semi-public areas such as parking lots, lobbies, coffee shops, or conference rooms. Drives are often labeled with enticing names like *"Executive Bonuses"*, *"Q4 Layoffs"*, or *"Confidential"* to tempt finders into plugging them into a work computer.
- **Digital Baiting:** Attackers distribute malicious payloads online disguised as **free downloads**, cracked software, pirated media, browser extensions, or fake security updates. Once downloaded and executed, the file installs spyware, ransomware, or remote access trojans.

### Real-World Case Study: The 2008 U.S. Military USB Drive Incident ("Agent.btz")

In **2008**, the **U.S. Department of Defense (DoD)** suffered one of its most significant cybersecurity breaches after an infected USB flash drive—reportedly left in a parking lot at a U.S. military base in the Middle East—was picked up and plugged into a laptop connected to **U.S. Central Command (CENTCOM)**.

The drive contained a worm known as **Agent.btz**, which silently spread across both classified and unclassified military networks and attempted to exfiltrate data. The incident prompted the Pentagon to temporarily ban the use of removable USB storage devices and led to the creation of **U.S. Cyber Command**.

### 3 Prevention Measures for Baiting

1. **Disable Unauthorized Removable Media:** Use endpoint management policies to block unknown USB drives from automatically running code or mounting on corporate workstations.
2. **Restrict Software Downloads to Approved Sources:** Enforce application allow-listing and require employees to install software only from official, vetted company portals or verified vendor websites.
3. **Educate Staff on Found Devices:** Instruct employees never to plug unknown USB drives, cables, or peripherals into company hardware—instead turning them directly in to IT or physical security.

---

## 5. Quid Pro Quo (Bonus)

**Quid Pro Quo** (Latin for *"something for something"*) is a social engineering attack in which the attacker offers a **service, benefit, or reward** in exchange for sensitive information or system access. For example, an attacker might call random extensions pretending to be IT support offering *"free tech assistance"* or *"a quick computer speedup,"* asking the employee to disable their antivirus or read back their login credentials in return.

### Prevention

- **Verify Unsolicited Offers:** Remind staff that legitimate IT support rarely offers unsolicited troubleshooting or requests passwords over the phone.
- **Check Ticket Numbers:** Require employees to ask for an official support ticket number and confirm it inside the company's service desk portal before granting remote access.
- **Never Share Passwords or MFA Codes:** Reinforce that authorized IT staff will never need a user's personal password or one-time MFA code.

---

## 6. Comparison Table of Social Engineering Attacks

| Attack Type | Primary Target | Psychological Lever Exploited | Best Countermeasure |
| :--- | :--- | :--- | :--- |
| **Phishing** (Spear, Whaling, Vishing, Smishing) | Broad users, specific employees, or senior executives | Urgency, fear, authority, trust | Phishing-resistant MFA (FIDO2/WebAuthn) + email authentication (SPF/DKIM/DMARC) |
| **Pretexting** | Help desk staff, HR, finance, or employees with privileged access | Authority, trust, helpfulness, urgency | Out-of-band identity verification and strict verification procedures |
| **Baiting** (Physical & Digital) | General employees, office visitors, or software users | Curiosity, greed, desire for free items | Disable unauthorized USB media + enforce approved software allow-lists |
| **Quid Pro Quo** | Office workers, remote staff, or non-technical employees | Reciprocity ("something for something"), helpfulness | Require verified IT ticket numbers and prohibit sharing passwords/MFA codes |

---

## 7. Organisational Recommendations: 5-Point Employee Security Awareness Training Checklist

1. **Recognize Red Flags Across Channels:** Train employees to spot urgency, spoofed sender addresses, unexpected attachments, mismatched URLs, and unsolicited phone or SMS requests.
2. **Enforce Verification Before Action:** Require out-of-band verification (calling a known internal number or checking a ticketing system) before sharing sensitive data, resetting access, or approving financial transfers.
3. **Practice Safe Device & Download Habits:** Establish clear rules against plugging in unknown USB drives, using public charging stations without data blockers, or downloading unapproved software.
4. **Protect Credentials and MFA:** Ensure staff use unique passwords via an approved password manager, never reuse corporate passwords, and never approve unexpected MFA push notifications ("MFA fatigue" attacks).
5. **Run Regular Drills and Encourage Fast Reporting:** Conduct periodic phishing simulations, update training annually (and during onboarding), and provide a simple, blame-free reporting button for suspected incidents.

---

## 8. References

1. **Cybersecurity and Infrastructure Security Agency (CISA).** *Security Tip (ST04-014): Avoiding Social Engineering and Phishing Attacks.* Available at: https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks
2. **Verizon.** *Data Breach Investigations Report (DBIR).* Available at: https://www.verizon.com/business/resources/reports/dbir/
3. **SANS Institute Reading Room.** *Social Engineering Attacks and Defenses Research Papers.* Available at: https://www.sans.org/reading-room/
4. **Wired.** *Inside the 2011 RSA SecurID Spear Phishing Attack / The Twitter 2020 Hack.* Available at: https://www.wired.com/
5. **Dark Reading.** *Enterprise Coverage of Social Engineering, Phishing, and Pretexting Incidents.* Available at: https://www.darkreading.com/
