import '../../core/backend/dto/category_dto.dart';
import '../../core/backend/dto/brand_dto.dart';
import '../../core/backend/dto/business_dto.dart';
import '../../core/backend/dto/product_dto.dart';
import '../../core/backend/dto/product_variant_dto.dart';
import '../../core/backend/dto/variant_option_dto.dart';

import '../models/category_model.dart';
import '../models/brand_model.dart';
import '../models/business_model.dart';
import '../models/product_model.dart';
import '../models/product_variant_model.dart';
import '../models/variant_option_model.dart';

extension CategoryDtoMapper on CategoryDto {
  CategoryModel toModel() => CategoryModel(
        id: id,
        parentId: parentId,
        name: name,
        slug: slug,
        imageUrl: imageUrl,
        isActive: isActive,
        sortOrder: sortOrder ?? 0,
        iconName: iconName,
      );
}

extension BrandDtoMapper on BrandDto {
  BrandModel toModel() => BrandModel(
        id: id,
        name: name,
        slug: slug,
        logoUrl: logoUrl,
        isActive: isActive,
      );
}

extension BusinessDtoMapper on BusinessDto {
  BusinessModel toModel() => BusinessModel(
        id: id,
        name: name,
        isActive: isActive,
        logoUrl: logoUrl,
      );
}

extension ProductDtoMapper on ProductDto {
  ProductModel toModel({num? minPrice}) => ProductModel(
        id: id,
        name: name,
        slug: slug,
        categoryId: categoryId,
        businessId: businessId,
        brandId: brandId,
        imageUrl: imageUrl,
        isActive: isActive,
        minPrice: minPrice,
      );
}

extension ProductVariantDtoMapper on ProductVariantDto {
  ProductVariantModel toModel() => ProductVariantModel(
        id: id,
        productId: productId,
        sku: sku,
        price: price,
        stock: stock,
        imageUrl: imageUrl,
        isActive: isActive,
      );
}

extension VariantOptionDtoMapper on VariantOptionDto {
  VariantOptionModel toModel() => VariantOptionModel(
        id: id,
        variantId: variantId,
        name: optionName,
        value: optionValue,
      );
}
