<div align="center">

# 🚀 Linux-Based Web Server Deployment on AWS EC2

### Deploying a Static Website using Ubuntu Linux and Nginx

![AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazonaws&logoColor=white)
![Ubuntu](https://img.shields.io/badge/OS-Ubuntu%2024.04-E95420?logo=ubuntu&logoColor=white)
![Nginx](https://img.shields.io/badge/Web_Server-Nginx-009639?logo=nginx&logoColor=white)
![HTML5](https://img.shields.io/badge/Frontend-HTML5-E34F26?logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/Styling-CSS3-1572B6?logo=css3&logoColor=white)
![Git](https://img.shields.io/badge/Version_Control-Git-F05032?logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/Repository-GitHub-181717?logo=github&logoColor=white)

**Beginner-Level DevOps Practical Project | Project 01**

</div>

---

## 📌 Project Overview

This project demonstrates how to deploy a static website on an **AWS EC2 instance** running **Ubuntu Server 24.04 LTS**, using **Nginx** as the web server.

The project covers the basic DevOps workflow: launching a cloud virtual machine, connecting through SSH or EC2 Instance Connect, preparing the Linux server, installing and managing Nginx, deploying website files, testing HTTP access, and publishing the source code to GitHub.

| Project Detail | Description |
|---|---|
| Project name | Linux-Based Web Server Deployment on AWS EC2 using Nginx |
| Level | Beginner |
| Starting knowledge | Linux fundamentals and AWS basics |
| AWS Region | Asia Pacific (Mumbai) — `ap-south-1` |
| Operating system | Ubuntu Server 24.04 LTS |
| Instance type | `t3.micro` (check current pricing and eligibility) |
| Web server | Nginx |
| Frontend | HTML and CSS |
| Version control | Git and GitHub |
| Final outcome | A deployed static website and documented GitHub project |

## 🎯 Project Objectives

- Launch an Ubuntu EC2 instance in the AWS Mumbai region.
- Configure an EC2 Security Group for SSH and HTTP access.
- Connect to the instance using SSH or EC2 Instance Connect.
- Inspect the Linux server and update system packages.
- Install, start, enable, and verify the Nginx service.
- Create and deploy a static HTML/CSS website.
- Test the website locally and through the EC2 public IPv4 address.
- Track project files with Git and publish them to GitHub.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Provides the cloud virtual machine to host the website. |
| Ubuntu Linux | Operating system running on the EC2 instance. |
| AWS Security Group | Controls allowed inbound and outbound network traffic. |
| Nginx | Receives HTTP requests and serves website files. |
| HTML | Creates website content and structure. |
| CSS | Provides website styling. |
| Git | Tracks changes to project files. |
| GitHub | Hosts the project repository online. |

## 🏗️ Project Architecture

The user's browser sends an HTTP request to the EC2 instance's public IPv4 address. AWS network controls permit the request on TCP port 80. Nginx receives the request and serves the website files from its web root.

```text
              User's Browser
                    |
                    | HTTP Request (TCP Port 80)
                    v
                 Internet
                    |
                    v
             AWS EC2 Instance
                    |
                    v
                Ubuntu Linux
                    |
                    v
               Nginx Web Server
                    |
                    v
          Website Files (HTML / CSS)
                    |
                    | HTTP Response
                    v
              User's Browser
```

### Network Ports

| Port | Protocol | Purpose | Access |
|---|---|---|---|
| 22 | TCP | SSH remote connection | Your IP (plus the EC2 Instance Connect prefix list if used) |
| 80 | TCP | HTTP website access | Public (`0.0.0.0/0`) |
| 443 | TCP | HTTPS (not configured in this basic HTTP project) | Only when HTTPS is configured |

> **Security:** Restrict SSH access to your own public IP address. Do not open SSH to everyone. Only expose the ports required by the project.

## ☁️ AWS EC2 Configuration

Use the following beginner lab configuration when launching the EC2 instance:

| Setting | Configuration |
|---|---|
| Instance name | `DevOps-Project-01` |
| AMI | Ubuntu Server 24.04 LTS |
| Region | Asia Pacific (Mumbai) — `ap-south-1` |
| Instance type | `t3.micro` |
| Storage | 8 GiB |
| Key pair | Create or select a key pair and safely store its private key |
| Security Group — SSH | TCP 22 from My IP |
| Security Group — SSH (only for EC2 Instance Connect) | TCP 22 from prefix list `com.amazonaws.ap-south-1.ec2-instance-connect` |
| Security Group — HTTP | TCP 80 from `0.0.0.0/0` |

After launching the instance, wait until its state is **Running** and all status checks pass. Note its public IPv4 address.

> AWS charges may apply depending on instance usage, storage, public IPv4 usage, data transfer, and Free Tier eligibility. Check current AWS pricing and billing before starting the lab.

## ⚙️ Implementation Steps

### Stage 1 — Launch an Ubuntu EC2 Instance

1. Sign in to the AWS Management Console.
2. Open **EC2 → Instances → Launch instances**.
3. Configure the instance using the table above.
4. Create or select a key pair and store the private key securely.
5. Configure the Security Group with SSH from My IP and HTTP from `0.0.0.0/0`.
6. Launch the instance.
7. Wait for the instance to become Running and pass all status checks.
8. Copy its public IPv4 address.

### Stage 2 — Connect to the Ubuntu Server

You can connect through EC2 Instance Connect in the AWS Console or SSH from a terminal.

On Linux or macOS, first restrict the key file permissions:

```bash
chmod 400 "PATH_TO_YOUR_KEY.pem"
```

Then connect:

```bash
ssh -i "PATH_TO_YOUR_KEY.pem" ubuntu@YOUR_EC2_PUBLIC_IP
```

Replace the placeholders with your actual key-file path and EC2 public IPv4 address.

> To use browser-based EC2 Instance Connect, the Security Group must also allow TCP 22 from the `com.amazonaws.ap-south-1.ec2-instance-connect` prefix list. The **My IP** rule alone is not enough.

Verify the connected Linux user:

```bash
whoami
```

Expected output:

```text
ubuntu
```

> Never share or upload your `.pem` private key.

### Stage 3 — Inspect and Update Linux

Run these commands on the EC2 Ubuntu server.

**Check operating system details:**

```bash
cat /etc/os-release
```

**Check hostname:**

```bash
hostname
```

**Check kernel and system information:**

```bash
uname -a
```

**Check disk usage:**

```bash
df -h
```

**Check memory:**

```bash
free -h
```

**Refresh package indexes:**

```bash
sudo apt update
```

**Optional — upgrade installed packages:**

```bash
sudo apt upgrade -y
```

### Stage 4 — Install and Manage Nginx

**Install Nginx:**

```bash
sudo apt install nginx -y
```

**Start Nginx:**

```bash
sudo systemctl start nginx
```

**Enable Nginx to start automatically at boot:**

```bash
sudo systemctl enable nginx
```

**Check Nginx service status:**

```bash
sudo systemctl status nginx
```

Look for:

```text
Active: active (running)
```

Press `q` to exit the status screen.

#### Useful systemctl Commands

| Command | Meaning |
|---|---|
| `sudo systemctl start nginx` | Starts Nginx now. |
| `sudo systemctl stop nginx` | Stops Nginx now. |
| `sudo systemctl restart nginx` | Restarts Nginx. |
| `sudo systemctl enable nginx` | Enables Nginx at system boot. |
| `sudo systemctl status nginx` | Displays Nginx service status. |

### Stage 5 — Create and Deploy the Website

The website source lives in the `website/` folder of this repository. First [publish the project to GitHub](#-publish-the-project-on-github), then run these commands on the EC2 server:

```bash
git clone https://github.com/amaanahmadsh741/nginx-aws-deployment-1.git
cd nginx-aws-deployment-1
bash scripts/install-nginx.sh
```

The script installs and enables Nginx, copies everything in `website/` (including the PDF guides) to `/var/www/html/`, and tests the server.

**Test Nginx locally:**

```bash
curl http://localhost
```

The terminal should display your HTML source.

### Stage 6 — Test Website Access

From your own computer, open a web browser and visit:

```text
http://YOUR_EC2_PUBLIC_IP
```

Replace the placeholder with the current public IPv4 address of your EC2 instance. You should see the page created in `index.html`.

**Important:** Use `http://` for this initial test. HTTPS is not configured in this basic project.

#### Website Troubleshooting

If the website does not load, check the following:

1. Confirm the EC2 instance is Running and all status checks pass.
2. Confirm the Security Group allows inbound TCP port 80 from `0.0.0.0/0`.
3. Check whether Nginx is running.
4. Confirm Nginx is listening on port 80.
5. Test the website locally from the EC2 instance.
6. Use the current public IPv4 address (it usually changes after a stop and start).

Useful commands:

```bash
sudo systemctl status nginx
sudo ss -tulnp | grep ':80'
curl -I http://localhost
```

A successful HTTP response commonly includes:

```text
HTTP/1.1 200 OK
```

This indicates that the HTTP request succeeded.

## 📄 Project Documentation

- [DevOps Project Guide](website/documents/DevOps%20Project%20Guide%201.pdf)
- [Nginx & HTML Update Guide](website/documents/Nginx%20%26%20Html_update_guide.pdf)
- [Deployment Troubleshooting Guide](website/documents/Documents%20into%20Website_Deployment_Troubleshooting_Guide.pdf)

## 🖼️ Deployment Screenshots

| EC2 instance | Nginx status |
|---|---|
| ![EC2 instance](screenshots/ec2-instance.png) | ![Nginx status](screenshots/nginx-status.png) |

![Deployed website](screenshots/website.png)

## 📂 GitHub Repository Structure

The repository should follow this structure:

```text
nginx-aws-deployment-1/
│
├── website/
│   ├── index.html
│   ├── style.css
│   └── documents/
│       ├── DevOps Project Guide 1.pdf
│       ├── Documents into Website_Deployment_Troubleshooting_Guide.pdf
│       └── Nginx & Html_update_guide.pdf
│
├── scripts/
│   └── install-nginx.sh
│
├── screenshots/
│   ├── document add to webite.png
│   ├── ec2-instance.png
│   ├── nginx-status.png
│   ├── updated website.png
│   ├── website.png
│   └── github-repository.png
│
├── README.md
├── .gitignore
└── .gitattributes
```

- `website/` — Website HTML and CSS source files, plus PDF guides in `documents/`.
- `scripts/` — Documented installation or setup scripts.
- `screenshots/` — Genuine screenshots from your own deployment.
- `README.md` — Project documentation.
- `.gitignore` — Excludes private and unnecessary files.

Only add files that actually exist. Do not add empty placeholder files or claim that screenshots show a completed deployment when they do not.

## 🐙 Publish the Project on GitHub

### 1. Create a GitHub Repository

Create a new public repository with these details:

| Setting | Value |
|---|---|
| Repository name | `nginx-aws-deployment-1` |
| Description | My first DevOps project using Linux, AWS EC2 and Nginx |
| Visibility | Public |
| Add README | Leave unchecked if following the local README workflow |
| `.gitignore` / License | None for now |

### 2. Create the Local Project Folder

Run these commands in Windows PowerShell:

```powershell
mkdir nginx-aws-deployment-1
cd nginx-aws-deployment-1

mkdir website, website\documents, scripts, screenshots
```

Create these files inside the project folder:

**`website/index.html`**

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My First DevOps Project using Nginx and AWS</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="card">
        <h1>Welcome to My Website!</h1>
        <h2>My First DevOps Project using Nginx and AWS</h2>
        <p>This website is deployed on AWS EC2.</p>
        <ul>
            <li><strong>Server:</strong> Ubuntu Linux</li>
            <li><strong>Web Server:</strong> Nginx</li>
            <li><strong>Cloud Platform:</strong> AWS</li>
        </ul>

        <section class="documents">
            <h2>Project Documentation</h2>
            <div class="document-card">
                <h3>DevOps Project Guide</h3>
                <a href="documents/DevOps%20Project%20Guide%201.pdf" target="_blank">View PDF</a>
                <a href="documents/DevOps%20Project%20Guide%201.pdf" download>Download PDF</a>
            </div>
            <div class="document-card">
                <h3>Nginx &amp; HTML Update Guide</h3>
                <a href="documents/Nginx%20%26%20Html_update_guide.pdf" target="_blank">View PDF</a>
                <a href="documents/Nginx%20%26%20Html_update_guide.pdf" download>Download PDF</a>
            </div>
            <div class="document-card">
                <h3>Deployment Troubleshooting Guide</h3>
                <a href="documents/Documents%20into%20Website_Deployment_Troubleshooting_Guide.pdf" target="_blank">View PDF</a>
                <a href="documents/Documents%20into%20Website_Deployment_Troubleshooting_Guide.pdf" download>Download PDF</a>
            </div>
        </section>

        <footer>Built by Amaan Ahmad</footer>
    </main>
</body>
</html>
```

**`website/style.css`**

```css
* { box-sizing: border-box; }

body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    font-family: Arial, Helvetica, sans-serif;
    background: #f4f6f8;
    color: #222;
}

.card {
    width: 100%;
    max-width: 600px;
    padding: 32px;
    background: #fff;
    border-top: 6px solid #009639;
    border-radius: 8px;
    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

h1 { margin-top: 0; color: #009639; }
li { margin-bottom: 8px; }
footer { margin-top: 24px; font-size: 0.9rem; color: #666; }
.documents { margin-top: 24px; border-top: 1px solid #e3e6ea; }
.document-card h3 { margin-bottom: 6px; }
.document-card a { display: inline-block; margin-right: 16px; color: #007a2d; }
```

**`scripts/install-nginx.sh`**

```bash
#!/usr/bin/env bash
# Run on the Ubuntu EC2 server: bash scripts/install-nginx.sh
set -euo pipefail

# Move to the project root, wherever the script is run from
cd "$(dirname "$0")/.."

sudo apt update
sudo apt install -y nginx
sudo systemctl enable --now nginx
sudo cp -r website/. /var/www/html/

# Confirm Nginx is responding
curl -fI http://localhost
echo "Deployment complete."
```

**`.gitattributes`** (in the project root, so the script keeps Linux line endings)

```text
*.sh text eol=lf
```

Also copy this `README.md` into the project root.

### 3. Create `.gitignore`

Create a file named `.gitignore` in the project root and add:

```gitignore
*.pem
*.ppk
.env
.DS_Store
Thumbs.db
```

Never upload AWS access keys, passwords, tokens, private SSH keys, or other secrets. A `.gitignore` file does not remove a secret that has already been committed.

### 4. Check and Configure Git

Check whether Git is installed:

```bash
git --version
```

Configure the name and email you want recorded in commits:

```bash
git config --global user.name "Amaan Ahmad"
git config --global user.email "YOUR_GITHUB_EMAIL"
```

Replace the email placeholder. Commit emails are visible in a public repository, so you can use your GitHub `noreply` address (GitHub → Settings → Emails).

### 5. Initialize Git and Commit Files

Run these commands from inside the project folder:

```bash
git init
git status
git add .
git commit -m "Initial commit: AWS EC2 Nginx deployment"
git branch -M main
```

### 6. Connect to GitHub

Copy the HTTPS URL of your GitHub repository. It will look like this:

```text
https://github.com/amaanahmadsh741/nginx-aws-deployment-1.git
```

Add the remote repository:

```bash
git remote add origin https://github.com/amaanahmadsh741/nginx-aws-deployment-1.git
```

Verify the remote:

```bash
git remote -v
```

Push the `main` branch:

```bash
git push -u origin main
```

Complete GitHub authentication through the official browser or credential-manager flow. Do not put a password or token into source code or the README.

### 7. Verify the GitHub Upload

Refresh your GitHub repository page and check:

- `README.md` is visible and renders correctly.
- `website/`, `scripts/`, and `.gitignore` are present. (`screenshots/` appears only after you add images, because Git ignores empty folders.)
- Your files appear in the repository.
- A commit appears in the repository history.

### 8. Add Genuine Screenshots

Capture your own project evidence and save it in `screenshots/`.

| Screenshot | What it should show |
|---|---|
| `ec2-instance.png` | EC2 instance details, with sensitive account information hidden |
| `nginx-status.png` | Terminal showing Nginx `active (running)` |
| `website.png` | Deployed website visible in a browser |
| `github-repository.png` | GitHub repository file list and README |

Do not capture or publish private keys, access tokens, passwords, or other secrets.

Then commit and push the screenshots:

```bash
git add screenshots
git commit -m "Add deployment screenshots"
git push
```

## 🔄 Updating the Project Later

After editing website files or documentation, use this normal Git workflow from the project folder:

```bash
git status
git add .
git commit -m "Describe the change"
git push
```

To apply website changes to the live server, run this on EC2 inside the cloned folder:

```bash
git pull
bash scripts/install-nginx.sh
```

Examples of clear commit messages:

```text
Add responsive website styling
Document Nginx installation
Add deployment screenshots
Update project documentation
```

## 🧰 Common Git and GitHub Errors

| Problem | What to do |
|---|---|
| `git is not recognized` | Install Git for Windows, reopen PowerShell, and run `git --version`. |
| `Author identity unknown` | Configure `git config --global user.name` and `user.email`, then retry the commit. |
| `remote origin already exists` | Check `git remote -v`; update it using `git remote set-url origin YOUR-REPOSITORY-URL`. |
| Authentication failed | Complete GitHub browser authentication or use the supported credential manager. |
| Push rejected because remote has work | Inspect the remote repository and reconcile its commits. Do not force-push blindly. |
| Files are missing | Check the current directory and `git status`, then stage, commit, and push the files. |
| Website not reachable | Check EC2 status, public IP, Security Group port 80, Nginx status, and the local `curl` test. |

## 🎓 Interview and Knowledge Checklist

After completing the project, practise explaining these questions in your own words:

1. What is an AWS EC2 instance?
2. How do you connect to an Ubuntu server?
3. What is SSH?
4. What does `sudo apt update` do?
5. What is Nginx?
6. What is the difference between `systemctl start` and `systemctl enable`?
7. What is an AWS Security Group?
8. What is the purpose of TCP port 80?
9. What is Git, and how is GitHub different from Git?
10. What do `git add`, `git commit`, and `git push` do?
11. Why should `.pem` keys and `.env` files not be uploaded?
12. How do you verify that your website and GitHub upload are successful?

## ✅ Project Completion Checklist

Mark each task only after you have actually completed and verified it.

- [ ] Launched an Ubuntu EC2 instance in `ap-south-1`.
- [ ] Connected to the instance successfully.
- [ ] Inspected Linux system information and updated packages.
- [ ] Installed Nginx and verified `active (running)` status.
- [ ] Created the HTML homepage and CSS file.
- [ ] Deployed the files using `install-nginx.sh`.
- [ ] Confirmed `curl http://localhost` returns a response.
- [ ] Opened the website using the EC2 public IP.
- [ ] Created the public GitHub repository.
- [ ] Created the local project folder and expected structure.
- [ ] Added an accurate README.
- [ ] Created `.gitignore` and checked for secrets.
- [ ] Initialized Git, committed files, and pushed `main` to GitHub.
- [ ] Verified repository contents online.
- [ ] Added genuine project screenshots.

## 🔐 Security, Cost and Cleanup Notes

- AWS resources may incur charges depending on account eligibility, region, instance usage, public IPv4 usage, storage, and data transfer.
- Check the AWS Billing console and current pricing.
- Stop or terminate lab resources when they are no longer needed. Terminating an instance can delete its root storage depending on configuration.
- Keep SSH access restricted to your IP.
- Expose only the ports required by the project.
- Never share your private key or commit AWS credentials.
- If a credential is exposed, revoke or rotate it immediately.
- Verify website deployment separately from GitHub publishing. A successful GitHub upload does not prove that the website is deployed.

---

## 👨‍💻 Author

**Amaan Ahmad**

Aspiring DevOps / Cloud Engineer

---

<div align="center">

**Learning by Building • Practising • Documenting**

⭐ If you find this beginner project useful, consider giving the repository a star.

</div>
