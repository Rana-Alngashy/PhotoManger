import SwiftUI

/// A compact control with up/down arrows for cycling through string options.
struct ArrowStepper<Option: Hashable & Identifiable>: View {
    let title: String
    let options: [Option]
    @Binding var selection: Option
    let subtitleProvider: (Option) -> String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "drop")
                .foregroundStyle(.white.opacity(0.9))
                .frame(width: 20)
                .opacity(title.lowercased().contains("water") ? 1 : 0) // simple glyph hint
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.9))
                Text(subtitleProvider(selection))
                    .font(.callout)
                    .foregroundStyle(.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(spacing: 10) {
                Button(action: selectPrevious) {
                    Image(systemName: "chevron.up")
                        .font(.callout.weight(.bold))
                        .foregroundStyle(.white)
                        .frame(width: 28, height: 28)
                        .background(.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                Button(action: selectNext) {
                    Image(systemName: "chevron.down")
                        .font(.callout.weight(.bold))
                        .foregroundStyle(.white)
                        .frame(width: 28, height: 28)
                        .background(.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color.white.opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
    
    private func selectPrevious() {
        guard let idx = options.firstIndex(of: selection) else { return }
        let newIndex = (idx - 1 + options.count) % options.count
        selection = options[newIndex]
    }
    
    private func selectNext() {
        guard let idx = options.firstIndex(of: selection) else { return }
        let newIndex = (idx + 1) % options.count
        selection = options[newIndex]
    }
}
