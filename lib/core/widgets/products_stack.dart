/*import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:cofee_dashboard/features/editing_product/presentation/views/editing_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductStack extends StatelessWidget {
  const ProductStack({
    super.key,
    required this.i,
    required this.productEntity,
    this.onDelete,
  });
  final int i;
  final ProductEntity productEntity;

  final void Function()? onDelete;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 179.h,
      width: 166.w,
      decoration: BoxDecoration(
        color: Color(0xFFCE9760),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: InkWell(
        onLongPress: () {},
        onTap: () {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
              builder: (co) => EditingView(
                    productEntity: productEntity,
                  )));
        },
        child: Stack(
          children: [
            Positioned(
              top: 16.h,
              bottom: 83.h,
              right: 40.w,
              left: 45.w,
              child:
                  Image.network(productEntity.image, height: 90.h, width: 95.w),
            ),
            Positioned(
              top: 118.h,
              right: 9.w,
              left: 89.w,
              child: Text(
                productEntity.name,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.katibeh(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Positioned(
              top: 116.h,
              bottom: 53.h,
              right: 127.w,
              left: 8.w,
              child: Text('${productEntity.price} \$',
                  style: GoogleFonts.lalezar(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white),
                  textDirection: TextDirection.rtl),
            ),
            Positioned(
              top: 146.h,
              bottom: 17.h,
              right: 9.w,
              left: 56.w,
              child: Text(
                productEntity.subTitle,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.mirza(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                    color: Colors.white),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Positioned(
              top: 10.h,
              right: 134.w,
              bottom: 152.h,
              left: 7.w,
              child: InkWell(
                onTap: onDelete,
                child: Icon(
                  Icons.delete,
                  color: Colors.brown,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/
