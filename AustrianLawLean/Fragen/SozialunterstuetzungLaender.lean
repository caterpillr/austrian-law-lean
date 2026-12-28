import AustrianLawLean.StWUG.Wohnunterstuetzung
import AustrianLawLean.StWUGDVO.Verordnung

/-!
# Fragen: Wohnunterstützung in der Steiermark (StWUG und StWUG-DVO)

Beispielfragen an die Module `StWUG.Wohnunterstuetzung` und `StWUGDVO.Verordnung`. Die Antworten gelten im Modell für die Fassung
vom 28. Dezember 2026 und zeigen, wo das Gesetz und die Verordnung verschiedene Grenzen nennen. Die Voraussetzungen des § 2
(Staatsbürgerschaft, Aufenthalt, Deutschkenntnisse) und des § 3 (Hauptwohnsitz, Mietvertrag) sind nicht geprüft.
Die Grenzen gelten für 2026; sie werden zu Beginn jedes Kalenderjahres geändert (§ 4 Abs 10 Z 2 und 3 StWUG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialunterstuetzungLaender

open AustrianLawLean.StWUG.Wohnunterstuetzung AustrianLawLean.StWUGDVO.Verordnung

/-- **Frage:** Ich wohne allein in einer Mietwohnung in der Steiermark, zahle 500 Euro Miete und verdiene 1.300 Euro netto im
Monat (zwölf Monatsbezüge ohne Sonderzahlungen, keine erhöhte Familienbeihilfe). Bekomme ich Wohnunterstützung?
**Antwort:** Offen. Am Einkommen scheitert es in der Steiermark 2026 nicht: Sie liegen unter der Untergrenze von 1.308,39 Euro
(§ 4 Abs 2 StWUG-DVO), bis dahin kann der volle Höchstbetrag gewährt werden. Die Höhe ist offen: 196,91 Euro nach § 5 der Verordnung, 188,25 Euro nach § 4 Abs 6 des Gesetzes. Ob Sie
die übrigen Voraussetzungen (§§ 2 und 3, auch der Ausschluss nach § 2 Abs 8, und die Verwertung von Vermögen nach § 4 Abs 1 und 5)
erfüllen, ist nicht geprüft. -/
theorem frage_stwug_allein_1300 :
    lage verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 = .volleFoerderung ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 50000 = some true ∧
      verordnung.hoechstbetrag 1 = 19691 ∧ verordnungMitGesetzHoechstbetrag.hoechstbetrag 1 = 18825 := by
  decide

/-- **Frage:** Ich wohne allein, zahle 500 Euro Miete und verdiene 1.500 Euro netto im Monat (zwölf Bezüge, keine
Sonderzahlungen). Bekomme ich eine Förderung?
**Antwort:** Offen. Am Einkommen scheitert es in der Steiermark 2026 nicht: 1.500 Euro liegen zwischen der Untergrenze
(1.308,39 Euro) und der Obergrenze (1.680 Euro) der Verordnung (§ 4 StWUG-DVO), in Betracht kommt eine anteilige Förderung. Ein
Rechtsanspruch besteht nicht (§ 1 Abs 2 StWUG), und die übrigen Voraussetzungen (§§ 2 und 3 StWUG, Vermögen nach § 4 Abs 5) sind nicht geprüft. Die Höhe hängt vom offenen Höchstbetrag ab (siehe die Frage davor). -/
theorem frage_stwug_allein_1500 :
    lage verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 = .anteilig ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 50000 = some true := by
  decide

/-- **Frage:** Ich bin allein erziehend mit einem Kind unter 14 Jahren und verdiene 2.500 Euro netto im Monat. Für das Kind
bekomme ich keine erhöhte Familienbeihilfe, und im Haushalt gibt es keinen Behindertenpass. Bekomme ich eine Förderung?
**Antwort:** Nein, nicht nach den Grenzen der Steiermark für 2026 (§ 4 Abs 4 und 8 StWUG, § 4 Abs 1 StWUG-DVO). Vom Einkommen geht der Freibetrag von 130,00 Euro für das Kind ab. Der Teiler beträgt 1,3 (0,5 für den Haushalt,
0,5 für Sie, 0,3 für das Kind). Das Bemessungseinkommen (2.370 Euro geteilt durch 1,3, also rund 1.823 Euro) liegt über der Obergrenze von 1.680 Euro (Verordnung)
und über der des Gesetzes von 1.414 Euro. Bekäme das Kind erhöhte Familienbeihilfe, wäre der Teiler 2,1, das Bemessungseinkommen
rund 1.129 Euro; dann läge es unter der Untergrenze, sofern sonst nichts als Einkommen zählt (Unterhalt und die nicht erhöhte
Familienbeihilfe zählen nach § 1 Z 7 und 9 StWUG-DVO dazu und sind in den 2.500 Euro als enthalten angenommen). -/
theorem frage_stwug_alleinerziehend_2500 :
    lage verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .ueberObergrenze ∧
      lage gesetz { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 = .ueberObergrenze ∧
      bemessungNichtEntgegen verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 0 } 250000 50000 = some false ∧
      lage verordnung { erwachsene := 1, minderjaehrige := 1, besonders := 1 } 250000 = .volleFoerderung := by
  decide

end AustrianLawLean.Fragen.SozialunterstuetzungLaender
