# Coder'sHub Django Application with MySQL

## 📌 Project Overview

**Coder'sHub** is a Django-based web application structured using best practices and containerized with Docker for easy deployment and scalability. The project follows a modular Django architecture with separate apps and includes Docker and Docker Compose configurations for streamlined development and production setups.

---

## 🧱 Technology Stack

* **Backend:** Python, Django
* **Database:** MySQL
* **Containerization:** Docker, Docker Compose
* **Web Server:** Django WSGI / ASGI

---

## ⚙️ Environment Configuration

Create a `.env` file in the root directory:

```
DB_NAME=
DB_USER=
DB_PASSWORD=
DB_HOST=
DB_PORT=3306
SECRET_KEY=your-secret-key
```

---

## 🐳 Docker Setup

Project Docker ke saath-saath **Kubernetes (K8s) deployment ready** bhi hai. Neeche Docker aur Kubernetes dono ke steps clearly mention kiye gaye hain.

### 🔹 Build and Run Containers

```bash
docker-compose up --build
```

### 🔹 Stop Containers

```bash
docker-compose down
```

The application will be accessible at:

```
http://localhost:8000
```

---

## ☸️ Kubernetes (K8s) Deployment

Kubernetes manifests are available in the project and can be used for **production-grade container orchestration**.



### 🚀 Deploy Application on Kubernetes

```bash
kubectl apply -f K8s/
```

### 🔍 Check Resources

```bash
kubectl get pods
kubectl get svc
kubectl get deployments
```

### 📜 View Logs

```bash
kubectl logs <pod-name>
```

### ❌ Delete Deployment

```bash
kubectl delete -f k8s/
```

---

### 🌐 Access Application

* **NodePort:** `http://<NodeIP>:<NodePort>`
* **LoadBalancer:** External IP via cloud provider
* **Ingress:** Domain-based routing

---

## ▶️ Running Locally (Without Docker)

### 1️⃣ Create Virtual Environment

```bash
python -m venv venv
source venv/bin/activate   # Linux/Mac
venv\Scripts\activate      # Windows
```

### 2️⃣ Install Dependencies

```bash
pip install -r requirements.txt
```

### 3️⃣ Apply Migrations

```bash
python manage.py migrate
```

### 4️⃣ Run Server

```bash
python manage.py runserver
```

---

## 🔐 Admin Panel Access

Create superuser:

```bash
python manage.py createsuperuser
```

Admin URL:

```
http://localhost:8000/admin
```

---

## 🤝 Contribution

Contributions, issues, and feature requests are welcome.

---
