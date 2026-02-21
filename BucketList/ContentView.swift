//
//  ContentView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import MapKit
import SwiftUI

struct ContentView: View {
    let startPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 28.3949, longitude: 84.1240),
            span: MKCoordinateSpan.init(latitudeDelta: 10, longitudeDelta: 10)
        )
    )
    
    @State private var locations = [Location]()
    @State private var selectedPlace: Location?
    
    var body: some View {
        MapReader { proxy in
            Map(initialPosition: startPosition) {
                ForEach(locations) { location in
                    // Think of a Marker as a standard map pin provided by Apple. It's easy, but rigid. An Annotation is a "blank canvas." It lets you put any SwiftUI view (circles, images, buttons) at a specific coordinate.
                    Annotation(location.name, coordinate: location.coordinate) {
                        Button { } label: {
                            Image(systemName: "heart.circle")
                                .resizable()
                                .frame(width: 44, height: 44) // In iOS, 44 points is the recommended minimum size for a "tap target" to ensure users can easily hit it with their thumb.
                                .background(.white)
                                .foregroundStyle(.red)
                                .clipShape(.circle)
                                .onLongPressGesture {
                                    selectedPlace = location
                                }
                            // Maps are complex views. They already have built-in tap gestures (to select points of interest), drag gestures (to pan), and pinch gestures (to zoom). If you add a custom tap gesture to an annotation, SwiftUI often gets confused about whether you are tapping the map or tapping the pin. A long press is a distinct gesture that avoids fighting with Apple's default map behaviors.
                        }
                    }
                }
            }
            .onTapGesture { screenPosition in
                if let mapCoordinate = proxy.convert(screenPosition, from: .local) {
                    let newLocation = Location(id: UUID(), name: "Test New Location", description: "", latitude: mapCoordinate.latitude, longitude: mapCoordinate.longitude)
                    locations.append(newLocation)
                }
            }
            // Important: SwiftUI developers often overuse tap gestures, which can create accessibility issues—especially for screen reader users. Whenever possible, prefer built-in controls like `Button` instead of custom tap gestures. In this case, a tap gesture is necessary because we need the exact map location the user tapped.
            
            // SwiftUI watches the optional selectedPlace. If it's nil, no sheet. The second it contains a Location, the sheet pops up.
            .sheet(item: $selectedPlace) { unwrappedPlace in // SwiftUI safely unwraps that Location for you too
                EditView(location: unwrappedPlace) { updatedLocation in
                    if let index = locations.firstIndex(of: unwrappedPlace) {
                        locations[index] = updatedLocation
                    }
                }
            }
            // When you swipe the sheet away, SwiftUI automatically sets selectedPlace back to nil.
        }
    }
}

#Preview {
    ContentView()
}
