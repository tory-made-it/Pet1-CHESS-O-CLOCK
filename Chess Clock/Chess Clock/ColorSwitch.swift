import UIKit

enum MainColor {
    case red
    case green
    case blue
    case black
    
    var myColor: UIColor {
        switch self {
        case .red: return #colorLiteral(red: 0.521568656, green: 0.1098039225, blue: 0.05098039284, alpha: 1)
        case .green: return #colorLiteral(red: 0.1504758894, green: 0.6999536157, blue: 0.07041252404, alpha: 1)
        case .blue: return #colorLiteral(red: 0.2769604921, green: 0.2788700163, blue: 0.7649196982, alpha: 1)
        case .black: return #colorLiteral(red: 0.09246761352, green: 0.09246761352, blue: 0.09246761352, alpha: 1)
        }
    }
}

enum SubColor {
    case red
    case green
    case blue
    case black
    
    var myColor: UIColor {
        switch self {
        case .red: return #colorLiteral(red: 1, green: 0.4509803922, blue: 0.4509803922, alpha: 1)
        case .green: return #colorLiteral(red: 0.5911430717, green: 1, blue: 0.4642285109, alpha: 1)
        case .blue: return #colorLiteral(red: 0.4509803922, green: 0.4509803922, blue: 0.8509803922, alpha: 1)
        case .black: return #colorLiteral(red: 0.3938802183, green: 0.3938801885, blue: 0.3938802183, alpha: 1)
        }
    }
}

var currentMainColor = MainColor.green.myColor
var currentSubColor = SubColor.green.myColor
