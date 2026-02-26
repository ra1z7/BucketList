//
//  ViewModelContentView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 22/02/2026.
//

import CoreLocation
import Foundation

extension ContentView {
    @Observable
    class ViewModel {
        private(set) var locations: [Location]
        var selectedPlace: Location?
        
        let pathToSave = URL.documentsDirectory.appending(path: "SavedPlaces")
        
        init() {
            do {
                let savedData = try Data(contentsOf: pathToSave)
                locations = try JSONDecoder().decode([Location].self, from: savedData)
            } catch {
                locations = []
            }
        }
        
        func savePermanently() {
            do {
                let encodedData = try JSONEncoder().encode(locations)
                try encodedData.write(to: pathToSave, options: [.atomic, .completeFileProtection])
            } catch {
                print("Couldn't Save Data: \(error.localizedDescription)")
            }
        }
        
        func addLocation(at coordinate: CLLocationCoordinate2D) {
            let newLocation = Location(id: UUID(), name: "New Location", description: "", latitude: coordinate.latitude, longitude: coordinate.longitude)
            locations.append(newLocation)
            savePermanently()
        }
        
        func updateLocation(to newLocation: Location) {
            guard let selectedPlace else { return }
            
            if let index = locations.firstIndex(of: selectedPlace) {
                locations[index] = newLocation
                savePermanently()
            }
        }
    }
}
