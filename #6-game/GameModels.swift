//
//  GameModels.swift
//  #6-game
//
//  Created by 115-1student20 on 2026/12/8.
//

import SwiftUI

// 定義地圖上每個格子的狀態
enum CellType {
    case wall       // 牆壁
    case empty      // 空地
    case cheese     // 小起司
    case bigCheese  // 大起司
}

// 定義遊戲狀態
enum GameState {
    case playing    // 遊戲中
    case gameOver   // 愛心用光失敗
    case victory    // 全部吃完過關
}

// 專屬低飽和可愛風色票
struct CutePalette {
    static let background = Color(red: 0.98, green: 0.96, blue: 0.92)     // 溫柔奶油白背景
    static let cardBg = Color(red: 1.0, green: 0.99, blue: 0.97)          // 牛奶卡片白
    static let wall = Color(red: 0.84, green: 0.77, blue: 0.69)           // 淺奶茶燕麥牆壁
    static let floor = Color(red: 0.96, green: 0.94, blue: 0.89)          // 柔霧米色地板
    static let textPrimary = Color(red: 0.36, green: 0.31, blue: 0.28)    // 溫潤可可色文字
    static let accentBlue = Color(red: 0.65, green: 0.78, blue: 0.86)     // 寶寶莫蘭迪藍（按鈕）
    static let softRed = Color(red: 0.92, green: 0.55, blue: 0.55)        // 蜜桃粉紅（愛心/警示）
    static let softYellow = Color(red: 0.96, green: 0.84, blue: 0.52)     // 奶油起司黃
    static let softOrange = Color(red: 0.94, green: 0.70, blue: 0.48)     // 焦糖布丁橘
}
