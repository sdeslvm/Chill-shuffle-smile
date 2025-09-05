import Foundation
import SwiftUI

struct ChillEntryScreen: View {
    @StateObject private var loader: ChillWebLoader

    init(loader: ChillWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            ChillWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                ChillProgressIndicator(value: percent)
            case .failure(let err):
                ChillErrorIndicator(err: err)
            case .noConnection:
                ChillOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct ChillProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            ChillLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct ChillErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct ChillOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
