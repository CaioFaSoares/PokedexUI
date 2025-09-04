//
//  PokedexViewModel.swift
//  PokedexUI
//
//  Created by Caio Soares on 26/08/25.
//

import SwiftUI
import Combine

final class PokedexViewModel: ObservableObject {
    
    let apiService = PokemonAPIService()
    let cacheService = CacheService.shared
    
    @Published var pokemonList: PokemonList?
    @Published var path = NavigationPath()
    
    public func fetchPokemons() async {
        if let cachedList = cacheService.loadList().0 {
            DispatchQueue.main.async {
                self.pokemonList = cachedList
            }
        } else {
            let pokemonList = try! await apiService.fetchPokemonList()
            cacheService.saveList(pokemonList)
        }
    }
    
    public func fetchMorePokemons() async {
        let newPokemonList = try! await apiService.fetchMorePokemons(url: pokemonList!.next!)
        DispatchQueue.main.async {
            self.pokemonList?.next = newPokemonList.next
            self.pokemonList?.results.append(contentsOf: newPokemonList.results)
            self.cacheService.saveList(self.pokemonList!)
        }
    }
    
    public func fetchPokemon(porNome nome: String) async -> (Pokemon?, Error?) {
        
        // Buscar do cache se existir
        
        do {
            let target = try await apiService.fetchPokemon(byName: nome)
            return (target, nil)
            
            // Salvar no cache se existir

        } catch {
            return (nil, error)
        }
        
    }
    
    public func fetchPokemon(porId id: Int) async -> (Pokemon?, Error?) {
        
        // Buscar do cache se existir
        
        do {
            let target = try await apiService.fetchPokemon(byId: id)
            return (target, nil)
            
            // Salvar no cache se existir

        } catch {
            return (nil, error)
        }
    }
    

}
