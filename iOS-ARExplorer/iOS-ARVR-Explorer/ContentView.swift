//
//  ContentView.swift
//  iOS-ARVR-Explorer
//
//  Created by Joseph Carlos Bezerra Pereira on 11/01/26.
//

import SwiftUI
import RealityKit
import ARExplorer

struct ContentView : View {
    @StateObject var viewModel: ARViewModel = ARViewModel()
    var body: some View {
        ARViewContainer(viewModel: viewModel)
    }

}

#Preview {
    ContentView()
}
