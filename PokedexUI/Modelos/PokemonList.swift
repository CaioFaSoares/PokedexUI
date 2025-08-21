//
//  PokemonList.swift
//  PokedexUI
//
//  Created by Caio Soares on 20/08/25.
//

import Foundation


struct PokemonList: Identifiable, Codable {
    var id = UUID()
    let count: Int
    var next: String?
    var previous: String?
    var results: [PokemonListItem]

    enum CodingKeys: String, CodingKey {
        case count
        case next
        case previous
        case results
    }
}

struct PokemonListItem: Identifiable, Codable {
    
    var id = UUID()
    let name: String
    let url: String

    enum CodingKeys: String, CodingKey {
        case name
        case url
    }
}
