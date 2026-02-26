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
        private(set) var locations = [Location]()
        var selectedPlace: Location?
        
        func addLocation(at coordinate: CLLocationCoordinate2D) {
            let newLocation = Location(id: UUID(), name: "New Location", description: "", latitude: coordinate.latitude, longitude: coordinate.longitude)
            locations.append(newLocation)
        }
        
        func updateLocation(to newLocation: Location) {
            guard let selectedPlace else { return }
            
            if let index = locations.firstIndex(of: selectedPlace) {
                locations[index] = newLocation
            }
        }
    }
}
