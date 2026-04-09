tableextension 50100 CR_CustomerRisk extends Customer
{
    fields
    {
        field(50100; "CR_Nivel de Riesgo"; Enum "CR_RiskLevel")
        {
            Caption = 'Nivel de Riesgo';
            DataClassification = CustomerContent;
        }
    }
}