import 'package:get/get.dart';
import '../../models/banner_item.dart';

class HomeModel extends GetxController {
  final banners = <BannerItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDemoBanners(); // or loadFromSupabase();
  }

  void loadDemoBanners() {
    banners.assignAll(const [
      BannerItem(
        id: 'b1',
        title: 'Summer Sale',
        subtitle: 'Up to 50% off selected lines',
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1400',
        type: BannerType.category,
        categoryId: 'summer-sale',
        sortOrder: 10,
      ),
      BannerItem(
        id: 'b2',
        title: 'New Sneakers',
        subtitle: 'Fresh drops just landed',
        imageUrl: 'https://images.unsplash.com/photo-1519741497674-611481863552?q=80&w=1400',
        type: BannerType.product,
        productId: 'prod_12345',
        sortOrder: 20,
      ),
      BannerItem(
        id: 'b3',
        title: 'Lookbook',
        subtitle: 'Read the story behind the drop',
        imageUrl: 'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?q=80&w=1400',
        type: BannerType.externalUrl,
        externalUrl: 'https://magiosoft.example.com/lookbook',
        sortOrder: 30,
      ),
      BannerItem(
        id: 'b4',
        title: 'Essentials',
        subtitle: 'Browse everyday must-haves',
        imageUrl: 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?q=80&w=1400',
        type: BannerType.deeplink,
        deeplinkRoute: '/search?query=essentials',
        sortOrder: 40,
      ),
    ]);
  }

  // Example Supabase fetch (adjust table/columns to your schema)
  // Future<void> loadFromSupabase() async {
  //   final rows = await SB.i.from('banners')
  //       .select()
  //       .eq('is_active', true)
  //       .order('sort_order', ascending: true);
  //   banners.assignAll(
  //     (rows as List).map((r) => BannerItem.fromJson(r as Map<String, dynamic>)),
  //   );
  // }
}
