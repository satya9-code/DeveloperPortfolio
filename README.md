# DeveloperPortfolio

**Beginner Developer Ecosystem Portfolio** - Capstone (100 marks)
**Name:** Satya Jha | **Roll No:** 2601060173
**Program:** BCA (AI & Data Science), K.R. Mangalam University
**GitHub:** [satya9-code](https://github.com/satya9-code) | **LinkedIn:** [Satya Jha](https://www.linkedin.com/in/satya-jha-3b1171270)

## About
This repository shows the skills I learned across all four labs this semester: Linux, shell scripting, Git/API work, and professional portfolio building. My goal is to become a UI/UX designer with a solid technical foundation.

## Repository Structure
```
DeveloperPortfolio/
├── Linux/          Q1 - CO1 | System profile and Linux command outputs
├── ShellScripts/   Q2 - CO2 | Bash automation scripts
├── API/            Q3 - CO3 | API response JSON and Python script
├── Portfolio/      Q4 - CO4 | Resume PDF, roadmap, LinkedIn screenshot
├── Screenshots/    Supporting screenshots for all sections
└── README.md       Project overview
```

## Q1 - Linux (CO1)
`Linux/system_profile.sh` collects system info, navigation, users, processes, network and file-command outputs into `Linux/outputs/`. `commands_cheatsheet.md` documents the commands used.

## Q2 - Shell Scripts (CO2)
Four working Bash scripts: `hello_user.sh`, `backup.sh`, `file_organizer.sh`, `system_monitor.sh`. See `ShellScripts/README.md`.

## Q3 - API (CO3)
`API/fetch_github_profile.py` calls the GitHub REST API, saves `api_response.json` and prints a summary. See `API/README.md`.

## Q4 - Portfolio (CO4)
- `Portfolio/Satya_Jha_Resume.pdf` - professional resume
- `Portfolio/roadmap.md` - structured learning roadmap
- `Portfolio/linkedin_screenshot.png` - LinkedIn profile screenshot
- `Portfolio/linkedin_content.md` - text used on my LinkedIn profile

## How to Run
```bash
git clone https://github.com/satya9-code/DeveloperPortfolio.git
cd DeveloperPortfolio
chmod +x Linux/*.sh ShellScripts/*.sh
bash Linux/system_profile.sh
pip install requests && cd API && python fetch_github_profile.py
```

## Screenshots
See the `Screenshots/` folder for proof of each lab running.
