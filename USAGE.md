# 🚀 LeetCode Solutions Workspace - Hướng Dẫn Sử Dụng Chi Tiết

## 📋 Các Script Tiện Ích

### 1. `./scripts/setup.sh`
#### Mục Đích
Cài đặt toàn bộ dependencies cho tất cả các ngôn ngữ.

#### Cách Sử Dụng
```bash
# Cài đặt tất cả dependencies
./scripts/setup.sh
```

#### Chi Tiết
- Cài đặt npm packages cho TypeScript
- Cài đặt Python requirements
- Compile Java project
- Chuẩn bị môi trường cho Rust, Go

### 2. `./scripts/new-problem.sh`
#### Mục Đích
Tạo nhanh template cho một bài LeetCode mới.

#### Cú Pháp
```bash
./scripts/new-problem.sh <số_bài> <ngôn_ngữ>
```

#### Ví Dụ
```bash
# Tạo bài Two Sum bằng TypeScript
./scripts/new-problem.sh 1 typescript

# Tạo bài Three Sum bằng Python
./scripts/new-problem.sh 15 python
```

#### Tính Năng
- Tự động xác định độ khó (easy/medium/hard)
- Tạo cấu trúc thư mục chuẩn
- Sinh template solution và test

### 3. `./scripts/test.sh`
#### Mục Đích
Chạy test cho một bài cụ thể.

#### Cú Pháp
```bash
./scripts/test.sh <số_bài> <ngôn_ngữ>
```

#### Ví Dụ
```bash
# Test bài Two Sum bằng TypeScript
./scripts/test.sh 1 typescript

# Test bài Three Sum bằng Python
./scripts/test.sh 15 python
```

#### Chi Tiết
- Tự động tìm thư mục của bài
- Chạy test framework phù hợp với từng ngôn ngữ
- Hiển thị kết quả chi tiết

### 4. `./scripts/test-all.sh`
#### Mục Đích
Chạy tất cả tests cho một ngôn ngữ.

#### Cú Pháp
```bash
./scripts/test-all.sh <ngôn_ngữ>
```

#### Ví Dụ
```bash
# Test tất cả bài TypeScript
./scripts/test-all.sh typescript

# Test tất cả bài Python
./scripts/test-all.sh python
```

#### Tính Năng
- Chạy toàn bộ test cases
- Báo cáo tổng quan kết quả

### 5. `./scripts/run.sh`
#### Mục Đích
Chạy solution của một bài cụ thể.

#### Cú Pháp
```bash
./scripts/run.sh <số_bài> <ngôn_ngữ>
```

#### Ví Dụ
```bash
# Chạy solution Two Sum bằng TypeScript
./scripts/run.sh 1 typescript

# Chạy solution Three Sum bằng Python
./scripts/run.sh 15 python
```

#### Chi Tiết
- Tự động tìm file solution
- Chạy code với runtime phù hợp từng ngôn ngữ

## 🔍 Quy Trình Làm Việc Đầy Đủ

### Bước 1: Cài Đặt Môi Trường
```bash
./scripts/setup.sh
```

### Bước 2: Tạo Bài Mới
```bash
# Tạo bài mới
./scripts/new-problem.sh 15 typescript
```

### Bước 3: Code Solution
- Mở file solution vừa tạo
- Implement giải thuật
- Thêm comments giải thích

### Bước 4: Chạy Test
```bash
# Test bài cụ thể
./scripts/test.sh 15 typescript

# Hoặc test toàn bộ
./scripts/test-all.sh typescript
```

### Bước 5: Chạy Solution
```bash
./scripts/run.sh 15 typescript
```

## 💡 Gợi Ý Bổ Sung

- Luôn viết test cases đầy đủ
- Thêm comments về độ phức tạp
- Tuân theo convention của từng ngôn ngữ
- Sử dụng scripts để tăng tốc độ làm việc

## 🚧 Lưu Ý
- Đảm bảo đã cài đặt đầy đủ dependencies
- Kiểm tra phiên bản runtime của từng ngôn ngữ
- Các scripts hoạt động tốt nhất trên Linux/macOS

## 🆘 Troubleshooting
- Nếu gặp lỗi permission: `chmod +x scripts/*.sh`
- Kiểm tra đường dẫn hiện tại
- Đảm bảo đã cài đặt đầy đủ môi trường phát triển

Chúc bạn code LeetCode vui vẻ! 💻🚀