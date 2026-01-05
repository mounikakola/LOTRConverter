//
//  ConversionSection.swift
//  LOTRConverterApp
//
//  Created by m.kola on 03/01/26.
//

import SwiftUI

struct ConversionSection: View {
    
    let side: String
    
    @Binding var currency: Currency
    @Binding var amount: String
    @FocusState.Binding var isTyping: Bool
    
    let onCurrencyTap: () -> Void
    
    var body: some View {
        VStack{
            HStack{
                
                if side == "left" {
                    
                    // Currency Image
                    Image(currency.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                    
                    //Currency Text
                    Text(currency.name)
                        .font(.headline)
                        .foregroundStyle(.white)
                }else{
                    //Currency Text
                    Text(currency.name)
                        .font(.headline)
                        .foregroundStyle(.white)
                    
                    // Currency Image
                    Image(currency.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 33)
                }
            }
            .padding(.bottom, -5)
            .onTapGesture {
                onCurrencyTap()
            }
            
            // Text filed
            TextField("Amount", text: $amount)
                .textFieldStyle(.roundedBorder)
                .padding(2)
                .focused($isTyping)
        }
    }
}


#Preview {
    @Previewable @State var currentCurrency: Currency = .silverPenny
    @Previewable @State var amount: String = "100"
    @Previewable @FocusState var isTyping
    
    ConversionSection(side: "left", currency: $currentCurrency, amount: $amount, isTyping: $isTyping, onCurrencyTap: {
    })
}
