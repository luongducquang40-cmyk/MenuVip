
import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var hapticsEnabled = true

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("CONFIGURATION")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(3)
                        .foregroundColor(AppTheme.gold)

                    Text("Settings")
                        .font(.system(size: 27, weight: .black))
                        .foregroundColor(AppTheme.text)

                    Text("Tùy chỉnh GROCK × DUCQUANG.")
                        .font(.system(size: 12))
                        .foregroundColor(AppTheme.secondaryText)
                }

                VStack(spacing: 0) {
                    settingRow(
                        icon: "bell.fill",
                        title: "Notifications",
                        subtitle: "Thông báo trạng thái",
                        isOn: $notificationsEnabled
                    )

                    Divider().overlay(AppTheme.secondaryText.opacity(0.15))

                    settingRow(
                        icon: "iphone.radiowaves.left.and.right",
                        title: "Haptic Feedback",
                        subtitle: "Phản hồi rung",
                        isOn: $hapticsEnabled
                    )
                }
                .padding(.horizontal, 15)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 17))

                VStack(alignment: .leading, spacing: 14) {
                    Text("ABOUT APPLICATION")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    infoRow("Application", "GROCK × DUCQUANG")
                    infoRow("Version", "0.1.0")
                    infoRow("Build", "Development")
                    infoRow("Platform", "iOS")
                }
                .padding(17)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 17))

                HStack {
                    Spacer()
                    Text("GROCK × DUCQUANG")
                        .font(.system(size: 12, weight: .black))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)
                    Spacer()
                }
                .padding(.top, 10)
            }
            .padding(20)
        }
    }

    private func settingRow(
        icon: String,
        title: String,
        subtitle: String,
        isOn: Binding<Bool>
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(AppTheme.gold)
                .frame(width: 25)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(AppTheme.text)

                Text(subtitle)
                    .font(.system(size: 10))
                    .foregroundColor(AppTheme.secondaryText)
            }

            Spacer()

            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(AppTheme.gold)
        }
        .padding(.vertical, 14)
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(AppTheme.secondaryText)

            Spacer()

            Text(value)
                .foregroundColor(AppTheme.text)
                .fontWeight(.semibold)
        }
        .font(.system(size: 11))
    }
}
