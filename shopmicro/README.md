# ShopMicro - 3-tier microservices e-commerce app

Tier 1: frontend (HTML/JS on Nginx, also reverse proxy)
Tier 2: product-service (8081) and order-service (8082), Java 17 + Spring Boot 3
Tier 3: MySQL 8 (one database per service: productdb, orderdb)

## Run
    docker compose up --build
    open http://localhost:8080

## API
    GET  /api/products
    GET  /api/products/{id}
    POST /api/products           {"name":"..","description":"..","price":10,"stock":5}
    GET  /api/orders
    POST /api/orders             {"productId":1,"quantity":2}

Health and metrics: /actuator/health and /actuator/prometheus on each service.

## DevOps work to add (this is your project)
1. GitHub Actions: build, test, SonarQube, Trivy, push image tagged with commit SHA
2. Terraform: VPC + EKS + ECR (+ RDS MySQL for production)
3. Kubernetes manifests/Helm: Deployments, Services, Ingress, HPA, Secrets
4. ArgoCD GitOps deployment
5. Prometheus + Grafana + Alertmanager
