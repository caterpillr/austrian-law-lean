import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Einkommensteuergesetzes 1988 (§ 0 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, BGBl. Nr. 400/1988,
Gesetzesnummer `10004570`): § 0 (`NOR40265446`, Kopfdokument des Gesetzes, bis
31. Dezember 2026; der Kopf ab 2027, `NOR40280831`, liefert im RIS keinen Text und ist nicht gelesen).

Zitate:
* **§ 0 EStG 1988 (Kopfdokument), Titel:** „Bundesgesetz vom 7. Juli 1988 über die Besteuerung des Einkommens natürlicher
  Personen (Einkommensteuergesetz 1988 – EStG 1988)“.
* **§ 0 EStG 1988, Stammfassung:** „StF: BGBl. Nr. 400/1988“.
* **§ 0 EStG 1988, jüngste genannte Novelle:** „Budgetbegleitgesetz 2027-2028 (BGBl. I Nr. 62/2026)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die jüngste genannte Novelle liegt nach der Stammfassung (`novelle_nach_stammfassung`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Kundmachungsnummern und das Datum des Titels.

**Annahme:** Das Kopfdokument zeigt im RIS auch zwei Daten (10. 10. 2024 und 31. 12. 2026); ob es Inkrafttretens- oder
Außerkrafttretensdaten sind, ist aus dem Kopf allein nicht ersichtlich, sie sind deshalb nicht modelliert.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur der Tag des Gesetzesbeschlusses laut
  Titel, die Kundmachung der Stammfassung und die jüngste genannte Novelle; die vielen einzelnen Novellen mit Fundstellen im
  Nationalrat und Bundesrat sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 EStG 1988 (Kopf: Stammfassung, Novelle) | `novelle_nach_stammfassung`, `kopf_beispiel`

namespace AustrianLawLean.EStG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 400/1988“): Nummer 400 des Jahres 1988. -/
def stammfassungBgbl : Nat × Nat := (400, 1988)

/-- Tag des Gesetzesbeschlusses laut Titel („Bundesgesetz vom 7. Juli 1988“). -/
def beschluss : Datum := ⟨1988, 7, 7⟩

/-- Jüngste im Kopf genannte Novelle („Budgetbegleitgesetz 2027-2028 (BGBl. I Nr. 62/2026)“): Nummer 62 des Jahres 2026. -/
def juengsteNovelleBgbl : Nat × Nat := (62, 2026)

/-- Befund (§ 0): Die jüngste genannte Novelle stammt aus einem späteren Jahr als die Stammfassung, nämlich 38 Jahre
    danach (1988 und 2026). -/
theorem novelle_nach_stammfassung :
    stammfassungBgbl.2 < juengsteNovelleBgbl.2 ∧ stammfassungBgbl.2 + 38 = juengsteNovelleBgbl.2 := by decide

/-- Nicht-Leerheit: Das Kopfdokument nennt Nummer 400 des Jahres 1988, der Beschluss ist ein gültiger Kalendertag. -/
theorem kopf_beispiel :
    stammfassungBgbl = (400, 1988) ∧ juengsteNovelleBgbl = (62, 2026) ∧ Datum.gueltig beschluss = true ∧
      beschluss.jahr = 1988 ∧ beschluss.monat = 7 ∧ beschluss.tag = 7 := by decide

end AustrianLawLean.EStG.Gesetzeskopf
