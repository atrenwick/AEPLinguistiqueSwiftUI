//
//  MorphoForgeChevronView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Adam on 2026-12-07.
//

import SwiftUI
struct MorphoForgeChevronView: View{

    let thisString: String
    var color1: Color {  Color.blue }
    var width: CGFloat{ 100 }
    let color2 = Color.white
    let triangleW : CGFloat = 5100.squareRoot()
    let triangleH : CGFloat = 5100.squareRoot()
    @Binding var leftFrame: CGRect
    @Binding var rightFrame: CGRect
    @State var currOffset: CGSize = .zero
    @State var savedOffset: CGSize = .zero
//    @State private var zoneFrameL = CGRect.zero.insetBy(dx: -40, dy: -40)
    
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
                .fill(color2)
                .frame(width: triangleW, height: triangleH)
                .rotationEffect(Angle(degrees: 45))
                .offset(x: -44, y: 0)
                .blendMode(.destinationOut)  // erases what's beneath it
        }
        .padding(.horizontal, -20)
        .compositingGroup()
        
        .offset(
            x: savedOffset.width + currOffset.width,
            y: savedOffset.height + currOffset.height
        )
        .gesture(
            DragGesture(coordinateSpace: .global)
                .onChanged { currOffset = $0.translation}

            .onEnded { value in
                
                let side: Side? =
                    leftFrame.insetBy(dx: -40, dy: -40).contains(value.location) ? .left :
                    rightFrame.insetBy(dx: -40, dy: -40).contains(value.location) ? .right : nil

                if let side {
                    savedOffset.width = (currOffset.width + 0)
                    savedOffset.height = (currOffset.height - 200)
                    //                    onDrop(side)                         // parent decides if it's the right piece for that side
                } else {
                    withAnimation(.spring) { currOffset = .zero }
                }
            }
            )
    }
}

//
//#Preview {
//    MorphoForgeChevronView(thisString: "foo", isTarget: false)
//}
//

