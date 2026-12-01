
import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: AppTab

    private let cards: [(String, String, String, AppTab)] = [
        ("Patch Center", "Quản lý 9 dự án patch", "slider.horizontal.3", .patches),
        ("File Manager", "Duyệt và quản lý tệp", "folder.fill", .files),
        ("Backup Center", "Sao lưu và khôi phục", "externaldrive.fill", .backup),
        ("Settings", "Cấu hình ứng dụng", "gearshape.fill", .settings)
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 22) {
                hero

                HStack {
                    Text("CONTROL CENTER")
                        .font(.system(size: 11, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    Spacer()

                    Text("VERSION 0.1")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundColor(AppTheme.secondaryText)
                }

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible(), spacing: 12)
                    ],
                    spacing: 12
                ) {
                    ForEach(cards, id: \.0) { card in
                        Button {
                            selectedTab = card.3
                        } label: {
                            VStack(alignment: .leading, spacing: 14) {
                                Image(systemName: card.2)
                                    .font(.system(size: 23, weight: .semibold))
                                    .foregroundStyle(AppTheme.gradient)

                                VStack(alignment: .leading, spacing: 5) {
                                    Text(card.0)
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(AppTheme.text)

                                    Text(card.1)
                                        .font(.system(size: 10))
                                        .foregroundColor(AppTheme.secondaryText)
                                        .multilineTextAlignment(.leading)
                                }

                                HStack {
                                    Spacer()
                                    Image(systemName: "arrow.up.right")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(AppTheme.gold)
                                }
                            }
                            .padding(15)
                            .frame(maxWidth: .infinity, minHeight: 125)
                            .background(AppTheme.surface)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                            .overlay {
                                RoundedRectangle(cornerRadius: 18)
                                    .stroke(AppTheme.gold.opacity(0.13), lineWidth: 1)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }

                HStack(spacing: 12) {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(AppTheme.gold)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("ACCESS STATUS")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(AppTheme.text)

                        Text("Quyền truy cập Free Fire chưa được xác minh.")
                            .font(.system(size: 10))
                            .foregroundColor(AppTheme.secondaryText)
                    }

                    Spacer()
                }
                .padding(14)
                .background(AppTheme.surfaceLight)
                .clipShape(RoundedRectangle(cornerRadius: 15))
            }
            .padding(20)
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("WELCOME BACK")
                .font(.system(size: 10, weight: .bold))
                .tracking(3)
                .foregroundColor(AppTheme.gold)

            Text("Your control.\nYour experience.")
                .font(.system(size: 29, weight: .black, design: .rounded))
                .foregroundColor(AppTheme.text)

            Text("GROCK × DUCQUANG")
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(AppTheme.goldLight)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(22)
        .background {
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(hex: "29251D"),
                            AppTheme.surface,
                            Color(hex: "11141B")
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(AppTheme.gold.opacity(0.25), lineWidth: 1)
        }
    }
}
