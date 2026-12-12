Алексей Фитисов, сегодня в 5:49
import SwiftUI

struct ESPConfig {
    var box = true
    var name = true
    var hp = true
    var distance = true
    var skeleton = false
}

struct ContentView: View {

    @State private var menuOpened = false
    @State private var injected = false
    @State private var config = ESPConfig()

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 18) {

                Text("XEL0Y")
                    .font(.system(size: 38, weight: .black))
                    .foregroundColor(.purple)

                Text("PURPLE ESP")
                    .font(.caption)
                    .foregroundColor(.gray)

                Text("ESP PREVIEW")
                    .foregroundColor(.purple)
                    .font(.headline)

                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.purple.opacity(0.15))
                    .frame(height: 270)
                    .overlay {
                        VStack(spacing: 12) {
                            Image(systemName: "person.fill")
                                .font(.system(size: 65))
                                .foregroundColor(.purple)

                            Text("PLAYER")

                            Text("HP: 100")
                                .foregroundColor(.green)

                            Text("DISTANCE: 25M")
                                .foregroundColor(.white)
                        }
                    }

                Text("XEL0Y PROJECT")
                    .foregroundColor(.gray)

                Spacer()
            }
            .padding(.top, 40)
            .padding()
        }
        .overlay(alignment: .bottomTrailing) {

            VStack(alignment: .trailing, spacing: 12) {

                if menuOpened {
                    menu
                        .transition(
                            .scale.combined(with: .opacity)
                        )
                }

                Button {
                    withAnimation(.spring()) {
                        menuOpened.toggle()
                    }
                } label: {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 25, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 62, height: 62)
                        .background(Color.purple)
                        .clipShape(Circle())
                        .shadow(
                            color: .purple.opacity(0.7),
                            radius: 12
                        )
                }
            }
            .padding(20)
        }
        .preferredColorScheme(.dark)
    }

    var menu: some View {

        VStack(alignment: .leading, spacing: 14) {

            Text("XEL0Y MENU")
                .font(.headline)
                .foregroundColor(.purple)

            Divider()

            toggleRow("ESP BOX", value: $config.box)
            toggleRow("PLAYER NAME", value: $config.name)
            toggleRow("HEALTH", value: $config.hp)
            toggleRow("DISTANCE", value: $config.distance)
            toggleRow("SKELETON", value: $config.skeleton)

            Button {
                injected.toggle()
            } label: {
                Text(injected ? "STOP" : "INJECT")
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(12)
            }

            Text(injected ? "STATUS: ACTIVE" : "STATUS: READY")
                .font(.caption)
                .foregroundColor(
                    injected ? .green : .gray
                )
        }
        .padding()
        .frame(width: 245)
        .background(Color.black)
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.purple, lineWidth: 2)
        }
        .cornerRadius(18)
    }

    func toggleRow(
        _ title

Алексей Фитисов, сегодня в 5:49
String,
        value: Binding<Bool>
    ) -> some View {

        HStack {
            Text(title)
                .foregroundColor(.white)

            Spacer()

            Toggle("", isOn: value)
                .labelsHidden()
                .tint(.purple)
        }
    }
}: