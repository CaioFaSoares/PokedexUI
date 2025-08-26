//
//  PokemonView.swift
//  PokedexUI
//
//  Created by Caio Soares on 26/08/25.
//

import SwiftUI

struct PokemonView: View {
    
    @Binding var path: NavigationPath
    let pokemon: Pokemon
    
    var body: some View {
        ScrollView {
            AsyncImage(url: URL(string: pokemon.sprites.front_default)).scaledToFill()
            Text(String(pokemon.id))
            HStack {
                Text(String(pokemon.height))
                Text(String(pokemon.weight))
            }
        }
        .navigationTitle(pokemon.name.capitalized)
    }
}
