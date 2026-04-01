//
//  ContentView.swift
//  FocusMode
//
//  Created by AI Agent on 2026-03-29.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedDuration: Int = 25
    @State private var isRunning: Bool = false
    @State private var timeRemaining: Int = 25 * 60
    @State private var showCompleted = false
    
    let durations = [15, 25, 45, 60]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 40) {
                // 时间显示
                VStack(spacing: 8) {
                    Text(formatTime(timeRemaining))
                        .font(.system(size: 80, weight: .bold, design: .monospaced))
                        .foregroundColor(isRunning ? .blue : .primary)
                    
                    Text(isRunning ? "专注中..." : "准备专注")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 40)
                
                // 时长选择
                VStack(alignment: .leading, spacing: 12) {
                    Text("专注时长")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 12) {
                        ForEach(durations, id: \.self) { duration in
                            Button(action: {
                                if !isRunning {
                                    selectedDuration = duration
                                    timeRemaining = duration * 60
                                }
                            }) {
                                Text("\(duration)分钟")
                                    .font(.headline)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(selectedDuration == duration ? Color.blue : Color(.systemGray5))
                                    .foregroundColor(selectedDuration == duration ? .white : .primary)
                                    .cornerRadius(8)
                            }
                            .disabled(isRunning)
                        }
                    }
                }
                .padding(.horizontal)
                
                // 控制按钮
                VStack(spacing: 16) {
                    Button(action: toggleTimer) {
                        Label(isRunning ? "暂停" : "开始专注", systemImage: isRunning ? "pause.fill" : "play.fill")
                            .font(.headline)
                            .padding()
                            .frame(width: 200)
                            .background(isRunning ? Color.orange : Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    
                    Button(action: resetTimer) {
                        Label("重置", systemImage: "arrow.counterclockwise")
                            .font(.headline)
                            .padding()
                            .frame(width: 200)
                            .background(Color(.systemGray5))
                            .foregroundColor(.primary)
                            .cornerRadius(12)
                    }
                }
                
                Spacer()
            }
            .navigationTitle("专注模式")
            .onChange(of: isRunning) { newValue in
                if newValue {
                    startTimer()
                }
            }
        }
    }
    
    func formatTime(_ seconds: Int) -> String {
        let mins = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", mins, secs)
    }
    
    func toggleTimer() {
        isRunning.toggle()
    }
    
    func resetTimer() {
        isRunning = false
        timeRemaining = selectedDuration * 60
    }
    
    func startTimer() {
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                timer.invalidate()
                isRunning = false
                showCompleted = true
            }
        }
    }
}

#Preview {
    ContentView()
}
