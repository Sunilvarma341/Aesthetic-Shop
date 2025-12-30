import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

class StoreProfileScreen extends StatefulWidget {
  final String? storeId;
  const StoreProfileScreen({Key? key, this.storeId}) : super(key: key);

  @override
  State<StoreProfileScreen> createState() => _StoreProfileScreenState();
}

class _StoreProfileScreenState extends State<StoreProfileScreen> {
  final Map<String, bool> _selected = {};

  final List<Map<String, dynamic>> _services = [
    {'id': 's1', 'name': 'Swedish Massage', 'price': 4000},
    {'id': 's2', 'name': 'Deep Tissue Massage', 'price': 6200},
    {'id': 's3', 'name': 'Hot Stone Massage', 'price': 8500},
  ];

  @override
  Widget build(BuildContext context) {
    final gold = const Color(0xFFB88A3D);
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Top banner (image area)
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                  child: Container(
                    height: 170,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F3F3),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),

                    child: Image.asset(
                      'assets/images/renew_day.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Floating white card
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: -40,
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Logo
                              Container(
                                width: 54,
                                height: 54,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFD32F2F),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'H',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),

                              // Name + details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Oasis Spa Haven',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),

                                    Row(
                                      children: const [
                                        Icon(
                                          Icons.place,
                                          size: 14,
                                          color: Colors.black54,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          'Madhapur',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        SizedBox(width: 12),
                                        Icon(
                                          Icons.location_on_outlined,
                                          size: 14,
                                          color: Colors.black54,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          '3.5 km',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        SizedBox(width: 12),
                                        Icon(
                                          Icons.star,
                                          size: 14,
                                          color: Colors.amber,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          '4.5',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Row(
                              children: [
                                // Offer Icon
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.percent,
                                    color: Color(0xFF2E7D32),
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),

                                // Offer text
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: const [
                                      Text(
                                        'Use code DSaloon',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        'Get ₹500 off on orders above 100/-',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.more_horiz,
                                  color: Colors.black45,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 56),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingMedium,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter chips
                  Wrap(
                    spacing: 8,
                    children: [
                      _chip('All', true),
                      _chip('Home-visit'),
                      _chip('Walk-in'),
                      _chip('Male'),
                      _chip('Female'),
                    ],
                  ),

                  const SizedBox(height: AppTheme.spacingMedium),

                  // Services section
                  Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      title: Text(
                        'Massage Therapy',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      initiallyExpanded: true,
                      children: _services.map((s) => _serviceTile(s)).toList(),
                    ),
                  ),
                  Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      title: Text(
                        'Hair Cut Wash & Style',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      initiallyExpanded: true,
                      children: _services.map((s) => _serviceTile(s)).toList(),
                    ),
                  ),

                  const SizedBox(height: 96),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            Expanded(child: Text('${_selected.length} Services added')),

            AppPrimaryButton(
              onTap: () {
                GoRouter.of(context).push(AppConstants.serviceBooking);
              },
              text: 'Check out',
              isEnabled: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceTile(Map<String, dynamic> s) {
    final id = s['id'] as String;
    final selected = _selected[id] ?? false;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Experience relaxation and stress relief with long, flowing strokes and gentle kneading techniques.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      '₹${s['price']}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '• 60 Mins • Walkin',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.self_improvement, size: 22),
              ),
              const SizedBox(height: 12),
              !selected
                  ? AppPrimaryButton(
                      onTap: () {
                        setState(() {
                          if (selected) {
                            _selected.remove(id);
                          } else {
                            _selected[id] = true;
                          }
                        });
                      },
                      text: selected ? 'Remove' : 'Add',
                    )
                  : AppOutlineButton(
                      horizontalPadding: 14,
                      onTap: () {
                        setState(() {
                          if (selected) {
                            _selected.remove(id);
                          } else {
                            _selected[id] = true;
                          }
                        });
                      },
                      text: selected ? 'Remove' : 'Add',
                    ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, [bool selected = false]) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFB88A3D) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        label,
        style: TextStyle(color: selected ? Colors.white : Colors.black87),
      ),
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isEnabled;
  final double horizontalPadding;
  const AppPrimaryButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isEnabled = true,
    this.horizontalPadding = 32,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        decoration: BoxDecoration(
          color: isEnabled
              ? const Color(0xFF9C8352) // 🔥 premium brown-gold
              : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10), // pill shape
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

class AppOutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isEnabled;
  final double horizontalPadding;
  final double verticalH;

  const AppOutlineButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isEnabled = true,
    this.horizontalPadding = 32,
    this.verticalH = 40,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: Container(
        height: verticalH,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isEnabled
                ? const Color(0xFF9C8352) // same as filled
                : Colors.grey.shade400,
            width: 1.4,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isEnabled ? const Color(0xFF9C8352) : Colors.grey.shade500,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
