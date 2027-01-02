import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.Urlaub
import AustrianLawLean.Grundlagen.Wertung

/-!
# GehG 1956 §§ 13d, 13e: Beschäftigungsverbot und Urlaubsersatzleistung

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 13d (`NOR40265633`), § 13e (`NOR40246051`).

Zitate:
* **§ 13d GehG** (`p13d/abs1/satz1`): „Der Beamtin, die am 31. Dezember 2010 kein Dienstverhältnis zum Bund hatte, gebührt für die Zeit, während der sie nach § 3 Abs. 1 bis 3 und § 5 Abs. 1 MSchG nicht beschäftigt werden darf (Beschäftigungsverbot), monatlich der durchschnittliche Betrag der nach Abs. 2 zu berücksichtigenden Zahlungen für den zwölften, elften und zehnten Kalendermonat vor dem errechneten Geburtstermin.“
* **§ 13d GehG** (`p13d/abs4/satz1`): „Unterschreitet der sich nach den Abs. 1 bis 3 ergebende durchschnittliche Betrag den durchschnittlichen Betrag der Monatsbezüge für die letzten drei Kalendermonate vor Eintritt des Beschäftigungsverbots, in denen jeweils durchgehend ein Anspruch auf einen Monatsbezug bestand, so gebührt der höhere Betrag, mindestens jedoch die Hälfte des ihrem Beschäftigungsausmaß entsprechenden Teils des niedrigsten Gehalts ihrer Verwendungs- bzw. Gehaltsgruppe.“
* **§ 13d GehG** (`p13d/abs4/satz3`): „Der Anspruch besteht nicht, sofern ein Anspruch auf laufende Barleistungen eines Sozialversicherungsträgers besteht.“
* **§ 13e GehG** (`p13e/abs1`): „Der Beamtin oder dem Beamten gebührt anlässlich des Ausscheidens aus dem Dienststand oder aus dem Dienstverhältnis eine Ersatzleistung für den noch nicht verbrauchten Erholungsurlaub, wenn sie oder er nicht unmittelbar in ein anderes Dienstverhältnis zum Bund übernommen wird (Urlaubsersatzleistung).“
* **§ 13e GehG** (`p13e/abs2`): „Die Urlaubsersatzleistung gebührt für jene Teile des Erholungsurlaubes nicht, die die Beamtin oder der Beamte trotz rechtzeitigem, unmissverständlichem und nachweislichem Hinwirken entsprechend dem § 45 Abs. 1a BDG 1979 durch ihre oder seine Vorgesetzte bzw. ihren oder seinen Vorgesetzten nicht verbraucht hat, es sei denn der Verbrauch war wegen einer Dienstverhinderung durch Krankheit, Unfall oder Gebrechen unmöglich.“
* **§ 13e GehG** (`p13e/abs3/satz2`): „Das ersatzleistungsfähige Urlaubsausmaß beträgt jenen Teil des Vierfachen der Wochendienstzeit, die dem durchschnittlichen Beschäftigungsausmaß im jeweiligen Kalenderjahr entspricht.“
* **§ 13e GehG** (`p13e/abs6`): „Die Ersatzleistung für eine Urlaubsstunde ist durch die Teilung des die Bemessungsgrundlage bildenden Betrages durch die 4,33fache Anzahl der Wochenstundenzahl gemäß § 48 Abs. 2 BDG 1979 zu ermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §13d" --gericht Vwgh` (0 Treffer) und `"GehG §13e" --gericht Vwgh --text` (26 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2023/12/0009 (ECLI:AT:VWGH:2024:RA2023120009.L01):** Zum Urlaubsausmaß von höchstens dem Vierfachen der Wochendienstzeit; so gerechnet.
* **VwGH Ra 2015/12/0017 (ECLI:AT:VWGH:2015:RA2015120017.L05):** Zum Unionsrecht und zur Berechnung: nicht angewandt (alte Fassung).

## Spannungen

**Wortlaut:** Die Untergrenze in § 13d Abs 4 Satz 1 und der Ausschluss in Satz 3 lassen offen, worauf sie sich beziehen; das Modell gibt in diesen Fällen keine Antwort.

## Befunde

* Die Urlaubsersatzleistung beträgt höchstens das Vierfache der Wochendienstzeit des Jahres (`gehg_ersatzleistung_ausmass`).

## Annahmen

Zeiten in Minuten, Beträge in Cent. Bei Lehrpersonen sind die abzuziehenden Ferientage in die verbrauchte Zeit einzurechnen. Personenkreis: Beamtinnen und Beamte des Bundes (Dienststand); § 13d nur Beamtinnen ohne Bundesdienstverhältnis am 31. Dezember 2010.

## Nicht modelliert

* § 13d für Beamtinnen mit Bundesdienstverhältnis am 31. Dezember 2010.
@nicht-modelliert p13d/abs3: der Ersatz eines gestörten Monats durch den des vorigen Verbots ist bei der Eingabe des Durchschnitts zu beachten
* Welche Nebengebühren nach § 15 zählen, ist Eingabe.

Mutation: 94 von 95 gültigen Mutanten getötet. Der Überlebende vertauscht zwei Summanden (`basisSechstel`) und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13d, 13e GehG 1956, VwGH Ra 2023/12/0009 | `gehg_beschaeftigungsverbot_betrag`, `gehg_ersatzleistung_ausmass`, `gehg_ersatzbetrag_je_stunde`

namespace AustrianLawLean.GehG.Ausscheiden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege

/-! ## Beschäftigungsverbot nach MSchG (§ 13d) -/

/-- Angaben zum Anspruch während des Beschäftigungsverbots. Beträge in Cent je vollem Kalendermonat. -/
structure Mutterschutzfall where
  /-- Bundesbeamtin des Dienststandes, die am 31. Dezember 2010 kein Dienstverhältnis zum Bund hatte. -/
  neuesRecht : Bool
  /-- Für den Tag gilt ein Beschäftigungsverbot nach § 3 Abs 1 bis 3 oder § 5 Abs 1 MSchG. -/
  beschaeftigungsverbot : Bool
  /-- Durchschnitt der Zahlungen des Abs 2 für den zwölften, elften und zehnten Kalendermonat vor dem errechneten Geburtstermin (mit den Ersatzmonaten
      nach Abs 3). -/
  durchschnitt12bis10 : Nat
  /-- Durchschnitt der Monatsbezüge der letzten drei durchgehend bezogenen Kalendermonate vor dem Verbot; `none`: keiner war durchgehend. -/
  durchschnittLetzteDrei : Option Nat
  /-- Die Hälfte des dem Beschäftigungsausmaß entsprechenden Teils des niedrigsten Gehalts der Verwendungs- oder Gehaltsgruppe. -/
  halbesMindestgehalt : Nat
  /-- Es besteht ein Anspruch auf laufende Barleistungen eines Sozialversicherungsträgers (Abs 4 Satz 3). -/
  barleistungen : Bool

/-- § 13d Abs 1 Satz 1, Abs 4 GehG: Der monatliche Betrag während des Beschäftigungsverbots; `none`: nicht zu bestimmen. Ohne durchgehenden Monat die Hälfte
    des Mindestgehalts (Satz 2), bei Barleistungen nichts. Sonst der höhere der beiden Durchschnitte, mindestens die Hälfte des Mindestgehalts.
    **Lesart:** Ob die Untergrenze auch gilt, wenn der Durchschnitt nach Abs 1 schon der höhere ist, sagt der Satz nicht eindeutig (`none` in diesem Fall, wenn
    er unter ihr liegt). Ob der Ausschluss bei Barleistungen den ganzen § 13d trifft, ist offen (`none`).
    @key p13d/abs1/satz1 @key p13d/abs4/satz1 @key p13d/abs4/satz2 @key p13d/abs4/satz3 -/
def beschaeftigungsverbotBetrag (f : Mutterschutzfall) : Option Nat :=
  if !f.neuesRecht || !f.beschaeftigungsverbot then none
  else match f.durchschnittLetzteDrei with
    | none => if f.barleistungen then some 0 else some f.halbesMindestgehalt
    | some d =>
      if f.barleistungen then none
      else if f.durchschnitt12bis10 < d then some (max d f.halbesMindestgehalt)
      else if f.halbesMindestgehalt ≤ f.durchschnitt12bis10 then some f.durchschnitt12bis10 else none

/-- Muster: 2 900 Euro Durchschnitt 12 bis 10, 3 000 Euro die letzten drei Monate. -/
def musterMutter : Mutterschutzfall :=
  { neuesRecht := true, beschaeftigungsverbot := true, durchschnitt12bis10 := 290000, durchschnittLetzteDrei := some 300000,
    halbesMindestgehalt := 120000, barleistungen := false }

/-- Befund (alle Zweige): Der höhere Durchschnitt gilt; ohne durchgehenden Monat das halbe Mindestgehalt; mit Barleistungen in diesem Fall nichts,
    sonst offen. -/
theorem gehg_beschaeftigungsverbot_betrag :
    beschaeftigungsverbotBetrag musterMutter = some 300000 ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnitt12bis10 := 320000 } = some 320000 ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnitt12bis10 := 90000, durchschnittLetzteDrei := some 100000 } = some 120000 ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnitt12bis10 := 110000, durchschnittLetzteDrei := some 100000 } = none ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnittLetzteDrei := none } = some 120000 ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnittLetzteDrei := none, barleistungen := true } = some 0 ∧
    beschaeftigungsverbotBetrag { musterMutter with barleistungen := true } = none ∧
    beschaeftigungsverbotBetrag { musterMutter with neuesRecht := false } = none ∧
    beschaeftigungsverbotBetrag { musterMutter with beschaeftigungsverbot := false } = none ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnitt12bis10 := 100000, durchschnittLetzteDrei := some 100000 } = none ∧
    beschaeftigungsverbotBetrag { musterMutter with durchschnitt12bis10 := 120000, durchschnittLetzteDrei := some 100000 } = some 120000 := by decide

/-- § 13d Abs 2 Z 1 bis 6 GehG: Die zu berücksichtigenden Zahlungen eines Monats in Cent.
    @key p13d/abs2/satz1 @key p13d/abs2/z1 @key p13d/abs2/z2 @key p13d/abs2/z3 @key p13d/abs2/z4 @key p13d/abs2/z5 @key p13d/abs2/z6 -/
def zahlungenEinesMonats (monatsbezug kinderzuschuss vertretung nebengebuehrenZ4 verguetungenStatt sonderverguetungen : Nat) : Nat :=
  monatsbezug + kinderzuschuss + vertretung + nebengebuehrenZ4 + verguetungenStatt + sonderverguetungen

/-- § 13d Abs 1 Satz 2 GehG: Gilt das Verbot nur einen Teil des Monats, gebühren Durchschnittsbetrag und Bezüge je anteilig (`teiler`: Tage des Monats,
    der Text nennt sie nicht).
    @key p13d/abs1/satz2 -/
def monatsbetragAnteilig (durchschnittsbetrag bezuege verbotTage teiler : Nat) : Option Nat :=
  if teiler = 0 || teiler < verbotTage then none
  else some (rundeKaufm (durchschnittsbetrag * verbotTage + bezuege * (teiler - verbotTage)) teiler)

/-- § 13d Abs 5 GehG: Für die Sonderzahlung gilt während des Verbots der Durchschnittsbetrag der Monatsbezüge (Z 1) oder der Betrag nach Abs 4 als
    Monatsbezug.
    @key p13d/abs5 -/
def sonderzahlungImVerbot (durchschnittMonatsbezuege : Nat) (tageVoll tageQuartal : Nat) : Nat :=
  sonderzahlung durchschnittMonatsbezuege tageVoll tageQuartal

example : zahlungenEinesMonats 300000 1560 2000 5000 3000 400 = 311960 ∧ monatsbetragAnteilig 300000 320000 15 30 = some 310000 ∧
    monatsbetragAnteilig 300000 320000 30 30 = some 300000 ∧ monatsbetragAnteilig 300000 320000 31 30 = none ∧
    monatsbetragAnteilig 300000 320000 0 0 = none ∧
    sonderzahlungImVerbot 300000 92 92 = 150000 ∧ sonderzahlungImVerbot 300000 46 92 = 75000 := by decide

/-! ## Urlaubsersatzleistung (§ 13e) -/

/-- § 13e Abs 3 Satz 4 GehG: Bei Richterinnen und Richtern ist die Wochendienstzeit bei Vollauslastung 40 Stunden, bei Teilauslastung der entsprechende
    Teil (Minuten).
    @key p13e/abs3/satz4 -/
def wochenMinutenRichter (auslastungProzent : Nat) : Nat := 2400 * auslastungProzent / 100

example : wochenMinutenRichter 100 = 2400 ∧ wochenMinutenRichter 50 = 1200 := by decide

/-- Angaben zur Ersatzleistung für ein Kalenderjahr (bei Lehrpersonen Schuljahr). Zeiten in Minuten. -/
structure Urlaubsjahr where
  /-- Durchschnittliches Beschäftigungsausmaß des Jahres als Wochendienstzeit in Minuten (Vollzeit 2400). -/
  wochenMinuten : Nat
  /-- Tage der Dienstzeit im Kalenderjahr. -/
  dienstTage : Nat
  /-- Tage des Kalenderjahres. -/
  jahrTage : Nat
  /-- Laufendes Kalenderjahr (dann aliquot nach der Dienstzeit). -/
  laufendesJahr : Bool
  /-- Aus diesem Jahr verbraucht. -/
  verbraucht : Nat
  /-- Abs 4 Satz 2: Zeit einer Beurlaubung nach § 14 Abs 7 BDG, die abzuziehen ist (nicht abzuziehen: verhindert oder Dienstunfähigkeit festgestellt). -/
  beurlaubung : Nat
  /-- Abs 2: Trotz rechtzeitigen Hinwirkens der Vorgesetzten nicht verbraucht, obwohl der Verbrauch möglich gewesen wäre. -/
  trotzHinwirkenNichtVerbraucht : Nat
  /-- Abs 1 und Abs 3 Satz 1: Der Urlaub des Jahres ist nach § 69 BDG verfallen (dann nichts). -/
  verfallen : Bool

/-- § 13e Abs 1 bis 4 GehG: Ersatzleistungsfähige Minuten als Bruch (Zähler, Nenner): Vierfaches der Wochendienstzeit (laufendes Jahr: mal
    Dienstzeit durch Jahr; nichts, wenn der Urlaub verfallen ist), vermindert um Verbrauch, abzuziehende Beurlaubung und die trotz Hinwirkens nicht verbrauchten Teile; nie negativ.
    **Lesart:** Die Teile des Abs 2 mindern das ersatzleistungsfähige Ausmaß. Zählt man sie zuerst auf den Urlaub an, der über das Vierfache
    hinausgeht, bleibt mehr; der Text entscheidet das nicht.
    @key p13e/abs2 @key p13e/abs3/satz1 @key p13e/abs3/satz2 @key p13e/abs3/satz3 @key p13e/abs4/satz1 @key p13e/abs4/satz2
    @key p13e/abs4/z1 @key p13e/abs4/z2 -/
def ersatzMinuten (j : Urlaubsjahr) : Nat × Nat :=
  let nenner := if j.laufendesJahr then j.jahrTage else 1
  let anspruch := 4 * j.wochenMinuten * (if j.laufendesJahr then j.dienstTage else 1)
  if j.verfallen then (0, nenner)
  else (anspruch - (j.verbraucht + j.beurlaubung + j.trotzHinwirkenNichtVerbraucht) * nenner, nenner)

/-- Muster: laufendes Jahr, Vollzeit, halbes Jahr, 20 Stunden verbraucht. -/
def musterJahr : Urlaubsjahr :=
  { wochenMinuten := 2400, dienstTage := 181, jahrTage := 365, laufendesJahr := true, verbraucht := 1200, beurlaubung := 0,
    trotzHinwirkenNichtVerbraucht := 0, verfallen := false }

/-- Befund: Das Ausmaß ist höchstens das Vierfache der Wochendienstzeit; was verbraucht ist, zählt nicht mehr. -/
theorem gehg_ersatzleistung_ausmass :
    ersatzMinuten musterJahr = (9600 * 181 - 1200 * 365, 365) ∧ ersatzMinuten { musterJahr with laufendesJahr := false } = (8400, 1) ∧
    ersatzMinuten { musterJahr with laufendesJahr := false, beurlaubung := 100, trotzHinwirkenNichtVerbraucht := 300 } = (8000, 1) ∧
    ersatzMinuten { musterJahr with verbraucht := 100000 } = (0, 365) ∧
    ersatzMinuten { musterJahr with verfallen := true } = (0, 365) ∧
    ersatzMinuten { musterJahr with laufendesJahr := false, verfallen := true } = (0, 1) := by decide

/-- § 13e Abs 5 Satz 3, Z 1 bis 4 GehG: Bemessungsgrundlage in Sechstelcent: voller Monatsbezug, aliquote Sonderzahlungen (ein Sechstel), Kinderzuschuss und
    die pauschalierten Nebengebühren und Vergütungen, die auch im Urlaub gebührt hätten (`VBG.Urlaub.basisSechstel`). Laufendes Jahr: Bezüge des Monats des
    Ausscheidens; frühere Jahre: Dezember.
    @key p13e/abs5/satz1 @key p13e/abs5/satz2 @key p13e/abs5/satz3 @key p13e/abs5/z1 @key p13e/abs5/z2 @key p13e/abs5/z3 @key p13e/abs5/z4 -/
def bemessungsgrundlageSechstel (monatsbezug kinderzuschuss nebengebuehren : Nat) : Nat :=
  VBG.Urlaub.basisSechstel monatsbezug kinderzuschuss nebengebuehren

/-- § 13e Abs 6 GehG: Ersatzleistung in Cent: je Stunde die Bemessungsgrundlage durch die 4,33fache Wochenstundenzahl nach § 48 Abs 2 BDG (40 Stunden).
    `minuten` und `nenner` aus `ersatzMinuten`. Kaufmännisch gerundet.
    @key p13e/abs6 -/
def ersatzBetrag (grundlageSechstel : Nat) (m : Nat × Nat) : Nat :=
  rundeKaufm (grundlageSechstel * m.1 * 100) (6 * 433 * 40 * 60 * m.2)

/-- Befund: Bei 6 000 Euro Grundlage und 40 Stunden ergibt sich die Ersatzleistung aus dem Stundensatz Grundlage durch 173,2. -/
theorem gehg_ersatzbetrag_je_stunde :
    ersatzBetrag (6 * 600000) (2400, 1) = 138568 ∧ ersatzBetrag (6 * 600000) (0, 1) = 0 ∧ ersatzBetrag (6 * 600000) (4800, 2) = 138568 := by decide

/-- Urlaubsersatzleistung und Ausschluss des Anspruchs (Abs 1 und 8). -/
inductive Ersatzanspruch where
  | gebuehrt
  | erben
  | gebuehrtNicht
  deriving DecidableEq, Repr

/-- § 13e Abs 1 und 8 GehG: Anlässlich des Ausscheidens aus dem Dienststand oder Dienstverhältnis, außer bei unmittelbarer Übernahme in ein anderes
    Bundesdienstverhältnis; endet es durch Tod, den Erbinnen und Erben. `none`: kein Ausscheiden (Beamtinnen und Beamte des Bundes).
    @key p13e/abs1 @key p13e/abs8 -/
def anspruch (beamter scheidetAus uebernahmeZumBund durchTod : Bool) : Option Ersatzanspruch :=
  if !beamter || !scheidetAus then none
  else if uebernahmeZumBund then some .gebuehrtNicht
  else if durchTod then some .erben else some .gebuehrt

example : anspruch true true false false = some .gebuehrt ∧ anspruch true true false true = some .erben ∧
    anspruch true true true false = some .gebuehrtNicht ∧ anspruch true false false false = none ∧ anspruch false true false false = none := by decide

/-- § 13e Abs 7 Z 1 bis 3 und Schlussteil GehG: Bei Lehrpersonen ist vom Ausmaß (Schuljahr, Lehrverpflichtung als Wochendienstzeit, volle = 40 Stunden) jeder
    Werktag der Hauptferien oder schulfreie Tag nach § 2 Abs 4 SchZG abzuziehen, außer Dienst war zu leisten oder die Lehrperson war verhindert; Samstage nur
    bei vorgesehenem Samstagunterricht.
    @key p13e/abs7/satz1 @key p13e/abs7/z1 @key p13e/abs7/z2/satz1 @key p13e/abs7/z2/satz2 @key p13e/abs7/z3/satz1 @key p13e/abs7/z3/satz2
    @key p13e/abs7/z3/lita @key p13e/abs7/z3/litb @key p13e/abs7/s1 -/
def ferientagAbzuziehen (werktag samstag samstagunterricht dienstLeistung verhindert : Bool) : Bool :=
  werktag && !dienstLeistung && !verhindert && (!samstag || samstagunterricht)

example : ferientagAbzuziehen true false false false false = true ∧ ferientagAbzuziehen false false false false false = false ∧
    ferientagAbzuziehen true false false true false = false ∧ ferientagAbzuziehen true false false false true = false ∧
    ferientagAbzuziehen true true false false false = false ∧ ferientagAbzuziehen true true true false false = true := by decide

/-- § 13e Abs 9 GehG: Vor der Kundmachung von BGBl I 64/2016 ohne die Z 2 bis 4 bemessene Ersatzleistungen werden nur auf Antrag neu bemessen.
    @key p13e/abs9 -/
def neubemessungAbs9 (altOhneZ2bis4 antrag : Bool) : Bool := altOhneZ2bis4 && antrag

/-- § 13e Abs 10 Z 1 bis 3 GehG: Auf Antrag neu zu bemessen: vor dem 1. Jänner 2017 rechtskräftig entschieden, aus einem der Gründe des Abs 2 in der
    damaligen Fassung abgelehnt, und in den zwölf Wochen vor dem Ausscheiden ganz oder teilweise durch Krankheit, Unfall oder Gebrechen verhindert.
    @key p13e/abs10/satz1 @key p13e/abs10/z1 @key p13e/abs10/z2 @key p13e/abs10/z3 -/
def neubemessungAbs10 (antrag rechtskraeftigVor2017 abgelehntNachAbs2Alt verhindertInZwoelfWochen : Bool) : Bool :=
  antrag && rechtskraeftigVor2017 && abgelehntNachAbs2Alt && verhindertInZwoelfWochen

example : neubemessungAbs9 true true = true ∧ neubemessungAbs9 true false = false ∧ neubemessungAbs9 false true = false ∧
    neubemessungAbs10 true true true true = true ∧ neubemessungAbs10 false true true true = false ∧ neubemessungAbs10 true false true true = false ∧
    neubemessungAbs10 true true false true = false ∧ neubemessungAbs10 true true true false = false := by decide

end AustrianLawLean.GehG.Ausscheiden
