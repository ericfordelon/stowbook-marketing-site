// Feature image for "You own two of everything you can't find": two tape measures, one found too late.
// Run: swift scripts/hero-two-of-everything.swift public/blog/two-of-everything.jpg
import AppKit
import SwiftUI

let kraft = Color(red: 0.89, green: 0.71, blue: 0.46), kraftDark = Color(red: 0.69, green: 0.47, blue: 0.22)
let yellow = Color(red: 0.98, green: 0.78, blue: 0.13), yellowDark = Color(red: 0.80, green: 0.58, blue: 0.05)
let teal = Color(red: 0.17, green: 0.64, blue: 0.60), blue = Color(red: 0.11, green: 0.37, blue: 0.65)

struct TapeMeasure: View {
    var tape: CGFloat = 0
    var body: some View {
        ZStack(alignment: .leading) {
            if tape > 0 {
                // The tape blade with tick marks and the end hook.
                ZStack(alignment: .leading) {
                    Rectangle().fill(Color(red: 1, green: 0.88, blue: 0.40)).frame(width: tape, height: 34)
                    HStack(spacing: 14) {
                        ForEach(0..<Int(tape / 15), id: \.self) { i in
                            Rectangle().fill(.black.opacity(0.7)).frame(width: 2, height: i % 4 == 0 ? 20 : 10)
                        }
                    }
                    .frame(width: tape, height: 34, alignment: .topLeading).padding(.leading, 8)
                    Rectangle().fill(Color(white: 0.45)).frame(width: 8, height: 46).offset(x: -4)
                }
                .offset(x: -tape + 30, y: 70)
            }
            RoundedRectangle(cornerRadius: 46).fill(yellow).frame(width: 220, height: 220)
                .overlay(RoundedRectangle(cornerRadius: 46).stroke(yellowDark, lineWidth: 10))
            Circle().fill(Color(white: 0.16)).frame(width: 120, height: 120).offset(x: 50)
            Text("25'").font(.system(size: 40, weight: .heavy, design: .rounded)).foregroundStyle(yellow).offset(x: 77)
            RoundedRectangle(cornerRadius: 8).fill(Color(white: 0.2)).frame(width: 60, height: 26).offset(x: 80, y: -98)
        }
        .frame(width: 220, height: 220)
        .shadow(color: .black.opacity(0.25), radius: 18, y: 12)
    }
}

struct Hero: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.90, green: 0.96, blue: 0.96), Color(red: 0.80, green: 0.91, blue: 0.93)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            // A shelf
            Rectangle().fill(Color(red: 0.55, green: 0.38, blue: 0.22)).frame(height: 40).offset(y: 230)
            Rectangle().fill(.black.opacity(0.12)).frame(height: 18).offset(y: 259)
            // The open bin, left
            ZStack {
                RoundedRectangle(cornerRadius: 18).fill(kraft).frame(width: 520, height: 300)
                RoundedRectangle(cornerRadius: 18).stroke(kraftDark, lineWidth: 8).frame(width: 520, height: 300)
                RoundedRectangle(cornerRadius: 6).fill(.white.opacity(0.9)).frame(width: 190, height: 70)
                    .overlay(Text("TOOLS").font(.system(size: 40, weight: .heavy, design: .rounded)).foregroundStyle(blue))
            }
            .offset(x: -330, y: 60)
            // Tape measure #1: found, on top of the bin
            TapeMeasure(tape: 300).rotationEffect(.degrees(-4)).offset(x: -250, y: -165)
            // Tape measure #2: brand new, still on its card
            ZStack {
                RoundedRectangle(cornerRadius: 22).fill(.white).frame(width: 330, height: 420)
                    .shadow(color: .black.opacity(0.18), radius: 16, y: 10)
                Circle().fill(Color(white: 0.85)).frame(width: 36).offset(y: -175)
                RoundedRectangle(cornerRadius: 10).fill(Color(red: 0.86, green: 0.22, blue: 0.18)).frame(width: 150, height: 54)
                    .overlay(Text("NEW").font(.system(size: 34, weight: .heavy, design: .rounded)).foregroundStyle(.white))
                    .offset(y: 150)
                TapeMeasure(tape: 34).scaleEffect(0.9).offset(x: 10, y: -10)
            }
            .rotationEffect(.degrees(6))
            .offset(x: 330, y: -20)
            // "=" between them
            Text("×2").font(.system(size: 110, weight: .heavy, design: .rounded)).foregroundStyle(teal).offset(x: 10, y: -80)
        }
        .frame(width: 1600, height: 900)
        .clipped()
    }
}

@MainActor func render() {
    let out = CommandLine.arguments[1]
    let r = ImageRenderer(content: Hero()); r.scale = 1
    guard let cg = r.cgImage else { fatalError("render failed") }
    let rep = NSBitmapImageRep(cgImage: cg)
    try! rep.representation(using: .jpeg, properties: [.compressionFactor: 0.85])!.write(to: URL(fileURLWithPath: out))
    print("wrote \(out)")
}
MainActor.assumeIsolated { render() }
