
import Foundation

enum FileAccessManager {

    static func listFiles(in folder: URL) throws -> [URL] {
        let hasAccess = folder.startAccessingSecurityScopedResource()
        defer {
            if hasAccess {
                folder.stopAccessingSecurityScopedResource()
            }
        }

        return try FileManager.default.contentsOfDirectory(
            at: folder,
            includingPropertiesForKeys: [
                .fileSizeKey,
                .isDirectoryKey,
                .contentModificationDateKey
            ],
            options: [.skipsHiddenFiles]
        )
    }

    static func createBackup(
        from source: URL
    ) throws -> URL {
        let hasAccess = source.startAccessingSecurityScopedResource()
        defer {
            if hasAccess {
                source.stopAccessingSecurityScopedResource()
            }
        }

        let manager = FileManager.default
        let documents = manager.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0]

        let backupFolder = documents.appendingPathComponent(
            "GrockBackups",
            isDirectory: true
        )

        try manager.createDirectory(
            at: backupFolder,
            withIntermediateDirectories: true
        )

        let fileName = source.lastPathComponent
        let destination = backupFolder.appendingPathComponent(fileName)

        var finalURL = destination

        if manager.fileExists(atPath: finalURL.path) {
            let name = source.deletingPathExtension().lastPathComponent
            let ext = source.pathExtension
            let uniqueName = "\(name)_\(Int(Date().timeIntervalSince1970)).\(ext)"
            finalURL = backupFolder.appendingPathComponent(uniqueName)
        }

        try manager.copyItem(at: source, to: finalURL)
        return finalURL
    }

    static func backupDirectory() -> URL {
        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0].appendingPathComponent(
            "GrockBackups",
            isDirectory: true
        )
    }
}
