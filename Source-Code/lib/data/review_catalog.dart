class DemoReview {
  const DemoReview({
    required this.classId,
    required this.parentName,
    required this.rating,
    required this.comment,
  });

  final String classId;
  final String parentName;
  final double rating;
  final String comment;
}

const List<DemoReview> kDemoReviews = [
  DemoReview(
    classId: 'm1',
    parentName: 'Priya S. (Demo)',
    rating: 4.8,
    comment: 'My 5-year-old looks forward to piano every Monday. Very patient teacher.',
  ),
  DemoReview(
    classId: 'm2',
    parentName: 'David K. (Demo)',
    rating: 4.7,
    comment: 'Great beginner pacing and small group size.',
  ),
  DemoReview(
    classId: 'd1',
    parentName: 'Anita R. (Demo)',
    rating: 4.9,
    comment: 'Warm studio atmosphere and wonderful movement games.',
  ),
  DemoReview(
    classId: 'd2',
    parentName: 'Marcus T. (Demo)',
    rating: 4.6,
    comment: 'High energy class—our son gained so much confidence.',
  ),
  DemoReview(
    classId: 'a1',
    parentName: 'Elena M. (Demo)',
    rating: 4.8,
    comment: 'All art supplies are included and kids bring home lovely paintings.',
  ),
  DemoReview(
    classId: 'a2',
    parentName: 'Sonia L. (Demo)',
    rating: 4.7,
    comment: 'Creative clay projects that keep older kids engaged.',
  ),
  DemoReview(
    classId: 's1',
    parentName: 'Rahul V. (Demo)',
    rating: 4.9,
    comment: 'Coaches keep it fun and encouraging for little ones.',
  ),
  DemoReview(
    classId: 's2',
    parentName: 'Claire W. (Demo)',
    rating: 4.7,
    comment: 'Well-organized drills and friendly weekend schedule.',
  ),
  DemoReview(
    classId: 'r1',
    parentName: 'Kevin P. (Demo)',
    rating: 4.9,
    comment: 'Kids build real working robots and learn logic without feeling pressured.',
  ),
  DemoReview(
    classId: 'r2',
    parentName: 'Nadia H. (Demo)',
    rating: 4.8,
    comment: 'Hands-on circuits and great mentorship for curious learners.',
  ),
];

List<DemoReview> reviewsForClass(String classId) {
  return kDemoReviews.where((r) => r.classId == classId).toList();
}
