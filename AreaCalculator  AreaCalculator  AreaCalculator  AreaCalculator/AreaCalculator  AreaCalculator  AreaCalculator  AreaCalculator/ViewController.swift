import UIKit

class ViewController: UIViewController {
    
    // Элементы интерфейса
    var figureSegmentedControl: UISegmentedControl!
    var firstTextField: UITextField!
    var secondTextField: UITextField!
    var thirdTextField: UITextField!
    var calculateButton: UIButton!
    var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        // Segmented Control для выбора фигуры
        figureSegmentedControl = UISegmentedControl(items: ["Прямоугольник", "Квадрат", "Прям. треугольник", "Разностор. треугольник", "Параллелограмм"])
        figureSegmentedControl.frame = CGRect(x: 20, y: 100, width: view.frame.width - 40, height: 40)
        figureSegmentedControl.selectedSegmentIndex = 0
        figureSegmentedControl.addTarget(self, action: #selector(figureChanged), for: .valueChanged)
        view.addSubview(figureSegmentedControl)
        
        // Текстовые поля
        firstTextField = createTextField(placeholder: "Длина a", y: 170)
        secondTextField = createTextField(placeholder: "Ширина b", y: 230)
        thirdTextField = createTextField(placeholder: "Высота h", y: 290)
        thirdTextField.isHidden = true
        
        // Кнопка
        calculateButton = UIButton(type: .system)
        calculateButton.frame = CGRect(x: 20, y: 360, width: view.frame.width - 40, height: 50)
        calculateButton.setTitle("Рассчитать площадь", for: .normal)
        calculateButton.backgroundColor = .systemBlue
        calculateButton.setTitleColor(.white, for: .normal)
        calculateButton.layer.cornerRadius = 10
        calculateButton.addTarget(self, action: #selector(calculateArea), for: .touchUpInside)
        view.addSubview(calculateButton)
        
        // Результат
        resultLabel = UILabel(frame: CGRect(x: 20, y: 440, width: view.frame.width - 40, height: 80))
        resultLabel.numberOfLines = 0
        resultLabel.textAlignment = .center
        resultLabel.font = UIFont.systemFont(ofSize: 18)
        view.addSubview(resultLabel)
        
        updateTextFieldsForSelectedFigure()
    }
    
    func createTextField(placeholder: String, y: CGFloat) -> UITextField {
        let textField = UITextField(frame: CGRect(x: 20, y: y, width: view.frame.width - 40, height: 44))
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.keyboardType = .decimalPad
        view.addSubview(textField)
        return textField
    }
    
    @objc func figureChanged() {
        updateTextFieldsForSelectedFigure()
        resultLabel.text = ""
        clearTextFields()
    }
    
    func updateTextFieldsForSelectedFigure() {
        switch figureSegmentedControl.selectedSegmentIndex {
        case 0: // Прямоугольник
            firstTextField.placeholder = "Длина a"
            secondTextField.placeholder = "Ширина b"
            secondTextField.isHidden = false
            thirdTextField.isHidden = true
        case 1: // Квадрат
            firstTextField.placeholder = "Сторона a"
            secondTextField.isHidden = true
            thirdTextField.isHidden = true
        case 2: // Прямоугольный треугольник
            firstTextField.placeholder = "Катет a"
            secondTextField.placeholder = "Катет b"
            secondTextField.isHidden = false
            thirdTextField.isHidden = true
        case 3: // Разносторонний треугольник
            firstTextField.placeholder = "Сторона a"
            secondTextField.placeholder = "Сторона b"
            thirdTextField.placeholder = "Сторона c"
            secondTextField.isHidden = false
            thirdTextField.isHidden = false
        case 4: // Параллелограмм
            firstTextField.placeholder = "Сторона a"
            secondTextField.placeholder = "Высота h"
            secondTextField.isHidden = false
            thirdTextField.isHidden = true
        default: break
        }
    }
    
    func clearTextFields() {
        firstTextField.text = ""
        secondTextField.text = ""
        thirdTextField.text = ""
    }
    
    @objc func calculateArea() {
        let index = figureSegmentedControl.selectedSegmentIndex
        
        guard let text1 = firstTextField.text, let value1 = Double(text1) else {
            showError("Введите значение в первое поле")
            return
        }
        
        var area: Double = 0
        
        switch index {
        case 0: // Прямоугольник
            guard let text2 = secondTextField.text, let value2 = Double(text2) else {
                showError("Введите ширину")
                return
            }
            area = value1 * value2
            resultLabel.text = "Площадь прямоугольника: \(area) кв. ед."
            
        case 1: // Квадрат
            area = value1 * value1
            resultLabel.text = "Площадь квадрата: \(area) кв. ед."
            
        case 2: // Прямоугольный треугольник
            guard let text2 = secondTextField.text, let value2 = Double(text2) else {
                showError("Введите второй катет")
                return
            }
            area = (value1 * value2) / 2
            resultLabel.text = "Площадь прямоугольного треугольника: \(area) кв. ед."
            
        case 3: // Разносторонний треугольник (формула Герона)
            guard let text2 = secondTextField.text, let value2 = Double(text2),
                  let text3 = thirdTextField.text, let value3 = Double(text3) else {
                showError("Введите все три стороны")
                return
            }
            let s = (value1 + value2 + value3) / 2
            area = sqrt(s * (s - value1) * (s - value2) * (s - value3))
            resultLabel.text = "Площадь треугольника: \(area) кв. ед."
            
        case 4: // Параллелограмм
            guard let text2 = secondTextField.text, let value2 = Double(text2) else {
                showError("Введите высоту")
                return
            }
            area = value1 * value2
            resultLabel.text = "Площадь параллелограмма: \(area) кв. ед."
            
        default:
            break
        }
    }
    
    func showError(_ message: String) {
        resultLabel.text = message
        resultLabel.textColor = .red
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.resultLabel.textColor = .black
        }
    }
}
