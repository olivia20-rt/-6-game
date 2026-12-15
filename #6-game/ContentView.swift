import Combine
import SwiftUI

struct ContentView: View {
    // 10x10 的環狀迷宮（有路可以繞開貓咪，不會被逼進死路）
    let initialMap: [[Int]] = [
        [0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        [0, 3, 1, 1, 1, 0, 1, 1, 2, 0],
        [0, 1, 0, 0, 1, 0, 1, 0, 1, 0],
        [0, 1, 1, 2, 1, 1, 1, 0, 1, 0],
        [0, 0, 1, 0, 0, 1, 0, 0, 1, 0],
        [0, 1, 1, 1, 1, 1, 1, 1, 1, 0],
        [0, 1, 0, 0, 1, 0, 0, 0, 1, 0],
        [0, 1, 2, 0, 1, 1, 1, 2, 1, 0],
        [0, 1, 1, 1, 1, 0, 1, 1, 3, 0],
        [0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ]

    @State private var grid: [[CellType]] = []
    @State private var mousePos = (row: 1, col: 1)

    // 三隻貓的初始位置（分布在三個角落）
    @State private var cat1Pos = (row: 1, col: 8)
    @State private var cat2Pos = (row: 8, col: 1)
    @State private var cat3Pos = (row: 8, col: 8)

    @State private var score = 0
    @State private var hearts = 3
    @State private var elapsedSeconds = 0
    @State private var gameState: GameState = .playing

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            CutePalette.background.ignoresSafeArea()

            if gameState == .playing {
                VStack(spacing: 18) {
                    // 頂部狀態列
                    HStack {
                        HStack(spacing: 6) {
                            ForEach(0..<3, id: \.self) { index in
                                Image(
                                    systemName: index < hearts
                                        ? "heart.fill" : "heart"
                                )
                                .foregroundColor(CutePalette.softRed)
                            }
                        }
                        Spacer()
                        Text("分數 \(score)")
                            .fontWeight(.semibold)
                            .foregroundColor(CutePalette.textPrimary)
                        Spacer()
                        Text("\(elapsedSeconds)s")
                            .fontWeight(.semibold)
                            .foregroundColor(CutePalette.textPrimary)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(CutePalette.cardBg)
                    .cornerRadius(20)
                    .shadow(
                        color: CutePalette.wall.opacity(0.2),
                        radius: 5,
                        x: 0,
                        y: 2
                    )
                    .padding(.horizontal, 24)

                    // 10x10 迷宮區域
                    if !grid.isEmpty {
                        MazeBoardView(
                            grid: grid,
                            mousePos: mousePos,
                            cat1Pos: cat1Pos,
                            cat2Pos: cat2Pos,
                            cat3Pos: cat3Pos
                        )
                    }

                    // 方向控制鍵
                    VStack(spacing: 8) {
                        directionButton(icon: "arrow.up", dRow: -1, dCol: 0)
                        HStack(spacing: 36) {
                            directionButton(
                                icon: "arrow.left",
                                dRow: 0,
                                dCol: -1
                            )
                            directionButton(
                                icon: "arrow.right",
                                dRow: 0,
                                dCol: 1
                            )
                        }
                        directionButton(icon: "arrow.down", dRow: 1, dCol: 0)
                    }
                }
            } else {
                GameResultView(
                    gameState: gameState,
                    score: score,
                    elapsedSeconds: elapsedSeconds,
                    onRestart: resetGame
                )
            }
        }
        .onAppear {
            resetGame()
            BackgroundMusicManager.shared.start()
        }
        .onReceive(timer) { _ in
            if gameState == .playing {
                elapsedSeconds += 1
                // 每秒讓三隻貓各自移動一步
                cat1Pos = moveCatSmartly(from: cat1Pos)
                cat2Pos = moveCatSmartly(from: cat2Pos)
                cat3Pos = moveCatSmartly(from: cat3Pos)
                checkCatCollision()
            }
        }
    }

    func directionButton(icon: String, dRow: Int, dCol: Int) -> some View {
        Button(action: { moveMouse(dRow: dRow, dCol: dCol) }) {
            Image(systemName: icon)
                .font(.title2.bold())
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(CutePalette.accentBlue)
                .clipShape(Circle())
                .shadow(
                    color: CutePalette.accentBlue.opacity(0.35),
                    radius: 4,
                    x: 0,
                    y: 3
                )
        }
    }

    func moveMouse(dRow: Int, dCol: Int) {
        let newRow = mousePos.row + dRow
        let newCol = mousePos.col + dCol

        if newRow >= 0 && newRow < grid.count && newCol >= 0
            && newCol < grid[0].count
        {
            if grid[newRow][newCol] != .wall {
                mousePos = (newRow, newCol)
                checkCellEvents()
                checkCatCollision()
            }
        }
    }

    func checkCellEvents() {
        let currentCell = grid[mousePos.row][mousePos.col]

        if currentCell == .cheese {
            score += 10
            grid[mousePos.row][mousePos.col] = .empty
        } else if currentCell == .bigCheese {
            score += 50
            grid[mousePos.row][mousePos.col] = .empty
        }

        var hasRemainingCheese = false
        for row in grid {
            for cell in row {
                if cell == .cheese || cell == .bigCheese {
                    hasRemainingCheese = true
                }
            }
        }

        if hasRemainingCheese == false {
            gameState = .victory
        }
    }

    func checkCatCollision() {
        // 【if-else 判斷】檢查老鼠是否碰到三隻貓中的任何一隻
        let hitCat1 =
            (mousePos.row == cat1Pos.row && mousePos.col == cat1Pos.col)
        let hitCat2 =
            (mousePos.row == cat2Pos.row && mousePos.col == cat2Pos.col)
        let hitCat3 =
            (mousePos.row == cat3Pos.row && mousePos.col == cat3Pos.col)

        if hitCat1 || hitCat2 || hitCat3 {
            hearts -= 1

            if score >= 30 {
                score -= 30
            } else {
                score = 0
            }

            if hearts <= 0 {
                gameState = .gameOver
            } else {
                // 送回左上角起點，同時把可能堵在門口的貓稍微彈開
                mousePos = (1, 1)
            }
        }
    }

    // 貓咪移動邏輯（會稍微往老鼠方向追）
    func moveCatSmartly(from pos: (row: Int, col: Int)) -> (row: Int, col: Int)
    {
        let directions = [(-1, 0), (1, 0), (0, -1), (0, 1)]
        var validMoves: [(row: Int, col: Int)] = []

        // 1. 先用 if 篩選出所有「沒有撞牆」的可走格子
        for dir in directions {
            let nextRow = pos.row + dir.0
            let nextCol = pos.col + dir.1
            if nextRow >= 0 && nextRow < grid.count && nextCol >= 0
                && nextCol < grid[0].count
            {
                if grid[nextRow][nextCol] != .wall {
                    validMoves.append((nextRow, nextCol))
                }
            }
        }

        if validMoves.isEmpty {
            return pos
        }

        // 2. 用 if-else 決定這一步要「認真追老鼠 (20%)」還是「隨便逛逛 (80%)」
        let chance = Int.random(in: 1...100)
        if chance <= 20 {
            // 找出離老鼠距離最近的那一格
            var bestMove = validMoves[0]
            var shortestDistance =
                abs(bestMove.row - mousePos.row)
                + abs(bestMove.col - mousePos.col)

            for move in validMoves {
                let dist =
                    abs(move.row - mousePos.row) + abs(move.col - mousePos.col)
                if dist < shortestDistance {
                    shortestDistance = dist
                    bestMove = move
                }
            }
            return bestMove
        } else {
            // 隨機挑一個可走的格子
            return validMoves.randomElement() ?? pos
        }
    }

    func resetGame() {
        var newGrid: [[CellType]] = []
        for row in initialMap {
            var newRow: [CellType] = []
            for val in row {
                if val == 0 {
                    newRow.append(.wall)
                } else if val == 1 {
                    newRow.append(.cheese)
                } else if val == 2 {
                    newRow.append(.bigCheese)
                } else {
                    newRow.append(.empty)
                }
            }
            newGrid.append(newRow)
        }
        grid = newGrid
        mousePos = (1, 1)
        cat1Pos = (1, 8)
        cat2Pos = (8, 1)
        cat3Pos = (8, 8)
        score = 0
        hearts = 3
        elapsedSeconds = 0
        gameState = .playing
    }
}

#Preview {
    ContentView()
}
