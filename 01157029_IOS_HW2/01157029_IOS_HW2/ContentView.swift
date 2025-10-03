//
//  ContentView.swift
//  01157029_IOS_HW2
//
//  Created by user16 on 2025/9/26.
//

import SwiftUI

struct Item1: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let content: String
}

struct Item2: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let mix: String
    let content: String
}

struct Item3: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
}


let items: [Item1] = [
        Item1(imageName: "pic1", title: "大家一起唱",content: "Playlists·KKBOX華語小編"),
        Item1(imageName: "pic2", title: "KTV必點",content: "Playlists·Reo小編"),
        Item1(imageName: "pic3", title: "跨國合作",content: "Playlists·Fish小編"),
        Item1(imageName: "pic4", title: "假日大聲唱",content: "Playlists·BI小編"),
        Item1(imageName: "pic5", title: "努力上學去",content: "Playlists·MIYA小編")
    ]

let items2: [Item2] = [
        Item2(imageName: "pic6", title: "怪獸  ",mix: "Mix",content: "魚韻(sakanaction), Mrs.GREEN APPLE and more"),
        Item2(imageName: "pic7", title: "Free fall  ",mix: "Mix",content: "B.I, ASH ISLAND, BIG Naughty and more"),
        Item2(imageName: "pic8", title: "Ending  ",mix: "Mix",content: "LUCY, SEVENTEEN, D.O. and more"),
        Item2(imageName: "pic9", title: "Countdown!  ",mix: "Mix",content: "TWS, BSS(SEVENTEEN) and more"),
        Item2(imageName: "pic10", title: "SIGN  ",mix: "Mix",content: "izna, MINNIE, fromis_9 and more")
    ]

let items3: [Item2] = [
        Item2(imageName: "pic11", title: "韓語  ",mix: "Mix",content: "BTS, DREAMCATCHER and more"),
        Item2(imageName: "pic12", title: "日語 ",mix: "Mix",content: "Ado, 優里, tuki. and more"),
        Item2(imageName: "pic13", title: "西洋  ",mix: "Mix",content: "Alan Walker, Avicii, JVKE and more"),
        Item2(imageName: "pic14", title: "華語 ",mix: "Mix",content: "陳華, 蕭煌奇, 告五人 and more"),
        Item2(imageName: "pic15", title: "韓語嘻哈  ",mix: "Mix",content: "Stray Kids, B.I and more")
    ]

let items4: [Item1] = [
        Item1(imageName: "picc1", title: "DREAMCATCHER",content: "Playlist·DREAMCATCHER, Redvevlt"),
        Item1(imageName: "picc2", title: "優里(YURI)",content: "Playlist·優里(YURI), 魚韻(sakanaction)"),
        Item1(imageName: "picc3", title: "ENHYPEN",content: "Playlist·ENHYPEN, GFRIEND")
    ]

let items5: [Item3] = [
        Item3(imageName: "picc4",title: "Fish 的歌單"),
        Item3(imageName: "picc5", title: "Relax"),
        Item3(imageName: "picc6", title: "動漫歌"),
        Item3(imageName: "picc7", title: "韓團歌")
    ]

struct PlaylistCardView: View {
    
    let item: Item3
    
    var body: some View {
        VStack{
            VStack{
                Text("  For You")
                    .font(.largeTitle).bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(4)
                Text("  Start listening today")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Spacer()
                Spacer()
                Spacer()
                Spacer()
            }
            
            ScrollView(.horizontal){
                HStack{
                    ForEach(items5){ item in
                        HStack {
                            Image(item.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 70, height: 70)
                            .clipped()
                            .cornerRadius(8)
                            
                            Text(item.title)
                            .font(.headline)
                            .foregroundColor(.black)
                            .lineLimit(1)
                            .padding(.leading, 8)
                                                
                            Spacer()
                                                
                            Image(systemName: "plus")
                            .font(.title2)
                            .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                        .frame(width:300, height: 80)
                    }
                }
                Spacer()
                Spacer()
                Spacer()
                Spacer()
            }
        }
    }
}

struct ContentView: View {
    
    var body: some View {
        
        VStack {
            HStack {
                Spacer()
                Button(action: {}) {
                    Image(systemName: "bell") // 空心鈴鐺
                        .font(.title2)
                        .foregroundColor(.black)
                        .padding()
                }
            }
        }
        
        ScrollView{
            
            VStack{
                PlaylistCardView(item: items5[0])
            }
            
            
            HStack {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 25){
                        VStack(spacing: 4) {
                            Text("Karaoke")
                                .font(.title2.bold())
                                .frame(width: 100)
                            Rectangle()
                                .frame(width: 20, height: 4)
                                .foregroundColor(.blue)
                        }
                        Text("時光")
                        Text("Relax")
                        Text("Foucus")
                        Text("Refreshing")
                    }
                }

                Spacer()
                
                Button(action: { print("Edit tapped") }) {
                    HStack(spacing: 4) {
                        Image(systemName: "pencil")
                            .font(.headline)
                            .foregroundColor(.black)
                        Text("Edit")
                            .font(.subheadline)
                            .foregroundColor(.black)
                    }
                }
            }
            .padding(.horizontal)

            
            ScrollView(.horizontal){
                HStack{
                    ForEach(items) { item in
                        VStack(alignment: .leading, spacing: 8)  {
                            Image(item.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 140, height: 140)
                                .clipped()
                                .cornerRadius(12)
                            Text(item.title)
                                .font(.headline)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            Text(item.content)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                            
                        }
                        .frame(width: 140,height:200, alignment: .top)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    }
                }
                .padding(.horizontal)
                
            }
            
            HStack {
                VStack(alignment: .leading, spacing: 0) {
                    Spacer()
                    Spacer()
                    Text("  Because You Listened")
                        .font(.title2)
                        .bold()
                    Text("  To")
                        .font(.title2)
                        .bold()
                }
                
                Spacer()
                
                Button(action: {
                    print("Refresh tapped")
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.headline)
                            .foregroundColor(.black)
                        Text("Refresh")
                            .font(.subheadline)
                            .foregroundColor(.black)
                    }
                }
            }
            .padding(.horizontal)
            
            ScrollView(.horizontal){
                HStack{
                    ForEach(items2) { item in
                        VStack (alignment: .leading, spacing: 8) {
                            Image(item.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 140, height: 140)
                                .clipped()
                                .cornerRadius(12)
                            (
                                Text(item.title) +
                                Text(item.mix)
                                    .foregroundColor(.black)
                            )
                            .font(.headline)
                            .foregroundColor(.blue)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            Text(item.content)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                            
                        }
                        .frame(width: 140,height:250, alignment: .top)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    }
                }
                .padding(.horizontal)
            }
            
            VStack{
                Text("  Recommended Artists")
                    .font(.title2).bold(true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("  Discover artists you may like")
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(items4) { item in
                                GeometryReader { geo in
                                    let cardWidth = geo.size.width
                                    let cardHeight: CGFloat = 140
                                    
                                    ZStack {
                                        Color.white
                                            .cornerRadius(16)
                                            .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
                                        
                                        HStack(spacing: 0) {
                                            Image(item.imageName)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: cardWidth / 2, height: cardHeight)
                                                .clipped()

                                            VStack(alignment: .leading, spacing: 8) {
                                                Text(item.title)
                                                    .font(.headline)
                                                    .foregroundColor(.primary)
                                                    .lineLimit(nil)
                                                
                                                Text(item.content)
                                                    .font(.subheadline)
                                                    .foregroundColor(.secondary)
                                                    .lineLimit(nil)
                                                    .fixedSize(horizontal: false, vertical: true)
                                            }
                                            .padding()
                                            .frame(width: cardWidth / 2, height: cardHeight, alignment: .leading)
                                        }
                                    }
                                    .frame(width: cardWidth, height: cardHeight)
                                }
                                .frame(width: 280, height: 140)
                            }
                        }
                        .padding(.horizontal)
                }
            .frame(height:200)
            VStack{
                Text("  Something New")
                    .font(.title2).bold(true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            Spacer()
            
            HStack(spacing: 0) {
                Image("KKBOX2")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 200)
                    .clipped()
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("  Daily Discovery")
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text("  Music you've probably never heard, but may enjoy")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(nil)
                        .fixedSize(horizontal: false, vertical: true)
                    Image("KKBOX3")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 190, height: 90, alignment: .leading)
                        .clipped()
                }
                .padding()
                .frame(width: 200, height: 200, alignment: .leading)
                }
            .frame(width: 400, height: 200) // 卡片總寬度
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
            
            Spacer()
            Spacer()
            
            VStack{
                Text("  Surprise me")
                    .font(.title2).bold(true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("  Not sure what to listen to?")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Image(.KKBOX_1)
                    .resizable()
                    .scaledToFit()
            }
            
            VStack{
                Text("  Your Daily Mix")
                    .font(.title2).bold(true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            ScrollView(.horizontal){
                HStack{
                    ForEach(items3) { item in
                        VStack (alignment: .leading, spacing: 8) {
                            Image(item.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 140, height: 140)
                                .clipped()
                                .cornerRadius(12)
                            (
                                Text(item.title) +
                                Text(item.mix).bold()
                            )
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            Text(item.content)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .lineLimit(nil)
                                .fixedSize(horizontal: false, vertical: true)
                            
                        }
                        .frame(width: 140,height:200, alignment: .top)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(15)
                    }
                }
                .padding(.horizontal)
            }
            
            
            
        }
        
        VStack(spacing: 0) {
            // 分隔線
            Rectangle()
                .frame(height: 1) // 高度 1pt
                .foregroundColor(Color.gray.opacity(0.3))
            
            HStack {
                Spacer()
                Button(action: { print("For You") }) {
                    VStack {
                        Image("ForYou")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 45, height: 45)
                        Text("For You")
                            .font(.system(size: 12))
                            .foregroundColor(Color.blue.opacity(0.7))
                    }
                }
                Spacer()
                Button(action: { print("Discover") }) {
                    VStack {
                        Image("Discover")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 45, height: 45)
                        Text("Discover")
                            .font(.system(size: 12))
                            .foregroundColor(.black)
                    }
                }
                Spacer()
                Button(action: { print("CLUB") }) {
                    VStack {
                        Image("CLUB")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 45, height: 45)
                        Text("CLUB")
                            .font(.system(size: 12))
                            .foregroundColor(.black)
                    }
                }
                Spacer()
                Button(action: { print("Search") }) {
                    VStack {
                        Image("Search")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 45, height: 45)
                        Text("Search")
                            .font(.system(size: 12))
                            .foregroundColor(.black)
                    }
                }
                Spacer()
                Button(action: { print("My Library") }) {
                    VStack {
                        Image("MyLibrary")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 45, height: 45)
                        Text("My Library")
                            .font(.system(size: 12))
                            .foregroundColor(.black)
                    }
                }
                Spacer()
            }
            .padding(.top, 0)
            .background(Color.white)
        }
        
    }
    
    
}

#Preview {
    ContentView()
}
