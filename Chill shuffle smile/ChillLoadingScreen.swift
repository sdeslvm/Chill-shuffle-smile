import SwiftUI

// MARK: - Протоколы для улучшения расширяемости

protocol ChillProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol ChillBackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Расширенная структура загрузки

struct ChillLoadingOverlay: View, ChillProgressDisplayable {
    let progress: Double
    @State private var pulse = false
    @State private var rotation: Double = 0
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Новый фон: цвет + анимированные круги
                Color(hex: "#66D3C7")
                    .ignoresSafeArea()
                // Анимированные круги
                ForEach(0..<8) { i in
                    Circle()
                        .fill(
                            RadialGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0.18),
                                    Color.white.opacity(0.04),
                                    Color.clear
                                ]),
                                center: .center,
                                startRadius: 0,
                                endRadius: geo.size.width * 0.22 + CGFloat(i) * 12
                            )
                        )
                        .frame(width: geo.size.width * 0.44 + CGFloat(i) * 24,
                               height: geo.size.width * 0.44 + CGFloat(i) * 24)
                        .scaleEffect(pulse ? 1.08 - CGFloat(i) * 0.01 : 0.92 + CGFloat(i) * 0.01)
                        .rotationEffect(.degrees(rotation + Double(i) * 36))
                        .opacity(0.7 - Double(i) * 0.07)
                        .animation(
                            Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true),
                            value: pulse
                        )
                }
                // Центральный логотип с пульсацией
                VStack(spacing: 18) {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width * 0.32)
                        .scaleEffect(pulse ? 1.07 : 0.93)
                        .shadow(color: .white.opacity(0.22), radius: 24, y: 0)
                        .shadow(color: .black.opacity(0.12), radius: 12, y: 4)
                        .animation(
                            Animation.easeInOut(duration: 1.2).repeatForever(autoreverses: true),
                            value: pulse
                        )
                    // Прогресс в процентах с необычным стилем
                    Text("\(progressPercentage)%")
                        .font(.system(size: 38, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.white, Color(hex: "#0A8F8C")],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: .black.opacity(0.18), radius: 2, y: 2)
                        .padding(.top, 8)
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
            .onAppear {
                pulse = true
                withAnimation(Animation.linear(duration: 6.0).repeatForever(autoreverses: false)) {
                    rotation = 360
                }
            }
        }
    }
}

// MARK: - Фоновые представления

struct ChillBackground: View, ChillBackgroundProviding {
    func makeBackground() -> some View {
        Color(hex: "#66D3C7")
            .ignoresSafeArea()
    }

    var body: some View {
        makeBackground()
    }
}

// MARK: - Превью

#Preview("Vertical") {
    ChillLoadingOverlay(progress: 0.2)
}

#Preview("Horizontal") {
    ChillLoadingOverlay(progress: 0.2)
        .previewInterfaceOrientation(.landscapeRight)
}
