

import UIKit

class SigninCell: ReusableTableViewCell {
    
    @IBOutlet weak var textFiled : CustomTextField!
    @IBOutlet weak var btnViewPassword: UIButton!
    @IBOutlet weak var btnViewPassConstraint: NSLayoutConstraint!
    @IBOutlet weak var iconImage: UIImageView!
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var headerLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        bgView.layer.borderWidth = 1
        bgView.layer.borderColor = hexStringToUIColor("000000").cgColor
        bgView.clipsToBounds = true
        bgView.layer.cornerRadius = 5
    }
    
    
    func commiInit<T>(_ dictionary :T){
        
        if let dict = dictionary as? SigninInfoModel{
//            headerLabel.textColor = hexStringToUIColor("D8A5EC")
            textFiled.text = dict.value
            textFiled.attributedPlaceholder = NSAttributedString(string: dict.placeholder, attributes: [NSAttributedString.Key.foregroundColor : hexStringToUIColor("040404E5")])
            headerLabel.text = dict.header
            btnViewPassword.isHidden =  dict.type == .password ? false : true
        }
        else if let dict = dictionary as? SignupInfoModel{
            textFiled.text = dict.value
            textFiled.attributedPlaceholder = NSAttributedString(string: dict.placeholder, attributes: [NSAttributedString.Key.foregroundColor : hexStringToUIColor("040404E5")])
            headerLabel.text = dict.header
            
        }
        else if let dict = dictionary as? ForgotPasswordModel{
            textFiled.attributedPlaceholder = NSAttributedString(string: dict.placeholder, attributes: [NSAttributedString.Key.foregroundColor : hexStringToUIColor("040404E5")])
            textFiled.text = dict.value
            headerLabel.text = dict.header
            
        }
        
        else if let dict = dictionary as? ChangePasswordModel{
            textFiled.attributedPlaceholder = NSAttributedString(string: dict.placeholder, attributes: [NSAttributedString.Key.foregroundColor : hexStringToUIColor("040404E5")])
            textFiled.text = dict.value
            headerLabel.text = dict.header
            headerLabel.textColor = .white
            
            
        }
        
    }
    
    func commiAddressInit<T>(_ dictionary :T){
        
        if let dict = dictionary as? AddressTypeModel{
            // Address forms have a black background, unlike the other sign-in cell uses.
            bgView.layer.borderColor = UIColor.lightGray.cgColor
            headerLabel.textColor = .white
            textFiled.text = dict.value
            textFiled.textColor = .white
            textFiled.placeholder = dict.placeholder
            headerLabel.text = dict.header
            textFiled.attributedPlaceholder = NSAttributedString(string: dict.placeholder, attributes: [NSAttributedString.Key.foregroundColor : UIColor.lightGray])
        }
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
}
