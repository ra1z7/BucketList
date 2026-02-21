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

struct Page: Codable {
    let pageid: Int
    let title: String
    let terms: [String: [String]]? // Wikipedia puts descriptions inside a "terms" dictionary, usually under a key called "description." It is optional because some places might not have a description.
}
