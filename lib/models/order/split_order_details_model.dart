import 'package:json_annotation/json_annotation.dart';
@JsonSerializable(checked: true)
class SplitOrderDetails {
  final int id;
  final OrderDetails order;
  final List<SplitOrderItem> splitOrderItems;
  final Status status;

  SplitOrderDetails({
    required this.id,
    required this.order,
    required this.splitOrderItems,
    required this.status,
  });

  factory SplitOrderDetails.fromJson(Map<String, dynamic> json) {
    return SplitOrderDetails(
        id: json['id'],
        order: OrderDetails.fromJson(json['order']),
        splitOrderItems: (json['split_order_items'] as List)
            .map((item) => SplitOrderItem.fromJson(item))
            .toList(),
        status: Status.fromJson(json['status'])
    );
  }
}

class OrderDetails {
  final int id;
  final double totalPrice;
  final int? couponId;
  final double finalTotal;
  final String? note;

  OrderDetails({
    required this.id,
    required this.totalPrice,
    this.couponId,
    required this.finalTotal,
    this.note,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      id: json['id'],
      totalPrice: double.parse(json['total_price'].toString()),
      couponId: json['coupon_id'],
      finalTotal: double.parse(json['final_total'].toString()),
      note: json['note'],
    );
  }
}

class Status {
  final int id;
  final String nameAr;
  final String nameEn;

  Status({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      id: json['id'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
    );
  }
}

class SplitOrderItem {
  final int id;
  final OrderItem orderItem;

  SplitOrderItem({
    required this.id,
    required this.orderItem,
  });

  factory SplitOrderItem.fromJson(Map<String, dynamic> json) {
    return SplitOrderItem(
      id: json['id'],
      orderItem: OrderItem.fromJson(json['order_item']),
    );
  }
}

class OrderItem {
  final int? productId;
  final int? productVariantId;
  final int quantity;
  final Map<String, dynamic>? variantAttributes;
  final Product? product;
  final Variant? variant;
  final Offer? offer;

  OrderItem({
    this.productId,
    this.productVariantId,
    required this.quantity,
    this.variantAttributes,
    this.product,
    this.variant,
    this.offer
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['product_id'],
      productVariantId: json['product_variant_id'],
      quantity: json['quantity'],
      variantAttributes: json['variant_attributes'] != null
          ? Map<String, dynamic>.from(json['variant_attributes'])
          : null,
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      variant: json['variant'] != null ? Variant.fromJson(json['variant']) : null,
      offer: json['offer'] != null ? Offer.fromJson(json['offer']) : null,
    );
  }

  String get productName {
    if (product != null) {
      return product!.name;
    } else if (variant != null) {
      return variant!.product.name;
    }
    else if (offer != null){
      return offer!.name;
    }
    return 'Unknown Product';
  }

  String? get productImage {
    if (product != null) {
      return product!.image;
    } else if (variant != null) {
      return variant!.product.image;
    }
    else if (offer != null) {
      return offer!.image;
    }
    return null;
  }
  String? get offerType {
    if (offer != null) {
      return offer!.type;
    }
    return null;
  }
}

class Product {
  final int id;
  final String name;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}

class Variant {
  final int id;
  final Product product;

  Variant({
    required this.id,
    required this.product,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      id: json['id'],
      product: Product.fromJson(json['product']),
    );
  }
}

class Offer {
  final int id;
  final String name;
  final String image;
  final String type;

  Offer({
    required this.id,
    required this.name,
    required this.image,
    required this.type
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      type: json['type']
    );
  }
}
