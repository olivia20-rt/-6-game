//
//  GameResultView.swift
//  #6-game
//
//  Created by 115-1student20 on 2026/12/8.
//

import SwiftUI

struct GameResultView: View {
    let gameState: GameState
    let score: Int
    let elapsedSeconds: Int
    let onRestart: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            // 【if-else 判斷】過關或失敗的標題與圖示
            if gameState == .victory {
                Text("🧀✨")
                    .font(.system(size: 56))
                Text("起司全吃光啦！")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(CutePalette.textPrimary)
                Text("你是史上最靈巧的小老鼠～")
                    .font(.subheadline)
                    .foregroundColor(CutePalette.textPrimary.opacity(0.7))
            } else {
                Text("😿🐾")
                    .font(.system(size: 56))
                Text("哎呀，被貓咪抓到了...")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(CutePalette.softRed)
                Text("差一點點就成功了，再試一次吧！")
                    .font(.subheadline)
                    .foregroundColor(CutePalette.textPrimary.opacity(0.7))
            }

            // 成績結算卡片
            VStack(spacing: 14) {
                HStack {
                    Text("總得分")
                        .foregroundColor(CutePalette.textPrimary.opacity(0.8))
                    Spacer()
                    Text("\(score) 分")
                        .fontWeight(.bold)
                        .foregroundColor(CutePalette.textPrimary)
                }

                Divider()

                HStack {
                    Text("花費時間")
                        .foregroundColor(CutePalette.textPrimary.opacity(0.8))
                    Spacer()
                    Text("\(elapsedSeconds) 秒")
                        .fontWeight(.bold)
                        .foregroundColor(CutePalette.textPrimary)
                }
            }
            .font(.headline)
            .padding(22)
            .background(CutePalette.cardBg)
            .cornerRadius(20)
            .shadow(
                color: CutePalette.wall.opacity(0.25),
                radius: 8,
                x: 0,
                y: 4
            )
            .padding(.horizontal, 40)

            // 重新開始按鈕
            Button(action: onRestart) {
                Text("再玩一次")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 36)
                    .padding(.vertical, 14)
                    .background(CutePalette.accentBlue)
                    .cornerRadius(25)
                    .shadow(
                        color: CutePalette.accentBlue.opacity(0.4),
                        radius: 5,
                        x: 0,
                        y: 3
                    )
            }
            .padding(.top, 8)
        }
    }
}
