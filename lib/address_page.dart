import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({Key? key}) : super(key: key);

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  List<Map<String, dynamic>> addresses = [
    {
      'id': 1,
      'name': 'John Doe',
      'phone': '+1 234 567 8900',
      'address': '123 Main Street, Apt 4B',
      'city': 'New York',
      'state': 'NY',
      'zipCode': '10001',
      'isDefault': true,
    },
    {
      'id': 2,
      'name': 'John Doe',
      'phone': '+1 234 567 8900',
      'address': '456 Oak Avenue',
      'city': 'Los Angeles',
      'state': 'CA',
      'zipCode': '90001',
      'isDefault': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F1E8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF6B5D4F)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'My Addresses',
          style: TextStyle(
            color: Color(0xFF6B5D4F),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: addresses.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: addresses.length,
              itemBuilder: (context, index) {
                return _buildAddressCard(addresses[index], index);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddEditAddressDialog();
        },
        backgroundColor: const Color(0xFF6B5744),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Address',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off_outlined,
            size: 80,
            color: const Color(0xFF8B7355).withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No addresses saved yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF3D3D3D).withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first address to get started',
            style: TextStyle(
              fontSize: 14,
              color: const Color(0xFF6B5D4F).withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressCard(Map<String, dynamic> address, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        address['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF3D3D3D),
                        ),
                      ),
                      if (address['isDefault']) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B7355),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Default',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                PopupMenuButton(
                  icon: Icon(
                    Icons.more_vert,
                    color: const Color(0xFF6B5D4F).withOpacity(0.6),
                  ),
                  color: const Color(0xFFF5F1E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      child: Row(
                        children: const [
                          Icon(Icons.edit_outlined,
                              size: 20, color: Color(0xFF6B5D4F)),
                          SizedBox(width: 12),
                          Text('Edit'),
                        ],
                      ),
                      onTap: () {
                        Future.delayed(
                          Duration.zero,
                          () => _showAddEditAddressDialog(
                            address: address,
                            index: index,
                          ),
                        );
                      },
                    ),
                    if (!address['isDefault'])
                      PopupMenuItem(
                        child: Row(
                          children: const [
                            Icon(Icons.check_circle_outline,
                                size: 20, color: Color(0xFF6B5D4F)),
                            SizedBox(width: 12),
                            Text('Set as Default'),
                          ],
                        ),
                        onTap: () {
                          _setDefaultAddress(index);
                        },
                      ),
                    PopupMenuItem(
                      child: Row(
                        children: const [
                          Icon(Icons.delete_outline,
                              size: 20, color: Colors.red),
                          SizedBox(width: 12),
                          Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                      onTap: () {
                        Future.delayed(
                          Duration.zero,
                          () => _showDeleteDialog(index),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              address['phone'],
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF6B5D4F).withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: const Color(0xFF8B7355).withOpacity(0.6),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${address['address']}\n${address['city']}, ${address['state']} ${address['zipCode']}',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF6B5D4F).withOpacity(0.8),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEditAddressDialog({Map<String, dynamic>? address, int? index}) {
    final nameController = TextEditingController(text: address?['name'] ?? '');
    final phoneController =
        TextEditingController(text: address?['phone'] ?? '');
    final addressController =
        TextEditingController(text: address?['address'] ?? '');
    final cityController = TextEditingController(text: address?['city'] ?? '');
    final stateController =
        TextEditingController(text: address?['state'] ?? '');
    final zipController =
        TextEditingController(text: address?['zipCode'] ?? '');
    bool isDefault = address?['isDefault'] ?? false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFFF5F1E8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                address == null ? 'Add New Address' : 'Edit Address',
                style: const TextStyle(
                  color: Color(0xFF3D3D3D),
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDialogTextField(
                      controller: nameController,
                      label: 'Full Name',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogTextField(
                      controller: phoneController,
                      label: 'Phone Number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogTextField(
                      controller: addressController,
                      label: 'Street Address',
                      icon: Icons.home_outlined,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildDialogTextField(
                            controller: cityController,
                            label: 'City',
                            icon: Icons.location_city_outlined,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildDialogTextField(
                            controller: stateController,
                            label: 'State',
                            icon: Icons.map_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildDialogTextField(
                      controller: zipController,
                      label: 'Zip Code',
                      icon: Icons.pin_drop_outlined,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: isDefault,
                          onChanged: (value) {
                            setDialogState(() {
                              isDefault = value ?? false;
                            });
                          },
                          activeColor: const Color(0xFF8B7355),
                        ),
                        const Text(
                          'Set as default address',
                          style: TextStyle(
                            color: Color(0xFF6B5D4F),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: Color(0xFF6B5D4F),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (nameController.text.isEmpty ||
                        phoneController.text.isEmpty ||
                        addressController.text.isEmpty ||
                        cityController.text.isEmpty ||
                        stateController.text.isEmpty ||
                        zipController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill all fields'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    setState(() {
                      if (address == null) {
                        // Add new address
                        if (isDefault) {
                          for (var addr in addresses) {
                            addr['isDefault'] = false;
                          }
                        }
                        addresses.add({
                          'id': addresses.length + 1,
                          'name': nameController.text,
                          'phone': phoneController.text,
                          'address': addressController.text,
                          'city': cityController.text,
                          'state': stateController.text,
                          'zipCode': zipController.text,
                          'isDefault': isDefault,
                        });
                      } else {
                        // Edit existing address
                        if (isDefault) {
                          for (var addr in addresses) {
                            addr['isDefault'] = false;
                          }
                        }
                        addresses[index!] = {
                          'id': address['id'],
                          'name': nameController.text,
                          'phone': phoneController.text,
                          'address': addressController.text,
                          'city': cityController.text,
                          'state': stateController.text,
                          'zipCode': zipController.text,
                          'isDefault': isDefault,
                        };
                      }
                    });
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B5744),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    address == null ? 'Add' : 'Save',
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildDialogTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Color(0xFF8B7D6B),
          fontSize: 13,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF8B7D6B),
          size: 20,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFFD4C5B0),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xFF6B5744),
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }

  void _setDefaultAddress(int index) {
    setState(() {
      for (var address in addresses) {
        address['isDefault'] = false;
      }
      addresses[index]['isDefault'] = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Default address updated'),
        backgroundColor: Color(0xFF6B5744),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF5F1E8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Delete Address',
            style: TextStyle(
              color: Color(0xFF3D3D3D),
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Are you sure you want to delete this address?',
            style: TextStyle(
              color: Color(0xFF6B5D4F),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: Color(0xFF6B5D4F),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  addresses.removeAt(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Address deleted'),
                    backgroundColor: Colors.red,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}