pageextension 50102 CR_CustomerCardRiskExt extends "Customer Card"
{
    layout
    {
        addafter(Name)
        {
            field("CR_Nivel de Riesgo"; Rec."CR_Nivel de Riesgo")
            {
                ApplicationArea = All;
                Editable = false; // El sistema lo calcula, el usuario no debería tocarlo
                ToolTip = 'Nivel de riesgo calculado automáticamente por el saldo.';
            }
        }
    }
}