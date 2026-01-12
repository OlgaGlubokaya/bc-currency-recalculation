/*
This page extension modifies the Sales Order Subform page in Business Central
by adding a new field that displays recalculated amounts in local currency (LCY).
The extension ensures that users can directly see the LCY value of each sales line
within the Sales Order Subform. It complements the logic from the Currency Recalculation codeunit 
and the field added in the Sales Line Ext table extension.
*/

pageextension 50103 "Sales Order Subform Ext" extends "Sales Order Subform"
{
    layout
    {
        addlast(Control1)
        {
            field("Amount LCY"; Rec."Amount LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Recalculated amount in local currency.';
            }
        }
    }
}
