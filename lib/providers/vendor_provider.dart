import 'package:flutter/material.dart';

import '../models/gallery_model.dart';
import '../models/inquiry_model.dart';
import '../models/notification_model.dart';
import '../models/quotation_model.dart';
import '../models/review_model.dart';
import '../models/rfq_model.dart';
import '../models/vendor_model.dart';

class VendorProvider extends ChangeNotifier {
  VendorModel _vendor = VendorModel.initial();

  VendorModel get vendor => _vendor;

  int period = 30; // 7, 30, 90
  String inquiryFilter = 'All';
  String searchQuery = '';
  int? selectedInquiryId;
  Map<int, String> inquiryNotes = {};

  List<List<int>> profileChecklist = [
    [1, 1], // Write your business description
    [2, 1], // Add working hours
    [3, 0], // Add website and address
    [4, 1], // List your service areas
    [5, 1], // Upload at least 5 photos
    [6, 0], // Add your services or products
  ];

  final List<InquiryModel> _inquiries = [
    InquiryModel(
      id: 1,
      customerName: 'Meera Patel',
      requirement: 'Walnut wardrobe, master bedroom',
      detailText: 'Floor-to-ceiling sliding wardrobe in walnut with a loft. Room is 12 × 14 ft, delivery by January.',
      budgetRange: '₹1.8–2.4 lakh',
      city: 'Ahmedabad',
      status: 'New',
      timestamp: '42 min ago',
    ),
    InquiryModel(
      id: 2,
      customerName: 'Rahul Desai',
      requirement: '6-seater dining table',
      detailText: 'Solid teak table with six chairs, matte finish. Can you share previous work?',
      budgetRange: '₹70,000–90,000',
      city: 'Gandhinagar',
      status: 'New',
      timestamp: '3 h ago',
    ),
    InquiryModel(
      id: 3,
      customerName: 'Studio Nine Architects',
      requirement: 'Office workstations, 24 seats',
      detailText: 'Fitting out 2,400 sq ft. Need 24 modular workstations and 2 meeting tables.',
      budgetRange: '₹6–8 lakh',
      city: 'Ahmedabad',
      status: 'Contacted',
      timestamp: 'Yesterday',
    ),
    InquiryModel(
      id: 4,
      customerName: 'Nisha Trivedi',
      requirement: 'TV unit and study table',
      detailText: 'Wall-mounted TV unit with closed storage and a matching study table.',
      budgetRange: '₹55,000–70,000',
      city: 'Sanand',
      status: 'Quote sent',
      timestamp: '2 days ago',
    ),
    InquiryModel(
      id: 5,
      customerName: 'Kunal Joshi',
      requirement: 'Queen bed with storage',
      detailText: 'Hydraulic storage bed, upholstered headboard in grey.',
      budgetRange: '₹38,000–45,000',
      city: 'Ahmedabad',
      status: 'Converted',
      timestamp: '4 days ago',
    ),
  ];

  final List<ReviewModel> _reviews = [
    ReviewModel(
      id: 1,
      clientName: 'Sneha Kapadia',
      rating: 5,
      text: 'Delivered a week early and the finish is flawless. The team cleaned up too.',
      vendorReply: '',
    ),
    ReviewModel(
      id: 2,
      clientName: 'Harsh Vora',
      rating: 4,
      text: 'Good teak and sensible pricing. Installation slipped two days but they kept us informed.',
      vendorReply:
          'Thank you, Harsh. We have since added a second installation crew.',
    ),
    ReviewModel(
      id: 3,
      clientName: 'Manoj Parekh',
      rating: 3,
      text: 'Good furniture, but one hinge needed replacing within a month. Fixed promptly.',
      vendorReply: '',
    ),
  ];

  final List<GalleryModel> _gallery = [
    GalleryModel(
      id: 1,
      title: 'Walnut sliding wardrobe',
      colorGradientIndex: 0,
    ),
    GalleryModel(id: 2, title: 'Fluted oak TV unit', colorGradientIndex: 1),
    GalleryModel(
      id: 3,
      title: 'Marble-top dining table',
      colorGradientIndex: 2,
    ),
    GalleryModel(id: 4, title: 'Sage study nook', colorGradientIndex: 3),
    GalleryModel(id: 5, title: 'Brass-inlay console', colorGradientIndex: 4),
  ];

  final List<NotificationItemModel> _notifications = [
    NotificationItemModel(
      id: 1,
      isUnread: true,
      title: 'New enquiry from Meera Patel',
      subtitle: 'Walnut wardrobe · ₹1.8–2.4 lakh',
      time: '42 min ago',
    ),
    NotificationItemModel(
      id: 2,
      isUnread: true,
      title: 'New enquiry from Rahul Desai',
      subtitle: '6-seater dining table',
      time: '3 h ago',
    ),
    NotificationItemModel(
      id: 3,
      isUnread: false,
      title: 'Sneha Kapadia left a 5-star review',
      subtitle: 'Reply to thank her.',
      time: '3 days ago',
    ),
  ];

  final List<RfqModel> _rfqs = [
    RfqModel(
      id: 'rfq_1',
      title: 'Luxury Villa Interior Fit-out',
      clientName: 'Oberoi Realty Client',
      location: 'Juhu, Mumbai',
      estimatedBudget: 2500000,
      deadline: DateTime.now().add(const Duration(days: 5)),
      description:
          'Complete turnkey interior design and execution for 4000 sq.ft villa.',
      isApplied: false,
    ),
  ];

  final List<QuotationModel> _quotations = [
    QuotationModel(
      id: 'qt_1',
      projectName: '3BHK Interior Design',
      clientName: 'Amit Verma',
      amount: 650000,
      date: DateTime.now().subtract(const Duration(days: 3)),
      status: 'Pending',
    ),
  ];

  final List<Map<String, dynamic>> _supportTickets = [
    {
      'id': 'TICK_1024',
      'subject': 'Listing verification update query',
      'status': 'Resolved',
      'date': '2026-02-10',
    },
  ];

  List<InquiryModel> get inquiries => _inquiries;
  List<ReviewModel> get reviews => _reviews;
  List<GalleryModel> get gallery => _gallery;
  List<NotificationItemModel> get notifications => _notifications;
  List<RfqModel> get rfqs => _rfqs;
  List<QuotationModel> get quotations => _quotations;
  List<Map<String, dynamic>> get supportTickets => _supportTickets;

  int get totalInquiriesCount => _inquiries.length;
  int get activeTendersCount => _rfqs.length;
  int get totalQuotationsCount => _quotations.length;
  double get profileCompletion => 85.0;

  int get newLeadsCount => _inquiries.where((l) => l.status == 'New').length;

  double get averageRating {
    if (_reviews.isEmpty) return 0.0;
    return _reviews.fold(0.0, (sum, r) => sum + r.rating) / _reviews.length;
  }

  void setPeriod(int p) {
    period = p;
    notifyListeners();
  }

  void setInquiryFilter(String f) {
    inquiryFilter = f;
    notifyListeners();
  }

  void setSearchQuery(String q) {
    searchQuery = q;
    notifyListeners();
  }

  void setSelectedInquiry(int? id) {
    selectedInquiryId = id;
    notifyListeners();
  }

  void updateInquiryStatus(int id, String newStatus) {
    final idx = _inquiries.indexWhere((l) => l.id == id);
    if (idx != -1) {
      _inquiries[idx] = _inquiries[idx].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  void saveInquiryNote(int id, String note) {
    inquiryNotes[id] = note;
    notifyListeners();
  }

  void completeChecklistItem(int index) {
    if (index >= 0 && index < profileChecklist.length) {
      profileChecklist[index][1] = 1;
      notifyListeners();
    }
  }

  void addGalleryPhoto(String title) {
    final lim = _vendor.membershipPlan == 'Free'
        ? 6
        : _vendor.membershipPlan == 'Professional'
        ? 30
        : 100;
    if (_gallery.length >= lim) return;
    _gallery.insert(
      0,
      GalleryModel(
        id: DateTime.now().millisecondsSinceEpoch,
        title: title,
        colorGradientIndex: _gallery.length % 7,
      ),
    );
    notifyListeners();
  }

  void deleteGalleryPhoto(int index) {
    if (index >= 0 && index < _gallery.length) {
      _gallery.removeAt(index);
      notifyListeners();
    }
  }

  void replyToReview(int id, String reply) {
    final idx = _reviews.indexWhere((r) => r.id == id);
    if (idx != -1) {
      _reviews[idx] = _reviews[idx].copyWith(vendorReply: reply);
      notifyListeners();
    }
  }

  void upgradePlan(String planName) {
    _vendor = _vendor.copyWith(membershipPlan: planName);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var n in _notifications) {
      n.isUnread = false;
    }
    notifyListeners();
  }

  void applyRfq(String rfqId) {
    final index = _rfqs.indexWhere((r) => r.id == rfqId);
    if (index != -1) {
      _rfqs[index] = RfqModel(
        id: _rfqs[index].id,
        title: _rfqs[index].title,
        clientName: _rfqs[index].clientName,
        location: _rfqs[index].location,
        estimatedBudget: _rfqs[index].estimatedBudget,
        deadline: _rfqs[index].deadline,
        description: _rfqs[index].description,
        isApplied: true,
      );
      notifyListeners();
    }
  }

  void addQuotation(QuotationModel quotation) {
    _quotations.insert(0, quotation);
    notifyListeners();
  }

  void addSupportTicket(String subject) {
    _supportTickets.insert(0, {
      'id': 'TICK_${1060 + _supportTickets.length}',
      'subject': subject,
      'status': 'Open',
      'date': DateTime.now().toString().substring(0, 10),
    });
    notifyListeners();
  }

  void updateVendorProfile({
    required String name,
    required String businessName,
    required String city,
    required String category,
  }) {
    _vendor = _vendor.copyWith(
      name: name,
      businessName: businessName,
      city: city,
      category: category,
    );
    notifyListeners();
  }
}
