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
    @State var nomeDoPokemon: String = ""
    @State var pokemon: Pokemon? = nil
    
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            if viewModel.pokemonList != nil {
                List {
                    ForEach(viewModel.pokemonList!.results, id: \.id) { pokemon in
                        HStack {
                            PokemonRow(fetchPokemon: viewModel.fetchPokemon, pokemonListItem: pokemon, viewModel: viewModel)
                        }
                    }
                    Button {
                        Task {
                            await viewModel.fetchMorePokemons()
                        }
                    } label: {
                        Text("Carregar mais Pokemons")
                    }
                }
                .toolbar {
                    HStack {
                        TextField("Digite o nome do Pokemon", text: $nomeDoPokemon)
                        Button {
                            Task {
                                if let idPokemon = Int(nomeDoPokemon) {
                                    guard let pokemon = await viewModel.fetchPokemon(porId: idPokemon).0 else { return }
                                    viewModel.path.append(pokemon)
                                } else {
                                    guard let pokemon = await viewModel.fetchPokemon(porNome: nomeDoPokemon).0 else { return }
                                    viewModel.path.append(pokemon)
                                }
                            }
                        } label: {
                            Text("Procurar")
                        }
                    }
                }
                .navigationDestination(for: Pokemon.self) { pokemon in
                    PokemonView(path: $viewModel.path, pokemon: pokemon)
                }
            }
        }
        .task {
            await viewModel.fetchPokemons()
        }
    }
}

#Preview {
    PokedexView()
}
