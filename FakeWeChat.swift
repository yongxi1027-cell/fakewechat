import SwiftUI

@main
struct FakeWeChatApp: App {
    var body: some Scene { WindowGroup { MeView() } }
}

struct MeView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 12) {
                    header
                    services
                    fourGrid
                    settings
                }
                .padding(.top, 12)
            }
            .background(Color(red: 0.93, green: 0.93, blue: 0.95))
            .navigationTitle("我")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var header: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle().fill(Color(red: 0.82, green: 0.82, blue: 0.85))
                    .frame(width: 62, height: 62)
                Image(systemName: "person.fill")
                    .font(.system(size: 30))
                    .foregroundColor(.white)
            }
            VStack(alignment: .leading, spacing: 5) {
                Text("你的昵称").font(.system(size: 21, weight: .semibold))
                Text("微信号：wxid_88888888").font(.system(size: 14)).foregroundColor(.gray)
                HStack(spacing: 4) {
                    Text("+").font(.system(size: 13, weight: .bold))
                    Text("状态").font(.system(size: 13))
                }
                .padding(.horizontal, 8).padding(.vertical, 2)
                .background(Color(red: 0.95, green: 0.95, blue: 0.97))
                .cornerRadius(4)
                .foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: "qrcode").font(.system(size: 20)).foregroundColor(.gray)
        }
        .padding(16)
        .background(Color.white)
    }

    private var services: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("服务").font(.system(size: 14)).foregroundColor(.gray)
                Spacer()
            }
            .padding(.horizontal, 16).padding(.vertical, 10)
            HStack {
                serviceItem("creditcard.fill", "收付款", .green)
                Spacer()
                serviceItem("wallet.pass.fill", "钱包", .green)
                Spacer()
                serviceItem("rectangle.stack.fill", "卡包", .orange)
                Spacer()
                serviceItem("checkmark.seal.fill", "支付分", .blue)
            }
            .padding(.horizontal, 16).padding(.bottom, 16)
        }
        .background(Color.white)
    }

    private func serviceItem(_ icon: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon).font(.system(size: 26)).foregroundColor(color)
            Text(title).font(.system(size: 12))
        }
    }

    private var fourGrid: some View {
        HStack {
            gridItem("star.fill", "收藏", .orange)
            Spacer()
            gridItem("camera.fill", "朋友圈", .green)
            Spacer()
            gridItem("rectangle.stack.fill", "卡包", .orange)
            Spacer()
            gridItem("face.smiling.fill", "表情", .yellow)
        }
        .padding(.horizontal, 24).padding(.vertical, 16)
        .background(Color.white)
    }

    private func gridItem(_ icon: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon).font(.system(size: 24)).foregroundColor(color)
            Text(title).font(.system(size: 12))
        }
    }

    private var settings: some View {
        VStack(spacing: 0) {
            row("设置", "chevron.right")
            Divider().padding(.leading, 16)
            row("帮助与反馈", "chevron.right")
            Divider().padding(.leading, 16)
            row("关于微信", "chevron.right")
        }
        .background(Color.white)
    }

    private func row(_ title: String, _ icon: String) -> some View {
        HStack {
            Text(title).font(.system(size: 16))
            Spacer()
            Image(systemName: icon).font(.system(size: 14)).foregroundColor(.gray)
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
    }
}