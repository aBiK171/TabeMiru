//
//  ImageLoader.swift
//  TabeMiru
//

import UIKit

final class ImageLoader {
    
    static let shared = ImageLoader()
    
    private init() {}
    
    func load(
        from urlString: String,
        completion: @escaping (UIImage?) -> Void
    ) {
        
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            
            guard
                error == nil,
                let data,
                let image = UIImage(data: data)
            else {
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            DispatchQueue.main.async {
                completion(image)
            }
            
        }.resume()
    }
}
