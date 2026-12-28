import AustrianLawLean.StWUG.Wohnunterstuetzung
import AustrianLawLean.StWUGDVO.Verordnung

/-!
# Fragen: Wohnunterstützung in der Steiermark (StWUG und StWUG-DVO)

Beispielfragen an die Module `StWUG.Wohnunterstuetzung` und `StWUGDVO.Verordnung`. Die Antworten gelten im Modell für die Fassung
vom 28. Dezember 2026 und zeigen, wo das Gesetz und die Verordnung verschiedene Grenzen nennen. Die Voraussetzungen des § 2
(Staatsbürgerschaft, Aufenthalt, Deutschkenntnisse; nach Abs 7 nur Mieter nach § 1 MRG ohne Miteigentum oder Verwandtschaft mit dem
Vermieter, bestimmte Untermieter und Benützer von Dienstwohnungen) und des § 3 (Hauptwohnsitz, Mietvertrag) sind nicht geprüft.
Die Grenzen gelten für 2026; sie werden zu Beginn jedes Kalenderjahres geändert (§ 4 Abs 10 Z 2 und 3 StWUG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialunterstuetzungLaender

open AustrianLawLean.StWUG.Wohnunterstuetzung AustrianLawLean.StWUGDVO.Verordnung

/-- **Frage:** Ich wohne allein in einer Mietwohnung in der Steiermark, zahle 500 Euro Miete und habe 1.300 Euro netto im Monat
(zwölf Bezüge ohne Sonderzahlungen, keine erhöhte Familienbeihilfe). Bekomme ich Wohnunterstützung?
**Antwort:** Das ist offen, am Einkommen scheitert es aber nicht: Bis 1.308,39 Euro im Monat ist 2026 in der Steiermark der volle
Höchstbetrag möglich. Laut Verordnung sind das 196,91 Euro im Monat, im Gesetz stehen noch 188,25 Euro. Sie müssen auch die übrigen
Voraussetzungen erfüllen, etwa als Mieter nach dem Mietrechtsgesetz, nicht mit dem Vermieter verwandt und ohne Anspruch auf
Sozialunterstützung. Vermögen kann zuerst zu verwerten sein, und ein Rechtsanspruch besteht nicht. -/
theorem frage_stwug_allein_1300 :
    lage verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = .volleFoerderung ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 50000 = some true ∧
      verordnung.hoechstbetrag 1 = 19691 ∧ verordnungMitGesetzHoechstbetrag.hoechstbetrag 1 = 18825 := by
  decide

/-- **Frage:** Ich wohne allein in einer Mietwohnung in der Steiermark, zahle 500 Euro Miete und habe 1.500 Euro netto im Monat (zwölf
Bezüge ohne Sonderzahlungen). Bekomme ich eine Förderung?
**Antwort:** Vielleicht: Ihr Einkommen liegt 2026 in der Steiermark zwischen 1.308,39 und 1.680 Euro, da ist eine gekürzte Förderung
möglich. Ihre genaue Höhe ist offen, weil Gesetz und Verordnung verschiedene Höchstbeträge nennen. Sie müssen auch die übrigen
Voraussetzungen erfüllen, etwa beim Hauptwohnsitz, beim Mietvertrag und beim Vermögen. Ein Rechtsanspruch besteht nicht. -/
theorem frage_stwug_allein_1500 :
    lage verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 = .anteilig ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 50000 = some true := by
  decide

/-- **Frage:** Ich bin in der Steiermark allein erziehend mit einem Kind unter 14 Jahren und habe mit Unterhalt und Familienbeihilfe
zusammen 2.500 Euro netto im Monat. Das Kind hat keine erhöhte Familienbeihilfe, niemand im Haushalt hat einen Behindertenpass.
Bekomme ich Wohnunterstützung?
**Antwort:** Nein, Ihr Einkommen liegt 2026 über der Grenze. Nach dem Abzug von 130 Euro für das Kind und der Aufteilung auf den
Haushalt zählen rund 1.823 Euro, erlaubt sind höchstens 1.680 Euro. Hätte das Kind erhöhte Familienbeihilfe, sähe die Rechnung
anders aus und eine Förderung wäre möglich. -/
theorem frage_stwug_alleinerziehend_2500 :
    lage verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .ueberObergrenze ∧
      lage gesetz { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .ueberObergrenze ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 50000 = some false ∧
      lage verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 1 } 250000 = .volleFoerderung := by
  decide

end AustrianLawLean.Fragen.SozialunterstuetzungLaender
