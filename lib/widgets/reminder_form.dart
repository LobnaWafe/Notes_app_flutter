import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:note_app/cubits/add_reminder/add_reminder_cubit.dart';
import 'package:note_app/cubits/read_reminders/read_reminders_cubit.dart';
import 'package:note_app/models/reminder_model.dart';
import 'package:note_app/noti_service.dart';

class ReminderForm extends StatefulWidget {
  const ReminderForm({super.key});

  @override
  State<ReminderForm> createState() => _ReminderFormState();
}

class _ReminderFormState extends State<ReminderForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleCtrl = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final DateFormat _dateFmt = DateFormat.yMMMd();
  // final DateFormat _timeFmt = DateFormat.jm();

  bool _isValid() {
    if (_titleCtrl.text.trim().isNotEmpty &&
        _selectedDate != null &&
        _selectedTime != null) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final now = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? now,
      builder: (context, child) {
        // نعرض للمستخدم بصيغة 12 ساعة
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _onDone() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_isValid()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose date and time')),
      );
      return;
    }

    final reminder = ReminderModel(
      lable: _titleCtrl.text.trim(),
      time: _selectedTime!,
      date: _selectedDate!,
      isDone: false,
      on_off: true,
    );

  var id =  await BlocProvider.of<AddReminderCubit>(context).addReminder(reminder);

    NotiService.showCustomScheduleNotification(id as int ,reminder.lable, reminder.date, reminder.time);
    // 3️⃣ اعمل refresh
    BlocProvider.of<ReadRemindersCubit>(context).fetchAllReminders();

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 18,
        bottom: MediaQuery.of(context).viewInsets.bottom + 18,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Add Reminder', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 12),

              // Title
              TextFormField(
                cursorColor: Colors.white,
                controller: _titleCtrl,
                decoration: InputDecoration(
                  labelText: 'Label',
                  labelStyle: TextStyle(color: Colors.white),
                  hintText: 'e.g. Take medicine',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Label is required' : null,
                onChanged: (_) =>
                    setState(() {}), // Enables Done when title filled
              ),

              const SizedBox(height: 12),

              // Date + Time pickers as two buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_today),
                      label: Text(
                        _selectedDate == null
                            ? "Choose Date"
                            : _dateFmt.format(_selectedDate!),
                        style: TextStyle(color: Colors.white),
                      ),
                      style: OutlinedButton.styleFrom(
                        iconColor: Colors.white,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.access_time),
                      label: Text(
                        _selectedTime == null
                            ? 'Choose time'
                            : _selectedTime!.format(context),
                        style: TextStyle(color: Colors.white),
                      ),
                      style: OutlinedButton.styleFrom(
                        iconColor: Colors.white,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Done / Cancel
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(null),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isValid() ? _onDone : null,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text(
                          'Done',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
