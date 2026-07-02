//
//  ContentView.swift
//  sdkbrownfield
//
//  Created by Kudo Chien on 2026/7/1.
//

import SwiftUI
import subapp1brownfield

struct ContentView: View {
  @State private var showReactNative = false

  var body: some View {
    VStack {
      Image(systemName: "globe")
        .imageScale(.large)
        .foregroundStyle(.tint)
      Text("Hello, world!")
      Button("Open React Native") {
        showReactNative = true
      }
      .fullScreenCover(isPresented: $showReactNative) {
        ReactNativeView(moduleName: "main")
      }
    }
    .padding()
  }
}

#Preview {
  ContentView()
}
