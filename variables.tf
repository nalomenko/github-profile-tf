variable "github_token" {
  type        = string
  description = "GitHub personal access token"
  sensitive   = true
}

variable "github_username" {
  type        = string
  description = "GitHub username or organization name"
}

variable "name" {
  type        = string
  description = "Name"
}

variable "commit_author" {
  type        = string
  description = "Commit author"
}

variable "email" {
  type        = string
  description = "Email"
}

variable "competencies" {
  type        = list(string)
  description = "Core Competencies"
}

