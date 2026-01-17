//
//  ARViewModel.swift
//  iOS-ARVR-Explorer
//
//  Created by Joseph Carlos Bezerra Pereira on 16/01/26.
//
import SwiftUI
import RealityKit
import Combine

class ARViewModel: ObservableObject {
    @Published var selectedEntity: Entity? = nil
    
    private(set) var arView: ARView?
    private(set) var sceneManager: SceneManager?
    
    func setup(arView: ARView) {
        self.arView = arView
        self.sceneManager = SceneManager(arView: arView)
        Task{
            await sceneManager?.setupScene()
        }
    }
}
