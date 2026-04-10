codeunit 50105 "CR_RiskTest"
{
    Subtype = Test;

    [Test]
    procedure TestAltoRiesgoCalculatedOnPost()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesPost: Codeunit "Sales-Post";
        Setup: Record "CR_RiskSetup";
    begin
        CreateSetup(10000);

        CreateCustomer(Customer);

        CreateSalesInvoice(SalesHeader, SalesLine, Customer."No.", 15000);
        SalesPost.Run(SalesHeader);

        Customer.Get(Customer."No.");
        if Customer."CR_Nivel de Riesgo" <> Customer."CR_Nivel de Riesgo"::Alto then
            Error('EL TEST HA FALLADO: El riesgo debería ser ALTO para un saldo de 15.000€ con umbral de 10.000€');
    end;

    local procedure CreateSetup(Alto: Decimal)
    var
        Setup: Record "CR_RiskSetup";
    begin
        if not Setup.Get() then begin
            Setup.Init();
            Setup.Insert();
        end;
        Setup."Umbral Riesgo Alto" := Alto;
        Setup.Modify();
    end;

    local procedure CreateCustomer(var Customer: Record Customer)
    begin
        Customer.Init();
        Customer."No." := 'TEST_CONS';
        Customer.Validate(Name, 'Cliente de Prueba');

        Customer.Validate("Gen. Bus. Posting Group", 'NAC');
        Customer.Validate("Customer Posting Group", 'NAC');

        Customer.Validate("Payment Terms Code", 'CON');

        Customer.Validate("Payment Method Code", 'BANCO');

        Customer.Insert(true);
    end;

    local procedure CreateSalesInvoice(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; CustNo: Code[20]; Amount: Decimal)
    begin
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Invoice;
        SalesHeader.Insert(true);

        SalesHeader.Validate("Sell-to Customer No.", CustNo);
        SalesHeader.Modify(true);

        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := 10000;
        SalesLine.Insert(true);

        SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
        SalesLine.Validate("No.", '70000');

        if SalesLine."Gen. Bus. Posting Group" = '' then
            SalesLine.Validate("Gen. Bus. Posting Group", 'NAC');

        SalesLine.Validate("Gen. Prod. Posting Group", 'SERVICIOS');
        SalesLine.Validate(Quantity, 1);
        SalesLine.Validate("Unit Price", Amount);
        SalesLine.Modify(true);
    end;
}