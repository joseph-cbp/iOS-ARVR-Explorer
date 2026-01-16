import Foundation
import RealityKit

public let aRExplorerBundle = Bundle.module

public func entity(named name: String) async -> Entity? {
    do {
        return try await Entity(named: name, in: aRExplorerBundle)

    } catch is CancellationError {
        return nil

    } catch let error {
        fatalError("Failed to load \(name): \(error)")
    }
}
