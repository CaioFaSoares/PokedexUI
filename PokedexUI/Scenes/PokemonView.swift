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
        Text(pokemon.name.capitalized)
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
