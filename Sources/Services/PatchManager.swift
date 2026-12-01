
import Foundation

enum PatchManager {

    static let projectNames = [
        "Aim Chest",
        "Aim Neck",
        "Aim Body",
        "Aim Drag",
        "Aim Magic",
        "Aim R8",
        "Nhẹ Tâm",
        "Nhẹ + Anten",
        "Neck+Anten"
    ]

    static func validateProject(
        directory: URL
    ) -> (valid: Bool, message: String) {

        let metadata = directory.appendingPathComponent(
            ".3106-project.plist"
        )

        guard FileManager.default.fileExists(
            atPath: metadata.path
        ) else {
            return (false, "Không tìm thấy metadata của patch.")
        }

        guard let data = try? Data(contentsOf: metadata),
              let plist = try? PropertyListSerialization.propertyList(
                from: data,
                options: [],
                format: nil
              ) as? [String: Any] else {
            return (false, "Metadata patch không hợp lệ.")
        }

        guard let name = plist["displayName"] as? String,
              !name.isEmpty else {
            return (false, "Patch thiếu tên dự án.")
        }

        return (true, "Metadata hợp lệ: \(name)")
    }

    static func checkPayload(
        files: [URL]
    ) -> Bool {
        return !files.isEmpty && files.allSatisfy {
            FileManager.default.fileExists(atPath: $0.path)
        }
    }
}
