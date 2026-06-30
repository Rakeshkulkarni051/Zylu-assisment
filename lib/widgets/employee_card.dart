import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../core/app_constants.dart';
import '../core/date_utils.dart' as app_date_utils;
import 'green_badge.dart';

class EmployeeCard extends StatelessWidget {
  final Employee employee;

  const EmployeeCard({super.key, required this.employee});

  Color _hexToColor(String hex) {
    hex = hex.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    final years = app_date_utils.DateUtils.calculateYearsWorked(
      employee.joiningDate,
    );
    final isEligible = app_date_utils.DateUtils.isEligibleForBadge(
      employee.joiningDate,
      employee.isActive,
    );
    final avatarColor = _hexToColor(employee.avatarColor);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppConstants.bgCard,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        boxShadow: isEligible
            ? [
                BoxShadow(
                  color: AppConstants.activeGreen.withOpacity(0.25),
                  blurRadius: 24,
                  spreadRadius: 1,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
        border: Border.all(
          color: isEligible
              ? AppConstants.activeGreen.withOpacity(0.5)
              : Colors.grey.withOpacity(0.08),
          width: isEligible ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: avatarColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: avatarColor.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          _getInitials(employee.name),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Name + Designation
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            employee.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppConstants.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            employee.designation,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppConstants.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            employee.department,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppConstants.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Status dot
                    Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: employee.isActive
                            ? AppConstants.activeGreen
                            : AppConstants.inactiveGray,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                Divider(color: Colors.grey.withOpacity(0.1), height: 1),
                const SizedBox(height: 12),

                // Details row
                Row(
                  children: [
                    Expanded(
                      child: _DetailItem(
                        icon: Icons.calendar_today_outlined,
                        label: 'Joined',
                        value: app_date_utils.DateUtils.formatDate(
                          employee.joiningDate,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _DetailItem(
                        icon: Icons.timelapse_outlined,
                        label: 'Experience',
                        value: '$years yrs',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: _DetailItem(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: employee.email,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: _DetailItem(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: employee.phone,
                      ),
                    ),
                  ],
                ),

                // Green badge if eligible
                if (isEligible) ...[
                  const SizedBox(height: 12),
                  const GreenBadge(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppConstants.textMuted),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppConstants.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
