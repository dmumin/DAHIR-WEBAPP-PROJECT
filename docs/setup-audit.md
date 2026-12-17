# Newcomer setup audit

Audited on 2026-12-17 against the original README at commit `9554261`.
The README was the only setup guide; no setup scripts, Maven wrapper, or CI
configuration were present.

## Method and limits

The audit used Ubuntu 24.04 with a fresh clone and an empty, isolated Maven local
repository. This was not a newly provisioned machine: Git and OpenJDK 17 were
already available, and the workspace supplied Maven 3.10.3. The Ubuntu prerequisite
installation was also exercised to check the documented package-manager path,
rather than relying only on the supplied Maven. No AWS resources, credentials,
existing application artifacts, or pre-populated dependency cache were needed.

## Original instructions, in order

1. **Clone failed.** The documented command was:
   ```bash
   git clone https://github.com/yourusername/nextwork-web-project.git
   ```
   It exited 128 in the noninteractive audit shell with:
   ```text
   fatal: could not read Username for 'https://github.com': No such device or address
   ```
   The URL was a template, not this repository. Retrying with
   `https://github.com/dmumin/DAHIR-WEBAPP-PROJECT.git` succeeded without an
   interactive login. The README now uses that URL.

2. **Directory change failed.** After the failed clone, the documented
   `cd nextwork-web-project` exited 1 with `No such file or directory`.
   Even after cloning the actual repository successfully, Git creates
   `DAHIR-WEBAPP-PROJECT`, not the Maven artifact's name. The README now changes
   into the actual clone directory and explains the distinction.

3. **Build instruction was incomplete, not universally broken.** After manually
   correcting the clone and directory, the original `mvn install` succeeded with
   OpenJDK 17 and the supplied Maven 3.10.3 using an empty local repository.
   It reported `No tests to run` and generated
   `target/nextwork-web-project.war`. The instruction was labeled “Install
   dependencies,” but it also builds and installs the project artifact into the
   local Maven repository. The README now uses `mvn clean verify` for a build,
   documents the optional purpose of `mvn install`, and identifies the output.

4. **Ubuntu Maven exposed a real packaging failure.** The documented Ubuntu
   package installation succeeded and supplied Maven 3.8.7. With JDK 17 and
   another empty local repository, the original `mvn install` exited 1:
   ```text
   Failed to execute goal org.apache.maven.plugins:maven-war-plugin:2.2:war
   Cannot access defaults field of Properties
   ```
   The POM did not select a WAR plugin version. Maven 3.8.7 defaulted to the
   legacy 2.2 plugin, which failed on this JDK; Maven 3.10.3 defaulted to 3.5.1
   and succeeded. The POM now explicitly selects `maven-war-plugin` 3.5.1 so
   packaging no longer depends on those Maven defaults. No application source or
   library dependency changes were needed.

## Missing context corrected

- **Prerequisites and installation:** no Git, JDK, or Maven installation/version
  guidance existed. The README now includes Ubuntu package installation, a
  JDK 17/Maven 3 baseline, tool checks, and an official Maven installation link
  for other operating systems.
- **First-run downloads and troubleshooting:** internet access to the package
  repositories, GitHub, and Maven Central is required. The README now describes
  that requirement and common missing-tool, Java, proxy, and wrong-directory
  failures. None of those network failures occurred in this audit.
- **Success criteria:** the original guide did not name the WAR, its location,
  or a way to inspect it. The revised guide checks `BUILD SUCCESS` and lists
  the WAR contents with the JDK's `jar` command.
- **Test coverage:** no test sources exist. The README now explicitly says that
  a successful Maven test phase does not mean application tests ran.
- **Build versus running/deployment:** the old “up and running” wording did not
  explain that Maven does not start a server. The README now states that a
  Servlet/JSP container is separate and no start script is included.
- **Cloud scope:** EC2 and AWS CI/CD are project context, not prerequisites for
  this local build. The planned services remain marked as coming soon, and the
  guide now makes the absence of deployment/pipeline configuration explicit.
- **Generated files:** no ignore rule existed for `target/`, so a first build
  would leave generated artifacts visible as untracked files. A root ignore
  rule now keeps that directory out of commits.

The stray tracked `p"` file is a saved source diff, not a setup script. It was
left unchanged because it does not affect the build. No application UI changes
or cloud deployment were part of this audit.

## Corrected-path verification

- Ubuntu prerequisite installation completed successfully. Tool checks reported
  Git 2.43.0, OpenJDK/javac 17.0.21.1, and Ubuntu's Maven 3.8.7.
- With the revised POM in an isolated source directory and a fresh Maven user
  home (no user settings or dependency cache), `mvn clean verify` completed with
  `BUILD SUCCESS` on Maven 3.8.7/JDK 17.
- The same revised build also passed on Maven 3.10.3/JDK 17 using a separate
  fresh Maven user home.
- `jar tf target/nextwork-web-project.war` confirmed `index.jsp` and
  `WEB-INF/web.xml` were packaged. Maven reported `No tests to run`, as expected.

The audit verifies artifact creation, not a running servlet container or an AWS
pipeline. The [WAR plugin documentation](https://maven.apache.org/plugins/maven-war-plugin/usage.html)
describes the pinned plugin and WAR packaging behavior.
