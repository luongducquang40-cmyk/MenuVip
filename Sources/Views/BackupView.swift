
import SwiftUI

struct BackupView: View {
    @State private var backups: [String] = []
    @State private var message = "Chưa có bản sao lưu."

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("BACKUP CENTER")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(3)
                        .foregroundColor(AppTheme.gold)

                    Text("Backup & Restore")
                        .font(.system(size: 27, weight: .black))
                        .foregroundColor(AppTheme.text)

                    Text("Quản lý bản sao lưu trong ứng dụng.")
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.secondaryText)
                }

                HStack(spacing: 12) {
                    Image(systemName: "externaldrive.fill")
                        .font(.system(size: 25))
                        .foregroundStyle(AppTheme.gradient)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("LOCAL BACKUPS")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(AppTheme.gold)

                        Text("\(backups.count) bản sao lưu")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(AppTheme.text)
                    }

                    Spacer()
                }
                .padding(18)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 17))

                VStack(alignment: .leading, spacing: 12) {
                    Text("BACKUP HISTORY")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    if backups.isEmpty {
                        Image(systemName: "archivebox")
                            .font(.system(size: 30))
                            .foregroundColor(AppTheme.secondaryText)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 20)

                        Text(message)
                            .font(.system(size: 12))
                            .foregroundColor(AppTheme.secondaryText)
                            .frame(maxWidth: .infinity)
                            .padding(.bottom, 20)
                    } else {
                        ForEach(backups, id: \.self) { backup in
                            HStack {
                                Image(systemName: "doc.zipper")
                                    .foregroundColor(AppTheme.gold)

                                Text(backup)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(AppTheme.text)

                                Spacer()
                            }
                            .padding(12)
                            .background(AppTheme.surfaceLight)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                }
                .padding(17)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 17))

                Text("Bản sao lưu chỉ được ghi nhận tại đây khi được tạo bởi chức năng sao lưu thực tế.")
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.secondaryText)
            }
            .padding(20)
        }
    }
}
