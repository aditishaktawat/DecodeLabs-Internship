# Cleaning Summary


## Objective

Prepare raw e-commerce transaction data
for analysis and reporting.


## Primary Key

OrderID was treated as the unique identifier.

Duplicate OrderIDs were removed
to maintain one row per order.


## Cleaning Performed


### Data Type Correction

Converted:

- Date → Date
- Quantity → Whole Number
- UnitPrice → Currency
- TotalPrice → Currency


### Text Standardization

Applied trimming on:

- Product
- ReferralSource


### Missing Value Treatment

CouponCode null values replaced with:

None


Reason:

Represents customers who did not use discounts.


### Removed Columns


ShippingAddress

Reason:

Not required for sales analysis.


TrackingNumber

Reason:

Logistics field not required for business reporting.


### New Columns Created


Product_Category

Purpose:

Product-level analysis.


Order Year

Purpose:

Yearly trend analysis.


Order_Month

Purpose:

Monthly sales trends.


Discount Status

Purpose:

Marketing effectiveness analysis.


Order_Value_Segment

Purpose:

Customer/order value analysis.