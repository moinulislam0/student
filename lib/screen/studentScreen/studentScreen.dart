import 'package:flutter/material.dart';

class Studentscreen extends StatefulWidget {
  const Studentscreen({super.key});

  @override
  State<Studentscreen> createState() => _StudentscreenState();
}

class _StudentscreenState extends State<Studentscreen> {
  // Sample student data
  final List<Map<String, dynamic>> students = [
    {
      'name': 'Rakib Hasan',
      'class': 'Class 10',
      'roll': '101',
      'phone': '01712345678',
      'guardian': 'Mr. Hasan',
      'address': 'Dhaka, Bangladesh',
      'status': 'Active',
    },
    {
      'name': 'Sadia Rahman',
      'class': 'Class 9',
      'roll': '102',
      'phone': '01812345678',
      'guardian': 'Mrs. Rahman',
      'address': 'Chittagong, Bangladesh',
      'status': 'Active',
    },
    {
      'name': 'Tanvir Ahmed',
      'class': 'Class 10',
      'roll': '103',
      'phone': '01912345678',
      'guardian': 'Mr. Ahmed',
      'address': 'Sylhet, Bangladesh',
      'status': 'Active',
    },
    {
      'name': 'Nishat Tasnim',
      'class': 'Class 8',
      'roll': '104',
      'phone': '01612345678',
      'guardian': 'Mr. Karim',
      'address': 'Rajshahi, Bangladesh',
      'status': 'Active',
    },
    {
      'name': 'Fahim Khan',
      'class': 'Class 9',
      'roll': '105',
      'phone': '01512345678',
      'guardian': 'Mrs. Khan',
      'address': 'Khulna, Bangladesh',
      'status': 'Inactive',
    },
  ];

  String searchQuery = '';
  String selectedClass = 'All';

  @override
  Widget build(BuildContext context) {
    // Filter students based on search and class
    final filteredStudents = students.where((student) {
      final matchesSearch =
          student['name'].toString().toLowerCase().contains(
            searchQuery.toLowerCase(),
          ) ||
          student['roll'].toString().toLowerCase().contains(
            searchQuery.toLowerCase(),
          );

      final matchesClass =
          selectedClass == 'All' || student['class'] == selectedClass;

      return matchesSearch && matchesClass;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Student Information"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              _showFilterDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Statistics Cards
          Container(
            color: Colors.green,
            padding: EdgeInsets.only(bottom: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Total Students',
                      '${students.length}',
                      Icons.people,
                      Colors.white,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildStatCard(
                      'Active',
                      '${students.where((s) => s['status'] == 'Active').length}',
                      Icons.check_circle,
                      Colors.white,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: _buildStatCard(
                      'Classes',
                      '5',
                      Icons.class_,
                      Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search by name or roll...",
                fillColor: Colors.white,
                filled: true,
                prefixIcon: Icon(Icons.search, color: Colors.green),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            searchQuery = '';
                          });
                        },
                      )
                    : null,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),
          ),

          // Class Filter Chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All'),
                  _buildFilterChip('Class 8'),
                  _buildFilterChip('Class 9'),
                  _buildFilterChip('Class 10'),
                ],
              ),
            ),
          ),

          SizedBox(height: 10),

          // Students List
          Expanded(
            child: filteredStudents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No students found',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = filteredStudents[index];
                      return _buildStudentCard(student);
                    },
                  ),
          ),
        ],
      ),

      // Floating Action Button to Add Student
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddStudentDialog();
        },
        icon: Icon(Icons.add),
        label: Text('Add Student'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Statistics Card Widget
  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(color: color, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Filter Chip Widget
  Widget _buildFilterChip(String label) {
    final isSelected = selectedClass == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            selectedClass = label;
          });
        },
        backgroundColor: Colors.white,
        selectedColor: Colors.green.shade100,
        checkmarkColor: Colors.green,
        labelStyle: TextStyle(
          color: isSelected ? Colors.green : Colors.grey[700],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? Colors.green : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }

  // Student Card Widget
  Widget _buildStudentCard(Map<String, dynamic> student) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          _showStudentDetails(student);
        },
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Avatar with Roll Number
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: student['status'] == 'Active'
                      ? Colors.green.shade100
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person,
                      size: 25,
                      color: student['status'] == 'Active'
                          ? Colors.green
                          : Colors.grey,
                    ),
                    Text(
                      student['roll'],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: student['status'] == 'Active'
                            ? Colors.green
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),

              // Student Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            student['name'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: student['status'] == 'Active'
                                ? Colors.green.shade100
                                : Colors.red.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            student['status'],
                            style: TextStyle(
                              fontSize: 10,
                              color: student['status'] == 'Active'
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.class_, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          student['class'],
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 16),
                        Icon(
                          Icons.person_outline,
                          size: 16,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            student['guardian'],
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text(
                          student['phone'],
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Action Buttons
              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue, size: 20),
                    onPressed: () {
                      _showEditStudentDialog(student);
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red, size: 20),
                    onPressed: () {
                      _showDeleteConfirmation(student);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Show Student Details Dialog
  void _showStudentDetails(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: Icon(Icons.person, color: Colors.green),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text('Student Details', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow('Name', student['name']),
              _buildDetailRow('Class', student['class']),
              _buildDetailRow('Roll', student['roll']),
              _buildDetailRow('Phone', student['phone']),
              _buildDetailRow('Guardian', student['guardian']),
              _buildDetailRow('Address', student['address']),
              _buildDetailRow('Status', student['status']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              // Call functionality
            },
            icon: Icon(Icons.phone),
            label: Text('Call'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  // Add Student Dialog
  void _showAddStudentDialog() {
    final nameController = TextEditingController();
    final classController = TextEditingController();
    final rollController = TextEditingController();
    final phoneController = TextEditingController();
    final guardianController = TextEditingController();
    final addressController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            Icon(Icons.person_add, color: Colors.green),
            SizedBox(width: 10),
            Text('Add New Student'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Student Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: classController,
                decoration: InputDecoration(
                  labelText: 'Class',
                  prefixIcon: Icon(Icons.class_),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: rollController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Roll Number',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: guardianController,
                decoration: InputDecoration(
                  labelText: 'Guardian Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: addressController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Address',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  classController.text.isNotEmpty &&
                  rollController.text.isNotEmpty) {
                setState(() {
                  students.add({
                    'name': nameController.text,
                    'class': classController.text,
                    'roll': rollController.text,
                    'phone': phoneController.text,
                    'guardian': guardianController.text,
                    'address': addressController.text,
                    'status': 'Active',
                  });
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Student added successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  // Edit Student Dialog
  void _showEditStudentDialog(Map<String, dynamic> student) {
    final nameController = TextEditingController(text: student['name']);
    final classController = TextEditingController(text: student['class']);
    final rollController = TextEditingController(text: student['roll']);
    final phoneController = TextEditingController(text: student['phone']);
    final guardianController = TextEditingController(text: student['guardian']);
    final addressController = TextEditingController(text: student['address']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            Icon(Icons.edit, color: Colors.blue),
            SizedBox(width: 10),
            Text('Edit Student'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Student Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: classController,
                decoration: InputDecoration(
                  labelText: 'Class',
                  prefixIcon: Icon(Icons.class_),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: rollController,
                decoration: InputDecoration(
                  labelText: 'Roll Number',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: guardianController,
                decoration: InputDecoration(
                  labelText: 'Guardian Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: addressController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Address',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                student['name'] = nameController.text;
                student['class'] = classController.text;
                student['roll'] = rollController.text;
                student['phone'] = phoneController.text;
                student['guardian'] = guardianController.text;
                student['address'] = addressController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Student updated successfully!'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text('Update'),
          ),
        ],
      ),
    );
  }

  // Delete Confirmation Dialog
  void _showDeleteConfirmation(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 10),
            Text('Delete Student'),
          ],
        ),
        content: Text(
          'Are you sure you want to delete ${student['name']}?\n\nThis action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                students.remove(student);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Student deleted successfully!'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  // Filter Dialog
  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: [
            Icon(Icons.filter_list, color: Colors.green),
            SizedBox(width: 10),
            Text('Filter Students'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('All Students'),
              leading: Radio(
                value: 'All',
                groupValue: selectedClass,
                onChanged: (value) {},
              ),
              onTap: () {
                setState(() {
                  selectedClass = 'All';
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Class 8'),
              leading: Radio(
                value: 'Class 8',
                groupValue: selectedClass,
                onChanged: (value) {},
              ),
              onTap: () {
                setState(() {
                  selectedClass = 'Class 8';
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Class 9'),
              leading: Radio(
                value: 'Class 9',
                groupValue: selectedClass,
                onChanged: (value) {},
              ),
              onTap: () {
                setState(() {
                  selectedClass = 'Class 9';
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Class 10'),
              leading: Radio(
                value: 'Class 10',
                groupValue: selectedClass,
                onChanged: (value) {},
              ),
              onTap: () {
                setState(() {
                  selectedClass = 'Class 10';
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
