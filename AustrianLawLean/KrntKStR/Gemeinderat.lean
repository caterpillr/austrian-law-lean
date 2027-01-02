import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Klagenfurter Stadtrecht 1998 (K-KStR): Gemeinderat, Zusammentritt, Nachwahlen und Stadtsenat

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Klagenfurter Stadtrecht 1998 - K-KStR 1998, Gesetzesnummer `10000279`, in Kraft am 2. Jänner 2027 (Abruf über
den Zwischenspeicher der Fassung vom 2. Jänner 2027), CC BY 4.0.
Fassung: Gesetzesnummer `10000279`, § 19 (`LKT40015012`), § 20 (`LKT40015013`), § 21 (`LKT40020475`), § 23 (`LKT40017219`),
§ 25 (`LKT40015017`).

Zitate (wörtlich, Auszüge):

* **§ 19 Abs 1:** „Der Gemeinderat besteht aus 45 Mitgliedern.“
* **§ 20 Abs 2:** „Für einen solchen Beschluß sind mindestens zwei Drittel der Stimmen der in beschlußfähiger Anzahl Anwesenden erforderlich.“
* **§ 21 Abs 1:** „Der neugewählte Gemeinderat ist binnen vier Wochen nach der Wahl vom bisherigen Bürgermeister einzuberufen.“
  „Die Einberufung hat so zu erfolgen, daß der neugewählte Gemeinderat innerhalb von sechs Wochen nach der Wahl zu seiner ersten Sitzung zusammentreten kann.“
  „Von der Einberufung ist bis zu einer Woche nach Zustellung der Entscheidung der Landeswahlbehörde abzusehen, wenn ein Einspruch gegen die Wahl bei der Gemeindewahlbehörde eingebracht worden ist.“
* **§ 23 Abs 1:** „Im Fall des § 22 Abs. 3 hat der Gemeinderat für seine verbleibende Amtsperiode (§ 20 Abs. 1) innerhalb von vier Wochen nach dem Enden des Amtes des Bürgermeisters die Nachwahlen durchzuführen.“
* **§ 25 Abs 1:** „Der Stadtsenat besteht aus dem Bürgermeister, dem Ersten und dem Zweiten Vizebürgermeister und vier Stadträten.“
  „Gehört ein von den Gemeindebürgern gewählter Bürgermeister keiner Gemeinderatspartei an, der Anspruch auf Vertretung im Stadtsenat zukommt, so erhöht sich die Zahl der Stadträte um 1.“
* **§ 25 Abs 8:** „Endet das Amt eines Vizebürgermeisters oder eines sonstigen Mitgliedes des Stadtsenates, so sind binnen zwei Wochen Nachwahlen vorzunehmen.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung, mit ihrem Tag: § 19 Abs 1, § 20 Abs 2 und § 25 ab 8. Oktober 2020;
§ 21 ab 1. September 2025; § 23 ab 1. Jänner 2023. Die früheren Fassungen (etwa § 21 vom 1. Jänner 2023 bis 31. August 2025,
Wortlaut nicht gelesen) sind nicht geprüft: Die Funktionen mit einem Stichtag (`seit`, `seitEreignis`) antworten vor dem Tag der
modellierten Fassung mit `none`. Die Funktionen ohne Stichtag (`zweiDrittelBeschluss`, `aufloesungW`) prüfen kein Datum; das ist Sache des Aufrufers.

## Rechtsprechung

Titel-Abfrage „Klagenfurter Stadtrecht“ (Vwgh, Lvwg, Justiz ohne Treffer; Vfgh drei Treffer, die den Instanzenzug nach § 92 und
eine Parkverbotsverordnung nach § 15 und § 73 betreffen, keine der hier modellierten Stellen). Zu § 19 bis § 25 sowie zu den
Wörtern „Gemeinderat Klagenfurt“ und „Stadtsenat Klagenfurt“ (Vwgh, Lvwg) keine Entscheidung gefunden.
Nach § 1 Abs 1 ist die Stadt eine Stadt mit eigenem Statut; ob die K-AGO ergänzend gilt, ist hier nicht geprüft.

## Spannungen

Keine.

## Befunde

* In der Fassung seit 8. Oktober 2020 hat der Klagenfurter Gemeinderat 45 Mitglieder, der Stadtsenat acht Mitglieder, wenn der von
  den Gemeindebürgern gewählte Bürgermeister keiner Partei mit Anspruch angehört, sonst sieben (`stadtsenatGroesse`).
* Eine Auflösung des Gemeinderates vor Ablauf des Wahlabschnittes braucht zwei Drittel der Anwesenden; zwei Drittel sind immer
  mehr als die Hälfte (`kstr_aufloesung_ja_mehr_als_halbe`).
* Die Nachwahl des Bürgermeisters durch den Gemeinderat (§ 23 Abs 1) und die Nachwahl im Stadtsenat (§ 25 Abs 8) haben verschiedene
  Fristen, vier und zwei Wochen; die Funktionen trennen die Fälle ausdrücklich (`nachwahlBuergermeister`, `nachwahlStadtsenat`).

## Annahmen

* Der Bürgermeister gehört zu den 45 Mitgliedern des Gemeinderates (§ 37 Abs 1 spricht von den „sonstigen Mitgliedern“).
* „Zwei Drittel der Stimmen der … Anwesenden“ (§ 20 Abs 2) wird als zwei Drittel der anwesenden Mitglieder gelesen, die
  zustimmen (Lesart).
* Die Fristen in Wochen sind Tage zu sieben: vier Wochen 28 Tage, sechs Wochen 42 Tage, zwei Wochen 14 Tage nach dem auslösenden Tag.
  Das Ende an einem Samstag, Sonntag oder Feiertag, und ob das Gesetz es verschiebt, lassen die Funktionen nach
  `GemeindeOrdnung.Sitzungsfristen` offen.
* § 21 Abs 1 Satz 2 („kann zusammentreten“) wird als Frist für den ersten Sitzungstag gelesen (Lesart, wie bei den übrigen
  Gemeindeordnungen des Moduls `KrntVStR`).

## Nicht modelliert

* § 75 Abs 3 (Vertreter des Bürgermeisters gilt als Bürgermeister) ist hier nicht berücksichtigt.
* § 19 Abs 2 bis 6 (Wahlverfahren nach der Kärntner Gemeinderats- und Bürgermeisterwahlordnung 2002, Wahlabschnitt,
  Ausschreibung): eigenes Wahlrecht; der Wahlabschnitt (sechs Jahre vom letzten Wahltag, § 19 Abs 3) ist eine eigene Datumsfrage.
* § 20 Abs 1 und 3 (Amtsperiode, Auflösung von Gesetzes wegen); § 20 Abs 2a (Auflösung nach § 99).
* § 21 Abs 1 Satz 4 (Nichtigerklärung der Wahl, Tatbestand ohne Frist) und Abs 2 bis 7 (Vorsitz, Angelobung,
  Gemeinderatspartei).
* § 22 und § 23 Abs 1a bis 5 (Bürgermeisterwahl, Wahlgänge, Stimmengleichheit, Los, Wahlzeugen).
* § 24 (Angelobung, Amtsperiode des Stadtsenates) und § 25 Abs 2 bis 7 (Verhältniswahl der Stadträte, Vorschläge, Losentscheid).
* § 25a (entfällt).
* Verordnungen zum Stadtrecht mit dem Suchwort „Klagenfurt“ und „Maßnahme“: NO2-Maßnahmenverordnung Klagenfurt (20000237) und PM10-Maßnahmenkatalog
  Klagenfurt (20000205), Luftreinhaltung: nicht gelesen, keine Organregel für Gemeinderat oder Stadtsenat; nicht modelliert.
* @nicht-modelliert 10000279/p19/abs2: Wahl nach der Kärntner Gemeinderats- und Bürgermeisterwahlordnung 2002 (eigenes Wahlrecht).
* @nicht-modelliert 10000279/p19/abs3: Wahlabschnitt von sechs Jahren ab dem letzten Wahltag; eine eigene Datumsfrage, hier nicht gerechnet.
* @nicht-modelliert 10000279/p19/abs4: Ausschreibungspflichten der Landesregierung nach der Wahlordnung 2002.
* @nicht-modelliert 10000279/p19/abs5: gesonderte Wahl nach Auflösung, Sechs-Monats-Regel; Wahlrecht.
* @nicht-modelliert 10000279/p19/abs6: Reihenfolge der Ausschreibungen; Verfahren.
* @nicht-modelliert 10000279/p20/abs1: Amtsperiode vom ersten Zusammentritt bis zum Zusammentritt des Nachfolgegremiums; kein Rechenwert.
* @nicht-modelliert 10000279/p20/abs2a: Im Fall des § 99 endet die Amtsperiode mit der Auflösung durch die Aufsicht (Tatbestand der Aufsicht, nicht gerechnet).
* @nicht-modelliert 10000279/p20/abs4: entfällt.
* @nicht-modelliert 10000279/p20/abs5: entfällt.
* @nicht-modelliert 10000279/p20/abs3: gesetzliche Auflösung bei nichtiger Wahl oder aufgehobenem Wahlverfahren; Tatbestand ohne Frist.
* @nicht-modelliert 10000279/p21/abs1/satz4: Nichtigerklärung der Wahl; Tatbestand ohne Zahl (als Eingabe `wahlUnangefochten` erfasst).
* @nicht-modelliert 10000279/p21/abs2: Vorsitz im neugewählten Gemeinderat (Personenfrage).
* @nicht-modelliert 10000279/p21/abs3: Gelöbnis, Wortlaut ohne Zahl.
* @nicht-modelliert 10000279/p21/abs3a: Angelobung des Bürgermeisters nach dem Gelöbnis (Verfahren).
* @nicht-modelliert 10000279/p21/abs4: spätere Mitglieder leisten das Gelöbnis (Personenfrage).
* @nicht-modelliert 10000279/p21/abs5: Gelöbnis unter Bedingungen gilt als verweigert (Tatbestand ohne Frist).
* @nicht-modelliert 10000279/p21/abs6: Handlungsverbot vor dem Gelöbnis (kein Rechenwert).
* @nicht-modelliert 10000279/p21/abs7: Gemeinderatspartei (Fraktion), Zugehörigkeit (Personenfrage).
* @nicht-modelliert 10000279/p23/abs1a: Wahl in der ersten Sitzung und innerhalb von zwei Wochen nach Ablauf der Frist für Wahlvorschläge; die Frist hat keinen Anfang im Text, den das Modell als Eingabe führt.
* @nicht-modelliert 10000279/p23/abs2: Wahlzeugen (Verfahren).
* @nicht-modelliert 10000279/p23/abs3: Wählbarkeit, einfache Mehrheit (Wahl, nicht gerechnet).
* @nicht-modelliert 10000279/p23/abs4: Wahlgänge und Stimmengleichheit mit Los (Wahlverfahren).
* @nicht-modelliert 10000279/p23/abs5: ungültige Stimmzettel (Verfahren).
* @nicht-modelliert 10000279/p25/abs2: Verhältniswahl der Stadtsenatssitze nach der Wahlordnung (Zählverfahren).
* @nicht-modelliert 10000279/p25/abs3: Wahlvorschläge und Unterschriften (Verfahren).
* @nicht-modelliert 10000279/p25/abs4: Vorrang bei gleichem Anspruch nach Stimmen, dann Los (Verfahren).
* @nicht-modelliert 10000279/p25/abs5: Erklärung der Gewählten und Kundmachung (Verfahren).
* @nicht-modelliert 10000279/p25/abs6: Gelöbnis (Wortlaut ohne Zahl).
* @nicht-modelliert 10000279/p25/abs7: Ersatzwahl aus der Mitte des Gemeinderates und Fristen der Sitzung (Verfahren).
* @nicht-modelliert 10000279/p25/abs8/satz2: Nachwahl eines Ersatzmitgliedes in der nächsten Sitzung (Sitzung statt Frist).
-/

-- Modultabelle: §§ 19 Abs 1, 20 Abs 2, 21 Abs 1, 23 Abs 1, 25 Abs 1 und 8 K-KStR | `kstr_aufloesung_ja_mehr_als_halbe`, `kstr_stadtsenat_acht_ohne_anspruch`

namespace AustrianLawLean.KrntKStR.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Geltungsbeginn der Fassung des § 19 Abs 1 (RIS: `LKT40015012`). -/
def beginn19 : Datum := ⟨2020, 10, 8⟩

/-- Geltungsbeginn der Fassung des § 20 Abs 2 (RIS: `LKT40015013`). -/
def beginn20 : Datum := ⟨2020, 10, 8⟩

/-- Geltungsbeginn der Fassung des § 21 Abs 1 (RIS: `LKT40020475`). -/
def beginn21 : Datum := ⟨2025, 9, 1⟩

/-- Geltungsbeginn der Fassung des § 23 Abs 1 (RIS: `LKT40017219`). -/
def beginn23 : Datum := ⟨2023, 1, 1⟩

/-- Geltungsbeginn der Fassung des § 25 (RIS: `LKT40015017`). -/
def beginn25 : Datum := ⟨2020, 10, 8⟩

/-- Zahl der Mitglieder des Gemeinderates nach § 19 Abs 1 („besteht aus 45 Mitgliedern“).
    @key 10000279/p19/abs1 -/
def mitglieder : Nat := 45

/-- Zahl der Stadträte nach § 25 Abs 1: vier, und fünf, wenn der gewählte Bürgermeister keiner Gemeinderatspartei mit Anspruch
angehört. Die Tatsache ist Eingabe (keine Voreinstellung); gemeint ist der von den Gemeindebürgern gewählte Bürgermeister. -/
def stadtraete (buergermeisterOhneAnspruch : Bool) : Nat := if buergermeisterOhneAnspruch then 5 else 4

/-- Stadtsenat insgesamt nach § 25 Abs 1: Bürgermeister, zwei Vizebürgermeister (drei Mitglieder) und die Stadträte. Gilt für die
Fassung ab dem Geltungsbeginn; davor `none`.
    @key 10000279/p25/abs1 -/
def stadtsenatGroesse (stichtag : Datum) (buergermeisterOhneAnspruch : Bool) : Option Nat :=
  seit beginn25 stichtag (3 + stadtraete buergermeisterOhneAnspruch)

/-- Die Antwort nur, wenn sowohl der Stichtag als auch das auslösende Ereignis nicht vor dem Geltungsbeginn liegen: ein Ereignis
vor dem Geltungsbeginn unterliegt einer früheren Fassung, die hier nicht gelesen ist (`none`). -/
def seitEreignis {α : Type} (beginn stichtag ereignis : Datum) (x : α) : Option α :=
  if Datum.le beginn stichtag && Datum.le beginn ereignis then some x else none

/-- Zwei Drittel der anwesenden Mitglieder stimmen zu (§ 20 Abs 2, Lesart). Mehr Zustimmende als Anwesende oder mehr Anwesende als
Mitglieder sind unmögliche Eingaben: `offen`. Die Beschlussfähigkeit wird übergeben (`beschlussfaehig`, siehe `Sitzung`). -/
def zweiDrittelBeschluss (beschlussfaehig : Wertung) (zustimmend anwesend : Nat) : Wertung :=
  if mitglieder < anwesend then .offen
  else Wertung.und beschlussfaehig (pruefeZahl zustimmend anwesend (mindestensZweiDrittel zustimmend anwesend))

/-- Einberufung des neugewählten Gemeinderates „binnen vier Wochen nach der Wahl“ (§ 21 Abs 1 Satz 1): rechtzeitig bis zum
28. Tag nach der Wahl (Verschiebung des Fristendes nach `GemeindeOrdnung.Sitzungsfristen`). Ist ein Einspruch eingebracht oder die
Wahl nicht unangefochten (`wahlUnangefochten = false`, § 21 Abs 1 Satz 3 und 4), ist die Einberufung von der Entscheidung abhängig: `offen`.
Ein Einspruch und eine Nichtigerklärung sind hier nicht getrennt; bei einer für nichtig erklärten Wahl unterbleibt die Einberufung, was
das Modell ebenfalls nicht als Frist zählt.
    @key 10000279/p21/abs1/satz1
    @key 10000279/p21/abs1/satz3 -/
def einberufungNachWahl (stichtag wahl einberufung : Datum) (wahlUnangefochten : Bool) : Option Wertung :=
  if wahlUnangefochten then seitEreignis beginn21 stichtag wahl (binnenTagen wahl einberufung 28)
  else seitEreignis beginn21 stichtag wahl .offen

/-- Zusammentritt „innerhalb von sechs Wochen nach der Wahl“ (§ 21 Abs 1 Satz 2): erste Sitzung bis zum 42. Tag (ohne den Einspruchsfall; dort gilt `einberufungNachWahl`). Lesart: Der Satz
bindet die Einberufung so, dass der Gemeinderat innerhalb der sechs Wochen zusammentreten kann; die Funktion prüft den Sitzungstag.
    @key 10000279/p21/abs1/satz2 -/
def zusammentrittNachWahl (stichtag wahl sitzung : Datum) : Option Wertung :=
  seitEreignis beginn21 stichtag wahl (binnenTagen wahl sitzung 42)

/-- Nachwahl des Bürgermeisters durch den Gemeinderat „innerhalb von vier Wochen nach dem Enden des Amtes“ (§ 23 Abs 1): bis zum
28. Tag nach dem Ende des Amtes. Gilt nur im Fall des § 22 Abs 3 (`nachFuenftemJahr`: Amtsende nach Ablauf des fünften Jahres nach
der Gemeinderatswahl); im Fall des § 22 Abs 2 antwortet die Funktion `none`.
    @key 10000279/p23/abs1 -/
def nachwahlBuergermeister (stichtag endeAmt nachwahl : Datum) (nachFuenftemJahr : Bool) : Option Wertung :=
  if nachFuenftemJahr then seitEreignis beginn23 stichtag endeAmt (binnenTagen endeAmt nachwahl 28) else none

/-- Nachwahl von Vizebürgermeister und Stadtrat „binnen zwei Wochen“ (§ 25 Abs 8: bis zum 14. Tag nach dem Ende des Amtes).
    @key 10000279/p25/abs8/satz1 -/
def nachwahlStadtsenat (stichtag endeAmt nachwahl : Datum) : Option Wertung :=
  seitEreignis beginn25 stichtag endeAmt (binnenTagen endeAmt nachwahl 14)

/-- Auflösung des Gemeinderates vor Ablauf des Wahlabschnittes (§ 20 Abs 2, Lesart: zwei Drittel der anwesenden Mitglieder stimmen
zu). Ohne Beschlussfähigkeit (`beschlussfaehig`, siehe `Sitzung`) kommt die Auflösung nicht zustande.
    @key 10000279/p20/abs2 -/
def aufloesungW (beschlussfaehig : Wertung) (zustimmend anwesend : Nat) : Wertung :=
  zweiDrittelBeschluss beschlussfaehig zustimmend anwesend

/-- Auflösung mit Geltungsbeginn; davor `none`. -/
def aufloesung (stichtag : Datum) (beschlussfaehig : Wertung) (zustimmend anwesend : Nat) : Option Wertung :=
  seit beginn20 stichtag (aufloesungW beschlussfaehig zustimmend anwesend)

/-- Mehr Anwesende als Mitglieder sind unmöglich. -/
example : aufloesungW .ja 40 60 = .offen := by decide +kernel

/-- Die Auflösung nach § 20 Abs 2 braucht mehr als die Hälfte der Anwesenden: zwei Drittel sind mehr als die Hälfte. -/
theorem kstr_aufloesung_ja_mehr_als_halbe (z a : Nat) (h : aufloesungW .ja z a = .ja) : 2 * z > a ∧ 0 < a := by
  unfold aufloesungW zweiDrittelBeschluss pruefeZahl mindestensZweiDrittel at h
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
theorem kstr_stadtsenat_acht_ohne_anspruch : stadtsenatGroesse ⟨2026, 12, 31⟩ true = some 8 ∧
    stadtsenatGroesse ⟨2026, 12, 31⟩ false = some 7 := by decide +kernel

/-- Beispiel: Frist „binnen vier Wochen“ nach der Wahl am Montag, dem 4. Jänner 2027, bis Montag, dem 1. Februar 2027. -/
example : einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true = some .ja ∧
    einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ true = some .nein := by decide +kernel

/-- Beispiel: bei einem eingebrachten Einspruch ist die Einberufung offen, auch innerhalb der Frist. -/
example : einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 20⟩ false = some .offen := by decide +kernel

/-- Beispiel: vor dem 1. September 2025 (Geltungsbeginn der Fassung) gibt es keine Antwort; auch ein Ereignis vor dem Geltungsbeginn nicht. -/
example : einberufungNachWahl ⟨2026, 12, 31⟩ ⟨2025, 8, 31⟩ ⟨2025, 9, 28⟩ true = none := by decide +kernel

/-- Beispiel: Nachwahl binnen zwei Wochen (§ 25 Abs 8) nach dem Ende am Montag, dem 4. Jänner 2027: bis Montag, der 18. Jänner. -/
example : nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    nachwahlStadtsenat ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-- Beispiel: Endet die Frist am Sonntag, dem 3. Jänner 2027 (14 Tage nach dem Sonntag, dem 20. Dezember 2026), und ist die Nachwahl am
Montag, dem 4. Jänner, erst danach, antwortet das Modell `offen`: ob das Ende auf den Montag rückt, sagt der Text nicht. -/
example : nachwahlStadtsenat ⟨2026, 12, 20⟩ ⟨2026, 12, 20⟩ ⟨2027, 1, 4⟩ = some .offen := by decide +kernel

/-- Beispiel: Nachwahl des Bürgermeisters nach § 23 Abs 1 am Montag, dem 4. Jänner 2027 (Ende des Amtes), bis Montag, dem 1. Februar 2027;
im Fall des § 22 Abs 2 (vor dem fünften Jahr) antwortet die Funktion nicht. -/
example : nachwahlBuergermeister ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true = some .ja ∧
    nachwahlBuergermeister ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ true = some .nein ∧
    nachwahlBuergermeister ⟨2026, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ false = none := by decide +kernel

end AustrianLawLean.KrntKStR.Gemeinderat
