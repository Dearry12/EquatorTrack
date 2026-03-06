import Foundation
import CoreLocation

struct Landmark: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let description: String
}

// Data Dummy untuk Testing
extension Landmark {
    static let samples = [
        Landmark(name: "Tugu Khatulistiwa",
                 coordinate: CLLocationCoordinate2D(latitude: 0.0000, longitude: 109.3215),
                 description: "Ikon kebanggaan Pontianak, satu-satunya titik nol derajat di dunia yang melintasi daratan kota."),
        Landmark(name: "Keraton Kadriyah",
                 coordinate: CLLocationCoordinate2D(latitude: -0.0305, longitude: 109.3475),
                 description: "Istana bersejarah Kesultanan Pontianak yang dibangun dengan kayu belian khas Kalimantan.")
    ]
}
