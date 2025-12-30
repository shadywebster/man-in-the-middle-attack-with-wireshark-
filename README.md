# Man-in-the-Middle (MITM) Attack Analysis using Wireshark

## 📌 Project Overview
This project demonstrates how a **Man-in-the-Middle (MITM) attack** works in a controlled lab environment and how **Wireshark** can be used to capture, analyze, and understand intercepted network traffic.  
The goal is to **visually prove** how insecure communication can be exploited and why encrypted protocols are critical in real-world networks.

> ⚠️ **Ethical Notice**  
> This project is strictly for **educational and defensive cybersecurity learning**. All experiments are performed in a **local lab setup** with authorized systems only.

---

## 🎯 Objective
- Understand the working principle of MITM attacks
- Capture live network traffic using Wireshark
- Analyze credentials, sessions, and packet flows
- Identify security weaknesses in unencrypted traffic
- Learn how MITM attacks impact real users and systems

---

## 🧠 What is a Man-in-the-Middle Attack?
A **Man-in-the-Middle attack** occurs when an attacker secretly intercepts and possibly alters communication between two parties who believe they are directly communicating with each other.

### Simple Example (Layman Terms)
Imagine:
- You send a letter to your friend
- Someone secretly reads it, copies it, and forwards it
- You and your friend never realize someone was in between  

That hidden person is the **Man in the Middle**.

---

## 🛠 Tools Used
- **Wireshark** – Packet capturing and analysis
- **Kali Linux** – Attacker machine
- **Target Machine** – Victim system (local lab)
- **ARP Protocol** – Used for traffic redirection
- **HTTP / HTTPS traffic** – For comparison analysis

#Wireshark

---

## ⚙️ Methodology
1. Identify target devices in the network
2. Perform ARP spoofing to redirect traffic
3. Capture packets using Wireshark
4. Analyze:
   - IP addresses
   - Protocols (HTTP, DNS, TCP)
   - Session cookies
   - Credentials (if unencrypted)
5. Observe how data flows through the attacker

---

## 🔍 What We Analyze in Wireshark
- Plaintext usernames & passwords (HTTP)
- DNS query interception
- TCP session hijacking indicators
- Packet modification possibilities
- Difference between HTTP vs HTTPS traffic

---

## 🔐 Importance of This Project

### Why This Project Matters
- Shows **how easy it is to spy on insecure networks**
- Demonstrates the **danger of public Wi-Fi**
- Helps understand **real-world cyber attacks**
- Builds strong foundation for:
  - Network Security
  - Blue Team Analysis
  - SOC & Threat Detection

### Real-Life Impact
- Coffee shop Wi-Fi attacks
- Credential theft
- Banking session hijacking
- Corporate data leakage

---

## 🛡 Mitigation & Defense Techniques
- Use **HTTPS / TLS encryption**
- Enable **ARP inspection**
- Use **VPNs on public networks**
- Implement **Network Monitoring**
- Educate users about insecure networks

---

## 📈 Skills Gained
- Network traffic analysis
- Packet inspection
- Attack detection mindset
- Wireshark filtering & decoding
- Understanding network-based threats

---


---

## 🧪 Project Lab Setup
