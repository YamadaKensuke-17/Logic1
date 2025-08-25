
import UIKit

class VirtualVendingMachine {
    enum DrinkType {
        case coffee
        case water
        case monster
    }
    
    var inputedYen: Int = 0
    
    let coffeePrice: Int = 120
    let waterPrice: Int = 100
    let monsterPrice: Int = 210
    
    var coffeeStock: Int = 10
    var waterStock: Int = 15
    var monsterStock: Int = 5
    
    func buyDrink(type: DrinkType) -> Bool {
        var isBuyable = false
        switch type {
        case .coffee:
            isBuyable = coffeePrice <= inputedYen && 0 < coffeeStock
            if isBuyable {
                inputedYen -= coffeePrice
                print("コーヒーを購入しました。")
            } else if !isBuyable && coffeePrice > inputedYen {
                print("お金が足りません。")
            } else if !isBuyable && 0 >= coffeeStock {
                print("コーヒーが売り切れました。")
            }
        case .water:
            isBuyable = waterPrice <= inputedYen && 0 < waterStock
            if isBuyable {
                inputedYen -= waterPrice
                print("水を購入しました。")
            } else if !isBuyable && waterPrice > inputedYen {
                print("お金が足りません。")
            } else if !isBuyable && 0 >= waterStock {
                print("水が売り切れました。")
            }
        case .monster:
            isBuyable = monsterPrice <= inputedYen && 0 < monsterStock
            if isBuyable {
                inputedYen -= monsterPrice
                print("モンスターを購入しました。")
            }  else if !isBuyable && monsterPrice > inputedYen {
                print("お金が足りません。")
            } else if !isBuyable && 0 >= monsterStock {
                print("モンスターが売り切れました。")
            }
        }
        if isBuyable {
            reduceStock(type: type)
        }
        return isBuyable
    }
    
    func reduceStock(type: DrinkType) {
        switch type {
        case .coffee:
            coffeeStock -= 1
        case .water:
            waterStock -= 1
        case .monster:
            monsterStock -= 1
        }
    }
}

let vendingMachine = VirtualVendingMachine()
vendingMachine.inputedYen = 250

print("\(vendingMachine.inputedYen)円投入しました。")
print("購入前のコーヒーの在庫は\(vendingMachine.coffeeStock)個です。")
print("購入前の水の在庫は\(vendingMachine.waterStock)個です。")
print("購入前のモンスターの在庫は\(vendingMachine.monsterStock)個です。")
_ = vendingMachine.buyDrink(type: .coffee)
print("購入後のコーヒーの在庫は\(vendingMachine.coffeeStock)個です。")
print("購入後の水の在庫は\(vendingMachine.waterStock)個です。")
print("購入後のモンスターの在庫は\(vendingMachine.monsterStock)個です。")
print("お釣りは\(vendingMachine.inputedYen)円です。")







