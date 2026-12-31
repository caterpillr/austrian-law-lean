import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Straßengesetz 1999: Umgebungslärm an Straßen (§ 4 Z 12 und 15, §§ 19 bis 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791, Abruf am 31. Dezember 2026. Dokumentnummern:
§ 4 `LNO40082840`, § 19 `LNO40007549`, § 20 `LNO40007550`, § 21 `LNO40007551`, § 22 `LNO40007552` (die §§ 19 bis 22 seit
1. 1. 2015, Erfassungsstichtag des RIS).

Zitate:
* **§ 4 Z 12:** Hauptverkehrsstraße ist „eine öffentliche Straße oder bestimmte Abschnitte einer solchen Straße mit einem
  Verkehrsaufkommen von über drei Millionen Kraftfahrzeugen pro Jahr“.
* **§ 4 Z 15:** Ballungsraum ist „ein tatsächlich zusammenhängendes, sich gegebenenfalls auch über mehrere Gemeinden erstreckendes
  bestimmtes Gebiet mit städtischem Charakter und einer durchschnittlichen Bevölkerungsdichte von 1.000 oder mehr Einwohnern pro
  Quadratkilometer des Gemeindegebiets oder Gemeindegebietsteiles und einer insgesamt jedenfalls 100.000 Einwohner übersteigenden
  Einwohnerzahl.“
* **§ 19 Abs 1:** „Ballungsräume mit mehr als 250.000 Einwohnern und sämtliche Hauptverkehrsstraßen mit einem Verkehrsaufkommen von
  über sechs Millionen Kraftfahrzeugen pro Jahr festzustellen.“ „Diese Feststellung ist bis 31. Mai 2010 und danach jeweils alle
  fünf Jahre zu aktualisieren.“
* **§ 19 Abs 2:** „Diese Feststellung ist bis 31. Mai 2013 und danach jeweils alle fünf Jahre zu aktualisieren.“
* **§ 20 Abs 1:** „Diese strategischen Lärmkarten sind bis 31. Mai 2012 und danach alle fünf Jahre jeweils bis zum 31. Mai zu
  überprüfen und erforderlichenfalls zu überarbeiten.“
* **§ 20 Abs 2:** „Die Landesregierung hat bis spätestens 31. Mai 2012 eine strategische Lärmkarte für“ Hauptverkehrsstraßen und
  alle Straßen in Ballungsräumen „auszuarbeiten.“
* **§ 21 Abs 2:** „Die Landesregierung hat bis spätestens 31. Mai 2013 für“ … „Aktionspläne auszuarbeiten.“
* **§ 22 Abs 1:** Entwürfe, Lärmkarten und Zusammenfassung sind „während der Amtsstunden beim Amt der Landesregierung mindestens
  sechs Wochen zur öffentlichen Einsicht aufzulegen und im Internet zu veröffentlichen.“
* **§ 22 Abs 2:** Umweltanwaltschaft und betroffene Gemeinden „sind vor der Erlassung von Aktionsplänen innerhalb einer Frist von
  4 Wochen zu hören.“
* **§ 22 Abs 3:** „Während der Auflegungsfrist kann jedermann bei der Landesregierung schriftlich zu den Entwürfen der Aktionspläne
  Stellung nehmen.“

**§ 19 Abs 3, zweite Stufe:** Die Mitteilung der Feststellungen nach Abs 1 und 2 knüpft an die „in Abs. 1 genannten Terminen“, also
an 2010, 2015, 2020, …, während die Feststellung der zweiten Stufe nach Abs 2 erst bis 2013 + 5n fällig ist. Welcher dieser Termine
zu welcher Feststellung der zweiten Stufe gehört, sagt der Text nicht. `meldungBis` gibt für diese Feststellung daher keinen Tag an:
Ein gewählter Termin könnte vor der Feststellung liegen. Die §§ 20 Abs 5 und 21 Abs 5 nennen dagegen „Abs. 1 und 2“; ob § 19 Abs 3
im Landesgesetzblatt anders lautet, wurde nicht geprüft.
Die Überprüfung der Aktionspläne ‚im Fall von bedeutsamen Entwicklungen‘ (§ 21) ist nicht modelliert. Dass die vier Wochen des
§ 22 Abs 2 ab der Übermittlung laufen und eine längere Frist genügt, ist eine Lesart.

## Geltungsbeginn

Die §§ 19 bis 22 gelten in dieser Fassung seit 1. 1. 2015; die Termine davor (2010, 2012, 2013) nennt der Text selbst. Die Termine sind
die des Landesgesetzes. Ob Unionsrecht andere Termine setzt, prüft das Modell nicht. Die Schwellen des § 4 Z 12 und 15 sind seit
1. 1. 2015 dieselben (`LNO40007529`, `LNO40014563`, `LNO40082840`); vor diesem Tag sagen die Funktionen mit Stichtag nichts.

Die Meldefrist nach den §§ 19 Abs 3, 20 Abs 5 und 21 Abs 5 lief 2020 nur vom 31. 5. bis 30. 6. und damit nach der COVID-19-Aussetzung.
Für Auflegungen, die den 22. 3. bis 30. 4. 2020 berühren, sagt `stellungnahmeZuBeruecksichtigen` statt `nein` nur `offen`.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH und LVwG, Normen „LStG NÖ 1999 §20“ und „§21“): zwei bzw. ein Treffer beim VwGH (2005/05/0311 zum
anhängigen Verfahren, 2003/05/0037 zum Gemeingebrauch), keiner zum Umgebungslärm; beim LVwG keine. „§19“ und „§22“: bei beiden
Gerichten keine.

## Befunde

* **Die Grenzen sind echte Grenzen (`noe_hauptverkehrsstrasse_grenze`, `noe_ballungsraum_grenzen`):** Genau drei Millionen
  Fahrzeuge im Jahr sind noch keine Hauptverkehrsstraße, genau 100 000 Einwohner noch kein Ballungsraum; eine Dichte von genau 1 000
  je Quadratkilometer genügt.
* **Die erste Stufe steckt in der zweiten (`noe_erste_in_zweiter`):** Was §§ 20 Abs 1 und 21 Abs 1 erfassen, erfassen auch die
  Abs 2.
* **Aktionspläne** (§ 21 Abs 4): „Durch Abs. 1 und 2 werden keine subjektiv-öffentlichen Rechte begründet.“ Das Modell
  rechnet dazu nichts.

## Nicht modelliert

* @nicht-modelliert 20000791/p19/abs1/satz2: Mitwirkung der Gemeinden auf Verlangen.
* @nicht-modelliert 20000791/p19/abs2/satz2: Mitwirkung der Gemeinden auf Verlangen.
* @nicht-modelliert 20000791/p20/abs3: Anforderungen nach der Verordnung.
* @nicht-modelliert 20000791/p20/abs4: Datenerhebung durch die Gemeinden auf Verlangen.
* @nicht-modelliert 20000791/p21/abs3: Anforderungen nach der Verordnung.
* @nicht-modelliert 20000791/p21/abs4: Aktionspläne begründen keine subjektiv-öffentlichen Rechte (ohne Eingaben).
* @nicht-modelliert 20000791/p22/abs2/satz1: Übermittlung an Umweltanwaltschaft und Gemeinden, ohne eigene Rechtsfolge; die
  Anhörungsfrist ist gerechnet (`anhoerungsfristGenug`).
* @nicht-modelliert 20000791/p22/abs4: sinngemäße Auflegung der fertigen Karten und Pläne.
* §§ 23 und 24 (Umweltprüfung, Verordnungsermächtigung) und die Verordnung dazu (Lärmindizes, Schwellenwerte).
* Ob ein Gebiet zusammenhängend ist und städtischen Charakter hat: Eingabe `zusammenhaengendStaedtisch`.
-/

-- Modultabelle: §§ 4 Z 12 und 15, 19 bis 22 NÖ StraßenG 1999 (Hauptverkehrsstraße, Ballungsraum, Lärmkarten, Aktionspläne, Auflegung) | `noe_hauptverkehrsstrasse_grenze`, `noe_ballungsraum_grenzen`, `noe_erste_in_zweiter`

namespace AustrianLawLean.NOeStrG.Laerm

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Vor diesem Tag sagt das Modul nichts (Erfassungsstichtag des RIS). -/
def geltungAb : Datum := ⟨2015, 1, 1⟩

/-! ## Begriffe (§ 4 Z 12 und 15) -/

/-- § 4 Z 12: Eine öffentliche Straße mit über drei Millionen Kraftfahrzeugen im Jahr.

    @key 20000791/p4 -/
def hauptverkehrsstrasse (stichtag : Datum) (oeffentlich : Bool) (kfzProJahr : Nat) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some (oeffentlich && decide (3000000 < kfzProJahr))

/-- § 4 Z 15: Ballungsraum: zusammenhängend städtisch, 1 000 oder mehr Einwohner je km², insgesamt über 100 000.

    @key 20000791/p4 -/
def ballungsraum (stichtag : Datum) (zusammenhaengendStaedtisch : Wertung) (einwohnerJeKm2 einwohner : Nat) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (und zusammenhaengendStaedtisch (ofBool (decide (1000 ≤ einwohnerJeKm2) && decide (100000 < einwohner))))

/-! ## Wofür die erste Stufe gilt (§§ 19 Abs 1, 20 Abs 1, 21 Abs 1) -/

/-- Eine Straße: ihr jährliches Verkehrsaufkommen und, liegt sie in einem Ballungsraum, dessen Einwohnerzahl. -/
structure Strasse where
  kfzProJahr : Nat
  ballungsraumEinwohner : Option Nat

/-- §§ 20 Abs 1 und 21 Abs 1: Die erste Stufe erfasst Hauptverkehrsstraßen über sechs Millionen und alle Straßen in Ballungsräumen
    über 250 000 Einwohnern.

    @key 20000791/p20/abs1
    @key 20000791/p21/abs1
    @key 20000791/p19/abs1/satz1 -/
def ersteStufe (s : Strasse) : Bool :=
  decide (6000000 < s.kfzProJahr) || s.ballungsraumEinwohner.any (fun e => decide (250000 < e))

/-- §§ 20 Abs 2 und 21 Abs 2: Die zweite Stufe erfasst jede Hauptverkehrsstraße (über drei Millionen) und alle Straßen in
    Ballungsräumen. Die Eingabe `ballungsraumEinwohner` setzt voraus, dass es ein Ballungsraum ist.

    @key 20000791/p20/abs2
    @key 20000791/p21/abs2
    @key 20000791/p19/abs2/satz1 -/
def zweiteStufe (s : Strasse) : Bool :=
  decide (3000000 < s.kfzProJahr) || s.ballungsraumEinwohner.isSome

/-! ## Termine -/

/-- Was bis wann zu tun ist. -/
inductive Aufgabe where
  | feststellungStufe1
  | feststellungStufe2
  | laermkarte
  | aktionsplan
  deriving DecidableEq, Repr

/-- Das erste Jahr, in dem der 31. Mai als Termin steht. -/
def ersterTermin : Aufgabe → Nat
  | .feststellungStufe1 => 2010
  | .feststellungStufe2 => 2013
  | .laermkarte => 2012
  | .aktionsplan => 2013

/-- §§ 19 bis 21: Der `n`-te im Text genannte Termin (ab 0; bei § 19 ein Termin zur Aktualisierung), danach alle fünf Jahre, jeweils der 31. Mai.

    @key 20000791/p19/abs1/satz3
    @key 20000791/p19/abs2/satz3 -/
def termin (a : Aufgabe) (n : Nat) : Datum :=
  ⟨ersterTermin a + 5 * n, 5, 31⟩

/-- §§ 19 Abs 3, 20 Abs 5, 21 Abs 5: An die Europäische Kommission binnen einem Monat nach dem Termin. Für die Feststellung der
    zweiten Stufe nennt § 19 Abs 3 nur die Termine des Abs 1; welcher davon gemeint ist, sagt der Text nicht (`none`).

    @key 20000791/p19/abs3
    @key 20000791/p20/abs5
    Das Ende ist der rechnerische Tag oder, nach der Regel `r` verschoben, der nächste Werktag (der Text sagt dazu nichts).

    @key 20000791/p21/abs5 -/
def meldungBis (r : Regel) (k : Fristkalender) (a : Aufgabe) (n : Nat) : Option Ende :=
  if a = .feststellungStufe2 then none
  else
    let roh := (Datum.plusMonate (termin a n) 1).toTag
    some (Ende.aus roh (r.ende k roh).spaet)

/-! ## Auflegung und Stellungnahme (§ 22) -/

/-- § 22 Abs 1: War die Auflegung lang genug? Erster und letzter Tag. Ab 42 Tagen Abstand ja; bei 41 (genau sechs Wochen, wenn man den
    ersten Tag mitzählt) offen (Lesart); darunter nein.

    @key 20000791/p22/abs1/satz1 -/
def auflegungAusreichend (beginn ende : Datum) : Option Wertung :=
  if Datum.lt beginn geltungAb || Datum.lt ende geltungAb then none
  else some (if beginn.toTag + 42 ≤ ende.toTag then ja
    else if beginn.toTag + 41 = ende.toTag then Wertung.offen
    else nein)

/-- § 22 Abs 1 Satz 2 bis 4: Die Auflegung ist im Amtsblatt kundzumachen; die Kundmachung nennt Ort, Zeitraum, Amtsstunden,
    Fundstelle im Internet und den Hinweis auf die Stellungnahme.

    @key 20000791/p22/abs1/satz2-4 -/
def kundmachungVollstaendig (amtsblatt ort zeitraum amtsstunden internet hinweisStellungnahme : Bool) : Bool :=
  amtsblatt && ort && zeitraum && amtsstunden && internet && hinweisStellungnahme

/-- § 22 Abs 2 Satz 2: Umweltanwaltschaft und Gemeinden sind innerhalb einer Frist von vier Wochen zu hören: Die gesetzte Frist läuft
    mindestens 28 Tage ab der Übermittlung.

    @key 20000791/p22/abs2/satz2 -/
def anhoerungsfristGenug (uebermittelt fristEnde : Datum) : Option Bool :=
  if Datum.lt uebermittelt geltungAb || Datum.lt fristEnde geltungAb then none
  else some (decide (uebermittelt.toTag + 28 ≤ fristEnde.toTag))

/-- Berührt der Zeitraum die Fristaussetzung vom 22. 3. bis 30. 4. 2020? -/
def covidBeruehrt (beginn ende : Datum) : Bool :=
  !Datum.lt ende ⟨2020, 3, 22⟩ && !Datum.lt ⟨2020, 4, 30⟩ beginn

/-- § 22 Abs 3: Ist eine schriftliche Stellungnahme in Erwägung zu ziehen? Ja, wenn sie innerhalb der Auflegungsfrist einlangt; nach
    deren Ende nein; davor sagt der Text nichts (`offen`). Endet die Frist an einem freien Tag, ist bis zum nächsten Werktag nach der
    Regel `r` offen (§ 22 sagt nichts zur Verschiebung). Berührt die Auflegung den 22. 3. bis 30. 4. 2020, wird aus `nein` `offen`
    (ob die Fristaussetzung nach den COVID-19-Gesetzen für diese Frist galt, ist hier nicht geklärt).

    @key 20000791/p22/abs3 -/
def stellungnahmeZuBeruecksichtigen (r : Regel) (k : Fristkalender) (beginn ende einlangen : Datum) : Option Wertung :=
  if Datum.lt beginn geltungAb || Datum.lt ende geltungAb then none
  else some (if Datum.lt einlangen beginn then Wertung.offen
    else if einlangen.toTag ≤ ende.toTag then ja
    else if (r.ende k ende.toTag).spaet < einlangen.toTag && !covidBeruehrt beginn ende then nein
    else Wertung.offen)

/-! ## Sätze -/

/-- **Über drei Millionen:** genau drei Millionen genügen nicht. -/
theorem noe_hauptverkehrsstrasse_grenze :
    hauptverkehrsstrasse ⟨2026, 1, 1⟩ true 3000000 = some false ∧ hauptverkehrsstrasse ⟨2026, 1, 1⟩ true 3000001 = some true ∧
      hauptverkehrsstrasse ⟨2026, 1, 1⟩ false 9000000 = some false ∧ hauptverkehrsstrasse ⟨2014, 12, 31⟩ true 9000000 = none := by
  decide

/-- **Dichte ab 1 000, Einwohnerzahl über 100 000.** -/
theorem noe_ballungsraum_grenzen :
    ballungsraum ⟨2026, 1, 1⟩ ja 1000 100001 = some ja ∧ ballungsraum ⟨2026, 1, 1⟩ ja 999 100001 = some nein ∧
      ballungsraum ⟨2026, 1, 1⟩ ja 1000 100000 = some nein ∧ ballungsraum ⟨2014, 12, 31⟩ ja 1000 100001 = none := by
  decide

example : ballungsraum ⟨2026, 1, 1⟩ Wertung.offen 2000 200000 = some Wertung.offen
    ∧ ballungsraum ⟨2026, 1, 1⟩ Wertung.offen 2000 50000 = some nein := by decide

/-- Die erste Stufe ist in der zweiten enthalten. -/
theorem noe_erste_in_zweiter (s : Strasse) (h : ersteStufe s = true) : zweiteStufe s = true := by
  rcases s with ⟨k, b⟩
  cases b with
  | none =>
    simp [ersteStufe, zweiteStufe] at h ⊢
    omega
  | some e => simp [zweiteStufe]

example : ersteStufe ⟨6000000, none⟩ = false ∧ ersteStufe ⟨6000001, none⟩ = true := by decide
example : ersteStufe ⟨0, some 250000⟩ = false ∧ ersteStufe ⟨0, some 250001⟩ = true := by decide
example : zweiteStufe ⟨3000000, none⟩ = false ∧ zweiteStufe ⟨3000001, none⟩ = true ∧ zweiteStufe ⟨0, some 150000⟩ = true := by decide

/-- Alle fünf Jahre, jeweils der 31. Mai. -/
theorem noe_termine_alle_fuenf_jahre (a : Aufgabe) (n : Nat) :
    (termin a (n + 1)).jahr = (termin a n).jahr + 5 ∧ (termin a n).monat = 5 ∧ (termin a n).tag = 31 := by
  refine ⟨?_, rfl, rfl⟩
  simp [termin]
  omega

example : termin .laermkarte 3 = ⟨2027, 5, 31⟩ ∧ termin .aktionsplan 3 = ⟨2028, 5, 31⟩
    ∧ termin .feststellungStufe1 3 = ⟨2025, 5, 31⟩ := by decide
/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

-- 30. 6. 2012 ist ein Samstag: rechtzeitig bis Freitag, 29. 6., sicher; am Montag, 2. 7., offen.
example : (meldungBis .avg33 beispielKalender .laermkarte 0).map (·.rechtzeitig (⟨2012, 6, 29⟩ : Datum).toTag) = some ja := by decide
example : (meldungBis .avg33 beispielKalender .laermkarte 0).map (·.rechtzeitig (⟨2012, 7, 2⟩ : Datum).toTag) = some Wertung.offen := by decide
example : (meldungBis .avg33 beispielKalender .laermkarte 0).map (·.rechtzeitig (⟨2012, 7, 3⟩ : Datum).toTag) = some nein := by decide

/-- **Zweite Stufe ohne Meldetermin:** Für die Feststellung nach Abs 2 nennt das Gesetz keinen bestimmten Abs-1-Termin. -/
theorem noe_meldung_stufe2_offen (r : Regel) (k : Fristkalender) (n : Nat) :
    meldungBis r k .feststellungStufe2 n = none := rfl

-- Erste Stufe: Meldung bis 30. 6. 2025 (Termin 31. 5. 2025).
example : (meldungBis .avg33 beispielKalender .feststellungStufe1 3).map (·.rechtzeitig (⟨2025, 6, 30⟩ : Datum).toTag) = some ja
    ∧ (meldungBis .avg33 beispielKalender .aktionsplan 0).map (·.rechtzeitig (⟨2013, 6, 28⟩ : Datum).toTag) = some ja := by decide

example : auflegungAusreichend ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some ja
    ∧ auflegungAusreichend ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = some Wertung.offen
    ∧ auflegungAusreichend ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ = some nein ∧ auflegungAusreichend ⟨2014, 3, 1⟩ ⟨2014, 5, 1⟩ = none := by decide
example : kundmachungVollstaendig true true true true true true = true
    ∧ kundmachungVollstaendig true true true true true false = false
    ∧ kundmachungVollstaendig false true true true true true = false := by
  decide
example : anhoerungsfristGenug ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true ∧ anhoerungsfristGenug ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = some false
    ∧ anhoerungsfristGenug ⟨2014, 3, 1⟩ ⟨2014, 5, 1⟩ = none := by decide
example : stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ = some ja
    ∧ stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 13⟩ = some nein
    ∧ stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ ⟨2027, 2, 28⟩ = some Wertung.offen := by decide
-- Ende am Samstag, 17. 4. 2027: Eingang am Montag, 19. 4., offen; am Dienstag nicht mehr.
example : stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 4, 17⟩ ⟨2027, 4, 19⟩ = some Wertung.offen
    ∧ stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 4, 17⟩ ⟨2027, 4, 20⟩ = some nein := by decide
-- Auflegung im Frühjahr 2020: verspätet ist nicht sicher.
example : stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2020, 3, 1⟩ ⟨2020, 4, 14⟩ ⟨2020, 5, 4⟩ = some Wertung.offen
    ∧ stellungnahmeZuBeruecksichtigen .avg33 beispielKalender ⟨2020, 5, 4⟩ ⟨2020, 6, 16⟩ ⟨2020, 6, 18⟩ = some nein := by decide

end AustrianLawLean.NOeStrG.Laerm
