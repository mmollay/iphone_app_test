//
//  Config.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import Foundation

struct Config {
    static var supabaseURL: URL? {
        guard let urlString = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String else {
            return nil
        }
        return URL(string: urlString)
    }

    static var supabaseAnonKey: String? {
        Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String
    }
}
