codeunit 50100 "CR_RiskManagement"
{
    // --- LÓGICA DE NEGOCIO DINÁMICA ---
    procedure UpdateCustomerRisk(var Customer: Record Customer)
    var
        OldRisk: Enum "CR_RiskLevel";
        Setup: Record "CR_RiskSetup";
    begin
        // Punto de seguridad: Si no hay configuración creada, salimos para no romper el sistema.
        if not Setup.Get() then
            exit;

        OldRisk := Customer."CR_Nivel de Riesgo";
        Customer.CalcFields("Balance (LCY)");

        // Ahora el sistema lee de la base de datos, no de tu código estático.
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

    // --- SUSCRIPTOR 1: ACTUALIZACIÓN AUTOMÁTICA ---
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnAfterPostSalesDoc', '', false, false)]
    local procedure RunRiskUpdateOnAfterPost(var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
    begin
        if Customer.Get(SalesHeader."Bill-to Customer No.") then
            UpdateCustomerRisk(Customer);
    end;

    // --- SUSCRIPTOR 2: EL GUARDIÁN (Bloqueo de seguridad) ---
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterValidateEvent', 'Sell-to Customer No.', false, false)]
    local procedure CheckRiskOnSalesHeader(var Rec: Record "Sales Header")
    var
        Customer: Record Customer;
        RiskErrorLbl: Label 'BLOQUEO DE SEGURIDAD: El cliente %1 tiene un nivel de riesgo ALTO. No se permite crear nuevos documentos de venta hasta que se regularice su saldo.';
    begin
        // 1. Si el campo está vacío (ej. al borrar), no hacemos nada
        if Rec."Sell-to Customer No." = '' then exit;

        // 2. Buscamos al cliente
        if Customer.Get(Rec."Sell-to Customer No.") then
            // 3. Si el riesgo es Alto, lanzamos el Error nuclear
            if Customer."CR_Nivel de Riesgo" = Customer."CR_Nivel de Riesgo"::Alto then
                Error(RiskErrorLbl, Customer.Name);
    end;

    // --- PRESENTACIÓN: CENTRALIZACIÓN DE COLORES ---
    procedure GetRiskStyle(RiskLevel: Enum "CR_RiskLevel"): Text
    begin
        case RiskLevel of
            RiskLevel::Alto:
                exit('Unfavorable'); // Rojo
            RiskLevel::Medio:
                exit('Ambiguous');   // Amarillo
            else
                exit('Favorable');   // Verde/Estándar
        end;
    end;
}