//
//  APIError.swift
//  PokedexUI
//
//  Created by Caio Soares on 20/08/25.
//


import Foundation

enum APIError: Error {
    case invalidURL
    case notFound
    case decodingError(Error)
    case unknownError(Error)
}

enum CacheError: Error {
    case listNotFound
}
