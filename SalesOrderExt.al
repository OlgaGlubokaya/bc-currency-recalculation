/*
This page extension adds a custom action to the Sales Order page in Business Central,
enabling users to manually trigger currency recalculation for all lines in a sales order.

The extension integrates the "Currency Recalculation" codeunit into the Sales Order page, 
providing a convenient UI action for recalculating amounts in local currency (LCY) 
based on the current exchange rate.

Business Purpose - this extension provides a user-facing button on the Sales Order page 
to recalculate currency amounts. It bridges the backend logic (codeunit) with the 
frontend interface (page), ensuring that users can easily apply recalculation
without needing to run reports or background processes.
*/
pageextension 50104 "Sales Order Ext" extends "Sales Order"
{
    actions
    {
        addlast(Processing)
        {
            action("Recalculate Currency")
            {
                ApplicationArea = All;
                Caption = 'Recalculate Currency';
                Image = Calculate;
                ToolTip = 'Recalculate line amounts to LCY using the current exchange rate.';
                trigger OnAction()
                var
                    CurrencyRecalculation: Codeunit "Currency Recalculation";
                begin
                    CurrencyRecalculation.RecalculateCurrencyInSalesOrder(Rec);
                end;
            }
        }
    }
}
