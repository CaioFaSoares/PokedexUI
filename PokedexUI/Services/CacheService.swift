//
//  CacheService.swift
//  PokedexUI
//
//  Created by Caio Soares on 26/08/25.
//

import Foundation

struct CacheService {
    
    static let shared = CacheService()
    
    let defaults = UserDefaults.standard
    
    func loadList() -> (PokemonList?, Error?) {
        if let list = defaults.data(forKey: "pokemonList") {
            if let decodedList = try? JSONDecoder().decode(PokemonList.self, from: list) {
                return (decodedList, nil)
            }
        }
        return (nil, CacheError.listNotFound)
    }
    
    func saveList(_ list: PokemonList) {
        if let encodedList = try? JSONEncoder().encode(list) {
            defaults.set(encodedList, forKey: "pokemonList")
        }
    }
    
}
