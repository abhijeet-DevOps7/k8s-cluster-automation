# 🚀 Kubernetes Cluster Automation Platform

<div align="center">

![Kubernetes](https://img.shields.io/badge/kubernetes-%23326ce5.svg?style=for-the-badge&logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/ansible-%231A1918.svg?style=for-the-badge&logo=ansible&logoColor=white)
![Helm](https://img.shields.io/badge/Helm-0F1689?style=for-the-badge&logo=Helm&labelColor=0F1689)
![ArgoCD](https://img.shields.io/badge/Argo%20CD-1e0b3e?style=for-the-badge&logo=argo&logoColor=#d16044)

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Stars](https://img.shields.io/github/stars/abhijeet-DevOps7/k8s-cluster-automation?style=social)](https://github.com/abhijeet-DevOps7/k8s-cluster-automation/stargazers)
[![Forks](https://img.shields.io/github/forks/abhijeet-DevOps7/k8s-cluster-automation?style=social)](https://github.com/abhijeet-DevOps7/k8s-cluster-automation/network/members)

</div>

## 📋 Table of Contents

- [Overview](#-overview)
- [Architecture](#-architecture)
- [Features](#-features)
- [Prerequisites](#-prerequisites)
- [Quick Start](#-quick-start)
- [Components](#-components)
- [Usage](#-usage)
- [Monitoring](#-monitoring)
- [Security](#-security)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

## 🎯 Overview

A comprehensive, production-ready Kubernetes cluster automation platform that provisions, configures, and manages Kubernetes clusters across multiple cloud providers. This solution implements enterprise-grade DevOps practices including GitOps workflows, comprehensive monitoring, security hardening, and automated scaling.

### 🌟 Key Highlights

- **🔄 GitOps-First Approach**: Complete GitOps implementation with ArgoCD
- **☁️ Multi-Cloud Support**: AWS EKS, Azure AKS, and GCP GKE
- **📊 Full Observability**: Prometheus, Grafana, and ELK stack integration
- **🔒 Security Hardened**: CIS benchmarks, RBAC, and policy enforcement
- **🚀 Production Ready**: High availability, auto-scaling, and disaster recovery

## 🏗️ Architecture

```mermaid
graph TB
    subgraph "Control Plane"
        A[Infrastructure as Code<br/>Terraform] 
        B[Configuration Management<br/>Ansible]
        C[GitOps Controller<br/>ArgoCD]
    end
    
    subgraph "Kubernetes Cluster"
        D[Master Nodes<br/>HA Control Plane]
        E[Worker Nodes<br/>Auto Scaling Groups]
        F[Ingress Controller<br/>NGINX/Traefik]
    end
    
    subgraph "Observability Stack"
        G[Metrics<br/>Prometheus]
        H[Visualization<br/>Grafana]
        I[Logging<br/>ELK Stack]
        J[Tracing<br/>Jaeger]
    end
    
    subgraph "Security Layer"
        K[Policy Engine<br/>OPA Gatekeeper]
        L[Secret Management<br/>External Secrets]
        M[Network Policies<br/>Calico/Cilium]
    end
    
    A --> D
    B --> E
    C --> F
    D --> G
    E --> H
    F --> I
    G --> J
    H --> K
    I --> L
    J --> M
```

## ✨ Features

### 🛠️ Infrastructure Provisioning
- **Multi-Cloud Terraform Modules**: Standardized infrastructure across AWS, Azure, GCP
- **High Availability**: Multi-AZ deployment with load balancing
- **Auto-Scaling**: Cluster and pod auto-scaling based on metrics
- **Cost Optimization**: Spot instances, node scheduling optimization

### 🔧 Cluster Configuration
- **Automated Bootstrap**: Zero-touch cluster initialization
- **Addon Management**: Automated installation of essential cluster addons
- **RBAC Configuration**: Fine-grained access control policies
- **Network Policies**: Micro-segmentation and traffic control

### 📊 Monitoring & Observability
- **Metrics Collection**: Comprehensive cluster and application metrics
- **Custom Dashboards**: Pre-built Grafana dashboards for different personas
- **Log Aggregation**: Centralized logging with Elasticsearch and Kibana
- **Distributed Tracing**: Request tracing across microservices

### 🔐 Security Features
- **CIS Benchmarks**: Automated security hardening
- **Pod Security Standards**: Enforced security policies
- **Image Scanning**: Container vulnerability scanning
- **Secrets Encryption**: At-rest and in-transit encryption

### 🚀 Application Deployment
- **Helm Charts**: Curated collection of production-ready charts
- **GitOps Workflows**: Declarative application management
- **Progressive Delivery**: Canary and blue-green deployments
- **Service Mesh**: Istio integration for advanced traffic management

## 📋 Prerequisites

### Required Tools
- **Terraform** >= 1.5.0
- **Ansible** >= 2.14.0
- **Kubectl** >= 1.28.0
- **Helm** >= 3.12.0
- **Docker** >= 24.0.0

### Cloud Provider Access
- AWS CLI configured with appropriate IAM permissions
- Azure CLI with valid subscription
- Google Cloud SDK with project access

### Local Environment
```bash
# Verify prerequisites
./scripts/check-prerequisites.sh
```

## 🚀 Quick Start

### 1. Clone and Setup
```bash
git clone https://github.com/abhijeet-DevOps7/k8s-cluster-automation.git
cd k8s-cluster-automation

# Copy and customize configuration
cp config/cluster.yaml.example config/cluster.yaml
vim config/cluster.yaml
```

### 2. Provider-Specific Setup

#### AWS EKS
```bash
# Configure AWS credentials
aws configure

# Initialize Terraform
cd terraform/aws
terraform init
terraform plan -var-file="../../config/aws.tfvars"
terraform apply
```

#### Azure AKS
```bash
# Login to Azure
az login

# Deploy cluster
cd terraform/azure
terraform init
terraform apply -var-file="../../config/azure.tfvars"
```

#### Google GKE
```bash
# Authenticate with GCP
gcloud auth login

# Deploy cluster
cd terraform/gcp
terraform init
terraform apply -var-file="../../config/gcp.tfvars"
```

### 3. Configure Cluster
```bash
# Run Ansible playbook
cd ansible
ansible-playbook -i inventory/k8s-cluster playbooks/configure-cluster.yml
```

### 4. Deploy Monitoring Stack
```bash
# Install monitoring components
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts

./scripts/deploy-monitoring.sh
```

### 5. Setup GitOps
```bash
# Install ArgoCD
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# Configure applications
kubectl apply -f gitops/applications/
```

## 🧩 Components

### Infrastructure Modules

```
terraform/
├── modules/
│   ├── eks/              # AWS EKS module
│   ├── aks/              # Azure AKS module  
│   ├── gke/              # Google GKE module
│   ├── networking/       # VPC/Network setup
│   └── security/         # IAM/Security groups
├── environments/
│   ├── dev/             # Development environment
│   ├── staging/         # Staging environment
│   └── production/      # Production environment
```

### Helm Charts

```
charts/
├── cluster-addons/      # Essential cluster addons
├── monitoring/          # Observability stack
├── security/           # Security tools
├── networking/         # Ingress and service mesh
└── applications/       # Sample applications
```

### Ansible Playbooks

```
ansible/
├── roles/
│   ├── k8s-common/     # Common cluster configuration
│   ├── monitoring/     # Monitoring setup
│   ├── security/       # Security hardening
│   └── backup/         # Backup configuration
├── playbooks/
│   ├── deploy-cluster.yml
│   ├── configure-monitoring.yml
│   └── security-hardening.yml
```

## 📈 Usage

### Scaling Operations
```bash
# Scale node groups
kubectl scale deployment cluster-autoscaler --replicas=3

# Manual scaling
terraform apply -var="node_count=5"
```

### Backup & Restore
```bash
# Create backup
./scripts/backup-cluster.sh

# Restore from backup
./scripts/restore-cluster.sh backup-20240924
```

### Updating Cluster
```bash
# Update Kubernetes version
./scripts/upgrade-cluster.sh v1.28.3

# Update addons
helm upgrade --install ingress-nginx ingress-nginx/ingress-nginx
```

## 📊 Monitoring

### Dashboard Access
- **Grafana**: https://grafana.your-domain.com
- **Prometheus**: https://prometheus.your-domain.com  
- **Kibana**: https://kibana.your-domain.com
- **ArgoCD**: https://argocd.your-domain.com

### Key Metrics
- Cluster resource utilization
- Pod crash rates and restart counts
- Network latency and throughput  
- Application response times
- Cost optimization metrics

### Alerting Rules
- Node resource exhaustion
- Pod crash loops
- Certificate expiration
- Backup failures
- Security policy violations

## 🔒 Security

### Security Features
- **Network Policies**: Zero-trust networking model
- **Pod Security Standards**: Enforced security contexts
- **RBAC**: Role-based access control
- **Image Scanning**: Automated vulnerability scanning
- **Secrets Management**: External secrets integration

### Compliance
- CIS Kubernetes Benchmark compliance
- SOC 2 Type II controls
- PCI DSS requirements
- HIPAA compliance considerations

### Security Scanning
```bash
# Run security scan
./scripts/security-scan.sh

# Generate compliance report
./scripts/compliance-report.sh
```

## 🛠️ Troubleshooting

### Common Issues

#### Cluster Not Starting
```bash
# Check control plane status
kubectl get nodes
kubectl get componentstatuses

# Verify etcd health
kubectl get pods -n kube-system | grep etcd
```

#### Networking Issues
```bash
# Test cluster DNS
kubectl run test-pod --image=busybox --rm -it --restart=Never -- nslookup kubernetes.default

# Check CNI configuration
kubectl get pods -n kube-system | grep cni
```

#### Monitoring Stack Issues
```bash
# Verify Prometheus targets
kubectl port-forward svc/prometheus-server 9090:80
# Access http://localhost:9090/targets

# Check Grafana datasources
kubectl port-forward svc/grafana 3000:80
```

### Debug Commands
```bash
# Cluster debugging
kubectl cluster-info
kubectl get events --sort-by=.metadata.creationTimestamp

# Resource debugging  
kubectl describe nodes
kubectl top nodes
kubectl top pods
```

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for details.

### Development Workflow
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

### Code Standards
- Follow Terraform best practices
- Use semantic versioning
- Include comprehensive documentation
- Add integration tests

## 📄 License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Kubernetes community for the amazing platform
- Helm community for package management
- Prometheus community for monitoring tools
- All contributors and supporters

---

<div align="center">

**⭐ Star this repository if you find it useful!**

**🐛 Found a bug? [Create an issue](https://github.com/abhijeet-DevOps7/k8s-cluster-automation/issues)**

**💡 Have an idea? [Start a discussion](https://github.com/abhijeet-DevOps7/k8s-cluster-automation/discussions)**

**Built with ❤️ by [Abhijeet DevOps](https://github.com/abhijeet-DevOps7)**

</div>