import SwiftUI
import Photos

/// Screen 1o — the share-card composer. Renders the selected style to a 9:16 image and hands it
/// to the iOS share sheet or the photo library.
struct ShareComposerView: View {
    let payload: SharePayload
    @Environment(\.dismiss) private var dismiss

    @State private var style: ShareStyle
    @State private var shareImage: UIImage?
    @State private var showShareSheet = false
    @State private var toast: String?

    init(payload: SharePayload) {
        self.payload = payload
        let gradient = ThemeCatalog.theme(for: payload.themeKey)?.gradient ?? .dusk
        _style = State(initialValue: ShareStyle.from(gradient))
    }

    var body: some View {
        ZStack {
            Color(hex: 0x17100D).ignoresSafeArea()
            VStack(spacing: 0) {
                topBar
                Spacer(minLength: 12)
                cardPreview
                Spacer(minLength: 20)
                swatchRow
                Spacer(minLength: 20)
                buttons
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 24)

            if let toast { toastView(toast) }
        }
        .sheet(isPresented: $showShareSheet) {
            if let shareImage { ShareSheet(items: [shareImage]) }
        }
    }

    // MARK: Top bar

    private var topBar: some View {
        ZStack {
            Text("Share your word")
                .font(.custom(RootedFont.sans, size: 16).weight(.semibold))
                .foregroundStyle(Color(hex: 0xF7EEE2))
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.55))
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(Color(hex: 0xF5EADB, alpha: 0.07)))
                }
                .buttonStyle(.plain)
                Spacer()
            }
        }
    }

    // MARK: Preview

    private var cardPreview: some View {
        ShareCardView(text: payload.text, style: style)
            .overlay(alignment: .bottom) {
                Text("9:16 · INSTAGRAM STORY")
                    .font(.custom(RootedFont.sans, size: 9).weight(.medium)).tracking(1.26)
                    .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.35))
                    .padding(.bottom, 14)
            }
            .shadow(color: .black.opacity(0.55), radius: 30, y: 30)
    }

    // MARK: Style swatches

    private var swatchRow: some View {
        HStack(spacing: 10) {
            ForEach(ShareStyle.allCases) { s in
                Button { style = s } label: {
                    s.background
                        .frame(width: 52, height: 52)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(style == s ? Color(hex: 0xE9A94E) : .clear, lineWidth: 2.5))
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: Buttons

    private var buttons: some View {
        HStack(spacing: 12) {
            Button(action: shareToStories) {
                Text("Share to Stories")
                    .font(.custom(RootedFont.sans, size: 16).weight(.semibold))
                    .foregroundStyle(Color(hex: 0x241209))
                    .frame(maxWidth: .infinity).frame(height: 54)
                    .background(LinearGradient.goldButton)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)

            Button(action: saveImage) {
                Text("Save image")
                    .font(.custom(RootedFont.sans, size: 16).weight(.medium))
                    .foregroundStyle(Color(hex: 0xF5EADB))
                    .frame(maxWidth: .infinity).frame(height: 54)
                    .background(Color(hex: 0xF5EADB, alpha: 0.07))
                    .overlay(Capsule().stroke(Color(hex: 0xF5EADB, alpha: 0.16), lineWidth: 1))
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
    }

    private func toastView(_ message: String) -> some View {
        Text(message)
            .font(.custom(RootedFont.sans, size: 14).weight(.medium))
            .foregroundStyle(Color(hex: 0xF7EEE2))
            .padding(.horizontal, 18).padding(.vertical, 12)
            .background(Capsule().fill(Color(hex: 0x2A1B15))
                .overlay(Capsule().stroke(Color(hex: 0xF5EADB, alpha: 0.15), lineWidth: 1)))
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 100)
            .transition(.opacity)
    }

    // MARK: Render + actions

    @MainActor private func render() -> UIImage? {
        let renderer = ImageRenderer(
            content: ShareCardView(text: payload.text, style: style).frame(width: 252, height: 448)
        )
        renderer.scale = 1080.0 / 252.0
        return renderer.uiImage
    }

    private func shareToStories() {
        guard let image = render() else { return }
        shareImage = image
        showShareSheet = true
    }

    private func saveImage() {
        guard let image = render() else { return }
        PHPhotoLibrary.shared().performChanges {
            PHAssetChangeRequest.creationRequestForAsset(from: image)
        } completionHandler: { success, _ in
            Task { @MainActor in
                showToast(success ? "Saved to Photos" : "Couldn\u{2019}t save — check Photos access")
            }
        }
    }

    @MainActor private func showToast(_ message: String) {
        withAnimation { toast = message }
        Task {
            try? await Task.sleep(nanoseconds: 1_700_000_000)
            withAnimation { toast = nil }
        }
    }
}

#Preview {
    ShareComposerView(payload: SharePayload(
        text: "You are allowed to take up space, unapologetically.",
        themeKey: "joy_rest"
    ))
    .preferredColorScheme(.dark)
}
