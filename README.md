# Java Web App Deployment with AWS CI/CD

Welcome to this project combining Java web app development and AWS CI/CD tools!

<br>

## Table of Contents
- [Introduction](#introduction)
- [Technologies](#technologies)
- [Setup](#setup)
- [Setup audit](docs/setup-audit.md)
- [Contact](#contact)
- [Conclusion](#conclusion)

<br>

## Introduction
This project is used for an introduction to creating and deploying a Java-based web app using AWS, especially their CI/CD tools.

The deployment pipeline I'm building around the Java web app in this repository is invisible to the end-user, but makes a big impact by automating the software release processes.

- I'm doing this project to learn more about CI/CD and get hands on experience in automating the flow from developing code to deployed web app.
- This fits into my career goals because I want to become a DevOps engineer this year!

<br>

## Technologies
Here’s what I’m using for this project:

- **Amazon EC2**: I'm developing my web app on Amazon EC2 virtual servers, so that software development and deployment happens entirely on the cloud.
- Key pairs, SSH connections, Git, Maven and Java.
- **VS Code**: For my IDE, I chose Visual Studio Code. It connects directly to my development EC2 instance, making it easy to edit code and manage files in the cloud.
- **GitHub**: All my web app code is stored and versioned in this GitHub repository.
- **[COMING SOON] AWS CodeArtifact**: Once it's rolled out, CodeArtifact will store my artifacts and dependencies, which is great for high availability and speeding up my project's build process.
- **[COMING SOON] AWS CodeBuild**: Once it's rolled out, CodeBuild will take over my build process. It'll compile the source code, run tests, and produce ready-to-deploy software packages automatically.
- **[COMING SOON] AWS CodeDeploy**: Once it's rolled out, CodeDeploy will automate my deployment process across EC2 instances.
- **[COMING SOON] AWS CodePipeline**: Once it's rolled out, CodePipeline will automate the entire process from GitHub to CodeDeploy, integrating build, test, and deployment steps into one efficient workflow.


<br>

## Setup

This repository builds a JSP web application as a WAR archive. You can build it
locally; an AWS account, EC2 instance, SSH key, and VS Code are **not** required.
The AWS services listed above are planned integrations: this repository does not
currently contain a CodeBuild buildspec, CodeDeploy configuration, or pipeline
setup instructions.

### 1. Install prerequisites

The commands below use **Ubuntu 24.04**, **OpenJDK 17 (JDK, not just a JRE)**,
**Maven 3 (3.8.7 or newer)**, and **Git**. You need internet access to GitHub, the Ubuntu package
repositories, and Maven Central for the first build, plus permission to install
packages:

```bash
sudo apt-get update
sudo apt-get install -y git openjdk-17-jdk maven
```

On another OS, install Git, JDK 17, and Maven 3 using your package manager or the
[official Maven installation instructions](https://maven.apache.org/install.html).
The Ubuntu commands are the audited setup path; other operating systems have not
been verified here.

Verify the tools before cloning:

```bash
git --version
java -version
javac -version
mvn -version
```

`java`, `javac`, and the Java runtime reported by `mvn -version` should use JDK 17.
If `mvn` is missing, install Maven and open a new shell. If Java is missing or
Maven reports an invalid `JAVA_HOME`, set `JAVA_HOME` to your JDK installation
and add its `bin` directory to `PATH` (not to a JRE installation).

### 2. Clone the repository

```bash
git clone https://github.com/dmumin/DAHIR-WEBAPP-PROJECT.git
cd DAHIR-WEBAPP-PROJECT
```

Run the remaining commands from this directory, which contains `pom.xml`.
The clone directory differs from the Maven artifact name; do not change into
`nextwork-web-project`.

### 3. Build and verify

```bash
mvn clean verify
jar tf target/nextwork-web-project.war
```

Maven downloads dependencies and build plugins on the first run. A successful
build ends with `BUILD SUCCESS` and creates
`target/nextwork-web-project.war`. The archive listing should include `index.jsp`
and `WEB-INF/web.xml`.

There are currently **no automated tests** in the repository. `mvn test` can run
the test phase, but `No tests to run` is expected and is not evidence of application
test coverage. `mvn clean verify` also packages the WAR, so use it to check the
complete build. If another local project needs this artifact in your Maven
repository, `mvn install` is available but is not necessary just to build it.

If Maven cannot download dependencies, check network/proxy access to Maven
Central; private AWS repository credentials are not needed. If it cannot find a
POM, return to the clone directory. Build output is in `target/` and can be
removed with `mvn clean`.

### What this does not start

A successful Maven build does **not** launch an HTTP server, open a browser, or
deploy to AWS. The WAR must be deployed to a separately configured
Servlet/JSP container to view the page. Container provisioning and AWS deployment
are outside this local build guide; no local start script or configured server
is included. The application sources are in `src/main/webapp/`.

<br>

## Contact
If you have any questions or comments about My Web Project, please contact:
dmumin - [My Email](mailto:dahirmumin7@gmail.com)

- [LinkedIn] (https://www.linkedin.com/in/dahir-mumin-661682335/)
<br>

## Conclusion
Thank you for exploring my project! I'll continue to build this pipeline and apply my learnings to future projects.

