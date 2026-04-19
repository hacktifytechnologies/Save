# 🛰️ IAF Cyber Operations Division — Incident Report
## AncientPY Sandbox Breach — Web PyJail Exploitation Scenario

---

The **Indian Air Force Cyber Security Response Team (IAF-CERT)** has flagged an anomaly within the **Code Sandbox Runtime Terminal (IAF-CSRT)** — an internal platform operated by the Directorate of Cyber Operations for testing Python-based automation scripts used in logistics and mission data processing.

The platform was designed as a restricted execution environment — allowing personnel to upload Python scripts for sandboxed execution while blocking dangerous operations such as file access, imports, and shell interaction. However, a recent security audit identified critical weaknesses in the keyword filtering mechanism.

This challenge simulates a **real-world scenario** in which an improperly sandboxed code execution service — deployed in an internal portal — becomes a vector for full system access due to insufficient Python runtime isolation.
