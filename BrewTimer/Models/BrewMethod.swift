import SwiftUI

struct BrewMethod: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let image: String
    let defaultMinutes: Int
    let defaultSeconds: Int
    let coffeePerCup: Int
    let waterPerCup: Int
    let grindSize: String
    let cupRange: ClosedRange<Int>
}

let brewMethods: [BrewMethod] = [
    BrewMethod(
        name: "Espresso",
        image: "espresso",
        defaultMinutes: 0,
        defaultSeconds: 30,
        coffeePerCup: 9,
        waterPerCup: 30,
        grindSize: "Fine",
        cupRange: 1...2
    ),

    BrewMethod(
        name: "French Press",
        image: "frenchpress",
        defaultMinutes: 4,
        defaultSeconds: 0,
        coffeePerCup: 12,
        waterPerCup: 180,
        grindSize: "Coarse",
        cupRange: 1...4
    ),

    BrewMethod(
        name: "AeroPress",
        image: "aeropress",
        defaultMinutes: 1,
        defaultSeconds: 30,
        coffeePerCup: 11,
        waterPerCup: 200,
        grindSize: "Medium",
        cupRange: 1...3
    ),

    BrewMethod(
        name: "Chemex",
        image: "chemex",
        defaultMinutes: 3,
        defaultSeconds: 30,
        coffeePerCup: 15,
        waterPerCup: 250,
        grindSize: "Medium-Coarse",
        cupRange: 2...6
    ),

    BrewMethod(
        name: "V60 Dripper",
        image: "v60",
        defaultMinutes: 2,
        defaultSeconds: 30,
        coffeePerCup: 12,
        waterPerCup: 200,
        grindSize: "Medium",
        cupRange: 1...4
    ),

    BrewMethod(
        name: "Cold Brew",
        image: "coldbrew",
        defaultMinutes: 12*60,
        defaultSeconds: 0,
        coffeePerCup: 10,
        waterPerCup: 150,
        grindSize: "Coarse",
        cupRange: 2...8
    )
]
