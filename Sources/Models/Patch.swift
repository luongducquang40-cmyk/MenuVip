
import Foundation

struct Patch: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let files: [PatchFile]
    var isEnabled: Bool = false

    var fileCount: Int {
        files.count
    }
}

struct PatchFile: Identifiable, Codable, Hashable {
    var id: String { path }
    let path: String
    let fileName: String
    let size: Int64
}

enum PatchStatus: String {
    case ready = "Sẵn sàng"
    case checking = "Đang kiểm tra"
    case applied = "Đã áp dụng"
    case unavailable = "Chưa đủ quyền"
    case failed = "Thất bại"
}
