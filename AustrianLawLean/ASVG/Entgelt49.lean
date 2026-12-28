import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Entgelt und beitragsfreie Bezüge (§ 49 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 49 (`NOR40264389`), in
Kraft seit 1. 1. 2025, bis 31. 12. 2026. Die Fassung ab 1. 1. 2027 ändert nur Abs 3 Z 31 (Telearbeitspauschale entfällt).
Davor (vor 2025) ist die Fassung nicht gerechnet (`freierBetrag` gibt keine Angabe).

Zitate:
* **§ 49 Abs 1 ASVG:** „Unter Entgelt sind die Geld- und Sachbezüge zu verstehen, auf die der pflichtversicherte Dienstnehmer
  (Lehrling) aus dem Dienst(Lehr)verhältnis Anspruch hat oder die er darüber hinaus auf Grund des Dienst(Lehr)verhältnisses vom
  Dienstgeber oder von einem Dritten erhält.“
* **§ 49 Abs 3 Z 12:** „Gutscheine gelten bis zu einem Wert von 8 Euro pro Arbeitstag nicht als Entgelt, wenn sie nur zur
  Konsumation von Mahlzeiten eingelöst werden können“ und „so gelten sie bis zu einem Wert von 2 Euro pro Arbeitstag nicht als
  Entgelt“.
* **§ 49 Abs 3 Z 17:** „bis zur Höhe von 365 € jährlich und die hiebei empfangenen Sachzuwendungen bis zur Höhe von 186 €
  jährlich“.
* **§ 49 Abs 3 Z 29 lit c:** „im Einzelfall 20% nicht übersteigt oder – soweit dies nicht zur Anwendung kommt – der
  Gesamtbetrag der MitarbeiterInnenrabatte 1 000 Euro im Kalenderjahr nicht übersteigt.“
* **§ 49 Abs 6 Satz 3:** „Diese Bindung tritt nicht ein, wenn der gerichtlichen Entscheidung kein streitiges Verfahren
  vorangegangen ist oder ein Anerkenntnisurteil gefällt oder ein gerichtlicher Vergleich geschlossen wurde.“

## Rechtsprechung

* VwGH 25. 6. 2013, 2013/08/0085 (`ECLI:AT:VWGH:2013:2013080085.X02`): Von Dritten erstattete Provisionen, auf die ein
  Anspruch besteht, sind Entgelt. Der Rechtssatz grenzt sie nur vom echten ‚freiwilligen‘ Trinkgeld im arbeitsrechtlichen
  Sinn ab; ob dieses Entgelt nach § 49 Abs 1 ist, entscheidet er nicht.

Abgefragt am 28. 12. 2026: `ASVG §49`, VwGH (1139 Treffer, nicht ausgewertet) und Justiz (zehn Rechtssätze, keiner zu den
hier gerechneten Grenzen ausgewertet).

## Spannungen

**Wortlaut:**
* § 49 Abs 3 Z 29 lit c kann als Freigrenze oder als Freibetrag gelesen werden, wenn die Summe der Rabatte über 20 % die 1 000 €
  übersteigt; das Modell lässt das offen (`rabattFrei`).
* § 49 Abs 3 Z 9 spricht von ‚weniger als 50 v. H.‘; bei genau der Hälfte ist der Zuschuss nicht befreit.

## Nicht modelliert

Die Befreiungen, die an die Lohnsteuerfreiheit nach dem EStG 1988 anknüpfen, nehmen den steuerfreien Betrag als Eingabe
(Z 1, 2, 4, 30, 32). Nicht gerechnet: Feststellungen des Dachverbands (Abs 4), pauschalierte Aufwandsentschädigungen (Abs 7),
die Sachverhaltsfragen der Z 5, 11 lit a bis c, 18 lit b, c, e, f, 21 bis 23, 26, 26b, 27.

## Stellen

@nicht-modelliert p49/abs2/satz2: Maßgeblichkeit der Sonderzahlungen nach § 54, in Beitragssaetze51
@nicht-modelliert p49/abs3/satz1: Einleitung der Ausnahmen
@nicht-modelliert p49/abs3/z1/satz2: entsprechende Anwendung auf freie Dienstnehmer
@nicht-modelliert p49/abs3/z1/satz3: Begriff der Tages- und Nächtigungsgelder
@nicht-modelliert p49/abs3/z5: Arbeitskleidung, Sachverhaltsfrage ohne Betrag
@nicht-modelliert p49/abs3/z11/satz1: Einleitung der lit a bis d
@nicht-modelliert p49/abs3/z11/lita: Zuwendungen an Betriebsratsfonds und bei Katastrophen, Sachverhalt
@nicht-modelliert p49/abs3/z11/litb: Gesundheitsförderung, Sachverhalt
@nicht-modelliert p49/abs3/z11/litc: Begräbnis, Sachverhalt
@nicht-modelliert p49/abs3/z16a: Benützung einer Bildungseinrichtung, Sachverhalt
@nicht-modelliert p49/abs3/z18/litb: Verweis auf EStG-Befreiung bestimmter Vorsorgebeiträge
@nicht-modelliert p49/abs3/z18/litc: Verweis auf § 3 Abs 1 Z 15 lit b EStG 1988
@nicht-modelliert p49/abs3/z18/lite: Verwahrungsvorteil, Sachverhalt
@nicht-modelliert p49/abs3/z18/litf: Verweis auf § 26 Z 8 und § 27 EStG 1988
@nicht-modelliert p49/abs3/z21: Verweis auf die Z 1 bis 20
@nicht-modelliert p49/abs3/z22: Teilentgelt der Lehrlinge nach dem BAG, Sachverhalt
@nicht-modelliert p49/abs3/z23: Ausbildungskosten, Sachverhalt
@nicht-modelliert p49/abs3/z26: Ärzteentgelte, Sachverhalt
@nicht-modelliert p49/abs3/z26b: Ärzte in Justizanstalten, Sachverhalt
@nicht-modelliert p49/abs3/z27: Au-pair-Zusatzleistungen, Verweis auf Abs 8
@nicht-modelliert p49/abs4/satz1: Feststellung durch den Dachverband
@nicht-modelliert p49/abs4/satz2: Inhalt der Feststellung
@nicht-modelliert p49/abs4/satz3: Verlautbarung und Bindung
@nicht-modelliert p49/abs4/satz4: Rückwirkung der Feststellung
@nicht-modelliert p49/abs5/satz1: entsprechende Anwendung auf Heimarbeit
@nicht-modelliert p49/abs5/satz3: Lohnzahlungen der Zwischenmeister, Sachverhalt
@nicht-modelliert p49/abs5/satz4: Nachweis im Einzelfall
@nicht-modelliert p49/abs6/satz1: Bindung an die Entscheidungen, siehe `gerichtsBindung` (Voraussetzungen in Satz 3)
@nicht-modelliert p49/abs6/satz2: Rechtskraft der Vorschreibung steht nicht entgegen
@nicht-modelliert p49/abs6/satz4: Übersendung durch die Gerichte, Datenfluss
@nicht-modelliert p49/abs7/satz1: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z1: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z2/satz1: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z2/lita: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z2/litb: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z2/s1: Verordnungsermächtigung
@nicht-modelliert p49/abs7/z3: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49 ASVG, VwGH 2013/08/0085 | `asvg_entgelt49_grenzen`, `asvg_entgelt49_bindung`

namespace AustrianLawLean.ASVG.Entgelt49

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 49 Abs 1: Entgelt sind Bezüge mit Anspruch und darüber hinaus auf Grund des Dienstverhältnisses vom Dienstgeber oder
    von Dritten erhaltene (etwa Trinkgeld). Ohne Anspruch entscheidet der Zusammenhang (Wertung).
    @key p49/abs1 -/
def istEntgelt (anspruch : Bool) (aufGrundDesDienstverhaeltnisses : Wertung) : Wertung :=
  if anspruch then .ja else aufGrundDesDienstverhaeltnisses

/-- § 49 Abs 2 Satz 1: Sonderzahlung ist ein Bezug in größeren Zeiträumen als dem Beitragszeitraum (Monat).
    @key p49/abs2/satz1 -/
def istSonderzahlung (abstandMonate : Nat) : Bool := decide (1 < abstandMonate)

/-- Zahlungen, deren befreiter Teil gerechnet wird. Beträge in Cent. -/
inductive Zuwendung where
  /-- Z 7: Vergütung aus Anlass der Beendigung (Abfertigung, Abgangsentschädigung, Übergangsgeld). -/
  | beendigung (betrag : Nat)
  /-- Z 12 Satz 1: freie oder verbilligte Mahlzeit am Arbeitsplatz, freiwillig, an nicht Haushaltsangehörige. -/
  | mahlzeitAmArbeitsplatz (betrag : Nat) (freiwillig : Bool) (imHaushaltAufgenommen : Bool)
  /-- Z 12: Gutschein nur für Mahlzeiten aus Gaststätte oder Lieferservice, je Arbeitstag. -/
  | gutscheinGaststaette (wertJeTag : Nat)
  /-- Z 12: Gutschein, mit dem auch nicht sofort zu konsumierende Lebensmittel bezahlt werden können, je Arbeitstag. -/
  | gutscheinLebensmittel (wertJeTag : Nat)
  /-- Z 13: Getränke zum Verbrauch im Betrieb. -/
  | getraenke (betrag : Nat)
  /-- Z 16: Benützung von Einrichtungen für alle oder bestimmte Gruppen. -/
  | einrichtungen (betrag : Nat) (alleOderGruppe : Bool)
  /-- Z 17: Teilnahme an Betriebsveranstaltungen, Jahressumme. -/
  | veranstaltung (betrag : Nat)
  /-- Z 17: bei Betriebsveranstaltungen empfangene Sachzuwendungen, Jahressumme. -/
  | sachzuwendung (betrag : Nat)
  /-- Z 17: aus Anlass eines Dienstnehmer- oder Firmenjubiläums gewährte Sachzuwendungen, Jahressumme (eigene Grenze). -/
  | jubilaeumsSachzuwendung (betrag : Nat)
  /-- Z 18 lit a: Zukunftsicherung, Jahressumme je Person; für alle oder Gruppen oder an den Betriebsratsfonds. -/
  | zukunftsicherung (betrag : Nat) (alleOderGruppe betriebsratsfonds : Bool)
  /-- Z 18 lit d: Aktien an Arbeitgebergesellschaften, Jahressumme, soweit EStG-befreit. -/
  | aktien (betrag : Nat) (estgBefreit : Nat)
  /-- Z 20: Beförderung zwischen Wohnung und Arbeitsstätte auf Kosten des Dienstgebers. -/
  | befoerderung (betrag : Nat)
  /-- Z 20: Ersatz der tatsächlichen Fahrtkosten Wohnung–Arbeitsstätte, frei nur mit Massenbeförderungsmitteln. -/
  | fahrtkostenErsatz (betrag : Nat) (massenbefoerderungsmittel : Bool)
  /-- Z 20: vom Dienstgeber übernommene Wochen-, Monats- oder Jahreskarte eines Massenbeförderungsmittels. -/
  | zeitkarte (betrag : Nat) (gueltigAmWohnOderArbeitsort : Bool)
  /-- Z 26a: Notarzt im Rettungsdienst, weder Hauptberuf noch Hauptquelle der Einnahmen. -/
  | notarzt (betrag : Nat) (hauptberufOderHauptquelle : Bool)
  /-- Z 33: Zuschuss für Carsharing, Jahressumme. -/
  | carsharing (betrag : Nat) (emissionsfrei direktOderGutschein : Bool)
  /-- Z 1, 2, 4, 30, 32: Befreiung, soweit lohnsteuerfrei; steuerfrei ist dieser Teil. -/
  | soweitSteuerfrei (betrag steuerfrei : Nat)
  deriving Repr

/-- § 49 Abs 3: der befreite Teil in Cent. Keine Angabe vor 2025 (Fassung nicht gerechnet).
    @key p49/abs3/z1/satz1, p49/abs3/z2, p49/abs3/z4, p49/abs3/z7, p49/abs3/z12, p49/abs3/z13, p49/abs3/z16
    @key p49/abs3/z17, p49/abs3/z18/lita, p49/abs3/z18/litd, p49/abs3/z20, p49/abs3/z26a, p49/abs3/z30, p49/abs3/z32
    @key p49/abs3/z33/satz1, p49/abs3/z33/lita, p49/abs3/z33/litb, p49/abs3/z33/litc -/
def freierBetrag (tag : Datum) (z : Zuwendung) : Option Nat :=
  if Datum.lt tag ⟨2025, 1, 1⟩ then none else some <|
    match z with
    | .beendigung b => b
    | .mahlzeitAmArbeitsplatz b freiwillig haushalt => if freiwillig && !haushalt then b else 0
    | .gutscheinGaststaette w => min w 800
    | .gutscheinLebensmittel w => min w 200
    | .getraenke b => b
    | .einrichtungen b alle => if alle then b else 0
    | .veranstaltung b => min b 36500
    | .sachzuwendung b => min b 18600
    | .jubilaeumsSachzuwendung b => min b 18600
    | .zukunftsicherung b alle fonds => if alle || fonds then min b 30000 else 0
    | .aktien b befreit => min (min b befreit) 450000
    | .befoerderung b => b
    | .fahrtkostenErsatz b mbm => if mbm then b else 0
    | .zeitkarte b gueltig => if gueltig then b else 0
    | .notarzt b haupt => if haupt then 0 else b
    | .carsharing b emissionsfrei direkt => if emissionsfrei && direkt then min b 20000 else 0
    | .soweitSteuerfrei b s => min b s

/-- § 49 Abs 3 Z 31: digitale Arbeitsmittel sind immer frei; das Telearbeitspauschale nur bis 31. 12. 2026, soweit
    steuerfrei; die Fassung ab 2027 nennt es nicht mehr (keine Angabe).
    @key p49/abs3/z31 -/
def telearbeitspauschaleFrei (tag : Datum) (betrag steuerfrei : Nat) : Option Nat :=
  if Datum.lt tag ⟨2025, 1, 1⟩ || Datum.le ⟨2027, 1, 1⟩ tag then none else some (min betrag steuerfrei)

/-- § 49 Abs 3 Z 9: Zuschuss während des Krankengeldes ist frei, wenn er weniger als 50 % der vollen (nach dem Eintritt
    gesetzlich oder kollektivvertraglich erhöhten) Bezüge beträgt.
    @key p49/abs3/z9 -/
def krankenzuschussFrei (zuschuss volleBezuege : Nat) : Bool := decide (2 * zuschuss < volleBezuege)

/-- § 49 Abs 9 Z 1 bis 5: alle Voraussetzungen des Kinderbetreuungszuschusses (Abs 3 Z 11 lit d). -/
structure Kinderbetreuung where
  /-- Kind nach § 106 Abs 1 EStG 1988 mit Kinderabsetzbetrag für mehr als sechs Monate. -/
  absetzbetragUeberSechsMonate : Bool
  /-- 14. Lebensjahr zu Beginn des Kalenderjahres noch nicht vollendet. -/
  unterVierzehnZuJahresbeginn : Bool
  /-- Geeignete Einrichtung oder pädagogisch qualifizierte, nicht haushaltszugehörige Person. -/
  geeigneteBetreuung : Bool
  /-- Direkt bezahlt, als Gutschein oder Ersatz nachgewiesener Kosten. -/
  zahlungswegErlaubt : Bool
  /-- Erklärung mit Versicherungsnummer, ohne Zuschuss eines anderen Dienstgebers. -/
  erklaerung : Bool
  deriving Repr

/-- § 49 Abs 3 Z 11 lit d mit Abs 9: bis 2 000 € je Kind und Jahr, nur an alle oder Gruppen, nur mit allen Voraussetzungen.
    @key p49/abs3/z11/litd, p49/abs9/satz1, p49/abs9/z1, p49/abs9/z2, p49/abs9/z3, p49/abs9/z4, p49/abs9/z5/satz1 -/
def kinderbetreuungFrei (tag : Datum) (betragJeKind : Nat) (alleOderGruppe : Bool) (k : Kinderbetreuung) : Option Nat :=
  if Datum.lt tag ⟨2025, 1, 1⟩ then none
  else some (if alleOderGruppe && k.absetzbetragUeberSechsMonate && k.unterVierzehnZuJahresbeginn && k.geeigneteBetreuung &&
    k.zahlungswegErlaubt && k.erklaerung then min betragJeKind 200000 else 0)

/-- § 49 Abs 9 Z 5 Satz 2 bis 4: Ab der Meldung einer Änderung hat der Dienstgeber sie zu berücksichtigen.
    @key p49/abs9/z5/satz2, p49/abs9/z5/satz4 -/
def aenderungBeruecksichtigen (meldung tag : Datum) : Bool := Datum.le meldung tag

/-- § 49 Abs 9 Z 5 Satz 3: Änderungen sind dem Dienstgeber innerhalb eines Monats zu melden.
    @key p49/abs9/z5/satz3 -/
def aenderungKindMeldenBis (aenderung : Datum) : Datum := aenderung.plusMonate 1

/-- § 49 Abs 3 Z 19: Zinsersparnis auf den Darlehensteil bis 7 300 € ist frei; liefert diesen Teil.
    @key p49/abs3/z19 -/
def zinsfreierDarlehensteil (darlehen : Nat) : Nat := min darlehen 730000

/-- § 49 Abs 3 Z 28: Reiseaufwand an Sportler und Betreuer: höchstens 120 € je Einsatztag und 720 € je Monat, nur ohne
    Hauptberuf und Hauptquelle und mit Steuerfreiheit nach § 3 Abs 1 Z 16c EStG 1988.
    @key p49/abs3/z28 -/
def sportAufwandFrei (tageBetraege : List Nat) (hauptberufOderHauptquelle steuerfrei : Bool) : Nat :=
  if hauptberufOderHauptquelle || !steuerfrei then 0
  else min ((tageBetraege.map (min · 12000)).foldl (· + ·) 0) 72000

/-- § 49 Abs 3 Z 29: MitarbeiterInnenrabatt. rabatt und preis sind Cent im Einzelfall, ueber20Summe der Jahresbetrag der Rabatte
    über 20 % (Cent). Ohne Zugang für alle oder Gruppen (lit a) oder mit Verkauf oder Einkünften (lit b) ist nichts befreit.
    Sonst: Rabatt bis 20 % des Preises (auf den Cent verglichen) frei; darüber frei, solange die Summe 1 000 € nicht
    übersteigt; darüber offen. Ein Rabatt über dem Preis ist keine mögliche Eingabe (‚offen‘).
    @key p49/abs3/z29/satz1, p49/abs3/z29/lita, p49/abs3/z29/litb, p49/abs3/z29/litc -/
def rabattFrei (alleOderGruppe keinVerkaufOderEinkuenfte : Bool) (rabatt preis ueber20Summe : Nat) : Wertung :=
  if !alleOderGruppe || !keinVerkaufOderEinkuenfte then .nein
  else if preis < rabatt then .offen
  else if 5 * rabatt ≤ preis || ueber20Summe ≤ 100000 then .ja else .offen

/-- § 49 Abs 5 Satz 2: besondere Lohnzuschläge der Heimarbeiter bis 10 %, der Gleichgestellten bis 25 % des Entgelts.
    @key p49/abs5/satz2 -/
def heimZuschlagFrei (gleichgestellt : Bool) (zuschlag entgelt : Nat) : Nat :=
  min zuschlag (entgelt * (if gleichgestellt then 25 else 10) / 100)

/-- § 49 Abs 6 Satz 1 und 3: Bindung an die rechtskräftige Entscheidung über Entgeltansprüche, nicht ohne streitiges
    Verfahren, bei Anerkenntnisurteil oder Vergleich.
    @key p49/abs6/satz3 -/
def gerichtsBindung (rechtskraeftig streitig anerkenntnisurteil vergleich : Bool) : Bool :=
  rechtskraeftig && streitig && !anerkenntnisurteil && !vergleich

/-- § 49 Abs 8: Au-pair-Kraft. anzeigeNoetig gibt an, ob die Ausländerbeschäftigungsverordnung § 1 Z 10 gilt. -/
structure AuPair where
  alter : Nat
  oesterreicherIn : Bool
  zweckSpracheKultur : Bool
  hausgehilfenBeschaeftigung : Bool
  dauerMonate : Nat
  inHausgemeinschaft : Bool
  betreutKinder : Bool
  anzeigeNoetig : Bool
  anzeigeUndAufenthaltVorhanden : Bool
  deriving Repr

/-- @key p49/abs8/satz1, p49/abs8/strich1, p49/abs8/strich2, p49/abs8/strich3, p49/abs8/strich4, p49/abs8/strich5 -/
def istAuPair (a : AuPair) : Bool :=
  decide (18 ≤ a.alter) && decide (a.alter ≤ 28) && !a.oesterreicherIn && a.zweckSpracheKultur &&
    a.hausgehilfenBeschaeftigung && decide (a.dauerMonate ≤ 12) && a.inHausgemeinschaft && a.betreutKinder &&
    (!a.anzeigeNoetig || a.anzeigeUndAufenthaltVorhanden)

/-- Die Betragsgrenzen, jeweils am Wert und einen Cent darüber. -/
theorem asvg_entgelt49_grenzen :
    freierBetrag ⟨2026, 1, 1⟩ (.gutscheinGaststaette 800) = some 800 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.gutscheinGaststaette 801) = some 800 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.gutscheinLebensmittel 201) = some 200 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.veranstaltung 36501) = some 36500 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.sachzuwendung 18601) = some 18600 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.jubilaeumsSachzuwendung 18601) = some 18600 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.zukunftsicherung 30001 true false) = some 30000 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.zukunftsicherung 30001 false true) = some 30000 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.zukunftsicherung 100 false false) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.aktien 500000 500000) = some 450000 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.carsharing 20001 true true) = some 20000 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.carsharing 100 false true) = some 0 ∧
    freierBetrag ⟨2024, 12, 31⟩ (.getraenke 100) = none ∧
    zinsfreierDarlehensteil 730001 = 730000 ∧ sportAufwandFrei [13000, 12000] false true = 24000 ∧
    sportAufwandFrei [12000, 12000, 12000, 12000, 12000, 12000, 12000] false true = 72000 ∧
    sportAufwandFrei [12000] true true = 0 ∧ sportAufwandFrei [12000] false false = 0 := by decide

/-- Zuschuss unter der Hälfte, Rabatt-Grenzen, Heimzuschläge, Telearbeit. -/
theorem asvg_entgelt49_weitere :
    krankenzuschussFrei 49999 100000 = true ∧ krankenzuschussFrei 50000 100000 = false ∧
    rabattFrei true true 2000 10000 999999 = .ja ∧ rabattFrei true true 2001 10000 100000 = .ja ∧
    rabattFrei true true 2001 10000 100001 = .offen ∧ rabattFrei true true 2050 10000 100001 = .offen ∧
    rabattFrei true true 10001 10000 0 = .offen ∧ rabattFrei true true 10000 10000 100000 = .ja ∧ rabattFrei false true 1000 10000 0 = .nein ∧
    rabattFrei true false 1000 10000 0 = .nein ∧
    heimZuschlagFrei false 2000 10000 = 1000 ∧ heimZuschlagFrei true 3000 10000 = 2500 ∧
    telearbeitspauschaleFrei ⟨2026, 12, 31⟩ 300 200 = some 200 ∧ telearbeitspauschaleFrei ⟨2027, 1, 1⟩ 300 200 = none ∧
    istEntgelt true .nein = .ja ∧ istEntgelt false .offen = .offen ∧ istEntgelt false .nein = .nein ∧
    istSonderzahlung 1 = false ∧ istSonderzahlung 6 = true := by decide

/-- Bindung, Au-pair und Kinderbetreuung mit allen Voraussetzungen. -/
theorem asvg_entgelt49_bindung :
    gerichtsBindung true true false false = true ∧ gerichtsBindung false true false false = false ∧
    gerichtsBindung true false false false = false ∧ gerichtsBindung true true true false = false ∧
    gerichtsBindung true true false true = false ∧
    istAuPair ⟨18, false, true, true, 12, true, true, true, true⟩ = true ∧
    istAuPair ⟨29, false, true, true, 12, true, true, false, false⟩ = false ∧
    istAuPair ⟨17, false, true, true, 12, true, true, false, false⟩ = false ∧
    istAuPair ⟨20, false, true, true, 13, true, true, false, false⟩ = false ∧
    istAuPair ⟨20, false, true, true, 6, true, true, true, false⟩ = false ∧
    kinderbetreuungFrei ⟨2026, 1, 1⟩ 200001 true ⟨true, true, true, true, true⟩ = some 200000 ∧
    kinderbetreuungFrei ⟨2026, 1, 1⟩ 100 true ⟨true, false, true, true, true⟩ = some 0 ∧
    aenderungBeruecksichtigen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ aenderungBeruecksichtigen ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    aenderungKindMeldenBis ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ := by decide

/-- Jede Befreiung mit und ohne ihre Voraussetzung und der erste Tag der gerechneten Fassung. -/
theorem asvg_entgelt49_voraussetzungen :
    freierBetrag ⟨2025, 1, 1⟩ (.getraenke 100) = some 100 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.mahlzeitAmArbeitsplatz 500 true false) = some 500 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.mahlzeitAmArbeitsplatz 500 false false) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.mahlzeitAmArbeitsplatz 500 true true) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.einrichtungen 500 true) = some 500 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.einrichtungen 500 false) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.aktien 500 300) = some 300 ∧ freierBetrag ⟨2026, 1, 1⟩ (.aktien 300 500) = some 300 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.befoerderung 500) = some 500 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.fahrtkostenErsatz 500 true) = some 500 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.fahrtkostenErsatz 500 false) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.zeitkarte 500 true) = some 500 ∧ freierBetrag ⟨2026, 1, 1⟩ (.zeitkarte 500 false) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.notarzt 500 false) = some 500 ∧ freierBetrag ⟨2026, 1, 1⟩ (.notarzt 500 true) = some 0 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.soweitSteuerfrei 500 300) = some 300 ∧
    freierBetrag ⟨2026, 1, 1⟩ (.soweitSteuerfrei 300 500) = some 300 ∧
    telearbeitspauschaleFrei ⟨2024, 12, 31⟩ 300 200 = none ∧ telearbeitspauschaleFrei ⟨2025, 1, 1⟩ 300 200 = some 200 ∧
    kinderbetreuungFrei ⟨2024, 12, 31⟩ 100 true ⟨true, true, true, true, true⟩ = none ∧
    kinderbetreuungFrei ⟨2025, 1, 1⟩ 100 true ⟨true, true, true, true, true⟩ = some 100 ∧
    istAuPair ⟨28, false, true, true, 12, true, true, false, false⟩ = true ∧ istSonderzahlung 2 = true := by decide

end AustrianLawLean.ASVG.Entgelt49
