import AustrianLawLean.GSVG.UebergangLeistung
import AustrianLawLean.GSVG.UebergangSchluss
import AustrianLawLean.BSVG.Ausnahmen

/-!
# BSVG: Übergangsbestimmungen zur Versicherungspflicht und Beitragsgrundlage (§§ 244 bis 400)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 244 (`NOR40006359`),
§ 247 (`NOR40027162`), § 262 bis § 294 (Übergänge zur Krankenversicherungsausnahme), § 307 (`NOR40105294`), § 337
(`NOR40275092`), § 338 (`NOR40200490`), § 363 (`NOR40280108`), § 366 (`NOR40211484`), § 400 (`NOR40250318`).
BGBl. I Nr. 146/2026 und 147/2026 ändern keine dieser Bestimmungen. Weiters BSVG § 262 (`NOR40043412`), § 263 (`NOR40027163`), § 277 (`NOR40022709`), § 279 (`NOR40022100`), § 294 (`NOR40088833`), § 337 (`NOR40275092`), § 373 (`NOR40225021`).

Personenkreis: Personen, deren Versicherung oder Ausnahme am genannten Stichtag bestand. Jede Funktion nennt ihn; für andere
sagt sie nichts.

Zitate:
* **§ 244 Abs 2 BSVG:** „bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für einen am
  31. August 1992 bestandenen Leistungsanspruch gegeben sind.“
* **§ 247 Abs 16 BSVG:** „solange der land(forst)wirtschaftliche Betrieb zum 31. Dezember 1991 auf gemeinsame Rechnung und Gefahr
  geführt wird und einer der Ehegatten nach § 2a Abs. 1 und 2 pflichtversichert ist.“
* **§ 277 Abs 5 BSVG:** „bleiben nur dann ausgenommen, wenn auf sie eine der Voraussetzungen des § 24b zutrifft.“
* **§ 279 Abs 4 BSVG:** „bleiben pflichtversichert, solange jener Sachverhalt unverändert bleibt“
* **§ 294 Abs 4 BSVG:** „sofern die für den Betrieb maßgebliche Beitragsgrundlage den Betrag von 1 015 € nicht übersteigt.“
* **§ 337 Abs 1 BSVG:** „bleiben weiterhin aus der Kranken- und Pensionsversicherung ausgenommen, solange nicht eine flächenmäßige
  Vergrößerung der am 31. März 2018 bewirtschafteten Betriebsfläche erfolgt.“
* **§ 400 Abs 2 BSVG:** „Die Aufrechterhaltung der Pflichtversicherung kann zum Letzten eines jeden Kalendermonats widerrufen
  werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage zu §§ 279 und 337 BSVG (VwGH, 1. Jänner 2027): zu § 337 kein Rechtssatz. VwGH 2008/08/0207 zu § 279 Abs 4: »Im
vorliegenden Fall bestand keine Pflichtversicherung am 31. Dezember 2001. § 279 Abs. 4 BSVG ist daher im Beschwerdefall nicht
anzuwenden.« Das Modell verlangt für Abs 4 die Versicherung am Stichtag (`altstand279`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 262 Abs 3 setzt Ausnahmen am 31. Dezember 1998 voraus und stellt auf den Sachverhalt ab, der am 31. Dezember 1997 maßgeblich
  war. Die Eingabe `sachverhaltUnveraendert` meint diesen Sachverhalt.
* § 338 fehlt der Satz des § 337, dass die Änderung eines ideellen Anteils einer flächenmäßigen Änderung gleichzuhalten ist. Ob
  die Änderung eines ideellen Anteils die alte Unfallversicherungs-Regel beendet, ist offen.

## Befunde

* **Vergrößerung ab 100 Euro Ertragswert beendet die Ausnahme (`bsvg_337_schwelle`):** Bei 99,99 Euro bleibt sie.
* **Der Widerruf nach § 400 wirkt nur zum Monatsletzten (`bsvg_400_widerruf`).**

## Annahmen

* Ob eine Fläche oder ein Sachverhalt unverändert ist, ist eine Eingabe.
* Beträge in Cent.

## Nicht modelliert

@nicht-modelliert p244/abs1: Inkrafttreten der Novelle 1992
@nicht-modelliert p244/abs3: § 119 Abs 2 Z 1 für ältere Versicherungsfälle (Fristen 1992, längst abgelaufen)
@nicht-modelliert p244/abs4: alte Fassung des § 119 für damals anhängige Fälle
@nicht-modelliert p247/abs15: Befreiung 1992 (Antrag bis Ende 1993, 45. Lebensjahr am 1. Jänner 1992); die Betroffenen sind heute mindestens 80, Wirkung nur für alte Beitragszeiten
@nicht-modelliert p247/abs17: Befreiung 1993 (Antrag bis Ende 1993, 45. Lebensjahr am 1. Juli 1993); ebenso nur für alte Beitragszeiten
@nicht-modelliert p252/abs1: Inkrafttreten der Novelle 1995
@nicht-modelliert p252/abs2-3: Befreiung und Ausnahme 1995 (Antrag bis Ende 1995, 45 Jahre vor April 1995); heute mindestens 76 Jahre, wirkt nur für alte Zeiten
@nicht-modelliert p255/abs20: nachträgliche Befreiung nach § 252 Abs 2 bis Ende 1996
@nicht-modelliert p307/abs4: Angehörige unter 27 Jahren am 30. Juni 2007, längstens bis Ende 2010; abgelaufen
@nicht-modelliert p337/abs1/satz2: gleiche Regel für die Grenze des § 4 Abs 6 Z 2 APG bei Bezieherinnen und Beziehern einer Korridor-, Schwerarbeits- oder vorzeitigen Alterspension; Grenze nicht gerechnet
@nicht-modelliert p363/abs1-3: Inkrafttreten der Novelle 2018; keine Dauerregel
@nicht-modelliert p366/abs1-2: Inkrafttreten und Außerkrafttreten 2019
@nicht-modelliert p400/abs1: Änderungen der Einheitswerte aus der Hauptfeststellung 2023 zählen erst ab 2024; Zeiten davor sind abgerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244, 247, 262, 263, 277, 279, 294, 307, 337, 338, 363, 366, 400 BSVG | `bsvg_337_schwelle`, `bsvg_400_widerruf`, `bsvg_294_grenze`

namespace AustrianLawLean.BSVG.UebergangVersicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Angehörige -/

/-- § 244 Abs 2: Anspruch auf Leistungen der Krankenversicherung für Angehörige vom 31. August 1992, die nach der Novelle 1992
    nicht mehr Angehörige sind, solange die damaligen Voraussetzungen gegeben sind; `none` für andere. Wie § 257 Abs 2 GSVG.
    @key p244/abs2 -/
def angehoerigeBleibt244 (angehoerig1992 nichtMehrNachNovelle voraussetzungen : Bool) : Option Bool :=
  GSVG.UebergangLeistung.angehoerigeAnspruch angehoerig1992 nichtMehrNachNovelle voraussetzungen

/-- § 307 Abs 3: Bleibt eine nach § 78 Abs 7 Z 1 alt am 30. Juni 2007 anspruchsberechtigte Person, die damals schon 27 Jahre alt
    war, Angehörige? Nur solange sich der Sachverhalt nicht ändert; `none` für Jüngere (dort Abs 4, mit Ende 2010 abgelaufen).
    @key p307/abs3 -/
def angehoerigeBleibt307 (ueber27am30062007 berechtigtAm30062007 sachverhaltUnveraendert : Bool) : Option Bool :=
  if ueber27am30062007 && berechtigtAm30062007 then some sachverhaltUnveraendert else none

/-! ## § 247 Abs 16 und 18: erhöhte Beitragsgrundlage aus Anträgen von 1993 -/

/-- § 247 Abs 16 und 18: Wirkt ein bis Ende 1993 gestellter Antrag auf Erhöhung der Beitragsgrundlage noch? Bis zum Stichtag der
    ersten Pension aus einer Pensionsversicherung, solange die Bedingung besteht: Abs 16 Betrieb auf gemeinsame Rechnung und
    Gefahr wie am 31. Dezember 1991 und ein Ehegatte nach § 2a Abs 1 und 2 pflichtversichert; Abs 18 ein Ehegatte nach § 2a Abs 3
    im Betrieb beschäftigt. Der Antrag ist unwiderruflich.
    @key p247/abs16
    @key p247/abs18 -/
def erhoehungWirkt247 (antragBis1993 : Bool) (pensionZuerkannt : Bool) (bedingungBesteht : Bool) : Bool :=
  antragBis1993 && !pensionZuerkannt && bedingungBesteht

/-! ## Krankenversicherung: fortbestehende Ausnahmen -/

/-- § 262 Abs 3 mit § 277 Abs 5 und § 294 Abs 4: Bleibt eine am 31. Dezember 1998 nach § 5 Abs 2 Z 4 oder als Ehegattin oder
    Ehegatte nach Z 2 ausgenommene Person ausgenommen? Nur bei unverändertem Sachverhalt (Pensionsanfall und Arbeitslosengeld
    zählen nicht als Änderung), wenn § 24b auf sie zutrifft und, ab Oktober 2004, die Beitragsgrundlage des Betriebs 1 015 Euro
    nicht übersteigt (Sachverhalt vom 30. Mai 2004). Das Ergebnis `false` heißt: diese Übergangsregel hält die Ausnahme nicht.
    @key p262/abs3
    @key p277/abs5
    @key p294/abs4 -/
def ausnahmeBleibt262 (ausgenommen1998 sachverhaltUnveraendert trifft24b : Bool) (beitragsgrundlageCent : Nat) : Bool :=
  ausgenommen1998 && sachverhaltUnveraendert && trifft24b && decide (beitragsgrundlageCent ≤ 101500)

/-- § 263 Abs 4: Bleibt eine Pensionsbezieherin oder ein Pensionsbezieher (BSVG), am 31. Dezember 1999 nach § 5 Abs 2 Z 2 oder 3
    ausgenommen, ausgenommen? Solange der Sachverhalt vom 31. Dezember 1999 unverändert ist.
    @key p263/abs4 -/
def ausnahmeBleibt263 (bsvgPension ausgenommen1999 sachverhaltUnveraendert : Bool) : Bool :=
  bsvgPension && ausgenommen1999 && sachverhaltUnveraendert

/-! ## § 279 Abs 3 und 4: Versicherungsgrenze von 2001 -/

/-- § 279 Abs 3 und 4: Wie steht die Pflichtversicherung, solange der Sachverhalt vom 31. Dezember 2001 unverändert ist?
    Abs 4 betrifft die Grenze des § 3 Abs 2 und damit nur die Unfallversicherung (`unfall`): `some true`, wer nach der alten Grenze
    versichert war. Abs 3 betrifft nur die Kranken- und Pensionsversicherung: `some false`, wer erst durch die Grenze von
    1 500 Euro einbezogen würde. `none`: nach einer Änderung oder in anderen Fällen gilt die allgemeine Regel.
    @key p279/abs3
    @key p279/abs4 -/
def altstand279 (unfall versichert2001 wuerdeNeuEinbezogen sachverhaltUnveraendert : Bool) : Option Bool :=
  if !sachverhaltUnveraendert then none
  else if unfall then (if versichert2001 then some true else none)
  else if wuerdeNeuEinbezogen then some false
  else none

/-! ## §§ 337 und 338: Hauptfeststellung 2014 -/

/-- § 337 Abs 1: Bleibt eine am 31. März 2018 nicht in KV und PV pflichtversicherte Person, die nur durch die Hauptfeststellung
    2014 die Grenze von 1 500 Euro erreicht, ausgenommen? Bis die am 31. März 2018 bewirtschaftete Fläche um mindestens 100 Euro
    Ertragswert vergrößert wird (gleich die Erhöhung des ideellen Anteils). `vergroesserungCent`: Ertragswert dieser Vergrößerung.
    @key p337/abs1/satz1
    @key p337/abs1/satz3
    @key p337/abs1/satz4 -/
def bleibtAusgenommen337 (versichert2018 nurHauptfeststellung : Bool) (vergroesserungCent : Nat) : Bool :=
  !versichert2018 && nurHauptfeststellung && decide (vergroesserungCent < 10000)

/-- § 337 Abs 1a: Unterbleibt die Umwandlung einer Erwerbsunfähigkeits- oder Invaliditätspension in eine Anteilspension? Wenn die
    Einkommensgrenze nur durch die Hauptfeststellung 2014 erreicht wird und die Fläche nicht vergrößert wurde.
    @key p337/abs1a -/
def keineUmwandlung337 (nurHauptfeststellung : Bool) (vergroesserungCent : Nat) : Bool :=
  nurHauptfeststellung && decide (vergroesserungCent < 10000)

/-- § 337 Abs 2: Bleibt eine am 31. März 2018 in KV und PV pflichtversicherte Person, die die Grenze nur durch die
    Hauptfeststellung unterschreitet, versichert? Auf Antrag bis 31. Dezember 2019, bis die Fläche um mindestens 100 Euro
    Ertragswert verringert wird (gleich die Verringerung des ideellen Anteils).
    @key p337/abs2 -/
def bleibtVersichert337 (versichert2018 nurHauptfeststellung : Bool) (antrag : Option Datum) (verringerungCent : Nat) : Bool :=
  versichert2018 && nurHauptfeststellung && (antrag.any fun a => a.le ⟨2019, 12, 31⟩) && decide (verringerungCent < 10000)

/-- § 338 Abs 1: wie § 337 Abs 1 in der Unfallversicherung (Grenze 150 Euro). `offen`, wenn nur ein ideeller Anteil erhöht wurde.
    @key p338/abs1 -/
def bleibtAusgenommenUV338 (versichert2018 nurHauptfeststellung : Bool) (vergroesserungCent : Nat)
    (ideellerAnteilErhoeht : Bool) : Wertung :=
  if versichert2018 || !nurHauptfeststellung || decide (10000 ≤ vergroesserungCent) then nein
  else if ideellerAnteilErhoeht then offen
  else ja

/-- § 338 Abs 2: wie § 337 Abs 2 in der Unfallversicherung (Antrag bis Ende 2019).
    @key p338/abs2 -/
def bleibtVersichertUV338 (versichert2018 nurHauptfeststellung : Bool) (antrag : Option Datum) (verringerungCent : Nat)
    (ideellerAnteilVerringert : Bool) : Wertung :=
  if !(versichert2018 && nurHauptfeststellung && antrag.any (fun a => a.le ⟨2019, 12, 31⟩)) ||
      decide (10000 ≤ verringerungCent) then nein
  else if ideellerAnteilVerringert then offen
  else ja

/-! ## § 363 Abs 5, § 366 Abs 3 und § 400 Abs 2 -/

/-- § 363 Abs 5: Wer sich vor Verlautbarung des Gesetzes wegen der Hauptfeststellung 2014/2015 an- oder abgemeldet hat, bleibt
    versichert (`some true`) oder ausgenommen (`some false`), solange sich der Sachverhalt nicht ändert; sonst `none`.
    `abgemeldetStattAngemeldet` unterscheidet die beiden Fälle.
    @key p363/abs5 -/
def altstand363 (vorVerlautbarung nurHauptfeststellung abgemeldetStattAngemeldet sachverhaltUnveraendert : Bool) : Option Bool :=
  if vorVerlautbarung && nurHauptfeststellung && sachverhaltUnveraendert then some (!abgemeldetStattAngemeldet) else none

/-- § 366 Abs 3: Gelten für die Erstattung von Beiträgen die §§ 33c und 118b in der Fassung vom 31. Dezember 2019? Für vor 2019
    entrichtete, außer sie wurden mit späteren für dasselbe Jahr entrichtet. Wie § 373 Abs 3 GSVG.
    @key p366/abs3 -/
def altesErstattungsrecht366 (entrichtet : Datum) (mitSpaeterenFuerDasJahr : Bool) : Bool :=
  GSVG.UebergangSchluss.altesRecht373 entrichtet mitSpaeterenFuerDasJahr

/-- § 400 Abs 2: Besteht die Pflichtversicherung am Tag `tag` kraft des Antrags fort? Nur wer am 31. Dezember 2023 versichert war,
    die Grenze nur durch die Hauptfeststellung 2023 unterschreitet und bis 31. Dezember 2024 beantragt hat; ein Widerruf wirkt zum
    Letzten eines Monats (`widerrufZum`). Für Tage vor 2024 sagt die Funktion nichts Eigenes (`false`).
    @key p400/abs2 -/
def aufrecht400 (versichert2023 nurHauptfeststellung : Bool) (antrag widerrufZum : Option Datum) (tag : Datum) : Bool :=
  versichert2023 && nurHauptfeststellung && (antrag.any fun a => a.le ⟨2024, 12, 31⟩) &&
    Datum.le ⟨2024, 1, 1⟩ tag && (widerrufZum.all fun w => tag.le w)

/-! ## § 373 Abs 3: Anteil des Bundes beim Kind mit angehobener Beitragsgrundlage -/

/-- § 373 Abs 3: Beitragsgrundlage in Cent, deren Pensionsversicherungsbeitrag für ein nach § 2 Abs 1 Z 2 versichertes Kind der
    Bund allein trägt: der Unterschied zwischen der Hälfte (seit 2020) und einem Drittel der Beitragsgrundlage der
    Betriebsführerin oder des Betriebsführers (Rundung auf volle Cent: abwärts).
    @key p373/abs3 -/
def bundBasis373 (bglBetriebsfuehrerCent : Nat) : Nat := bglBetriebsfuehrerCent / 2 - bglBetriebsfuehrerCent / 3

theorem bsvg_373_anteil : bundBasis373 600000 = 100000 ∧ bundBasis373 100000 = 16667 := by decide

/-! ## Sätze -/

/-- § 337: Bei 99,99 Euro Ertragswert bleibt die Ausnahme, bei 100 Euro nicht; in der Versicherungsrichtung ebenso. -/
theorem bsvg_337_schwelle :
    bleibtAusgenommen337 false true 9999 = true ∧ bleibtAusgenommen337 false true 10000 = false ∧
    bleibtAusgenommen337 true true 0 = false ∧ bleibtAusgenommen337 false false 0 = false ∧
    keineUmwandlung337 true 9999 = true ∧ keineUmwandlung337 true 10000 = false ∧ keineUmwandlung337 false 0 = false ∧
    bleibtVersichert337 true true (some ⟨2019, 12, 31⟩) 9999 = true ∧
    bleibtVersichert337 true true (some ⟨2020, 1, 1⟩) 0 = false ∧ bleibtVersichert337 true true none 0 = false ∧
    bleibtVersichert337 true true (some ⟨2019, 1, 1⟩) 10000 = false ∧
    bleibtVersichert337 false true (some ⟨2019, 1, 1⟩) 0 = false ∧
    bleibtVersichert337 true false (some ⟨2019, 1, 1⟩) 0 = false := by decide

/-- § 338: Ideeller Anteil ohne eigene Regel ergibt offen; die Flächenschwelle entscheidet zuerst. -/
theorem bsvg_338_anteil :
    bleibtAusgenommenUV338 false true 0 false = ja ∧ bleibtAusgenommenUV338 false true 9999 true = offen ∧
    bleibtAusgenommenUV338 false true 10000 true = nein ∧ bleibtAusgenommenUV338 true true 0 false = nein ∧
    bleibtAusgenommenUV338 false false 0 false = nein ∧
    bleibtVersichertUV338 true true (some ⟨2019, 12, 31⟩) 9999 false = ja ∧
    bleibtVersichertUV338 true true (some ⟨2019, 12, 31⟩) 0 true = offen ∧
    bleibtVersichertUV338 true true (some ⟨2020, 1, 1⟩) 0 false = nein ∧
    bleibtVersichertUV338 true true (some ⟨2019, 1, 1⟩) 10000 false = nein ∧
    bleibtVersichertUV338 false true (some ⟨2019, 1, 1⟩) 0 false = nein ∧
    bleibtVersichertUV338 true false (some ⟨2019, 1, 1⟩) 0 false = nein := by decide

/-- § 400 Abs 2: Antrag bis Ende 2024; ein Widerruf zum 31. März 2027 wirkt ab April. -/
theorem bsvg_400_widerruf :
    aufrecht400 true true (some ⟨2024, 12, 31⟩) none ⟨2027, 1, 1⟩ = true ∧
    aufrecht400 true true (some ⟨2025, 1, 1⟩) none ⟨2027, 1, 1⟩ = false ∧
    aufrecht400 true true (some ⟨2024, 5, 1⟩) (some ⟨2027, 3, 31⟩) ⟨2027, 3, 31⟩ = true ∧
    aufrecht400 true true (some ⟨2024, 5, 1⟩) (some ⟨2027, 3, 31⟩) ⟨2027, 4, 1⟩ = false ∧
    aufrecht400 true true (some ⟨2024, 5, 1⟩) none ⟨2024, 1, 1⟩ = true ∧
    aufrecht400 true true (some ⟨2024, 5, 1⟩) none ⟨2023, 12, 31⟩ = false ∧
    aufrecht400 false true (some ⟨2024, 5, 1⟩) none ⟨2027, 1, 1⟩ = false ∧
    aufrecht400 true false (some ⟨2024, 5, 1⟩) none ⟨2027, 1, 1⟩ = false := by decide

/-- § 294 Abs 4: Die alte Ausnahme bleibt nur bis 1 015 Euro Beitragsgrundlage. -/
theorem bsvg_294_grenze :
    ausnahmeBleibt262 true true true 101500 = true ∧ ausnahmeBleibt262 true true true 101501 = false ∧
    ausnahmeBleibt262 true true false 0 = false ∧ ausnahmeBleibt262 true false true 0 = false ∧
    ausnahmeBleibt262 false true true 0 = false ∧
    ausnahmeBleibt263 true true true = true ∧ ausnahmeBleibt263 false true true = false ∧
    ausnahmeBleibt263 true false true = false ∧ ausnahmeBleibt263 true true false = false := by decide

theorem bsvg_uebergang_versicherung_beispiele :
    angehoerigeBleibt244 true true true = some true ∧ angehoerigeBleibt244 true true false = some false ∧
    angehoerigeBleibt244 true false true = none ∧ angehoerigeBleibt307 true true true = some true ∧
    angehoerigeBleibt307 true true false = some false ∧ angehoerigeBleibt307 false true true = none ∧
    angehoerigeBleibt307 true false true = none ∧ erhoehungWirkt247 true false true = true ∧
    erhoehungWirkt247 false false true = false ∧ erhoehungWirkt247 true true true = false ∧
    erhoehungWirkt247 true false false = false ∧ altstand279 true true false true = some true ∧
    altstand279 false true true true = some false ∧ altstand279 true false true true = none ∧
    altstand279 false true false true = none ∧ altstand279 true true true false = none ∧
    altstand279 false true true false = none ∧
    altstand363 true true true true = some false ∧ altstand363 true true false true = some true ∧
    altstand363 false true true true = none ∧ altstand363 true false true true = none ∧
    altstand363 true true true false = none ∧
    altesErstattungsrecht366 ⟨2018, 12, 31⟩ false = true ∧ altesErstattungsrecht366 ⟨2019, 1, 1⟩ false = false := by decide

/-- Die fortbestehende Ausnahme füllt die Eingabe `altAusnahme` des § 5. -/
theorem bsvg_ausnahme_p5 :
    Ausnahmen.ausgenommenNachP5 (some .kranken) nein false false false (ausnahmeBleibt262 true true true 90000) = ja ∧
    Ausnahmen.ausgenommenNachP5 (some .kranken) nein false false false (ausnahmeBleibt262 true true true 101501) = nein := by
  decide

end AustrianLawLean.BSVG.UebergangVersicherung
