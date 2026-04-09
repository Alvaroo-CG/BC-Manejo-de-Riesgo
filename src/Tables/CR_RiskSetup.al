table 50101 "CR_RiskSetup"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10]) { }
        field(2; "Umbral Riesgo Alto"; Decimal) { Caption = 'Límite Riesgo Alto'; }
        field(3; "Umbral Riesgo Medio"; Decimal) { Caption = 'Límite Riesgo Medio'; }
    }

    keys { key(PK; "Primary Key") { Clustered = true; } }
}