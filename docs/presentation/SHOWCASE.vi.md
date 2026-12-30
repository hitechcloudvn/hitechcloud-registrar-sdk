<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Registrar"></p>

# Showcase: SDK HiTechCloud Registrar

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

API nhà đăng ký cho đại lý: tìm, đăng ký, chuyển và gia hạn tên miền bằng code.

Tải về: [PowerPoint](hitechcloud-registrar-sdk-vi.pptx) · [PDF](hitechcloud-registrar-sdk-vi.pdf)

## Bán tên miền không lo đặt trùng

| Trước đây | Với dự án này |
| --- | --- |
| Thử lại sau khi hết giờ có thể đăng ký hai lần | Đơn hàng bắt buộc có Idempotency-Key nên thử lại an toàn |
| Theo dõi chuyển tên miền bằng cách tải lại trang | Webhook có ký hoặc hàng đợi poll báo từng thay đổi |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Các chức năng nhà đăng ký

<img src="images/features-vi.png" alt="Kiểm tra và báo giá; Đơn hàng; Quản lý tên miền; DNS và DNSSEC; Cho cả máy chủ và di động; Thử lại có kiểm soát">

## Đăng ký tên miền cho khách

<img src="images/flow-vi.png" alt="Kiểm tra → Báo giá → Đăng ký → Theo dõi">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 51 endpoint |
| Nhóm endpoint: 10 | system, catalog, locations, domains, orders và các nhóm khác |
| Hàm kiểm chữ ký webhook | Kiểm chữ ký webhook trên thân thô, có ở mọi ngôn ngữ |
| hitechcloud-registrar-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Xin khoá API qua ticket hỗ trợ và gửi kèm IP máy chủ
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/registrar-sdk
cargo add hitechcloud-registrar

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-registrar-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_REGISTRAR_KEY=...
```

## Nên biết trước

- **Đơn hàng bị trừ tiền.** Đăng ký, chuyển, gia hạn, khôi phục trừ vào số dư đại lý
- **.vn cần hồ sơ.** Phải có hồ sơ chủ thể theo quy định VNNIC trước khi tên miền hoạt động
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-registrar-sdk-vi.pdf)
