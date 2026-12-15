//
//  BackgroundMusicManager.swift
//  #6-game
//

import AVFoundation
import Foundation

/// 管理遊戲背景音樂的循環播放
final class BackgroundMusicManager {
    static let shared = BackgroundMusicManager()

    private var audioPlayer: AVAudioPlayer?

    private init() {}

    /// 載入並開始循環播放背景音樂
    func start() {
        if audioPlayer?.isPlaying == true {
            return
        }

        if audioPlayer == nil {
            configureAudioSession()

            guard
                let url = Bundle.main.url(
                    forResource: "bgm",
                    withExtension: "mp3"
                )
            else {
                return
            }

            do {
                let player = try AVAudioPlayer(contentsOf: url)
                player.numberOfLoops = -1  // 無限循環播放
                player.prepareToPlay()
                audioPlayer = player
            } catch {
                return
            }
        }

        audioPlayer?.play()
    }

    private func configureAudioSession() {
        #if !os(macOS)
            do {
                let session = AVAudioSession.sharedInstance()
                try session.setCategory(.ambient, mode: .default)
                try session.setActive(true)
            } catch {
                // 若音訊工作階段設定失敗，仍嘗試繼續播放
            }
        #endif
    }
}
