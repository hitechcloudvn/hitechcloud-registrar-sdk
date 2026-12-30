<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Registrar: API nhà đăng ký cho đại lý: tìm, đăng ký, chuyển và gia hạn tên miền bằng code"></p>

# SDK HiTechCloud Registrar

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho HiTechCloud Registrar API dành cho đại lý và đối tác tên miền: giá, đơn hàng, liên hệ, DNS, DNSSEC và hàng đợi sự kiện. Bạn cần khoá API, cấp qua ticket hỗ trợ kèm phạm vi quyền và danh sách IP. Tên miền .vn còn cần hồ sơ chủ thể.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-registrar-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-registrar-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Các chức năng nhà đăng ký: Kiểm tra và báo giá; Đơn hàng; Quản lý tên miền; DNS và DNSSEC; Cho cả máy chủ và di động; Thử lại có kiểm soát"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Kiểm tra → Báo giá → Đăng ký → Theo dõi"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://epp.hitechcloud.vn/v1` |
| Xác thực | Bearer token: `hcr_<key_id>.<secret>` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/ten-mien> |
| Sản phẩm | [/ten-mien](https://hitechcloud.vn/ten-mien), [/tra-cuu-vong-doi-ten-mien-whois-ten-mien](https://hitechcloud.vn/tra-cuu-vong-doi-ten-mien-whois-ten-mien), [/bang-gia-dang-ky-ten-mien](https://hitechcloud.vn/bang-gia-dang-ky-ten-mien), [/bang-gia-ten-mien-quoc-te](https://hitechcloud.vn/bang-gia-ten-mien-quoc-te), [/bang-gia-ten-mien-vn](https://hitechcloud.vn/bang-gia-ten-mien-vn) |
| Package Laravel | [hitechcloudvn/hitechcloud-registrar-laravel](https://github.com/hitechcloudvn/hitechcloud-registrar-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/releases/download/v0.2.0/hitechcloud-registrar-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-registrar @ git+https://github.com/hitechcloudvn/hitechcloud-registrar-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-registrar-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/registrar-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/registrar-sdk)) |
| Java 17+ | tải `hitechcloud-registrar-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-registrar:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Registrar.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Registrar` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-registrar", git: "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-registrar` ([crates.io](https://crates.io/crates/hitechcloud-registrar)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-registrar-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk.git", from: "0.2.0")`, product `HiTechCloudRegistrar` |
| Dart 3.3+ / Flutter | `hitechcloud_registrar: {git: {url: https://github.com/hitechcloudvn/hitechcloud-registrar-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_registrar` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Registrar } from "hitechcloud-registrar";

const client = new Registrar({ apiKey: process.env.HITECHCLOUD_REGISTRAR_KEY });
const result = await client.system.health();
```

**Python**

```python
from hitechcloud_registrar import Registrar

client = Registrar()  # đọc HITECHCLOUD_REGISTRAR_* từ biến môi trường
result = client.system.health()
```

**Go**

```go
client, err := registrar.NewClient(registrar.Options{}) // đọc HITECHCLOUD_REGISTRAR_*
result, err := client.System.Health(ctx)
```

**Kotlin**

```kotlin
val client = Registrar() // đọc HITECHCLOUD_REGISTRAR_*
val result = client.system.health() // suspend
```

**Swift**

```swift
let client = try Registrar() // đọc HITECHCLOUD_REGISTRAR_*
let result = try await client.system.health()
```

**Dart / Flutter**

```dart
final client = Registrar(); // đọc HITECHCLOUD_REGISTRAR_*
final result = await client.system.health();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_REGISTRAR_URL` | URL gốc (mặc định `https://epp.hitechcloud.vn/v1`) |
| `HITECHCLOUD_REGISTRAR_KEY` | Khoá API: `hcr_<key_id>.<secret>` |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Mỗi khoá có phạm vi quyền (`domains:read`, `domains:write`, `orders`…) và danh sách IP dạng CIDR; gọi từ IP khác trả `403`. Khoá do HiTechCloud cấp theo yêu cầu qua ticket hỗ trợ. Thao tác tốn tiền cần quyền `orders`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `system` | GET | `/health` | Kiểm tra tình trạng dịch vụ (không cần khoá). |
| `system` | GET | `/whoami` | Danh tính, scope và phạm vi khách của khoá đang gọi. |
| `catalog` | GET | `/tlds` | Danh sách TLD đang bán kèm giá bán VND theo số năm và quy tắc. |
| `catalog` | POST | `/check` | Kiểm tra còn trống 1–50 tên miền (domains[] hoặc sld + tlds[]); trả về mảng. |
| `catalog` | POST | `/quote` | Báo giá trực tuyến (chỉ đọc) cho một thao tác và các số năm. |
| `catalog` | GET | `/whois/{domain}` | Tra WHOIS/RDAP, dữ liệu cá nhân đã che. |
| `locations` | GET | `/locations/states` | Danh sách tỉnh/thành (đơn vị hành chính v2) cho hồ sơ chủ thể .vn. |
| `locations` | GET | `/locations/wards` | Danh sách phường/xã của một tỉnh (đơn vị hành chính v2). |
| `domains` | GET | `/domains` | Danh sách tên miền khoá được xem, có lọc, sắp xếp, phân trang. |
| `domains` | GET | `/domains/{name}` | Chi tiết tên miền. |
| `domains` | POST | `/domains/{name}/sync` | Đồng bộ lại dữ liệu tên miền từ nhà cung cấp/registry. |
| `domains` | GET | `/domains/{name}/history` | Lịch sử thao tác và nhật ký của tên miền. |
| `domains` | GET | `/domains/{name}/vn-dossier` | Trạng thái hồ sơ chủ thể VNNIC (.vn): tờ khai, eKYC, liên kết ký/eKYC, hạn nộp. |
| `orders` | POST | `/domains/register` | Đăng ký tên miền (có phí). Cần scope orders và Idempotency-Key. 200 = xong, 202 = đang xử lý. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `orders` | POST | `/domains/transfer` | Chuyển tên miền về (có phí). Cần scope orders và Idempotency-Key. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `orders` | POST | `/domains/{name}/renew` | Gia hạn tên miền (có phí). Cần scope orders và Idempotency-Key; tổng thời hạn tối đa 10 năm. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `orders` | POST | `/domains/{name}/restore` | Chuộc tên miền đang redemption (có phí, RGP). Cần scope orders và Idempotency-Key. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `lifecycle` | POST | `/domains/{name}/delete` | Yêu cầu xoá tên miền (scope orders). 202 nếu chờ xử lý thủ công. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `lifecycle` | GET | `/domains/{name}/transfer` | Trạng thái yêu cầu chuyển (transfer query). |
| `lifecycle` | POST | `/domains/{name}/transfer/{action}` | Chấp thuận/từ chối/huỷ chuyển; action = approve\|reject\|cancel. Từ chối cần mã lý do ICANN. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `lifecycle` | GET | `/domains/{name}/statuses` | Cờ trạng thái EPP hiện tại, tách client* /server*. |
| `lifecycle` | PUT | `/domains/{name}/statuses` | Thêm/bỏ cờ client* (clientHold, clientUpdateProhibited, clientDeleteProhibited, clientRenewProhibited, clientTransferProhibited). |
| `lifecycle` | POST | `/domains/{name}/restore-report` | Gửi RGP restore report (RFC 3915) sau yêu cầu chuộc (scope orders). |
| `manage` | GET | `/domains/{name}/nameservers` | Xem nameserver. |
| `manage` | PUT | `/domains/{name}/nameservers` | Thay nameserver; NS thuộc chính tên miền ghi host=IP[,IP] để tạo glue. |
| `manage` | GET | `/domains/{name}/contacts` | Xem contact của tên miền (dữ liệu cá nhân đã che). |
| `manage` | PUT | `/domains/{name}/contacts` | Cập nhật contact (đổi chủ thể: khoá chuyển 60 ngày trừ khi opt-out; đổi email phải xác minh lại). |
| `manage` | GET | `/domains/{name}/epp-code` | Lấy mã EPP (một số nhà cung cấp chỉ gửi email chủ thể). Cần quyền ghi. |
| `manage` | POST | `/domains/{name}/epp-code/send` | Gửi mã EPP thẳng tới email chủ thể (không trả mã). |
| `manage` | POST | `/domains/{name}/verification/resend` | Gửi lại thư xác minh chủ thể (tối đa 1 lần/10 phút). |
| `manage` | GET | `/domains/{name}/lock` | Xem trạng thái khoá chuyển. |
| `manage` | PUT | `/domains/{name}/lock` | Đặt khoá chuyển. |
| `manage` | PUT | `/domains/{name}/privacy` | Bật/tắt ẩn thông tin WHOIS. |
| `manage` | PUT | `/domains/{name}/autorenew` | Bật/tắt tự gia hạn. |
| `dns` | GET | `/domains/{name}/dns` | Bản ghi DNS lưu tại nhà cung cấp. |
| `dns` | PUT | `/domains/{name}/dns` | Thay toàn bộ bản ghi DNS tại nhà cung cấp. Body là mảng JSON bản ghi. |
| `dns` | GET | `/domains/{name}/hosts` | Danh sách host (child NS/glue). |
| `dns` | POST | `/domains/{name}/hosts` | Tạo host kèm IP. |
| `dns` | POST | `/domains/{name}/hosts/{host}` | Thay toàn bộ IP của host (upsert). |
| `dns` | DELETE | `/domains/{name}/hosts/{host}` | Xoá host. |
| `dns` | GET | `/domains/{name}/dnssec` | Xem bản ghi DS. |
| `dns` | PUT | `/domains/{name}/dnssec` | Thay bản ghi DS (mảng rỗng = tắt DNSSEC). Body là mảng JSON. |
| `dns` | GET | `/domains/{name}/dnssec/keys` | Xem DNSSEC dạng DNSKEY. |
| `dns` | PUT | `/domains/{name}/dnssec/keys` | Gửi DNSKEY; máy chủ tự tính DS (SHA-256) và thay DS tại registry. Body là mảng JSON. |
| `contacts` | GET | `/contacts` | Danh sách đối tượng contact độc lập (EPP contact). |
| `contacts` | POST | `/contacts` | Tạo contact; số giấy tờ/ngày sinh .vn được mã hoá. |
| `contacts` | GET | `/contacts/{id}` | Xem contact (số giấy tờ đã che). |
| `contacts` | PUT | `/contacts/{id}` | Cập nhật contact (body Contact đầy đủ). |
| `contacts` | DELETE | `/contacts/{id}` | Xoá mềm contact; từ chối nếu đang gắn tên miền. |
| `poll` | GET | `/poll` | Tin sự kiện chưa ack, cũ nhất trước (EPP poll req). epp_result 1300 = hết, 1301 = còn. |
| `poll` | POST | `/poll/{id}/ack` | Xác nhận đã đọc tin poll. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Webhook

HiTechCloud Registrar ký mỗi lần gửi trong header `X-Registrar-Signature` (timestamp ở `X-Registrar-Timestamp`). Hãy xác minh trên **thân thô** trước khi parse; mọi SDK có hàm `verifyWebhook` / `verify_webhook` / `VerifyWebhook` và hàm trả boolean (so sánh thời gian hằng, dung sai timestamp 300 giây).

Sự kiện: `domain.register`, `domain.transfer`, `domain.renew`, `domain.restore`, `domain.status_changed`, `domain.delete_requested`, `domain.delete`, `domain.nameservers`, `domain.contacts`, `domain.lock`, `domain.privacy`, `domain.dns`, `domain.dnssec`, `domain.host.upsert`, `domain.host.delete`, `domain.statuses`, `domain.transfer_approve`, `domain.transfer_reject`, `domain.transfer_cancel`, `domain.epp_code`, `domain.epp_code_send`, `domain.restore_report`, `operation.succeeded`.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error":{"code":"<code>","reason":"<reason|null>","message":"…","provider_code":null,"retryable":false}}`.

## Giới hạn

API chuyển tiếp giới hạn của registry; /check tối đa 50 tên/lần (cấu hình check.max_batch). RDAP: 60 lượt/phút/IP.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
