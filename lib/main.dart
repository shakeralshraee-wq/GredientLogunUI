
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// 1. MaterialApp: الهيكل الأساسي للتطبيق
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Flutter  Complete Form Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CompleteFormExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 2. StatefulWidget: لدعم العناصرالتفاعلية وحفظ الحالة
 
class CompleteFormExample extends StatefulWidget {
  @override
  _CompleteFormExampleState createState() => _CompleteFormExampleState();
}

class _CompleteFormExampleState extends State<CompleteFormExample> {
  // متغيرات حالة النموذج (State Variables)
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>(); // مفتاح للتحكم في النموذج
  String _fullName = '';
  String _email = '';
  String? _gender;
  DateTime? _selectedDate; // للتاريخ
  TimeOfDay? _selectedTime; // للوقت
  double _satisfaction = 3.0;
  double _progressLevel = 50.0;
  double _budgetRange = 40.0;

  bool _isSubscribed = false;
  bool _agreedToTerms = false;
  
  // --- الدوال المساعدة لاختيار التاريخ والوقت ---
  
  // دالة اختيار التاريخ
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),

        lastDate: DateTime(2101));
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // دالة اختيار الوقت
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(

      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }
  
  // دالة إرسال النموذج
  void _submitForm() {
    if 

(_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // هنا يمكنك إرسال البيانات إلى خادم أو قاعدة بيانات
      print('--- Form Data ---');
      print('Full Name: $_fullName');
      print('Email: $_email');
      print('Satisfaction: ${_satisfaction.toStringAsFixed(1)}');
      print('Subscribed: $_isSubscribed');
      print('Agreed to Terms: $_agreedToTerms');
      print('Birth Date: ${_selectedDate?.toIso8601String()}');
      print('-----------------');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Form Submitted Successfully!')),
      );

    }
  }
  
  // دالة إعادة تعيين النموذج
  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _fullName = '';
      _email = '';
      _gender = null;
      _selectedDate = null;
      _selectedTime = null;
      _satisfaction = 3.0;
      _progressLevel = 50.0;

      _budgetRange = 40.0;
      _isSubscribed = false;
      _agreedToTerms = false;
    });
  }

  // 3. بناء واجهة المستخدم (The main build method)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Complete Form Example'),

      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form( // استخدام Form Widget للتحكم الكامل في النموذج
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // القسم 1: معلومات شخصية
              _buildSectionTitle('Personal Information '),
              _buildTextField('Full Name', 'Please enter your name', Icons.person, (val) => _fullName = val ?? ''),
              _buildTextField('Email Address *', 'Please enter your email', Icons.email, (val) => _email = val ?? '', keyboardType: TextInputType.emailAddress, isRequired: true),
              _buildTextField('Password *', 'Please enter a password', Icons.lock, (val) {}, isRequired: 

true, isPassword: true),
              _buildTextField('Phone Number', '', Icons.phone, (val) {}, keyboardType: TextInputType.phone),
              _buildTextField('Age', '', Icons.cake, (val) {}, keyboardType: TextInputType.number),

              SizedBox(height: 20),
              
              // القسم 2: التركيبة السكانية
              _buildSectionTitle('Demographics'),
              _buildGenderDropdown(),
              _buildCountryDropdown(),
              
              SizedBox(height: 20),
              
              // القسم 3: التاريخ والوقت
              _buildSectionTitle('Date & Time'),
              _buildDateTimeFields(),
              
              SizedBox(height: 20),
              

              // القسم 4: التقييمات والتفضيلات
              _buildSectionTitle('Ratings & Preferences'),
              _buildRatingSlider('Satisfaction Rating', 1.0, 5.0, 4, (val) => _satisfaction = val, 'Score: ${_satisfaction.toStringAsFixed(1)}'),
              _buildRatingSlider('Progress Level', 0.0, 100.0, 10, (val) => _progressLevel = val, 'Level: ${_progressLevel.round()}%'),
              _buildRatingSlider('Budget Range', 20.0, 80.0, 6, (val) => _budgetRange = val, '\$${_budgetRange.round()}'),

              SizedBox(height: 10),
              _buildSectionTitle('Preferences'),
              _buildSubscriptionSwitch(),
              _buildTermsCheckbox(),

              SizedBox(height: 30),
              
              // القسم 5: أزرار الإجراءات
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }
  
  // --- بناء العناصر الفردية (Helper Widgets) ---

  Widget 

_buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue[800]),
      ),
    );
  }

  // حقل إدخال نصي
  Widget _buildTextField(String label, String hint, IconData icon, Function(String?) onSaved, {TextInputType keyboardType = TextInputType.text, bool isRequired = false, bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        keyboardType: keyboardType,

        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(),
          suffixIcon: isRequired ? Icon(Icons.star, color: Colors.red, size: 16) : null,
        ),
        validator: (value) {
          if (isRequired && (value == null || value.isEmpty)) {

            return 'This field is required.';
          }
          return null;
        },
        onSaved: onSaved,
      ),
    );
  }

  // قائمة منسدلة للجنس
  Widget _buildGenderDropdown() {
    return Padding(
      padding: const 

EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: 'Gender',
          prefixIcon: Icon(Icons.people),
          border: OutlineInputBorder(),
        ),
        value: _gender,
        items: ['Male', 'Female', 

'Other']
            .map((label) => DropdownMenuItem(child: Text(label), value: label))
            .toList(),
        onChanged: (String? newValue) {
          setState(() {
            _gender = newValue;
          });
        },
        onSaved: (value) => _gender = value,
      ),
    );

  }
  
  // قائمة منسدلة للدولة (مثال مبسط)
  Widget _buildCountryDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: 'Country',

          prefixIcon: Icon(Icons.location_on),
          border: OutlineInputBorder(),
        ),
        value: null, // يجب أن تربط بمتغير حالة
        items: ['Yemen', 'USA', 'Saudi Arabia', 'Egypt', 'UAE']
            .map((label) => DropdownMenuItem(child: Text(label), value: label))
            .toList(),
        onChanged: (String? newValue) {

          // يمكنك إضافة منطق تحديث الحالة هنا
        },
      ),
    );
  }
  
  // حقول التاريخ والوقت
  Widget _buildDateTimeFields() {
    return Row(
      children: [
        // حقل التاريخ
        Expanded(
          child: InkWell(

            onTap: () => _selectDate(context),
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: 'Birth Date',
                prefixIcon: Icon(Icons.calendar_today),
                border: OutlineInputBorder(),
              ),
              child: Text(
                _selectedDate == null 
                  ? 'Select Date' 
                  : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        // حقل الوقت
        Expanded(
          child: InkWell(
            onTap: () => _selectTime(context),

            child: InputDecorator(
              decoration: InputDecoration(
                labelText: 'Preferred Time',
                prefixIcon: Icon(Icons.access_time),
                border: OutlineInputBorder(),
              ),
              child: Text(
                _selectedTime == null 
                  ? 'Select Time' 
                  : _selectedTime!.format(context),

                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // شريحة التقييم المنزلقة
  Widget _buildRatingSlider(String title, double min, double max, int divisions, Function(double) 

onChanged, String valueLabel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
        Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(valueLabel),
        ),
        Slider(
          value: title == 

'Satisfaction Rating' ? _satisfaction : (title == 'Progress Level' ? _progressLevel : _budgetRange),
          min: min,
          max: max,
          divisions: divisions,
          label: valueLabel,
          onChanged: (double newValue) {
            setState(() {
              onChanged(newValue);
            });
          },

        ),
        // إضافة مؤشرات الأرقام تحت الشريط (اختياري)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(divisions + 1, (index) {
            double value = min + (max - min) / divisions * index;
            return Text(value.round().toString());
          }),

        ),
        SizedBox(height: 15),
      ],
    );
  }

  // مفتاح التشغيل للاشتراك
  Widget _buildSubscriptionSwitch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(

          children: [
            Icon(Icons.notifications),
            SizedBox(width: 10),
            Text('Subscribe to Newsletter'),
          ],
        ),
        Switch(
          value: _isSubscribed,
          onChanged: (bool newValue) {
            setState(() {
              _isSubscribed = newValue;
            });

          },
        ),
      ],
    );
  }

  // خانة الموافقة على الشروط
  Widget _buildTermsCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: _agreedToTerms,
          onChanged: (bool? newValue) {

            setState(() {
              _agreedToTerms = newValue ?? false;
            });
          },
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('I agree to the Terms and Conditions'),
              Text('You must agree to proceed', style: TextStyle(color: 

_agreedToTerms ? Colors.black54 : Colors.red, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }
  
  // الأزرار النهائية
  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,

      children: [
        ElevatedButton(
          onPressed: _agreedToTerms ? _submitForm : null, // تعطيل الزر إذا لم يتم الموافقة
          child: Text('Submit Form', style: TextStyle(fontSize: 18)),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 14),
  //          primary: Colors.blue,
//            onSurface: Colors.grey,

          ),
        ),
        SizedBox(height: 8),
        OutlinedButton(
          onPressed: _resetForm,
          child: Text('Reset Form', style: TextStyle(color: Colors.red, fontSize: 18)),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 14),
            side: BorderSide(color: Colors.red),

          ),
        ),
      ],
    );
  }
}
