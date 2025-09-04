import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/Partner.dart';
import '../../cubit/partner/partner_cubit.dart';
import '../../widgets/partner.dart';


class PartnersSection extends StatefulWidget {
  const PartnersSection({super.key});

  @override
  State<PartnersSection> createState() => _PartnersSectionState();
}

class _PartnersSectionState extends State<PartnersSection> {
  final ScrollController _scrollController = ScrollController();
  late Timer _timer;
  double scrollSpeed = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => startScrolling());
  }

  void startScrolling() {
    _timer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double current = _scrollController.offset + scrollSpeed;

        if (current >= maxScroll) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.jumpTo(current);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 300.0, right: 300),
      child: SizedBox(
        height: 100,
        child: BlocBuilder<PartnersCubit, List<Partner>>(
          builder: (context, partners) {
            return ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: partners.length * 2,
              itemBuilder: (context, index) {
                final partner = partners[index % partners.length];
                return PartnerCardWidget(partner: partner);
              },
            );
          },
        ),
      ),
    );
  }
}
