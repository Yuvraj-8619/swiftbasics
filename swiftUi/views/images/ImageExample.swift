//
//  ImageExample.swift
//  swiftUi
//
//  Created by Deorwine 27 on 14/11/25.
//

import SwiftUI



struct ImageExample: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 32) {
                    // MARK: SF Symbols
                    Section(header: Text("SF Symbols").font(.title2).bold().padding(.top)) {
                        SFSymbolsExample1()
                    }

                    // MARK: Local image from assets
                    Section(header: Text("Local Image").font(.title2).bold()) {
                        LocalImageExample()
                    }

                    // MARK: Resizing
                    Section(header: Text("Resizing Images").font(.title2).bold()) {
                        ResizingExample()
                    }

                    // MARK: Fullscreen background
                    Section(header: Text("Fullscreen Background").font(.title2).bold()) {
                        // Show a small preview of the fullscreen background example
                        ZStack {
                            Image("profilepic")
                                .resizable()
                                .scaledToFill()
                                .frame(height: 160)
                                .clipped()
                                .cornerRadius(10)
                                .accessibility(hidden: true)

                            Text("Preview — Fullscreen example in a ZStack")
                                .foregroundColor(.white)
                                .bold()
                                .shadow(radius: 6)
                        }
                        .padding(.horizontal)
                    }

                    // MARK: Circular avatar
                    Section(header: Text("Circular Avatar").font(.title2).bold()) {
                        CircularImageExample()
                    }

                    // MARK: Overlay examples
                    Section(header: Text("Overlays").font(.title2).bold()) {
                        OverlayTextExample()
                        CornerBadgeExample()
                    }
                }
                .padding()
            }
            .navigationTitle("Images in SwiftUI")
        }
    }
}

// MARK: - Small demo subviews

struct SFSymbolsExample1: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 20) {
                Image(systemName: "star.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.yellow)

                Image(systemName: "heart.circle")
                    .font(.system(size: 48, weight: .semibold))
                    .symbolRenderingMode(.hierarchical)
                    .foregroundColor(.red)
            }

            HStack(spacing: 20) {
                Image(systemName: "person.crop.circle.fill.badge.checkmark")
                    .font(.system(size: 36))
                    .symbolRenderingMode(.multicolor)

                Image(systemName: "paperplane.fill")
                    .font(.title)
                    .rotationEffect(.degrees(15))
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 10).fill(Color(UIColor.systemBackground)).shadow(radius: 4))
    }
}

struct LocalImageExample: View {
    var body: some View {
        VStack {
            Image("profilepic")
                .resizable()
                .scaledToFit()
                .frame(height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(radius: 4)
        }
        .padding(.horizontal)
    }
}

struct ResizingExample: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("scaledToFit (entire image visible)")
                .font(.caption)

            Image("profilepic")
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 120)
                .border(Color.gray.opacity(0.4))

            Text("scaledToFill (fills frame, may crop)")
                .font(.caption)

            Image("profilepic")
                .resizable()
                .scaledToFill()
                .frame(width: 220, height: 120)
                .clipped()
                .border(Color.gray.opacity(0.4))
        }
        .padding(.horizontal)
    }
}

struct CircularImageExample: View {
    var body: some View {
        VStack {
            Image("profilepic")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 140, height: 140)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                .shadow(radius: 6)

            Text("Jane Appleseed")
                .font(.headline)
        }
        .padding()
    }
}

struct OverlayTextExample: View {
    var body: some View {
        Image("profilepic")
            .resizable()
            .scaledToFill()
            .frame(height: 220)
            .clipped()
            .overlay(
                VStack {
                    Spacer()
                    LinearGradient(
                        gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.65)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 90)
                    .overlay(
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Beautiful Mountain")
                                    .font(.title2)
                                    .bold()
                                Text("Subtitle or location")
                                    .font(.caption)
                            }
                            .foregroundColor(.white)
                            .padding(.leading, 12)
                            Spacer()
                        }
                        , alignment: .bottomLeading
                    )
                }
            )
            .cornerRadius(12)
            .padding(.horizontal)
    }
}

struct CornerBadgeExample: View {
    var body: some View {
        Image("profilepic")
            .resizable()
            .frame(width: 140, height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                ZStack {
                    Circle().fill(Color.red).frame(width: 36, height: 36)
                    Image(systemName: "star.fill").foregroundColor(.white).font(.system(size: 16))
                }
                .offset(x: 46, y: -46)
            )
            .padding(.horizontal)
    }
}

// MARK: - Preview
#Preview {
    ImageExample()
}

