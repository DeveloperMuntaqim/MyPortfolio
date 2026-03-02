import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final ScrollController scrollController = ScrollController();
  
  final rxIsScrolled = false.obs;
  final rxActiveSection = 0.obs;
  final rxHoveredNavIndex = (-1).obs;

  // Global Keys for Sections
  final introKey = GlobalKey();
  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final servicesKey = GlobalKey(); // New
  final experienceKey = GlobalKey();
  final projectsKey = GlobalKey();
  final processKey = GlobalKey();
  final contactKey = GlobalKey();
  final footerKey = GlobalKey();
  
  late final List<Map<String, dynamic>> sections; // Defined in onInit

  @override
  void onInit() {
    super.onInit();
    sections = [
      {"name": "Home", "key": introKey, "icon": Icons.home_rounded},
      {"name": "About", "key": aboutKey, "icon": Icons.person_rounded},
      {"name": "Skills", "key": skillsKey, "icon": Icons.code_rounded},
      {"name": "Services", "key": servicesKey, "icon": Icons.design_services_rounded}, // New
      {"name": "Experience", "key": experienceKey, "icon": Icons.work_rounded},
      {"name": "Projects", "key": projectsKey, "icon": Icons.grid_view_rounded},
      {"name": "Process", "key": processKey, "icon": Icons.timeline_rounded},
      {"name": "Contact", "key": contactKey, "icon": Icons.mail_rounded},
    ];
    
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final scrolled = scrollController.offset > 50;
    if (scrolled != rxIsScrolled.value) {
      rxIsScrolled.value = scrolled;
    }
    
    // Optional: Detect active section based on scroll position could go here
  }

  void scrollToSection(int index) {
    rxActiveSection.value = index;
    final key = sections[index]["key"] as GlobalKey;
    final context = key.currentContext;
    
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOutCubicEmphasized,
      );
    }
  }
  
  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOutCubicEmphasized,
    );
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
