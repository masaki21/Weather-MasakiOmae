//
//  AsyncImageView.swift
//  Weather
//
//  Created by MAC on 9/11/25.
//

import SwiftUI

struct AsyncImageView: View {
    // 画像URLの文字列
    let urlStr: String
    
    var body: some View {
//        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        // URL型に変換できたらAsyncImageで画像を取得
        if let url = URL(string: urlStr) {
            AsyncImage(url: url) { image in
                image // この部分が取得した画像を表示するビュー
                    .resizable()    // リサイズ可能

            } placeholder: { // 画像が無いときや読み込み中の表示
                ProgressView() // 進捗のインジケータのビュー
                    .scaledToFit()
            }
        } else {
            Text("No Image")
        }
    }
}

#Preview {
    // 八幡平市の市章画像のURL文字列
    let urlStr = "https://www.city.hachimantai.lg.jp/img/common/top_logo.png"
//    AsyncImageView()
    AsyncImageView(urlStr: urlStr)
}
