import SwiftUI
import MapKit

struct MainMapView: View {
    @StateObject private var locationManager = LocationManager()
    @State private var selectedLandmark: Landmark? // State untuk menyimpan landmark yang diklik
    
    // Titik tengah peta (Pontianak)
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 0.0000, longitude: 109.3332),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Peta Utama
            Map(coordinateRegion: $region, showsUserLocation: true, annotationItems: Landmark.samples) { landmark in
                MapAnnotation(coordinate: landmark.coordinate) {
                    Button(action: {
                        withAnimation(.spring()) {
                            selectedLandmark = landmark // Set landmark saat diklik
                        }
                    }) {
                        VStack {
                            Image(systemName: "mappin.circle.fill")
                                .font(.title)
                                .foregroundColor(.red)
                                .background(Circle().fill(.white))
                        }
                    }
                }
            }
            .ignoresSafeArea()
            
            // Info Card yang muncul saat pin diklik
            if let landmark = selectedLandmark {
                InfoCard(landmark: landmark) {
                    selectedLandmark = nil // Aksi tutup card
                }
                .transition(.move(edge: .bottom))
                .padding()
            }
        }
    }
}

// Komponen Card Deskripsi
struct InfoCard: View {
    let landmark: Landmark
    var onClose: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(landmark.name)
                    .font(.title3).bold()
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
            
            Text(landmark.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Button(action: { /* Navigasi */ }) {
                Text("Buka di Maps")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 25).fill(.white).shadow(radius: 10))
    }
}
