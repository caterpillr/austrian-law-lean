import AustrianLawLean.Heilvorkommen.Fristen

/-!
# Salzburger Heilvorkommen- und Kurortegesetz 1997 (Sbg. HKG): Nutzungsbewilligung, Nachweise, Fiktion, Fristen, Klimagutachten, Strafe

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `10001039`, Stand der Abfrage 29. Dezember 2026.
Dokumentnummern: § 6 `LSB40011362` (seit 28. Dezember 2009), § 9 `LSB40008456` (seit 1. Juni 2007), § 10 `LSB40004892`,
§ 12 `LSB40004894`, § 13 `LSB40004895`, § 26 `LSB40004899` (alle seit 1. Mai 2003), § 16 `LSB12012274`, § 33
`LSB12012291` (seit 31. Dezember 1997), § 35 `LSB40027940` (seit 9. Februar 2024), § 31 `LSB40008457` (seit 1. Juni 2007).

Zitate (wörtlich nach dem RIS-Text):
* **§ 6 Abs 3 Sbg. HKG:** „Die Nachweise dürfen nicht älter als ein Jahr sein.“
* **§ 6 Abs 4 Sbg. HKG:** „Die Nutzungsbewilligung im Sinn des Abs. 1 darf nur erteilt werden, wenn insbesondere a) die Anerkennung (§ 2) ausgesprochen worden ist;“ sowie b) hygienisch und technisch einwandfreie Fassung und Gewinnung, c) Mindestgehalt am Ort der Anwendung bei ortsgebundener Nutzung, d) Entzug von Inhaltsstoffen nur ohne Veränderung der maßgeblichen Merkmale.
* **§ 6 Abs 4a Sbg. HKG:** „Die Nutzungsbewilligung gilt als erteilt, wenn nicht binnen einer Entscheidungsfrist von drei Monaten der Bescheid erlassen wird.“
* **§ 16 Abs 1 Sbg. HKG:** „haben alle zehn Jahre ein Gutachten vorzulegen, aus dem ersichtlich ist, daß sich die klimatischen Faktoren (§ 14 Abs. 2 und 3) nicht wesentlich geändert haben.“
* **§ 31 Abs 1 Sbg. HKG:** „sind als Verwaltungsübertretungen mit Geld bis zu 7.300 € zu bestrafen.“
* **§ 9 Abs 1 und 2 Sbg. HKG:** „mindestens alle 20 Jahre eine Vollanalyse (Anhänge 3, 4 und 6) und mindestens alle fünf Jahre eine Kontrollanalyse“; Große Heilwasseranalyse, „wenn die Nächtigungsziffer in dem betreffenden Heilbad (Kurort) jährlich 100.000 erreicht oder überschreitet“ oder „500.000 Liter oder mehr jährlich abgefüllt werden“.
* **§ 10 Abs 1 und 2 Sbg. HKG:** Anzeige „binnen sechs Monaten nach Erhalt des Bescheides über die Anerkennung“; „gelten als anerkannt, wenn die Landesregierung nicht binnen sechs Monaten nach Einlangen der Anzeige ihre Anführung oder Anwendung untersagt.“
* **§ 12 Abs 4 Sbg. HKG:** „Die Wiederaufnahme der Ausübung der Vertriebsbewilligung ist der Landesregierung binnen drei Wochen anzuzeigen.“
* **§ 26 Abs 3 Sbg. HKG:** „ein geeigneter Stellvertreter binnen einer Frist von drei Monaten, gerechnet vom Tod des bisher Berechtigten, nicht bestellt“

Annahmen (Lesarten):
(1) § 6 Abs 3 nennt keinen Zeitpunkt für „nicht älter als ein Jahr“. Der Bezugstag ist daher eine Eingabe ohne Voreinstellung (wie im Oö. HKG).
(2) § 6 Abs 4 nennt die Voraussetzungen mit „insbesondere“. Eine nicht genannte Voraussetzung kann also hinzukommen. Fehlt eine genannte, darf die Bewilligung nicht erteilt werden; sind alle genannten erfüllt, folgt daraus nur, dass aus diesen Punkten kein Hindernis besteht.
(3) § 6 Abs 4a sagt, die Bewilligung „gilt als erteilt“, wenn der Bescheid nicht binnen drei Monaten erlassen wird; das Modell folgt diesem Wortlaut (`Stand.fiktion`). Ob die Fiktion auch eintritt, wenn eine Voraussetzung des Abs 4 fehlt, regelt der Text nicht; die Funktion fragt nicht danach.
(4) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls); die Entscheidungsfrist beginnt mit dem Eingang des Antrags (Annahme). Der Jahrestag zählt noch als aktuell (Grenze eingeschlossen; Lesart).
(5) § 16 Abs 1 nennt keinen Anfangszeitpunkt der Zehn-Jahres-Frist. Der Bezugstag ist eine Eingabe.
(6) Frist-, Nachweis- und Strafefunktionen geben für Sachverhalte vor den Fassungsdaten `none` aus; die übrigen Funktionen haben keinen Stichtag.
(7) Fristenden an freien Tagen und das Frühjahr 2020 behandelt `Heilvorkommen.Fristen`; die Entscheidungsfrist des § 6 Abs 4a kann sich im Frühjahr 2020 nach § 2 Abs 1 COVID-19-VwBG verlängert haben. Das Nachweisalter ist keine laufende Frist.
Fiktion und Unterlagen: § 10 Abs 1 verlangt zur Anzeige ein höchstens ein Jahr altes Gutachten, § 6 Abs 3 zum Nutzungsantrag Gutachten zu Abs 4 lit b und c. Ob eine Eingabe ohne diese Unterlagen die Frist auslöst, sagt das Gesetz nicht. Eine
Fiktion gibt das Modell daher nur, wenn die Vollständigkeit feststeht (Eingabe); sonst ist sie offen.

## Geltungsbeginn

§ 6 gilt in der Fassung seit 28. Dezember 2009, § 9 und § 31 seit 1. Juni 2007, § 10, § 12, § 13 und § 26 seit 1. Mai 2003, § 16 und § 33 seit 31. Dezember 1997. Frist-, Nachweis- und Strafefunktionen geben für ältere Sachverhalte `none` aus; die Zehn-Jahres-Frist des § 16 (`klimagutachtenFaellig`) rechnet nur ab der Eingabe.

**Altbestand (§ 33 Abs 1 und 2):** Am 1. Oktober 1960 anerkannte Vorkommen und Kurorte brauchen keine neue Anerkennung, Nutzung und Betriebe unter den dort genannten Bedingungen keine neue Bewilligung; ihre Zurücknahme ist eine Befugnis („kann“).

## Rechtsprechung

Im RIS nach der Norm und ersatzweise nach Stichwörtern abgefragt (VwGH, LVwG, VfGH; Stand 29. Dezember 2026): Die Treffer betreffen
§ 7 (VwGH 22. 1. 2002, 99/11/0294), § 19 (VwGH 16. 12. 2015, Ro 2014/04/0065), Fragen des Kurtaxenrechts oder das
Vorgängergesetz LGBl. Nr. 39/1960. Zu §§ 6, 9, 10, 12, 16, 26 und 31 wurde kein Rechtssatz gefunden; kein Satz dieses Moduls
stützt sich auf eine Entscheidung.

## Befunde

* **Ergeht drei Monate lang kein Bescheid, gilt die Nutzungsbewilligung nach dem Wortlaut als erteilt** (bei vollständigem Antrag; `fiktion_grenze_sbg`); wie das zu den Voraussetzungen des Abs 4 steht, sagt der Text nicht. Im Frühjahr 2020 ist der Ablauf offen (`fiktion_2020`).
* **Die Anerkennung ist nach § 6 Abs 4 notwendig: ohne sie darf nicht bewilligt werden** (die übrigen Punkte prüft die Funktion, eigens bewiesen ist nur die Anerkennung: `nutzung_ohne_anerkennung`, `nutzung_anerkennung_notwendig`). „Insbesondere“ lässt weitere Voraussetzungen offen.
* **Die Strafe für den Betrieb ohne Bewilligung ist bis 7.300 Euro, das Modell gibt für frühere Taten `none` aus** (`strafrahmen_vor_fassung_sbg`).

## Nicht modelliert

* § 1 bis § 5 (Anerkennung von Heilquelle, Peloid, sonstigem Vorkommen, Anhänge 1 bis 7): Analysen und Tatsachen, nicht modelliert.
* § 6 Abs 4 lit c und d: als Eingaben modelliert (Annahme 2); die Analysen des § 9 sind nicht modelliert.
* § 6 Abs 1, 2 und 5, § 11 (Vertrieb), § 12 Abs 1 bis 3 (Zurücknahme): Wertungen, Verbote und Verfahren ohne Frist.
* § 7 (Thermalwasserbezug in Bad Hofgastein und Bad Gastein), § 8 (Bezeichnung und Werbeverbote des Abs 3, nicht modelliert), § 9 Abs 3 und 4, § 10 Abs 3 (Zulassung, Werbung mit angezeigten Indikationen).
* § 13 außer Arzt- und Apotheken-Schwelle, § 14, § 15 (Kurorte, Klimanachweis, Bezeichnung): Wertungen (`Heilvorkommen.Fristen.arztGanzjaehrig`, `Heilvorkommen.Fristen.apothekeGenuegt`).
* § 16 außer der Zehn-Jahres-Frist: das Gutachten selbst ist Wertung.
* § 17 bis § 24 (Kurfonds, Kurkommission, Kurordnung, Schutz des Kurortes, Zurücknahme der Kurort-Anerkennung): Organisation und Wertungen.
* § 25, § 26 Abs 1 und 2, § 27 bis § 29 (Betriebsbewilligung, Anzeige des Übergangs, Kuranstaltsordnung, Aufsicht): Voraussetzungen als Wertungen. Die Sperre nach § 25 Abs 5 und die Fristen der Enteignung in § 30 (zwei Jahre nach Aufforderung, ein Jahr für den Gerichtsweg) sind nicht modelliert.
* § 31 Abs 1 Tatbestände (Verweise auf §§ 6 Abs 5, 8, 11, 15, 21, 23, 25, 26, 28) und Abs 2 (2.200 Euro für Verordnungen): nicht modelliert; Abs 3 (Verfall) ebenso.
* § 32 (Verweisungen auf Bundesrecht), § 33a (Umsetzungshinweis); § 33 Abs 3 (Indikationen, angezeigt 1960/61: abgelaufen); § 34 (Inkrafttreten; Abs 4 und 5: am 1. Mai 2003 anhängige Verfahren nach altem Recht, alte Bewilligungen bleiben). § 35 Abs 1 (Fiktion ab 28. Dezember 2009) ist modelliert.
Keine Rechtsauskunft. Siehe README.

## Stellen ohne Rechenregel

@nicht-modelliert 10001039/p10/abs3: Werbung mit angezeigten Indikationen: nicht gerechnet
@nicht-modelliert 10001039/p12/abs1: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10001039/p12/abs2: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10001039/p12/abs3: Voraussetzungen als Tatsachen und Gutachten, keine Rechenregel
@nicht-modelliert 10001039/p16/abs2: Gutachten anderer Kurorte: nicht gerechnet
@nicht-modelliert 10001039/p26/abs1: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 10001039/p26/abs2: Anzeige und Stellvertreter: Tatsachen
@nicht-modelliert 10001039/p31/abs2: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 10001039/p31/abs3: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 10001039/p31/abs4: Tatbestände und Verfall der Verwaltungsübertretung
@nicht-modelliert 10001039/p6/abs1: Antrag, Gutachten und Zuständigkeit
@nicht-modelliert 10001039/p6/abs2: Antrag, Gutachten und Zuständigkeit
@nicht-modelliert 10001039/p6/abs5: Antrag, Gutachten und Zuständigkeit
-/
-- Modultabelle: §§ 6, 9, 10, 12, 13, 16, 26, 31, 35 Sbg. HKG | `fiktion_2020`, `nutzung_anerkennung_notwendig`

namespace AustrianLawLean.SbgHKG.Heilvorkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Heilvorkommen.Fristen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2009, 12, 28⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2007, 6, 1⟩

/-- § 6 Abs 3 Sbg. HKG: Nachweise nicht älter als ein Jahr; der Bezugstag ist eine Eingabe (Annahme 1).
@key p6/abs3 -/
def nachweisAktuell (nachweis bezugstag : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis bezugstag then nichtAelterAlsMonate 12 nachweis bezugstag else none

/-- Grenze am Jahrestag mit dem Bezugstag als Eingabe. -/
theorem nachweisAktuell_grenze_sbg :
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by decide

/-- § 6 Abs 4 Sbg. HKG: „darf nur erteilt werden, wenn insbesondere“ a) bis d). Eine fehlende genannte Voraussetzung
verbietet die Erteilung; sind alle genannten erfüllt, folgt nur, dass aus diesen Punkten kein Hindernis besteht. -/
inductive NutzungAbs4 where
  | nichtErteilbar
  | keinHindernisAusAbs4
  deriving DecidableEq, Repr

/-- Die Punkte des § 6 Abs 4 lit a bis d. lit c gilt nur bei ortsgebundener Nutzung mit flüchtigen Inhaltsstoffen,
lit d nur, wenn ein Entzug erfolgt (Eingaben, Annahme 2).
@key p6/abs4 -/
def nutzungAbs4 (anerkannt hygiene ortsgebundenFluechtig mindestgehalt entzugErfolgt entzugOhneVeraenderung : Bool) : NutzungAbs4 :=
  if anerkannt && hygiene && (!ortsgebundenFluechtig || mindestgehalt) && (!entzugErfolgt || entzugOhneVeraenderung) then
    .keinHindernisAusAbs4
  else .nichtErteilbar

/-- Ohne Anerkennung (lit a) ist die Erteilung ausgeschlossen. -/
theorem nutzung_ohne_anerkennung : ∀ b c d e f : Bool, nutzungAbs4 false b c d e f = .nichtErteilbar := by decide

/-- Notwendige Bedingung: „keinHindernis“ nur, wenn die Anerkennung vorliegt. -/
theorem nutzung_anerkennung_notwendig :
    ∀ b c d e f g : Bool, nutzungAbs4 b c d e f g = .keinHindernisAusAbs4 → b = true := by decide

/-- Beispiel: alle Punkte erfüllt. -/
example : nutzungAbs4 true true true true true true = .keinHindernisAusAbs4 := by decide

/-- Beispiel: nicht ortsgebunden und ohne Entzug: lit c und d entfallen. -/
example : nutzungAbs4 true true false false false false = .keinHindernisAusAbs4 := by decide

/-- Beispiel: flüchtige Stoffe ohne Mindestgehalt am Ort: Ergebnis „nichtErteilbar“. -/
example : nutzungAbs4 true true true false false false = .nichtErteilbar := by decide

/-- Geltungsbeginn der Fiktion nach § 35 Abs 1 Sbg. HKG (LGBl Nr 20/2010): 28. Dezember 2009. Für frühere Anträge
läuft die Entscheidungsfrist ab diesem Tag. -/
def geltungsbeginnFiktion : Datum := ⟨2009, 12, 28⟩

/-- § 6 Abs 4a Sbg. HKG: Die Nutzungsbewilligung gilt als erteilt, wenn nicht binnen drei Monaten der Bescheid erlassen
wird. Bei Anträgen vor dem 28. Dezember 2009 läuft die Frist ab diesem Tag (§ 35 Abs 1). `Stand.erledigt` heißt: der
Bescheid erging rechtzeitig (mit welchem Inhalt, sagt das Ergebnis nicht). `bescheidAm` ist der Tag der Erlassung (Zustellung), nicht
das Bescheiddatum; die Regel des § 6 Abs 4a zur Zustellung im Ausland ist nicht modelliert.
@key p6/abs4a/satz1 -/
def fiktionStand (eingang : Datum) (bescheidAm : Option Datum) (pruefTag : Datum) (unterlagenVollstaendig : Wertung) :
    Option Stand :=
  let beginn := if Datum.le geltungsbeginnFiktion eingang then eingang else geltungsbeginnFiktion
  (fiktionsStand eingang (Datum.plusMonate beginn 3) (Datum.plusMonate GrundverkehrFrist.covidNeubeginn 3) bescheidAm
    pruefTag).map (nurVollstaendig unterlagenVollstaendig)

/-- Antrag am 31. März 2026: am 30. Juni läuft die Frist noch, ab 1. Juli gilt die Bewilligung als erteilt; ein Antrag
vom 1. Oktober 2009 läuft ab dem 28. Dezember 2009; das Ende ist Sonntag, 28. März 2010, am Montag ist es offen. -/
theorem fiktion_grenze_sbg :
    fiktionStand ⟨2026, 3, 31⟩ none ⟨2026, 6, 30⟩ .ja = some .nochOffen ∧
    fiktionStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .ja = some .fiktion ∧
    fiktionStand ⟨2009, 10, 1⟩ none ⟨2010, 3, 29⟩ .ja = some .fraglich ∧
    fiktionStand ⟨2009, 10, 1⟩ none ⟨2010, 3, 30⟩ .ja = some .fiktion ∧
    fiktionStand ⟨2009, 10, 1⟩ (some ⟨2009, 11, 16⟩) ⟨2010, 6, 1⟩ .ja = some .erledigt := by decide +kernel

/-- Antrag am 15. Jänner 2020: Ende März bis in den Sommer 2020 ist offen, ob die Fiktion eingetreten ist. -/
theorem fiktion_2020 :
    fiktionStand ⟨2020, 1, 15⟩ none ⟨2020, 4, 16⟩ .ja = some .fraglich ∧
    fiktionStand ⟨2020, 1, 15⟩ none ⟨2020, 5, 28⟩ .ja = some .fraglich := by decide +kernel

/-- § 16 Abs 1 Sbg. HKG: Art des Kurorts. -/
inductive Kurortart where
  | heilklimatisch
  | luftkurort
  | sonstiger
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Sbg. HKG: Heilklimatische Kurorte und Luftkurorte haben alle zehn Jahre ein Gutachten vorzulegen.
`none` für andere Kurorte: Diese Bestimmung sagt zu ihnen nichts. -/
def klimagutachtenPflicht : Kurortart → Option Bool
  | .heilklimatisch => some true
  | .luftkurort => some true
  | .sonstiger => none

/-- § 16 Abs 1 Sbg. HKG: Gutachten alle zehn Jahre; der Bezugstag ist eine Eingabe (Annahme 5).
@key p16/abs1 -/
def klimagutachtenFaellig (bezugstag : Datum) : Datum := Datum.plusJahre bezugstag 10

/-- Schaltjahr: vom 29. Februar 2016 sind zehn Jahre später der 28. Februar 2026 (Klemmregel). -/
theorem klimagutachten_schaltjahr : klimagutachtenFaellig ⟨2016, 2, 29⟩ = ⟨2026, 2, 28⟩ := by decide

/-- § 10 Abs 1 und 4 Sbg. HKG: Ist die Anzeige der Indikationen am Tag `anzeige` rechtzeitig (binnen sechs Monaten)?
`fristbeginn` ist der Erhalt des Anerkennungsbescheides, für neue Indikationen aus Forschung der Tag ihres
Bekanntwerdens (Abs 4).
@key p10/abs1/satz1, p10/abs4 -/
def indikationenAnzeigeRechtzeitig (fristbeginn anzeige : Datum) : Option Wertung :=
  if Datum.le ⟨2003, 5, 1⟩ fristbeginn then monatsfrist fristbeginn 6 anzeige else none

/-- § 10 Abs 1 Sbg. HKG: Das Gutachten zur Anzeige „nicht älter als ein Jahr“.
@key p10/abs1/satz2 -/
def indikationsgutachtenAktuell (gutachten anzeige : Datum) : Option Bool :=
  if Datum.le ⟨2003, 5, 1⟩ anzeige then nichtAelterAlsMonate 12 gutachten anzeige else none

/-- § 10 Abs 2 Sbg. HKG: Die Indikationen gelten als anerkannt, wenn die Landesregierung nicht binnen sechs Monaten nach
Einlangen der Anzeige untersagt.
@key p10/abs2 -/
def indikationsStand (einlangen : Datum) (untersagungAm : Option Datum) (pruefTag : Datum)
    (unterlagenVollstaendig : Wertung) : Option Stand :=
  if Datum.le ⟨2003, 5, 1⟩ einlangen then (monatsFiktion einlangen 6 untersagungAm pruefTag).map (nurVollstaendig unterlagenVollstaendig) else none

/-- § 12 Abs 4 Sbg. HKG: Ist die Wiederaufnahme der Vertriebsbewilligung rechtzeitig angezeigt (binnen drei Wochen)?
@key p12/abs4 -/
def wiederaufnahmeAnzeigeRechtzeitig (wiederaufnahme anzeige : Datum) : Option Wertung :=
  if Datum.le ⟨2003, 5, 1⟩ wiederaufnahme then wochenfrist wiederaufnahme 3 anzeige else none

/-- § 26 Abs 3 Sbg. HKG: Ist der Stellvertreter rechtzeitig bestellt (binnen drei Monaten ab dem Tod)?
@key p26/abs3 -/
def stellvertreterRechtzeitig (tod bestellung : Datum) : Option Wertung :=
  if Datum.le ⟨2003, 5, 1⟩ tod then monatsfrist tod 3 bestellung else none

/-- Beispiele zu §§ 10, 12 und 26: letzter Tag und der Tag danach. -/
example : indikationenAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    indikationenAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein ∧
    indikationsgutachtenAktuell ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some true ∧
    indikationsgutachtenAktuell ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some false ∧
    indikationsStand ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ .ja = some .fiktion ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ = some .ja ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 24⟩ = some .nein ∧
    stellvertreterRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

/-- § 31 Abs 1 Sbg. HKG: Geld bis zu 7.300 Euro (in Cent) für Taten ab dem 1. Juni 2007; davor `none`.
@key p31/abs1 -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 730000 else none

/-- Vor dem 1. Juni 2007 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung_sbg : strafrahmen ⟨2007, 5, 31⟩ = none := by decide

/-- Beispiel: Tat am 1. Juni 2007. -/
example : strafrahmen ⟨2007, 6, 1⟩ = some 730000 := by decide

/-- Ohne feststehende Vollständigkeit keine Fiktion (§§ 6 Abs 3 und 10 Abs 1: Gutachten zu Antrag und Anzeige). -/
example : fiktionStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .nein = some .fraglich ∧
    indikationsStand ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ .offen = some .fraglich := by decide +kernel

/-- Geltungsbeginn: am Tag davor keine Antwort, ab dem ersten Tag eine; dazu letzter Tag und Tag danach der einzelnen Fristen. -/
theorem geltung_und_fristen_sbg :
    nachweisAktuell ⟨2009, 6, 1⟩ ⟨2009, 12, 27⟩ = none ∧ nachweisAktuell ⟨2009, 6, 1⟩ ⟨2009, 12, 28⟩ = some true ∧
    strafrahmen ⟨2007, 6, 1⟩ = some 730000 ∧
    indikationsgutachtenAktuell ⟨2003, 1, 1⟩ ⟨2003, 4, 30⟩ = none ∧ indikationsgutachtenAktuell ⟨2003, 1, 1⟩ ⟨2003, 5, 1⟩ = some true ∧
    indikationsgutachtenAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧ indikationsgutachtenAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false ∧
    indikationsStand ⟨2003, 4, 30⟩ none ⟨2004, 1, 1⟩ .ja = none ∧ indikationsStand ⟨2003, 5, 1⟩ none ⟨2004, 1, 1⟩ .ja = some .fiktion ∧
    indikationenAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some .ja ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 2⟩ = some .ja ∧
    wiederaufnahmeAnzeigeRechtzeitig ⟨2027, 1, 12⟩ ⟨2027, 2, 3⟩ = some .nein := by decide +kernel

end AustrianLawLean.SbgHKG.Heilvorkommen
