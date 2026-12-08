//
//  MorphoForgeImmobileChevronView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-08.
//
import SwiftUI

struct MorphoForgeImmobileChevronView: View{

    let thisString: String
    let isTarget: Bool
    var color1: Color { isTarget ?  Color.green: Color.clear }
    var width: CGFloat{ isTarget ?  160 : 100 }
    let color2 = Color.white
    let triangleW : CGFloat = 5100.squareRoot()
    let triangleH : CGFloat = 5100.squareRoot()
    @State var currOffset: CGSize = .zero
    @State var savedOffset: CGSize = CGSize.zero
    
//    let hitFrame = zoneFrame


    var body: some View{
        HStack{
            // Left side
            Rectangle()
                .fill(color1)
                .frame(width: triangleW, height: triangleH)
                .rotationEffect(Angle(degrees: 45))
                .offset(x: 44, y: 0)
            // middle
            ZStack{
                Rectangle()
                    .fill(color1)
                    .frame(width: width, height: 100)
                Text(thisString)
                    .font(.system(size: 36))
                    .offset(x: -32)
            }
            //right
            Rectangle()
                .fill(color1)
                .frame(width: triangleW, height: triangleH)
                .rotationEffect(Angle(degrees: 45))
                .offset(x: -44, y: 0)
                .blendMode(.destinationOut)  // erases what's beneath it
        }
        .padding(.horizontal, -20)
        .compositingGroup()
        
    }
}
