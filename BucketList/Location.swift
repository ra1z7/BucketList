//
//  Location.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 17/02/2026.
//

import Foundation
import MapKit

struct Location: Codable, Equatable, Identifiable {
    var id: UUID
    var name: String
    var description: String
    let latitude: Double
    let longitude: Double
    // We can't store CLLocationCoordinate2D directly and support Codable at the same time.
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    // By default, Equatable compares every single property (name, description, latitude, longitude, etc.).
    static func ==(lhs: Location, rhs: Location) -> Bool {
        lhs.id == rhs.id
        // Since every Location has a unique id (UUID), if the IDs match, the locations must be the same. The result: You save the CPU from doing unnecessary comparisons, which keeps your app snappy as your list of locations grows.
    }

// By wrapping your example like this:
#if DEBUG
    static let example = Location(id: UUID(), name: "Buckingham Palace", description: "Lit by over 40,000 lightbulbs.", latitude: 51.501, longitude: -0.141)
#endif
// You ensure that this "fake" data is completely stripped out of the final app, saving a tiny bit of space and keeping your production code clean of "test" data.
    
    // Adding static let example is a "quality of life" improvement for developers. Why? When you are building your UI, you don't want to have to run the whole app and "drop a pin" just to see if your red star looks good. You can now just use Location.example in your SwiftUI Previews.
}
