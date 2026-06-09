let
    Source = Excel.Workbook(File.Contents("C:\Users\aditi\OneDrive\Desktop\DECODELABS\Copy of Dataset for Data Analytics.xlsx"), null, true),
    Sheet1_Sheet = Source{[Item="Sheet1",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Sheet1_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"OrderID", type text}, {"Date", Int64.Type}, {"CustomerID", type text}, {"Product", type text}, {"Quantity", Int64.Type}, {"UnitPrice", type number}, {"ShippingAddress", type text}, {"PaymentMethod", type text}, {"OrderStatus", type text}, {"TrackingNumber", type text}, {"ItemsInCart", Int64.Type}, {"CouponCode", type text}, {"ReferralSource", type text}, {"TotalPrice", type number}}),
    #"Trimmed Text" = Table.TransformColumns(#"Changed Type",{{"Product", Text.Trim, type text}}),
    #"Changed Date column type intp date" = Table.TransformColumnTypes(#"Trimmed Text",{{"Date", type date}}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Changed Date column type intp date",{{"UnitPrice", Currency.Type}, {"TotalPrice", Currency.Type}}),
    #"Replaced Value" = Table.ReplaceValue(#"Changed Type1",null,"None",Replacer.ReplaceValue,{"CouponCode"}),
    #"Enforced Unique OrderID" = Table.Distinct(#"Replaced Value", {"OrderID"}),
    #"Trimmed Text1" = Table.TransformColumns(#"Enforced Unique OrderID",{{"ReferralSource", Text.Trim, type text}}),
    #"Inserted Year" = Table.AddColumn(#"Trimmed Text1", "Year", each Date.Year([Date]), Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Inserted Year",{{"Year", "Order Year"}}),
    #"Removed Other Columns" = Table.SelectColumns(#"Renamed Columns",{"OrderID", "Date", "CustomerID", "Product", "Quantity", "UnitPrice", "PaymentMethod", "OrderStatus", "ItemsInCart", "CouponCode", "ReferralSource", "TotalPrice", "Order Year"}),
    #"Added Conditional Column" = Table.AddColumn(#"Removed Other Columns", "Product_Category", each if [Product] = "Chair" then "Furniture" else if [Product] = "Desk" then "Furniture" else "Electronics"),
    #"Reordered Columns" = Table.ReorderColumns(#"Added Conditional Column",{"OrderID", "Date", "CustomerID", "Product", "Product_Category", "Quantity", "UnitPrice", "PaymentMethod", "OrderStatus", "ItemsInCart", "CouponCode", "ReferralSource", "TotalPrice", "Order Year"}),
    #"Added Conditional Column1" = Table.AddColumn(#"Reordered Columns", "Discount Status", each if [CouponCode] = "None" then "No Discount" else "Discount Applied"),
    #"Inserted Month" = Table.AddColumn(#"Added Conditional Column1", "Month", each Date.Month([Date]), Int64.Type),
    #"Renamed Columns1" = Table.RenameColumns(#"Inserted Month",{{"Month", "Order_Month"}}),
    #"Reordered Columns1" = Table.ReorderColumns(#"Renamed Columns1",{"OrderID", "Date", "CustomerID", "Product", "Product_Category", "Quantity", "UnitPrice", "PaymentMethod", "OrderStatus", "ItemsInCart", "CouponCode", "ReferralSource", "TotalPrice", "Order Year", "Order_Month", "Discount Status"}),
    #"Added Conditional Column2" = Table.AddColumn(#"Reordered Columns1", "Order_Value_Segment", each if [TotalPrice] < 1000 then "Budget Order" else if [TotalPrice] <= 3000 then "Standard Order" else "Premium Order"),
    #"Reordered Columns2" = Table.ReorderColumns(#"Added Conditional Column2",{"OrderID", "Date", "CustomerID", "Product", "Product_Category", "Quantity", "UnitPrice", "PaymentMethod", "OrderStatus", "ItemsInCart", "CouponCode", "Discount Status", "ReferralSource", "TotalPrice", "Order Year", "Order_Month", "Order_Value_Segment"})
in
    #"Reordered Columns2"