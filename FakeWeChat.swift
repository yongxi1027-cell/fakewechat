import SwiftUI

// 假微信：只做「我的」界面，无任何真实功能
@main
struct FakeWeChatApp: App {
    var body: some Scene {
        WindowGroup { MeTabView() }
    }
}

struct MeTabView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    header
                    services
                    fourGrid
                    settings
                }
            }
            .background(Color(red: 0.93, green: 0.93, blue: 0.93))
            .navigationTitle("我")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // 顶部头像 + 昵称 + 微信号 + 二维码
    private var header: some View {
        HStack(spacing: 14) {
            Image(systemName: "person.crop.circle.fill")
                .resizable().frame(width: 62, height: 62)
                .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.62))
            VStack(alignment: .leading, spacing: 5) {
                Text("你的昵称").font(.title2).fontWeight(.semibold)
                Text("微信号：wxid_88888888").font(.subheadline).foregroundColor(.gray)
                HStack(spacing: 4) {
                    Image(systemName: "plus.circle.fill").font(.caption)
                    Text("状态").font(.caption)
                }.foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: "qrcode").font(.title2).foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
    }

    // 「服务」区块
    private var services: some View {
        HStack {
            VStack(spacing: 6) {
                Image(systemName: "creditcard").font(.title2).foregroundColor(.orange)
                Text("服务").font(.caption)
            }
            Spacer()
        }
        .padding()
        .background(Color.white)
    }

    // 收藏 / 朋友圈 / 卡包 / 表情 四宫格
    private var fourGrid: some View {
        VStack(spacing: 0) {
            HStack {
                gridItem("star.fill", "收藏", .yellow)
                Spacer()
                gridItem("person.2.fill", "朋友圈", .green)
                Spacer()
                gridItem("wallet.pass.fill", "卡包", .red)
                Spacer()
                gridItem("face.smiling.fill", "表情", .blue)
            }
            .padding(.vertical, 16)
        }
        .padding(.horizontal)
        .background(Color.white)
    }

    private func gridItem(_ icon: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon).font(.title2).foregroundColor(color)
            Text(title).font(.caption)
        }
    }

    // 「设置」区块
    private var settings: some View {
        HStack {
            Text("设置").font(.body)
            Spacer()
            Image(systemName: "chevron.right").font(.footnote).foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
    }
}
