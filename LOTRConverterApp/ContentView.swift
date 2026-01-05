//
//  ContentView.swift
//  LOTRConverterApp
//
//  Created by m.kola on 21/12/25.
//

import SwiftUI
import TipKit

struct ContentView: View {
    @State var showExchangeInfo = false
    @State var showSelectCurrency = false
    @State var leftAmount = ""
    @State var rightAmount = ""
    
    @FocusState var leftTyping
    @FocusState var rightTyping
    
    @State var leftCurrency: Currency = .silverPiece
    @State var rightCurrency: Currency = .goldPiece
    
    let currencyTip = CurrencyTip()
    
    let defaults = UserDefaults.standard
    
    let leftCurrencyKey = "leftCurrency"
    let rightCurrencyKey = "rightCurrency"
    
    var body: some View {
        ZStack {
            //background Image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            
            VStack{
                // Prancing pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                //Currency exchange text
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                //Conversion section
                HStack{
                    // Left conversion section
                    ConversionSection(
                        side: "left",
                        currency: $leftCurrency,
                        amount: $leftAmount,
                        isTyping: $leftTyping,
                        onCurrencyTap: {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        },
                    )
                    
                    //Equal sign
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    ConversionSection(
                        side: "right",
                        currency: $rightCurrency,
                        amount: $rightAmount,
                        isTyping: $rightTyping,
                        onCurrencyTap: {
                            showSelectCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        },
                    )
                    
                }
                .padding()
                .background(.black.opacity(0.6))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)
                
                Spacer()
                
                //Info section
                HStack {
                    
                    Spacer()
                    
                    Button{
                        
                        showExchangeInfo.toggle()
                        
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                    .task {
                        //when the screen appears
                        try? Tips.configure()
                        
                        if let leftName = defaults.string(forKey: leftCurrencyKey),
                           let savedLeft = Currency.allCases.first(where: { $0.name == leftName }) {
                            leftCurrency = savedLeft
                        }
                        
                        if let rightName = defaults.string(forKey: rightCurrencyKey),
                           let savedRight = Currency.allCases.first(where: { $0.name == rightName }) {
                            rightCurrency = savedRight
                        }
                    }
                    .onChange(of: leftAmount){
                        if leftTyping == true{
                            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
                        }
                    }
                    .onChange(of: rightAmount){
                        if rightTyping == true{
                            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
                        }
                    }
                    .onChange(of: leftCurrency){
                        leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
                        
                        defaults.set(leftCurrency.name, forKey: leftCurrencyKey)
                    }
                    .onChange(of: rightCurrency){
                        rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
                        
                        defaults.set(rightCurrency.name, forKey: rightCurrencyKey)
                    }
                    .sheet(isPresented: $showExchangeInfo){
                        ExchangeInfo()
                    }
                    .sheet(isPresented: $showSelectCurrency){ SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)}
                }
            }
        }.onTapGesture {
            leftTyping = false
            rightTyping = false
        }
        
    }
}

#Preview {
    ContentView()
}
