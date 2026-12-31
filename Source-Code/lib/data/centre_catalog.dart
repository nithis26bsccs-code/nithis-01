import '../models/learning_centre.dart';

const List<LearningCentre> kSampleCentres = [
  LearningCentre(
    id: 'c1',
    name: 'Harmony Kids Studio',
    location: 'Downtown',
    address: '120 Maple Street, Suite 2B, Downtown',
    phone: '(555) 234-5678',
    email: 'hello@harmonykids.demo',
  ),
  LearningCentre(
    id: 'c2',
    name: 'Melody Loft',
    location: 'Westside',
    address: '45 Oak Avenue, Westside',
    phone: '(555) 345-6789',
    email: 'info@melodyloft.demo',
  ),
  LearningCentre(
    id: 'c3',
    name: 'Grace Steps Academy',
    location: 'North Park',
    address: '88 Birch Road, North Park',
    phone: '(555) 456-7890',
    email: 'contact@gracesteps.demo',
  ),
  LearningCentre(
    id: 'c4',
    name: 'Urban Beat Studio',
    location: 'Downtown',
    address: '210 Pine Plaza, Downtown',
    phone: '(555) 567-8901',
    email: 'dance@urbanbeat.demo',
  ),
  LearningCentre(
    id: 'c5',
    name: 'Bright Brush Atelier',
    location: 'Eastview',
    address: '14 Cedar Lane, Eastview',
    phone: '(555) 678-9012',
    email: 'art@brightbrush.demo',
  ),
  LearningCentre(
    id: 'c6',
    name: 'Crafty Hands Studio',
    location: 'Westside',
    address: '72 Willow Way, Westside',
    phone: '(555) 789-0123',
    email: 'studio@craftyhands.demo',
  ),
  LearningCentre(
    id: 'c7',
    name: 'Greenfield Youth Club',
    location: 'North Park',
    address: '300 Parkside Drive, North Park',
    phone: '(555) 890-1234',
    email: 'sports@greenfield.demo',
  ),
  LearningCentre(
    id: 'c8',
    name: 'Ace Court Academy',
    location: 'Eastview',
    address: '55 Tennis Court Road, Eastview',
    phone: '(555) 901-2345',
    email: 'coach@acecourt.demo',
  ),
  LearningCentre(
    id: 'c9',
    name: 'SparkBot Lab',
    location: 'Downtown',
    address: '180 Tech Hub, Floor 3, Downtown',
    phone: '(555) 012-3456',
    email: 'lab@sparkbot.demo',
  ),
  LearningCentre(
    id: 'c10',
    name: 'TechSprout Workshop',
    location: 'Westside',
    address: '95 Innovation Blvd, Westside',
    phone: '(555) 123-4567',
    email: 'team@techsprout.demo',
  ),
];

LearningCentre findCentreByName(String providerName) {
  return kSampleCentres.firstWhere(
    (c) => c.name == providerName,
    orElse: () => LearningCentre(
      id: 'demo',
      name: providerName,
      location: 'Local Area',
      address: 'Sample Address',
      phone: '(555) 000-0000',
      email: 'demo@skillsprout.demo',
    ),
  );
}
