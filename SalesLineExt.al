/*
This table extension adds a new field to the standard Sales Line table in Business Central,
enabling storage of recalculated amounts in local currency (LCY).
The extension introduces the "Amount LCY" field, which is used to hold 
the converted value of each sales line after applying the currency recalculation logic. 
This ensures that both the original foreign currency amount and the recalculated 
LCY amount are available for reporting, posting, and analysis.
*/
tableextension 50102 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(50100; "Amount LCY"; Decimal)
        {
            Caption = 'Amount LCY';
            DecimalPlaces = 0 : 5;
        }
    }
}
