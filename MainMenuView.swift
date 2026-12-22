
import SwiftUI

private enum Theme {
    static let bg = Color(red: 0.055, green: 0.06, blue: 0.075)
    static let panel = Color(red: 0.105, green: 0.11, blue: 0.13)
    static let red = Color(red: 0.88, green: 0.12, blue: 0.16)
    static let muted = Color.gray
}

struct MainMenuView: View {
    @State private var selected = "战斗功能"
    @State private var values: [String: Bool] = [:]
    @State private var range = 120.0
    @State private var smooth = 45.0

    private let sections = ["战斗功能", "视觉显示", "其他设置", "关于"]

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Theme.bg.ignoresSafeArea()

                VStack(spacing: 10) {
                    header

                    HStack(spacing: 0) {
                        sidebar
                            .frame(width: 125)

                        ScrollView {
                            VStack(alignment: .leading, spacing: 15) {
                                Text(selected)
                                    .font(.title2.bold())

                                Text("独立界面演示 · 离线模式")
                                    .font(.caption)
                                    .foregroundStyle(Theme.muted)

                                if selected == "战斗功能" {
                                    group("战斗选项", [
                                        "自瞄演示", "锁头演示",
                                        "无后坐力演示", "子弹追踪演示"
                                    ])

                                    slider("范围调节", value: $range, suffix: " m")
                                    slider("平滑度", value: $smooth, suffix: "%")

                                } else if selected == "视觉显示" {
                                    group("视觉选项", [
                                        "透视显示", "人物方框",
                                        "人物射线", "距离显示", "物资显示"
                                    ])

                                } else if selected == "其他设置" {
                                    group("界面设置", ["显示状态标签"])

                                } else {
                                    info("凛川定制", "独立 iPad UI 演示版")
                                    info("安全说明", "所有选项仅改变界面状态，不连接游戏。")
                                }
                            }
                            .padding(14)
                        }
                    }

                    HStack {
                        Text("凛川定制")
                        Spacer()
                        Text("UI DEMO · OFFLINE")
                            .foregroundStyle(Theme.red)
                    }
                    .font(.caption.bold())
                    .padding(12)
                    .background(Theme.panel)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding(10)
            }
        }
    }

    private var header: some View {
        HStack {
            Image(systemName: "bolt.fill")
                .foregroundStyle(.white)
                .padding(10)
                .background(Theme.red)
                .clipShape(RoundedRectangle(cornerRadius: 9))

            VStack(alignment: .leading) {
                Text("凛川定制").font(.headline.bold())
                Text("CUSTOM UI")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(Theme.muted)
            }

            Spacer()

            Text("DEMO")
                .font(.caption.bold())
                .foregroundStyle(Theme.red)
        }
        .padding(12)
        .background(Theme.panel)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(sections, id: \.self) { item in
                Button {
                    selected = item
                } label: {
                    Text(item)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(selected == item ? .white : Theme.muted)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(10)
                        .background(
                            selected == item ? Theme.red.opacity(0.2) : .clear
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            Spacer()
        }
        .padding(.top, 12)
    }

    private func group(_ title: String, _ items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(Theme.red)

            ForEach(items, id: \.self) { item in
                Toggle(item, isOn: Binding(
                    get: { values[item] ?? false },
                    set: { values[item] = $0 }
                ))
                .font(.system(size: 12))
                .tint(Theme.red)
            }
        }
        .padding(13)
        .background(Theme.panel)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func slider(
        _ title: String,
        value: Binding<Double>,
        suffix: String
    ) -> some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                Spacer()
                Text("\(Int(value.wrappedValue))\(suffix)")
                    .foregroundStyle(Theme.red)
            }
            .font(.caption.bold())

            Slider(value: value, in: 1...300)
                .tint(Theme.red)
        }
        .padding(13)
        .background(Theme.panel)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func info(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).foregroundStyle(Theme.red).bold()
            Text(detail).font(.caption).foregroundStyle(Theme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Theme.panel)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
