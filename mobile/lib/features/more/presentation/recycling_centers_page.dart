import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/soft_card.dart';

class RecyclingCentersPage extends StatelessWidget {
  const RecyclingCentersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Points de collecte',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const SoftCard(
            backgroundColor: AppColors.primaryDark,
            border: Border.fromBorderSide(BorderSide.none),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trouvez rapidement vos points de tri',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Cette page rassemble les centres et bornes utiles pour plastique, verre, metal et papier.',
                  style: TextStyle(
                    color: Color(0xD9FFFFFF),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          for (final center in _centers) ...[
            _CenterCard(center: center),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _CenterCard extends StatelessWidget {
  const _CenterCard({required this.center});

  final _CenterData center;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.place_outlined, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      center.name,
                      style: const TextStyle(
                        color: AppColors.primaryDark,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      center.distance,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  center.status,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            center.address,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Accepte: ${center.materials}',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Horaires: ${center.schedule}',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterData {
  const _CenterData({
    required this.name,
    required this.distance,
    required this.status,
    required this.address,
    required this.materials,
    required this.schedule,
  });

  final String name;
  final String distance;
  final String status;
  final String address;
  final String materials;
  final String schedule;
}

const List<_CenterData> _centers = [
  _CenterData(
    name: 'Centre Vert Municipal',
    distance: '1.2 km',
    status: 'Ouvert',
    address: 'Avenue de l Environnement, Bloc A',
    materials: 'Plastique, carton, aluminium, piles',
    schedule: 'Lun-Sam, 08:00 - 18:00',
  ),
  _CenterData(
    name: 'Point de tri Riviera',
    distance: '2.8 km',
    status: 'Ouvert',
    address: 'Rue des Jardins, Carrefour Central',
    materials: 'Verre, metal, PET, papier',
    schedule: 'Tous les jours, 07:30 - 20:00',
  ),
  _CenterData(
    name: 'Depot Recyclage Nord',
    distance: '4.5 km',
    status: 'Ferme a 17h',
    address: 'Zone industrielle, Lot 14',
    materials: 'Encombrants, electronique, plastique dur',
    schedule: 'Lun-Ven, 09:00 - 17:00',
  ),
];
