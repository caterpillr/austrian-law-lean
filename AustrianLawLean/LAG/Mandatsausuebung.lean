import AustrianLawLean.ArbVG.Betriebsratsmandat115
import AustrianLawLean.ArbVG.Organzustaendigkeit113
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Mandatsausübung, Freistellung und Bildungsfreistellung (§§ 362 bis 366 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 362 (`NOR40232981`), § 363 (`NOR40232982`), § 364 (`NOR40232983`), § 365 (`NOR40232984`), § 366 (`NOR40232985`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Nach § 428 Abs 13 bleiben am 1. Juli 2021 bestehende Organe bis zum Ende ihrer Tätigkeitsdauer im Amt.

Zitate:
* **§ 363:** „Den Mitgliedern des Betriebsrates ist, unbeschadet einer Bildungsfreistellung nach § 365, die zur Erfüllung ihrer Obliegenheiten erforderliche Freizeit unter Fortzahlung des Entgelts zu gewähren.“
* **§ 364 Abs 1:** „Auf Antrag des Betriebsrates sind in Betrieben mit mehr als 150 Arbeitnehmerinnen und Arbeitnehmern ein, in Betrieben mit mehr als 700 Arbeitnehmerinnen und Arbeitnehmern zwei und in Betrieben mit mehr als 3 000 Arbeitnehmerinnen und Arbeitnehmern drei Mitglieder des Betriebsrates und für je weitere 3 000 Arbeitnehmerinnen und Arbeitnehmer ein weiteres Mitglied des Betriebsrates von der Arbeitsleistung unter Fortzahlung des Entgelts freizustellen.“
* **§ 365 Abs 1 Satz 1:** „Jedes Mitglied des Betriebsrates hat Anspruch auf Freistellung von der Arbeitsleistung zur Teilnahme an Schulungs- und Bildungsveranstaltungen bis zum Höchstausmaß von drei Wochen und drei Arbeitstagen innerhalb einer Funktionsperiode unter Fortzahlung des Entgelts.“

## Rechtsprechung

Zum gleichlautenden § 116 ArbVG: Freizeit ist zu gewähren, wenn die Veranstaltung unmittelbar der Erörterung betriebsbezogener und in den gesetzlichen Aufgabenbereich des Betriebsrates fallender Angelegenheiten dient; allgemeine Gewerkschaftsschulung fällt unter die Bildungsfreistellung
(OGH 4 Ob 118/76, 19. Oktober 1976, ECLI:AT:OGH0002:1976:0040OB00118.76.1019.000). Das Modell nimmt die Erforderlichkeit als Eingabe.
RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 362 bis 366. VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 364 Abs 1 gibt „für je weitere 3 000“ ein weiteres Mitglied; ob das erste weitere bei 6 000 oder bei 6 001 anfällt, sagt der Satz nicht. **Modell:** wie `ArbVG.Betriebsrat.freistellungMindestens` (ab 6 000 vier).

## Annahmen

* Vertauschte Argumente bei Oder und Summe ändern kein Ergebnis (Mutationsprüfung).
* Die Ankündigungsfrist von vier Wochen (§ 365 Abs 4) ist eine Rückwärtsfrist: Sie ist gewahrt, wenn die Ankündigung spätestens am 28. Tag vor Beginn zugeht. Eine Verschiebung nach hinten, wenn dieser Tag frei ist, nimmt das Modell nicht an, weil sie die vier Wochen verkürzen würde.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 362 mit § 115, § 363 mit § 116, § 364 Abs 1 bis 3 mit § 117 Abs 1 bis 3, § 365 mit § 118, § 366 mit § 119.
Abweichend: § 364 Abs 4 (wie § 117 Abs 6 Satz 1) verweist auf § 306, ohne die Konzernregel des § 117 Abs 5 und Abs 6 Satz 2.

## Nicht modelliert

* `@nicht-modelliert 20011524/p363/t1: Freizeitgewährung, Erforderlichkeit als Rechtsfrage; Satz in `lag_freizeitGeschuldet``
* `@nicht-modelliert 20011524/p365/abs3: Anforderungen an die Veranstaltung, als Wertung Eingabe`
* `@nicht-modelliert 20011524/p365/abs4/satz2: Einvernehmen über den Zeitpunkt mit Interessenabwägung`
* `@nicht-modelliert 20011524/p365/abs4/satz3: Streitfall vor Gericht`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 362 bis 366 LAG (Mandat, Freizeit, Freistellung, Bildungsfreistellung) | `lag_freistellung_grenzen`, `lag_bildungsfreistellung_grenzen`

namespace AustrianLawLean.LAG.Mandatsausuebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.Betriebsratsmandat115 (Mandatstraeger Kenntnis Belegschaft117)

/-- § 362 Abs 1: Ersatz der Barauslagen aus dem Betriebsratsfonds (Posten, erforderlich).
    @key 20011524/p362/abs1/satz1
    @key 20011524/p362/abs1/satz2 -/
def lag_barauslagenErsatz (posten : List (Nat × Bool)) : Nat := ArbVG.Betriebsratsmandat115.barauslagenErsatz posten

/-- § 362 Abs 2: Sind Weisungen bei der Ausübung des Mandats bindend?
    @key 20011524/p362/abs2/satz1
    @key 20011524/p362/abs2/satz2 -/
def lag_weisungBindend (beiAusuebung : Bool) (sonstVerbindlich : Wertung) : Wertung :=
  ArbVG.Betriebsratsmandat115.weisungBindend beiAusuebung sonstVerbindlich

/-- § 362 Abs 3: Ist die Behandlung verboten? Beschränkung oder Benachteiligung wegen der Tätigkeit, auch bei Versetzungen.
    @key 20011524/p362/abs3/satz1
    @key 20011524/p362/abs3/satz2 -/
def lag_verboten (beschraenkt wegenTaetigkeitBenachteiligt : Wertung) : Wertung :=
  ArbVG.Betriebsratsmandat115.verbotenNach115 beschraenkt wegenTaetigkeitBenachteiligt

/-- § 362 Abs 4: Besteht Verschwiegenheit?
    @key 20011524/p362/abs4/satz1
    @key 20011524/p362/abs4/satz2 -/
def lag_verschwiegenheit (wer : Mandatstraeger) (k : Kenntnis) : Wertung := ArbVG.Betriebsratsmandat115.verschwiegenheitNach115 wer k

/-- § 363: Ist die Freizeit mit Entgelt zu gewähren? Nur, wenn sie zur Erfüllung der Obliegenheiten erforderlich ist. -/
def lag_freizeitGeschuldet (erforderlich : Wertung) (bildungsfreistellungFuerSelbeZeit : Bool) : Wertung :=
  if bildungsfreistellungFuerSelbeZeit then .offen else erforderlich

/-- § 364 Abs 1 und 2: Wie viele Mitglieder sind auf Antrag freizustellen? Bei getrennten Betriebsräten ist `arbeitnehmer` die Zahl der jeweiligen Gruppe.
    @key 20011524/p364/abs1
    @key 20011524/p364/abs2 -/
def lag_freistellungen (arbeitnehmer : Nat) (antrag : Bool) : Nat := ArbVG.Betriebsratsmandat115.freistellungAufAntrag arbeitnehmer antrag

/-- § 364 Abs 3: Freistellung eines Mitglieds des Zentralbetriebsrats?
    @key 20011524/p364/abs3 -/
def lag_zbrFreistellung (belegschaften : List Belegschaft117) (antrag : Bool) : Bool :=
  ArbVG.Betriebsratsmandat115.zentralbetriebsratFreistellung belegschaften antrag

/-- § 364 Abs 4: Bleibt die Freistellung trotz gesunkener Zahl aufrecht? Nur wenn die Zahl im Zuge einer rechtlichen Verselbständigung (§ 306) gesunken ist, bis zum Ablauf
    der Tätigkeitsdauer des Betriebsrates. `nein` heißt: nicht nach Abs 4.
    @key 20011524/p364/abs4 -/
def lag_freistellungBleibt (durchVerselbstaendigung : Bool) (ablaufTaetigkeitsdauer heute : Datum) : Bool :=
  durchVerselbstaendigung && heute.le ablaufTaetigkeitsdauer

/-- § 365 Abs 1: Höchstausmaß in Arbeitstagen je Funktionsperiode.
    @key 20011524/p365/abs1/satz1 -/
def lag_hoechstArbeitstage (arbeitstageProWoche : Nat) : Nat := 3 * arbeitstageProWoche + 3

/-- § 365 Abs 1 Satz 2: Ohne Entgelt in Betrieben mit dauernd weniger als 20 Beschäftigten.
    @key 20011524/p365/abs1/satz2 -/
def lag_freistellungBezahlt (dauerndBeschaeftigte : Nat) : Bool := decide (20 ≤ dauerndBeschaeftigte)

/-- § 365 Abs 2: In Ausnahmefällen bis fünf Wochen; `none`, wenn die besondere Ausbildung offen ist.
    @key 20011524/p365/abs2 -/
def lag_hoechstArbeitstageAusnahme (besondereAusbildung : Wertung) (arbeitstageProWoche : Nat) : Option Nat :=
  match besondereAusbildung with
  | .ja => some (5 * arbeitstageProWoche)
  | .nein => some (lag_hoechstArbeitstage arbeitstageProWoche)
  | .offen => none

/-- § 365 Abs 4 Satz 1: Rechtzeitig angekündigt? Mindestens vier Wochen vor Beginn.
    @key 20011524/p365/abs4/satz1 -/
def lag_ankuendigungRechtzeitig (ankuendigung beginn : Datum) : Bool := (ankuendigung.plusTage 28).le beginn

/-- § 365 Abs 5 und 6: Anspruch nach § 365; nach § 366 in der Periode keiner; Nachrückende nur den Rest, mindestens anteilig bei Betriebsänderung.
    @key 20011524/p365/abs5
    @key 20011524/p365/abs6/satz1
    @key 20011524/p365/abs6/satz2 -/
def lag_nachrueckerAnspruch (bereitsNach366 : Bool) (gesamt verbraucht : Nat) (betriebsaenderung : Bool) (offeneTage gesamtTage : Nat) : Option (Nat × Nat) :=
  if bereitsNach366 then some (0, 1)
  else ArbVG.Organzustaendigkeit113.nachrueckerAnspruch gesamt verbraucht betriebsaenderung offeneTage gesamtTage

/-- § 366 Abs 1: Erweiterte Bildungsfreistellung: mehr als 200 Beschäftigte (bei getrennten Betriebsräten der Gruppe), auf Antrag, bis zu einem Jahr, ohne Entgelt.
    @key 20011524/p366/abs1/satz1
    @key 20011524/p366/abs1/satz2 -/
def lag_erweiterteFreistellung (arbeitnehmer : Nat) (gruppeBeiGetrennten : Option Nat) (antrag : Bool) (dauerTage : Nat) : Bool :=
  ArbVG.Organzustaendigkeit113.erweiterteFreistellung arbeitnehmer gruppeBeiGetrennten antrag dauerTage

/-- § 366 Abs 2 und 3: Urlaubsentgelt und sonstige Bezüge im Ausmaß des um die Freistellung verkürzten Jahres (Bruch).
    @key 20011524/p366/abs2
    @key 20011524/p366/abs3 -/
def lag_bezugAnteil (jahrTage freigestelltTage : Nat) : Nat × Nat := ArbVG.Organzustaendigkeit113.urlaubsentgeltAnteil jahrTage freigestelltTage

/-- § 366 Abs 4: Freistellungszeiten zählen zur Dienstzeit.
    @key 20011524/p366/abs4 -/
def lag_dienstzeit (ohneFreistellungTage freistellungTage : Nat) : Nat := ArbVG.Organzustaendigkeit113.dienstzeit ohneFreistellungTage freistellungTage

/-! ## Sätze -/

/-- Mandat, Freizeit und Freistellung mit den Schwellen 150, 700 und 3 000. -/
theorem lag_freistellung_grenzen :
    lag_barauslagenErsatz [(40, true), (100, false)] = 40 ∧ lag_weisungBindend true .ja = .nein ∧ lag_weisungBindend false .offen = .offen ∧
    lag_verboten .nein .ja = .ja ∧ lag_verboten .nein .nein = .nein ∧
    lag_verschwiegenheit .ersatzmitglied ⟨true, .nein, .ja, true, .nein⟩ = .nein ∧
    lag_verschwiegenheit .betriebsratsmitglied ⟨true, .nein, .ja, true, .nein⟩ = .ja ∧
    lag_verschwiegenheit .betriebsratsmitglied ⟨true, .ja, .nein, false, .ja⟩ = .nein ∧
    lag_freizeitGeschuldet .ja false = .ja ∧ lag_freizeitGeschuldet .nein false = .nein ∧ lag_freizeitGeschuldet .ja true = .offen ∧
    lag_freistellungen 150 true = 0 ∧ lag_freistellungen 151 true = 1 ∧ lag_freistellungen 700 true = 1 ∧ lag_freistellungen 701 true = 2 ∧
    lag_freistellungen 3000 true = 2 ∧ lag_freistellungen 3001 true = 3 ∧
    lag_freistellungen 6000 true = 4 ∧ lag_freistellungen 151 false = 0 ∧
    lag_zbrFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 150] true = true ∧
    lag_zbrFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 100] true = false ∧
    lag_freistellungBleibt true ⟨2030, 1, 1⟩ ⟨2030, 1, 1⟩ = true ∧ lag_freistellungBleibt true ⟨2030, 1, 1⟩ ⟨2030, 1, 2⟩ = false ∧
    lag_freistellungBleibt false ⟨2030, 1, 1⟩ ⟨2029, 1, 1⟩ = false := by decide +kernel

/-- Bildungsfreistellung: drei Wochen und drei Tage, fünf Wochen in Ausnahmefällen, 20er- und 200er-Schwelle. -/
theorem lag_bildungsfreistellung_grenzen :
    lag_hoechstArbeitstage 5 = 18 ∧ lag_freistellungBezahlt 20 = true ∧ lag_freistellungBezahlt 19 = false ∧
    lag_hoechstArbeitstageAusnahme .ja 5 = some 25 ∧ lag_hoechstArbeitstageAusnahme .nein 5 = some 18 ∧
    lag_hoechstArbeitstageAusnahme .offen 5 = none ∧
    lag_ankuendigungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 7, 5⟩ = true ∧ lag_ankuendigungRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 7, 4⟩ = false ∧
    lag_nachrueckerAnspruch true 18 0 false 0 10 = some (0, 1) ∧ lag_nachrueckerAnspruch false 18 10 false 5 10 = some (8, 1) ∧
    lag_nachrueckerAnspruch false 18 18 true 5 10 = some (90, 10) ∧
    lag_erweiterteFreistellung 201 none true 365 = true ∧ lag_erweiterteFreistellung 200 none true 365 = false ∧
    lag_erweiterteFreistellung 500 (some 200) true 30 = false ∧ lag_erweiterteFreistellung 201 none false 30 = false ∧
    lag_bezugAnteil 365 90 = (275, 365) ∧ lag_dienstzeit 700 365 = 1065 := by decide +kernel

end AustrianLawLean.LAG.Mandatsausuebung
