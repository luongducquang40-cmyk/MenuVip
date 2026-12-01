
import SwiftUI
import UniformTypeIdentifiers

struct FilesView: View {
    @State private var selectedURL: URL?
    @State private var showImporter = false
    @State private var message = "Chưa chọn thư mục"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("FILE EXPLORER")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(3)
                        .foregroundColor(AppTheme.gold)

                    Text("File Manager")
                        .font(.system(size: 27, weight: .black))
                        .foregroundColor(AppTheme.text)

                    Text("Quản lý thư mục được iOS cấp quyền.")
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.secondaryText)
                }

                Button {
                    showImporter = true
                } label: {
                    HStack {
                        Image(systemName: "folder.badge.plus")
                        Text("CHỌN THƯ MỤC")
                        Spacer()
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(AppTheme.gold)
                    .padding(17)
                    .background(AppTheme.surface)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 12) {
                    Text("ACCESS INFORMATION")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    Text(message)
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.secondaryText)

                    if let url = selectedURL {
                        Text(url.lastPathComponent)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(AppTheme.text)

                        Button("MỞ THƯ MỤC") {
                            message = "Đã chọn: \(url.lastPathComponent)"
                        }
                        .foregroundColor(AppTheme.gold)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(17)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 16))

                Text("Lưu ý: Chọn thư mục không đồng nghĩa với quyền truy cập dữ liệu riêng của Free Fire.")
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.secondaryText)
                    .padding(.horizontal, 3)
            }
            .padding(20)
        }
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.folder],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                selectedURL = urls.first
                message = "Đã chọn thư mục. Quyền truy cập sẽ được kiểm tra khi thao tác."
            case .failure(let error):
                message = "Lỗi: \(error.localizedDescription)"
            }
        }
    }
}
