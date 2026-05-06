# --- CONFIGURATION ---
set shell := ["bash", "-c"]

# --- RECIPES ---

default:
    @just --list

# [LOCAL] Start Minikube
up:
    @echo "🚀 Starting local Kubernetes cluster..."
    minikube start --driver=docker
    @echo "✅ Cluster is up!"

# [LOCAL] Stop Minikube
stop:
    @echo "⏸️ Stopping Minikube..."
    minikube stop

# [K8S] Show current active context
ctx:
    @echo "🎯 Current context is set to:"
    @kubectl config current-context 2>/dev/null || echo "❌ No context set! Run 'just up' first."

# [K8S] List all available contexts
contexts:
    @echo "🌐 Available contexts (* = active):"
    @kubectl config get-contexts

# [K8S] Show details of the current context (safe view)
view:
    @echo "📄 Configuration for current context:"
    @kubectl config view --minify

# [K8S] List all pods
ps:
    kubectl get pods -A

# [K8S] Show logs (usage: just logs <pod-name>)
logs pod:
    kubectl logs {{pod}}

# [HELM] Install/upgrade hello-java into namespace "hello"
deploy-hello:
    helm upgrade --install hello-java ./services/hello-java/chart -n hello --create-namespace -f ./services/hello-java/chart/values-minikube.yaml

# [CLEAN] Delete Minikube
clean:
    @echo "⚠️ WARNING: Destroying local cluster..."
    minikube delete