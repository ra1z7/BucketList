//
//  MapKitDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 14/02/2026.
//

import MapKit
import SwiftUI

struct MapKitDemo: View {
    @State private var markerPosition: CLLocationCoordinate2D?
    
    var body: some View {
        MapReader { mapProxy in
            Map {
                if let markerPosition {
                    Marker("I'm Here", coordinate: markerPosition)
                }
            }
            .onTapGesture { screenCoordinates in
                if let tappedLocation = mapProxy.convert(screenCoordinates, from: .local) {
                    markerPosition = tappedLocation
                }
            }
        }
    }
}

#Preview {
    MapKitDemo()
}
