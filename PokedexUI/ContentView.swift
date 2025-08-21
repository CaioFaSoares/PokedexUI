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
    
}

struct ContentView: View {
    
    @StateObject var viewModel: PokedexViewModel = PokedexViewModel()
    @State var nomeDoPokemon: String = ""
    @State var pokemon: Pokemon? = nil
    
    var body: some View {
        VStack {
            if pokemon != nil {
                Text(pokemon!.name)
                AsyncImage(url: URL(string: pokemon!.sprites.front_default))
                Text(String(pokemon!.id))
                HStack {
                    Text(String(pokemon!.height))
                    Text(String(pokemon!.weight))
                }
                Button {
                    pokemon = nil
                } label: {
                    Text("Voltar")
                }
            } else if viewModel.pokemonList != nil {
                HStack {
                    TextField("Digite o nome do Pokemon", text: $nomeDoPokemon)
                        .textFieldStyle(.roundedBorder)
                    Button {
                        Task {
                            self.pokemon = await viewModel.fetchPokemon(por: nomeDoPokemon)
                        }
                    } label: {
                        Text("Procurar")
                    }
                }
                List {
                    ForEach(viewModel.pokemonList!.results, id: \.id) { pokemon in
                        HStack {
                            Text (pokemon.name)
                            Button {
                                Task {
                                    self.pokemon = await viewModel.fetchPokemon(por: pokemon.name)
                                }
                            } label: {
                                Image(systemName: "chevron.right")
                            }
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
            }
        }
        .task {
            await viewModel.fetchPokemons()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
