import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class TaskItem {
  final String matkul;
  final String tugas;
  final String deadline;

  TaskItem(this.matkul, this.tugas, this.deadline);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      home: const TaskAppPage(),
    );
  }
}

class TaskAppPage extends StatefulWidget {
  const TaskAppPage({super.key});

  @override
  State<TaskAppPage> createState() => _TaskAppPageState();
}

class _TaskAppPageState extends State<TaskAppPage> {
  final _formKey = GlobalKey<FormState>();
  
  final _matkulController = TextEditingController();
  final _tugasController = TextEditingController();
  final _deadlineController = TextEditingController();

  final List<TaskItem> _tasks = [
    TaskItem('Mobile Programming', 'Stateful Widget', '07/05/2026'),
    TaskItem('Capstone Project', 'Presentasi Akhir', '27/05/2026'),
    TaskItem('Data Science', 'Data Visualization', '15/06/2026'),
    TaskItem('Software Testing', 'Unit Testing', '10/07/2026'),
  ];

  void _simpanTugas() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _tasks.add(
          TaskItem(
            _matkulController.text,
            _tugasController.text,
            _deadlineController.text,
          ),
        );
      });

      _matkulController.clear();
      _tugasController.clear();
      _deadlineController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tugas berhasil ditambahkan ke daftar!'),
          backgroundColor: Colors.blue,
        ),
      );
    }
  }

  @override
  void dispose() {
    _matkulController.dispose();
    _tugasController.dispose();
    _deadlineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.assignment),
        title: const Text('My Task Tracker'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Membuka menu: $value')),
              );
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Pengaturan Akun', child: Text('👤 Pengaturan Akun')),
              const PopupMenuItem(value: 'Bahasa', child: Text('🌐 Ganti Bahasa')),
              const PopupMenuItem(value: 'Tema', child: Text('🎨 Tampilan')),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'Keluar', child: Text('🚪 Keluar', style: TextStyle(color: Colors.red))),
            ],
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F7FA), 
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.1), 
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tambah Tugas Baru',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _matkulController,
                        decoration: const InputDecoration(
                          labelText: 'Mata Kuliah', 
                          prefixIcon: Icon(Icons.book),
                          border: OutlineInputBorder()
                        ),
                        validator: (value) => value!.isEmpty ? 'Mata kuliah tidak boleh kosong' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _tugasController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Tugas', 
                          prefixIcon: Icon(Icons.task_alt),
                          border: OutlineInputBorder()
                        ),
                        validator: (value) => value!.isEmpty ? 'Nama tugas tidak boleh kosong' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _deadlineController,
                        decoration: const InputDecoration(
                          labelText: 'Deadline (format: dd/mm/yyyy)', 
                          prefixIcon: Icon(Icons.timer),
                          border: OutlineInputBorder()
                        ),
                        validator: (value) => value!.isEmpty ? 'Deadline tidak boleh kosong' : null,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          onPressed: _simpanTugas,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            )
                          ),
                          child: const Text('Simpan Tugas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Daftar Tugas Anda', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text(
                    '${_tasks.length} Tugas', 
                    style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)
                  ),
                ],
              ),
              const SizedBox(height: 12),

              _tasks.isEmpty 
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text('Belum ada tugas. Yeay!', style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
                  )
                )
              : GridView.builder(
                  shrinkWrap: true, 
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: orientation == Orientation.portrait ? 2 : 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85, 
                  ),
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.shade100),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withValues(alpha: 0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          )
                        ]
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              task.matkul, 
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            task.tugas,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          const Spacer(),
                          const Divider(),
                          Row(
                            children: [
                              const Icon(Icons.access_time, size: 14, color: Colors.redAccent),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  task.deadline,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 11, color: Colors.redAccent, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}