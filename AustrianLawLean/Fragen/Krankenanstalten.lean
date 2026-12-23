import AustrianLawLean.Krankenanstalten.Vergleich

/-!
# Fragen: Kostenbeitrag im Spital (Steiermark, Oberösterreich, Salzburg, Tirol)

Keine Rechtsauskunft. Siehe README.

Alle Fragen betreffen eine erwachsene, selbst versicherte Person in der allgemeinen Gebührenklasse, für deren Anstaltspflege die
Sozialversicherung oder der Gesundheitsfonds des Landes aufkommt, ohne Ausnahmegrund, soweit nichts anderes gesagt
ist. In Oberösterreich ist eine öffentliche Krankenanstalt vorausgesetzt. Gemeint ist nur der Kostenbeitrag nach § 74 StKAG, § 52 Oö. KAG, § 62 SKAG und § 41a Tir KAG, nicht die
weiteren kleinen Beiträge je Tag und nicht der zusätzliche Beitrag bei mitversicherten Angehörigen.
-/

namespace AustrianLawLean.Fragen.Krankenanstalten

/-- Frage: Zahlt man 2026 in der Steiermark bei 40 Tagen im Spital den Kostenbeitrag für alle 40 Tage?

Nein. Höchstens 28 Tage im Kalenderjahr, zu je 10,30 Euro, zusammen 288,40 Euro. -/
theorem stmk_40_tage :
    StKAG.Kostenbeitrag.betrag 2026 StKAG.Kostenbeitrag.musterPflicht StKAG.Kostenbeitrag.musterAusnahmen false 40 0
      = .cent 28840 := by decide

/-- Frage: Wird in Oberösterreich eine Nacht (Aufnahme am Abend, Entlassung am nächsten Morgen, weniger als
24 Stunden) wie in der Steiermark nur als ein Tag berechnet?

Nein. In der Steiermark ist der Beitrag dann nur einmal zu entrichten; § 52 Oö. KAG kennt diese Regel nicht und
verlangt ihn nach dem Wortlaut für Aufnahme- und Entlassungstag. -/
theorem eine_nacht :
    StKAG.Kostenbeitrag.verpflegstage 10 11 true = some 1 ∧ OoeKAG.Kostenbeitrag.pflegetage 10 11 = some 2 := by
  decide

/-- Frage: Beginnt die Höchstzahl der Tage im neuen Kalenderjahr wieder von vorn, wenn der Aufenthalt über den
Jahreswechsel geht?

Ja, im Modell zählt jedes Kalenderjahr für sich. Beispiel Oberösterreich, je 30 Tage in beiden Jahren: 25 Tage zu 13,42 Euro (2026) und 25 Tage zu 13,89 Euro
(2027). -/
theorem ueber_den_jahreswechsel :
    OoeKAG.Kostenbeitrag.betrag 2026 OoeKAG.Kostenbeitrag.musterPflicht OoeKAG.Kostenbeitrag.musterAusnahmen
        false 30 0 = .cent 33550 ∧
    OoeKAG.Kostenbeitrag.betrag 2027 OoeKAG.Kostenbeitrag.musterPflicht OoeKAG.Kostenbeitrag.musterAusnahmen
        false 30 0 = .cent 34725 := by decide

/-- Frage: Zahlt eine Frau in Salzburg für die Tage zur Entbindung den Kostenbeitrag?

Nein. Anstaltspflege zum Zweck der Entbindung ist ausgenommen (§ 62 Abs 1 lit e). -/
theorem salzburg_entbindung :
    SKAG.Kostenbeitrag.betrag 2026 SKAG.Kostenbeitrag.musterPflicht
      { SKAG.Kostenbeitrag.musterAusnahmen with schwangerschaftEntbindung := true } false false 4 0 = .cent 0 := by
  decide

/-- Frage: Zahlt in Salzburg 2026 jemand mit geringem Haushaltseinkommen den vollen Kostenbeitrag?

Nein. Unter dem 1,5-Fachen des Richtsatzes sind es 10,00 statt 13,50 Euro je Tag. -/
theorem salzburg_geringes_einkommen :
    SKAG.Kostenbeitrag.betrag 2026 SKAG.Kostenbeitrag.musterPflicht SKAG.Kostenbeitrag.musterAusnahmen
      (SKAG.Kostenbeitrag.geringesEinkommen 140000 100000) false 10 0 = .cent 10000 := by decide

/-- Frage: Steht fest, wie hoch der Kostenbeitrag 2027 in Tirol ist?

Offen. Am 23. Dezember 2026 wurde im RIS noch keine Verordnung für 2027 gefunden; das Modell nennt keinen Betrag. -/
theorem tirol_2027 :
    TirKAG.Kostenbeitrag.betrag 2027 TirKAG.Kostenbeitrag.musterPflicht TirKAG.Kostenbeitrag.musterAusnahmen false 10 0
      = .keinBetragErfasst := by decide

/-- Frage: Ist in der Steiermark sicher zu zahlen, wenn die Person nur geltend macht, sozial besonders
schutzbedürftig zu sein, ohne von der Rezeptgebühr befreit zu sein und mit Einkommen über dem Richtsatz?

Offen. Ob die Familien-, Einkommens- und Vermögensverhältnisse und die Krankheit eine besondere
Schutzbedürftigkeit begründen, ist zu beurteilen (§ 74 Abs 1 Z 4). Nachweisen muss sie die Patientin oder
der Patient; die bloße Behauptung genügt nicht. -/
theorem stmk_schutzbeduerftig :
    StKAG.Kostenbeitrag.betrag 2026 StKAG.Kostenbeitrag.musterPflicht
      { StKAG.Kostenbeitrag.musterAusnahmen with schutzbeduerftig := .offen } false 10 0 = .offen := by decide

/-- Frage: Ist nach 24 Tagen im selben Jahr ein weiterer Aufenthalt von 4 Tagen in Oberösterreich teurer als
in der Steiermark (2026)?

Nein. In Oberösterreich zählt nur noch ein Tag (13,42 Euro), in der Steiermark zählen alle vier (41,20 Euro). -/
theorem nach_24_tagen : Krankenanstalten.Vergleich.ooe 4 24 < Krankenanstalten.Vergleich.stmk 4 24 := by decide

end AustrianLawLean.Fragen.Krankenanstalten
