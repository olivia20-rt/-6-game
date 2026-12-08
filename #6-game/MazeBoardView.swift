//
//  MazeBoardView.swift
//  #6-game
//
//  Created by 115-1student20 on 2026/12/8.
//

import SwiftUI

struct MazeBoardView: View {
    let grid: [[CellType]]
    let mousePos: (row: Int, col: Int)
    // 接收三隻貓的位置
    let cat1Pos: (row: Int, col: Int)
    let cat2Pos: (row: Int, col: Int)
    let cat3Pos: (row: Int, col: Int)
    
    var body: some View {
        VStack(spacing: 3) {
            ForEach(0..<grid.count, id: \.self) { r in
                HStack(spacing: 3) {
                    ForEach(0..<grid[r].count, id: \.self) { c in
                        cellView(row: r, col: c)
                            .frame(width: 32, height: 32)
                    }
                }
            }
        }
        .padding(10)
        .background(CutePalette.cardBg)
        .cornerRadius(18)
        .shadow(color: CutePalette.wall.opacity(0.25), radius: 8, x: 0, y: 4)
    }

    @ViewBuilder
    private func cellView(row r: Int, col c: Int) -> some View {
        ZStack {
            // 格子背景
            if grid[r][c] == .wall {
                RoundedRectangle(cornerRadius: 6)
                    .fill(CutePalette.wall)
            } else {
                RoundedRectangle(cornerRadius: 6)
                    .fill(CutePalette.floor)
            }

            // 繪製起司
            if grid[r][c] == .cheese {
                
                Circle()
                    .fill(CutePalette.softYellow)
                    .frame(width: 10, height: 10)
            } else if grid[r][c] == .bigCheese {
                
                Circle()
                    .fill(CutePalette.softOrange)
                    .frame(width: 18, height: 18)
            }

            // 繪製 Q版老鼠大頭
            if mousePos.row == r && mousePos.col == c {
                CuteMouseHeadView()
                    .padding(1)
            }

            // 繪製三隻不同花色的 Q版貓咪大頭
            if cat1Pos.row == r && cat1Pos.col == c {
                CuteCatHeadView(style: .orangeTabby)
                    .padding(1)
            }
            if cat2Pos.row == r && cat2Pos.col == c {
                CuteCatHeadView(style: .blackCat)
                    .padding(1)
            }
            if cat3Pos.row == r && cat3Pos.col == c {
                CuteCatHeadView(style: .calico)
                    .padding(1)
            }
        }
    }
}
