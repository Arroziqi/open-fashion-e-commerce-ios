//
//  open_fashionApp.swift
//  open-fashion
//
//  Created by tpcahmad5054 on 23/09/26.
//

import SwiftUI

@main
struct OpenFashionApp: App {
    init() {
        FontLoader.registerBundledFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}