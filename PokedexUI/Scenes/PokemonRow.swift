//
//  PokemonRow.swift
//  PokedexUI
//
//  Created by Caio Soares on 26/08/25.
//

import SwiftUI

struct PokemonRow: View {
    
    var fetchPokemon: (String) async -> (Pokemon?, Error?)
    let pokemonListItem: PokemonListItem
    @State var pokemon: Pokemon? = nil
    
    @ObservedObject var viewModel: PokedexViewModel
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: pokemon?.sprites.front_default ?? ""))
                .frame(height: 48)
            Text (pokemonListItem.name.capitalized)
            Spacer()
            Button {
                Task {
                    guard let targetPokemon = await viewModel.fetchPokemon(porNome: pokemonListItem.name).0 else {
                        return
                    }
                    viewModel.path.append(targetPokemon)
                }
            } label: {
                Image(systemName: "chevron.right")
            }
        }.onAppear {
            Task {
                pokemon = await fetchPokemon(pokemonListItem.name).0
            }
        }
    }
}
