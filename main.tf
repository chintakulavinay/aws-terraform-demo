resource "local_file" "test" {
  filename = "jenkins.txt"
  content  = "Created by Jenkins and Terraform"
}