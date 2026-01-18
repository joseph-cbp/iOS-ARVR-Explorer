//
//  InputHandler.swift
//  iOS-ARVR-Explorer
//
//  Created by Joseph Carlos Bezerra Pereira on 16/01/26.
//
import RealityKit
import ARExplorer

class SceneManager {
    private weak var arView: ARView?
    private var anchor: AnchorEntity?
    private var rootScene: Entity?
    
    init(arView: ARView){
        self.arView = arView
    }
    
    func setupScene() async {
        guard let arView = arView else { return }
        anchor = AnchorEntity(plane: .horizontal)
        arView.scene.addAnchor(anchor!)
        await loadAssets()
    }
    
    func loadAssets() async {
        guard let scene = await ARExplorer.entity(named: "Scene") else { return }
        self.rootScene = scene
        anchor?.addChild(scene)
    }
}
