page 50101 "CR_RiskSetup"
{
    PageType = Card;
    SourceTable = "CR_RiskSetup";
    UsageCategory = Administration;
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

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}