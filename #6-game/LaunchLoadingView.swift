//
//  LaunchLoadingView.swift
//  #6-game
//

import SwiftUI

/// 進入 App 時顯示的可愛風載入畫面
struct LaunchLoadingView: View {
    let onFinished: () -> Void

    @State private var progress: Double = 0.0
    @State private var isBouncing = false
    @State private var cheesePulse = false
    @State private var catBob = false
    @State private var dotCount = 1

    var body: some View {
        ZStack {
            // 溫柔奶油白背景（與遊戲主畫面一致）
            CutePalette.background.ignoresSafeArea()

            // 背景裝飾：淡淡的迷宮方塊與小起司點點
            decorativeMazeBackdrop

            VStack(spacing: 26) {
                Spacer()

                // 三隻可愛貓咪在卡片上方探頭
                HStack(spacing: 20) {
                    CuteCatHeadView(style: .orangeTabby)
                        .frame(width: 44, height: 44)
                        .offset(y: catBob ? -4 : 3)
                        .rotationEffect(.degrees(catBob ? -5 : 4))

                    CuteCatHeadView(style: .blackCat)
                        .frame(width: 48, height: 48)
                        .offset(y: catBob ? 3 : -5)

                    CuteCatHeadView(style: .calico)
                        .frame(width: 44, height: 44)
                        .offset(y: catBob ? -3 : 4)
                        .rotationEffect(.degrees(catBob ? 5 : -4))
                }

                // 中央牛奶卡片（延續 MazeBoardView / GameResultView 圓角卡片風格）
                VStack(spacing: 20) {
                    // Q版小老鼠追逐大起司的動畫舞台
                    HStack(spacing: 14) {
                        CuteMouseHeadView()
                            .frame(width: 88, height: 88)
                            .offset(y: isBouncing ? -6 : 2)
                            .rotationEffect(.degrees(isBouncing ? -4 : 3))

                        // 起司路徑點點
                        HStack(spacing: 8) {
                            Circle()
                                .fill(CutePalette.softYellow)
                                .frame(width: 9, height: 9)
                                .opacity(cheesePulse ? 1.0 : 0.45)
                            Circle()
                                .fill(CutePalette.softYellow)
                                .frame(width: 11, height: 11)
                                .opacity(cheesePulse ? 0.55 : 1.0)
                            Circle()
                                .fill(CutePalette.softOrange)
                                .frame(width: 13, height: 13)
                                .opacity(cheesePulse ? 1.0 : 0.55)
                        }

                        CuteCheeseIconView()
                            .frame(width: 74, height: 58)
                            .scaleEffect(cheesePulse ? 1.07 : 0.95)
                            .rotationEffect(.degrees(cheesePulse ? -4 : 4))
                    }
                    .padding(.top, 4)

                    VStack(spacing: 8) {
                        Text("起司迷宮大冒險")
                            .font(.title2.bold())
                            .foregroundColor(CutePalette.textPrimary)

                        Text("小心三隻貓咪，準備偷吃起司囉～")
                            .font(.subheadline)
                            .foregroundColor(
                                CutePalette.textPrimary.opacity(0.7)
                            )
                    }
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 30)
                .frame(maxWidth: 330)
                .background(CutePalette.cardBg)
                .cornerRadius(24)
                .shadow(
                    color: CutePalette.wall.opacity(0.25),
                    radius: 10,
                    x: 0,
                    y: 5
                )

                // 載入進度條
                VStack(spacing: 10) {
                    GeometryReader { geometry in
                        let trackWidth = geometry.size.width
                        let fillWidth = max(18, trackWidth * progress)

                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(CutePalette.floor)
                                .overlay(
                                    Capsule()
                                        .stroke(
                                            CutePalette.wall.opacity(0.5),
                                            lineWidth: 1.5
                                        )
                                )

                            Capsule()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            CutePalette.softYellow,
                                            CutePalette.softOrange,
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: fillWidth)

                            // 跟著進度前進的迷你小老鼠
                            CuteMouseHeadView()
                                .frame(width: 28, height: 28)
                                .offset(
                                    x: max(
                                        0,
                                        min(trackWidth - 28, fillWidth - 22)
                                    )
                                )
                        }
                    }
                    .frame(height: 18)

                    HStack {
                        Text("正在布置迷宮" + String(repeating: ".", count: dotCount))
                            .font(.footnote.weight(.medium))
                            .foregroundColor(
                                CutePalette.textPrimary.opacity(0.75)
                            )

                        Spacer()

                        Text("\(Int(progress * 100))%")
                            .font(.footnote.weight(.semibold).monospacedDigit())
                            .foregroundColor(
                                CutePalette.textPrimary.opacity(0.75)
                            )
                    }
                }
                .frame(maxWidth: 280)
                .padding(.top, 4)

                Spacer()
            }
            .padding(.horizontal, 24)
        }
        .onAppear {
            withAnimation(
                .easeInOut(duration: 0.55).repeatForever(autoreverses: true)
            ) {
                isBouncing = true
            }
            withAnimation(
                .easeInOut(duration: 0.75).repeatForever(autoreverses: true)
            ) {
                cheesePulse = true
            }
            withAnimation(
                .easeInOut(duration: 0.85).repeatForever(autoreverses: true)
            ) {
                catBob = true
            }
        }
        .task {
            await runLoadingSequence()
        }
    }

    /// 淡雅迷宮磚塊與起司點點背景裝飾
    private var decorativeMazeBackdrop: some View {
        ZStack {
            VStack(spacing: 14) {
                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.wall.opacity(0.18))
                        .frame(width: 44, height: 44)
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.floor.opacity(0.75))
                        .frame(width: 44, height: 44)
                    Spacer()
                    Circle()
                        .fill(CutePalette.softYellow.opacity(0.45))
                        .frame(width: 14, height: 14)
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.wall.opacity(0.16))
                        .frame(width: 44, height: 44)
                }

                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.floor.opacity(0.7))
                        .frame(width: 44, height: 44)
                    Circle()
                        .fill(CutePalette.softOrange.opacity(0.35))
                        .frame(width: 16, height: 16)
                    Spacer()
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.wall.opacity(0.14))
                        .frame(width: 44, height: 44)
                }

                Spacer()

                HStack(spacing: 14) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.wall.opacity(0.15))
                        .frame(width: 44, height: 44)
                    Spacer()
                    Circle()
                        .fill(CutePalette.softYellow.opacity(0.45))
                        .frame(width: 14, height: 14)
                    RoundedRectangle(cornerRadius: 10)
                        .fill(CutePalette.wall.opacity(0.18))
                        .frame(width: 44, height: 44)
                }
            }
            .padding(28)
        }
        .ignoresSafeArea()
    }

    private func runLoadingSequence() async {
        let totalSteps = 20
        for step in 1...totalSteps {
            if Task.isCancelled {
                return
            }
            try? await Task.sleep(for: .milliseconds(80))
            if Task.isCancelled {
                return
            }
            withAnimation(.easeOut(duration: 0.12)) {
                progress = Double(step) / Double(totalSteps)
            }
            if step % 4 == 0 {
                dotCount = (dotCount % 3) + 1
            }
        }

        try? await Task.sleep(for: .milliseconds(180))
        if !Task.isCancelled {
            onFinished()
        }
    }
}

/// 與整體角色風格一致的 Q 版起司塊圖示
struct CuteCheeseIconView: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let strokeWidth = max(2.0, min(w, h) * 0.062)
            let outlineColor = CutePalette.textPrimary

            func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
                CGPoint(x: x * w, y: y * h)
            }

            var topFace = Path()
            topFace.move(to: pt(0.08, 0.44))
            topFace.addQuadCurve(to: pt(0.76, 0.14), control: pt(0.42, 0.25))
            topFace.addQuadCurve(to: pt(0.92, 0.46), control: pt(0.89, 0.26))
            topFace.addLine(to: pt(0.08, 0.48))
            topFace.closeSubpath()

            var frontFace = Path()
            frontFace.move(to: pt(0.08, 0.46))
            frontFace.addLine(to: pt(0.92, 0.46))
            frontFace.addQuadCurve(to: pt(0.90, 0.84), control: pt(0.93, 0.67))
            frontFace.addQuadCurve(to: pt(0.10, 0.85), control: pt(0.50, 0.88))
            frontFace.addQuadCurve(to: pt(0.08, 0.46), control: pt(0.06, 0.67))
            frontFace.closeSubpath()

            context.fill(frontFace, with: .color(CutePalette.softOrange))
            context.fill(topFace, with: .color(CutePalette.softYellow))

            let holeColor = Color(red: 0.84, green: 0.56, blue: 0.34)
            context.fill(
                Path(
                    ellipseIn: CGRect(
                        x: 0.24 * w,
                        y: 0.56 * h,
                        width: 0.14 * w,
                        height: 0.18 * h
                    )
                ),
                with: .color(holeColor)
            )
            context.fill(
                Path(
                    ellipseIn: CGRect(
                        x: 0.55 * w,
                        y: 0.63 * h,
                        width: 0.11 * w,
                        height: 0.14 * h
                    )
                ),
                with: .color(holeColor)
            )
            context.fill(
                Path(
                    ellipseIn: CGRect(
                        x: 0.73 * w,
                        y: 0.54 * h,
                        width: 0.08 * w,
                        height: 0.10 * h
                    )
                ),
                with: .color(holeColor)
            )
            context.fill(
                Path(
                    ellipseIn: CGRect(
                        x: 0.56 * w,
                        y: 0.28 * h,
                        width: 0.11 * w,
                        height: 0.09 * h
                    )
                ),
                with: .color(CutePalette.softOrange.opacity(0.85))
            )

            var outline = Path()
            outline.addPath(frontFace)
            outline.addPath(topFace)
            context.stroke(
                outline,
                with: .color(outlineColor),
                style: StrokeStyle(
                    lineWidth: strokeWidth,
                    lineCap: .round,
                    lineJoin: .round
                )
            )
        }
    }
}

#Preview {
    LaunchLoadingView(onFinished: {})
}
