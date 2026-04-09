codeunit 50100 "CR_RiskManagement"
{
    procedure UpdateCustomerRisk(var Customer: Record Customer)
    var
        OldRisk: Enum "CR_RiskLevel";
        Setup: Record "CR_RiskSetup";
    begin
        if not Setup.Get() then
            exit;

        OldRisk := Customer."CR_Nivel de Riesgo";
        Customer.CalcFields("Balance (LCY)");

        case true of
            Customer."Balance (LCY)" > Setup."Umbral Riesgo Alto":
                Customer."CR_Nivel de Riesgo" := Customer."CR_Nivel de Riesgo"::Alto;
            Customer."Balance (LCY)" > Setup."Umbral Riesgo Medio":
                Customer."CR_Nivel de Riesgo" := Customer."CR_Nivel de Riesgo"::Medio;
            else
                Customer."CR_Nivel de Riesgo" := Customer."CR_Nivel de Riesgo"::Bajo;
        end;

        if OldRisk <> Customer."CR_Nivel de Riesgo" then
            Customer.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure RunRiskUpdateOnAfterPost(var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
    begin
        if Customer.Get(SalesHeader."Bill-to Customer No.") then
            UpdateCustomerRisk(Customer);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure CheckRiskOnSalesHeader(var Rec: Record "Sales Header")
    var
        Customer: Record Customer;
        RiskErrorLbl: Label 'BLOQUEO DE SEGURIDAD: El cliente %1 tiene un nivel de riesgo ALTO. No se permite crear nuevos documentos de venta hasta que se regularice su saldo.';
    begin
        if Rec."Sell-to Customer No." = '' then exit;

        if Customer.Get(Rec."Sell-to Customer No.") then
            if Customer."CR_Nivel de Riesgo" = Customer."CR_Nivel de Riesgo"::Alto then
                Error(RiskErrorLbl, Customer.Name);
    end;

    procedure GetRiskStyle(RiskLevel: Enum "CR_RiskLevel"): Text
    begin
        case RiskLevel of
            RiskLevel::Alto:
                exit('Unfavorable');
            RiskLevel::Medio:
                exit('Ambiguous');
            else
                exit('Favorable');
        end;
    end;
}