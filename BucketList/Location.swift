//
//  Location.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 17/02/2026.
//

import Foundation
import MapKit

struct Location: Equatable, Identifiable {
    let id: UUID
    let name: String
    let description: String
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
}
