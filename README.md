# AI agent project starter with Claude Code

Create a team of AI agents to work on your own project — research, business, software or anything else.

- You are the **Project Owner**. You decide what you want to achieve.
- Claude helps you design the project, create the team and coordinate its work.
- Everything runs in your browser. You do not need programming experience or to install anything on your computer.
- You will need Claude Subscription for your agents.

## 1. Prepare the repository and Codespace

- If you do not have a GitHub account, [follow these instructions to create one](https://docs.github.com/en/account-and-profile/how-tos/account-management/creating-an-account-on-github).
- Sign in to [GitHub](https://github.com).

**If you want a public project:**
- Open this template repository and click **Fork** at the top of the page.
- Select your GitHub account as the **Owner**, enter a name for your project and click **Create fork**.
- You now have your own copy of this repository, with the working environment already configured.
**Important:** Do not upload confidential documents to a public repository.

**If you want a private project:**
A fork of a public repository is public. If you want a private project, use **Use this template → Create a new repository** instead of Fork (if the template button is available), and select **Private**. 

**Run Codespace**
- Open **your own repository**, not the original template.
- Click **Code → Codespaces → Create codespace on main**.
- Wait for the workspace to open in your browser. Claude Code is installed automatically by the prepared environment.
- If asked where to open the Codespace, select the browser option.

## 2. Open Claude Code and sign in

- In your Codespace, click **Terminal → New Terminal**.
- A terminal is a panel where you can type commands. Type `claude` and press **Enter**.
- Follow the welcome and sign-in instructions.

**The first time you sign in:**

- You need a separate Claude account with access to Claude Code. A GitHub account alone is not enough.
- Choose the Claude subscription login if you have an eligible [Claude subscription](https://claude.ai/). Alternatively, use an [Anthropic Console](https://console.anthropic.com/) account with billing enabled. Console usage is billed separately.
- If the login page does not open automatically, copy the login link shown in the terminal (press `c` if prompted) and open it in a new browser tab.
- Sign in to your Claude account and authorize access.

❗ **A tricky part**
- If you are redirected to a `localhost` address and the page does not open, keep that browser tab open. This happens because Claude runs in the Codespace, not on your computer.
  - Look at the failed address in your browser and note the port number after `localhost:` (for example, `54545`).
  - Return to your Codespace and open the **Ports** tab next to **Terminal**.
  - Find the same port number. If it is missing, click **Forward a Port** and enter that number. Keep the port visibility **Private**.
  - Copy the **Forwarded Address** for that port.
  - Return to the failed browser tab. Replace only the `http://localhost:54545` part (using your actual port number) with the copied address. Keep `/callback` and everything after it unchanged.
  - For example:
    - Before: `http://localhost:54545/callback?code=...&state=...`
    - After: `https://your-codespace-54545.app.github.dev/callback?code=...&state=...`
  - Press **Enter**, then return to the Claude terminal and check that sign-in succeeded. Do not share the callback URL or its authorization code. If it fails, restart sign-in and try again with the new link.

**End of a tricky part**

- If you receive an authorization code, copy it into the original terminal prompt and press **Enter**. Never put it in a project document.
- If Claude asks whether you trust the workspace, confirm only if you trust this repository and its configuration.

Claude is now ready. You can talk to it in your preferred language, just like in a normal chat.

**Optional — fewer permission questions:** Claude may ask permission to edit files or run commands. You can approve them as needed. If you deliberately want to run without most permission checks, exit with `/exit` and start it with `claude --dangerously-skip-permissions`. Only do this in a trusted, isolated Codespace with no unnecessary secrets: Claude may access files and credentials beyond your project. This does not override GitHub permissions.

## 3. Design your project

- In Claude Code, type:

  > Start or resume project setup. Follow CLAUDE.md and guide me through creating my project and agent team.

- Explain what you want to achieve in your own words.
- If you already have a project description, upload it using the **Explorer** (the file panel on the left) and tell Claude which file to read.
- Answer Claude's questions. You do not need to know how AI agents work.
- Claude will help you create three documents, one at a time:
  - **`project-description.md`** — what you want to achieve, the expected results and how to know the project is successful.
  - **`team.md`** — which agents you need, their names, responsibilities, ways of working and quality criteria.
  - **`repository-description.md`** — how the team organizes files, shares information, tracks tasks and presents final results to you.
- Open each document in the file panel on the left. Read it and ask Claude to change anything you disagree with, or edit it yourself.
- Tell Claude when you approve each document.
- Claude will not initialize the team until you have approved all three documents and separately confirmed initialization.

## 4. Create your project environment

- When the design is complete, Claude will tell you that the project is ready for initialization.
- If you are happy with the design, reply:

  > Initialize the project environment.

- Claude will create the folders, named agents and working procedures according to your approved documents.
- It will also prepare a simple way to view project progress, provide your own documents and access final results separately from drafts.
- Claude will rewrite `CLAUDE.md` with the permanent instructions for managing your project and update this README with project-specific guidance.
- It will check the environment and save the project setup to GitHub according to the agreed workflow. If something fails, ask Claude to explain what to do next.
- At this point, your team is prepared, but substantive project work has not started yet.

## 5. Start working with your agents

- Once Claude confirms initialization is complete, type `/exit` to close the initial session.
- Type `claude` and press **Enter** to start a new session with the updated project instructions (or use the startup command in your updated README).
- Tell Claude:

  > Start the project.

- Your Project Coordinator will plan the work, assign tasks to the agents, coordinate their results and ask you for important decisions.
- You can speak directly to the Coordinator or ask it to involve a particular agent by name.
- Ask Claude where to upload your documents and where to find the final results. The locations depend on your approved project design.

## 6. Everyday instructions

Talk to Claude in normal language. For example:

- What is the status of the project?
- Where did we finish?
- What are the agents working on now?
- What should we do next?
- Continue working on the project.
- Is there anything you need from me?
- Show me the final results.
- Read the new document I uploaded.
- Ask [agent name] to investigate this question.
- Ask another agent to review this result.
- Change the priority of this task.
- Save the reviewed changes to GitHub.

You do not need to repeat the project description or team instructions every time. They are saved in your repository.

## 7. Stop and resume your work

- Before leaving, ask Claude to save the current progress, including unfinished tasks, and push the changes to GitHub.
- Type `/exit` to close Claude Code.
- Open [GitHub Codespaces](https://github.com/codespaces) and use the menu next to your Codespace to stop it when you are not using it.
- To return, open the same Codespace from that page, open the terminal and start Claude again.
- If you are still designing the project, say **Resume project setup**. Otherwise, say **Where did we finish?** or **Continue working on the project**.
- Agents do not normally keep working when your Claude session or Codespace is stopped. Claude resumes from the progress saved in the project.

## 8. If something does not work

- **Claude does not start:** open a new terminal and try `claude` again. If it is not installed, press **F1**, search for **Codespaces: Rebuild Container** and follow the instructions. Save any unsaved work first.
- **Cannot sign in:** copy the login link into a new browser tab, then follow the authorization instructions again.
- **Cannot save changes to GitHub:** ask Claude to check the problem; do not change GitHub security settings just to make a push work.
- **Usage limit reached:** check your Claude account or GitHub Codespaces usage. Both services have separate usage limits and possible charges. Stopping a Codespace stops active compute usage, but stored files may still count toward storage usage.

Useful links: [GitHub Codespaces](https://github.com/codespaces) · [Claude Code getting started](https://code.claude.com/docs/en/quickstart) · [Claude Code authentication](https://code.claude.com/docs/en/authentication)