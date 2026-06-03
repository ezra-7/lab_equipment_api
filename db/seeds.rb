# Create Categories
computing = Category.create!(name: "Computing")
optics = Category.create!(name: "Optics")
networking = Category.create!(name: "Networking")
electronics = Category.create!(name: "Electronics")

# Create Equipment (8 items spread across categories with different statuses)
laptop1 = Equipment.create!(
  name: "ThinkPad X1",
  serial_number: "LAP-001",
  status: "in_use",
  category: computing
)

laptop2 = Equipment.create!(
  name: "MacBook Pro",
  serial_number: "LAP-002",
  status: "available",
  category: computing
)

microscope1 = Equipment.create!(
  name: "Digital Microscope",
  serial_number: "MIC-001",
  status: "available",
  category: optics
)

microscope2 = Equipment.create!(
  name: "Optical Microscope",
  serial_number: "MIC-002",
  status: "maintenance",
  category: optics
)

arduino = Equipment.create!(
  name: "Arduino Uno Kit",
  serial_number: "ARD-001",
  status: "available",
  category: electronics
)

raspberry_pi = Equipment.create!(
  name: "Raspberry Pi 4",
  serial_number: "RPI-001",
  status: "in_use",
  category: electronics
)

router1 = Equipment.create!(
  name: "Cisco Router",
  serial_number: "ROU-001",
  status: "available",
  category: networking
)

router2 = Equipment.create!(
  name: "Netgear Switch",
  serial_number: "SWI-001",
  status: "maintenance",
  category: networking
)

# Create Maintenance Records (5 records across at least 3 equipment items)
# microscope2 has 2 maintenance records
MaintenanceRecord.create!(
  description: "Lens cleaning and calibration",
  performed_at: DateTime.new(2025, 12, 15, 10, 30),
  equipment: microscope2
)

MaintenanceRecord.create!(
  description: "Replaced eyepiece and adjusted focus mechanism",
  performed_at: DateTime.new(2026, 1, 20, 14, 0),
  equipment: microscope2
)

# router2 has 1 maintenance record
MaintenanceRecord.create!(
  description: "Firmware upgrade and port testing",
  performed_at: DateTime.new(2026, 2, 10, 9, 0),
  equipment: router2
)

# laptop1 has 1 maintenance record
MaintenanceRecord.create!(
  description: "Battery replacement and keyboard cleaning",
  performed_at: DateTime.new(2026, 3, 5, 11, 0),
  equipment: laptop1
)

# raspberry_pi has 1 maintenance record
MaintenanceRecord.create!(
  description: "SD card replacement and heat sink installation",
  performed_at: DateTime.new(2026, 4, 1, 16, 30),
  equipment: raspberry_pi
)

puts "Seeded #{Category.count} categories"
puts "Seeded #{Equipment.count} equipment items"
puts "Seeded #{MaintenanceRecord.count} maintenance records"
