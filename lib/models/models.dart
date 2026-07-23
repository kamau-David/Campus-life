class Student {
  final String name, studentNo, course, year, email;
  const Student({
    required this.name,
    required this.studentNo,
    required this.course,
    required this.year,
    required this.email,
  });
}

class ClassSession {
  final int day; // 1 = Monday ... 5 = Friday
  final String code, name, venue, lecturer, start, end;
  const ClassSession(
    this.day,
    this.code,
    this.name,
    this.venue,
    this.lecturer,
    this.start,
    this.end,
  );
}

class Announcement {
  final String id, category, title, date, body;
  const Announcement(this.id, this.category, this.title, this.date, this.body);
}

class Meal {
  final String id, name, description, imageUrl;
  final int price;
  const Meal(this.id, this.name, this.description, this.price, this.imageUrl);
}
