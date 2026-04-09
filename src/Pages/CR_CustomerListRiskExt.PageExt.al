pageextension 50103 CustomerListRiskExt extends "Customer List"
{
    layout
    {
        addlast(Control1)
        {
            field("CR_Nivel de Riesgo"; Rec."CR_Nivel de Riesgo")
            {
                ApplicationArea = All;
                StyleExpr = StyleVar;
            }
        }
    }

    var
        StyleVar: Text;
        RiskMgmt: Codeunit "CR_RiskManagement"; // Llamamos al experto

    trigger OnAfterGetRecord()
    begin
        // La página solo asigna, el cerebro decide el color
        StyleVar := RiskMgmt.GetRiskStyle(Rec."CR_Nivel de Riesgo");
    end;
}