// SPDX-License-Identifier: GPL-2.0-or-later
// Copyright (C) 2025 Colin Rafferty <colin@rafferty.net>

import SwiftUI

struct StairwellBotView: View {
    @EnvironmentObject var service: RecurseService
    @State var control = BotControl(name: "StairwellBot")

    var body: some View {
        BotView(control: control) {
            Text("1. Climb to the 4th floor.")
            HStack {
                Text("2. Tap")
                BotButtonView("Open Says Me!", control: control) {
                    try await service.stairwellBuzz()
                }
            }
            Text("3. Push the door open.")
            Text("4. Welcome!")
        }
        Text("StairwellBotView")
    }
}

#Preview {
    TabView {
        StairwellBotView()
            .environmentObject({
                let r = RecurseService()
                r.doorbotStatus = .unknown
                return r
            }())
            .tabItem {
                Label("unknown", systemImage: "magnifyingglass.circle.fill")
            }
        StairwellBotView()
            .environmentObject({
                let r = RecurseService()
                r.doorbotStatus = .good
                return r
            }())
            .tabItem {
                Label("good", systemImage: "magnifyingglass.circle.fill")
            }
        StairwellBotView()
            .environmentObject({
                let r = RecurseService()
                r.doorbotStatus = .bad("some problem")
                return r
            }())
            .tabItem {
                Label("bad", systemImage: "magnifyingglass.circle.fill")
            }
    }
}
