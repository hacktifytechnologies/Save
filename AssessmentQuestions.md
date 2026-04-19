# 🧠 CTF Assessment Questions
## Challenge: AncientPY — Web PyJail Escape

---

## ❓ MCQ Questions (Based on Challenge)

**1. What type of vulnerability does this challenge primarily demonstrate?**

A. SQL Injection via form input  
B. Python sandbox escape using class hierarchy traversal  
C. Remote File Inclusion via upload endpoint  
D. Buffer overflow in the Flask runtime  

**Answer: B**

---

**2. Which Python built-in method is used to traverse all loaded classes in memory?**

A. `dir(object)`  
B. `vars(type)`  
C. `object.__subclasses__()`  
D. `type.__mro__()`  

**Answer: C**

---

**3. Why does `dict.__class__.__base__` resolve to `object` in Python?**

A. Because `dict` is a subclass of `type`  
B. Because `dict.__class__` is `type`, and `type.__base__` is `object`  
C. Because all Python classes inherit from `dict`  
D. Because `__base__` always returns `object` regardless of class  

**Answer: B**

---

**4. What is the purpose of `run.sh` renaming `flag.txt` to a UUID-based filename at startup?**

A. To prevent the web server from serving the file over HTTP  
B. To obfuscate the flag filename so it cannot be guessed without filesystem access  
C. To comply with Flask's static file naming convention  
D. To rotate the flag on each container restart  

**Answer: B**

---

**5. Which of the following payloads correctly executes a shell command without using any blocked keyword?**

A. `import os; os.system("ls")`  
B. `exec("import os; os.system('ls')")`  
C. `print(dict.__class__.__base__.__subclasses__()[***].__init__.__globals__["sys"].modules["os"].system("ls"))`  
D. `open("/etc/passwd").read()`  

**Answer: C**

---

**6. Why does the sandbox's keyword blocklist fail to prevent the exploit payload?**

A. The blocklist regex is case-sensitive and misses uppercase variants  
B. The payload uses dunder methods (`__class__`, `__subclasses__`) which are not in the blocklist  
C. The upload endpoint does not apply the blocklist to `.py` files  
D. The sandbox is bypassed using Unicode character substitution  

**Answer: B**

---

**7. How does the payload access the `os` module without using `import`?**

A. It reads `/proc/self/mem` to extract the module from memory  
B. It uses `ctypes` to load the shared library directly  
C. It traverses loaded subclasses to find one whose `__globals__` already contains `sys`, then accesses `sys.modules["os"]`  
D. It uses `__builtins__.__dict__` to retrieve the import function  

**Answer: C**

---

**8. What is the correct MD5 hash of the flag `flag{4nc13nt_py_j41l_3sc4p3d}`?**

A. `3f2a1d8c9e4b7f0a2c5d8e1f4a7b0c3d`  
B. `a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6`  
C. `7d3e9f1a2b4c5d6e7f8a9b0c1d2e3f4a`  
D. `7720604aed59e6d4890e3d2e5731f119`

**Answer: D** 

---

## 📝 Short Answer Questions

**Q1.** What two-step enumeration process is required because of the UUID-renamed flag file?

> First, execute `ls -la` via the payload to discover the randomized flag filename. Then execute `cat flag-<uuid>.txt` in a second payload to read its contents.

---

**Q2.** If subclass index `130` does not contain `sys` in `__globals__`, how would you identify the correct index?

> Iterate over all subclasses and check each one:
> ```python
> for i, c in enumerate(object.__subclasses__()):
>     try:
>         if "sys" in c.__init__.__globals__:
>             print(i, c)
>     except: pass
> ```

---

**Q3.** What change to `app.py` would properly mitigate the PyJail escape demonstrated in this challenge?

> The most effective fix is to **not execute user-uploaded code via a subprocess at all**. If execution is required, use a proper sandboxing solution such as `RestrictedPython`, `seccomp` syscall filtering, or a fully isolated container per submission — rather than a regex-based keyword blocklist, which cannot account for Python's dynamic introspection capabilities.
