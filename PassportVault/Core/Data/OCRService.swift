//
//  OCRService.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//

import Vision
import UIKit

protocol OCRServiceProtocol {
    func recognizeText(from image: UIImage) async throws -> String
}

final class OCRService: OCRServiceProtocol {
    
    func recognizeText(from image: UIImage) async throws -> String {
        
        guard let cgImage = image.cgImage else {
            return ""
        }
        
        return try await withCheckedThrowingContinuation { continuation in
            
            let request = VNRecognizeTextRequest { request, error in
                
                if let error {
                    continuation.resume(throwing: error)
                    return
                }
                
                let text = request.results?
                    .compactMap {
                        ($0 as? VNRecognizedTextObservation)?
                            .topCandidates(1)
                            .first?
                            .string
                    }
                    .joined(separator: "\n") ?? ""
                
                continuation.resume(returning: text)
            }
            
            request.recognitionLevel = .accurate
            
            let handler = VNImageRequestHandler(cgImage: cgImage)
            
            try? handler.perform([request])
        }
    }
}
