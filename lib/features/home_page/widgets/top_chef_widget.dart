import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:untitled7/core/utils/app_colors.dart';
import 'package:untitled7/features/home_page/managers/top_chef_view_model.dart';

class TopChefWidget extends StatefulWidget {
  final List<dynamic> jsonData;

  const TopChefWidget({super.key, required this.jsonData});

  @override
  State<TopChefWidget> createState() => _TopChefWidgetState();
}
class _TopChefWidgetState extends State<TopChefWidget> {
  late TopChefViewModel vm;
  @override
  void initState() {
    super.initState();
    vm = TopChefViewModel();
    vm.fetchTopChef(widget.jsonData);
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TopChefViewModel>.value(
      value: vm,
      child: Consumer<TopChefViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoadingTopChef) {
            return const Center(child: CircularProgressIndicator());
          }
          if (vm.error != null) {
            return Center(child: Text('Error: ${vm.error}'));
          }
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 38.w, vertical: 19.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Top Chef',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.redPinkMain,
                  ),
                ),
                SizedBox(height: 10.h),
                SizedBox(
                  height: 110.h,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.chefs.length,
                    itemBuilder: (context, index) {
                      final chef = vm.chefs[index];
                      return Padding(
                        padding: EdgeInsets.only(right: 20.w),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.network(
                                chef.photo,
                                width: 83.w,
                                height: 74.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              chef.firstName,
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
