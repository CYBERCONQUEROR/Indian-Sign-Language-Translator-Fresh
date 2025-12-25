#!/bin/bash

# GitHub CLI Installation Script for Pop!_OS/Ubuntu/Debian

echo "🚀 Installing GitHub CLI (gh)..."

# Step 1: Add GitHub CLI repository keyring
echo "📦 Adding GitHub CLI repository keyring..."
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg

# Step 2: Add GitHub CLI repository
echo "📝 Adding GitHub CLI repository to sources..."
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# Step 3: Update package list
echo "🔄 Updating package list..."
sudo apt update

# Step 4: Install GitHub CLI
echo "⬇️  Installing GitHub CLI..."
sudo apt install gh -y

# Step 5: Verify installation
echo ""
echo "✅ Installation complete! Verifying..."
gh --version

echo ""
echo "🔐 Next step: Authenticate with GitHub by running:"
echo "   gh auth login"
echo ""
echo "Then you can create the repository with:"
echo "   gh repo create Indian-Sign-Language-Translator --public --description 'Empowering communication for millions through AI-powered Indian Sign Language (ISL) recognition' --source=. --remote=new-origin --push"

