//
//  DocumentsDirectoryDemo.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import SwiftUI

/*
 
 Every app installed on an iPhone lives in its own "Sandbox." Inside that sandbox, the system gives the app a private folder which is very hard to guess. Only your app can see inside this folder. The Facebook app cannot see what the Spotify app stored in its Documents directory.
 
 Files here are automatically synchronized with iCloud backups. And it will automatically get deleted if the app itself gets deleted.
 
 */

struct DocumentsDirectoryDemo: View {
    var body: some View {
        let messageFileURL = URL.documentsDirectory.appending(path: "message.txt")
        // URL.documentsDirectory returns something that looks like a messy computer path: file:///var/mobile/Containers/Data/Application/1A2B3C-4D5E/Documents/
        
        // .appending(path: "message.txt") takes that long base address and adds your specific filename to the end of it.
        
        // Finally, the variable url now holds the full, absolute path to where that file should live: file:///var/mobile/Containers/Data/Application/1A2B3C-4D5E/Documents/message.txt
        
        Button("Write") {
            let messageData = Data("Hello World!".utf8)
            
            do {
                // Since writing to a disk can fail (e.g., the disk is full)
                try messageData.write(to: messageFileURL, options: [.atomic, .completeFileProtection])
                // Asking for .atomic saving means the whole file should be written in one lump. If this isn't included and we try to write a big file, it’s possible that another part of our app might try and read the file while it’s still being written. This shouldn’t cause a crash or anything, but it does mean that it’s going to read only part of the data, because the other part hasn’t been written yet. Atomic writing causes the system to write our full file to a temporary filename (not the one we asked for), and when that’s finished it does a simple rename to our target filename. This means either the whole file is there or nothing is. It prevents data corruption. If the app crashes mid-save, you don't end up with a "half-written" broken file.
                // Asking for .completeFileProtection means iOS automatically (and transparently) encrypts the file, and only allows our app to read it while the device is unlocked.
                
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
