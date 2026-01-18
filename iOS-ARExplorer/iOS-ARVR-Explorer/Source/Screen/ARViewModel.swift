//
//  ARViewModel.swift
//  iOS-ARVR-Explorer
//
//  Created by Joseph Carlos Bezerra Pereira on 16/01/26.
//
import SwiftUI
import RealityKit
import Combine
import ARKit

class ARViewModel: NSObject, ObservableObject {
    @Published var selectedEntity: Entity? = nil
    
    private(set) var arView: ARView?
    private(set) var sceneManager: SceneManager?
    
    func setup(arView: ARView) {
        self.arView = arView
        self.arView?.session.delegate = self
        self.sceneManager = SceneManager(arView: arView)
        Task{
            await sceneManager?.setupScene()
        }
        setupGesture()
    }
    // Separar em uma Classe de GestureManager ou Colocar no SceneManager
    private func setupGesture(){
        arView?.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(handleTapGesture)))
    }
}

extension ARViewModel: ARSessionDelegate {
    @objc
    func handleTapGesture(_ gesture: UITapGestureRecognizer) {
        NSLog("Entrei no Handle Tap")
        guard let arView = arView else { return }
        
        let location = gesture.location(in: arView)
        
        if let entity = arView.entity(at: location) as? ModelEntity{
            let material = SimpleMaterial(color: .blue, isMetallic: false)
            entity.model?.materials = [material]
        }
    }
}
