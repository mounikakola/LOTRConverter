//
//  CurrencyTip.swift
//  LOTRConverterApp
//
//  Created by m.kola on 02/01/26.
//

import TipKit

struct CurrencyTip : Tip{
    var title = Text("change Currency")
    
    var message: Text? = Text("You can tap the left or right currency to bring up the Select Curency screen.")
    
    var image: Image? = Image(systemName: "hand.tap.fill")
}
