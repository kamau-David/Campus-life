import '../models/models.dart';

const demoPassword = 'meru2026';
const initialFeesBalance = 18500;

const currentStudent = Student(
  name: 'Davian',
  studentNo: 'CT201/123456/25',
  course: 'BSc Computer Science',
  year: 'Year 3, Semester 1',
  email: 'davian@students.meru.ac.ke',
);

const bannerUrl =
    'https://images.unsplash.com/photo-1562774053-701939374585?w=900&q=70';

const sessions = [
  // Monday
  ClassSession(1, 'CCS 3201', 'Software Engineering', 'LH 4', 'Dr. Mutua', '08:00', '10:00'),
  ClassSession(1, 'CCS 3203', 'Data Structures & Algorithms', 'Lab 2', 'Mr. Kimathi', '11:00', '13:00'),
  ClassSession(1, 'CCS 3207', 'Computer Networks', 'LH 2', 'Ms. Kaburu', '14:00', '16:00'),
  // Tuesday
  ClassSession(2, 'CCS 3205', 'Mobile App Development', 'Lab 1', 'Ms. Mwende', '09:00', '12:00'),
  ClassSession(2, 'MAT 3101', 'Discrete Mathematics', 'LH 6', 'Dr. Gitonga', '14:00', '16:00'),
  // Wednesday
  ClassSession(3, 'CCS 3209', 'Database Systems', 'Lab 3', 'Mr. Mwiti', '08:00', '10:00'),
  ClassSession(3, 'CCS 3201', 'Software Engineering Tutorial', 'LH 4', 'Dr. Mutua', '10:00', '11:00'),
  ClassSession(3, 'COM 3102', 'Communication Skills', 'LH 1', 'Ms. Nkirote', '13:00', '15:00'),
  // Thursday
  ClassSession(4, 'CCS 3205', 'Mobile App Development (Practical)', 'Lab 1', 'Ms. Mwende', '08:00', '10:00'),
  ClassSession(4, 'CCS 3207', 'Networks Lab', 'Lab 4', 'Ms. Kaburu', '11:00', '13:00'),
  ClassSession(4, 'CCS 3211', 'Entrepreneurship', 'LH 3', 'Dr. Kinoti', '15:00', '17:00'),
  // Friday
  ClassSession(5, 'CCS 3209', 'Database Systems', 'LH 2', 'Mr. Mwiti', '08:00', '10:00'),
  ClassSession(5, 'CCS 3299', 'Project Clinic', 'Lab 2', 'Dr. Mutua', '11:00', '13:00'),
];

const announcements = [
  Announcement(
    'a1',
    'Exams',
    'End of Semester Exams Timetable Released',
    'Nov 25',
    'The final examination timetable is now available on the student portal and on all faculty notice boards. Students are advised to confirm their units and report any clashes to the Examinations Office before Friday. Remember to carry your student ID to every paper.',
  ),
  Announcement(
    'a2',
    'Fees',
    'Fees Deadline Extended to 5 December',
    'Nov 24',
    'The Finance Office has extended the semester fees payment deadline to 5 December. Students with outstanding balances can pay via M-Pesa Paybill or at the bank. Students who clear fees will be issued with exam cards immediately.',
  ),
  Announcement(
    'a3',
    'Events',
    'Meru Tech Fest 2026',
    'Nov 23',
    'Join us this Saturday for the annual Meru Tech Fest. Expect project demos, a mini hackathon, talks from industry guests and free pizza for the first 100 students. Registration is open at the ICT Club desk.',
  ),
  Announcement(
    'a4',
    'Campus',
    'Cafeteria Now Accepts M-Pesa',
    'Nov 21',
    'The main cafeteria now accepts M-Pesa payments at all counters. Queues should move faster. Ugali is still KES 70. Some things never change.',
  ),
  Announcement(
    'a5',
    'Campus',
    'Library Open 24/7 During Exams',
    'Nov 20',
    'To support students during the exam period, the main library will remain open 24 hours a day. Bring your student ID, keep the noise down and please do not sleep on the reference books.',
  ),
  Announcement(
    'a6',
    'Events',
    'Career Fair: Meet 30+ Employers',
    'Nov 18',
    'The Career Services Office is hosting a career fair with more than 30 employers from tech, banking, agribusiness and the public sector. Carry printed copies of your CV and dress smart.',
  ),
];

const meals = [
  Meal('m1', 'Chapati & Beans', 'Two soft chapatis with spiced beans', 100,
      'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400&q=70'),
  Meal('m2', 'Ugali & Sukuma', 'Ugali with sukuma wiki and a fried egg', 70,
      'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&q=70'),
  Meal('m3', 'Pilau Beef', 'Fragrant pilau with beef and kachumbari', 180,
      'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400&q=70'),
  Meal('m4', 'Chips Kuku', 'Crispy chips with a quarter chicken', 250,
      'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&q=70'),
  Meal('m5', 'Nyama Choma Plate', 'Roasted goat meat with ugali and salad', 300,
      'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400&q=70'),
  Meal('m6', 'Mandazi & Chai', 'Three mandazis and a cup of hot chai', 50,
      'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=400&q=70'),
];
