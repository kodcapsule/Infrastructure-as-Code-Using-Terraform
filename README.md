# Infrastructure as Code Using Terraform 🚀

A hands-on, week-by-week learning series covering **Infrastructure as Code (IaC)** using **HashiCorp Terraform** — from fundamentals to advanced production patterns.

![Terraform](https://img.shields.io/badge/Terraform-1.x-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![HCL](https://img.shields.io/badge/HCL-100%25-blueviolet?style=for-the-badge)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

---

## 📋 Table of Contents

- [About This Repository](#about-this-repository)
- [Prerequisites](#prerequisites)
- [Course Structure](#course-structure)
  - [Week 1 – Introduction to IaC with Terraform](#week-1--introduction-to-iac-with-terraform)
  - [Week 2 – State Management](#week-2--state-management)
  - [Week 3 – Modules](#week-3--modules)
  - [Week 4 – CI/CD & Drift Detection](#week-4--cicd--drift-detection)
  - [Week 5 – Terraform Cloud & Spacelift](#week-5--terraform-cloud--spacelift)
- [Getting Started](#getting-started)
- [Folder Structure](#folder-structure)
- [Resources & Books](#resources--books)
- [Contributing](#contributing)
- [License](#license)

---

## About This Repository

This repository is a structured, progressive learning path for anyone who wants to master **Terraform** for real-world infrastructure automation. Each week builds on the previous one, introducing new concepts through practical examples and hands-on labs.

Whether you are a developer, DevOps engineer, or cloud architect, this series will equip you with the skills to write, manage, and scale infrastructure code with confidence.

---

## Prerequisites

Before you begin, make sure you have the following installed and configured:

- [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) (v1.10+ — required for S3 native state locking)
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) configured with appropriate permissions
- A code editor (e.g., [VS Code](https://code.visualstudio.com/) with the HashiCorp Terraform extension)
- Basic understanding of cloud computing concepts (AWS recommended)
- Git installed and a GitHub account

---

## Course Structure

### Week 1 – Introduction to IaC with Terraform

📁 [`Week-1 introduction to Iac With Terraform`](./Week-1%20introduction%20to%20Iac%20With%20Terraform/)

**What You'll Learn:**
- What Infrastructure as Code (IaC) is and why it matters
- Overview of Terraform: architecture, providers, and the HCL language
- Terraform workflow: `init` → `plan` → `apply` → `destroy`
- Writing your first Terraform configuration to provision AWS resources
- Understanding `terraform.tfstate` and what it does

**Key Concepts:**
- Providers and Resources
- Variables and Outputs
- Data Sources
- The Terraform Registry

---

### Week 2 – State Management

📁 [`Week-2 State Management`](./Week-2%20State%20Management/)

**What You'll Learn:**
- Deep dive into Terraform state and why it is critical
- Local vs. remote state storage
- Configuring an S3 backend with state locking (DynamoDB in Lab 2A, S3 native `use_lockfile` in Lab 2B)
- State commands: `terraform state list`, `mv`, `rm`, `pull`, `push`
- Handling state drift and resolving conflicts

**Key Concepts:**
- Remote Backends (S3 + DynamoDB locking, and S3 native locking with `use_lockfile`)
- State Locking and Consistency
- Importing existing infrastructure with `terraform import`
- Sensitive data in state files

---

### Week 3 – Modules

📁 [`Week-3 Modules`](./Week-3%20Modules/)

**What You'll Learn:**
- Why modules are the building blocks of reusable Terraform code
- Creating your own custom modules
- Using modules from the Terraform Public Registry
- Passing inputs and returning outputs from modules
- Module versioning and best practices for module design

**Key Concepts:**
- Module structure (`main.tf`, `variables.tf`, `outputs.tf`)
- Root module vs. child modules
- Module composition and nesting
- The `source` and `version` arguments

---

### Week 4 – CI/CD & Drift Detection

📁 [`Week-4 CI-CD Drift Detection`](./Week-4%20CI-CD%20Drift%20Detection/)

> **Labs live in separate repositories.** The Week 4 labs link out to [Terraform-CI-CD-Using-Github-Actions](https://github.com/kodcapsule/Terraform-CI-CD-Using-Github-Actions). This folder holds the slides and lab instructions.

**What You'll Learn:**
- Integrating Terraform into CI/CD pipelines (GitHub Actions)
- Automating `terraform plan` and `terraform apply` safely
- What infrastructure drift is and why it happens
- Implementing automated drift detection using scheduled workflows
- Handling drift alerts and remediation strategies

**Key Concepts:**
- GitHub Actions workflows for Terraform
- `terraform plan -detailed-exitcode` for drift detection
- Storing plan artifacts and reviewing changes in Pull Requests
- Environment-based deployments (dev, staging, prod)
- OIDC-based authentication with AWS (no long-lived credentials)

---

### Week 5 – Terraform Cloud & Spacelift

📁 [`Week-5 Terraform Cloud & Spacelift`](./Week-5%20Terraform%20Cloud%20%26%20Spacelift/)

**What You'll Learn:**
- What Terraform Cloud (HCP Terraform) is and how it differs from the open-source CLI
- Setting up a Terraform Cloud organisation, workspaces, and VCS-driven workflows
- Remote state management and remote plan/apply execution in Terraform Cloud
- Introduction to **Spacelift** as a powerful alternative IaC management platform
- Connecting your GitHub repository to Spacelift stacks for GitOps-driven deployments
- Policy as Code with **Sentinel** (Terraform Cloud) and Spacelift policies
- Comparing Terraform Cloud vs Spacelift: when to use each

**Key Concepts:**

| Feature | Terraform Cloud (HCP Terraform) | Spacelift |
|---|---|---|
| Remote State | ✅ Native backend | ✅ Managed state |
| VCS Integration | GitHub, GitLab, Bitbucket | GitHub, GitLab, Bitbucket, Azure DevOps |
| Policy as Code | Sentinel | OPA-based policies |
| Drift Detection | ✅ Health assessments | ✅ Built-in drift detection |
| Multi-IaC Support | Terraform / OpenTofu | Terraform, Pulumi, CloudFormation, Ansible |
| Self-hosted Agents | ✅ Terraform Cloud Agents | ✅ Spacelift private workers |

**Hands-On Labs:**

1. **Lab 5A – Terraform Cloud:** Set up an organisation and a VCS-driven workspace and run remote plans and applies. The lab code lives in [Cloud-Infrastructure-Automation-with-Terraform-Cloud-GitOps-Workflows](https://github.com/kodcapsule/Cloud-Infrastructure-Automation-with-Terraform-Cloud-GitOps-Workflows); see [`LAB5A`](./Week-5%20Terraform%20Cloud%20%26%20Spacelift/Labs/LAB5A/README.md).
2. **Lab 5B – Spacelift:** Create a Spacelift account, connect a repository and deploy your first EC2 instance through a stack. See [`LAB5B`](./Week-5%20Terraform%20Cloud%20%26%20Spacelift/Labs/LAB5B/README.md).

The Sentinel policy and backend snippets below are illustrative examples shown in the slides, not runnable lab code in this repository.

**Terraform Cloud Backend Configuration:**
```hcl
# backend.tf
terraform {
  cloud {
    organization = "your-org-name"

    workspaces {
      name = "iac-terraform-week5"
    }
  }
}
```

**Sample Sentinel Policy:**
```python
# policies/allowed-instance-types.sentinel
import "tfplan/v2" as tfplan

allowed_types = ["t3.micro", "t3.small", "t3.medium"]

ec2_instances = filter tfplan.resource_changes as _, rc {
  rc.type is "aws_instance" and
  rc.mode is "managed" and
  (rc.change.actions contains "create" or rc.change.actions contains "update")
}

violations = filter ec2_instances as _, instance {
  instance.change.after.instance_type not in allowed_types
}

main = rule {
  length(violations) is 0
}
```

**Connecting Spacelift to GitHub:**
```bash
# 1. Create a Spacelift account at https://spacelift.io
# 2. Install the Spacelift GitHub App on your repository
# 3. Create a new Stack in the Spacelift UI:
#    - VCS: GitHub → select this repository
#    - Project root: "Week-5 Terraform Cloud & Spacelift"
#    - Runner image: Default (includes Terraform)
#    - Set AWS credentials as Spacelift environment variables or use dynamic credentials
# 4. Trigger a tracked run — Spacelift will plan on every push and apply on merge to main
```

**Key Takeaways:**
- Terraform Cloud and Spacelift both solve the problem of running Terraform safely at scale — with remote execution, state management, and access control
- Sentinel (Terraform Cloud) and OPA policies (Spacelift) shift compliance checks left, preventing non-compliant infrastructure from ever being applied
- Spacelift's multi-IaC support and flexible policy engine make it a strong choice for organisations using more than just Terraform
- Both platforms support private/self-hosted agents for use inside private networks

---

## Getting Started

Each lab is its own Terraform root module, so run Terraform from inside a lab folder (not from the repository root or a week folder).

```bash
# 1. Clone the repository
git clone https://github.com/kodcapsule/Infrastructure-as-Code-Using-Terraform.git
cd Infrastructure-as-Code-Using-Terraform

# 2. Navigate to a lab folder
cd "Week-1 introduction to Iac With Terraform/Labs/Lab1A"

# 3. Initialize Terraform
terraform init

# 4. Preview the changes
terraform plan

# 5. Apply the configuration
terraform apply

# 6. Clean up resources when done
terraform destroy
```

> ⚠️ **Important:** Always review `terraform plan` output carefully before running `terraform apply`. Resources created in these labs cost money until you destroy them, and destroying resources may result in data loss.

---

## Folder Structure

```
Infrastructure-as-Code-Using-Terraform/
├── Books/                                   # Reference reading
├── Project/                                 # Capstone: 3-tier AWS architecture brief
├── Week-1 introduction to Iac With Terraform/
│   ├── Assignment/
│   ├── Labs/                                # Lab1A, LAB1B
│   └── Slides/
├── Week-2 State Management/
│   ├── Assignment/
│   ├── Labs/                                # Lab2A, LAB2B
│   └── Slides/
├── Week-3 Modules/
│   ├── Labs/                                # LAB3A, LAB3B, LAB3C
│   └── Slides/
├── Week-4 CI-CD Drift Detection/            # Labs link to an external repo
├── Week-5 Terraform Cloud & Spacelift/
├── .github/workflows/                       # CI: fmt, validate, security scan
├── .pre-commit-config.yaml
├── .gitignore
├── LICENSE
└── README.md
```

---

## Slides

Editable decks, rebuilt from the original PDFs with the corrections listed in the commit history. The links open the decks on claude.ai and are private until the owner shares them.

| Week | Deck |
|------|------|
| 1 | [Introduction to IaC and Terraform](https://claude.ai/artifact/KWmMRMKGPemMxmesMZtaA9) · [Lab 1B: Basic VPC](https://claude.ai/artifact/7eq9Zu2be4sJSCUBkpBAbx) |
| 2 | [State Management and Environment Separation](https://claude.ai/artifact/UWffQAJQEa6iUabnLcTnf3) |
| 3 | [Modules, Refactoring and Tips](https://claude.ai/artifact/EWeispvqoDSD8SANMzHFjj) · [Publishing to the Registry](https://claude.ai/artifact/VgdCq1MKs4q6pSHsKaaodU) · [Lab 3A: EC2 Module](https://claude.ai/artifact/A1Vamdr28oYLTbrhmBeR3q) |
| 4 | [CI/CD, Drift Detection and Provider Auth](https://claude.ai/artifact/2FaHigE4WSQrt5XmzJ8XJz) · [Security in IaC Pipelines](https://claude.ai/artifact/CgJdMncGyRFg7SQNy4D3Qi) |
| 5 | [HCP Terraform and Spacelift](https://claude.ai/artifact/Vh7PPfQohgSsb9N8M6oJ1T) |

PDF copies of every revised deck are in each week's `Slides/Revised/` folder (static renders of the decks above). The original PDFs remain untouched in each week's `Slides/` folder.

---

## Resources & Books

The `Books/` directory contains curated reading materials to complement the weekly labs. Additional recommended resources:

- 📖 [Terraform: Up & Running (3rd Edition)](https://www.terraformupandrunning.com/) – Yevgeniy Brikman
- 📖 [HashiCorp Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- 📖 [Terraform Best Practices](https://www.terraform-best-practices.com/)
- 🎓 [HashiCorp Learn](https://developer.hashicorp.com/terraform/tutorials)
- ☁️ [Terraform Cloud (HCP Terraform) Documentation](https://developer.hashicorp.com/terraform/cloud-docs)
- 🚀 [Spacelift Documentation](https://docs.spacelift.io/)
- 📜 [Sentinel Policy Language](https://developer.hashicorp.com/sentinel/docs)

---

## Contributing

Contributions are welcome! If you find a bug, want to improve an example, or have ideas for additional labs:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/your-feature-name`)
3. Make your changes and commit (`git commit -m 'Add your message'`)
4. Push to your branch (`git push origin feature/your-feature-name`)
5. Open a Pull Request

Please follow the existing folder and naming conventions when adding new content.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](./LICENSE) file for details.

---

<div align="center">

**⭐ If you find this repository helpful, please give it a star! ⭐**

Made with ❤️ by [kodcapsule](https://github.com/kodcapsule)

</div>
