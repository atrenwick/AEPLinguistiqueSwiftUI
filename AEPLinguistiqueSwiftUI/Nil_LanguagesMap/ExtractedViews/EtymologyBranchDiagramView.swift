//
//  EtymologyBranchDiagramView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by genia on 2026-12-04.
//
// Partie commencée par Eugenia, mais non aboutie suite à son départ
//
//import SwiftUI
//import MapKit
//
//struct EtymologyBranchDiagramView: View {
//    let entry: EtymologyMapEntry
//    
//    @State private var cameraPosition: MapCameraPosition = .region(
//        MKCoordinateRegion(
//            center: CLLocationCoordinate2D(latitude: 45.5, longitude: 6.0),
//            span: MKCoordinateSpan(latitudeDelta: 22.0, longitudeDelta: 26.0)
//        )
//    )
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            // Map with Root Pill Overlay
//            ZStack(alignment: .bottom) {
//                Map(position: $cameraPosition, interactionModes: [.pan, .zoom]) {
//                    ForEach(Array(entry.coordinates.enumerated()), id: \.offset) { _, coord in
//                        Annotation("", coordinate: coord) {
//                            Circle()
//                                .fill(.bleuIndigo100)
//                                .frame(width: 12, height: 12)
//                                .overlay(
//                                    Circle()
//                                        .stroke(.white, lineWidth: 2)
//                                )
//                                .shadow(color: .bleuIndigo100.opacity(0.4), radius: 4)
//                        }
//                    }
//                }
//                .mapStyle(.standard(elevation: .flat, pointsOfInterest: .excludingAll))
//                .frame(height: 195)
//                .clipShape(RoundedRectangle(cornerRadius: 16))
//                .overlay(
//                    RoundedRectangle(cornerRadius: 16)
//                        .stroke(.bleuIndigo15, lineWidth: 1)
//                )
//                
//                // Floating Root Label ("Latin : noctem")
//                Text(entry.rootLabel)
//                    .font(.headline)
//                    .fontWeight(.bold)
//                    .foregroundStyle(.navy100)
//                    .padding(.horizontal, 20)
//                    .padding(.vertical, 8)
//                    .background(.white, in: RoundedRectangle(cornerRadius: 10))
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 10)
//                            .stroke(.bleuIndigo100.opacity(0.4), lineWidth: 1.2)
//                    )
//                    .shadow(color: .black.opacity(0.12), radius: 6, x: 0, y: 3)
//                    .offset(y: 16)
//            }
//            .padding(.bottom, 24)
//            
//            // Branch Connectors & Language Badges (FR, ES, IT, EN)
//            HStack(alignment: .top, spacing: 12) {
//                ForEach(entry.branches) { branch in
//                    VStack(spacing: 6) {
//                        // Vertical Connector Line
//                        Rectangle()
//                            .fill(branch.isIndirect ? .navy100.opacity(0.25) : .bleuIndigo100.opacity(0.5))
//                            .frame(width: 1.5, height: 16)
//                        
//                        // Language Code Circle
//                        Text(branch.languageCode)
//                            .font(.caption)
//                            .fontWeight(.bold)
//                            .foregroundStyle(.navy100)
//                            .frame(width: 40, height: 40)
//                            .background(
//                                branch.isIndirect ? Color.white : Color.bleuIndigo15,
//                                in: Circle()
//                            )
//                            .overlay(
//                                Circle()
//                                    .stroke(
//                                        branch.isIndirect ? .navy100.opacity(0.25) : .bleuIndigo100.opacity(0.5),
//                                        style: StrokeStyle(
//                                            lineWidth: 1.2,
//                                            dash: branch.isIndirect ? [3, 3] : []
//                                        )
//                                    )
//                            )
//                        
//                        // Derived Word
//                        Text(branch.word)
//                            .font(.caption)
//                            .fontWeight(.semibold)
//                            .foregroundStyle(.navy100)
//                            .lineLimit(1)
//                    }
//                    .frame(maxWidth: .infinity)
//                }
//            }
//        }
//    }
//}
