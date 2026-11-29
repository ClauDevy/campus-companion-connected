import '../models/campus_resource.dart';

/// In-memory campus resources (no database needed for this exam).
const List<CampusResource> campusResources = <CampusResource>[
  CampusResource(
    id: 'RES-001',
    title: 'Library',
    description:
        'Quiet study areas, books, journals and research help for all '
        'students. Open on weekdays.',
    rating: 4.6,
  ),
  CampusResource(
    id: 'RES-002',
    title: 'Computer Laboratory',
    description:
        'Computers with the software needed for programming classes, plus '
        'free campus Wi-Fi.',
    rating: 4.3,
  ),
  CampusResource(
    id: 'RES-003',
    title: 'Student Services',
    description:
        'Help with enrollment concerns, student records and campus '
        'announcements.',
    rating: 4.1,
  ),
  CampusResource(
    id: 'RES-004',
    title: 'Guidance Office',
    description:
        'Counseling and student support for academic and personal '
        'concerns.',
    rating: 4.8,
  ),
];
