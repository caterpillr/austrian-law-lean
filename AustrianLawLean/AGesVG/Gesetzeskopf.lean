/-!
# Kopf des Anti-Gesichtsverhüllungsgesetzes (§ 0 AGesVG)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, Anti-Gesichtsverhüllungsgesetz (AGesVG, BGBl. I Nr. 68/2017,
Gesetzesnummer `20009892`): § 0 (`NOR40193543`), Kopfdokument des Gesetzes, mit Inkrafttreten 1. 10. 2017 angezeigt.

Zitate:
* **§ 0 AGesVG (Kopfdokument), Titel:** „Bundesgesetz über das Verbot der Verhüllung des Gesichts in der Öffentlichkeit (Anti-Gesichtsverhüllungsgesetz – AGesVG)“.
* **§ 0 AGesVG, Stammfassung:** „StF: BGBl. I Nr. 68/2017“.
* **§ 0 AGesVG, Anmerkung 1:** „Das Anti-Gesichtsverhüllungsgesetz wurde in Artikel 2 des BGBl. I Nr. 68/2017 kundgemacht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge). Zu den Bestimmungen des Gesetzes siehe die
Module `Verhuellungsverbot`, `Strafe` und `Vollziehung`.

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstelle und Vermerke.

## Befunde

* **Das Gesetz hat keine Novelle:** Der Kopf nennt nur die Stammfassung, keine Änderung. Damit gibt es keine frühere Fassung, auf die
  sich Rechtsprechung beziehen könnte (nur als Lesart des Kopfes; ob das RIS eine Novelle noch nicht führt, ist nicht abgefragt).
* **Das Gesetz ist Artikel 2 eines Mantelgesetzes (`kundmachung_artikel`):** Die Anmerkung nennt Artikel 2 des BGBl. I Nr. 68/2017; der Kopf zeigt als
  Inkrafttreten den 1. 10. 2017. Das Inkrafttreten selbst steht in § 5 (Modul `Vollziehung`); dort prüft `inkrafttreten_nicht_vor_kundmachung`, dass es
  nicht vor dem Jahr der Kundmachung liegt.
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummer, Jahr und Artikel nach.

**Annahme:** Das Datum des Inkrafttretens im Kopf („01.10.2017“, so im RIS gelesen) stimmt mit § 5 überein; als Zahl führt es nur § 5.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur Nummer, Jahr und Artikel der Kundmachung; die Fundstellen im Nationalrat und Bundesrat (Gesetzgebungsperiode, Regierungsvorlage,
  Ausschussbericht) und der Hinweis auf die englische Übersetzung sind nur zitiert beziehungsweise nicht wiedergegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 AGesVG (Kopf: Stammfassung BGBl. I Nr. 68/2017, Artikel 2) | `kundmachung_artikel`, `kopf_beispiel`

namespace AustrianLawLean.AGesVG.Gesetzeskopf

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. I Nr. 68/2017“): Nummer 68 des Jahres 2017 (Teil I). -/
def stammfassungBgbl : Nat × Nat := (68, 2017)

/-- Der Artikel des Bundesgesetzblattes, in dem das Gesetz kundgemacht wurde (Anmerkung 1: „Artikel 2 des BGBl. I Nr. 68/2017“). -/
def kundmachungsArtikel : Nat := 2

/-- Befund (§ 0): Das Gesetz steht in Artikel 2, also nicht im ersten Artikel des Mantelgesetzes (der Kopf nennt einen Artikel nach dem ersten). -/
theorem kundmachung_artikel : 1 < kundmachungsArtikel := by decide

/-- Nicht-Leerheit: Nummer 68, Jahr 2017, Artikel 2. -/
theorem kopf_beispiel : stammfassungBgbl = (68, 2017) ∧ kundmachungsArtikel = 2 := by decide

end AustrianLawLean.AGesVG.Gesetzeskopf
