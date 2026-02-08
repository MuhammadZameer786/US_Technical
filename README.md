# Union Swiss Technical Assessment - Order Management System

![Tests](https://github.com/MuhammadZameer786/US_Technical/workflows/Rails%20Tests/badge.svg)


A Rails-based Order Management System allowing Distributors to place bulk orders and Admins to manage products and view analytics.

## 📋 Application Overview

### What This Application Does
A dual-interface ordering system where:
- **Distributors** can view their available products (SKUs) with custom pricing and place pallet-based orders
- **Admins** can manage distributors, products, configure SKU pricing, and view order analytics

### Key Features Implemented

#### Core Functionality

**1. User Authentication**
- Simple authentication system with two user types:
  - **Admin Users:** Union Swiss head office staff with full system access
  - **Distributor Users:** Distributor staff who can place orders
- Custom authentication implementation using BCrypt for password hashing
- Role-based access control ensuring users can only access their authorized features

**2. Product & SKU Management**
- **Products:** Physical items (e.g., "Bio-Oil Skincare Oil 60ml") with name, description, and other attributes
- **SKUs (Stock Keeping Units):** The intersection between a Product and a Distributor
  - Each SKU has a price per unit in the distributor's currency
  - SKU names are derived from the Product name
  - Distributors only see SKUs configured for them

**3. Admin Functionality**
Admins can:
- Create and configure Distributors with contact information
- Create Products with descriptions and attributes
- Create SKUs by associating Products with Distributors
- Set custom pricing per SKU in the distributor's currency (ZAR)
- View all orders across all distributors
- Access advanced analytics and reporting

**4. Distributor Ordering System**
Distributors can:
- Log in to view their personalized dashboard
- See only their available SKUs with their specific pricing
- Place orders with the following specifications:
  - **Unique Order Number:** Auto-generated (format: ORD-YYYY-###)
  - **Required Delivery Date:** Must be a future date
  - **Pallet-Based Ordering:** 1 pallet = 4,800 units
  - **Multiple SKUs:** Select one or multiple products in a single order
  - **Quantity Controls:** Increment/decrement pallets with +/- buttons

**Real-time Calculations:**
The ordering screen dynamically updates as quantities change, displaying:
- Total units ordered per SKU (pallets × 4,800)
- Total cost per SKU (units × unit price)
- Grand total for the entire order
- Summary sidebar with total items, pallets, and units

**5. Data Persistence**
All data is persisted to SQLite database:
- Users (admin and distributor accounts)
- Distributors (companies placing orders)
- Products (Bio-Oil product catalog)
- SKUs (product-distributor pricing relationships)
- Orders (with order number and required delivery date)
- Order Line Items (SKU quantities within orders)

**6. Validation & Error Handling**
Comprehensive validation including:
- Unique order numbers enforced at database level
- Required delivery date validation (must be future date)
- Positive pallet quantities (no negative values)
- Distributors can only view and order their own SKUs
- Handles cases where distributors have no configured SKUs
- User-friendly error messages displayed via flash notifications
- Form validation with Bootstrap styling

**7. Seed Data**
The application includes comprehensive seed data:
- **3 Products:** Bio-Oil Skincare Oil in 60ml, 125ml, and 200ml sizes
- **2 Distributors:** Cape Beauty Distributors and Wellness ZA
  - Each with at least one distributor user account
  - Each with associated SKUs and custom pricing
- **1 Admin User:** For head office management
- All credentials provided in the Login Credentials section below

### Database Structure
- **Users:** Admin and Distributor authentication
- **Distributors:** Organizations that place orders
- **Products:** Physical items (e.g., "Bio-Oil 60ml")
- **SKUs:** Product-Distributor relationships with pricing
- **Orders:** Distributor orders with order numbers and delivery dates
- **OrderLineItems:** Individual SKU quantities within orders
- **Versions (PaperTrail):** Audit trail for all changes

## 🛠 Tech Stack

* **Ruby:** 3.3.6
* **Rails:** 8.1.3
* **Database:** SQLite
* **Testing:** RSpec
* **Frontend:** Bootstrap 5
* **Additional Gems:**
  * Pagy - Pagination
  * Ransack - Advanced search and filtering
  * Prawn - PDF generation
  * PaperTrail - Audit logging
  * Groupdate - Analytics date grouping

## ⚙️ Setup Instructions

Assuming you have Ruby and Rails installed, follow these steps to get the app running:

### 1. Clone the Repository

Navigate to your desired directory:
```bash
cd desired_directory
```

Clone the repository:
```bash
git clone https://github.com/MuhammadZameer786/US_Technical
cd US_Technical
```

### 2. Run Setup File

Run the automated setup:
```bash
bin/setup
```

**If the setup succeeds, skip to step 3.**

#### Troubleshooting Setup Failures

**Potential error:** The setup may fail due to an incomplete migration. If so, run:
```bash
rails db:migrate
```

Then retry `bin/setup`.

**If setup continues to fail, follow manual setup steps 2.1-2.3:**

#### 2.1. Install Dependencies
```bash
bundle install
```

#### 2.2. Database Setup

Create the database, run migrations:
```bash
rails db:setup
rails db:migrate
```

#### 2.3. Database Seed
```bash
rails db:seed
```

### 3. Start the Server
```bash
rails s
```

Visit `http://localhost:3000` in your browser.

**Note for Windows 11 users:** If localhost doesn't work, use your IPv4 address instead. Find it by running:
```bash
ipconfig
```

Look for a line like:
```
IPv4 Address........................: 192.168.1.7
```

Then visit `http://192.168.1.7:3000` in your browser (note: use `http://`, not `https://`).

### Environment Configuration

No additional environment variables required for development. The application runs with default Rails settings.

## 🔑 Login Credentials (Seed Data)

The `db:seed` file populates the database with the following test accounts:

| Role | Email | Password |
|:-----|:------|:---------|
| **Admin** | `admin@unionswiss.com` | `admin123` |
| **Distributor 1** | `orders@capebeauty.co.za` | `cape123` |
| **Distributor 2** | `purchasing@wellnessza.com` | `wellness123` |

## 🎯 Core Functionality

### For Admin Users
- **Distributor Management:** Create, edit, and view all distributors
- **Product Management:** Create, edit, and soft-delete products
- **SKU Configuration:** Associate products with distributors and set custom pricing
- **User Management:** Create and manage admin and distributor users
- **Order Overview:** View all orders from all distributors with advanced filtering
- **Analytics Dashboard:** View revenue, order trends, and top performers
- **Audit Log:** Track all system changes with full history

### For Distributor Users
- **Personalized Dashboard:** View your company's order statistics
- **Available Products:** Browse SKUs configured specifically for your distributor
- **Place Orders:** 
  - Select multiple products
  - Specify quantities in pallets (1 pallet = 4,800 units)
  - See real-time cost calculations
  - Set required delivery date
  - Automatic order number generation
- **Order History:** View all past orders with details
- **Order Details:** View complete order information and download PDF
- **Email Notifications:** Receive order confirmation emails

## 🚀 Additional Features Implemented

Beyond the core requirements, the following enhancements have been added:

### 1. Soft Deletes (Data Integrity)
- Products are archived rather than deleted to preserve historical order integrity
- Product deletion cascades to soft-delete assigned SKUs
- Prevents data loss while maintaining referential integrity

### 2. Advanced Filtering & Search
- **Admin Dashboard:** Ransack-powered search with filters for:
  - Order number
  - Distributor name
  - User email
  - Order date range
  - Delivery date range
  - Sorting by multiple criteria
- **Pagy Pagination:** Efficient pagination across all list views

### 3. Comprehensive Testing (RSpec)
- **Model Tests:** Validations, associations, business logic
- **Request Tests:** Controller behavior and routing
- **Factory Bot:** Clean test data generation
- **Code Coverage:** SimpleCov integration
- Automated through CI/CD pipeline using GitHub Actions

### 4. PDF Export
- **Order PDFs:** Professional PDF generation for orders
- Includes company header, order details, line items, and totals
- Can be viewed inline or downloaded
- Uses Prawn gem for high-quality PDF rendering

### 5. Email Notifications
- **Order Confirmation:** Automatic email sent on order placement
- Contains order number, items, total amount, and delivery date
- Configured with Action Mailer
- Letter Opener for development preview

### 6. Analytics Dashboard
- **Date Range Filtering:** Custom period selection
- **Revenue Metrics:** Total revenue, average order value
- **Visual Charts:** Orders and revenue over time (Chart.js)
- **Top Performers:** Rankings by orders and revenue
- **Product Insights:** Best-selling products by pallets and revenue

### 7. Audit Trail (PaperTrail)
- **Complete Activity Log:** Tracks all creates, updates, and deletes
- **User Attribution:** Shows who made each change
- **Change History:** Before/after values for updates
- **Searchable & Filterable:** Find specific changes quickly
- **Detailed View:** Drill down into individual change events

### 8. User Experience Enhancements
- **Real-time Calculations:** JavaScript-powered order total updates
- **Loading States:** Visual feedback during form submissions
- **Bootstrap Icons:** Professional iconography throughout
- **Responsive Design:** Mobile-friendly layouts
- **Flash Notifications:** Color-coded success/error messages
- **Sticky Order Summary:** Always-visible order totals while scrolling

## 📝 Notes

- All orders require a unique order number and future delivery date
- Distributors can only view and order their own configured SKUs
- The system prevents negative pallet quantities and validates all required fields
- User-friendly error messages guide users when validation fails
- Order totals are automatically calculated and stored
- All monetary values are in ZAR (South African Rand)

## ✅ Running Tests

This project uses **RSpec** for testing. To run the full test suite:
```bash
bundle exec rspec
```

Run tests with documentation format:
```bash
bundle exec rspec --format documentation
```

Generate coverage report:
```bash
bundle exec rspec
# View coverage report at coverage/index.html
```

## 📊 Project Structure
```
app/
├── controllers/
│   ├── admin/           # Admin-only controllers
│   └── distributors/    # Distributor-only controllers
├── models/              # Active Record models
├── views/
│   ├── admin/          # Admin interface views
│   ├── distributors/   # Distributor interface views
│   └── layouts/        # Application layout
├── helpers/            # View helpers
└── services/           # Service objects (e.g., PDF generation)

spec/
├── factories/          # FactoryBot factories
├── models/             # Model tests
├── requests/           # Controller/integration tests
└── system/             # End-to-end system tests
```

---

**Developed for Union Swiss Technical Assessment**

For questions or issues, please contact: craig@unionswiss.com