//
//  Location.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 17/02/2026.
//

import Foundation

struct Location: Identifiable {
    let id: UUID
    let name: String
    let description: String
    let latitude: Double
    let longitude: Double
    // We can't store CLLocationCoordinate2D directly and support Codable at the same time.
}
