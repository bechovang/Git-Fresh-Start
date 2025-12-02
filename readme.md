# 🔄 Git Fresh Start

**Windows batch script để xóa toàn bộ lịch sử Git và bắt đầu lại từ đầu**

[![Platform](https://img.shields.io/badge/platform-Windows-blue.svg)](https://www.microsoft.com/windows)
[![Git](https://img.shields.io/badge/git-required-orange.svg)](https://git-scm.com/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

---

## 📖 Giới thiệu

**Git Fresh Start** là một script Windows tự động hóa quá trình xóa sạch lịch sử Git và tạo repository mới từ trạng thái code hiện tại. Hữu ích khi bạn muốn:

- 🗑️ Xóa bỏ các commit nhạy cảm (passwords, API keys)
- 🧹 Làm sạch lịch sử commit lộn xộn
- 🆕 Bắt đầu lại với một commit duy nhất
- 🚀 Reset repository về trạng thái ban đầu

---

## ⚠️ Cảnh báo

> **QUAN TRỌNG:** Script này sẽ **XÓA VĨNH VIỄN** toàn bộ lịch sử Git của bạn!
> 
> - ❌ Không thể hoàn tác
> - ❌ Tất cả commit cũ sẽ bị mất
> - ❌ Tất cả branch cũ sẽ bị xóa
> - ✅ Chỉ giữ lại code hiện tại

---

## 🎯 Tính năng

- ✅ Tự động backup branch trước khi xóa (tùy chọn)
- ✅ Kiểm tra và xác nhận nhiều lần trước khi thực thi
- ✅ Tự động phát hiện remote URL
- ✅ Giao diện console đẹp mắt với màu sắc
- ✅ Xử lý lỗi chi tiết
- ✅ Hỗ trợ Unicode (tiếng Việt)
- ✅ Force push tự động lên GitHub

---

## 📋 Yêu cầu

- Windows 7/8/10/11
- [Git](https://git-scm.com/download/win) đã được cài đặt
- Quyền truy cập vào GitHub repository

---

## 🚀 Cách sử dụng

### Bước 1: Tải script

Tạo file `git_fresh_start.bat` với nội dung từ script trên.

### Bước 2: Chạy script

```batch
# Mở Command Prompt trong thư mục dự án
cd đường\dẫn\đến\project

# Chạy script
git_fresh_start.bat
```

### Bước 3: Làm theo hướng dẫn

Script sẽ hỏi bạn:
1. ❓ Xác nhận có muốn tiếp tục không
2. ❓ Có muốn tạo backup không
3. ❓ GitHub repository URL (nếu chưa có)
4. ❓ Xác nhận lần cuối trước khi push

---

## 📸 Demo

```
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║        GIT FRESH START - Reset & Clean History            ║
║                  Version 1.0                               ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝

⚠️  CẢNH BÁO: Script này sẽ XÓA VĨNH VIỄN toàn bộ lịch sử Git!

📋 Script sẽ thực hiện:
   [1] Xóa thư mục .git
   [2] Khởi tạo Git repository mới
   [3] Add tất cả files hiện tại
   [4] Tạo commit đầu tiên
   [5] Đổi tên branch thành 'main'
   [6] Cấu hình remote origin
   [7] Force push lên GitHub

════════════════════════════════════════════════════════════

🔴 Bạn có CHẮC CHẮN muốn tiếp tục? (yes/no):
```

---

## 🔧 Các bước thực hiện

Script thực hiện 7 bước:

| Bước | Hành động | Lệnh Git tương đương |
|------|-----------|---------------------|
| 1 | 💾 Tạo backup (tùy chọn) | `git branch backup-YYYYMMDD` |
| 2 | 🗑️ Xóa .git cũ | `rmdir /s /q .git` |
| 3 | 🆕 Khởi tạo repo mới | `git init` |
| 4 | 📦 Add files | `git add .` |
| 5 | 💾 Commit | `git commit -m "Initial commit"` |
| 6 | 🔄 Đổi tên branch | `git branch -M main` |
| 7 | 🔗 Cấu hình remote | `git remote add origin URL` |
| 8 | 🚀 Force push | `git push -u origin main --force` |

---

## 💡 Troubleshooting

### ❌ "Không thể xóa .git"
**Nguyên nhân:** Git GUI hoặc IDE đang mở thư mục

**Giải pháp:**
```batch
# Đóng tất cả:
- Git GUI
- GitHub Desktop
- GitKraken
- VS Code
- Explorer đang mở thư mục đó
```

### ❌ "Lỗi khi push"
**Nguyên nhân:** Chưa đăng nhập GitHub hoặc không có quyền

**Giải pháp:**
```batch
# Cấu hình Git credential
git config --global credential.helper wincred

# Hoặc dùng Personal Access Token
# Settings → Developer settings → Personal access tokens
```

### ❌ "remote origin already exists"
**Giải pháp:** Script sẽ tự động xóa và thêm lại

---

## 🔐 Bảo mật

Script này **KHÔNG:**
- ❌ Lưu password
- ❌ Gửi dữ liệu đi đâu
- ❌ Chứa malware
- ❌ Kết nối internet (trừ git push)

Script chỉ thực hiện các lệnh Git cục bộ trên máy bạn.

---

## 📝 Lưu ý

### ✅ Nên làm
- ✅ Backup toàn bộ project trước
- ✅ Kiểm tra kỹ trước khi xác nhận
- ✅ Thông báo team nếu làm việc nhóm
- ✅ Commit/push các thay đổi quan trọng trước

### ❌ Không nên
- ❌ Chạy script mà không hiểu nó làm gì
- ❌ Dùng trên repo production quan trọng
- ❌ Quên backup
- ❌ Chạy khi team đang làm việc

---

## 🤝 Đóng góp

Mọi đóng góp đều được chào đón! Hãy:
1. Fork repo này
2. Tạo branch mới (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Tạo Pull Request

---

## 📜 License

Distributed under the MIT License. See `LICENSE` for more information.

---

## 👨‍💻 Tác giả

Made with ❤️ by **[Your Name]**

- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

---

## 🌟 Showcase

Nếu script này hữu ích, hãy cho một ⭐ trên GitHub!

---

## 📚 Tài liệu tham khảo

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [Pro Git Book](https://git-scm.com/book/en/v2)

---

## ❓ FAQ

**Q: Script có xóa files code không?**  
A: KHÔNG. Script chỉ xóa lịch sử Git, giữ nguyên tất cả files code.

**Q: Có thể khôi phục lại không?**  
A: KHÔNG, trừ khi bạn đã tạo backup branch.

**Q: Script có hoạt động trên Mac/Linux không?**  
A: KHÔNG. Đây là script Windows (.bat). Dùng shell script cho Mac/Linux.

**Q: Tại sao không dùng `git reset --hard`?**  
A: `git reset` không xóa hoàn toàn lịch sử, chỉ di chuyển HEAD. Script này xóa toàn bộ .git để bắt đầu mới 100%.

---

<div align="center">

**[⬆ Về đầu trang](#-git-fresh-start)**

</div>