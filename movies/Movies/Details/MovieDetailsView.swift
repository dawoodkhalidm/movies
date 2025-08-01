//
//  MovieDetailsView.swift
//  movies
//
//  Created by dawood on 28/12/2024.
//

import SwiftUI
import Kingfisher

struct MovieDetailsView: View {
    
    let movie: Movies?
    @StateObject var viewModel = DetailsViewModel()
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView("Loading...")
                    .padding()
            } else {
                ScrollView {
                    VStack(alignment: .leading) {
                        if let poster = movie?.poster, let title = movie?.title, let year = movie?.year {
                            ZStack {
                                KFImage(URL(string: poster))
                                    .resizable()
                                    .serialize(as: .PNG)
                                    .cornerRadius(20)
                            }
                            .padding()
                            .background(Color(.clear))
                            .clipShape(.containerRelative)
                            
                            VStack(alignment: .leading) {
                                HStack(alignment: .lastTextBaseline) {
                                    Text(title)
                                        .font(.system(size: 34, weight: .semibold, design: .rounded))
                                        .foregroundColor(.primary)
                                }
                                .frame(maxWidth: .infinity)
                                HStack(alignment: .lastTextBaseline) {
                                    Text(year)
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(.primary)
                                }
                                .frame(maxWidth: .infinity)
                                
                                Text("IMDB rating: \(viewModel.movieDetail?.imdbRating ?? "") / 10 (\(viewModel.movieDetail?.imdbVotes ?? "") votes)")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.primary)
                                    .padding(.vertical, 2)
                                
                                Text(viewModel.movieDetail?.plot ?? "")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.primary)
                            }
                            .padding(.horizontal, 26)
                        }
                    }
                }
            }
        }
        .onAppear() {
            viewModel.fetchMovieDetails(title: movie?.title ?? "")
        }
    }
}

#Preview {
    MovieDetailsView(movie: Movies(id: "osdid",
                                   title: "Hulk",
                                   year: "1990",
                                   type: .movie,
                                   poster: "https://m.media-amazon.com/images/M/MV5BNjI3NjY1Mjg3MV5BMl5BanBnXkFtZTgwMzk5MDQ3MjE@._V1_SX300.jpg",
                                   isFavorite: true))
}
