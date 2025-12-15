      import 'package:flutter/material.dart';
      class HotelListPage extends StatelessWidget {
        const HotelListPage({super.key});
        @override
        Widget build(BuildContext context) {
          return Scaffold(
            backgroundColor: Colors.grey[100], 
            appBar: AppBar(
              backgroundColor: Colors.blue[800],
              elevation: 0,
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.arrow_back_ios, color: Colors.black, size: 16),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Xung quanh vị trí hiện tại\n23 thg 10 – 24 thg 10",
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: Column(
              children: [
                
                Container(
                  color: Colors.white, 
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildFilterButton(Icons.sort, "Sắp xếp"),
                      _buildFilterButton(Icons.filter_alt_outlined, "Lọc"),
                      _buildFilterButton(Icons.map_outlined, "Bản đồ"),
                    ],
                  ),
                ),
                const Divider(height: 1),
              
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(10),
                    children: const [
                      HotelCard(
                        image: 'assets/hotel1.jpg',
                        name: 'aNhill Boutique',
                        rating: 9.5,
                        ratingText: 'Xuất sắc',
                        reviews: 95,
                        location: 'Huế',
                        distance: '0.6km',
                        price: 'US\$109',
                        breakfast: true,
                        roomInfo: '1 suite riêng tư: 1 giường',
                      ),
                      HotelCard(
                        image: 'assets/hotel2.jpg',
                        name: 'An Nam Hue Boutique',
                        rating: 9.2,
                        ratingText: 'Tuyệt hảo',
                        reviews: 34,
                        location: 'Cư Chính',
                        distance: '0.9km',
                        price: 'US\$20',
                        breakfast: true,
                        roomInfo: '1 phòng khách sạn: 1 giường',
                      ),
                      HotelCard(
                        image: 'assets/hotel3.jpg',
                        name: 'Huế Jade Hill Villa',
                        rating: 8.0,
                        ratingText: 'Rất tốt',
                        reviews: 1,
                        location: 'Cư Chính',
                        distance: '1.3km',
                        price: 'US\$285',
                        breakfast: true,
                        roomInfo: '1 biệt thự nguyên căn – 1.000 m²\n4 giường, 3 phòng ngủ, 1 phòng khách, 3 phòng tắm', // Adjusted with \n
                        extraInfo: 'Chỉ còn 1 căn với giá này trên Booking.com',
                        freeCancel: true,
                      ),
                      HotelCard(
                        image: 'assets/hotel4.jpg',
                        name: 'Êm Villa',
                        rating: 9.1,
                        ratingText: 'Xuất sắc',
                        reviews: 95,
                        location: 'Thủy Xuân',
                        distance: '2.2km',
                        price: 'US\$210',
                        breakfast: true,
                        roomInfo: 'Resort cao cấp, hồ bơi lớn, gần trung tâm',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        Widget _buildFilterButton(IconData icon, String text) {
          return Column(
            children: [
              Icon(icon, color: Colors.black87),
              const SizedBox(height: 3),
              Text(text, style: const TextStyle(fontSize: 13)),
            ],
          );
        }
      }
      class HotelCard extends StatelessWidget {
        final String image;
        final String name;
        final double rating;
        final String ratingText;
        final int reviews;
        final String location;
        final String distance;
        final String price;
        final bool breakfast;
        final String? roomInfo;
        final String? extraInfo;
        final bool? freeCancel;
        const HotelCard({
          super.key,
          required this.image,
          required this.name,
          required this.rating,
          required this.ratingText,
          required this.reviews,
          required this.location,
          required this.distance,
          required this.price,
          required this.breakfast,
          this.roomInfo,
          this.extraInfo,
          this.freeCancel,
        });
        @override
        Widget build(BuildContext context) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
      
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          image,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      if (breakfast)
                        Positioned(
                          top: 6,
                          left: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.shade700,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              "Bao bữa sáng",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 10),            
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),  
                            ),
                            const Icon(Icons.favorite_border, color: Colors.black54),
                          ],
                        ),
                        const SizedBox(height: 4),             
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              index < rating.floor() 
                                  ? Icons.star
                                  : (index < rating ? Icons.star_half : Icons.star_border), 
                              color: Colors.amber.shade700,
                              size: 14,
                            );
                          }),
                        ),
                        const SizedBox(height: 6),

                     
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade800,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                rating.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "$ratingText • $reviews đánh giá",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                      
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 13, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              "$location • Cách bạn $distance",
                              style: const TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                      
                        if (roomInfo != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 0), 
                            child: Text(
                              roomInfo!,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal, 
                              ),
                            ),
                          ),

                      
                        
                        
                        Align( 
                          alignment: Alignment.centerRight,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end, 
                            children: [
                              Text(
                                price,
                                style: TextStyle(
                                  color: Colors.black, 
                                  fontSize: 18, 
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text( 
                                "Đã bao gồm thuế và phí",
                                style: TextStyle(fontSize: 11, color: Colors.black54), // Smaller, grey text
                              ),
                            ],
                          ),
                        ),

                      
                        if (extraInfo != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 0, top: 4), // Removed left padding
                            child: Text(
                              extraInfo!,
                              style: const TextStyle(fontSize: 11, color: Colors.red),
                            ),
                          ),

                       
                        if (freeCancel == true)
                          Padding(
                            padding: const EdgeInsets.only(left: 0, top: 4), // Removed left padding
                            child: Row(
                              children: [
                                Icon(Icons.check, size: 13, color: Colors.green.shade700),
                                const SizedBox(width: 4),
                                Text(
                                  "Không cần thanh toán trước",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.green.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      }