//
//  Thought.swift
//  RandomThought
//
//  Created by Can Haskan on 11.01.2026.
//

import Foundation
import FirebaseFirestore

class Thought {
    
    private(set) var username: String!
    private(set) var timestamp: Date!
    private(set) var thoughtTxt: String!
    private(set) var numLikes: Int!
    private(set) var numComments: Int!
    private(set) var documentId: String!
    
    init(username: String!, timestamp: Date!, thoughtTxt: String!, numLikes: Int!, numComments: Int!, documentId: String!) {
        self.username = username
        self.timestamp = timestamp
        self.thoughtTxt = thoughtTxt
        self.numLikes = numLikes
        self.numComments = numComments
        self.documentId = documentId
    } 

    class func parseData(snapshot: QuerySnapshot?) -> [Thought] {
        var thoughts = [Thought]()
        
        guard let snap = snapshot else {return thoughts}
        for document in snap.documents {
            let data = document.data()
            let username = data[USERNAME] as? String ?? "Anonymous"
            let firebaseTimestamp = data[TIMESTAMP] as? Timestamp
            let timestamp = firebaseTimestamp?.dateValue() ?? Date()
            let thougtTxt = data[THOUGHT_TXT] as? String ?? ""
            let numLikes = data[NUM_LIKES] as? Int ?? 0
            let numComments = data[NUM_COMMENTS] as? Int ?? 0
            let documentId = document.documentID
            
            let newThought = Thought(username: username, timestamp: timestamp, thoughtTxt: thougtTxt, numLikes: numLikes, numComments: numComments, documentId: documentId)
            thoughts.append(newThought)
        }
        return thoughts
    }
    
    
}
