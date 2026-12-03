import 'dart:async';

import 'package:eventpass_poc/app/di/injection.dart';
import 'package:eventpass_poc/blocs/catalog/catalog_cubit.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CatalogScope extends StatelessWidget {
  const CatalogScope({required this.builder, super.key});

  final Widget Function(BuildContext context, CatalogState state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = getIt<CatalogCubit>();
        unawaited(cubit.load());
        return cubit;
      },
      child: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) => switch (state.status) {
          CatalogStatus.loading => const Center(child: CircularProgressIndicator()),
          CatalogStatus.failure => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Something went wrong.', style: context.text.title),
                const SizedBox(height: EpSpacing.md),
                EpPrimaryButton(label: 'Retry', onPressed: () => context.read<CatalogCubit>().load()),
              ],
            ),
          ),
          CatalogStatus.success => builder(context, state),
        },
      ),
    );
  }
}
