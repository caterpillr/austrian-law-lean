import AustrianLawLean.VersVG.Versicherungsschein

/-!
# Rücktritt von Versicherungsverträgen aus den Jahren 1995 bis 2018 (§§ 5b, 5c VersVG in den alten Fassungen)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 5b: 1995 (`NOR12037659`), 1997 (`NOR12039290`), 2005 (`NOR40058544`), Juli 2012 (`NOR40138450`), 2016 (`NOR40168841`), Oktober 2018 (`NOR40200783`). § 5c: Juli 2012 (`NOR40138476`), 2016 (`NOR40168842`), Oktober 2018 (`NOR40200784`).

Wer seinen Vertrag vor 2019 geschlossen hat, für den gilt noch das alte Recht (§ 191c Abs 22). Es kennt zwei Wege:

* **§ 5b, Rücktritt mit Grund:** Man hat etwas Wichtiges nicht rechtzeitig bekommen, etwa die Bedingungen oder eine Kopie des Antrags. Zwei Wochen Zeit.
* **§ 5c alt, Rücktritt ohne Grund:** nur für Verbraucher und Verträge ab Juli 2012. 14 Tage Zeit.
* **Die Frist beginnt erst, wenn alles da ist,** auch eine richtige Belehrung über den Rücktritt. Darum kann der Rücktritt noch viele Jahre später möglich sein.
* **Bei kurzen Verträgen unter sechs Monaten** gibt es beide Rechte nicht.

Verträge ab 2019: `VersVG.Beendigung`. Den Rücktritt von Lebensversicherungen nach § 165a behandelt dieses Modul nicht.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 5b, 5c (Justiz), dazu Suche in den Entscheidungstexten.

* **OGH 7 Ob 194/20k** (`ECLI:AT:OGH0002:2021:E131119`): Nennt der Antrag nur den Paragrafen und eine Internetseite, ist das keine Belehrung. Die Belehrung nach § 165a »ersetzt nicht jene über das Rücktrittsrecht nach § 5b VersVG (aF)«.
* **OGH 7 Ob 147/20y** (`ECLI:AT:OGH0002:2021:E130476`): Reicht der eigene Makler den Antrag ein, fehlt es an der persönlichen Abgabe beim Versicherer; die fehlende Kopie ist dann kein Grund. Auch die Bedingungen konnte der Versicherer nicht vorher geben; er hatte sie »mit der Polizze übermittelt«.
* **OGH RS0112251** (`ECLI:AT:OGH0002:1999:RS0112251`): Der Versicherer muss »überhaupt die Möglichkeit« gehabt haben, die Bedingungen vor dem Antrag zu geben.
* **OGH RS0121521** (`ECLI:AT:OGH0002:2006:RS0121521`): Dass alles rechtzeitig übergeben wurde, muss der Versicherer beweisen.
* **OGH RS0117648** (`ECLI:AT:OGH0002:2003:RS0117648`): Der Vertrag gilt auch ohne Übergabe der Bedingungen; die Übergabe »ist aber nicht Gültigkeitsvoraussetzung«.
* **OGH 7 Ob 83/26w** (`ECLI:AT:OGH0002:2026:0070OB00083.26W.0917.000`, zum neuen § 5c, mit Blick auf die alte Rechtslage): Polizze und Belehrung müssen nicht in einer Urkunde stehen, und die Belehrung kann nachgeholt werden.

**Materialien:** 1553 BlgNR XVIII. GP zu § 5b: Die Unterlagen müssen nicht gleichzeitig kommen.

## Befunde

* **Ohne Belehrung kein Ende** (`versvg_alt_ruecktritt_5b`): Ein Vertrag von 2008 kann 2026 noch rückabgewickelt werden, wenn ein Grund da ist, nie richtig belehrt wurde und der Vertrag auf mindestens sechs Monate lief.
* **Polizze und Belehrung setzen eine zweite Frist in Gang** (`versvg_alt_ruecktritt_5b`): Nach einem Monat ist Schluss, auch wenn die Bedingungen noch fehlen.
* **Von 2012 bis 2018 galten beide Rechte nebeneinander** (`versvg_alt_beide_wege`): Verbraucher brauchten keinen Grund, Unternehmer schon.
* **Verträge von 1995 und 1996:** Fehlende Mitteilungen nach dem Versicherungsaufsichtsgesetz waren damals noch kein Grund (`versvg_alt_grund`).

## Auslegung

* **„binnen zweier Wochen“** und „binnen 14 Tagen“ sind gleich lang. Es genügt, die Erklärung am letzten Tag abzuschicken; ein Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 ABGB). § 5c alt sagt zum Abschicken nichts; das Modell nimmt es auch dort an, weil § 5b und § 5c neu es so regeln.
* **§ 5b Abs 5:** Der Rücktritt brauchte bis Juni 2012 eine Unterschrift, danach nur Text. Kommt zu einem alten Vertrag nach Juni 2012 eine E-Mail, ist es `offen` (§ 1b Abs 2, siehe `VersVG.Versicherungsschein`).
* **Vertrag vom 1. Juli 2012 selbst:** Ob § 5c alt schon galt, ist `offen` („nach diesem Zeitpunkt“, § 191c Abs 11).

## Zeitlicher Bereich

§ 5b gilt für Verträge vom 1. Jänner 1995 bis zum 31. Dezember 2018, wenn auch der Antrag nach 1994 gestellt wurde (§ 191b Abs 2 Z 7). § 5c alt gilt für Verträge nach dem 1. Juli 2012 bis zum 31. Dezember 2018. Außerhalb gibt es kein Ergebnis.

## Nicht modelliert

* Die Funktionen betreffen aufgehobene Fassungen; die geltenden §§ 5b und 5c stehen in `VersVG.Versicherungsschein` und `VersVG.Beendigung`.
* Was nach dem Rücktritt zurückzuzahlen ist (§ 176), und die Prämie für vorläufige Deckung (Tag für Tag, wie in `VersVG.Abschluss`).
* Welche Mitteilungen das Versicherungsaufsichtsgesetz und die Gewerbeordnung im Einzelnen verlangten.
* Schadenersatz, wenn der Versicherer schlecht informiert hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5b, 5c VersVG in den Fassungen 1995 bis 2018 (Rücktritt mit und ohne Grund, Beginn der Frist, Erlöschen), OGH 7 Ob 194/20k, 7 Ob 147/20y | `versvg_alt_belehrung`, `versvg_alt_grund`, `versvg_alt_ruecktritt_5b`, `versvg_alt_ruecktritt_5c`, `versvg_alt_beide_wege`

namespace AustrianLawLean.VersVG.RuecktrittAlt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe)
open AustrianLawLean.VersVG.Versicherungsschein (formGenuegt)

/-! ## Belehrung und Grund -/

/-- Was der Versicherer über den Rücktritt mitgeteilt hat. -/
inductive Belehrung where
  /-- Inhaltlich über dieses Rücktrittsrecht. -/
  | inhaltlich
  /-- Nur der Paragraf und wo man ihn nachlesen kann. -/
  | nurFundstelle
  /-- Nur über ein anderes Rücktrittsrecht, etwa § 165a. -/
  | anderesRecht
  /-- Nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- **OGH 7 Ob 194/20k:** Zählt das als Belehrung? -/
def zaehlt (b : Belehrung) : Bool := b = .inhaltlich

/-- Was dem Kunden gefehlt hat. -/
structure Mangel where
  /-- Er hat den Antrag persönlich beim Versicherer oder dessen Agenten abgegeben und keine Kopie bekommen. -/
  kopie : Bool
  /-- Er hatte die Bedingungen samt Regeln zur Prämie nicht vor dem Antrag. -/
  bedingungen : Bool
  /-- Der Versicherer hatte gar keine Möglichkeit, sie vorher zu geben, etwa weil der Makler des Kunden den Antrag schickte. -/
  unmoeglich : Bool
  /-- Die Bedingungen kamen später, zusammen mit der Polizze. -/
  mitPolizze : Bool
  /-- Vorgeschriebene Mitteilungen nach dem Versicherungsaufsichtsgesetz oder der Gewerbeordnung fehlten. -/
  mitteilungen : Bool
  deriving DecidableEq, Repr

/-- **§ 5b Abs 2 alt mit OGH 7 Ob 147/20y:** Gibt es einen Grund für den Rücktritt? Konnte der Versicherer die Bedingungen nicht vorher geben, entfällt dieser Grund, wenn sie mit der Polizze kamen; kamen sie auch dann nicht, ist es `offen`. Außerhalb der Jahre 1995 bis 2018: kein Ergebnis. -/
def grund (vertrag : Datum) (m : Mangel) : Option Wertung :=
  if Datum.lt vertrag ⟨1995, 1, 1⟩ || Datum.lt ⟨2018, 12, 31⟩ vertrag then none
  else some (if m.kopie || (m.bedingungen && !m.unmoeglich) || (m.mitteilungen && Datum.le ⟨1997, 1, 1⟩ vertrag) then .ja
    else if m.bedingungen && !m.mitPolizze then .offen
    else .nein)

/-! ## Fristen -/

/-- Wann der Kunde was bekommen hat und wann er zurückgetreten ist. -/
structure Ablauf where
  /-- Tag des Antrags. -/
  antrag : Datum
  /-- Tag, an dem der Vertrag geschlossen wurde. -/
  vertrag : Datum
  /-- Laufzeit unter sechs Monaten. -/
  kurz : Bool
  /-- Tag, an dem alles da war: Polizze, Bedingungen, vorgeschriebene Mitteilungen und Belehrung. `none`: Etwas fehlt noch. -/
  allesDa : Option Datum
  /-- Tag, an dem Polizze und Belehrung da waren. `none`: Eines davon fehlt noch. -/
  polizzeUndBelehrung : Option Datum
  /-- Tag, an dem er den Rücktritt abgeschickt hat. -/
  abgesendet : Datum
  /-- In welcher Form. -/
  form : Abgabe
  deriving DecidableEq, Repr

/-- **§ 5b Abs 4, 5 alt, § 5c Abs 2, 3 alt:** Wurde der Rücktritt rechtzeitig abgeschickt? 14 Tage, sobald alles da ist; spätestens einen Monat nach Polizze und Belehrung ist Schluss. -/
def rechtzeitig (a : Ablauf) (k : Fristkalender) : Wertung :=
  let frist := (a.allesDa.map fun d => inFrist k ((14).repeat Datum.folgetag d) a.abgesendet).getD .ja
  let monat := (a.polizzeUndBelehrung.map fun d => inFrist k (d.plusMonate 1) a.abgesendet).getD .ja
  frist.und monat

/-- Ergebnis. -/
inductive Ergebnis where
  /-- Der Rücktritt gilt. -/
  | wirksam
  /-- Zu spät. -/
  | zuSpaet
  /-- Rechtzeitig, aber nicht in der nötigen Form. -/
  | falscheForm
  /-- Dieses Rücktrittsrecht gibt es hier nicht. -/
  | keinRecht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Frist und Form zusammen. -/
def fristUndForm (a : Ablauf) (k : Fristkalender) : Ergebnis :=
  match rechtzeitig a k, formGenuegt a.vertrag ⟨a.abgesendet, a.form⟩ with
  | .nein, _ => .zuSpaet
  | _, .nein => .falscheForm
  | .ja, .ja => .wirksam
  | _, _ => .offen

/-- **§ 5b Abs 2 bis 6 alt:** Rücktritt, weil etwas gefehlt hat. Antrag vor 1995 oder Vertrag nach 2018: kein Ergebnis. -/
def ruecktritt5b (a : Ablauf) (m : Mangel) (k : Fristkalender := argKalender) : Option Ergebnis :=
  if Datum.lt a.antrag ⟨1995, 1, 1⟩ then none
  else (grund a.vertrag m).map fun g =>
    if a.kurz || g = .nein then .keinRecht
    else if g = .offen && fristUndForm a k = .wirksam then .offen
    else fristUndForm a k

/-- **§ 5c alt:** Rücktritt ohne Grund, nur für Verbraucher. Vertrag vor Juli 2012 oder nach 2018: kein Ergebnis. -/
def ruecktritt5c (a : Ablauf) (verbraucher : Bool) (k : Fristkalender := argKalender) : Option Ergebnis :=
  if Datum.lt a.vertrag ⟨2012, 7, 1⟩ || Datum.lt ⟨2018, 12, 31⟩ a.vertrag then none
  else some (if a.kurz || !verbraucher then .keinRecht
    else if a.vertrag = ⟨2012, 7, 1⟩ then .offen
    else fristUndForm a k)

/-! ## Sätze -/

/-- **Ein Verweis auf den Paragrafen ist keine Belehrung.** -/
theorem versvg_alt_belehrung :
    zaehlt .inhaltlich = true ∧ zaehlt .nurFundstelle = false ∧ zaehlt .anderesRecht = false ∧ zaehlt .keine = false := by decide

/-- **Drei Gründe, seit 1997.** Konnte der Versicherer die Bedingungen nicht vorher geben und kamen sie mit der Polizze, zählt dieser Grund nicht; kamen sie nie, ist es offen. In den Jahren 1995 und 1996 waren fehlende Mitteilungen noch kein Grund. -/
theorem versvg_alt_grund :
    grund ⟨2010, 3, 1⟩ ⟨true, false, false, false, false⟩ = some .ja ∧ grund ⟨2010, 3, 1⟩ ⟨false, true, false, false, false⟩ = some .ja ∧
    grund ⟨2010, 3, 1⟩ ⟨false, true, true, true, false⟩ = some .nein ∧ grund ⟨2010, 3, 1⟩ ⟨false, false, false, false, true⟩ = some .ja ∧
    grund ⟨2010, 3, 1⟩ ⟨false, false, false, false, false⟩ = some .nein ∧
    grund ⟨2010, 3, 1⟩ ⟨false, true, true, false, false⟩ = some .offen ∧ grund ⟨2010, 3, 1⟩ ⟨false, true, true, false, true⟩ = some .ja ∧
    grund ⟨2010, 3, 1⟩ ⟨false, true, false, true, false⟩ = some .ja ∧
    grund ⟨1997, 1, 1⟩ ⟨false, false, false, false, true⟩ = some .ja ∧ grund ⟨1996, 12, 31⟩ ⟨false, false, false, false, true⟩ = some .nein ∧
    grund ⟨1995, 1, 1⟩ ⟨false, true, false, false, false⟩ = some .ja ∧ grund ⟨1994, 12, 31⟩ ⟨false, true, false, false, false⟩ = none ∧
    grund ⟨2018, 12, 31⟩ ⟨true, false, false, false, false⟩ = some .ja ∧ grund ⟨2019, 1, 1⟩ ⟨true, false, false, false, false⟩ = none := by
  decide

/-- **Wer nie richtig belehrt wurde, kann noch nach 18 Jahren zurücktreten,** wenn ihm etwas gefehlt hat. Ist alles da, bleiben 14 Tage; sind nur Polizze und Belehrung da, ein Monat. Bei Verträgen vor Juli 2012 braucht es eine Unterschrift. -/
theorem versvg_alt_ruecktritt_5b :
    let a : Ablauf := ⟨⟨2008, 2, 1⟩, ⟨2008, 3, 3⟩, false, none, none, ⟨2026, 11, 2⟩, .unterschrieben⟩
    let m : Mangel := ⟨false, true, false, false, false⟩
    ruecktritt5b a m = some .wirksam ∧
    ruecktritt5b a ⟨false, false, false, false, false⟩ = some .keinRecht ∧
    ruecktritt5b { a with kurz := true } m = some .keinRecht ∧
    ruecktritt5b a ⟨false, true, true, true, false⟩ = some .keinRecht ∧ ruecktritt5b a ⟨false, true, true, false, false⟩ = some .offen ∧
    ruecktritt5b { a with polizzeUndBelehrung := some ⟨2026, 9, 30⟩ } ⟨false, true, true, false, false⟩ = some .zuSpaet ∧
    ruecktritt5b { a with kurz := true } ⟨false, true, true, false, false⟩ = some .keinRecht ∧
    ruecktritt5b { a with form := .text true } m = some .offen ∧
    ruecktritt5b { a with form := .text true, abgesendet := ⟨2010, 1, 4⟩ } m = some .falscheForm ∧
    ruecktritt5b { a with allesDa := some ⟨2026, 10, 19⟩ } m = some .wirksam ∧
    ruecktritt5b { a with allesDa := some ⟨2026, 10, 16⟩ } m = some .zuSpaet ∧
    ruecktritt5b { a with polizzeUndBelehrung := some ⟨2026, 10, 2⟩ } m = some .wirksam ∧
    ruecktritt5b { a with polizzeUndBelehrung := some ⟨2026, 9, 30⟩ } m = some .zuSpaet ∧
    ruecktritt5b ⟨⟨1994, 12, 31⟩, ⟨1995, 1, 5⟩, false, none, none, ⟨1995, 2, 1⟩, .unterschrieben⟩ m = none ∧
    ruecktritt5b ⟨⟨1995, 1, 1⟩, ⟨1995, 1, 5⟩, false, some ⟨1995, 1, 20⟩, none, ⟨1995, 2, 3⟩, .unterschrieben⟩ m = some .wirksam ∧
    ruecktritt5b ⟨⟨1995, 1, 1⟩, ⟨1995, 1, 5⟩, false, some ⟨1995, 1, 20⟩, none, ⟨1995, 2, 8⟩, .unterschrieben⟩ m = some .zuSpaet := by
  decide +kernel

/-- **Verbraucher brauchten von Juli 2012 bis 2018 keinen Grund,** und eine E-Mail genügte. -/
theorem versvg_alt_ruecktritt_5c :
    let a : Ablauf := ⟨⟨2016, 5, 2⟩, ⟨2016, 5, 9⟩, false, some ⟨2016, 5, 10⟩, some ⟨2016, 5, 10⟩, ⟨2016, 5, 24⟩, .text true⟩
    ruecktritt5c a true = some .wirksam ∧ ruecktritt5c a false = some .keinRecht ∧
    ruecktritt5c { a with abgesendet := ⟨2016, 5, 25⟩ } true = some .zuSpaet ∧
    ruecktritt5c { a with kurz := true } true = some .keinRecht ∧
    ruecktritt5c { a with form := .muendlich } true = some .falscheForm ∧
    ruecktritt5c { a with vertrag := ⟨2012, 7, 2⟩ } true = some .wirksam ∧
    ruecktritt5c { a with vertrag := ⟨2012, 7, 1⟩ } true = some .offen ∧
    ruecktritt5c { a with vertrag := ⟨2012, 7, 1⟩, form := .unterschrieben } true = some .offen ∧
    ruecktritt5c { a with vertrag := ⟨2012, 6, 30⟩ } true = none ∧
    ruecktritt5c { a with vertrag := ⟨2018, 12, 31⟩ } true = some .wirksam ∧
    ruecktritt5c { a with vertrag := ⟨2019, 1, 1⟩ } true = none := by
  decide +kernel

/-- **Beide Rechte nebeneinander:** Hat ein Verbraucher alles rechtzeitig bekommen, hilft ihm nur § 5c. Hat ein Unternehmer die Bedingungen nicht bekommen, hilft ihm nur § 5b. -/
theorem versvg_alt_beide_wege :
    let a : Ablauf := ⟨⟨2016, 5, 2⟩, ⟨2016, 5, 9⟩, false, some ⟨2016, 5, 10⟩, some ⟨2016, 5, 10⟩, ⟨2016, 5, 24⟩, .text true⟩
    ruecktritt5b a ⟨false, false, false, false, false⟩ = some .keinRecht ∧ ruecktritt5c a true = some .wirksam ∧
    ruecktritt5b a ⟨false, true, false, false, false⟩ = some .wirksam ∧ ruecktritt5c a false = some .keinRecht := by
  decide +kernel

end AustrianLawLean.VersVG.RuecktrittAlt
