//
//  Result.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 21/02/2026.
//

import Foundation

// When you ask Wikipedia for data, it doesn't just send a list of names. It sends a deeply nested object.

struct Result: Codable {
    let query: Query
}

struct Query: Codable {
    let pages: [Int: Page] // Wikipedia identifies pages by a number (like 12345). Instead of a simple list, they send a Dictionary where the Key is that ID and the Value is the Page object.
}

struct Page: Codable, Comparable {
    let pageid: Int
    let title: String
    let terms: [String: [String]]? // Wikipedia puts descriptions inside a "terms" dictionary, usually under a key called "description." It is optional because some places might not have a description.
    
    var description: String {
        terms?["description"]?.first ?? "No Further Information"
        // the terms dictionary might not be there, and if it is there, it might not have a description key, and if it has a description key, it might be an empty array rather than an array with some text inside.
    }
    
    static func <(lhs: Page, rhs: Page) -> Bool {
        lhs.title < rhs.title
    }
}
