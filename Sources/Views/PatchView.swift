
import SwiftUI

struct PatchView: View {
    private let patchNames = [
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

    @State private var selectedPatch = "Aim Chest"
    @State private var showAccessAlert = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                header

                HStack {
                    Text("PATCH LIBRARY")
                        .font(.system(size: 11, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    Spacer()

                    Text("9 PROJECTS")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(AppTheme.secondaryText)
                }

                VStack(spacing: 10) {
                    ForEach(Array(patchNames.enumerated()), id: \.element) { index, name in
                        Button {
                            selectedPatch = name
                        } label: {
                            HStack(spacing: 13) {
                                Text(String(format: "%02d", index + 1))
                                    .font(.system(size: 12, weight: .black, design: .monospaced))
                                    .foregroundColor(AppTheme.gold)
                                    .frame(width: 30, height: 30)
                                    .background(AppTheme.gold.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: 9))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(name)
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(AppTheme.text)

                                    Text("Patch project · 3106")
                                        .font(.system(size: 10))
                                        .foregroundColor(AppTheme.secondaryText)
                                }

                                Spacer()

                                Image(systemName: selectedPatch == name
                                      ? "checkmark.circle.fill"
                                      : "circle")
                                    .font(.system(size: 19))
                                    .foregroundColor(
                                        selectedPatch == name
                                        ? AppTheme.gold
                                        : AppTheme.secondaryText
                                    )
                            }
                            .padding(13)
                            .background(
                                selectedPatch == name
                                ? AppTheme.gold.opacity(0.09)
                                : AppTheme.surface
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .overlay {
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(
                                        selectedPatch == name
                                        ? AppTheme.gold.opacity(0.5)
                                        : Color.white.opacity(0.04),
                                        lineWidth: 1
                                    )
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("SELECTED PATCH")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(2)
                        .foregroundColor(AppTheme.gold)

                    Text(selectedPatch)
                        .font(.system(size: 20, weight: .black))
                        .foregroundColor(AppTheme.text)

                    Text("Cần kiểm tra payload và quyền truy cập container trước khi áp dụng.")
                        .font(.system(size: 11))
                        .foregroundColor(AppTheme.secondaryText)

                    Button {
                        showAccessAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "lock.fill")
                            Text("CHECK ACCESS & APPLY")
                        }
                        .font(.system(size: 12, weight: .black))
                        .foregroundColor(Color(hex: "101116"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(AppTheme.gradient)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                }
                .padding(17)
                .background(AppTheme.surface)
                .clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .padding(20)
        }
        .alert("Chưa xác minh quyền truy cập", isPresented: $showAccessAlert) {
            Button("Đóng", role: .cancel) { }
        } message: {
            Text("Ứng dụng chưa được xác minh quyền ghi vào dữ liệu Free Fire. Chưa có tệp nào được thay đổi.")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("PATCH CENTER")
                .font(.system(size: 10, weight: .bold))
                .tracking(3)
                .foregroundColor(AppTheme.gold)

            Text("Patch Management")
                .font(.system(size: 27, weight: .black))
                .foregroundColor(AppTheme.text)

            Text("Quản lý và kiểm tra các dự án patch.")
                .font(.system(size: 12))
                .foregroundColor(AppTheme.secondaryText)
        }
    }
}
