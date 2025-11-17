terraform {
    required_version = ">= 1.1"

    required_providers {
      github = {
        source  = "integrations/github"
        version = "6.7.5"
      }
      vault = {
          source  = "hashicorp/vault"
          version = "~> 3.0"
      }
    }
}

provider "vault" {
    #no required creds (existed in environment)
}

data "vault_kv_secret_v2" "github" {
    mount = "secret"
    name  = "github"
}

provider "github" {
  token = data.vault_kv_secret_v2.github.data["token"]
  owner = var.github_username
}

resource "github_repository" "profile" {
    name        = var.github_username
    description = "A personal GitHub profile repository containing general information and resources"
    visibility  = "public"

    auto_init          = true
    has_issues         = false
    has_wiki           = false
    has_projects       = false
    has_downloads      = false
}

resource "github_repository_file" "readme" {
    repository          = github_repository.profile.name
    branch              = "main"
    file                = "README.md"
    content             = templatefile("${path.module}/tpl/README.md.tpl", {
      name              = var.name
      github_username   = var.github_username
      competencies      = var.competencies
    })
    commit_message      = "Update profile README via Terraform"
    commit_author       = var.commit_author
    commit_email        = var.email
    overwrite_on_create = true
  }