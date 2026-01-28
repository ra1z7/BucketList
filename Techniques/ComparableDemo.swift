//
//  ComparableDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import SwiftUI

struct User: Comparable, Identifiable {
    let id = UUID()
    let firstName: String
    let lastName: String
    
    static func <(lhs: User, rhs: User) -> Bool { // returns true if the first should be sorted before the second
        lhs.firstName < rhs.firstName
    }
    
    // Conforming to Comparable protocol, and implementing < function resolves the problems we had before: we now isolate our model functionality in the struct itself, and we no longer need to copy and paste code around – we can use sorted() everywhere, safely that if we ever change the algorithm then all our code will adapt.
}

struct ComparableDemo: View {
    let users = [
        User(firstName: "Purnaman", lastName: "Rai"),
        User(firstName: "Anisha", lastName: "Tamang"),
        User(firstName: "Jackie", lastName: "Chan")
    ].sorted()
    
    /*
     If User didn't conform to Comparable, we would:
     
     .sorted { $0.firstName < $1.firstName }
     
     But with this approach, there are two problems
     
     1. We want to seperate Data and View. We don't want to tell the model how it should behave inside our SwiftUI code.
     2. What if we want to sort in multiple places, and what if we want to change the sorting logic.
     */
    
    var body: some View {
        List(users) { user in
            Text("\(user.lastName), \(user.firstName)")
        }
    }
}

#Preview {
    ComparableDemo()
}
