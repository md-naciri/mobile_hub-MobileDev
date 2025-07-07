import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import '../models/contact.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  static final List<Contact> _contacts = [
    Contact(
      name: 'Med NACIRI',
      email: 'med.naciri@email.com',
      phone: '+212 661234567',
    ),
    Contact(
      name: 'Ahmed Hassan',
      email: 'ahmed.hassan@company.com',
      phone: '+212 662345678',
    ),
    Contact(
      name: 'Fatima Zahra',
      email: 'f.zahra@business.com',
      phone: '+212 663456789',
    ),
    Contact(
      name: 'Youssef Alami',
      email: 'y.alami@tech.com',
      phone: '+212 664567890',
    ),
    Contact(
      name: 'Aicha Benali',
      email: 'a.benali@design.com',
      phone: '+212 665678901',
    ),
    Contact(
      name: 'Omar Idrissi',
      email: 'o.idrissi@dev.com',
      phone: '+212 666789012',
    ),
    Contact(
      name: 'Salma Benjelloun',
      email: 's.benjelloun@marketing.com',
      phone: '+212 667890123',
    ),
    Contact(
      name: 'Rachid Tazi',
      email: 'r.tazi@finance.com',
      phone: '+212 668901234',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Contacts'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple.shade50,
              Colors.white,
              Colors.purple.shade50,
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _contacts.length,
          itemBuilder: (context, index) {
            final contact = _contacts[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.deepPurple,
                  child: Text(
                    contact.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                title: Text(
                  contact.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.email_rounded, 
                               size: 16, 
                               color: Colors.grey.shade600),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              contact.email,
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.phone_rounded, 
                               size: 16, 
                               color: Colors.grey.shade600),
                          const SizedBox(width: 8),
                          Text(
                            contact.phone,
                            style: TextStyle(color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                trailing: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: Colors.deepPurple,
                  ),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Selected ${contact.name}'),
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.deepPurple,
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}