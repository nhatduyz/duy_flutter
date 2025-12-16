import 'package:flutter/material.dart';
import '../model/product.dart';

class MockApiService {
  final List<Product> _mockProducts = [
    Product(
      title: "Tai Nghe Không Dây Bluetooth 5.3",
      price: 85.000,
      description: "Tai nghe chống ồn chủ động, âm thanh Hi-Res, pin 30 giờ.",
      image:
          "https://bizweb.dktcdn.net/thumb/grande/100/318/659/products/mrxj2-av1-572x572-351e8c56-9786-447c-a509-4d0e2e41b9e3.jpg?v=1564560456927", // Ảnh Placeholder 1
      rating: 4.8,
    ),
    Product(
      title: "Bàn Phím Cơ Gaming RGB Led",
      price: 199.000,
      description:
          "Switch Blue/Red, Full size 104 phím, keycap PBT Doubleshot.",
      image:
          "https://bizweb.dktcdn.net/thumb/1024x1024/100/499/017/products/vn-11134207-7qukw-lffn2e88g41wdb.jpg?v=1697604344837", // Ảnh Placeholder 2
      rating: 4.7,
    ),
    Product(
      title: "Ổ Cứng Di Động SSD 1TB Tốc Độ Cao",
      price: 250.000,
      description: "Tốc độ đọc/ghi 550MB/s, thiết kế nhỏ gọn, chống sốc.",
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRi4KpyrOn1b86XoOLwklcDjxO8BOH5eIVU0Q&s", // Ảnh Placeholder 3
      rating: 4.6,
    ),
    Product(
      title: "Robot Hút Bụi Tự Động Lau Nhà",
      price: 649.000,
      description: "Hệ thống định vị Laser, lực hút 2500Pa, kết nối App.",
      image:
          "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxAQDxAPEBAPDw8QEA8QEBAPDQ8QDxAQFREWFxYRFRUYHSggGBomGxMTITEhJSkrLi4uFyAzODMsNygtLi0BCgoKDQ0OFQ8NFSsZFRkrKzcrKysrLS0rLSsrKy03Ny0rKy03NysrKys3KysrLSsrLSsrKysrKysrKysrKysrLf/AABEIAOEA4QMBIgACEQEDEQH/xAAcAAEAAQUBAQAAAAAAAAAAAAAAAwECBAYHBQj/xABPEAACAQICBAYJEAgFBQAAAAAAAQIDEQQSBQYhMQcTQVFhkRQicXN0gbPB0SMkMjRCQ1JTYnKSk6GisbIVFiUzY4KEwlSDo+HwFzVkw9L/xAAWAQEBAQAAAAAAAAAAAAAAAAAAAQL/xAAWEQEBAQAAAAAAAAAAAAAAAAAAEQH/2gAMAwEAAhEDEQA/AO4gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrulNL1qeLnRi45Fh6FVXjeWadStGW3mtTj9oGxA1d6Yr/DS/kj6COel6/xn3YegsStsBpdTS1f42XiyrzGLV0pX+OqeKbX4CFb8DmtXSmI+PrfXTXnMOrpGv8AH1/r6npEK6sDj9XG1nvrVvrqnpMKviaj98qPu1J+kQrtoOA16kn7qX0mYNUQr6LclzrrI6eJpybUZwk1saU4tp9J8z6Rh6nLZyMt4NYpYitZJepPcre+REH0+DlFHG1Yewq1I/NqSXnPZ0LrDinXpU5VM8J1IQeeKbs3betohW/AAigAAAAAAAAAAAAAAABpunn+0angeE8tiTcjTNYP+41PA8J5bElxNQtkcmVbI5M0iybMaqyaozFqMCCqzGmzJVKU75Vu3ttRiua7bsYtWLTaaaa2NNWaa5AIZmJWMqozFrAYVUxaiMuqjGqIDzdJr1OXcZHwbe2K3epeUiS6U/dz7j/Aj4NfbFbvMvKQIrf2jL0J7aw/fqf5kY1jL0KvXWH79T/MgjqAAMtAAAAAAAAAAAAAAAABpWsb/aE/A8L5bEm6mkazv9oT8DwvlsSXE1i5iyTLXIslI0ik2YtRks5GNUkBJg60YzcpcW7LYqkZOLvy9qnZ+LlZ587JtJ3Sdk7WuuexfUZA5AWzMeqTtmPVAxahjVDIqGPMDztK/up/Nf4EfBkvXFbvMvKQJNK/up9x/gW8GHtiv3l+UgRXQnEytDL11Q79T/MiKxk6Ij65od9p/mRUdJABhoAAAAAAAAAAAAAAAANF1rf7Ql4JhvLYg3o0LW920g/BMN5bEFxNYGYtlIszlkpGkJyMeci6ciCcgI5shbLpyIrgVkQVCVshqAY1Qx5mRMx5gedpX91PuP8AApwXr1ziO8vysBpZ+pT+a/wL+CtXxGJ7z/7YkV0ZRMrRMfXNDvtP8yIIoytFx9cUe+0/zIqOhAAw0AAAAAAAAAAAAAAAAHP9dHbSH9Jh/LVzoBz3Xh+v14JQ8rXLia8nOWykYlHtoqTcry27JySV+RJMucVzy+sn6TSJJSIZyLZRXPL6yfpIpRXPL6c/SBSciO5bOK+V9OfpI1FfK+nL0gTXIplci+V9OfpI5xXyvpz9IEMzCxuJhTi5zkox6d7fMlysaWxsKEM8nJt7IRU5XnLmW0y9T9TJ4xwx2kL8U1moYe8lni9qlJ3uqf2y6Fvg8TCYTGaRvHC4d8Te0q1XtafLszbvEsz6DY9H8F+WL4/GTV120cNBQXTeUr5voo6JTpxhFQjGMYRVoxjFRjFLkSWxIpUex9xhWif9LsGleNfGRlvvnw+/6oiq6paTwr4zAaQnUytSjSqylCStzNuUG/FE3xPe73V1s5i8DTdA8J2Mo1uxtItUqkfZPE0csXzXnC3Fp/DtUjse46jorWKlWlGlK9GtJXjCbTjVVr3pVFsmrbbeyttaRp2nNB4fG0+Krxva/F1I2VWlL4UJebc+VHPsLiKuja70bjrVMNJxlQqbVFLN2lWm73glJLc7wltT5XIV9FA0vVLWlupHB4qeacrrDV5WTrWV3SqcnGpJtP3ST5U77oRQAAAAAAAAAAAAAOda+e314LR8rWOinOeEB+vo+C0vK1S4mtcwsvU4/NRe5GPhpepx7iL3I0yulIhlIrKRDNhVJMtTLWwmUSXIq01GLlJpRim23uSW1skNc1xxMuLhhoJueIlbKvZOCa7Vd1uK6yaMzUnQ36VxksXXj6zwztGm905b402uqUu7Fbmddkzz9XdExwWEo4aNrwjeo17qrLbOX0m7cySXIZ7ILSuVd185Rb13S5DRqOueradOWNwb7FxtLt+Mo9pxqXuaiWya7qe5ol1K1i7Pwsasko1ot060VsSqK12lyJ3Tt0nv6Vqxhh6sptKOSV29yjZ3fiVznvBLTk6WJrWcY1cROUU+ayv9t14groqZ4eu2r6x+DnCKviKV6mHfK5W7alfmktndyvkPbiS03tKjkGrmkePw3FzlJVKTilNNqpFxd6dRN7pRaXjijueo+n3jsJGc8vZFKTo4mMdi42KXbpckZRcZrol0HCNOYbsPTWIpxVqdd8dBbd1VZn/qKaN04MtKulpLim7QxtKUGs2zj6Kc4NdLg6q/lXMZV2MAEUAAAAAAAAAAA5xwie3YeDU/K1To5zfhG9uU/B4eUqFxNarhn6nHuIvbIqGyKTvdbNze4q5dD+jI0ismRSZdJ9D6mRSfQ+pgUbCZa5IoprnXWgJ0ePq/h+ytP007OGFSm0/4cMya/wA2dPqPWUlzo2bVPVmjQqSxqu6+IprNteSMZZZPZzvLG76BqtlmRsubLGEWyMPH6TqUXfsatXjb2VDJOS6JQbT6r7uTcZbZawNG03+kdKvseNCeAwbtxtSu4KvUj8CNOLdl0cvPbY9q0To2nhqMKNNWhBJLlb6W+VmaCCqJIPaRl8CjmnC7SUMbgKyXbShODfOoVYNeVZiaNxPE4rB1vi8ZhX/LKsqcvu1JHo8MsXxuj5WeTNiYuVm4qT4mSTfPaEup8x4UasamTi2pOVbDqOV3bk68Ekum9iK+mAAZUAAAAAAAAAAA5zwiwbxlFLa5UIRXddWaX4nRjnHCXPLiYT5YYSrUXdgqk19sUXByvS2uE6UpKhCjkzNQlOlGpOol7uWe6V99kla6W3eeT+vmNvbLhH/R0b9aR5enfZU1zRf2teg87DxvUguepBdckEduo4etsU5YNvlto+yvy++mr606w1sJiFRjTwc06UKl+xpRablJWtnfwPtN1ktr7r/E5Zwi1P2hJfBo0V+aX9xRmfrtP/C4bxOovOP10l/hMP8AWV//AKNRhMmpJSlFNqKcopye6KezM+hbyDaHrpN7sNhIrplim+vjUdj1YxXHYLCVrRi54ejJqN8qbgrpXbdr33tnD9ZtCUcJWhTpYuljYyp53UpZcsXmksjyylt2J7+U6pwXY1VNG06d+2w9SrRfccuMj4stRLxFwbUy1lZFrKi1ljLmWsCgAAqSUltRES0wI8fQhVpzhUhGpCWxxmk4vbs2PpsYurOquCoY2OIpUI8Y042lKU4Q2qWeEZNqMk4rajJxU9y8b83n6j1tV6Wacp8kFZfOf+y+0mq2QAGVAAAAAAAAAAAOZ8K7tUv/AOHUX0nOP9x0ts5lwt734LH7cVBecuDg+l3F1HeVnGnHKud5n5jE0Sr4mguevRX+pEv021x8ldbFFfdv5zDo1XCUZxlllGSlFrepJ3T60QfQSOQ6+NvSWI6OIS+oh6WeZU1mxzXtzEeKtKP4Hm1cVUqTc6lSc5ytmnOcpSdlZXb37EkWpGZCjJ8n2onhhJvdH70Tzbzvsc/E2I4mSfs57/hy9PcIr2oaPrckPvxN44MMXUw+KlRqRy0sTFRvnTUa0LuGzpUpR7ric5p4iVtlSov8yfpM/SelK1Z05RyYbIkksNx0MzT2TlmnLtukqPoxlrNZ1D1rjj6CjUaji6UUq0di4xbuOiuZ8q5H0NX2VmkWsoxJ7HZXdtiva75jHVepezpNb/fIvuf86AJwClwKlzqKKcpNKKV227JItuco4RNbeyfWmGd8MmuMqLdiJLcl/DT5fdPbuSuV06cm3ud5NWS279yRu2icJxNGMPdeyn857/MvEcu4C9A5MNLHVJzlxk5U8PSc5OjCMHaVVQ3ZnK6T5FHZvZ1fjDInuCHjCvGEVKCPOVUwLwW5gBcAAKC5QowLK9aMIuc5KMIq8pSdkl0s5Zr1pCjjpVIxzKMcO4Qk9jlKNVVL5d6VovedK0ho6jXSVaGdR3Jymkupo8t6oYHfxFn0Vay5vldC6io+cquDjGTvGN77di/5yPqIXh4fAi+7FH0JX4OtFz30JeLEV1/cY74MNF/FVV/U1fOwODcTHZZNW2KMNi6kXShJblbqbO9vg5wHIq0e5Uh54lk+DnBv3ddfzUn/AGAcGzNXby7NrbhDZ42jG42MnaNOlPpdCllXjync8bwTYKrFR47ERSd+14ra+ntdpirgewyVo4rELo4ujb8Cjj0IWXsaa+bSppfgWuivgw+gjr8uCCnyY2p48NF/3IgqcD79zjkvnYT0VCDluEqSo1I1aTdOpDbGcdjXp5rbntW650TQHCDh6mWli3DDVnsVRu1Co+e79g+h7OnkJ1wN1G9ukIJfJwLb8V6pk4fgQwKeari8bVly5XQpp9HsJO3jKNhTuk1tTV01tTXOmBorg6weEVsPPFQS227NxGS/TCMlF9RdpPVfGT9r4/iOiWGo1I/ejf7RRYzztMacw2DV8RWjTdrqn7KrL5sFt5Vt3dJ5uL1A07O6/TULPZ2lB0H100mus8ijwK4jM5VcVSqttuXbVI5pPe5PK5N+MUazrVr1UxSdOmnQw3LFtOpUX8RrZb5K2c7Z4OhNF1MbUUI3hQT9VrW2KPLGPPI6vS4I4ppunhHZcs68l1S3ntUdRqsUoqVGMUrJRuklzJW2EF+jdMwoUqdClFU6VKEYQguSKVl3X0mbHWBmNHUyr8OHW/QSx1RqL3yP2lGXDTbZkU9LNmFDVaa98RkU9XZL3wDNhpJk0MczFp6FkvdmRDRzXKQTdmgs7BfOAPaABFUsUsXAC3KUsXgCzKMpeAI8gykgAjyjKSACPKMpIAIsgykoAiyDISgCLIUyEwAiyDISgCHKMhNYWKIcgyEtitgIchTITWFgiHIVJbACoAIoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//Z",
      rating: 4.9,
    ),
    Product(
      title: "Máy Pha Cà Phê Espresso Mini",
      price: 3200.000,
      description: "Áp suất 15 bar, có vòi đánh sữa, thiết kế inox cao cấp.",
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvHzLMHdLzSqkiccLcRA_toGz3o0lSam0kuA&s", // Ảnh Placeholder 5
      rating: 4.5,
    ),
    Product(
      title: "Đồng Hồ Thông Minh Chống Nước IP68",
      price: 1250.000,
      description: "Theo dõi sức khỏe, GPS, màn hình AMOLED 1.4 inch.",
      image:
          "data:image/jpeg;base64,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", // Ảnh Placeholder 6
      rating: 4.4,
    ),
    Product(
      title: "Camera An Ninh Wifi 360 Độ",
      price: 690.000,
      description:
          "Độ phân giải Full HD, đàm thoại 2 chiều, báo động chuyển động.",
      image:
          "data:image/jpeg;base64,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", // Ảnh Placeholder 7
      rating: 4.3,
    ),
    Product(
      title: "Máy Xay Sinh Tố Cầm Tay Mini",
      price: 450.000,
      description: "Sạc USB, dung tích 350ml, lưỡi dao inox 6 cánh.",
      image:
          "data:image/jpeg;base64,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", // Ảnh Placeholder 8
      rating: 4.6,
    ),
  ];

  Future<List<Product>> fetchAllProducts() async {
    // Giả lập thời gian tải
    await Future.delayed(const Duration(seconds: 1));
    return _mockProducts;
  }
}

// === KẾT THÚC THAY THẾ MockApiService ===
final MockApiService mockApiService = MockApiService();

// =====================================================================
// MÀN HÌNH DANH SÁCH SẢN PHẨM (ProductListingScreen)
// =====================================================================

class ProductListingScreen extends StatefulWidget {
  const ProductListingScreen({super.key});
  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  // Biến chứa các sản phẩm đã thêm vào giỏ hàng
  final List<Product> _shoppingCart = [];

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.grey.shade50,
    appBar: AppBar(
      title: const Text(
        "Danh Mục Sản Phẩm",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      backgroundColor: Colors.teal.shade600,
      centerTitle: true,
      foregroundColor: Colors.white,
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ShoppingCartScreen(cartItems: _shoppingCart),
                ),
              ),
            ),
            if (_shoppingCart.isNotEmpty)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    '${_shoppingCart.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: FutureBuilder<List<Product>>(
      future: mockApiService.fetchAllProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.teal),
          );
        }
        if (snapshot.hasError)
          return Center(child: Text("Lỗi tải dữ liệu: ${snapshot.error}"));

        final productData = snapshot.data ?? [];
        if (productData.isEmpty) {
          return const Center(child: Text("Không tìm thấy sản phẩm nào."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: productData.length,
          itemBuilder: (_, i) => _buildProductItem(productData[i]),
        );
      },
    ),
  );

  Widget _buildProductItem(Product p) {
    // Xử lý URL ảnh null hoặc trống
    final imgUrl = (p.image?.trim().isNotEmpty ?? false)
        ? p.image!
        : "https://via.placeholder.com/150?text=No+Image";

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            product: p,
            onAddToCart: () => _handleAddToCart(p),
          ),
        ),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imgUrl,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.title ?? "Sản phẩm không tên",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${(p.price ?? 0).toStringAsFixed(0)} ₫",
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rate_rounded,
                          color: Colors.amber,
                          size: 16,
                        ),
                        Text(
                          (p.rating ?? 4.5).toStringAsFixed(1),
                          style: const TextStyle(fontSize: 14),
                        ),
                        const Spacer(),
                        SizedBox(
                          height: 36,
                          child: IconButton(
                            icon: const Icon(
                              Icons.shopping_cart_checkout_rounded,
                              color: Colors.teal,
                            ),
                            onPressed: () => _handleAddToCart(p),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleAddToCart(Product p) {
    setState(() => _shoppingCart.add(p));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Đã thêm '${p.title ?? 'Sản phẩm'}' vào giỏ hàng!"),
        backgroundColor: Colors.teal.shade500,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

// =====================================================================
// MÀN HÌNH CHI TIẾT SẢN PHẨM (ProductDetailScreen)
// =====================================================================

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;
  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final imgUrl = (product.image?.trim().isNotEmpty ?? false)
        ? product.image!
        : "https://via.placeholder.com/250?text=No+Image";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi Tiết Sản Phẩm"),
        backgroundColor: Colors.teal.shade600,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imgUrl,
                    height: 280,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Text(
                product.title ?? "Sản phẩm không tên",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "${(product.price ?? 0).toStringAsFixed(0)} ₫",
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontWeight: FontWeight.w900,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.star_rate_rounded,
                    color: Colors.amber,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "Đánh giá: ${(product.rating ?? 4.5).toStringAsFixed(1)}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                "Mô tả chi tiết",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                product.description ??
                    "Sản phẩm này hiện chưa có mô tả chi tiết.",
                style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.shopping_cart_sharp),
          label: const Text("THÊM VÀO GIỎ HÀNG"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal.shade600,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          onPressed: () {
            onAddToCart();
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}

// =====================================================================
// MÀN HÌNH GIỎ HÀNG (ShoppingCartScreen)
// =====================================================================

class ShoppingCartScreen extends StatelessWidget {
  final List<Product> cartItems;
  const ShoppingCartScreen({super.key, required this.cartItems});

  // Hàm tính tổng tiền sử dụng getter
  double get _totalPrice =>
      cartItems.fold(0, (sum, item) => sum + (item.price ?? 0));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text("Giỏ Hàng Của Bạn"),
      backgroundColor: Colors.teal.shade600,
      foregroundColor: Colors.white,
    ),
    body: cartItems.isEmpty
        ? const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.remove_shopping_cart, size: 60, color: Colors.grey),
                SizedBox(height: 10),
                Text(
                  "Giỏ hàng trống. Hãy thêm sản phẩm!",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          )
        : ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: cartItems.length,
            separatorBuilder: (_, __) =>
                const Divider(height: 1, indent: 70, endIndent: 12),
            itemBuilder: (_, i) {
              final p = cartItems[i];
              final imgUrl = (p.image?.trim().isNotEmpty ?? false)
                  ? p.image!
                  : "https://via.placeholder.com/50?text=No+Image";
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.network(
                    imgUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  p.title ?? "Sản phẩm",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  "${(p.price ?? 0).toStringAsFixed(0)} ₫",
                  style: TextStyle(
                    color: Colors.red.shade600,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
              );
            },
          ),
    bottomNavigationBar: cartItems.isEmpty
        ? null
        : Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 5,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Tổng cộng:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "${_totalPrice.toStringAsFixed(0)} ₫",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Thanh toán thành công tổng cộng: ${_totalPrice.toStringAsFixed(0)} ₫",
                          ),
                          backgroundColor: Colors.green.shade600,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    child: const Text("TIẾN HÀNH THANH TOÁN"),
                  ),
                ),
              ],
            ),
          ),
  );
}
