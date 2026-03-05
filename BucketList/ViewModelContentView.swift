//
//  ViewModelContentView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 22/02/2026.
//

import CoreLocation
import Foundation
import LocalAuthentication
import MapKit
import SwiftUI

extension ContentView {
    enum MapStyleSelection: String, CaseIterable, Identifiable {
        case standard = "Standard"
        case satellite = "Satellite"
        
        var id: String { self.rawValue }
        var mapStyle: MapStyle {
            self == Self.standard ? MapStyle.standard : MapStyle.hybrid
        }
    }
    
    @Observable
    class ViewModel {
        private(set) var locations: [Location]
        var selectedPlace: Location?
        var isUnlocked = false
        var selectedStyle = MapStyleSelection.standard
        
        var isShowingAuthenticationError = false
        var authenticationErrorTitle = ""
        var authenticationErrorMessage = ""
        
        var mapCameraPosition = MapCameraPosition.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 28.3949, longitude: 84.1240),
                span: MKCoordinateSpan.init(latitudeDelta: 10, longitudeDelta: 10)
            )
        )
        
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
        
        func authenticate() {
            let context = LAContext()
            var error: NSError?
            
            if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
                let reason = "Please authenticate yourself to unlock your places."
                
                context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                    DispatchQueue.main.async {
                        if success {
                            self.isUnlocked = true
                        }
                    }
                    
                    /*
                     Imagine a Restaurant:
                     - The Waiter (Main Thread): Talks to customers, takes orders, and clears tables. He must stay fast and available.
                     - The Chef (Background Thread): Stays in the kitchen and cooks the meal (the "heavy" work).

                     If the Chef finishes the steak, he doesn't just walk out and smash it onto the customer's table. He puts it on the "Dispatch" window and rings a bell. The Waiter then picks it up and presents it to the customer.

                     DispatchQueue.main.async is that bell. It tells the "Waiter" (the UI) that the "Meal" (the authentication result) is ready to be served.
                     */
                }
            } else {
                isShowingAuthenticationError = true
                authenticationErrorTitle = "Biometrics Unavailable"
                authenticationErrorMessage = "Touch ID or Face ID is not available on this device."
            }
        }
    }
}
