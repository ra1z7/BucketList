//
//  MapKitDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 14/02/2026.
//

import MapKit
import SwiftUI

struct MapKitDemo: View {
    var body: some View {
        // When user taps the, the onTapGesture tracks the screen coordinates, not longitude/latitude. Solution? MapReader:
        
        MapReader { mapProxy in // MapProxy converts screen position (X, Y) to geographic coordinate (Latitude, Longitude), and vice versa
            Map()
                .onTapGesture { screenCoordinates in
                    if let tappedCoordinate = mapProxy.convert(screenCoordinates, from: .local) { // .local means: “The tap position is relative to this map’s top-left corner.”
                        print(tappedCoordinate)
                    }
                }
        }
    }
}

#Preview {
    MapKitDemo()
}
