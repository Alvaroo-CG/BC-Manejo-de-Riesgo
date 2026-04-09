enum 50100 CR_RiskLevel
{
    Extensible = true;// Permite que otros partners añadan valores

    value(0; " ") { Caption = ' '; }
    value(1; Bajo) { Caption = 'Bajo'; }
    value(2; Medio) { Caption = 'Medio'; }
    value(3; Alto) { Caption = 'Alto'; }
}