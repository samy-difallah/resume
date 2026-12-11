#let title = [Ingénieur PSIRT / Sécurité produit]
#let location = [Grenoble, France]

#let headings = (
  profile: [Profil],
  skills: [Compétences],
  experience: [Expérience professionnelle],
  education: [Formation],
  languages: [Langues & centres d'intérêt],
)

#let profile = [
  Ingénieur PSIRT avec 4 ans d'expérience en cybersécurité, dont 2 en alternance, dans les secteurs de l'énergie, du nucléaire et du calcul haute performance. Missions centrées sur la gestion des vulnérabilités produits et la conformité au Cyber Resilience Act, avec automatisation du cycle de sécurité produit.
]

#let skills = (
  ([Sécurité produit & défensive~:], [gestion des vulnérabilités (CVE, CVSS, EPSS, KEV), SBOM CycloneDX, Syft, Dependency-Track, Trivy, Grype, CSAF 2.0, VEX, durcissement Linux (Lynis)]),
  ([Conformité & référentiels~:], [Cyber Resilience Act, NIS 2, CIS Benchmarks, ANSSI-BP-028, OWASP Top 10]),
  ([Sécurité applicative~:], [SAST et SCA en CI/CD, SonarQube, OWASP Dependency-Check, bandit]),
  ([Développement & DevOps~:], [Python, Bash, FastAPI, Kafka, Docker, Kubernetes, Helm, Ansible, GitHub Actions, GitLab CI]),
  ([Sécurité offensive~:], [tests d'intrusion Web et Linux (#link("https://www.root-me.org/royalewithcheese?lang=fr")[Root-Me]), analyse d'exploitabilité (Exploit-DB), Burp Suite, Nmap]),
)

#let jobs = (
  (
    title: [Ingénieur PSIRT],
    company: [Bull (consultant agap2IT), Échirolles, France],
    period: [07/2025 – Aujourd'hui],
    bullets: (
      [Refonte de la plateforme monolithique de gestion des vulnérabilités produits (70+ produits) en une plateforme modulaire, pour la conformité au Cyber Resilience Act (CRA), avec un PoC fonctionnel automatisant la chaîne, de la détection au bulletin de sécurité client.],
      [Conception d'une architecture événementielle de 15–20 microservices Python conteneurisés communiquant via Kafka, intégrés à l'API REST et aux notifications d'OWASP Dependency-Track.],
      [Détection des vulnérabilités dans les SBOM CycloneDX des produits via Dependency-Track (NVD, OSV, RHSA, GHSA).],
      [Priorisation automatisée par sévérité et exploitabilité (CVSS, EPSS, KEV) et génération des bulletins de sécurité clients au format CSAF 2.0, en remplacement d'une rédaction manuelle.],
      [Déploiement sur Kubernetes via des charts Helm conformes aux standards de la Software Factory de Bull, avec un cloisonnement réseau strict entre les services (NetworkPolicies).],
    ),
  ),
  (
    title: [Ingénieur logiciel & cybersécurité],
    company: [Framatome (consultant agap2IT), Meylan, France],
    period: [10/2024 – 04/2025],
    bullets: (
      [Spécification des tests unitaires, d'intégration et de sécurité à partir du SRS (contrôle-commande nucléaire).],
      [100+ tests pytest et tests d'intégrité SQLAlchemy~: couverture du SRS et du code portée de \~10~% à 100~%.],
      [Mise en place de l'analyse statique du code (SAST) avec ruff, mypy et bandit.],
    ),
  ),
  (
    title: [Ingénieur cybersécurité (alternance)],
    company: [EDF, Saint-Martin-le-Vinoux, France],
    period: [09/2022 – 08/2024],
    bullets: (
      [Durcissement Linux~: conception d'un outil d'audit exécuté en parallèle, transposant les CIS Benchmarks en contrôles conformes aux politiques d'EDF, avec des rôles Ansible (Lynis, tests Bash), des plugins Python (inventaire dynamique, secrets, clés SSH), une CLI et GitLab CI. Livré sur 100+ serveurs en remplacement des audits manuels.],
      [Sécurité applicative~: pratiques communes instaurées avant NIS 2, avec l'évaluation de 15 équipes et l'adoption de l'OWASP Top 10 dans 5 d'entre elles. SonarQube et OWASP Dependency-Check déployés en CI GitLab.],
    ),
  ),
)

#let education = (
  (degree: [Master Réseaux, Systèmes, Cybersécurité (Bac+5)], school: [Grenoble INP - Ensimag], years: [2022 – 2024]),
  (degree: [Licence Mathématiques et Informatique], school: [Université Grenoble Alpes], years: [2019 – 2022]),
)

#let labels = (languages: [Langues~:], interests: [Centres d'intérêt~:])
#let languages = ([français (langue maternelle)], [anglais, niveau C1 (certification LILATE)])
#let interests = [piano (conservatoire de Grenoble, 3e cycle), guitare (apprentissage autodidacte), musculation (3 à 5 séances par semaine)]
