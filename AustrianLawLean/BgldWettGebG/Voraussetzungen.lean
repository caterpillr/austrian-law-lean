import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Wettgesetz von 1919, Bewilligung, Strafen, Aufbewahrung, Anzeigerlohn (§§ 1, 2, 2h, 13a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000338 (Gebühren von Totalisateur- und Buchmacherwetten sowie
Maßnahmen zur Unterdrückung des Winkelwettwesens), geltende Fassung am 29. Dezember 2026.
§ 1 (`LBG40022528`), § 2 (`LBG40019410`), § 2h (`LBG40023158`), § 13a (`LBG40005338`); in Kraft seit 26. Mai 2020 (§ 1),
26. Juli 2017 (§ 2), 19. Dezember 2020 (§ 2h) und 4. Mai 1920 (§ 13a).

Zitate:
* **§ 1 Abs 2**: „Zur gewerbemäßigen Vermittlung von Wetten der im ersten Absatze bezeichneten Art dürfen nur die im Anschlusse an sportliche Veranstaltungen bestehenden besonderen Unternehmungen (Totalisateur) zugelassen werden.“
* **§ 2 Abs 1**: „wird mit Arrest von drei Tagen bis zu sechs Monaten bestraft. Mit der Freiheitsstrafe kann Geldstrafe bis zu 2 180 Euro verbunden werden.“
* **§ 2 Abs 4**: „Mit der Bestrafung nach dem ersten und zweiten Absatze ist der Verfall der bei Ergreifung auf frischer Tat vorgefundenen, zur strafbaren Handlung verwendeten Betriebsmittel, Wetteinsätze und Gewinste des Übertreters zu verbinden.“
* **§ 2h Abs 1**: „Äußert sich die Geldwäschemeldestelle des Bundes bis zum Ende des folgenden Arbeitstages nicht, so darf die Transaktion fortgesetzt werden.“
* **§ 2h Abs 6 Z 2**: „die Transaktionsbelege und -aufzeichnungen, die für die Ermittlung von Transaktionen erforderlich sind, für die Dauer von fünf Jahren nach Beendigung der Geschäftsbeziehung mit dem Wettkunden oder nach einer gelegentlichen Transaktion.“
* **§ 13a**: „dass die Belohnung der Anzeiger 20 Prozent der über das Maß der ordentlichen Gebühr eingeschlossenen Beträge (Gebührenerhöhung, Geldstrafe, Ordnungsstrafe) ausmacht.“

## Geltungsbeginn

Jede Funktion nimmt den maßgeblichen Tag und gibt vor dem Beginn der jeweiligen Fassung `none`.

## Lesarten

* **Arrest.** § 2 Abs 1 nennt drei Tage bis sechs Monate. § 12 Abs 1 VStG (Gesetzesnummer 10005770,
  Fassung am 30. Dezember 2026) lässt aber keine längere als sechs Wochen zu, mehr als zwei Wochen nur wegen besonderer
  Erschwerungsgründe; § 11 VStG verlangt, dass der Arrest notwendig ist; § 20 VStG erlaubt, die Mindeststrafe bis zur
  Hälfte zu unterschreiten (zwei Tage, `offen` ohne diese Voraussetzung nie `ja`). Art 3 Abs 2 des BVG über den
  Schutz der persönlichen Freiheit (`NOR12012286`) erlaubt Verwaltungsbehörden ebenfalls nur bis zu sechs Wochen, einer
  unabhängigen Behörde bis zu drei Monaten.
* **§ 2a Abs 4 neben § 2h Abs 1.** § 2a Abs 4 verlangt bei begründetem Verdacht, bis zur Entscheidung der
  Geldwäschemeldestelle jede weitere Abwicklung zu unterlassen; § 2h Abs 1 erlaubt die Fortsetzung nach dem Schweigen.
  `fortsetzen` gibt nach dem Schweigen nur dann `ja`, wenn ein begründeter Verdacht nach § 2a Abs 4 ausscheidet; sonst
  `offen`. Die Ausnahme des § 2a Abs 4 (Aufschub erschwert die Ermittlung) ist nicht modelliert.
* **Mitwirken im Betriebsraum.** § 2 Abs 1 bedroht auch das Mitwirken an Wetten ohne Bewilligung mit Arrest, Abs 3 Z 1 das
  Mitwirken bei Wetten im Betriebsraum eines anderen mit derselben Strafe wie Abs 2 (Geldstrafe). Ob dort Abs 3 Z 1 vorgeht
  (kein Arrest) oder auch Abs 1 gilt, sagt der Text nicht: `arrestDroht` ist für `.mitwirkenImRaum` `offen`.
* **Verfall bei Abs 3.** Abs 4 verbindet den Verfall mit der Bestrafung nach Abs 1 und 2. Abs 3 lautet „Derselben Strafe unterliegt“;
  ob damit auch der Verfall gemeint ist, ist `offen`.
* **Folgender Arbeitstag.** Der Tag wird als Eingabe übergeben (Samstag, Sonntag und Feiertage zählen nicht dazu).
* **Belohnung.** Das Gesetz sagt nichts zum Runden; ergibt ein Fünftel keine ganzen Cent, ist der Betrag `none`.

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (29. Dezember 2026, VwGH, LVwG, VfGH) fand keinen Rechtssatz. Eine Wortsuche ‚Winkelwettwesen‘ (30. Dezember 2026) ergab beim VwGH keinen
Treffer und beim LVwG eine Entscheidung: VGW-002/069/7083/2016 (23. Mai 2017, ECLI:AT:LVWGWI:2017:VGW.002.069.7083.2016). Sie erging in Wien zum Gesetz von 1919 in der
dort geltenden Fassung, nicht zur burgenländischen (**Analogie**). Sie hat selbst keinen Verfall ausgesprochen: Sie behob ein
zweites Straferkenntnis in derselben Sache (samt dessen Verfallsausspruch nach § 2 Abs 4 in Verbindung mit § 17 Abs 1 VStG),
weil darüber schon rechtskräftig entschieden war. Nach ihren Feststellungen blieb der im ersten Straferkenntnis
ausgesprochene Verfall durch das Erkenntnis VGW-002/069/4286/2016 vom 7. März 2017 (nicht gelesen) aufrecht.

## Befunde

* Sicher mit Arrest bedroht ist nach dem Modell nur das Wetten ohne Bewilligung (Abs 1); beim Mitwirken im Betriebsraum eines
  anderen ist es offen, beim Erlauben und Dulden droht nur Geldstrafe (`kein_arrest_fuer_dulden`).

## Nicht modelliert

* § 1 Abs 3 und 4a (Vertrauenswürdigkeit und Entzug): Wertung der Behörde, keine Rechnung. § 1 Abs 4 und 5.
* § 2 Abs 5 und 6 (Behörde, Ersatzarrest); Verjährung nach § 31 VStG.
* § 2h Abs 1a bis 5 und 7 bis 11 (Meldepflichten, Gruppe, Schulung), § 2h Abs 1 Satz 1 bis 3; §§ 2a bis 2g.
* § 2h Abs 6 Schlussteil (Verweis auf § 21 Abs 2, 4, 5 und 6 FM-GwG, nicht gelesen).
* § 11 (Strafen für Verstöße gegen §§ 2a bis 9, darunter § 2h): in `BgldWettGebG.Strafen`.
* Die übrigen Gebühren: in `BgldWettGebG.Gebuehren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 2h, 13a Bgld. Wettgesetz 1919 (Strafen, Verfall, Aufbewahrung, Belohnung) | `vermittlung_nur_totalisateur`, `kein_arrest_fuer_dulden`

namespace AustrianLawLean.BgldWettGebG.Voraussetzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tätigkeit nach § 1 Abs 1 (Wetten aus Anlass sportlicher Veranstaltungen). -/
inductive Geschaeft where
  | vermitteln
  | abschliessen
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und 2: Kommt für die Tätigkeit eine Bewilligung überhaupt in Betracht? Das Vermitteln darf nur dem
    Totalisateur erlaubt werden. `ja` heißt nur: § 1 Abs 2 steht nicht entgegen.
    @key 20000338/p1/abs2 -/
def bewilligungMoeglich (stichtag : Datum) (g : Geschaeft) (totalisator : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 5, 26⟩ then none
  else some (match g with | .vermitteln => totalisator | .abschliessen => true)

/-- Wer handelt, nach § 2 Abs 1 bis 3. -/
inductive Tat where
  /-- Abs 1: ohne Bewilligung (oder über sie hinaus) abschließen, vermitteln oder dabei mitwirken. -/
  | wetten
  /-- Abs 2: in einem eigenen Betriebsraum erlauben. -/
  | erlauben
  /-- Abs 3 Z 1: mitwirken bei den Wetten in einem solchen Betriebsraum. -/
  | mitwirkenImRaum
  /-- Abs 3 Z 2: im Betriebsraum dulden. -/
  | dulden
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 2. -/
def strafenAb : Datum := ⟨2017, 7, 26⟩

/-- § 2 Abs 1 bis 3: Droht Arrest? Beim Mitwirken im Betriebsraum eines anderen `offen` (Abs 1 oder nur Abs 3 Z 1).
    @key 20000338/p2/abs1 -/
def arrestDroht (stichtag : Datum) (t : Tat) : Option Wertung :=
  if Datum.lt stichtag strafenAb then none
  else some (match t with | .wetten => .ja | .mitwirkenImRaum => .offen | .erlauben | .dulden => .nein)

/-- § 2 Abs 1 bis 3: Höchstbetrag der Geldstrafe in Euro. Bei Abs 1 neben dem Arrest, oder allein, wenn nach § 11 VStG
    kein Arrest verhängt werden darf (§ 12 Abs 2 VStG).
    @key 20000338/p2/abs2 @key 20000338/p2/abs3 -/
def geldstrafeHoechstbetrag (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag strafenAb then none else some 2180

/-- § 2 Abs 1 mit §§ 11, 12 Abs 1 und 20 VStG: Ist Arrest von `tage` Tagen zulässig? `notwendig` (§ 11 VStG),
    `erschwert` (besondere Erschwerungsgründe), `gemildert` (§ 20 VStG).
    @key 20000338/p2/abs1 -/
def arrestZulaessig (stichtag : Datum) (t : Tat) (tage : Nat) (notwendig erschwert gemildert : Wertung) : Option Wertung :=
  if Datum.lt stichtag strafenAb then none
  else (arrestDroht stichtag t).map fun droht => Wertung.und droht (
    if tage < 2 ∨ 42 < tage then .nein
    else if tage < 3 then Wertung.und notwendig gemildert
    else if tage ≤ 14 then notwendig
    else Wertung.und notwendig erschwert)

/-- § 2 Abs 4: Ist mit der Bestrafung der Verfall einer Sache zu verbinden? Sie muss bei Ergreifung auf frischer Tat
    vorgefunden, zur Tat verwendet und eine Sache des Übertreters sein.
    @key 20000338/p2/abs4 -/
def verfall (stichtag : Datum) (t : Tat) (aufFrischerTatVorgefunden verwendet desUebertreters : Bool) : Option Wertung :=
  if Datum.lt stichtag strafenAb then none
  else if !(aufFrischerTatVorgefunden && verwendet && desUebertreters) then some .nein
  else some (match t with | .wetten | .erlauben => .ja | .mitwirkenImRaum | .dulden => .offen)

/-- § 2h Abs 1: Darf die Transaktion nach dem Schweigen der Geldwäschemeldestelle am Tag `tag` fortgesetzt werden?
    `folgenderArbeitstag`: der auf den Tag des Verlangens folgende Arbeitstag. `begruendeterVerdacht`: § 2a Abs 4; nur bei `nein`
    gibt die Funktion `ja`.
    @key 20000338/p2h/abs1/satz4 @key 20000338/p2h/abs1/satz5 -/
def fortsetzen (folgenderArbeitstag stichtag : Datum) (geaeussert angeordnetUnterbleiben : Bool)
    (begruendeterVerdacht : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2020, 12, 19⟩ then none
  else if angeordnetUnterbleiben then some .nein
  else if geaeussert then some .offen
  else if Datum.le stichtag folgenderArbeitstag then some .nein
  else some (if begruendeterVerdacht = .nein then .ja else .offen)

/-- § 2h Abs 6 Z 1 und 2: Läuft am Tag `tag` die Aufbewahrungsfrist von fünf Jahren noch? `ende`: Beendigung der
    Geschäftsbeziehung oder Tag der gelegentlichen Transaktion. `false` sagt nur, dass diese Frist vorbei ist.
    @key 20000338/p2h/abs6/satz1 @key 20000338/p2h/abs6/z1 @key 20000338/p2h/abs6/z2 -/
def aufzubewahren (ende stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 12, 19⟩ then none else some (Datum.le stichtag (ende.plusJahre 5))

/-- § 13a: Belohnung des Anzeigers in Cent, 20 Prozent der über die ordentliche Gebühr eingegangenen Beträge.
    @key 20000338/p13a -/
def belohnung (stichtag : Datum) (ueberOrdentlicheGebuehrCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨1920, 5, 4⟩ then none
  else if ueberOrdentlicheGebuehrCent % 5 = 0 then some (ueberOrdentlicheGebuehrCent / 5) else none

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000338/p1/abs1: Grundregel der Bewilligungspflicht; das Modul prüft nur, ob eine Bewilligung in Betracht kommt (Abs 2).
@nicht-modelliert 20000338/p1/abs3: Vertrauenswürdigkeit ist eine Wertung; die Benennung als Buchmacher hat keine Rechtsfolge.
@nicht-modelliert 20000338/p1/abs4: Bedingungen und Einschränkungen stehen im Ermessen der Landesregierung.
@nicht-modelliert 20000338/p1/abs4a: Entziehung bei Wegfall einer Voraussetzung; nicht Teil dieses Pakets.
@nicht-modelliert 20000338/p1/abs5: Abzüge und Leistungen beim Totalisateur werden von der Behörde festgesetzt.
@nicht-modelliert 20000338/p2/abs5: Zuständigkeit der Behörde.
@nicht-modelliert 20000338/p2/abs6: Bemessung der Ersatzarreststrafe; Ermessen nach dem VStG, nicht Teil dieses Pakets.
@nicht-modelliert 20000338/p2h/abs1/satz1-3: Meldung, Unterlassen bei Verdacht und Zweifelsregel; die Funktion `fortsetzen` setzt erst beim Verlangen um eine Entscheidung an.
@nicht-modelliert 20000338/p2h/abs1/satz6: Verweis auf § 16 Abs 4 FM-GwG.
@nicht-modelliert 20000338/p2h/abs1a: Weiterleitung an die Meldestelle eines anderen Mitgliedstaats; Organisationspflicht.
@nicht-modelliert 20000338/p2h/abs2: Auskunftspflichten ohne Frist oder Betrag.
@nicht-modelliert 20000338/p2h/abs3: Befugnis der Meldestelle zur Anordnung; eine Anordnung ist die Eingabe `angeordnetUnterbleiben`.
@nicht-modelliert 20000338/p2h/abs4: Schutz meldender Personen; Organisationspflicht.
@nicht-modelliert 20000338/p2h/abs5: Verschwiegenheit; Verhaltenspflicht.
@nicht-modelliert 20000338/p2h/abs6/s1: Verweis auf § 21 Abs 2, 4, 5 und 6 FM-GwG; diese Absätze sind nicht gelesen.
@nicht-modelliert 20000338/p2h/abs7: Gruppenweite Strategien; Organisationspflicht.
@nicht-modelliert 20000338/p2h/abs8: Schulung der Beschäftigten; Organisationspflicht.
@nicht-modelliert 20000338/p2h/abs9: Bestellung eines Mitglieds des Leitungsorgans, soweit angemessen.
@nicht-modelliert 20000338/p2h/abs10: Internes Meldeverfahren; Organisationspflicht.
@nicht-modelliert 20000338/p2h/abs11: Kein Rückgriff auf Dritte; Verbot ohne Rechnung.
-/

/-! ## Sätze und Beispiele -/

/-- Vermitteln kann nur dem Totalisateur bewilligt werden. -/
theorem vermittlung_nur_totalisateur (tag : Datum) (h : Datum.lt tag ⟨2020, 5, 26⟩ = false) :
    bewilligungMoeglich tag .vermitteln false = some false := by
  simp [bewilligungMoeglich, h]

example : bewilligungMoeglich ⟨2026, 1, 1⟩ .vermitteln false = some false ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ .vermitteln true = some true ∧
    bewilligungMoeglich ⟨2026, 1, 1⟩ .abschliessen false = some true ∧
    bewilligungMoeglich ⟨2020, 5, 25⟩ .vermitteln false = none := by decide

/-- Sicher mit Arrest bedroht ist nur das Wetten ohne Bewilligung; beim Erlauben und Dulden droht keiner. -/
theorem kein_arrest_fuer_dulden (tag : Datum) (h : Datum.lt tag strafenAb = false) :
    (∀ t, arrestDroht tag t = some .ja → t = .wetten) ∧
    arrestDroht tag .erlauben = some .nein ∧ arrestDroht tag .dulden = some .nein := by
  refine ⟨?_, by simp [arrestDroht, h], by simp [arrestDroht, h]⟩
  intro t ht
  cases t <;> simp [arrestDroht, h] at ht ⊢

example : arrestDroht ⟨2026, 1, 1⟩ .wetten = some .ja ∧ arrestDroht ⟨2026, 1, 1⟩ .dulden = some .nein ∧
    geldstrafeHoechstbetrag ⟨2026, 1, 1⟩ = some 2180 ∧ arrestDroht ⟨2017, 7, 25⟩ .wetten = none ∧
    geldstrafeHoechstbetrag ⟨2017, 7, 25⟩ = none := by decide

/-- Grenzen: 1 Tag nie, 2 Tage nur bei Milderung, ab 15 Tagen nur bei Erschwerung, 43 Tage nie. -/
example : arrestZulaessig ⟨2026, 1, 1⟩ .wetten 1 .ja .ja .ja = some .nein ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 2 .ja .nein .nein = some .nein ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 2 .ja .nein .ja = some .ja ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 3 .ja .nein .nein = some .ja ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 3 .nein .nein .nein = some .nein ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 14 .ja .nein .nein = some .ja ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 15 .ja .nein .nein = some .nein ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 42 .ja .ja .nein = some .ja ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .wetten 43 .ja .ja .ja = some .nein ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .erlauben 5 .ja .ja .ja = some .nein ∧
    arrestZulaessig ⟨2017, 7, 25⟩ .wetten 5 .ja .ja .ja = none := by decide

example : verfall ⟨2026, 1, 1⟩ .wetten true true true = some .ja ∧ verfall ⟨2026, 1, 1⟩ .erlauben true true true = some .ja ∧
    verfall ⟨2026, 1, 1⟩ .dulden true true true = some .offen ∧
    verfall ⟨2026, 1, 1⟩ .mitwirkenImRaum true true true = some .offen ∧
    verfall ⟨2026, 1, 1⟩ .wetten false true true = some .nein ∧ verfall ⟨2026, 1, 1⟩ .wetten true false true = some .nein ∧
    verfall ⟨2026, 1, 1⟩ .wetten true true false = some .nein := by decide

/-- Verlangen am Freitag, dem 29. Mai 2026: der folgende Arbeitstag ist Montag, der 1. Juni. -/
example : fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ false false .nein = some .nein ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false .nein = some .ja ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false .ja = some .offen ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false false .offen = some .offen ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false true .nein = some .nein ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ true false .nein = some .offen ∧
    fortsetzen ⟨2026, 6, 1⟩ ⟨2026, 5, 29⟩ true false .nein = some .offen := by decide

/-- Mitwirken im Betriebsraum eines anderen: offen, ob Arrest droht; mehr als sechs Wochen sind jedenfalls unzulässig. -/
example : arrestDroht ⟨2026, 1, 1⟩ .mitwirkenImRaum = some .offen ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .mitwirkenImRaum 5 .ja .nein .nein = some .offen ∧
    arrestZulaessig ⟨2026, 1, 1⟩ .mitwirkenImRaum 43 .ja .ja .ja = some .nein := by decide

/-- Fünf Jahre ab dem 1. März 2021: am 1. März 2026 noch, am 2. März nicht mehr. -/
example : aufzubewahren ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧ aufzubewahren ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = some false ∧
    aufzubewahren ⟨2014, 3, 1⟩ ⟨2020, 12, 18⟩ = none := by decide

example : belohnung ⟨2026, 1, 1⟩ 218000 = some 43600 ∧ belohnung ⟨2026, 1, 1⟩ 101 = none ∧
    belohnung ⟨1920, 5, 3⟩ 500 = none := by decide

end AustrianLawLean.BgldWettGebG.Voraussetzungen
