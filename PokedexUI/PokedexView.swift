//
//  ContentView.swift
//  PokedexUI
//
//  Created by Caio Soares on 20/08/25.
//

import SwiftUI
import Combine

final class PokedexViewModel: ObservableObject {
    
    let apiService = PokemonAPIService()
    
    @Published var pokemonList: PokemonList?
    
    public func fetchPokemons() async {
        pokemonList = try! await apiService.fetchPokemonList()
    }
    
    public func fetchMorePokemons() async {
        let newPokemonList = try! await apiService.fetchMorePokemons(url: pokemonList!.next!)
        
        pokemonList?.next = newPokemonList.next
        pokemonList?.results.append(contentsOf: newPokemonList.results)
    }
    
    public func fetchPokemon(por nome: String) async -> Pokemon {
        return try! await apiService.fetchPokemon(by: nome)
    }
    
    @Published var path = NavigationPath()
    
}

struct PokedexView: View {
    
    @StateObject var viewModel: PokedexViewModel = PokedexViewModel()
    @State var nomeDoPokemon: String = ""
    @State var pokemon: Pokemon? = nil
    
    //MARK: Preparar navegação
    
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            
    //MARK: _

            
            //MARK: Refatorar isso
            
            if viewModel.pokemonList != nil {
                
            //MARK: _
            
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
                .navigationDestination(for: Pokemon.self) { pokemon in
                    PokemonView(path: $viewModel.path, pokemon: pokemon)
                }
                .toolbar {
                    HStack {
                        TextField("Digite o nome do Pokemon", text: $nomeDoPokemon)
                        Button {
                            Task {
                                self.pokemon = await viewModel.fetchPokemon(por: nomeDoPokemon)
                                viewModel.path.append(pokemon!)
                            }
                        } label: {
                            Text("Procurar")
                        }
                    }
                }
            }
        }
        .task {
            await viewModel.fetchPokemons()
        }
    }
}

struct PokemonView: View {
    
    @Binding var path: NavigationPath
    let pokemon: Pokemon
    
    var body: some View {
        Text(pokemon.name)
        AsyncImage(url: URL(string: pokemon.sprites.front_default))
        Text(String(pokemon.id))
        HStack {
            Text(String(pokemon.height))
            Text(String(pokemon.weight))
        }
        Button {
            path.removeLast()
        } label: {
            Text("Voltar")
        }
    }
}

struct PokemonRow: View {
    
    var fetchPokemon: (String) async -> Pokemon
    let pokemonListItem: PokemonListItem
    @State var pokemon: Pokemon? = nil
    
    @ObservedObject var viewModel: PokedexViewModel
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: pokemon?.sprites.front_default ?? ""))
                .frame(height: 64)
                .onAppear {
                    Task {
                        pokemon = await fetchPokemon(pokemonListItem.name)
                    }
                }
            Text (pokemonListItem.name.capitalized)
            Spacer()
            Button {
                Task {
                    let targetPokemon = await viewModel.fetchPokemon(por: pokemonListItem.name)
                    viewModel.path.append(targetPokemon)
                }
            } label: {
                Image(systemName: "chevron.right")
            }
        }
    }
}

#Preview {
    PokedexView()
}
