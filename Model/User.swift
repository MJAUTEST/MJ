//
//  User.swift
//  mjtest
//
//  Created by apple on 27/4/2025.
//

import Foundation

struct User: Identifiable, Codable {
    let id : String
    let name : String
    let email : String
    let bod : Date
    let number : String
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case bod
        case number
    }
}
