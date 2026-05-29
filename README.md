# 🛡️ Captain America Portfolio

> **"I can do this all day."** — Steve Rogers

โปรเจคนี้เป็น Personal Portfolio Website ธีม Captain America ที่ออกแบบมาให้ทันสมัย สวยงาม และ **deploy อัตโนมัติบน AWS** ผ่าน GitHub Actions + Terraform

---

## 📸 ภาพรวมโปรเจค

```
captain-america-portfolio/
├── .github/workflows/
│   └── deploy.yml          # CI/CD Pipeline (Deploy & Destroy)
├── terraform/
│   ├── main.tf             # S3 + CloudFront + OAC
│   ├── variables.tf        # ตัวแปร Terraform
│   ├── outputs.tf          # Output values
│   └── .gitignore          # ไม่ track state files
├── web/
│   ├── index.html          # หน้าเว็บหลัก (Tailwind CSS)
│   ├── styles.css          # Custom CSS + Glassmorphism
│   ├── script.js           # Animations + Interactions
│   └── assets/
│       ├── *.jpg           # รูปภาพสำหรับเว็บไซต์
│       └── download-images.sh  # สคริปต์ดาวน์โหลดรูปจาก Unsplash
└── README.md               # เอกสารนี้
```

---

## 🏗️ สถาปัตยกรรม (Architecture)

```
┌─────────────────┐     ┌──────────────────────┐     ┌─────────────────┐
│   User/Browser  │────▶│  AWS CloudFront CDN  │────▶│   AWS S3 Bucket │
│                 │     │  (PriceClass_100)    │     │   (Private)     │
└─────────────────┘     └──────────────────────┘     └─────────────────┘
                              │                              ▲
                              │  Origin Access Control (OAC) │
                              └──────────────────────────────┘
```

### คุณสมบัติสำคัญ:
- ✅ **S3 Bucket** — Private, ไม่สามารถเข้าถึงตรงได้
- ✅ **CloudFront CDN** — HTTPS, cache, ใช้ PriceClass_100 (ค่าใช้จ่ายต่ำ)
- ✅ **Origin Access Control (OAC)** — วิธีใหม่ล่าสุดของ AWS สำหรับ S3 access
- ✅ **Free Tier Compatible** — ออกแบบให้ใช้งานได้ฟรีหรือค่าใช้จ่ายต่ำมาก
- ✅ **Terraform State** — เก็บใน GitHub Actions Cache (ไม่มีค่าใช้จ่ายเพิ่ม)

---

## 🚀 วิธีตั้งค่าและใช้งาน

### ขั้นตอนที่ 1: ตั้งค่า AWS Secrets ใน GitHub

1. ไปที่ Repository บน GitHub
2. คลิก **Settings** → **Secrets and variables** → **Actions**
3. คลิก **New repository secret** และเพิ่ม 2 secrets:

| Secret Name | คำอธิบาย |
|-------------|----------|
| `AWS_ACCESS_KEY_ID` | AWS Access Key ID ของคุณ |
| `AWS_SECRET_ACCESS_KEY` | AWS Secret Access Key ของคุณ |

> ⚠️ **สำคัญ:** IAM User ต้องมี permissions สำหรับ S3, CloudFront, และ IAM (สำหรับ OAC)

#### IAM Policy ที่แนะนำ:
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:*",
        "cloudfront:*",
        "iam:CreateServiceLinkedRole"
      ],
      "Resource": "*"
    }
  ]
}
```

---

### ขั้นตอนที่ 2: Deploy เว็บไซต์ 🚀

1. ไปที่แท็บ **Actions** ใน GitHub Repository
2. คลิก **"🛡️ Captain America Portfolio - Deploy & Destroy"** ในเมนูด้านซ้าย
3. คลิก **"Run workflow"**
4. เลือก action เป็น **`deploy`**
5. คลิก **"Run workflow"** (ปุ่มสีเขียว)

**สิ่งที่จะเกิดขึ้น:**
- Terraform สร้าง S3 Bucket + CloudFront Distribution
- อัปโหลดไฟล์เว็บทั้งหมดไปยัง S3
- Invalidate CloudFront cache
- แสดง URL เว็บไซต์ใน workflow summary

> 🕐 **หมายเหตุ:** CloudFront ใช้เวลาประมาณ 5-10 นาทีในการ propagate ทั่วโลก

---

### ขั้นตอนที่ 3: ทำลาย Infrastructure (ประหยัดค่าใช้จ่าย) 💥

1. ไปที่แท็บ **Actions** ใน GitHub Repository
2. คลิก **"🛡️ Captain America Portfolio - Deploy & Destroy"**
3. คลิก **"Run workflow"**
4. เลือก action เป็น **`destroy`**
5. คลิก **"Run workflow"** (ปุ่มสีเขียว)

**สิ่งที่จะเกิดขึ้น:**
- Terraform ลบ CloudFront Distribution
- Terraform ลบ S3 Bucket (รวมถึงไฟล์ทั้งหมด)
- Terraform ลบ OAC Policy
- **ไม่มีค่าใช้จ่ายเพิ่มเติมอีกต่อไป** 💰

---

## 🎨 เว็บไซต์ Features

| Section | คำอธิบาย |
|---------|----------|
| 🏠 **Hero** | Typing animation, gradient text, counter stats |
| 👤 **Profile** | Bio ของ Steve Rogers + Career Timeline |
| 🛡️ **Shield Specs** | ข้อมูลเชิงเทคนิคของโล่ Vibranium |
| ⚔️ **Mission Logs** | Cards แสดงสมรภูมิสำคัญ (NYC, Wakanda, Endgame) |

### เทคโนโลยีที่ใช้:
- **Tailwind CSS** (via CDN) — Utility-first CSS
- **Glassmorphism** — เอฟเฟกต์กระจกเบลอ
- **Dark Mode** — ธีมสีเข้มแบบ superhero
- **CSS Animations** — Scroll reveal, parallax, typing effect

---

## 🖼️ รูปภาพ

โปรเจคมาพร้อมกับรูป placeholder หากต้องการเปลี่ยนเป็นรูปจริงจาก Unsplash:

```bash
# รันสคริปต์ดาวน์โหลดรูปภาพ (ต้องมี curl)
chmod +x web/assets/download-images.sh
./web/assets/download-images.sh
```

---

## 💰 ค่าใช้จ่าย (Cost Estimation)

| ทรัพยากร | ค่าใช้จ่าย |
|----------|-----------|
| S3 Storage | ~$0.02/เดือน (ไฟล์น้อยมาก) |
| CloudFront | Free Tier 1TB/เดือน แรก, หลังจากนั้น ~$0.085/GB |
| Terraform State | ฟรี (GitHub Actions Cache) |
| **รวม** | **~$0.00 - $0.05/เดือน** (ภายใต้ Free Tier) |

> 💡 **เคล็ดลับ:** ใช้ `destroy` workflow เมื่อไม่ต้องการเว็บไซต์แล้ว เพื่อลดค่าใช้จ่ายเป็น $0

---

## 🔒 ความปลอดภัย

- S3 Bucket ปิด public access ทั้งหมด
- เข้าถึงได้เฉพาะผ่าน CloudFront + OAC เท่านั้น
- HTTPS บังคับใช้ (redirect HTTP → HTTPS)
- AWS Credentials เก็บใน GitHub Secrets (encrypted)
- ไม่มี Terraform state ใน repository (เก็บใน cache)

---

## 📝 License

MIT License — ใช้งานได้อย่างอิสระ

---

<p align="center">
  <strong>🛡️ Built with ❤️ by Captain America Portfolio Project</strong><br>
  <em>"Whatever it takes."</em>
</p>
