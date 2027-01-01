import AustrianLawLean.StWUG.Wohnunterstuetzung
import AustrianLawLean.StWUGDVO.Verordnung

/-!
# Fragen: Wohnunterstützung in der Steiermark (StWUG und StWUG-DVO)

Beispielfragen an die Module `StWUG.Wohnunterstuetzung` und `StWUGDVO.Verordnung`. Die Antworten gelten im Modell für Anträge 2027
(StWUG-DVO in der Fassung LGBl. Nr. 112/2026) und zeigen, wo das Gesetz und die Verordnung verschiedene Grenzen nennen. Die Voraussetzungen des § 2
(Staatsbürgerschaft, Aufenthalt, Deutschkenntnisse; nach Abs 7 nur Mieter nach § 1 MRG ohne Miteigentum oder Verwandtschaft mit dem
Vermieter, bestimmte Untermieter und Benützer von Dienstwohnungen) und des § 3 (Hauptwohnsitz, Mietvertrag) sind nicht geprüft.
Die Grenzen gelten für 2027 (für Verfahren, die schon am 31. Dezember 2026 anhängig waren, gelten die von 2026, § 6b); sie werden zu Beginn jedes Kalenderjahres geändert (§ 4 Abs 10 Z 2 und 3 StWUG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialunterstuetzungLaender

open AustrianLawLean.StWUG.Wohnunterstuetzung AustrianLawLean.StWUGDVO.Verordnung

/-- **Frage:** Ich wohne allein in einer Mietwohnung in der Steiermark, zahle 500 Euro Miete und habe 1.300 Euro netto im Monat
(Antrag 2027, zwölf Bezüge ohne Sonderzahlungen, keine erhöhte Familienbeihilfe). Bekomme ich Wohnunterstützung?
**Antwort:** Das ist offen, am Einkommen scheitert es aber nicht: Bis 1.351,57 Euro im Monat ist 2027 in der Steiermark der volle
Höchstbetrag möglich. Laut Verordnung sind das 196,91 Euro im Monat, im Gesetz stehen noch 188,25 Euro. Sie müssen auch die übrigen
Voraussetzungen erfüllen, etwa als Mieter nach dem Mietrechtsgesetz, nicht mit dem Vermieter verwandt und ohne Anspruch auf
Sozialunterstützung. Vermögen kann zuerst zu verwerten sein, und ein Rechtsanspruch besteht nicht. -/
theorem frage_stwug_allein_1300 :
    lage verordnung2027 { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = .volleFoerderung ∧
      bemessungNichtEntgegen verordnung2027 { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 50000 = some true ∧
      verordnung2027.hoechstbetrag 1 = 19691 ∧ verordnungMitGesetzHoechstbetrag.hoechstbetrag 1 = 18825 := by
  decide

/-- **Frage:** Ich wohne allein in einer Mietwohnung in der Steiermark, zahle 500 Euro Miete und habe 1.500 Euro netto im Monat (zwölf
Bezüge ohne Sonderzahlungen, Antrag 2027). Bekomme ich eine Förderung?
**Antwort:** Vielleicht: Ihr Einkommen liegt 2027 in der Steiermark zwischen 1.351,57 und 1.852,45 Euro, da ist eine gekürzte Förderung
möglich. Ihre genaue Höhe ist offen, weil Gesetz und Verordnung verschiedene Höchstbeträge nennen. Sie müssen auch die übrigen
Voraussetzungen erfüllen, etwa beim Hauptwohnsitz, beim Mietvertrag und beim Vermögen. Ein Rechtsanspruch besteht nicht. -/
theorem frage_stwug_allein_1500 :
    lage verordnung2027 { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 = .anteilig ∧
      bemessungNichtEntgegen verordnung2027 { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 50000 = some true := by
  decide

/-- **Frage:** Ich bin in der Steiermark allein erziehend mit einem Kind unter 14 Jahren und habe mit Unterhalt und Familienbeihilfe
zusammen 2.500 Euro netto im Monat (Antrag 2027). Das Kind hat keine erhöhte Familienbeihilfe, niemand im Haushalt hat einen
Behindertenpass. Bekomme ich Wohnunterstützung?
**Antwort:** Vielleicht, aber nur gekürzt. Nach dem Abzug von 130 Euro für das Kind und der Aufteilung auf den Haushalt zählen rund
1.823 Euro; die Obergrenze liegt 2027 bei 1.852,45 Euro (2026 waren es 1.680 Euro, damals gab es nichts). Die Höhe ist offen, weil
Gesetz und Verordnung verschiedene Höchstbeträge nennen, und Sie müssen auch die übrigen Voraussetzungen erfüllen. -/
theorem frage_stwug_alleinerziehend_2500 :
    lage verordnung2027 { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .anteilig ∧
      lage verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .ueberObergrenze ∧
      bemessungNichtEntgegen verordnung2027 { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 50000 = some true := by
  decide

end AustrianLawLean.Fragen.SozialunterstuetzungLaender
