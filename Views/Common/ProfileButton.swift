import SwiftUI

struct ProfileButton: View {
	var body: some View {
		Button(action: {}) {
			Image(systemName: "person.circle.fill")
				.resizable()
				.frame(width: 32, height: 32)
				.foregroundStyle(.tint)
		}
		.buttonStyle(.plain)
	}
} 