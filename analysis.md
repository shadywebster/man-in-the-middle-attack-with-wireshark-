# MITM Attack Analysis using Wireshark

## 📌 Analysis Overview
This document contains the **technical analysis** of the Man-in-the-Middle (MITM) attack performed in a controlled lab environment. The focus is on **network traffic behavior**, **packet-level evidence**, and **security implications** observed using Wireshark.

All observations are based on **captured packets (.pcap)** during the attack simulation.

---

## 🧪 Lab Environment
- **Attacker Machine:** Kali Linux
- **Victim Machine:** Local test system
- **Network Type:** Local LAN
- **Capture Tool:** Wireshark
- **Attack Vector:** ARP Spoofing

---

## 🔄 Attack Flow Analysis

### 1️⃣ Network Discovery
The attacker identifies active hosts in the network.

**Observed Traffic:**
- ARP Requests (`Who has X.X.X.X?`)
- ARP Replies from victim and router

**Key Insight:**
- ARP protocol lacks authentication
- Any system can claim ownership of an IP

---

### 2️⃣ ARP Spoofing Phase
The attacker sends **forged ARP replies** to both victim and router.

**Wireshark Indicators:**
- Multiple ARP replies without requests
- Same MAC address mapped to different IPs
- Frequent ARP updates

**Conclusion:**
- Victim believes attacker is the router
- Router believes attacker is the victim
- Traffic flows through attacker transparently

---

### 3️⃣ Packet Interception
Once positioned in the middle, the attacker captures live traffic.

**Captured Protocols:**
- HTTP
- DNS
- TCP
- ICMP

**Notable Observation:**
- Traffic forwarding continues normally
- Victim experiences no network disruption

---

## 🔍 Detailed Packet Analysis

### 🌐 HTTP Traffic
**Observation:**
- URLs visible in plaintext
- HTTP headers fully readable
- Form submissions captured

**Risk Identified:**
- Usernames and passwords exposed
- Session cookies visible
- No encryption protection

---

### 🔐 HTTPS Traffic
**Observation:**
- Payload encrypted
- Only TLS handshake metadata visible
- No readable credentials

**Conclusion:**
- Encryption prevents content inspection
- MITM still possible, but data unreadable

---

### 🌍 DNS Analysis
**Observation:**
- Domain names visible in plaintext
- DNS queries and responses captured

**Risk Identified:**
- Browsing behavior exposed
- Enables phishing or redirection attacks

---

### 🔁 TCP Session Behavior
**Observation:**
- TCP 3-way handshake visible
- Sequence numbers intact
- No packet loss detected

**Insight:**
- Attacker acts as a silent relay
- Hard to detect without monitoring tools

---

## 🚨 Security Findings Summary

| Observation | Risk Level |
|------------|-----------|
ARP Spoofing Success | High |
HTTP Credential Exposure | Critical |
DNS Query Leakage | Medium |
HTTPS Protection | Secure |
User Awareness | Low |

---

## 🛡 Defensive Analysis

### Why Detection is Difficult
- No visible network outage
- Legitimate-looking traffic
- ARP protocol trust-based design

### Detection Clues
- Duplicate ARP replies
- MAC address inconsistencies
- Unexpected gateway MAC changes

---

## 🧯 Mitigation Techniques (Verified)
- Use **HTTPS everywhere**
- Enable **Dynamic ARP Inspection**
- Monitor ARP tables
- Use **VPNs**
- Deploy IDS/IPS systems

---

## 📈 Learning Outcomes
- Practical understanding of MITM attacks
- Real packet-level evidence of insecurity
- Ability to read and analyze `.pcap` files
- Improved defensive mindset for network security

---

## 🧠 Key Takeaway
> **If encryption is absent, confidentiality does not exist.**

MITM attacks exploit **trust**, not complexity. Wireshark proves that insecure networks leak sensitive data silently and continuously.

---

## 📜 Ethical Reminder
This analysis is strictly for **educational and defensive cybersecurity purposes**.  
Performing MITM attacks on unauthorized networks is illegal.

---
