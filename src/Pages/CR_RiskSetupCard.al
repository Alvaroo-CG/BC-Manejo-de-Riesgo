page 50101 "CR_RiskSetup"
{
    PageType = Card;
    SourceTable = "CR_RiskSetup";
    UsageCategory = Administration; // Para que salga en la lupa
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Umbral Riesgo Alto"; Rec."Umbral Riesgo Alto") { ApplicationArea = All; }
                field("Umbral Riesgo Medio"; Rec."Umbral Riesgo Medio") { ApplicationArea = All; }
            }
        }
    }

    // Código para asegurar que solo exista un registro
    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}