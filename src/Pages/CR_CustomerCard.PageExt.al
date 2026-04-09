pageextension 50102 CR_CustomerCardRiskExt extends "Customer Card"
{
    layout
    {
        addafter(Name)
        {
            field("CR_Nivel de Riesgo"; Rec."CR_Nivel de Riesgo")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Nivel de riesgo calculado automáticamente por el saldo.';
            }
        }
    }
}