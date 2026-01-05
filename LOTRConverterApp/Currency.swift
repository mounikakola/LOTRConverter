//
//  Currency.swift
//  LOTRConverterApp
//
//  Created by m.kola on 26/12/25.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable{
    
    var id: Currency { self }
    
    case copperPenny = 6400
    case silverPiece = 16
    case silverPenny = 64
    case goldPiece = 1
    case goldPenny = 4
    case euro = 118
    
    var image: ImageResource{
        switch self{
        case .copperPenny:
                .copperpenny
        case .silverPenny:
                .silverpenny
        case .silverPiece:
                .silverpiece
        case .goldPiece:
                .goldpiece
        case .goldPenny:
                .goldpenny
        case .euro:
                .euro
        }
    }
    
    var name:String{
        switch self{
        case .copperPenny:
                "Copper Penny"
        case .silverPenny:
                "Silver Penny"
        case .silverPiece:
                "Silver Piece"
        case .goldPiece:
                "Gold Piece"
        case .goldPenny:
            "Gold Penny"
        case .euro:
            "Euro"
        }
    }
    
    func convert(_ amountString: String, to Currency: Currency) -> String{
        guard let doubleAmount = Double(amountString) else{
            return ""
        }
        
        let convertedAmount = (doubleAmount / self.rawValue) * Currency.rawValue
        
        return String(format: "%.2f", convertedAmount)
    }
}
