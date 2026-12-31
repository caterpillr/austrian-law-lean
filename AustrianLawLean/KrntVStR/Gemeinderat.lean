import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Villacher Stadtrecht 1998 (K-VStR): Gemeinderat, Wahlzeiten, Nachwahlen und Stadtsenat

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Villacher Stadtrecht 1998 - K-VStR 1998, Gesetzesnummer `10000278`, Fassung vom 31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `10000278`, § 19 (`LKT40015020`), § 20 (`LKT40015021`), § 21 (`LKT40020483`), § 23 (`LKT40017262`),
§ 25 (`LKT40015025`).

Zitate (wörtlich, Auszüge):

* **§ 19 Abs 1:** „Der Gemeinderat besteht aus 45 Mitgliedern.“
* **§ 20 Abs 2:** „Für einen solchen Beschluß sind mindestens zwei Drittel der Stimmen der in beschlußfähiger Anzahl Anwesenden erforderlich.“
* **§ 21 Abs 1:** „Der neugewählte Gemeinderat ist binnen vier Wochen nach der Wahl vom bisherigen Bürgermeister einzuberufen.“
  „Die Einberufung hat so zu erfolgen, daß der neugewählte Gemeinderat innerhalb von sechs Wochen nach der Wahl zu seiner ersten
  Sitzung zusammentreten kann.“
* **§ 23 Abs 1:** „… hat der Gemeinderat für seine verbleibende Amtsperiode (§ 20 Abs. 1) innerhalb von vier Wochen nach dem Enden des
  Amtes des Bürgermeisters die Nachwahlen durchzuführen.“
* **§ 25 Abs 1:** „Der Stadtsenat besteht aus dem Bürgermeister, dem Ersten und dem Zweiten Vizebürgermeister und vier Stadträten.“
  „Gehört ein von den Gemeindebürgern gewählter Bürgermeister keiner Gemeinderatspartei an, der Anspruch auf Vertretung im
  Stadtsenat zukommt, so erhöht sich die Zahl der Stadträte um 1.“
* **§ 25 Abs 8:** „Endet das Amt eines Vizebürgermeisters oder eines sonstigen Mitgliedes des Stadtsenates, so sind binnen zwei
  Wochen Nachwahlen vorzunehmen.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung, mit ihrem Tag: § 19 Abs 1, § 20 Abs 2 und § 25 ab 8. Oktober 2020;
§ 21 ab 1. September 2025; § 23 ab 1. Jänner 2023. Die früheren Fassungen (etwa § 21 bis 31. August 2025, Wortlaut nicht geprüft)
sind nicht geprüft: Für einen Stichtag vor dem Tag der modellierten Fassung antworten alle
Funktionen mit `none`.

## Rechtsprechung

Titel-Abfrage ‚Villacher Stadtrecht 1998 - K-VStR‘ im nächtlichen Durchlauf (Vwgh, Lvwg, Vfgh) ohne Treffer; Justiz nicht abgefragt.
Die K-AGO gilt für Villach nicht (eigene Stadtrechte, siehe `AustrianLawLean.KtnAGO.Aufsicht`); keine Entscheidung dazu gefunden.

## Spannungen

Keine.

## Befunde

* In der Fassung seit 8. Oktober 2020 hat der Villacher Gemeinderat 45 Mitglieder, der Stadtsenat acht Mitglieder, wenn der von den
  Gemeindebürgern gewählte Bürgermeister keiner Partei mit Anspruch angehört, sonst sieben (`stadtsenatGroesse`).
* Eine Auflösung des Gemeinderates vor Ablauf des Wahlabschnittes braucht zwei Drittel der Anwesenden; zwei Drittel sind immer
  mehr als die Hälfte (`aufloesung_ja_mehr_als_halbe`).

## Annahmen

* Der Bürgermeister gehört zu den 45 Mitgliedern des Gemeinderates (§ 38 Abs 1 spricht von den „sonstigen Mitgliedern“).
* „Zwei Drittel der Stimmen der … Anwesenden“ (§ 20 Abs 2) wird als zwei Drittel der anwesenden Mitglieder gelesen, die
  zustimmen (Lesart).
* § 21 Abs 1: kein Einspruch gegen die Wahl und keine Nichtigerklärung der Wahl; sonst ist von der Einberufung abzusehen (Sätze 3 und 4, nicht gerechnet). Die Funktionen setzen das voraus.
* Fristen in Wochen sind Tage zu sieben: vier Wochen 28 Tage, sechs Wochen 42 Tage, zwei Wochen 14 Tage nach dem auslösenden Tag.
  Das Ende an einem Samstag, Sonntag oder Feiertag, und ob das Gesetz es verschiebt, lassen die Funktionen nach
  `GemeindeOrdnung.Sitzungsfristen` offen.

## Nicht modelliert

* § 19 Abs 2 bis 6 (Wahlverfahren nach der Wahlordnung, Wahlabschnitt, Ausschreibung): Wahlrecht der Wahlordnung 2002; der
  Wahlabschnitt (sechs Jahre vom letzten Wahltag, § 19 Abs 3) ist eine eigene Datumsfrage, nicht hier gerechnet.
* § 20 Abs 1 und 3 (Amtsperiode, Auflösung von Gesetzes wegen).
* § 21 Abs 1 Einspruchsfall (Abstand bis eine Woche nach der Entscheidung der Landeswahlbehörde) und Abs 2 bis 7 (Vorsitz,
  Angelobung, Gemeinderatspartei).
* § 22 und § 23 Abs 1a, 2 bis 5 (Bürgermeisterwahl, Wahlgänge, Stimmengleichheit, Los).
* § 24 (Angelobung, Amtsperiode des Stadtsenates) und § 25 Abs 2 bis 7 (Verhältniswahl der Stadträte, Vorschlag, Losentscheid).
* § 25a (entfällt).
* @nicht-modelliert 10000278/p19/abs2: Wahl nach der Kärntner Gemeinderats- und Bürgermeisterwahlordnung 2002 (eigenes Wahlrecht).
* @nicht-modelliert 10000278/p19/abs3: Wahlabschnitt von sechs Jahren ab dem letzten Wahltag; eine eigene Datumsfrage, hier nicht gerechnet.
* @nicht-modelliert 10000278/p19/abs4: Ausschreibungspflichten der Landesregierung nach der Wahlordnung 2002.
* @nicht-modelliert 10000278/p19/abs5: gesonderte Wahl nach Auflösung, Sechs-Monats-Regel; Wahlrecht.
* @nicht-modelliert 10000278/p19/abs6: Reihenfolge der Ausschreibungen; Verfahren.
* @nicht-modelliert 10000278/p20/abs1: Amtsperiode vom ersten Zusammentritt bis zum Zusammentritt des Nachfolgegremiums; kein Rechenwert.
* @nicht-modelliert 10000278/p20/abs2a: Im Fall des § 101 endet die Amtsperiode mit der Auflösung durch die Aufsicht (Tatbestand der Aufsicht, nicht gerechnet).
* @nicht-modelliert 10000278/p20/abs3: gesetzliche Auflösung bei nichtiger Wahl; Tatbestand ohne Frist.
* @nicht-modelliert 10000278/p20/abs4: entfällt.
* @nicht-modelliert 10000278/p20/abs5: entfällt.
* @nicht-modelliert 10000278/p21/abs1/satz3: Einspruchsfall, Abstand bis eine Woche nach der Entscheidung der Landeswahlbehörde; eigene Datumsfrage, nicht gerechnet.
* @nicht-modelliert 10000278/p21/abs1/satz4: Nichtigerklärung der Wahl; Tatbestand ohne Zahl.
* @nicht-modelliert 10000278/p21/abs2: Vorsitz im neugewählten Gemeinderat (Personenfrage).
* @nicht-modelliert 10000278/p21/abs3: Gelöbnis, Wortlaut ohne Zahl.
* @nicht-modelliert 10000278/p21/abs3a: Angelobung des Bürgermeisters nach dem Gelöbnis (Verfahren).
* @nicht-modelliert 10000278/p21/abs4: spätere Mitglieder leisten das Gelöbnis (Personenfrage).
* @nicht-modelliert 10000278/p21/abs5: Gelöbnis unter Bedingungen gilt als verweigert (Tatbestand ohne Frist).
* @nicht-modelliert 10000278/p21/abs6: Handlungsverbot vor dem Gelöbnis (kein Rechenwert).
* @nicht-modelliert 10000278/p21/abs7: Gemeinderatspartei (Fraktion), Zugehörigkeit (Personenfrage).
* @nicht-modelliert 10000278/p23/abs1a: Wahl in der ersten Sitzung und zwei Wochen nach Ablauf der Frist für Wahlvorschläge; die Frist hat keinen Anfang im Text, den das Modell als Eingabe führt.
* @nicht-modelliert 10000278/p23/abs2: Wahlzeugen (Verfahren).
* @nicht-modelliert 10000278/p23/abs3: Wählbarkeit, einfache Mehrheit (Wahl, nicht gerechnet).
* @nicht-modelliert 10000278/p23/abs4: Wahlgänge und Stimmengleichheit mit Los (Wahlverfahren).
* @nicht-modelliert 10000278/p23/abs5: ungültige Stimmzettel (Verfahren).
* @nicht-modelliert 10000278/p25/abs2: Verhältniswahl der Stadtsenatssitze nach der Wahlordnung (Zählverfahren).
* @nicht-modelliert 10000278/p25/abs3: Wahlvorschläge und Unterschriften (Verfahren).
* @nicht-modelliert 10000278/p25/abs4: Vorrang bei gleichem Anspruch nach Stimmen, dann Los (Verfahren).
* @nicht-modelliert 10000278/p25/abs5: Erklärung der Gewählten und Kundmachung (Verfahren).
* @nicht-modelliert 10000278/p25/abs6: Gelöbnis (Wortlaut ohne Zahl).
* @nicht-modelliert 10000278/p25/abs7: Ersatzwahl aus der Mitte des Gemeinderates und Fristen der Sitzung (Verfahren).
* @nicht-modelliert 10000278/p25/abs8/satz2: Nachwahl eines Ersatzmitgliedes in der nächsten Sitzung (Sitzung statt Frist).
-/

-- Modultabelle: §§ 19 Abs 1, 20 Abs 2, 21 Abs 1, 23 Abs 1, 25 Abs 1 und 8 K-VStR | `aufloesung_ja_mehr_als_halbe`, `stadtsenat_acht_ohne_anspruch`

namespace AustrianLawLean.KrntVStR.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Geltungsbeginn der Fassung des § 19 Abs 1 (RIS: `LKT40015020`). -/
def beginn19 : Datum := ⟨2020, 10, 8⟩

/-- Geltungsbeginn der Fassung des § 20 Abs 2 (RIS: `LKT40015021`). -/
def beginn20 : Datum := ⟨2020, 10, 8⟩

/-- Geltungsbeginn der Fassung des § 21 Abs 1 (RIS: `LKT40020483`). -/
def beginn21 : Datum := ⟨2025, 9, 1⟩

/-- Geltungsbeginn der Fassung des § 23 Abs 1 (RIS: `LKT40017262`). -/
def beginn23 : Datum := ⟨2023, 1, 1⟩

/-- Geltungsbeginn der Fassung des § 25 (RIS: `LKT40015025`). -/
def beginn25 : Datum := ⟨2020, 10, 8⟩

/-- Zahl der Mitglieder des Gemeinderates nach § 19 Abs 1 („besteht aus 45 Mitgliedern“).
    @key 10000278/p19/abs1 -/
def mitglieder : Nat := 45

/-- Zahl der Stadträte nach § 25 Abs 1: vier, und fünf, wenn der gewählte Bürgermeister keiner Gemeinderatspartei mit Anspruch
angehört. Die Tatsache ist Eingabe (keine Voreinstellung); gemeint ist der von den Gemeindebürgern gewählte Bürgermeister. -/
def stadtraete (buergermeisterOhneAnspruch : Bool) : Nat := if buergermeisterOhneAnspruch then 5 else 4

/-- Stadtsenat insgesamt nach § 25 Abs 1: Bürgermeister, zwei Vizebürgermeister (drei Mitglieder) und die
Stadträte. Gilt für die Fassung ab dem Geltungsbeginn; davor `none`.
    @key 10000278/p25/abs1 -/
def stadtsenatGroesse (stichtag : Datum) (buergermeisterOhneAnspruch : Bool) : Option Nat :=
  seit beginn25 stichtag (3 + stadtraete buergermeisterOhneAnspruch)

/-- Die Antwort nur, wenn sowohl der Stichtag als auch das auslösende Ereignis nicht vor dem Geltungsbeginn liegen: ein Ereignis
vor dem Geltungsbeginn unterliegt einer früheren Fassung, die hier nicht gelesen ist (`none`). -/
def seitEreignis {α : Type} (beginn stichtag ereignis : Datum) (x : α) : Option α :=
  if Datum.le beginn stichtag && Datum.le beginn ereignis then some x else none

/-- Einberufung des neugewählten Gemeinderates „binnen vier Wochen nach der Wahl“ (§ 21 Abs 1 Satz 1): rechtzeitig bis
zum 28. Tag nach der Wahl (Verschiebung des Fristendes nach `GemeindeOrdnung.Sitzungsfristen`).
    @key 10000278/p21/abs1/satz1 -/
def einberufungNachWahl (stichtag wahl einberufung : Datum) : Option Wertung :=
  seitEreignis beginn21 stichtag wahl (binnenTagen wahl einberufung 28)

/-- Zusammentritt „innerhalb von sechs Wochen nach der Wahl“ (§ 21 Abs 1 Satz 2): erste Sitzung bis zum 42. Tag. Lesart: Der Satz bindet die Einberufung so, dass der Gemeinderat innerhalb der sechs Wochen zusammentreten kann; die Funktion prüft den Sitzungstag.
    @key 10000278/p21/abs1/satz2 -/
def zusammentrittNachWahl (stichtag wahl sitzung : Datum) : Option Wertung :=
  seitEreignis beginn21 stichtag wahl (binnenTagen wahl sitzung 42)

/-- Nachwahl des Bürgermeisters durch den Gemeinderat „innerhalb von vier Wochen nach dem Enden des Amtes“ (§ 23 Abs 1): bis zum 28. Tag nach dem Ende des Amtes. Gilt nur im Fall des § 22 Abs 3 (`nachFuenftemJahr`: Amtsende nach Ablauf des fünften Jahres nach der Gemeinderatswahl); im Fall des § 22 Abs 2 antwortet die Funktion `none`.
    @key 10000278/p23/abs1 -/
def nachwahlBuergermeister (stichtag endeAmt wahl : Datum) (nachFuenftemJahr : Bool) : Option Wertung :=
  if nachFuenftemJahr then seitEreignis beginn23 stichtag endeAmt (binnenTagen endeAmt wahl 28) else none

example : nachwahlBuergermeister ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ false = none := by decide +kernel

/-- Nachwahl von Vizebürgermeister und Stadtrat „binnen zwei Wochen“ (§ 25 Abs 8: bis zum 14. Tag nach dem Ende
des Amtes.
    @key 10000278/p25/abs8/satz1 -/
def nachwahlStadtsenat (stichtag endeAmt wahl : Datum) : Option Wertung :=
  seitEreignis beginn25 stichtag endeAmt (binnenTagen endeAmt wahl 14)

/-- Auflösung des Gemeinderates vor Ablauf des Wahlabschnittes (§ 20 Abs 2: „mindestens zwei Drittel der Stimmen
der in beschlußfähiger Anzahl Anwesenden“ (Lesart: zwei Drittel der anwesenden Mitglieder stimmen zu). Ohne Beschlussfähigkeit
(`beschlussfaehig`, siehe `Sitzung`) kommt die Auflösung nicht zustande.
    @key 10000278/p20/abs2 -/
def aufloesungW (beschlussfaehig : Wertung) (zustimmend anwesend : Nat) : Wertung :=
  if mitglieder < anwesend then .offen
  else Wertung.und beschlussfaehig (pruefeZahl zustimmend anwesend (mindestensZweiDrittel zustimmend anwesend))

/-- Mehr Anwesende als Mitglieder sind unmöglich. -/
example : aufloesungW .ja 40 60 = .offen := by decide +kernel

/-- Auflösung mit Geltungsbeginn; davor `none`. -/
def aufloesung (stichtag : Datum) (beschlussfaehig : Wertung) (zustimmend anwesend : Nat) : Option Wertung :=
  seit beginn20 stichtag (aufloesungW beschlussfaehig zustimmend anwesend)

/-- Die Auflösung nach § 20 Abs 2 braucht mehr als die Hälfte der Anwesenden: zwei Drittel sind mehr als die Hälfte. -/
theorem aufloesung_ja_mehr_als_halbe (z a : Nat) (h : aufloesungW .ja z a = .ja) : 2 * z > a ∧ 0 < a := by
  unfold aufloesungW pruefeZahl mindestensZweiDrittel at h
  by_cases h0 : mitglieder < a
  · simp [h0] at h
  simp only [h0, ↓reduceIte] at h
  by_cases h1 : a = 0 ∨ a < z
  · simp [h1, Wertung.und] at h
  · simp only [h1, ↓reduceIte] at h
    by_cases hb : 2 * a ≤ 3 * z
    · omega
    · exfalso
      simp [Wertung.und, Wertung.ofBool, hb] at h

/-- Beispiel: 30 von 45 Anwesenden genügen für die Auflösung, 29 nicht (2 · 45 = 90 ≤ 3 · 30). -/
example : aufloesung ⟨2026, 12, 31⟩ .ja 30 45 = some .ja ∧ aufloesung ⟨2026, 12, 31⟩ .ja 29 45 = some .nein := by
  decide +kernel

/-- Beispiel: vor dem Geltungsbeginn (8. Oktober 2020) gibt es keine Antwort. -/
example : aufloesung ⟨2020, 10, 7⟩ .ja 30 45 = none := by decide +kernel

/-- Ausgewiesen: die Stadtsenatsgröße ohne Anspruch des Bürgermeisters ist acht, mit Anspruch sieben (§ 25 Abs 1). -/
theorem stadtsenat_acht_ohne_anspruch : stadtsenatGroesse ⟨2026, 12, 31⟩ true = some 8 ∧
    stadtsenatGroesse ⟨2026, 12, 31⟩ false = some 7 := by decide +kernel

/-- Beispiel: Frist „binnen vier Wochen“ nach der Wahl am Montag, dem 4. Jänner 2027, bis Montag, dem 1. Februar 2027. -/
example : einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = some .nein := by decide +kernel

/-- Beispiel: vor dem 1. September 2025 (Geltungsbeginn der Fassung) gibt es keine Antwort; auch ein Ereignis vor dem Geltungsbeginn nicht. -/
example : einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2025, 8, 31⟩ ⟨2025, 9, 28⟩ = none := by decide +kernel

/-- Beispiel: vor dem 1. September 2025 (Geltungsbeginn der Fassung) gibt es keine Antwort. -/
example : einberufungNachWahl ⟨2025, 8, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = none := by decide +kernel

/-- Beispiel: Nachwahl binnen zwei Wochen (§ 25 Abs 8) nach dem Ende am Montag, dem 4. Jänner 2027: bis Montag, der 18. Jänner. -/
example : nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

end AustrianLawLean.KrntVStR.Gemeinderat
