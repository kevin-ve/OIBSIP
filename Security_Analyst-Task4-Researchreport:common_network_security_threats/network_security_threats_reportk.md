# Common Network Security Threats

**Author:** NYota BASEKE Kevin
**Program:** Oasis Infobyte Internship,Cybersecurity-Task 4
**Hashtag:** #oasisinfobyte

## 1. Introduction

Almost everything we do today, from banking to school to health care, depends on networks. That makes the network an attractive target. A network attack can stop a service from working, silently read private data, or trick a user into trusting a fake destination. These attacks are cheap to launch compared with the damage they can cause, and many use weaknesses that were built into internet protocols decades ago, when security was not a design goal. This report explains four common network threats: denial-of-service attacks, man-in-the-middle attacks, IP spoofing and DNS poisoning. For each one it describes how the attack works, a real incident, the impact, and three practical defences.

## 2. Denial-of-Service (DoS) and Distributed Denial-of-Service (DDoS) attacks

### How it works

A denial-of-service attack tries to make a service unusable by overwhelming it with more work than it can handle. The target may run out of bandwidth, processing power or connection slots, so real users cannot get through. CISA describes a DoS attack as one that denies legitimate users access to resources . In a **distributed** attack (DDoS), many machines attack the same target at once. Those machines are usually ordinary computers or devices infected with malware and controlled together as a **botnet**, and the infected owners are victims too. Because the traffic comes from thousands of places, simple blocking of one address does not work.

### Real-world example: the Dyn attack (October 2016)

On 21 October 2016, attackers flooded Dyn, a company that provides DNS (the internet's address book) for many large websites. As a result, popular services including Twitter, Reddit, Netflix and others became unreachable for many users in Europe and North America, in waves that lasted for much of the day. Dyn reported that the Mirai botnet, made of infected internet-connected devices such as cameras and home routers, was a primary source, with an estimated 100,000 infected devices. The attack was hard to filter because many ordinary computers kept retrying failed DNS requests, which added legitimate-looking traffic on top of the attack traffic.

### Impact

Lost sales and productivity, damaged reputation, and the cost of recovery. The Dyn case also shows a chain effect: the attack did not hit the big websites directly, but a shared service they all depended on.

### Three mitigation strategies

1. **Use a DDoS protection service.** CISA recommends enrolling in a service that detects abnormal traffic, filters out the attack traffic and passes on the clean traffic.
2. **Spread the load and plan for capacity.** Use more than one DNS provider and servers in different locations, so one flooded location does not take the whole service down. Keep extra bandwidth and rate limits ready.
3. **Prepare a response plan and harden devices.** Know who to call at your internet provider, rehearse the plan, and change default passwords on devices so they cannot be recruited into botnets.

## 3. Man-in-the-Middle (MITM) attacks

### How it works

In a man-in-the-middle attack, the attacker secretly places themselves between two parties and can read or change the messages they exchange. MITRE calls this technique **Adversary-in-the-Middle** and explains that attackers abuse network protocols such as ARP, DNS and LLMNR to force traffic through a system they control. Common versions include ARP cache poisoning on a local network, and the **evil twin**, a fake Wi-Fi access point that looks like a real one, often found where there are many public hotspots such as airports and cafés. Attackers can also try to push a connection to an older, weaker version of encryption.

### Real-world example: DigiNotar (2011)

In 2011, the Dutch certificate authority DigiNotar was breached, and the attackers issued fraudulent certificates, including one for Google's domains. A browser trusts a website whose certificate is signed by a trusted authority, so these forged certificates let an attacker silently intercept the encrypted traffic of users, and investigators reported that Iranian users of Gmail were targeted. Browser makers removed their trust in DigiNotar, and the company did not survive.

### Impact

Stolen passwords, session cookies and private messages, and changed data in transit, such as altered payment details.

### Three mitigation strategies

1. **Use encryption everywhere, and check the padlock.** HTTPS with certificate checks, plus HSTS so browsers refuse to fall back to plain HTTP.
2. **Avoid untrusted networks, or use a VPN.** MITRE notes that fake Wi-Fi points target busy public places, and a VPN encrypts traffic across an untrusted network.
3. **Protect the local network.** On managed networks, use features such as Dynamic ARP Inspection and port security, and train users to heed browser certificate warnings instead of clicking through them.

## 4. IP spoofing

### How it works

Every IP packet has a source address, but the sender fills it in, and the basic protocol does not check it. In IP spoofing, the attacker writes a false source address. This has two main uses: to hide the attacker's identity, and to **reflect** traffic, where the attacker sends small requests to a public server with the victim's address as the source, so the server sends its large replies to the victim. This is how many amplification DDoS attacks work.

### Real-world examples

- **GitHub (February 2018).** Attackers used spoofed requests to memcached servers exposed on the internet. The servers sent amplified replies to GitHub, at a peak of about 1.35 terabits per second, causing a short disruption before the traffic was filtered.
- **A classic case from 1994.** Kevin Mitnick used IP spoofing together with guessing TCP sequence numbers to impersonate a trusted machine and break into a security researcher's computers.

### Impact

Attackers can hide behind other people's addresses, which makes tracing difficult. Victims of reflection attacks receive huge amounts of traffic, and trust based only on IP address, such as "allow this address", can be bypassed.

### Three mitigation strategies

1. **Ingress and egress filtering.** Network providers should drop packets that arrive with source addresses that cannot belong on that link. This standard practice is described in RFC 2827 (BCP 38).
2. **Do not trust an IP address alone.** Use strong authentication such as cryptographic keys or certificates, rather than "allow only this address" rules.
3. **Close or restrict services that can be abused for reflection.** For example, do not expose memcached or open DNS resolvers to the internet, and use a firewall to limit who can reach them.

## 5. DNS poisoning (DNS spoofing)

### How it works

DNS translates names such as `example.com` into IP addresses. Resolvers store the answers they receive in a cache, so they do not need to ask again. In DNS cache poisoning, the attacker gets a false answer into that cache, often by flooding the resolver with forged replies that arrive before the real one. Everyone who uses that resolver is then sent to the attacker's server, even though they typed the correct name. A related method is changing the DNS records themselves at a provider, which MITRE documents in the Sea Turtle campaign, where attackers modified DNS records at service providers to redirect traffic to attacker-controlled servers and capture credentials.

### Real-world example

In 2008, researcher Dan Kaminsky revealed a flaw that made cache poisoning much easier and faster, which led vendors to release coordinated emergency patches across the internet. The Sea Turtle campaign described above is a real-world case of DNS manipulation being used to steal login details.

### Impact

Victims land on convincing fake sites, which leads to stolen credentials, malware downloads and fraud. Because the damage happens before the victim's browser sees the address, it can be hard to notice.

### Three mitigation strategies

1. **Deploy DNSSEC.** DNSSEC adds digital signatures to DNS data, so resolvers can detect forged answers.
2. **Harden resolvers.** Keep DNS software patched, randomise source ports and query IDs (the fix that followed Kaminsky's discovery), and do not run open resolvers.
3. **Secure the accounts that control DNS records.** Use multi-factor authentication and registry locks at the registrar and DNS provider, and monitor for unexpected record changes.

## 6. Comparison table

| Threat | Attack vector | Who is at risk | Difficulty to execute | Ease of mitigation |
|---|---|---|---|---|
| DoS / DDoS | Floods bandwidth or resources, often from a botnet | Websites, online services, DNS providers | Easy to medium, since botnets can be rented | Medium: needs capacity and a protection service |
| Man-in-the-middle | Positions the attacker on the path through ARP, rogue Wi-Fi or DNS tricks | Users on public or poorly protected networks | Medium | Easy to medium: encryption, VPN and certificate checks help a lot |
| IP spoofing | Forged source address in packets | Reflection victims, systems that trust IP addresses | Medium | Medium: depends on providers filtering traffic |
| DNS poisoning | Forged answers in a resolver's cache, or changed DNS records | Anyone using the affected resolver or domain | Medium to hard | Medium: needs DNSSEC and patched resolvers |

## 7. Conclusion: three key takeaways for a network administrator

1. **Assume every network layer can be attacked, and defend in layers.** Encryption, filtering, patching and monitoring each cover gaps that the others miss.
2. **Never rely on an address alone for trust.** Source IP addresses and DNS answers can be forged, so use authentication and signed data (DNSSEC, TLS certificates).
3. **Prepare before the attack.** Know your capacity, protect your DNS records and accounts, harden devices and have a response plan, because the Dyn incident showed that a dependency can fail even when your own systems are fine.

## 8. References

1. CISA. *Understanding Denial-of-Service Attacks* (Security Tip ST04-015). https://www.cisa.gov/tips/ST04-015
2. CISA, FBI and MS-ISAC. *Understanding and Responding to Distributed Denial-of-Service Attacks* (updated March 2024). https://www.cisa.gov/sites/default/files/2024-03/UPDATED_Joint-DDoS_Guide_03192024_508c%20%281%29.pdf
3. MITRE ATT&CK. *Adversary-in-the-Middle (T1557)*. https://attack.mitre.org/techniques/T1557/
4. MITRE ATT&CK. *Adversary-in-the-Middle: Evil Twin (T1557.004)*. https://attack.mitre.org/techniques/T1557/004/
5. Software Engineering Institute, Carnegie Mellon University. *The Dyn Attack: Who Participated? Who Was Impacted?* https://www.sei.cmu.edu/blog/the-dyn-attack-who-participated-who-was-impacted/
6. Dark Reading. *DDoS On Dyn Used Malicious TCP, UDP Traffic.* https://www.darkreading.com/attacks-breaches/ddos-on-dyn-used-malicious-tcp-udp-traffic-/d/d-id/1327309
7. P. Ferguson and D. Senie. *Network Ingress Filtering: Defeating Denial of Service Attacks which employ IP Source Address Spoofing* (RFC 2827, BCP 38). https://www.rfc-editor.org/rfc/rfc2827
8. R. Arends et al. *DNS Security Introduction and Requirements* (RFC 4033). https://www.rfc-editor.org/rfc/rfc4033
9. Fox-IT. *DigiNotar Certificate Authority breach: Operation Black Tulip* (interim and final reports, 2011).
10. GitHub Engineering. *February 28th DDoS Incident Report* (2018).
11. CERT/CC. *Vulnerability Note VU#800113: Multiple DNS implementations vulnerable to cache poisoning* (2008).
