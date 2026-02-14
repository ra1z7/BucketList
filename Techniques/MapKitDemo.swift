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
        /*
        Map()
        // .mapStyle() Changes appearance
            .mapStyle(.imagery) // Satellite view
            .mapStyle(.hybrid) // Satellite with place names
            .mapStyle(.hybrid(elevation: .realistic)) // 3D Satellite view
        */
        
        // Map(interactionModes: .zoom) // User can only zoom
        Map(interactionModes: []) // Disabl all interaction
    }
}

#Preview {
    MapKitDemo()
}
