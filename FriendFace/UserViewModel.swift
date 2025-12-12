//
//  UserViewModel.swift
//  FriendFace
//
//  Created by Mohsin khan on 02/10/2025.
//

import Foundation
import Observation
import SwiftData

@Observable
class UserViewModel {
    var users : [User] = []
    
    func fetchUsers(context : ModelContext) async {
        // Step 1: Try loading from SwiftData first -> its work offline
        
        let fetchDiscriptor = FetchDescriptor<User>()
        if let storeData = try? context.fetch(fetchDiscriptor) , !storeData.isEmpty {
            users = storeData
            return
        }
        
        
        
     // step 2 : then check online
        
               guard let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json" ) else {
                   print("invalid url")
                   return
               }
        
     // download data
       
       do{
           let (data , _) = try await URLSession.shared.data(from: url) // Give me the JSON data(data), ignore everything else(_)
           
          // decoded-> it means from json to swift
           
           let decoder = JSONDecoder()
           decoder.dateDecodingStrategy = .iso8601

           let decodedUsers = try decoder.decode([User].self, from: data)
           
          // step 3 : save into swift data
           
           for user in decodedUsers {
               context.insert(user)
           }
           try? context.save()
           
           // step 4: update memory
           
              users = decodedUsers
           
       }catch {
           print("downlod failed : \(error.localizedDescription)")
       }
    }
}
