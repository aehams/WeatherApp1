import UIKit

private let imageCache = NSCache<NSString, UIImage>()

extension UIImageView {
    /// Loads an image from a URL string (simple cache included).
    func setImage(from urlString: String, placeholder: UIImage? = nil) {
        image = placeholder

        if let cached = imageCache.object(forKey: urlString as NSString) {
            image = cached
            return
        }

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard
                let self = self,
                let data = data,
                let img = UIImage(data: data)
            else { return }

            imageCache.setObject(img, forKey: urlString as NSString)
            DispatchQueue.main.async { self.image = img }
        }.resume()
    }
}
