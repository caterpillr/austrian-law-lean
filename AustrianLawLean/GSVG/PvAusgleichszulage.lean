import AustrianLawLean.ASVG.AusgleichszulageAnspruch
import AustrianLawLean.GSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.PvHinterbliebene

/-!
# GSVG: Ausgleichszulage, Anspruch, Richtsätze und Anrechnung (§§ 149 bis 151)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 149 (`NOR40270622`),
§ 150 (`NOR40270623`), § 151 (`NOR40270624`). Die §§ 149 Abs 2 und 7, 150 Abs 1 und 151 Abs 4 gelten in der Fassung mit dem
rechtmäßigen Aufenthalt des Partners seit dem Tag nach der Kundmachung des BGBl. I Nr. 40/2025 (§ 420); für frühere Zeiten
rechnet das Modell nicht. Beträge 2026 (RIS-Anmerkungen) und 2027 (BGBl. II Nr. 386/2026). BGBl. I Nr. 147/2026 ändert diese
Paragraphen nicht.

Personenkreis: Bezieher einer Pension nach dem GSVG; kein Geburtsjahrgang. Die Regeln stimmen weitgehend mit den §§ 292 bis
294 ASVG überein und sind von dort importiert. Eigens gerechnet ist, was abweicht: Ohne Nachweis wird das Einkommen des
Partners mit der Höchstbeitragsgrundlage nach § 48 GSVG angenommen (ASVG: 30 mal die Höchstbeitragsgrundlage je Tag).

Zitate:
* **§ 149 Abs 1 GSVG:** „so hat der Pensionsberechtigte, solange er seinen rechtmäßigen, gewöhnlichen Aufenthalt im Inland hat“
* **§ 149 Abs 4 lit e GSVG:** „Bezüge aus Unterhaltsansprüchen privater Art, die gemäß § 151 berücksichtigt werden;“
* **§ 149 Abs 7 GSVG:** „sofern die Übergabe (Verpachtung, Überlassung) nicht mehr als zehn Jahre, gerechnet vom Stichtag,
  zurückliegt.“
* **§ 150 Abs 1 GSVG:** „erhöht sich um 171,31 € (Anm. 6) für jedes Kind (§ 128)“
* **§ 150 Abs 4 GSVG:** „so besteht der Anspruch auf Ausgleichszulage bei der Pension, bei der er früher entstanden ist.“
* **§ 151 Abs 1 Schlussteil GSVG:** „12,5 vH des monatlichen Nettoeinkommens der dort genannten Personen zuzurechnen sind.“
* **§ 151 Abs 4 GSVG:** „ist es in der Höhe der Höchstbeitragsgrundlage (§ 48) anzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §149` 63 Treffer (die ersten zehn gelesen, die Überschriften von 50 angesehen),
`GSVG §150` 14 Treffer (alle gelesen). § 151: nicht abgefragt. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0119112** (`ECLI:AT:OGH0002:2004:RS0119112`): »Wenn sich ein Pensionsberechtigter mehr als die Hälfte des Jahres im Ausland aufhält, kann nicht davon ausgegangen werden, dass er noch einen gewöhnlichen Aufenthalt im Inland hat.« (Eingabe von `aufenthalt`)
* **OGH RS0085296** (`ECLI:AT:OGH0002:1992:RS0085296`): Die Ausnahmen des § 149 Abs 4 sind abschließend; sonst zählt jedes Einkommen.
* **OGH RS0085101** (`ECLI:AT:OGH0002:1992:RS0085101`): Vermögen ohne Ertrag zählt nicht; »Nur die tatsächlich bezogenen Einkünfte vermindern seinen Anspruch auf Ausgleichszulage.«
* **OGH RS0085406** (`ECLI:AT:OGH0002:1992:RS0085406`): »Die Benützung einer Wohnung durch den Pensionisten im eigenen Haus wird ausgleichslagenrechtlich nicht berücksichtigt«.
* **OGH RS0102029** (`ECLI:AT:OGH0002:1996:RS0102029`): »Ein freihändiger Verkauf ohne zwingende Gründe vermag die Voraussetzungen für die Begünstigung des § 149 Abs 8 GSVG nicht zu erfüllen.« (dann ist `ausgeschlossen` nicht gegeben)
* **OGH RS0106543** (`ECLI:AT:OGH0002:1996:RS0106543`): Den höheren Richtsatz gibt es nur bei gemeinsamem Haushalt, die
  Gründe der Trennung sind gleich (Eingabe wie `ASVG.Richtsatz293.gemeinsamerHaushalt`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 150 Abs 2 Satz 2 verweist für die Erhöhung der Verbraucherpreise auf § 156a Abs 2; dort steht die Höhe des Bonus, keine
  Verbraucherpreiserhöhung. Die Richtsätze 2026 und 2027 sind aus der Kundmachung, die Weiche wird nicht gerechnet.
* § 151 nennt für die 12,5 vH und das Vierzehntel keine Rundung; das Modell rechnet ungerundet.

## Befunde

* **Ohne Nachweis zählt der Partner mit der Höchstbeitragsgrundlage (`gsvg_az_partner_hbg`):** 2027 sind das 8 645 Euro im
  Monat, 2026 8 085 Euro.
* **Die Richtsätze stimmen mit dem ASVG überein (`gsvg_az_richtsaetze`).**

## Annahmen und Lesarten

* Lit a und b des § 151 Abs 1 (Ehegatten, frühere Ehegatten) sind aufgehoben (BGBl. I Nr. 100/2001); gerechnet ist der
  Unterhalt gegen Eltern im Haushalt (lit c).
* Der Richtsatz nach lit b (Schlussteil zu § 151 Abs 1) ist der Richtsatz für Witwen und Witwer.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Das Ergebnis:
* Zwei Überlebende vertauschen `verluste` und `abzuege` (`nettoeinkommen`, `anspruchMitRichtsatz`): beide werden abgezogen,
  die Reihenfolge ändert nichts (gleichwertig); daher hat `nettoeinkommen` keinen Killer.
* `partnerEinkommen`, `anspruch` und die Weitergaben an die ASVG-Regeln (`grundrichtsatz` bis `anrechnung`) erlauben keinen
  gültigen Mutanten; `gsvg_az_partner_hbg` und die Beispiele sichern die Werte.

## Nicht modelliert

* @nicht-modelliert p149/abs13/satz3: RIS-Anmerkung mit den aufgewerteten Beträgen; die Werte sind in den Funktionen.
* @nicht-modelliert p150/abs2/satz2: Vergleich mit der Verbraucherpreiserhöhung; der Verweis auf § 156a Abs 2 führt zur Bonushöhe (Spannung), die Richtsätze kommen aus der Kundmachung.
* @nicht-modelliert p150/abs4/satz2: RIS-Anmerkung mit den Richtsätzen; die Werte sind in `ASVG.Richtsatz293.grundrichtsatz`.
* @nicht-modelliert p151/abs4/satz2: Aufhebungsvermerk zu Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149 bis 151 GSVG (Ausgleichszulage: Anspruch, Richtsatz, Nettoeinkommen, Unterhalt, Partner), OGH RS0119112 | `gsvg_az_partner_hbg`, `gsvg_az_anspruch_faelle`, `gsvg_az_richtsaetze`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvAusgleichszulage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.AusgleichszulageAnspruch (Haushaltspartner Antragspension Anrechnung)

/-! ## § 149 Abs 1 und 2: Anspruch -/

/-- § 149 Abs 1: rechtmäßiger, gewöhnlicher Aufenthalt im Inland (Wortlaut), dazu die Rechtsprechung: wer sich mehr als die
    Hälfte des Jahres im Ausland aufhält, hat keinen gewöhnlichen Aufenthalt mehr (RS0119112). -/
def aufenthalt (rechtmaessigGewoehnlich mehrAlsHalbesJahrImAusland : Wertung) : Wertung :=
  und rechtmaessigGewoehnlich (nicht mehrAlsHalbesJahrImAusland)

theorem gsvg_az_aufenthalt :
    aufenthalt ja nein = ja ∧ aufenthalt ja ja = nein ∧ aufenthalt offen ja = nein ∧ aufenthalt nein nein = nein ∧
    aufenthalt ja offen = offen ∧ aufenthalt offen nein = offen := by decide

/-- § 151 Abs 4 Satz 1: Nettoeinkommen des Partners im Haushalt (Cent je Monat): der nachgewiesene Betrag, sonst die
    Höchstbeitragsgrundlage nach § 48 GSVG (35 mal die Höchstbeitragsgrundlage je Tag `hbgTag`).
    @key p151/abs4/satz1 -/
def partnerEinkommen (nachgewiesen : Option Nat) (hbgTag : Nat) : Nat :=
  nachgewiesen.getD (GSVG.Beitragsgrundlage.hbgMonat hbgTag)

theorem gsvg_az_partner_hbg :
    partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2027 = 864500 ∧
    partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2026 = 808500 ∧
    partnerEinkommen (some 90000) 24700 = 90000 ∧ partnerEinkommen (some 0) 24700 = 0 := by decide

/-- Der Partner mit dem nach § 151 Abs 4 GSVG maßgebenden Einkommen in der Form des ASVG-Modells. -/
def mitGsvgEinkommen : Haushaltspartner → Haushaltspartner
  | .keiner => .keiner
  | .imHaushalt r n h p => .imHaushalt r (some (partnerEinkommen n h)) h p

/-- § 149 Abs 1 und 2 mit § 150 Abs 4 (Cent je Monat): Pension, Nettoeinkommen (Abs 3 bis 12), Beträge nach § 151 und das
    Einkommen des Partners im Haushalt mit rechtmäßigem Aufenthalt bleiben zusammen unter dem Richtsatz; der Aufenthalt im Inland
    besteht; bei zwei Pensionen im Haushalt zählt, wo der Anspruch früher entstanden ist.
    @key p149/abs1
    @key p149/abs2
    @key p150/abs4/satz1 -/
def anspruch (pension netto unterhalt richtsatz : Nat) (aufenthaltImInland : Wertung) (partner : Haushaltspartner) : Wertung :=
  AusgleichszulageAnspruch.anspruch pension netto unterhalt richtsatz aufenthaltImInland (mitGsvgEinkommen partner)

/-! ## § 150: Richtsätze -/

/-- § 150 Abs 1 (Grundbetrag, Cent je Monat; 2026 und 2027, sonst `none`): eigene Pension mit oder ohne Partner, Witwen(Witwer)pension
    und Waisen nach Alter und Verwaisung.
    @key p150/abs1/satz1
    @key p150/abs1/lita
    @key p150/abs1/litc/satz1
    @key p150/abs1/litc/litaa/s1
    @key p150/abs1/litc/litbb/s1
    @key p150/abs2/satz1 -/
def grundrichtsatz (jahr : Nat) (art : Richtsatz293.Pensionsart) : Option Nat := Richtsatz293.grundrichtsatz jahr art

/-- § 150 Abs 1 Schlussteil: Richtsatz mit der Erhöhung für `kinder` zählende Kinder (nur bei eigener Pension).
    @key p150/abs1/s1 -/
def richtsatz (jahr : Nat) (art : Richtsatz293.Pensionsart) (kinder : Nat) : Option Nat := Richtsatz293.richtsatz jahr art kinder

/-- § 150 Abs 1 Schlussteil: Ein Kind (§ 128) zählt mit rechtmäßigem Aufenthalt im Inland und Nettoeinkommen unter dem
    Halbwaisen-Richtsatz bis 24. -/
def kindZaehlt (jahr netto : Nat) (rechtmaessigImInland : Bool) : Option Bool :=
  Richtsatz293.kindZaehlt jahr netto rechtmaessigImInland

theorem gsvg_az_richtsaetze :
    grundrichtsatz 2027 (.eigene false) = some 135157 ∧ grundrichtsatz 2027 (.eigene true) = some 213224 ∧
    grundrichtsatz 2026 .witwe = some 130839 ∧ grundrichtsatz 2027 (.waise false false) = some 49711 ∧
    grundrichtsatz 2027 (.waise false true) = some 74643 ∧ grundrichtsatz 2027 (.waise true false) = some 88338 ∧
    grundrichtsatz 2028 .witwe = none ∧ richtsatz 2027 (.eigene false) 1 = some 156011 ∧
    richtsatz 2026 (.eigene true) 1 = some 226600 ∧ kindZaehlt 2027 49710 true = some true ∧
    kindZaehlt 2027 49711 true = some false := by decide

/-- § 149 Abs 1 mit §§ 149 Abs 3, 4 und 150 Abs 1: Anspruch aus den Einkunftsposten; `none` für Jahre ohne belegte Beträge. -/
def anspruchMitRichtsatz (jahr : Nat) (art : Antragspension) (kinder pension : Nat) (posten : List Nettoeinkommen292.Posten)
    (verluste abzuege unterhalt : Nat) (aufenthaltImInland : Wertung) (partner : Haushaltspartner) : Option Wertung :=
  match richtsatz jahr (AusgleichszulageAnspruch.pensionsart art partner) kinder,
      Nettoeinkommen292.nettoeinkommen jahr posten verluste abzuege with
  | some r, some n => some (anspruch pension n unterhalt r aufenthaltImInland partner)
  | _, _ => none

theorem gsvg_az_anspruch_faelle :
    anspruchMitRichtsatz 2027 .eigene 0 135156 [] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 135157 [] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.koerperlich, 60000⟩] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.sonstige, 50000⟩] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true (some 100000) 24700 .keine) = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true none 24700 .keine) = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt false none 24700 .keine) = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true (some 0) 24700 (.pension nein)) = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 nein .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 offen .keiner = some offen ∧
    anspruchMitRichtsatz 2028 .eigene 0 90000 [] 0 0 0 ja .keiner = none := by decide

/-! ## § 149 Abs 3 und 4: Nettoeinkommen -/

/-- § 149 Abs 3 Satz 2: Wert der vollen freien Station (Cent je Monat).
    @key p149/abs3/satz2 -/
def freieStation (jahr : Nat) : Option Nat := Nettoeinkommen292.freieStation jahr

/-- § 149 Abs 3 Satz 3: Verminderter Wert für Hinterbliebene unter 4 400 Euro Einheitswert.
    @key p149/abs3/satz3 -/
def freieStationHinterbliebene (wert einheitswertEuro : Nat) (hinterbliebenenpension abs7BeimVerstorbenen
    warEigentuemer : Bool) : Nat :=
  Nettoeinkommen292.freieStationHinterbliebene wert einheitswertEuro hinterbliebenenpension abs7BeimVerstorbenen warEigentuemer

/-- § 149 Abs 4: Was von einem Einkunftsposten zählt (die Ausnahmen lit a bis t; lit s: der Bonus nach § 156a).
    @key p149/abs4/satz1
    @key p149/abs4/lita
    @key p149/abs4/litb
    @key p149/abs4/litc
    @key p149/abs4/litd
    @key p149/abs4/lite
    @key p149/abs4/litf
    @key p149/abs4/litg
    @key p149/abs4/lith
    @key p149/abs4/liti
    @key p149/abs4/litk
    @key p149/abs4/litl
    @key p149/abs4/litm
    @key p149/abs4/litn
    @key p149/abs4/lito
    @key p149/abs4/litp
    @key p149/abs4/litr
    @key p149/abs4/lits
    @key p149/abs4/litt -/
def angerechnet (jahr : Nat) (art : Nettoeinkommen292.Einkunftsart) (betrag : Nat) : Option Nat :=
  Nettoeinkommen292.angerechnet jahr art betrag

/-- § 149 Abs 3 Satz 1: Nettoeinkommen: angerechnete Einkünfte nach Ausgleich mit Verlusten, vermindert um gesetzliche Abzüge.
    @key p149/abs3/satz1 -/
def nettoeinkommen (jahr : Nat) (posten : List Nettoeinkommen292.Posten) (verluste abzuege : Nat) : Option Nat :=
  Nettoeinkommen292.nettoeinkommen jahr posten verluste abzuege

theorem gsvg_az_netto :
    nettoeinkommen 2027 [⟨.koerperlich, 60000⟩, ⟨.sonstige, 40000⟩] 0 0 = some 40000 ∧
    angerechnet 2027 .pensionsbonus 20000 = some 0 ∧ angerechnet 2027 .versehrtenrente 9000 = some 0 ∧
    angerechnet 2027 .lehrling 100000 = some 68784 ∧ freieStation 2027 = some 39957 ∧ freieStation 2026 = some 38643 ∧
    freieStationHinterbliebene 39957 2200 true true false = 19979 ∧
    freieStationHinterbliebene 39957 4400 true true false = 39957 := by decide

/-! ## § 149 Abs 5 bis 12: Land- und Forstwirtschaft, Übergabe -/

/-- § 149 Abs 5 und 6: Monatliches Einkommen aus einem Betrieb: 70 vH des Versicherungswerts (§ 23 BSVG), auf Cent gerundet,
    bei mehreren nur der eigene Anteil. Dieselbe Ermittlung verlangen § 146 Abs 4 Satz 3 und § 164 Abs 4 Satz 2.
    @key p149/abs5/satz1
    @key p149/abs5/satz2
    @key p149/abs5/satz3
    @key p149/abs6
    @key p146/abs4/satz3 -/
def landwirtschaftEinkommen (versicherungswertCent anteil ganz : Nat) : Option Nat :=
  Nettoeinkommen292.landwirtschaftEinkommen versicherungswertCent anteil ganz

/-- § 146 Abs 4 mit § 149 Abs 5 und 6: die wiederaufgelebte Pension, wenn die einzigen Einkünfte aus einem Betrieb stammen;
    Cent je Monat, `none` bei unmöglichem Anteil. -/
def wiederaufgelebtMitLandwirtschaft (pension : Rat) (unterhaltImJahr kapitalabfindung versicherungswertCent anteil ganz : Nat)
    (kapitalOhneVorsatzUntergegangen : Bool) : Option Rat :=
  (landwirtschaftEinkommen versicherungswertCent anteil ganz).map
    (GSVG.PvHinterbliebene.nachAnrechnung pension unterhaltImJahr kapitalabfindung · kapitalOhneVorsatzUntergegangen)

theorem gsvg_az_landwirtschaft :
    landwirtschaftEinkommen 100000 1 1 = some 70000 ∧ landwirtschaftEinkommen 100000 1 2 = some 35000 ∧
    landwirtschaftEinkommen 100000 3 2 = none ∧
    wiederaufgelebtMitLandwirtschaft 100000 0 0 0 1 1 false = some 100000 ∧
    wiederaufgelebtMitLandwirtschaft 100000 0 1400000 0 1 1 false = some 96000 ∧
    wiederaufgelebtMitLandwirtschaft 100000 0 1400000 0 1 1 true = some 100000 ∧
    wiederaufgelebtMitLandwirtschaft 100000 0 0 100000 3 2 false = none := by decide +kernel

/-- § 149 Abs 9 und 10: Durchschnittlicher Einheitswert der letzten 120 Monate vor dem Stichtag.
    @key p149/abs9
    @key p149/abs10 -/
def durchschnittEinheitswert (summeMonatswerte monateNichtUebergeben : Nat) : Option Nat :=
  Nettoeinkommen292.durchschnittEinheitswert summeMonatswerte monateNichtUebergeben

/-- § 149 Abs 10: Einheitswert eines Monats.
    @key p149/abs10 -/
def monatsEinheitswert (eigen verpachtet zugepachtet : Nat) : Option Nat :=
  Nettoeinkommen292.monatsEinheitswert eigen verpachtet zugepachtet

/-- § 149 Abs 11: Einheitswerte vor 1983 mal 1,1575.
    @key p149/abs11/satz1
    @key p149/abs11/satz2 -/
def einheitswertAufgewertet (cent : Nat) (vor1983 : Bool) : Nat := Nettoeinkommen292.einheitswertAufgewertet cent vor1983

/-- § 149 Abs 12: Stichtag der erloschenen Pension.
    @key p149/abs12/satz1
    @key p149/abs12/satz2 -/
def massgebenderStichtag (neuer erloschener : Nat) (fallNach68Abs2 hinterbliebenenpension warEigentuemer : Bool) : Nat :=
  Nettoeinkommen292.massgebenderStichtag neuer erloschener fallNach68Abs2 hinterbliebenenpension warEigentuemer

/-- § 149 Abs 7 Satz 2: Einheitswert bei Übergabe vor dem Stichtag der Durchschnitt, sonst der im Zeitpunkt der Übergabe.
    @key p149/abs7/satz2 -/
def einheitswertAbs7 (vorStichtag : Bool) (durchschnitt beiUebergabe : Nat) : Nat :=
  Nettoeinkommen292.einheitswertAbs8 vorStichtag durchschnitt beiUebergabe

/-- § 149 Abs 7 und 8: Pauschales Einkommen nach einer Übergabe binnen zehn Jahren vor dem Stichtag; 7,5 vH des Richtsatzes,
    bei Einheitswerten unter 5 600 (mit Partner) oder 3 900 Euro anteilig; bei ausgeschlossenem Ausgedinge unterbleibt es.
    `alleinstehend` steht für die Personen nach Z 1 oder allein Lebende. Bei mehreren Eigentümern folgt `uebergabeAnteil`.
    @key p149/abs7/satz1
    @key p149/abs7/satz3
    @key p149/abs7/z1
    @key p149/abs7/z2
    @key p149/abs7/s1
    @key p149/abs8 -/
def uebergabeEinkommen (uebergabe stichtag : Datum) (einheitswert : Nat) (alleinstehend : Bool) (richtsatzCent : Nat)
    (ausgeschlossen : Bool) (zugerechnet : Wertung) : Nettoeinkommen292.Abs8 :=
  Nettoeinkommen292.uebergabeEinkommen uebergabe stichtag einheitswert alleinstehend richtsatzCent ausgeschlossen zugerechnet

/-- § 149 Abs 7 letzter Satz mit Abs 6: Bei mehreren Eigentümern zählt vom pauschalen Betrag nur der eigene Anteil; `none` bei
    unmöglichem Anteil.
    @key p149/abs6
    @key p149/abs7/s1 -/
def uebergabeAnteil (ganzerBetrieb : Nettoeinkommen292.Abs8) (anteil ganz : Nat) : Option Nettoeinkommen292.Abs8 :=
  Nettoeinkommen292.uebergabeAnteil ganzerBetrieb anteil ganz

theorem gsvg_az_uebergabe_anteil :
    uebergabeAnteil (uebergabeEinkommen ⟨2017, 1, 1⟩ ⟨2027, 1, 1⟩ 3900 true 135157 false nein) 1 2 = some (.pauschal 5069) := by decide

theorem gsvg_az_uebergabe :
    uebergabeEinkommen ⟨2017, 1, 1⟩ ⟨2027, 1, 1⟩ 3900 true 135157 false nein = .pauschal 10137 ∧
    uebergabeEinkommen ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 3900 true 135157 false nein = .nicht ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5600 false 213224 false nein = .pauschal 15992 ∧
    uebergabeEinkommen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 5000 true 135157 true nein = .unterbleibt ∧
    durchschnittEinheitswert 60000000 120 = some 500000 ∧ monatsEinheitswert 500000 20000 30000 = some 490000 ∧
    einheitswertAufgewertet 400000 true = 463000 ∧ massgebenderStichtag 2 1 true false false = 1 ∧
    einheitswertAbs7 true 1 2 = 1 ∧ massgebenderStichtag 2 1 false true true = 1 ∧ massgebenderStichtag 2 1 false true false = 2 ∧
    massgebenderStichtag 2 1 false false true = 2 := by decide

/-- § 149 Abs 13: Bei begründeten Zweifeln am gewöhnlichen Aufenthalt Entziehungsverfahren; den Beweis führt, wer die Pension
    bezieht.
    @key p149/abs13/satz1
    @key p149/abs13/satz2 -/
def aufenthaltsverfahren (begruendeteZweifel : Bool) : AusgleichszulageAnspruch.Aufenthaltsverfahren :=
  AusgleichszulageAnspruch.aufenthaltsverfahren begruendeteZweifel

theorem gsvg_az_beweislast :
    aufenthaltsverfahren true = .einleitenBeweisBeimBezieher ∧ aufenthaltsverfahren false = .keines := by decide

/-! ## § 150 Abs 3: mehrere Pensionen -/

/-- § 150 Abs 3 Satz 1: Der höchste der in Betracht kommenden Richtsätze.
    @key p150/abs3/satz1 -/
def hoechsterRichtsatz (richtsaetze : List Nat) : Option Nat := Richtsatz293.hoechsterRichtsatz richtsaetze

/-- § 150 Abs 3 Satz 2: Zu welcher der zwei Pensionen die Zulage gebührt (`true`: zur zweiten).
    @key p150/abs3/satz2 -/
def zulageZurZweiten (a b : Richtsatz293.PensionMitZulage) : Option Bool := Richtsatz293.zulageZurZweiten a b

theorem gsvg_az_mehrere_pensionen :
    hoechsterRichtsatz [49711, 135157] = some 135157 ∧
    zulageZurZweiten ⟨100000, true⟩ ⟨120000, false⟩ = some false ∧
    zulageZurZweiten ⟨100000, false⟩ ⟨80000, true⟩ = some true := by decide

/-! ## § 151: Unterhalt -/

/-- § 151 Abs 1 Schlussteil und Abs 2: Zurechnung je Elternteil im Haushalt (Tausendstelcent): 12,5 vH, je weiteren
    Unterhaltsberechtigten 2 Prozentpunkte weniger, gemindert, soweit ihm sonst weniger als der Richtsatz für Witwen und Witwer
    (lit b) bliebe; `none` für Jahre ohne Richtsatz.
    @key p151/abs1/litc
    @key p151/abs1/s1/satz1
    @key p151/abs1/s1/satz2
    @key p151/abs2 -/
def zurechnung (jahr netto weitere : Nat) : Option Nat :=
  (grundrichtsatz jahr .witwe).map (AusgleichszulageAnspruch.zurechnung netto weitere)

/-- § 151 Abs 1 und 3: Ohne gesetzlichen Anspruch gegen die Eltern nichts; uneinbringlich, aussichtslos oder unzumutbar: ein
    Vierzehntel des tatsächlich Zugeflossenen.
    @key p151/abs1/satz1
    @key p151/abs3 -/
def anrechnung (gesetzlicherAnspruch : Wertung) (pauschal : Nat) (uneinbringlich aussichtslos unzumutbar : Wertung)
    (jahresZufluss : Nat) : Option Anrechnung :=
  AusgleichszulageAnspruch.anrechnung gesetzlicherAnspruch pauschal uneinbringlich aussichtslos unzumutbar jahresZufluss

theorem gsvg_az_unterhalt :
    zurechnung 2027 200000 0 = some 25000000 ∧ zurechnung 2027 150000 0 = some ((150000 - 135157) * 1000) ∧
    zurechnung 2027 200000 1 = some 21000000 ∧ zurechnung 2028 200000 0 = none ∧
    anrechnung ja 25000000 ja nein nein 140000 = some (.vierzehntel 10000 0) ∧
    anrechnung nein 25000000 ja nein nein 140000 = some .keine ∧
    anrechnung ja 25000000 nein nein nein 140000 = some (.pauschal 25000000) := by decide

end AustrianLawLean.GSVG.PvAusgleichszulage
