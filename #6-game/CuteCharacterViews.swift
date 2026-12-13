//
//  CuteCharacterViews.swift
//  #6-game
//
//  Created by Antigravity on 2026/12/8.
//

import SwiftUI

/// Q版小老鼠大頭
struct CuteMouseHeadView: View {
    var body: some View {
        Canvas { context, size in
            let s = min(size.width, size.height)
            let ox = (size.width - s) / 2
            let oy = (size.height - s) / 2
            let strokeWidth = max(1.2, s * 0.048)
            let outlineColor = CutePalette.textPrimary

            func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
                CGPoint(x: ox + x * s, y: oy + y * s)
            }

            func circleRect(cx: CGFloat, cy: CGFloat, r: CGFloat) -> CGRect {
                CGRect(
                    x: ox + (cx - r) * s,
                    y: oy + (cy - r) * s,
                    width: r * 2 * s,
                    height: r * 2 * s
                )
            }

            func ellipseRect(cx: CGFloat, cy: CGFloat, rx: CGFloat, ry: CGFloat)
                -> CGRect
            {
                CGRect(
                    x: ox + (cx - rx) * s,
                    y: oy + (cy - ry) * s,
                    width: rx * 2 * s,
                    height: ry * 2 * s
                )
            }

            let furColor = Color(red: 0.90, green: 0.89, blue: 0.92)
            let innerEarColor = Color(red: 0.96, green: 0.72, blue: 0.75)
            let noseColor = Color(red: 0.95, green: 0.60, blue: 0.65)
            let blushColor = CutePalette.softRed.opacity(0.45)

            // 1. 大圓耳朵（左右各一）
            let leftEar = Path(
                ellipseIn: circleRect(cx: 0.24, cy: 0.28, r: 0.19)
            )
            let rightEar = Path(
                ellipseIn: circleRect(cx: 0.76, cy: 0.28, r: 0.19)
            )

            for ear in [leftEar, rightEar] {
                context.fill(ear, with: .color(furColor))
                context.stroke(
                    ear,
                    with: .color(outlineColor),
                    style: StrokeStyle(
                        lineWidth: strokeWidth,
                        lineCap: .round,
                        lineJoin: .round
                    )
                )
            }

            // 粉嫩內耳
            let leftInnerEar = Path(
                ellipseIn: circleRect(cx: 0.24, cy: 0.29, r: 0.105)
            )
            let rightInnerEar = Path(
                ellipseIn: circleRect(cx: 0.76, cy: 0.29, r: 0.105)
            )
            context.fill(leftInnerEar, with: .color(innerEarColor))
            context.fill(rightInnerEar, with: .color(innerEarColor))

            // 2. 圓滾滾 Q 版大頭（臉頰微鼓的可愛麻糬形）
            var headPath = Path()
            headPath.move(to: pt(0.50, 0.27))
            headPath.addCurve(
                to: pt(0.84, 0.56),
                control1: pt(0.70, 0.27),
                control2: pt(0.84, 0.39)
            )
            headPath.addCurve(
                to: pt(0.50, 0.88),
                control1: pt(0.86, 0.78),
                control2: pt(0.71, 0.88)
            )
            headPath.addCurve(
                to: pt(0.16, 0.56),
                control1: pt(0.29, 0.88),
                control2: pt(0.14, 0.78)
            )
            headPath.addCurve(
                to: pt(0.50, 0.27),
                control1: pt(0.16, 0.39),
                control2: pt(0.30, 0.27)
            )
            headPath.closeSubpath()

            context.fill(headPath, with: .color(furColor))

            // 頭頂小呆毛／奶白嘴邊區
            context.drawLayer { layerCtx in
                layerCtx.clip(to: headPath)
                let muzzle = Path(
                    ellipseIn: ellipseRect(
                        cx: 0.50,
                        cy: 0.72,
                        rx: 0.19,
                        ry: 0.13
                    )
                )
                layerCtx.fill(muzzle, with: .color(Color.white.opacity(0.55)))
            }

            context.stroke(
                headPath,
                with: .color(outlineColor),
                style: StrokeStyle(
                    lineWidth: strokeWidth,
                    lineCap: .round,
                    lineJoin: .round
                )
            )

            // 3. 腮紅
            context.fill(
                Path(
                    ellipseIn: ellipseRect(
                        cx: 0.25,
                        cy: 0.66,
                        rx: 0.075,
                        ry: 0.045
                    )
                ),
                with: .color(blushColor)
            )
            context.fill(
                Path(
                    ellipseIn: ellipseRect(
                        cx: 0.75,
                        cy: 0.66,
                        rx: 0.075,
                        ry: 0.045
                    )
                ),
                with: .color(blushColor)
            )

            // 4. 水汪汪大眼睛 + 白色高光
            for eyeX in [CGFloat(0.36), CGFloat(0.64)] {
                let eye = Path(
                    ellipseIn: circleRect(cx: eyeX, cy: 0.55, r: 0.068)
                )
                context.fill(eye, with: .color(outlineColor))
                let sparkle = Path(
                    ellipseIn: circleRect(cx: eyeX - 0.022, cy: 0.528, r: 0.024)
                )
                context.fill(sparkle, with: .color(.white))
            }

            // 5. 粉紅圓鼻頭
            let nose = Path(
                ellipseIn: ellipseRect(
                    cx: 0.50,
                    cy: 0.635,
                    rx: 0.058,
                    ry: 0.042
                )
            )
            context.fill(nose, with: .color(noseColor))
            let noseShine = Path(
                ellipseIn: circleRect(cx: 0.482, cy: 0.622, r: 0.015)
            )
            context.fill(noseShine, with: .color(.white.opacity(0.85)))

            // 6. 可愛 w 微笑嘴巴
            var mouth = Path()
            mouth.move(to: pt(0.43, 0.715))
            mouth.addQuadCurve(to: pt(0.50, 0.715), control: pt(0.465, 0.76))
            mouth.addQuadCurve(to: pt(0.57, 0.715), control: pt(0.535, 0.76))
            context.stroke(
                mouth,
                with: .color(outlineColor),
                style: StrokeStyle(
                    lineWidth: max(1.0, strokeWidth * 0.75),
                    lineCap: .round,
                    lineJoin: .round
                )
            )

            // 7. 短萌小鬍鬚
            var whiskers = Path()
            whiskers.move(to: pt(0.22, 0.61))
            whiskers.addLine(to: pt(0.08, 0.57))
            whiskers.move(to: pt(0.21, 0.67))
            whiskers.addLine(to: pt(0.07, 0.69))
            whiskers.move(to: pt(0.78, 0.61))
            whiskers.addLine(to: pt(0.92, 0.57))
            whiskers.move(to: pt(0.79, 0.67))
            whiskers.addLine(to: pt(0.93, 0.69))
            context.stroke(
                whiskers,
                with: .color(outlineColor.opacity(0.85)),
                style: StrokeStyle(
                    lineWidth: max(1.0, strokeWidth * 0.68),
                    lineCap: .round
                )
            )
        }
    }
}

/// 三種不同花色的 Q版貓咪風格
enum CuteCatStyle {
    case orangeTabby  // 焦糖橘虎斑貓
    case blackCat  // 呆萌大眼黑貓
    case calico  // 奶油三花貓
}

/// Q版貓咪大頭
struct CuteCatHeadView: View {
    let style: CuteCatStyle

    var body: some View {
        Canvas { context, size in
            let s = min(size.width, size.height)
            let ox = (size.width - s) / 2
            let oy = (size.height - s) / 2
            let strokeWidth = max(1.2, s * 0.048)
            let outlineColor = CutePalette.textPrimary

            func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
                CGPoint(x: ox + x * s, y: oy + y * s)
            }

            func circleRect(cx: CGFloat, cy: CGFloat, r: CGFloat) -> CGRect {
                CGRect(
                    x: ox + (cx - r) * s,
                    y: oy + (cy - r) * s,
                    width: r * 2 * s,
                    height: r * 2 * s
                )
            }

            func ellipseRect(cx: CGFloat, cy: CGFloat, rx: CGFloat, ry: CGFloat)
                -> CGRect
            {
                CGRect(
                    x: ox + (cx - rx) * s,
                    y: oy + (cy - ry) * s,
                    width: rx * 2 * s,
                    height: ry * 2 * s
                )
            }

            let baseFurColor: Color
            let innerEarColor: Color
            switch style {
            case .orangeTabby:
                baseFurColor = Color(red: 0.96, green: 0.77, blue: 0.54)
                innerEarColor = Color(red: 0.98, green: 0.80, blue: 0.80)
            case .blackCat:
                baseFurColor = Color(red: 0.25, green: 0.23, blue: 0.28)
                innerEarColor = Color(red: 0.85, green: 0.62, blue: 0.66)
            case .calico:
                baseFurColor = Color(red: 1.0, green: 0.98, blue: 0.94)
                innerEarColor = Color(red: 0.97, green: 0.76, blue: 0.78)
            }

            // 1. 一體成型圓潤貓耳 + 胖嘟嘟貓咪大頭外框
            var headPath = Path()
            headPath.move(to: pt(0.50, 0.28))
            headPath.addQuadCurve(to: pt(0.61, 0.30), control: pt(0.56, 0.28))
            headPath.addQuadCurve(to: pt(0.75, 0.145), control: pt(0.68, 0.20))
            headPath.addQuadCurve(to: pt(0.84, 0.20), control: pt(0.815, 0.115))
            headPath.addQuadCurve(to: pt(0.845, 0.45), control: pt(0.865, 0.32))
            headPath.addCurve(
                to: pt(0.50, 0.88),
                control1: pt(0.89, 0.72),
                control2: pt(0.75, 0.88)
            )
            headPath.addCurve(
                to: pt(0.155, 0.45),
                control1: pt(0.25, 0.88),
                control2: pt(0.11, 0.72)
            )
            headPath.addQuadCurve(to: pt(0.16, 0.20), control: pt(0.135, 0.32))
            headPath.addQuadCurve(
                to: pt(0.25, 0.145),
                control: pt(0.185, 0.115)
            )
            headPath.addQuadCurve(to: pt(0.39, 0.30), control: pt(0.32, 0.20))
            headPath.addQuadCurve(to: pt(0.50, 0.28), control: pt(0.44, 0.28))
            headPath.closeSubpath()

            context.fill(headPath, with: .color(baseFurColor))

            // 2. 花色斑塊與虎斑條紋（裁切在頭型內）
            context.drawLayer { layerCtx in
                layerCtx.clip(to: headPath)

                switch style {
                case .orangeTabby:
                    // 奶油小嘴邊
                    let muzzle = Path(
                        ellipseIn: ellipseRect(
                            cx: 0.50,
                            cy: 0.74,
                            rx: 0.20,
                            ry: 0.14
                        )
                    )
                    layerCtx.fill(
                        muzzle,
                        with: .color(Color(red: 1.0, green: 0.95, blue: 0.87))
                    )

                    // 額頭三條焦糖虎斑 + 臉頰兩側條紋
                    let stripeColor = Color(red: 0.78, green: 0.51, blue: 0.29)
                    var stripes = Path()
                    stripes.move(to: pt(0.50, 0.27))
                    stripes.addLine(to: pt(0.50, 0.40))
                    stripes.move(to: pt(0.42, 0.29))
                    stripes.addLine(to: pt(0.44, 0.38))
                    stripes.move(to: pt(0.58, 0.29))
                    stripes.addLine(to: pt(0.56, 0.38))
                    // 臉頰旁小虎斑
                    stripes.move(to: pt(0.13, 0.52))
                    stripes.addLine(to: pt(0.21, 0.54))
                    stripes.move(to: pt(0.87, 0.52))
                    stripes.addLine(to: pt(0.79, 0.54))
                    layerCtx.stroke(
                        stripes,
                        with: .color(stripeColor),
                        style: StrokeStyle(
                            lineWidth: max(1.3, strokeWidth * 0.9),
                            lineCap: .round
                        )
                    )

                case .blackCat:
                    // 微微立體的柔光額頭高光，讓黑貓不死黑
                    let highlight = Path(
                        ellipseIn: ellipseRect(
                            cx: 0.46,
                            cy: 0.36,
                            rx: 0.16,
                            ry: 0.06
                        )
                    )
                    layerCtx.fill(
                        highlight,
                        with: .color(Color.white.opacity(0.08))
                    )

                case .calico:
                    // 左耳橘色斑塊 + 右耳可可色斑塊
                    let orangePatch = Path(
                        ellipseIn: ellipseRect(
                            cx: 0.23,
                            cy: 0.24,
                            rx: 0.22,
                            ry: 0.20
                        )
                    )
                    layerCtx.fill(
                        orangePatch,
                        with: .color(Color(red: 0.95, green: 0.72, blue: 0.47))
                    )
                    let brownPatch = Path(
                        ellipseIn: ellipseRect(
                            cx: 0.77,
                            cy: 0.25,
                            rx: 0.22,
                            ry: 0.20
                        )
                    )
                    layerCtx.fill(
                        brownPatch,
                        with: .color(Color(red: 0.55, green: 0.41, blue: 0.35))
                    )
                }
            }

            // 3. 可愛內耳（小圓角三角）
            var leftInnerEar = Path()
            leftInnerEar.move(to: pt(0.24, 0.21))
            leftInnerEar.addLine(to: pt(0.32, 0.31))
            leftInnerEar.addLine(to: pt(0.21, 0.34))
            leftInnerEar.closeSubpath()

            var rightInnerEar = Path()
            rightInnerEar.move(to: pt(0.76, 0.21))
            rightInnerEar.addLine(to: pt(0.68, 0.31))
            rightInnerEar.addLine(to: pt(0.79, 0.34))
            rightInnerEar.closeSubpath()

            context.fill(leftInnerEar, with: .color(innerEarColor))
            context.fill(rightInnerEar, with: .color(innerEarColor))

            // 4. 頭型描邊
            context.stroke(
                headPath,
                with: .color(outlineColor),
                style: StrokeStyle(
                    lineWidth: strokeWidth,
                    lineCap: .round,
                    lineJoin: .round
                )
            )

            // 5. 腮紅
            let blushColor =
                style == .blackCat
                ? Color(red: 0.94, green: 0.58, blue: 0.62).opacity(0.55)
                : CutePalette.softRed.opacity(0.45)
            context.fill(
                Path(
                    ellipseIn: ellipseRect(
                        cx: 0.23,
                        cy: 0.66,
                        rx: 0.072,
                        ry: 0.042
                    )
                ),
                with: .color(blushColor)
            )
            context.fill(
                Path(
                    ellipseIn: ellipseRect(
                        cx: 0.77,
                        cy: 0.66,
                        rx: 0.072,
                        ry: 0.042
                    )
                ),
                with: .color(blushColor)
            )

            // 6. 眼睛
            if style == .blackCat {
                // 黑貓配閃亮亮金黃大圓眼！
                for eyeX in [CGFloat(0.355), CGFloat(0.645)] {
                    let iris = Path(
                        ellipseIn: circleRect(cx: eyeX, cy: 0.55, r: 0.082)
                    )
                    context.fill(
                        iris,
                        with: .color(Color(red: 0.98, green: 0.83, blue: 0.42))
                    )
                    let pupil = Path(
                        ellipseIn: circleRect(cx: eyeX, cy: 0.555, r: 0.046)
                    )
                    context.fill(
                        pupil,
                        with: .color(Color(red: 0.16, green: 0.14, blue: 0.18))
                    )
                    let sparkle = Path(
                        ellipseIn: circleRect(
                            cx: eyeX - 0.022,
                            cy: 0.525,
                            r: 0.024
                        )
                    )
                    context.fill(sparkle, with: .color(.white))
                }
            } else {
                for eyeX in [CGFloat(0.355), CGFloat(0.645)] {
                    let eye = Path(
                        ellipseIn: circleRect(cx: eyeX, cy: 0.55, r: 0.068)
                    )
                    context.fill(eye, with: .color(outlineColor))
                    let sparkle = Path(
                        ellipseIn: circleRect(
                            cx: eyeX - 0.022,
                            cy: 0.528,
                            r: 0.024
                        )
                    )
                    context.fill(sparkle, with: .color(.white))
                }
            }

            // 7. 小粉紅倒三角鼻頭
            var nose = Path()
            nose.move(to: pt(0.455, 0.615))
            nose.addQuadCurve(to: pt(0.545, 0.615), control: pt(0.50, 0.60))
            nose.addQuadCurve(to: pt(0.50, 0.66), control: pt(0.53, 0.65))
            nose.addQuadCurve(to: pt(0.455, 0.615), control: pt(0.47, 0.65))
            nose.closeSubpath()
            context.fill(
                nose,
                with: .color(Color(red: 0.95, green: 0.62, blue: 0.67))
            )

            // 8. 可愛貓咪「ω」小嘴
            let lineDetailColor =
                style == .blackCat
                ? Color(red: 0.95, green: 0.91, blue: 0.86) : outlineColor
            var mouth = Path()
            mouth.move(to: pt(0.425, 0.705))
            mouth.addQuadCurve(to: pt(0.50, 0.70), control: pt(0.46, 0.75))
            mouth.addQuadCurve(to: pt(0.575, 0.705), control: pt(0.54, 0.75))
            context.stroke(
                mouth,
                with: .color(lineDetailColor),
                style: StrokeStyle(
                    lineWidth: max(1.0, strokeWidth * 0.75),
                    lineCap: .round,
                    lineJoin: .round
                )
            )

            // 9. 短萌貓咪鬍鬚
            let whiskerColor =
                style == .blackCat
                ? Color(red: 0.92, green: 0.89, blue: 0.85).opacity(0.85)
                : outlineColor.opacity(0.82)
            var whiskers = Path()
            whiskers.move(to: pt(0.20, 0.61))
            whiskers.addLine(to: pt(0.06, 0.58))
            whiskers.move(to: pt(0.20, 0.67))
            whiskers.addLine(to: pt(0.06, 0.69))
            whiskers.move(to: pt(0.80, 0.61))
            whiskers.addLine(to: pt(0.94, 0.58))
            whiskers.move(to: pt(0.80, 0.67))
            whiskers.addLine(to: pt(0.94, 0.69))
            context.stroke(
                whiskers,
                with: .color(whiskerColor),
                style: StrokeStyle(
                    lineWidth: max(1.0, strokeWidth * 0.65),
                    lineCap: .round
                )
            )
        }
    }
}

#Preview {
    VStack(spacing: 28) {
        Text("大尺寸預覽")
            .font(.headline)
            .foregroundColor(CutePalette.textPrimary)

        HStack(spacing: 16) {
            CuteMouseHeadView()
                .frame(width: 76, height: 76)
            CuteCatHeadView(style: .orangeTabby)
                .frame(width: 76, height: 76)
            CuteCatHeadView(style: .blackCat)
                .frame(width: 76, height: 76)
            CuteCatHeadView(style: .calico)
                .frame(width: 76, height: 76)
        }

        Text("迷宮實際尺寸 (32×32)")
            .font(.headline)
            .foregroundColor(CutePalette.textPrimary)

        HStack(spacing: 12) {
            ForEach(0..<4, id: \.self) { idx in
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(CutePalette.floor)
                    if idx == 0 {
                        CuteMouseHeadView().padding(1)
                    } else if idx == 1 {
                        CuteCatHeadView(style: .orangeTabby).padding(1)
                    } else if idx == 2 {
                        CuteCatHeadView(style: .blackCat).padding(1)
                    } else {
                        CuteCatHeadView(style: .calico).padding(1)
                    }
                }
                .frame(width: 32, height: 32)
            }
        }
    }
    .padding(32)
    .background(CutePalette.cardBg)
}
