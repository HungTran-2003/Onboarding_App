//
//  ViewController.swift
//  App2_Chapter2
//
//  Created by admin on 8/10/25.
//

import UIKit

protocol CustomPageViewControllerDelegate: AnyObject {
  func numberOfPage(numberOfPage: Int)
  func pageChangedTo(index: Int)
}

class ViewController: UIViewController {
    
    
    @IBOutlet weak var headImage: UIImageView!
    
    @IBOutlet weak var pageControl: UIPageControl!
    
    @IBOutlet weak var titlePage: UILabel!
    
    @IBOutlet weak var contentPage: UILabel!
    
    @IBOutlet weak var skipButton: UIButton!
    
    @IBOutlet weak var nextButton: UIButton!
    
    @IBOutlet weak var startButton: UIButton!
    
    
    private var uiView: UIView?
    
    private var currentPage = 0
    
    private let images = ["Candidate", "Candidate1", "Candidate2"]
    private let titles = ["Track your work and get the result", "Stay organized with team", "Get notified when work happens"]
    private let contents = ["Remember to keep track of your professional accomplishments.", "But understanding the contributions our colleagues make to our teams and companies", "Take control of notifications, collaborate live or on your own time"]
    private let backgroundColors = [HexColor().BACKGROUNDSCREEN1, HexColor().BACKGROUNDSCREEN2, HexColor().BACKGROUNDSCREEN3]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view = view
        var configNext = nextButton.configuration ?? .filled()
        configNext.background.cornerRadius = 40
        nextButton.configuration = configNext
        
        var configStart = startButton.configuration ?? .filled()
        configStart.background.cornerRadius = 40
        startButton.configuration = configStart
        
        pageControl.pageIndicatorTintColor = .black
        
        updateView()
    }
    
    func updateView() {
        view.backgroundColor = backgroundColors[currentPage]
        
        headImage.image = UIImage(named: images[currentPage])
        titlePage.text = titles[currentPage]
        contentPage.text = contents[currentPage]
        if currentPage == 2 {
            skipButton.isHidden = true
            nextButton.isHidden = true
            startButton.isHidden = false
        }
        
        pageControl.preferredIndicatorImage = UIImage(named: "dot_normal")
        pageControl.setCurrentPageIndicatorImage(UIImage(named: "dot_selected"), forPage: currentPage)
    }

    @IBAction func clickNextButton(_ sender: UIButton) {
        currentPage += 1
        pageControl.currentPage = currentPage
        updateView()
    }
    
    
    @IBAction func clickSkipButton(_ sender: UIButton) {
        if currentPage > 0 {
            currentPage -= 1
            pageControl.currentPage = currentPage
            updateView()
        }
    }
    
}

