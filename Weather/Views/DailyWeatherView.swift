//
//  DailyWeatherView.swift
//  Weather
//
//  Created by MAC on 9/11/25.
//

import SwiftUI

struct DailyWeatherView: View {
    @ObservedObject var weatherVM: WeatherViewModel // APIレスポンスの値を保持するオブジェクト
    
    var body: some View {
        //        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        // MARK: - 1日分の天気予報のUI
        ScrollView(.horizontal) { // 水平方向(.horizontal)にスクロールする
            
            // レスポンスに天気予報の情報があったとき
            if let forecastsDay = weatherVM.forecast?.forecastsDay {
                HStack{
//                    ForEach(0...2, id: \.self) { _ in // 3回繰り返して表示
                    ForEach(forecastsDay, id: \.self) { forecastDay in // 日数分繰り返す
                        VStack(spacing: 5) { // 各部品の間隔を5に指定
                            // 日付(年月日)
//                            Text("____年__月__日")
//                            Text(forecastDay.date)
                            Text(forecastDay.toDisplayDate(forecastDay.date))
                                .font(.callout) // フォントをコールアウトのスタイルに
                            
                            // 天気アイコン画像
//                            Text(forecastDay.day.condition.icon) // アイコンのURLの中身をチェック
                            AsyncImageView(urlStr: "https:\(forecastDay.day.condition.icon)")
                                .padding()
                                .scaledToFit()
                            
                            // 天気の説明(晴れ、曇り 等)
//                            Text("晴れのち曇り")
                            Text(forecastDay.day.condition.text)
                                .font(.headline) // フォントを見出しのスタイルに
                            
                            // 最高気温 ℃ / 最低気温 ℃
                            HStack {
                                //                            Text("最高気温") // 数字が入る
//                                Text("最高")
//                                Text("℃ /")
                                Text(forecastDay.day.maxTemp, format: .number)
                                    .foregroundStyle(.red) // 文字を赤に
                                Text("℃")
                                    .foregroundStyle(.red) // 文字を赤に
                                Text("/")
                                //                            Text("最低気温") // 数字が入る
//                                Text("最低")
//                                Text("℃")
                                Text(forecastDay.day.minTemp, format: .number)
                                    .foregroundStyle(.blue) // 文字を青に
                                Text("℃")
                                    .foregroundStyle(.blue) // 文字を青に
                            }
                            
                            // 降水確率: 〇〇 %
                            HStack {
                                Text("降水確率:")
//                                Text("〇〇") // 数字が入る
                                Text(forecastDay.day.dailyChanceOfRain, format: .number)
                                Text("%")
                            }
                            .font(.subheadline) // フォントを小見出しのスタイルに
                            
                            HStack {
                                Image(forecastDay.astro.moonPhase)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 30, height: 30)
                            }
                        }
                        .padding()
                        .frame(width: ScreenInfo.width / 2, height: ScreenInfo.height / 3)
                        .background(.yellow.opacity(0.3))   // 背景色
                        .clipShape(.rect(cornerRadius: 10)) // 角丸に切り取る
                        
                    }
                }
            } else {
                //コピー
                HStack{
                    ForEach(0...2, id: \.self) { _ in // 3回繰り返して表示
                        VStack(spacing: 5) { // 各部品の間隔を5に指定
                            // 日付(年月日)
                            Text("____年__月__日")
                            
                            // 天気アイコン画像
                            Image(systemName: "cloud.sun") // 今はサンプル画像
                                .resizable()
                                .scaledToFit()
                                .frame(width: 64, height: 64)
                            
                            // 天気の説明(晴れ、曇り 等)
                            Text("晴れのち曇り")
                            
                            // 最高気温 ℃ / 最低気温 ℃
                            HStack {
                                //                            Text("最高気温") // 数字が入る
                                Text("最高")
                                Text("℃ /")
                                //                            Text("最低気温") // 数字が入る
                                Text("最低")
                                Text("℃")
                            }
                            
                            // 降水確率: 〇〇 %
                            HStack {
                                Text("降水確率:")
                                Text("〇〇") // 数字が入る
                                Text("%")
                            }
                        }
                        .padding()
                        .frame(width: ScreenInfo.width / 2, height: ScreenInfo.height / 3)
                        .background(.yellow.opacity(0.3))   // 背景色
                        .clipShape(.rect(cornerRadius: 10)) // 角丸に切り取る
                        
                    }
                }
            }
        }
    }
}

#Preview {
//    DailyWeatherView()
@Previewable @StateObject var weatherVM = WeatherViewModel()
// 八幡平市大更の緯度・経度
let lat: Double = 39.91167
let lon: Double = 141.093459
DailyWeatherView(weatherVM: weatherVM)
    .onAppear {
        weatherVM.request3DaysForecast(lat: lat, lon: lon)
    }
}
