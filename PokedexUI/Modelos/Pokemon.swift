//
//  Pokemon.swift
//  PokedexUI
//
//  Created by Caio Soares on 20/08/25.
//

import Foundation

struct Pokemon: Hashable, Codable {
    let weight: Int
    let height: Int
    let id: Int
    let name: String
    let species: PokemonSpecies
    let sprites: PokemonSprites

    let types: [PokemonTypes]
    let stats: [PokemonStats]
    
    static func ==(lhs: Pokemon, rhs: Pokemon) -> Bool {
        return lhs.id == rhs.id
    }
}

struct PokemonSpecies: Hashable, Codable {
    let name: String
    let url: String
}

struct PokemonTypes: Hashable, Codable {
    let slot: Int
    let type: PokemonType
}

struct PokemonType: Hashable, Codable {
    let name: String
    let url: String
}

struct PokemonStats: Hashable, Codable {
    let baseStat: Int
    let effort: Int
    let stat: PokemonStat

    enum CodingKeys: String, CodingKey {
        case baseStat = "base_stat"
        case effort
        case stat
    }
}

struct PokemonStat: Hashable, Codable {
    let name: String
    let url: String
}

struct PokemonSprites: Hashable, Codable {
    let front_default: String
}
