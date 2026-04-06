import SwiftUI

@main
struct MealSwipeApp: App {
    @State private var store = RecipeStore()
    @State private var subscriptions = SubscriptionManager()
    @State private var showSplash = true
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            ZStack {
                if hasCompletedOnboarding {
                    ContentView()
                        .environment(store)
                        .environment(subscriptions)
                        .preferredColorScheme(.dark)
                        .task {
                            await subscriptions.loadProducts()
                            await subscriptions.updatePurchasedProducts()
                        }
                        .task {
                            await subscriptions.listenForTransactions()
                        }
                } else {
                    OnboardingView()
                        .environment(store)
                        .environment(subscriptions)
                        .preferredColorScheme(.dark)
                }

                if showSplash {
                    LaunchSplashView()
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                    withAnimation(.easeOut(duration: 0.35)) {
                        showSplash = false
                    }
                }
            }
        }
    }
}

struct LaunchSplashView: View {
    var body: some View {
        ZStack {
            Color(red: 1.0, green: 0.420, blue: 0.208) // #FF6B35
                .ignoresSafeArea()
            Text("MealSwipe")
                .font(.system(size: 44, weight: .heavy))
                .foregroundStyle(.white)
        }
    }
}
