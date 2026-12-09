//
//  SettingsView.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 04/12/2026.
//

import SwiftUI



struct SettingsView: View {
    
    @State private var timerEnabled = true
    @State private var soundEnabled = true
    @State private var remindersEnabled = false
    @State private var vibrationEnabled = true
    @AppStorage("showPhonetics") private var showPhonetics = true
    @State private var showAbout = false
    
    var body: some View {
        NavigationStack{
            ZStack{
                LinearGradient(
                    colors: [.fauxBlanc50, .bleuIndigo15],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                
                VStack(spacing: 20){ //Début de la VStack principale
                    
                    
                    //Début de la VStack "Apprentissage"
                    VStack(alignment: .leading, spacing: 12){
                        
                        Text("Apprentissage")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.violet100)
                        
                        HStack{
                            Image(systemName:"graduationcap" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Niveau de Français")
                            Spacer()
                            Text("B1")
                        }
                        
                        
                        Divider()
                        HStack {
                            Image(systemName: "waveform")
                                .font(.system(size: 20))
                                .frame(width: 28)
                            
                            Text("Afficher la phonétique")
                            
                            Spacer()
                            
                            Toggle("", isOn: $showPhonetics)
                                .labelsHidden()
                                .tint(.jade100)
                        }
                        Divider()
                        
                        HStack{
                            Image(systemName:"timer" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Chronomètre")
                            Spacer()
                            Toggle("", isOn: $timerEnabled)
                                .labelsHidden()
                                .tint(.jade100)
                        }
                        
                    }//Fin de la VStack d'une section
                    .padding()
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.fauxBlanc100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.bleuIndigo50.opacity(0.5))
                            }
                            .compositingGroup()
                            .shadow(color: .navy100.opacity(0.20), radius: 5, x: 0, y: 4)
                    }
                    
                    //Début de la VStack "Préférences"
                    VStack(alignment: .leading, spacing: 12){
                        
                        Text("Préférences")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.violet100)
                        
                        HStack{
                            Image(systemName:"speaker.wave.2" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Effets sonores")
                            Spacer()
                            Toggle("", isOn: $soundEnabled)
                                .labelsHidden()
                                .tint(.jade100)
                        }
                        Divider()
                        HStack{
                            Image(systemName:"bell" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Rappels quotidiens")
                            Spacer()
                            Toggle("", isOn: $remindersEnabled)
                                .labelsHidden()
                                .tint(.jade100)
                        }
                        Divider()
                        HStack{
                            Image(systemName:"iphone.radiowaves.left.and.right" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Vibrations")
                            Spacer()
                            Toggle("", isOn: $vibrationEnabled)
                                .labelsHidden()
                                .tint(.jade100)
                        }
                    }//Fin de la VStack d'une section
                    .padding()
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.fauxBlanc100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.bleuIndigo50.opacity(0.5))
                            }
                            .compositingGroup()
                            .shadow(color: .navy100.opacity(0.20), radius: 5, x: 0, y: 4)
                    }
                    
                    //Début de la VStack "Informations"
                    
                    VStack(alignment: .leading, spacing: 12){
                        Text("Informations")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.violet100)
                        
                        Button {
                            showAbout = true
                        } label: {
                            HStack {
                                Image(systemName: "info.circle")
                                    .font(.system(size: 20))
                                    .frame(width: 28)
                                Text("À propos")
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14))
                                    .foregroundStyle(.violet100)
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        Divider()
                        HStack{
                            Image(systemName:"square.stack" )
                                .font(.system(size: 20))
                                .frame(width: 28)
                            Text("Version de l'application")
                            Spacer()
                            Text("1.0")
                                .foregroundStyle(.violet100)
                            
                            
                        }
                    }//Fin de la VStack d'une section
                    .padding()
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.fauxBlanc100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.bleuIndigo50.opacity(0.5))
                            }
                            .compositingGroup()
                            .shadow(color: .navy100.opacity(0.20), radius: 5, x: 0, y: 4)
                    }
                    
                }//Fin de la VStack principale
                .padding()
                
            }// Fin du ZStack
            .navigationTitle("Paramètres")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showAbout) {
                AboutView()
                    .presentationDragIndicator(.visible)
            }
        }
}
}


#Preview {
    NavigationStack {
        SettingsView()
    }
}


#Preview("Avec TabBar") {
    TabView(selection: .constant(3)) {

        Tab("Tableau de bord", systemImage: "gauge", value: 0) {
            FlashcardView2()
        }

        Tab("Jeux", systemImage: "gamecontroller", value: 1) {
            FlashcardView2()
        }

        Tab("Recherche", systemImage: "magnifyingglass", value: 2) {
            FlashcardView2()
        }

        Tab("Paramètres", systemImage: "gear", value: 3) {
            NavigationStack {
                SettingsView()
            }
        }
    }
    .tint(.jade100)
}

