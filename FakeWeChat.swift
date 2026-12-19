import SwiftUI

extension Color {
    init(hex: UInt32) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255.0,
                  green: Double((hex >> 8) & 0xFF) / 255.0,
                  blue: Double(hex & 0xFF) / 255.0,
                  opacity: 1.0)
    }
}

enum C {
    static let bgMain = Color(hex: 0x181818)
    static let bgDark = Color(hex: 0x111111)
    static let txt = Color(hex: 0xE5E5E5)
    static let txt2 = Color(hex: 0x929292)
    static let arrow = Color(hex: 0x666666)
    static let divider = Color(hex: 0x222222)
    static let border = Color(hex: 0x414141)
    static let green = Color(hex: 0x00C878)
    static let blue = Color(hex: 0x079FE9)
    static let yellow = Color(hex: 0xE5B900)
    static let red = Color(hex: 0xED4545)
    static let orange = Color(hex: 0xFF6555)
    static let badge = Color(hex: 0xF34C50)
    static let navSel = Color(hex: 0x303030)
    static let navBorder = Color(hex: 0x383838)
    static let qr = Color(hex: 0x8494A8)
}

@main
struct FakeWeChatApp: App {
    var body: some Scene { WindowGroup { MeView() } }
}

struct MeView: View {
    private let items: [(String, String, Color, String?, Bool)] = [
        ("bubble.left.fill", "服务", C.green, nil, false),
        ("cube.fill", "收藏", C.blue, nil, false),
        ("photo.fill", "朋友圈", C.blue, nil, false),
        ("square.on.square", "作品", C.blue, "在这里看我的视频号", true),
        ("bag.fill", "小店与卡包", C.orange, "朋友帮你再省50元：美的全空间养鲜冰箱", true),
        ("face.smiling.fill", "表情", C.yellow, nil, false),
    ]

    var body: some View {
        ZStack(alignment: .bottom) {
            C.bgMain.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 0) {
                    header
                    gap
                    menu
                    gap
                    settings
                    Color.clear.frame(height: 230)
                }
            }
            navBar
        }
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 14) {
            RoundedRectangle(cornerRadius: 12)
                .fill(LinearGradient(colors: [Color(hex: 0x3A3A3A), Color(hex: 0x262626)],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 66, height: 66)
                .overlay(Text("傑").font(.system(size: 30, weight: .bold)).foregroundColor(C.txt))
            VStack(alignment: .leading, spacing: 7) {
                Text("傑").font(.system(size: 24, weight: .bold)).foregroundColor(C.txt)
                Text("微信号：oyx_1027").font(.system(size: 13)).foregroundColor(C.txt2)
                HStack(spacing: 10) {
                    statusTag
                    friendsTag
                }
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 14) {
                Image(systemName: "qrcode").font(.system(size: 22)).foregroundColor(C.qr)
                Image(systemName: "chevron.right").font(.system(size: 12, weight: .semibold)).foregroundColor(C.arrow)
            }
        }
        .padding(.horizontal, 18)
        .padding(.top, 20)
        .padding(.bottom, 22)
    }

    private var statusTag: some View {
        HStack(spacing: 4) {
            Image(systemName: "plus").font(.system(size: 11, weight: .bold))
            Text("状态").font(.system(size: 13))
        }
        .foregroundColor(C.txt2)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .overlay(Capsule().stroke(C.border, lineWidth: 1))
    }

    private var friendsTag: some View {
        HStack(spacing: 6) {
            ZStack {
                Circle().fill(Color(hex: 0x555555)).frame(width: 18, height: 18)
                Circle().fill(Color(hex: 0x777777)).frame(width: 18, height: 18).offset(x: 8)
            }
            Text("2个朋友").font(.system(size: 13)).foregroundColor(C.txt2)
            Circle().fill(C.badge).frame(width: 8, height: 8)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .overlay(Capsule().stroke(C.border, lineWidth: 1))
    }

    private var gap: some View {
        Color.clear.frame(height: 10)
    }

    private var menu: some View {
        VStack(spacing: 0) {
            ForEach(items.indices, id: \.self) { i in
                let it = items[i]
                menuRow(it.0, it.1, it.2, it.3, it.4)
                if i < items.count - 1 {
                    C.divider.frame(height: 0.5).padding(.leading, 64)
                }
            }
        }
    }

    private func menuRow(_ icon: String, _ title: String, _ color: Color, _ extra: String?, _ badge: Bool) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.system(size: 22)).foregroundColor(color).frame(width: 30)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 16)).foregroundColor(C.txt)
                if let extra = extra {
                    Text(extra).font(.system(size: 12)).foregroundColor(C.txt2).lineLimit(2)
                }
            }
            Spacer()
            if badge { Circle().fill(C.badge).frame(width: 8, height: 8) }
            Image(systemName: "chevron.right").font(.system(size: 12, weight: .semibold)).foregroundColor(C.arrow)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 13)
    }

    private var settings: some View {
        HStack(spacing: 14) {
            Image(systemName: "gearshape.fill").font(.system(size: 22)).foregroundColor(C.blue).frame(width: 30)
            Text("设置").font(.system(size: 16)).foregroundColor(C.txt)
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 12, weight: .semibold)).foregroundColor(C.arrow)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 13)
    }

    private var navBar: some View {
        HStack(spacing: 0) {
            tab("微信", "bubble.left", false)
            tab("通讯录", "person.2", false)
            tab("发现", "safari", false)
            tab("我", "person.fill", true)
        }
        .padding(5)
        .background(C.bgDark)
        .clipShape(Capsule())
        .overlay(Capsule().stroke(C.navBorder, lineWidth: 1))
        .padding(.horizontal, 26)
        .padding(.bottom, 8)
    }

    private func tab(_ title: String, _ icon: String, _ sel: Bool) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon).font(.system(size: 21)).foregroundColor(.white)
            Text(title).font(.system(size: 11)).foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .background(sel ? C.navSel : Color.clear)
        .clipShape(Capsule())
    }
}