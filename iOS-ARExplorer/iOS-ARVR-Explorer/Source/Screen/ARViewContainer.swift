//
//  ARViewContainer.swift
//  iOS-ARVR-Explorer
//
//  Created by Joseph Carlos Bezerra Pereira on 16/01/26.
//
import SwiftUI
import RealityKit

struct ARViewContainer: UIViewRepresentable {
    @ObservedObject var viewModel: ARViewModel
    
    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero)
        viewModel.setup(arView: arView)
        return arView
    }
    
    func updateUIView(_ uiView: ARView, context: Context) {
        
    }
}
