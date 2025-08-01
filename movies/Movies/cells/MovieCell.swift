//
//  MovieCell.swift
//  movies
//
//  Created by dawood on 26/12/2024.
//

import SwiftUI
import Kingfisher

struct MovieCell: View {
    var movie: Movies?
    var onFavorite: (Bool) -> Void

    var body: some View {
        VStack(alignment: .center) {
            if let poster = movie?.poster, let title = movie?.title, let year = movie?.year {
                ZStack(alignment: .topTrailing) {
                    KFImage(URL(string: poster))
                        .resizable()
                        .serialize(as: .PNG)
                        .frame(height: 180)
                    Button {
                        onFavorite((movie?.isFavorite ?? false))
                    } label: {
                        Image(systemName: (movie?.isFavorite ?? false) ? "heart.fill" : "heart")
                            .resizable()
                            .frame(width: 19, height: 19)
                            .padding(10)
                            .background(Color(.white).opacity(0.7))
                            .clipShape(Circle())
                            .aspectRatio(contentMode: .fill)
                    }
                    .padding(8)
                }
                .background(Color(.gray))
                
                VStack {
                    Text(title)
                        .font(.system(size: 24, weight: .medium))
                        .padding(.vertical, 1)
                        .padding(.horizontal, 12)
                        .multilineTextAlignment(.center)
                    
                    Text(year)
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 12)
                }
                .frame(minHeight: 100, maxHeight: 200)
            }
        }
        .background(Color(.secondarySystemBackground))
        .cornerRadius(10)
        .shadow(color: Color(.label).opacity(0.3), radius: 3, x: -1, y: 3)
        .listRowSeparator(.hidden)
    }
}
