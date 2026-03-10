import 'package:http/http.dart' as http;
import '../models/landmark.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Landmark>> fetchLandmarks() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/posts?_limit=10'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return _getMockLandmarks();
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<Review>> fetchReviews(int landmarkId) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/comments?postId=$landmarkId'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return _getMockReviews(landmarkId);
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  List<Landmark> _getMockLandmarks() {
    return [
      Landmark(id: 1, name: 'Eiffel Tower', city: 'Paris', country: 'France',
          description: 'The iconic iron lattice tower on the Champ de Mars in Paris, France. A global cultural icon of France and one of the most recognisable structures in the world.',
          historicalFact: 'Built between 1887 and 1889 as the entrance arch for the 1889 World\'s Fair, the Eiffel Tower was initially criticized by leading French artists and intellectuals. Engineer Gustave Eiffel defended his design, and the tower became a beloved symbol of Paris.',
          imageUrl: 'https://images.unsplash.com/photo-1511739001486-6bfe10ce785f?w=800',
          latitude: 48.8584, longitude: 2.2945, rating: 4.8, reviewCount: 124500,
          category: 'Monument',
          navigationInfo: 'Metro Line 6 to Bir-Hakeim, or RER C to Champ de Mars. Open daily 9:00–23:45. Tickets from €18.80.',
          reviews: _getMockReviews(1)),
      Landmark(id: 2, name: 'Colosseum', city: 'Rome', country: 'Italy',
          description: 'An oval amphitheatre in the centre of Rome, Italy. The largest ancient amphitheatre ever built.',
          historicalFact: 'Construction began under Emperor Vespasian in 72 AD and was completed under Titus in 80 AD. It could hold between 50,000 and 80,000 spectators.',
          imageUrl: 'https://images.unsplash.com/photo-1552832230-c0197dd311b5?w=800',
          latitude: 41.8902, longitude: 12.4922, rating: 4.9, reviewCount: 98200,
          category: 'Ancient Site',
          navigationInfo: 'Metro Line B to Colosseo station. Open daily 9:00–19:00. Book tickets online to skip queues.',
          reviews: _getMockReviews(2)),
      Landmark(id: 3, name: 'Taj Mahal', city: 'Agra', country: 'India',
          description: 'An ivory-white marble mausoleum on the right bank of the river Yamuna in Agra. A UNESCO World Heritage Site.',
          historicalFact: 'Commissioned in 1631 by Mughal emperor Shah Jahan to house the tomb of his beloved wife Mumtaz Mahal. Construction took approximately 22 years.',
          imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=800',
          latitude: 27.1751, longitude: 78.0421, rating: 4.9, reviewCount: 210000,
          category: 'Mausoleum',
          navigationInfo: 'Located 2.5 km from Agra Cantt Railway Station. Open Saturday–Thursday, sunrise to sunset. Closed on Fridays.',
          reviews: _getMockReviews(3)),
      Landmark(id: 4, name: 'Machu Picchu', city: 'Cusco Region', country: 'Peru',
          description: 'A 15th-century Inca citadel situated on a mountain ridge 2,430 metres above sea level.',
          historicalFact: 'Built around 1450 at the height of the Inca Empire. It remained largely unknown to the outside world until Hiram Bingham brought it to international attention in 1911.',
          imageUrl: 'https://images.unsplash.com/photo-1526392060635-9d6019884377?w=800',
          latitude: -13.1631, longitude: -72.5450, rating: 4.9, reviewCount: 87600,
          category: 'Archaeological Site',
          navigationInfo: 'Take the train from Cusco to Aguas Calientes, then a bus up to the citadel. Open daily 6:00–17:30.',
          reviews: _getMockReviews(4)),
      Landmark(id: 5, name: 'Sagrada Família', city: 'Barcelona', country: 'Spain',
          description: 'A large unfinished Roman Catholic basilica designed by Antoni Gaudí. A UNESCO World Heritage Site.',
          historicalFact: 'Construction began in 1882. When Gaudí died in 1926, only about 25% of the project was complete. Expected to finish by 2026.',
          imageUrl: 'https://images.unsplash.com/photo-1583422409516-2895a77efded?w=800',
          latitude: 41.4036, longitude: 2.1744, rating: 4.8, reviewCount: 145000,
          category: 'Cathedral',
          navigationInfo: 'Metro Line 2 or 5 to Sagrada Família station. Open daily 9:00–20:00. Book tickets online in advance.',
          reviews: _getMockReviews(5)),
      Landmark(id: 6, name: 'Great Wall of China', city: 'Beijing', country: 'China',
          description: 'A series of fortifications built across the northern borders of China. Stretches over 21,000 kilometres.',
          historicalFact: 'The most well-preserved sections were built during the Ming dynasty (1368–1644). UNESCO World Heritage Site since 1987.',
          imageUrl: 'https://images.unsplash.com/photo-1508804185872-d7badad00f7d?w=800',
          latitude: 40.4319, longitude: 116.5704, rating: 4.7, reviewCount: 178000,
          category: 'Historical Fortification',
          navigationInfo: 'Bus 877 from Deshengmen Gate, Beijing (~1.5 hrs). Open daily 7:30–18:00.',
          reviews: _getMockReviews(6)),
      Landmark(id: 7, name: 'Sydney Opera House', city: 'Sydney', country: 'Australia',
          description: 'A multi-venue performing arts centre on Sydney Harbour. A UNESCO World Heritage Site.',
          historicalFact: 'Designed by Danish architect Jørn Utzon, construction began in 1959 and completed in 1973 — 10 years late and 14 times over budget.',
          imageUrl: 'https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?w=800',
          latitude: -33.8568, longitude: 151.2153, rating: 4.8, reviewCount: 92300,
          category: 'Performing Arts',
          navigationInfo: 'Ferry from Circular Quay or walk from the CBD. Open daily for tours 9:00–17:00.',
          reviews: _getMockReviews(7)),
      Landmark(id: 8, name: 'Acropolis of Athens', city: 'Athens', country: 'Greece',
          description: 'An ancient citadel located on a rocky outcrop above the city of Athens.',
          historicalFact: 'The Parthenon was built between 447 and 432 BC under the leadership of Pericles. It served as a temple dedicated to the goddess Athena.',
          imageUrl: 'https://images.unsplash.com/photo-1555993539-1732b0258235?w=800',
          latitude: 37.9715, longitude: 23.7257, rating: 4.7, reviewCount: 113000,
          category: 'Ancient Site',
          navigationInfo: 'Metro Line 2 to Akropoli station, then a 10-minute walk. Open daily 8:00–20:00.',
          reviews: _getMockReviews(8)),
      Landmark(id: 9, name: 'Petra', city: 'Ma\'an Governorate', country: 'Jordan',
          description: 'A historical city famous for its rock-cut architecture. Known as the "Rose City".',
          historicalFact: 'Established possibly as early as the 4th century BC as the capital of the Nabataean Kingdom. UNESCO World Heritage Site since 1985.',
          imageUrl: 'https://images.unsplash.com/photo-1539650116574-75c0c6d73f6e?w=800',
          latitude: 30.3285, longitude: 35.4444, rating: 4.9, reviewCount: 65400,
          category: 'Archaeological Site',
          navigationInfo: 'Located 3 hrs from Amman by car. Open daily 6:00–18:00.',
          reviews: _getMockReviews(9)),
      Landmark(id: 10, name: 'Angkor Wat', city: 'Siem Reap', country: 'Cambodia',
          description: 'A temple complex and the largest religious monument in the world.',
          historicalFact: 'Built during the reign of King Suryavarman II in the early 12th century. It appears on the national flag of Cambodia.',
          imageUrl: 'https://images.unsplash.com/photo-1508159452718-d22f6734a00d?w=800',
          latitude: 13.4125, longitude: 103.8670, rating: 4.9, reviewCount: 89700,
          category: 'Temple',
          navigationInfo: 'Located 6 km north of Siem Reap. Open daily 5:00–17:30. A 3-day pass is recommended.',
          reviews: _getMockReviews(10)),
    ];
  }

  List<Review> _getMockReviews(int landmarkId) {
    final allReviews = {
      1: [
        Review(id: 1, landmarkId: 1, userName: 'Sophie Martin', userAvatar: 'SM', rating: 5.0, comment: 'Absolutely breathtaking at night! The light show is magical. Book summit tickets well in advance!', date: 'March 2024'),
        Review(id: 2, landmarkId: 1, userName: 'James Wilson', userAvatar: 'JW', rating: 4.5, comment: 'Iconic landmark and a must-visit. Be prepared for long queues. The view from the top is spectacular!', date: 'February 2024'),
        Review(id: 3, landmarkId: 1, userName: 'Yuki Tanaka', userAvatar: 'YT', rating: 5.0, comment: 'Visited at sunrise with almost no crowd. Best experience ever!', date: 'January 2024'),
      ],
      2: [
        Review(id: 4, landmarkId: 2, userName: 'Marco Rossi', userAvatar: 'MR', rating: 5.0, comment: 'Standing inside the Colosseum is like stepping back 2000 years in time. The audio guide is excellent!', date: 'March 2024'),
        Review(id: 5, landmarkId: 2, userName: 'Emily Clarke', userAvatar: 'EC', rating: 4.5, comment: 'Incredible history everywhere you look. Get tickets online to avoid massive queues.', date: 'February 2024'),
        Review(id: 6, landmarkId: 2, userName: 'Carlos Mendez', userAvatar: 'CM', rating: 5.0, comment: 'One of the most impressive ancient structures I\'ve ever seen. Visit early in the morning!', date: 'January 2024'),
      ],
      3: [
        Review(id: 7, landmarkId: 3, userName: 'Priya Sharma', userAvatar: 'PS', rating: 5.0, comment: 'The most beautiful building on earth. Seeing it at sunrise is a spiritual experience.', date: 'March 2024'),
        Review(id: 8, landmarkId: 3, userName: 'David Chen', userAvatar: 'DC', rating: 5.0, comment: 'Words cannot describe the magnificence. The symmetry and detail of the marble work is astonishing.', date: 'February 2024'),
        Review(id: 9, landmarkId: 3, userName: 'Fatima Al-Hassan', userAvatar: 'FA', rating: 4.5, comment: 'A dream come true to visit. Arrive very early for the best experience. Closed on Fridays.', date: 'January 2024'),
      ],
      4: [
        Review(id: 10, landmarkId: 4, userName: 'Lucas Oliveira', userAvatar: 'LO', rating: 5.0, comment: 'Hiking up to the Sun Gate for first views of Machu Picchu was the highlight of my life!', date: 'March 2024'),
        Review(id: 11, landmarkId: 4, userName: 'Sarah Johnson', userAvatar: 'SJ', rating: 5.0, comment: 'The mist in the early morning makes it look otherworldly. Book tickets 2+ months in advance!', date: 'February 2024'),
        Review(id: 12, landmarkId: 4, userName: 'Akira Sato', userAvatar: 'AS', rating: 4.5, comment: 'Stunning Incan architecture. Altitude can be tough — acclimatize in Cusco first.', date: 'January 2024'),
      ],
      5: [
        Review(id: 13, landmarkId: 5, userName: 'Isabelle Dupont', userAvatar: 'ID', rating: 5.0, comment: 'Gaudí\'s genius is on full display here. The interior with stained glass is unlike anything else!', date: 'March 2024'),
        Review(id: 14, landmarkId: 5, userName: 'Thomas Müller', userAvatar: 'TM', rating: 4.5, comment: 'Fascinating to see a building still under construction after 140 years!', date: 'February 2024'),
        Review(id: 15, landmarkId: 5, userName: 'Mei Lin', userAvatar: 'ML', rating: 5.0, comment: 'A masterpiece of modernist architecture. Morning light through stained glass is unforgettable.', date: 'January 2024'),
      ],
      6: [
        Review(id: 16, landmarkId: 6, userName: 'Wei Zhang', userAvatar: 'WZ', rating: 4.5, comment: 'Try Mutianyu for a more authentic and less touristy experience than Badaling.', date: 'March 2024'),
        Review(id: 17, landmarkId: 6, userName: 'Anna Kowalski', userAvatar: 'AK', rating: 5.0, comment: 'Walking along the wall with mountains stretching to the horizon — truly one of humanity\'s greatest achievements.', date: 'February 2024'),
        Review(id: 18, landmarkId: 6, userName: 'Raj Patel', userAvatar: 'RP', rating: 4.0, comment: 'Very impressive in scale. Go early or visit in autumn to avoid crowds.', date: 'January 2024'),
      ],
      7: [
        Review(id: 19, landmarkId: 7, userName: 'Oliver Smith', userAvatar: 'OS', rating: 5.0, comment: 'The iconic sails look even more spectacular in person. Ferry ride gives the best view!', date: 'March 2024'),
        Review(id: 20, landmarkId: 7, userName: 'Chloe Brown', userAvatar: 'CB', rating: 5.0, comment: 'Attended a performance inside — the acoustics are superb. Interior is just as impressive as exterior.', date: 'February 2024'),
        Review(id: 21, landmarkId: 7, userName: 'Liam O\'Brien', userAvatar: 'LB', rating: 4.5, comment: 'A guided tour is well worth it to understand Utzon\'s brilliant design process.', date: 'January 2024'),
      ],
      8: [
        Review(id: 22, landmarkId: 8, userName: 'Nikos Papadopoulos', userAvatar: 'NP', rating: 5.0, comment: 'Standing where ancient Greeks walked 2500 years ago is humbling. The Parthenon is magnificent!', date: 'March 2024'),
        Review(id: 23, landmarkId: 8, userName: 'Claire Bernard', userAvatar: 'CB', rating: 4.5, comment: 'The Acropolis Museum nearby is a must-visit too. Together they give a complete picture of ancient Athens.', date: 'February 2024'),
        Review(id: 24, landmarkId: 8, userName: 'Michael Lee', userAvatar: 'ML', rating: 4.0, comment: 'Still breathtaking despite ongoing restoration. Wear comfortable shoes — marble paths are slippery!', date: 'January 2024'),
      ],
      9: [
        Review(id: 25, landmarkId: 9, userName: 'Aisha Abdullah', userAvatar: 'AA', rating: 5.0, comment: 'Walking through the Siq and emerging to see the Treasury is one of the great travel experiences on earth.', date: 'March 2024'),
        Review(id: 26, landmarkId: 9, userName: 'Pierre Leblanc', userAvatar: 'PL', rating: 5.0, comment: 'Petra by Night is magical — candlelit all the way to the Treasury. Budget at least 2 full days!', date: 'February 2024'),
        Review(id: 27, landmarkId: 9, userName: 'Sofia Martínez', userAvatar: 'SM', rating: 4.5, comment: 'The Monastery is even more impressive than the Treasury but requires a stiff 800-step climb.', date: 'January 2024'),
      ],
      10: [
        Review(id: 28, landmarkId: 10, userName: 'Sokha Nguyen', userAvatar: 'SN', rating: 5.0, comment: 'Watching sunrise over Angkor Wat reflected in the moat is one of the most beautiful sights in the world!', date: 'March 2024'),
        Review(id: 29, landmarkId: 10, userName: 'Hannah Schmidt', userAvatar: 'HS', rating: 5.0, comment: 'The scale and artistry of the bas-reliefs is astonishing. A knowledgeable guide is essential.', date: 'February 2024'),
        Review(id: 30, landmarkId: 10, userName: 'Chen Wei', userAvatar: 'CW', rating: 4.5, comment: 'Buy a 3-day pass to explore at a leisurely pace. Hire a tuk-tuk driver for the whole day!', date: 'January 2024'),
      ],
    };
    return allReviews[landmarkId] ?? [];
  }
}