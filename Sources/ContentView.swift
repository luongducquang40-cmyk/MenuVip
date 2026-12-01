
import SwiftUI

enum AppTab: String, CaseIterable {
    case home = "Home"
    case patches = "Patches"
    case files = "Files"
    case backup = "Backup"
    case settings = "Settings"

    var icon: String {
        switch self {
        case .home: return "square.grid.2x2.fill"
        case .patches: return "slider.horizontal.3"
        case .files: return "folder.fill"
        case .backup: return "arrow.clockwise.icloud.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                Group {
                    switch selectedTab {
                    case .home:
                        HomeView(selectedTab: $selectedTab)
                    case .patches:
                        PatchView()
                    case .files:
                        FilesView()
                    case .backup:
                        BackupView()
                    case .settings:
                        SettingsView()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                bottomBar
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 5) {
                    Text("GROCK")
                        .foregroundColor(AppTheme.text)
                    Text("×")
                        .foregroundColor(AppTheme.gold)
                    Text("DUCQUANG")
                        .foregroundColor(AppTheme.gold)
                }
                .font(.system(size: 19, weight: .black, design: .rounded))

                Text("PREMIUM PATCH MANAGEMENT")
                    .font(.system(size: 9, weight: .semibold))
                    .tracking(2)
                    .foregroundColor(AppTheme.secondaryText)
            }

            Spacer()

            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(AppTheme.gradient)
                .padding(11)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 16)
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases, id: \.self) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    VStack(spacing: 5) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 18, weight: .semibold))

                        Text(tab.rawValue)
                            .font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundColor(
                        selectedTab == tab
                        ? AppTheme.gold
                        : AppTheme.secondaryText
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .background(AppTheme.surface)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(AppTheme.gold.opacity(0.25))
                .frame(height: 1)
        }
    }
}
