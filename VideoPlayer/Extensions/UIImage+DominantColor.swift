//
//  UIImage+DominantColor.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

import UIKit
import CoreImage

nonisolated func extractDominantColor(from data: Data) -> UIColor? {
    guard let ciImage = CIImage(data: data) else { return nil }

    let filter = CIFilter(
        name: "CIAreaAverage",
        parameters: [
            kCIInputImageKey:  ciImage,
            kCIInputExtentKey: CIVector(cgRect: ciImage.extent)
        ]
    )
    guard let output = filter?.outputImage else { return nil }

    var pixel = [UInt8](repeating: 0, count: 4)
    let context = CIContext(options: [.workingColorSpace: CGColorSpaceCreateDeviceRGB()])
    context.render(
        output,
        toBitmap: &pixel,
        rowBytes: 4,
        bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
        format: .RGBA8,
        colorSpace: CGColorSpaceCreateDeviceRGB()
    )

    return UIColor(
        red:   CGFloat(pixel[0]) / 255,
        green: CGFloat(pixel[1]) / 255,
        blue:  CGFloat(pixel[2]) / 255,
        alpha: 1.0
    )
}
