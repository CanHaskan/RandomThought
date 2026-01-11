//
//  Thought.swift
//  RandomThought
//
//  Created by Can Haskan on 11.01.2026.
//

import Foundation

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

    
}
