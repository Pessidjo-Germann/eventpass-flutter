import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/blocs/cart/cart_cubit.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubPageHeader extends StatelessWidget implements PreferredSizeWidget {
  const SubPageHeader({this.showCart = true, super.key});

  final bool showCart;

  @override
  Size get preferredSize => const EpAppHeader().preferredSize;

  @override
  Widget build(BuildContext context) {
    final count = context.select<CartCubit, int>((c) => c.state.itemCount);
    return EpAppHeader(
      onBack: () => unawaited(context.router.maybePop()),
      cartCount: count,
      onCart: showCart ? () => unawaited(context.router.push(const CartRoute())) : null,
    );
  }
}
