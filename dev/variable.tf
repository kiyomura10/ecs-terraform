//命名規則 <環境名>_<リソース名>_<識別子>  例)dev-vpc-01


variable "env" {
  type    = string 
  default = "dev"
}
