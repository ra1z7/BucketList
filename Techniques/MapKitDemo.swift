//
//  MapKitDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 14/02/2026.
//

import MapKit
import SwiftUI

struct MapKitDemo: View {
    /*
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 51.507222, longitude: -0.1275),
            span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
        )
    )
     */
    
    struct Location: Identifiable {
        let id = UUID()
        let name: String
        let coordinate: CLLocationCoordinate2D
    }
    
    let locations = [
        Location(name: "Buckingham Palace", coordinate: CLLocationCoordinate2D(latitude: 51.501, longitude: -0.141)),
        Location(name: "Tower of London", coordinate: CLLocationCoordinate2D(latitude: 51.508, longitude: -0.076))
    ]
    
    var body: some View {
        Map {
            ForEach(locations) { location in
                // Marker(location.name, coordinate: location.coordinate) // System red pin marker, for custom appearance, use Annotations:
                
                Annotation(location.name, coordinate: location.coordinate) {
                    // Lets you use any SwiftUI view
                    Text(location.name)
                        .font(.caption)
                        .padding(10)
                        .background(.blue.gradient)
                        .foregroundStyle(.white)
                        .clipShape(.capsule)
                }
                .annotationTitles(.hidden)
            }
        }
        
        /*
        Map()
        // .mapStyle() Changes appearance
            .mapStyle(.imagery) // Satellite view
            .mapStyle(.hybrid) // Satellite with place names
            .mapStyle(.hybrid(elevation: .realistic)) // 3D Satellite view
        
        Map(interactionModes: .zoom) // User can only zoom
        Map(interactionModes: []) // Disabl all interaction
        */
        
        /*
        let position = MapCameraPosition.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D( // Center coordinate
                    latitude: 28.395056,
                    longitude: 84.127804
                ),
                span: MKCoordinateSpan( // How much area around it is visible
                    latitudeDelta: 7,
                    longitudeDelta: 7
                )
            )
        )
        
        Map(initialPosition: position) // Sets starting camera location (but doesn't track)
         */
        
        // Using @State to
        // 1. Change the camera programmatically
        // 2. Track where the user moves it
        
        /*
        VStack {
            Map(position: $position)
                .onMapCameraChange(frequency: .onEnd) { context in
                    // Context: contains information about:
                    // - The visible region
                    // - The camera
                    // - Whether movement is ongoing or finished
                    print(context.region)
                }
            
            HStack(spacing: 50) {
                Button("Paris") {
                    withAnimation {
                        position = MapCameraPosition.region(
                            MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522),
                                span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                            )
                        )
                    }
                }
                
                Button("Tokyo") {
                    position = MapCameraPosition.region(
                        MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: 35.6897, longitude: 139.6922),
                            span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                        )
                    )
                }
            }
        }
         */
    }
}

#Preview {
    MapKitDemo()
}
