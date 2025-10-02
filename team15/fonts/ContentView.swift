import SwiftUI

struct ContentView: View {
    // MARK: - State Properties
    @State private var selectedCharacter = "character1"   // Currently selected character
    @State private var showCharacterPicker = false        // Controls overlay visibility
    @State private var tappedCharacter: Int? = nil        // Track which character is being tapped
    @State private var overlayBounce = false              // Controls overlay bounce animation
    @State private var selectedButton: String? = nil      // ✅ Track which button is selected
    
    // MARK: - Custom Colors
    private let primaryColor = Color(red: 129/255, green: 204/255, blue: 187/255)   // Teal green
    private let secondaryColor = Color(red: 146/255, green: 227/255, blue: 213/255) // Lighter teal
    
    var body: some View {
        ZStack {
            // MARK: - Background
            primaryColor.ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                // MARK: Character Selection Section
                VStack(spacing: 12) {
                    Text("اختر شخصيتك:") // Choose your character
                        .font(.custom("Playpen", size: 20))
                        .foregroundColor(.white)
                    
                    Image(selectedCharacter)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                showCharacterPicker = true
                                overlayBounce = true
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                overlayBounce = false
                            }
                        }
                }
                
                // MARK: Interest Selection Section
                VStack(spacing: 10) {
                    Text("اختر اهتمامك:") // Choose your interest
                        .font(.custom("Playpen", size: 20))
                        .foregroundColor(.white)
                    
                    // First row
                    HStack(spacing: 10) {
                        glassyButton("ادبيات")    // Literature
                        glassyButton("فنونيات")   // Arts
                    }
                    
                    // Second row
                    HStack(spacing: 10) {
                        glassyButton("مطبخيات")   // Cooking
                        glassyButton("مغامرات")   // Adventures
                    }
                    
                    // Third row (wide button)
                    HStack(spacing: 10) {
                        glassyButton("عشوائيات", width: 310)  // Random
                    }
                }
            }
            .padding()
            
            // MARK: Character Picker Overlay
            if showCharacterPicker {
                ZStack {
                    Color.black.opacity(0.6)
                        .ignoresSafeArea()
                        .onTapGesture {
                            closeOverlayWithBounce()
                        }
                    
                    VStack(spacing: 20) {
                        HStack(spacing: 20) {
                            ForEach(1...4, id: \.self) { index in
                                Image("character\(index)")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 79, height: 100)
                                    .background(
                                        RadialGradient(
                                            gradient: Gradient(colors: tappedCharacter == index
                                                               ? [Color.white.opacity(0.5), primaryColor.opacity(0)]
                                                               : [Color.clear, Color.white.opacity(0.2)]),
                                            center: .center,
                                            startRadius: 0,
                                            endRadius: 80
                                        )
                                    )
                                    .cornerRadius(60)
                                    .scaleEffect(tappedCharacter == index ? 1.1 : 1.0)
                                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: tappedCharacter)
                                    .onTapGesture {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                            tappedCharacter = index
                                        }
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                                            selectedCharacter = "character\(index)"
                                            tappedCharacter = nil
                                            closeOverlayWithBounce()
                                        }
                                    }
                                    .padding(.horizontal, -6)
                            }
                        }
                    }
                    .padding()
                    .frame(width: 350, height: 150)
                    .background(
                        RadialGradient(
                            gradient: Gradient(stops: [
                                .init(color: Color.white, location: 0.0001),
                                .init(color: secondaryColor.opacity(0.8), location: 1.5),
                                .init(color: primaryColor, location: 1.0)
                            ]),
                            center: .topLeading,
                            startRadius: 0,
                            endRadius: 100
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white, lineWidth: 1.5)
                    )
                    .cornerRadius(20)
                    .shadow(radius: 10)
                    .padding(.bottom, 200)
                    .animation(.spring(response: 0.5, dampingFraction: 0.7), value: overlayBounce)
                }
            }
        }
    }
    
    // MARK: - Glassy Button Component
    private func glassyButton(_ title: String, width: CGFloat = 150) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedButton = title   // ✅ stays selected
            }
        } label: {
            Text(title)
                .font(.custom("Playpen", size: 20))
                .foregroundColor(.white)
                .frame(width: width, height: 50)
                .background(
                    Group {
                        if selectedButton == title {
                            AnyView(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.white.opacity(0.3), Color.white.opacity(0.15)]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        } else {
                            AnyView(
                                RadialGradient(
                                    gradient: Gradient(colors: [Color.white.opacity(0.3), Color.white.opacity(0)]),
                                    center: .topLeading,
                                    startRadius: 0,
                                    endRadius: 100
                                )
                            )
                        }
                    }
                )
                .cornerRadius(30)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
                .scaleEffect(selectedButton == title ? 1.07 : 1.0) // Bounce effect
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedButton)
        }
    }

    
    // MARK: - Overlay Management
    private func closeOverlayWithBounce() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            overlayBounce = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            overlayBounce = false
            withAnimation(.spring(response: 0.5, dampingFraction: 0.9)) {
                showCharacterPicker = false
            }
        }
    }
}

#Preview {
    ContentView()
}
