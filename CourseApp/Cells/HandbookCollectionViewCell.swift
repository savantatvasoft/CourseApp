//
//  HandbookCollectionViewCell.swift
//  CourseApp
//
//  Created by MACM72 on 18/03/26.
//

import UIKit

class HandbookCollectionViewCell: UICollectionViewCell {

    let gradient = CAGradientLayer()

    
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var logo: CustomImageView!
    @IBOutlet weak var banner: UIImageView!
    @IBOutlet weak var overlay: UIView!


    override public func layoutSubviews() {
        super.layoutSubviews()
        super.layoutIfNeeded()
    }

    //MARK: used when collectionviewcell is initilized by storyboard
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.shadowColor = UIColor(named: "Shadow")!.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 10
        layer.masksToBounds = false
        layer.cornerRadius = 30
        layer.cornerCurve = .continuous

        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        gradient.frame = overlay.frame
        gradient.cornerCurve = .continuous
        gradient.cornerRadius = 30

        overlay.layer.insertSublayer(gradient, at: 0)
        overlay.layer.cornerRadius = 30
        overlay.layer.cornerCurve = .continuous
    }

    override func prepareForReuse() {
        super.prepareForReuse()
      
    }

}
