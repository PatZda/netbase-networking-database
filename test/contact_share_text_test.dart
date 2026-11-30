import 'package:flutter_test/flutter_test.dart';
import 'package:netbase/models/contact.dart';
import 'package:netbase/screens/contact_detail_screen.dart';

void main() {
  test('formatShareText returns plain contact note without avatar emoji', () {
    final contact = Contact(
      firstName: 'Janeczek',
      lastName: 'Pawlinski',
      phone: '645 253 123',
      email: 'janeczek@example.com',
      company: 'Janikowo',
      jobTitle: 'Founder',
      website: 'https://example.com',
      address: 'Poznan',
      notes: 'Poznany na evencie',
      socialLinks: {'LinkedIn': 'https://linkedin.com/in/janeczek'},
      emoji: '😱',
    );

    final text = ContactDetailScreen.formatShareText(contact);

    expect(text, contains('Janeczek Pawlinski'));
    expect(text, contains('645 253 123'));
    expect(text, contains('janeczek@example.com'));
    expect(text, contains('Janikowo'));
    expect(text, contains('Notes:\nPoznany na evencie'));
    expect(text, contains('LinkedIn: https://linkedin.com/in/janeczek'));
    expect(text, isNot(contains('😱')));
  });
}
