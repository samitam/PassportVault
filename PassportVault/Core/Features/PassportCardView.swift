//
//  PassportCardView.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import SwiftUI

struct PassportCardView: View {
    let document: TravelDocument

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(document.type.rawValue.capitalized)
                    .font(.headline)
                    .foregroundColor(.white)

                Spacer()

                Image(systemName: "globe")
                    .foregroundColor(.white)
            }

            Spacer()

            Text(document.holderName)
                .font(.title2.bold())
                .foregroundColor(.white)

            Text(document.documentNumber)
                .foregroundColor(.white.opacity(0.8))

            Text("Expires: \(document.expirationDate.formatted(date: .abbreviated, time: .omitted))")
                .foregroundColor(.white.opacity(0.8))
        }
        .padding()
        .frame(height: 220)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(colors: [.blue, .purple],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .shadow(radius: 10)
    }
}
