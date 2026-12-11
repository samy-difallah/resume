#let title = [PSIRT / Product Security Engineer]
#let location = [Grenoble, France]

#let headings = (
  profile: [Profile],
  skills: [Skills],
  experience: [Professional Experience],
  education: [Education],
  languages: [Languages & Interests],
)

#let profile = [
  PSIRT Engineer with 4 years of cybersecurity experience, including a 2-year apprenticeship, in the energy, nuclear and high-performance computing sectors. Work focused on product vulnerability management and EU Cyber Resilience Act compliance, automating the product security lifecycle.
]

#let skills = (
  ([Product & Defensive Security:], [vulnerability management (CVE, CVSS, EPSS, KEV), CycloneDX SBOM, Syft, Dependency-Track, Trivy, Grype, CSAF 2.0, VEX, Linux hardening (Lynis)]),
  ([Compliance & Standards:], [EU Cyber Resilience Act, NIS 2 Directive, CIS Benchmarks, ANSSI-BP-028, OWASP Top 10]),
  ([Application Security:], [SAST and SCA in CI/CD, SonarQube, OWASP Dependency-Check, bandit]),
  ([Development & DevOps:], [Python, Bash, FastAPI, Kafka, Docker, Kubernetes, Helm, Ansible, GitHub Actions, GitLab CI]),
  ([Offensive Security:], [web and Linux pentesting (#link("https://www.root-me.org/royalewithcheese?lang=en")[Root-Me]), exploitability analysis (Exploit-DB), Burp Suite, Nmap]),
)

#let jobs = (
  (
    title: [PSIRT Engineer],
    company: [Bull (consultant via agap2IT), Échirolles, France],
    period: [07/2025 – Present],
    bullets: (
      [Redesigning the monolithic product vulnerability management platform (70+ products) into a modular one for EU Cyber Resilience Act (CRA) compliance, with a working proof of concept that automates the chain from detection to customer advisory.],
      [Designing an event-driven architecture of 15–20 containerized Python microservices communicating over Kafka, integrated with the OWASP Dependency-Track REST API and notifications.],
      [Detecting vulnerabilities in products' CycloneDX SBOMs with Dependency-Track (NVD, OSV, RHSA, GHSA).],
      [Automating prioritization by severity and exploitability (CVSS, EPSS, KEV) and generating customer security advisories in CSAF 2.0, replacing a manual drafting process.],
      [Deploying to Kubernetes with Helm charts that follow Bull's Software Factory standards, with strict network segmentation between services (NetworkPolicies).],
    ),
  ),
  (
    title: [Software & Cybersecurity Engineer],
    company: [Framatome (consultant via agap2IT), Meylan, France],
    period: [10/2024 – 04/2025],
    bullets: (
      [Specified unit, integration and security tests from the SRS for a nuclear instrumentation & control team.],
      [Wrote 100+ pytest tests and SQLAlchemy integrity tests, raising SRS and code coverage from \~10% to 100%.],
      [Set up static code analysis (SAST) with ruff, mypy and bandit.],
    ),
  ),
  (
    title: [Cybersecurity Engineer (Apprenticeship)],
    company: [EDF, Saint-Martin-le-Vinoux, France],
    period: [09/2022 – 08/2024],
    bullets: (
      [Linux hardening: designed an audit tool running in parallel, turning CIS Benchmarks into checks aligned with EDF security policies, built on Ansible roles (Lynis, Bash tests), Python plugins (dynamic inventory, secrets, SSH keys), a CLI and GitLab CI. Delivered for 100+ servers, replacing manual audits.],
      [Application security: introduced common practices ahead of NIS 2, assessing 15 teams and leading OWASP Top 10 adoption in 5 of them. Deployed SonarQube and OWASP Dependency-Check in GitLab CI.],
    ),
  ),
)

#let education = (
  (degree: [Master's Degree in Networks, Systems and Cybersecurity], school: [Grenoble INP - Ensimag], years: [2022 – 2024]),
  (degree: [Bachelor's Degree in Mathematics and Computer Science], school: [Université Grenoble Alpes], years: [2019 – 2022]),
)

#let labels = (languages: [Languages:], interests: [Interests:])
#let languages = ([French (native)], [English, C1 level (LILATE certification)])
#let interests = [piano (Grenoble Conservatory, 3rd cycle), guitar (self-taught), weight training (3 to 5 sessions a week)]
