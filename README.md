# TerraformInfra

Terraform으로 AWS에 3티어 웹 서비스(Spring PetClinic) 인프라를 구성하고, Ansible로 서버를 설정한 저장소입니다.

- 기술: Terraform, AWS(VPC, EC2, ALB, NLB, Auto Scaling, RDS MySQL), Ansible

## 구성

```
인터넷 ─▶ ALB ─▶ Web(Apache) ASG ─▶ 내부 NLB ─▶ WAS(Tomcat) ASG ─▶ RDS MySQL
                                                          ▲
관리자 ─▶ Bastion (SSH, admin_cidr만 허용) ───────────────┘
```

- VPC 10.0.0.0/16, 가용 영역 2개(a, c)에 public / private / DB 서브넷 분리
- private 서브넷은 NAT Gateway로 외부 통신
- Web, WAS 인스턴스로 AMI를 만들어 Auto Scaling 그룹 구성 (최소 2, 최대 8)
- 보안 그룹은 계층별로 앞 단계에서 오는 트래픽만 허용 (ALB → Web, Bastion → SSH, WAS → DB)
- Ansible: Web에 Apache 리버스 프록시, WAS에 Tomcat 9 설치와 PetClinic 배포

## 디렉터리

| 경로 | 내용 |
|---|---|
| `01_module` | VPC, 서브넷, 보안 그룹, EC2, 로드밸런서, Auto Scaling, RDS 모듈 |
| `03_production` | 모듈을 호출하는 실행 환경 |
| `Ansible` | Web, WAS 설정 플레이북 |

## 실행

```bash
cd 03_production
cp terraform.tfvars.example terraform.tfvars   # admin_cidr, db_password 입력
terraform init
terraform apply

# Bastion에서 실행
ansible-playbook ansible.yaml \
  -e nlb_dns=<nlb_dns_name 출력값> \
  -e db_endpoint=<db_endpoint 출력값> \
  -e tomcat_manager_password=<비밀번호>
```

- 비밀번호와 접속 허용 IP는 코드에 두지 않고 `terraform.tfvars`(git 제외)와 실행 인자로 전달
