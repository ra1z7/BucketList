//
//  DocumentsDirectoryDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import SwiftUI

struct DocumentsDirectoryDemo: View {
    var body: some View {
        let messageFileURL = URL.documentsDirectory.appending(path: "message.txt")
        
        Button("Write") {
            let messageData = Data("Hello World!".utf8)
            
            do {
                try messageData.write(to: messageFileURL, options: [.atomic, .completeFileProtection])
                print("Message written successfully.")
            } catch {
                print("Failed to write message: \(error.localizedDescription)")
            }
        }
        
        Button("Read") {
            do {
                let savedMessage = try String(contentsOf: messageFileURL, encoding: .utf8)
                print("Saved message: \(savedMessage)")
            } catch {
                print("Failed to read message: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    DocumentsDirectoryDemo()
}
