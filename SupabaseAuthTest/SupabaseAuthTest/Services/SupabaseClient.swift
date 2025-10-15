//
//  SupabaseClient.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import Foundation
import Supabase

class SupabaseClientManager {
    static let shared = SupabaseClientManager()

    let client: SupabaseClient

    private init() {
        // Load from Config.plist
        guard let supabaseURL = Config.supabaseURL,
              let supabaseAnonKey = Config.supabaseAnonKey else {
            fatalError("❌ Supabase configuration missing! Check Config.plist")
        }

        self.client = SupabaseClient(
            supabaseURL: supabaseURL,
            supabaseKey: supabaseAnonKey
        )

        print("✅ Supabase Client initialized")
        print("📍 Supabase URL: \(supabaseURL)")
    }
}
