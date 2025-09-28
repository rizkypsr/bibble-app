//
//  BibbleWidgetBundle.swift
//  BibbleWidget
//
//  Created by Rizky Pratama Syahrul Ramadhan on 26/09/25.
//

import WidgetKit
import SwiftUI

@main
struct BibbleWidgetBundle: WidgetBundle {
    var body: some Widget {
        BibbleWidget()
        FavouriteBibleVerseWidget() 
    }
}
