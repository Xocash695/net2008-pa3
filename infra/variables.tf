variable "report_port" {
  type        = number
  description = "The port that the report will be available on"
  default     = 8800
}
variable "student_id_last4" {
  type        = string
  description = "The last 4 digits of the student id"
}
