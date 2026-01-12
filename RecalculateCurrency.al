/** This codeunit implements the core logic for recalculating currency amounts
in Sales Orders within Business Central. It provides a single procedure 
RecalculateCurrencyInSalesOrder that iterates through all sales lines of a given
order and updates their amounts in local currency (LCY) based on the applicable exchange rate.

Business Purpose - This codeunit ensures that all amounts in sales orders are correctly 
recalculated into local currency, reflecting the latest exchange rates. 
It prevents inconsistencies between foreign currency amounts and LCY values,
which is critical for accurate reporting, posting, and financial analysis.
*/

codeunit 50101 "Currency Recalculation"

{
    procedure RecalculateCurrencyInSalesOrder(SalesHeader: Record "Sales Header")
    /**
    Recalculates the LCY amount for each line in a sales order, ensuring that amounts 
    are consistent with the current exchange rate or currency factor defined 
    in the order header.
    @param - SalesHeader → The sales order header record that contains
     metadata such as document type, number, currency code, and posting date.
    */
    var
        // Record of type Sales Line, used to iterate through all lines belonging to the order.
        SalesLine: Record "Sales Line";

        // Record of type Currency Exchange Rate, used to retrieve the latest exchange rate valid for the posting date.
        CurrExchRate: Record "Currency Exchange Rate";

        // Decimal value representing the recalculated amount in local currency.
        AmountLCY: Decimal;
    begin
        // Select only the lines belonging to the current order
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");

        // Loops through each line in the order
        if SalesLine.FindSet(true) then
            repeat
                // If the order has no currency code, LCY is simply equal to the line amount.
                if SalesHeader."Currency Code" = '' then begin
                    AmountLCY := SalesLine."Line Amount";

                    // If a currency code is present, the procedure attempts to find the most recent exchange rate valid up to the posting date.
                end else begin

                    CurrExchRate.SetRange("Currency Code", SalesHeader."Currency Code");
                    CurrExchRate.SetFilter("Starting Date", '..%1', SalesHeader."Posting Date");

                    // If an exchange rate is found, it uses ExchangeAmtFCYToLCY to convert the line amount into LCY.
                    if CurrExchRate.FindLast() then
                        AmountLCY :=
                            CurrExchRate.ExchangeAmtFCYToLCY(
                                SalesHeader."Posting Date",
                                SalesHeader."Currency Code",
                                SalesLine."Line Amount",
                                SalesHeader."Currency Factor")

                    // If no rate is found, it still applies conversion using the currency factor from the header as a fallback.            
                    else
                        AmountLCY :=
                            CurrExchRate.ExchangeAmtFCYToLCY(
                                SalesHeader."Posting Date",
                                SalesHeader."Currency Code",
                                SalesLine."Line Amount",
                                SalesHeader."Currency Factor");
                end;

                // Each line’s "Amount LCY" field is validated and modified with the new LCY value.
                SalesLine.Validate("Amount LCY", AmountLCY);
                SalesLine.Modify();
            until SalesLine.Next() = 0;


        // After processing all lines, a confirmation message is displayed/
        Message('Currency recalculation completed for order %1.', SalesHeader."No.");
    end;
}

