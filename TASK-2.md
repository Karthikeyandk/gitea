\# Task 2: Automate Local Project Setup



\## Objective



Created a shell script to automate the process of building and running the Gitea project locally.



\## Work Completed



The `setup-gitea.sh` script performs the following steps:



1\. Checks whether required tools are installed.

2\. Displays dependency versions.

3\. Verifies that the script is running from the Gitea project directory.

4\. Builds Gitea from source using `make build`.

5\. Verifies that `gitea.exe` was created successfully.

6\. Checks whether port 3000 is already in use.

7\. Starts the Gitea web server.

8\. Displays the local Gitea URL.

9\. Provides error handling and clear status messages.



\## Required Tools



The script checks for:



\- Git

\- Go

\- Node.js

\- pnpm

\- Make



\## How to Run



From the Gitea project directory:



```bash

./setup-gitea.sh

