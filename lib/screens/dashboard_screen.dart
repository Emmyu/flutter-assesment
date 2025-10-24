import 'package:flutter/material.dart';
import 'package:medcare_hub/components/appointment_options.dart';
import 'package:medcare_hub/components/medical_categories.dart';
import 'package:medcare_hub/components/doctor_carousel.dart';
import 'package:medcare_hub/components/nearby_centers.dart';
import 'package:medcare_hub/components/nearby_doctors.dart';
import 'package:medcare_hub/components/search_field.dart';
import 'package:medcare_hub/components/custom_text.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isAtBottom = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;

    if (current >= maxScroll - 20) {
      // near bottom
      if (!_isAtBottom) {
        setState(() => _isAtBottom = true);
      }
    } else {
      if (_isAtBottom) {
        setState(() => _isAtBottom = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A61B4),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 80),
            CustomText(
              text: "Medical Center",
              size: 24,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 24),

            // The white rounded container that changes shape
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: _isAtBottom
                    ? BorderRadius.circular(24) // fully rounded
                    : const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
              ),
              child: const _BottomSheetContent(),
            ),

            // Footer section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              color: const Color(0xff0A61B4),
              child: Column(
                children: [
                  Image.asset(
                    "assets/icons/medcare_shield_icon.png",
                    height: 70,
                    width: 70,
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    width: 300,
                    child: Text(
                      "Information shared via forms is encrypted and can only be viewed by those you share it with.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomSheetContent extends StatelessWidget {
  const _BottomSheetContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              width: 50,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          // Search Row
          Row(
            children: [
              const Expanded(child: SearchField()),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  child: Image.asset(
                    "assets/icons/medcare_location_icon.png",
                    height: 24,
                    width: 24,
                  ),
                  onTap: () {},
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // List of Doctors
          const DoctorScheduleCarousel(),

          // Booking Buttons
          const AppointmentOptionsRow(),

          // Categories Section
          const MedicalCategoriesSection(),
          const SizedBox(height: 24),

          // Nearest Doctor
          const NearbyDoctorsSection(),

          // Nearest Centers
          const NearbyMedicalCentersSection(),
        ],
      ),
    );
  }
}
