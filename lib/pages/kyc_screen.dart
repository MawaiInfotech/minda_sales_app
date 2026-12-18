import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  // ---------------------------------------------------------------------------
  // Controllers
  // ---------------------------------------------------------------------------

  final shopNameController = TextEditingController();
  final customerNameController = TextEditingController();
  final emailController = TextEditingController();
  final mobile1Controller = TextEditingController();
  final mobile2Controller = TextEditingController();
  final aadhaarController = TextEditingController();

  // ---------------------------------------------------------------------------
  // Dropdown values
  // ---------------------------------------------------------------------------

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  final List<String> countries = [
    'India',
    'Nepal',
    'Bangladesh',
  ];

  final List<String> states = [
    'Uttar Pradesh',
    'Delhi',
    'Haryana',
    'Maharashtra',
    'Rajasthan',
  ];

  final List<String> cities = [
    'Noida',
    'Delhi',
    'Gurugram',
    'Lucknow',
    'Kanpur',
    'Agra',
  ];

  // ---------------------------------------------------------------------------
  // Uploaded files
  // ---------------------------------------------------------------------------

  PlatformFile? customerShopPhoto;
  PlatformFile? aadhaarFront;
  PlatformFile? aadhaarBack;
  PlatformFile? panCard;
  PlatformFile? visitingCard;
  PlatformFile? establishmentCertificate;
  PlatformFile? notarizedLetter;
  PlatformFile? policeCertificate;

  // ---------------------------------------------------------------------------
  // OTP
  // ---------------------------------------------------------------------------

  bool otpVerified = false;

  // ---------------------------------------------------------------------------
  // Colors
  // ---------------------------------------------------------------------------

  static const Color primaryColor = Color(0xffd45b25);
  static const Color borderColor = Color(0xffdddddd);
  static const Color labelColor = Color(0xff111111);
  static const Color hintColor = Color(0xffb5b5bd);

  @override
  void dispose() {
    shopNameController.dispose();
    customerNameController.dispose();
    emailController.dispose();
    mobile1Controller.dispose();
    mobile2Controller.dispose();
    aadhaarController.dispose();

    super.dispose();
  }

  // ===========================================================================
  // FILE PICKER
  // ===========================================================================

  Future<PlatformFile?> pickFile({
    List<String>? allowedExtensions,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return null;
    }

    return result.files.first;
  }

  Future<void> pickCustomerPhoto() async {
    final file = await pickFile(
      allowedExtensions: ['png', 'jpg', 'jpeg'],
    );

    if (file != null) {
      setState(() {
        customerShopPhoto = file;
      });
    }
  }

  // ===========================================================================
  // OTP
  // ===========================================================================

  Future<void> verifyMobile() async {
    if (mobile1Controller.text.trim().length != 10) {
      showMessage('Please enter valid 10 digit mobile number');
      return;
    }

    final otpController = TextEditingController();

    final verified = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Verify Mobile Number',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OTP sent to ${mobile1Controller.text}',
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  hintText: 'Enter OTP',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (otpController.text.length == 6) {
                  Navigator.pop(context, true);
                }
              },
              child: const Text('Verify'),
            ),
          ],
        );
      },
    );

    otpController.dispose();

    if (verified == true) {
      setState(() {
        otpVerified = true;
      });

      showMessage('Mobile number verified successfully');
    }
  }

  // ===========================================================================
  // MESSAGE
  // ===========================================================================

  void showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: primaryColor,
      ),
    );
  }

  // ===========================================================================
  // SUBMIT
  // ===========================================================================

  void submitForm() {
    if (shopNameController.text.trim().isEmpty) {
      showMessage('Please enter shop/firm name');
      return;
    }

    if (customerNameController.text.trim().isEmpty) {
      showMessage('Please enter customer name');
      return;
    }

    if (emailController.text.trim().isEmpty) {
      showMessage('Please enter customer email');
      return;
    }

    if (mobile1Controller.text.trim().length != 10) {
      showMessage('Please enter valid mobile number');
      return;
    }

    if (!otpVerified) {
      showMessage('Please verify mobile number with OTP');
      return;
    }

    if (mobile2Controller.text.trim().length != 10) {
      showMessage('Please enter valid mobile number 2');
      return;
    }

    if (aadhaarController.text.trim().length != 12) {
      showMessage('Please enter valid Aadhaar number');
      return;
    }

    if (customerShopPhoto == null) {
      showMessage('Please upload customer photo in shop');
      return;
    }

    if (aadhaarFront == null) {
      showMessage('Please upload Aadhaar front photo');
      return;
    }

    if (aadhaarBack == null) {
      showMessage('Please upload Aadhaar back photo');
      return;
    }

    showMessage('KYC submitted successfully');
  }

  // ===========================================================================
  // UI
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f8),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                child: _buildForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // HEADER
  // ===========================================================================

  Widget _buildHeader() {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xffeeeeee),
          ),
        ),
      ),
      child: Row(
        children: [
          const Text(
            'Verification Web App',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff293044),
            ),
          ),
          const Spacer(),
          const Text(
            'Hi, Quba Keys',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xff92929c),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: const Color(0xffe8f4f1),
            ),
            child: const Icon(
              Icons.person_outline,
              color: Color(0xff333333),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // FORM
  // ===========================================================================

  Widget _buildForm() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        25,
        22,
        25,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: const Color(0xffeeeeee),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isMobile = constraints.maxWidth < 800;

          return Column(
            children: [
              _buildCustomerPhoto(),

              const SizedBox(height: 28),

              // Shop name
              _responsiveRow(
                isMobile,
                _field(
                  label: 'Shop/Firm Name',
                  required: true,
                  controller: shopNameController,
                  hint: 'Please enter shop/firm name',
                ),
                const SizedBox(),
              ),

              const SizedBox(height: 22),

              // Name + Email
              _responsiveRow(
                isMobile,
                _field(
                  label: 'Customer Full Name',
                  required: true,
                  controller: customerNameController,
                  hint: 'Please enter customer full name',
                ),
                _field(
                  label: 'Email',
                  required: true,
                  controller: emailController,
                  hint: 'Please enter customer email',
                  keyboardType: TextInputType.emailAddress,
                ),
              ),

              const SizedBox(height: 22),

              // Mobile
              _responsiveRow(
                isMobile,
                _buildMobileField(),
                _field(
                  label: 'Mobile Num 2',
                  required: true,
                  controller: mobile2Controller,
                  hint: 'Please enter customer mobile no 2',
                  keyboardType: TextInputType.phone,
                ),
              ),

              const SizedBox(height: 22),

              // Aadhaar photos
              _responsiveRow(
                isMobile,
                _fileField(
                  label: 'Aadhaar Card Front Photo',
                  required: true,
                  allowedText: 'Image',
                  file: aadhaarFront,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: ['png', 'jpg', 'jpeg'],
                    );

                    if (file != null) {
                      setState(() {
                        aadhaarFront = file;
                      });
                    }
                  },
                ),
                _fileField(
                  label: 'Aadhaar Card Back Photo',
                  required: true,
                  allowedText: 'Image',
                  file: aadhaarBack,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: ['png', 'jpg', 'jpeg'],
                    );

                    if (file != null) {
                      setState(() {
                        aadhaarBack = file;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 22),

              // Country / State / City
              if (isMobile) ...[
                _countryField(),
                const SizedBox(height: 22),
                _stateField(),
                const SizedBox(height: 22),
                _cityField(),
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: _countryField(),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _stateField(),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _cityField(),
                    ),
                  ],
                ),

              const SizedBox(height: 22),

              // Shop photo + PAN
              _responsiveRow(
                isMobile,
                _fileField(
                  label:
                  'Customer Shop Photo (With shop nameboard visible)',
                  required: true,
                  allowedText: 'Image',
                  file: customerShopPhoto,
                  onTap: pickCustomerPhoto,
                ),
                _fileField(
                  label: 'PAN Card Photo',
                  required: true,
                  allowedText: 'Image/PDF',
                  file: panCard,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: [
                        'png',
                        'jpg',
                        'jpeg',
                        'pdf',
                      ],
                    );

                    if (file != null) {
                      setState(() {
                        panCard = file;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 22),

              // Visiting card + certificate
              _responsiveRow(
                isMobile,
                _fileField(
                  label: 'Shop Visiting Card Photo',
                  required: true,
                  allowedText: 'Image/PDF',
                  file: visitingCard,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: [
                        'png',
                        'jpg',
                        'jpeg',
                        'pdf',
                      ],
                    );

                    if (file != null) {
                      setState(() {
                        visitingCard = file;
                      });
                    }
                  },
                ),
                _fileField(
                  label:
                  'Shop Establishment Certificate/GST Certificate/Shop Electricity Bill',
                  required: true,
                  allowedText: 'Image/PDF',
                  file: establishmentCertificate,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: [
                        'png',
                        'jpg',
                        'jpeg',
                        'pdf',
                      ],
                    );

                    if (file != null) {
                      setState(() {
                        establishmentCertificate = file;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 22),

              // Notarized + Police
              _responsiveRow(
                isMobile,
                _fileField(
                  label: 'Notarized (Undertaking) Letter',
                  required: true,
                  allowedText: 'Image/PDF',
                  file: notarizedLetter,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: [
                        'png',
                        'jpg',
                        'jpeg',
                        'pdf',
                      ],
                    );

                    if (file != null) {
                      setState(() {
                        notarizedLetter = file;
                      });
                    }
                  },
                ),
                _fileField(
                  label: 'Police Character Certificate',
                  required: false,
                  allowedText: 'Image/PDF',
                  file: policeCertificate,
                  onTap: () async {
                    final file = await pickFile(
                      allowedExtensions: [
                        'png',
                        'jpg',
                        'jpeg',
                        'pdf',
                      ],
                    );

                    if (file != null) {
                      setState(() {
                        policeCertificate = file;
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 22),

              // Aadhaar number
              _responsiveRow(
                isMobile,
                _field(
                  label: 'Aadhaar Card Number',
                  required: true,
                  controller: aadhaarController,
                  hint: 'Please enter customer aadhaar card number',
                  keyboardType: TextInputType.number,
                  maxLength: 12,
                ),
                const SizedBox(),
              ),

              const SizedBox(height: 35),

              const Divider(
                color: Color(0xffeeeeee),
              ),

              const SizedBox(height: 25),

              // Buttons
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xffe9edf5),
                        foregroundColor: const Color(0xff5e6573),
                        side: BorderSide.none,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ===========================================================================
  // CUSTOMER PHOTO
  // ===========================================================================

  Widget _buildCustomerPhoto() {
    return Column(
      children: [
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Customer Photo In His Shop ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: '*',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        GestureDetector(
          onTap: pickCustomerPhoto,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 118,
                height: 118,
                decoration: BoxDecoration(
                  color: const Color(0xffe1e4eb),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: Colors.white,
                    width: 3,
                  ),
                ),
                child: customerShopPhoto?.bytes != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.memory(
                    customerShopPhoto!.bytes!,
                    fit: BoxFit.cover,
                  ),
                )
                    : const Icon(
                  Icons.person,
                  size: 80,
                  color: Color(0xffa4a7b1),
                ),
              ),

              Positioned(
                right: -9,
                top: -9,
                child: Container(
                  width: 27,
                  height: 27,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Icon(
                    Icons.edit,
                    size: 15,
                    color: Color(0xff9b9b9b),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        const Text(
          'Allowed file types: png, jpg, jpeg.',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xffb5b5bd),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // MOBILE FIELD
  // ===========================================================================

  Widget _buildMobileField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(
          'Mobile Num 1 (As Linked On Aadhaar)',
          required: true,
        ),

        const SizedBox(height: 7),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: mobile1Controller,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: _inputDecoration(
                  'Please enter customer mobile no 1',
                ).copyWith(
                  counterText: '',
                ),
              ),
            ),

            SizedBox(
              height: 40,
              child: ElevatedButton(
                onPressed: verifyMobile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(5),
                      bottomRight: Radius.circular(5),
                    ),
                  ),
                ),
                child: Text(
                  otpVerified ? 'Verified' : 'Verify with OTP',
                  style: const TextStyle(
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        const Text(
          'Enter mobile number without country code (+91) Ex: 9876543210',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xffb3b3bb),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // NORMAL FIELD
  // ===========================================================================

  Widget _field({
    required String label,
    required bool required,
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(
          label,
          required: required,
        ),

        const SizedBox(height: 7),

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          decoration: _inputDecoration(hint).copyWith(
            counterText: '',
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // FILE FIELD
  // ===========================================================================

  Widget _fileField({
    required String label,
    required bool required,
    required String allowedText,
    required PlatformFile? file,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(
          '$label (Allowed file types: $allowedText.)',
          required: required,
        ),

        const SizedBox(height: 7),

        InkWell(
          onTap: onTap,
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(
                color: borderColor,
              ),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(
                    left: 12,
                    right: 7,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xfff2f2f2),
                    border: Border.all(
                      color: const Color(0xffc8c8c8),
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: const Text(
                    'Choose File',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    file?.name ?? 'No file chosen',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: file == null
                          ? const Color(0xff777777)
                          : const Color(0xff333333),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // COUNTRY
  // ===========================================================================

  Widget _countryField() {
    return _dropdown(
      label: 'Country',
      required: true,
      value: selectedCountry,
      hint: 'Please Select Country',
      items: countries,
      onChanged: (value) {
        setState(() {
          selectedCountry = value;
          selectedState = null;
          selectedCity = null;
        });
      },
    );
  }

  // ===========================================================================
  // STATE
  // ===========================================================================

  Widget _stateField() {
    return _dropdown(
      label: 'State',
      required: true,
      value: selectedState,
      hint: 'Please select state',
      items: states,
      onChanged: (value) {
        setState(() {
          selectedState = value;
          selectedCity = null;
        });
      },
    );
  }

  // ===========================================================================
  // CITY
  // ===========================================================================

  Widget _cityField() {
    return _dropdown(
      label: 'City',
      required: true,
      value: selectedCity,
      hint: 'Please select city',
      items: cities,
      onChanged: (value) {
        setState(() {
          selectedCity = value;
        });
      },
    );
  }

  // ===========================================================================
  // DROPDOWN
  // ===========================================================================

  Widget _dropdown({
    required String label,
    required bool required,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(
          label,
          required: required,
        ),

        const SizedBox(height: 7),

        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 18,
          ),
          decoration: _inputDecoration(hint),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ),
          )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  // ===========================================================================
  // LABEL
  // ===========================================================================

  Widget _label(
      String text, {
        required bool required,
      }) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: text,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: labelColor,
            ),
          ),
          if (required)
            const TextSpan(
              text: ' *',
              style: TextStyle(
                color: Colors.red,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // INPUT DECORATION
  // ===========================================================================

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: hintColor,
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 0,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: borderColor,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: borderColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: primaryColor,
          width: 1,
        ),
      ),
    );
  }

  // ===========================================================================
  // RESPONSIVE ROW
  // ===========================================================================

  Widget _responsiveRow(
      bool isMobile,
      Widget left,
      Widget right,
      ) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          left,
          if (right is! SizedBox) ...[
            const SizedBox(height: 22),
            right,
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: left,
        ),
        if (right is! SizedBox) ...[
          const SizedBox(width: 24),
          Expanded(
            child: right,
          ),
        ],
      ],
    );
  }
}