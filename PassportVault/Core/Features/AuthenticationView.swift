//
//  AuthenticationView.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import SwiftUI
import Combine

struct AuthenticationView: View {
    @EnvironmentObject var viewModel: AuthenticationViewModel

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "lock.shield.fill")
                .font(.system(size: 80))
                .foregroundColor(.blue)

            Text("PassportVault")
                .font(.largeTitle.bold())

            Text("Secure your travel documents")
                .foregroundColor(.secondary)

            Button {
                viewModel.authenticate()
            } label: {
                Label("Unlock with Face ID", systemImage: "faceid")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding()
    }
}
