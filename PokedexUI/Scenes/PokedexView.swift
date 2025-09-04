//
//  ContentView.swift
//  PokedexUI
//
//  Created by Caio Soares on 20/08/25.
//

import SwiftUI
import Combine


struct PokedexView: View {
    
    @StateObject var viewModel: PokedexViewModel = PokedexViewModel()
    @State var pokemonName: String = ""
    @State var pokemon: Pokemon? = nil
    @State var isSearching: Bool = false
    
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            if viewModel.pokemonList != nil {
                List {
                    ForEach(pokemonSearch, id: \.id) { pokemon in
                        HStack {
                            PokemonRow(fetchPokemon: viewModel.fetchPokemon, pokemonListItem: pokemon, viewModel: viewModel)
                        }
                        .onAppear {
                            if pokemon.id == viewModel.pokemonList!.results.last?.id {
                                Task {
                                    isSearching = true
                                    await viewModel.fetchMorePokemons()
                                    isSearching = false
                                }
                            }
                        }
                    }
                    if isSearching {
                        HStack {
                            Spacer()
                            VStack(spacing: 8) {
                                ProgressView()
                                    .scaleEffect(0.8)
                                Text("Carregando mais...")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                        }
                        .padding()
                        .listRowSeparator(.hidden)
                        }
                }
                .navigationDestination(for: Pokemon.self) { pokemon in
                    PokemonView(path: $viewModel.path, pokemon: pokemon)
                }
            }
        }
        .searchable(text: $pokemonName)
        .task {
            await viewModel.fetchPokemons()
        }
    }
    
    var pokemonSearch: [PokemonListItem] {
        if pokemonName.isEmpty {
            return viewModel.pokemonList!.results
        } else {
            guard let list = viewModel.pokemonList?.results else { return [] }
            let filteredList = list.filter {
                return $0.name.contains(pokemonName.lowercased()) }
            return filteredList
        }
    }
}

#Preview {
    PokedexView()
}
