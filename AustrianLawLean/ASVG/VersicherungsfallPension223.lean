import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pensionsversicherung: Versicherungsfall und Stichtag (§§ 221 bis 223 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 221 (`NOR12093718`),
§ 222 (`NOR40276437`), § 223 (`NOR40134256`).

Zitate:
* **§ 223 Abs 1 Z 1 ASVG:** „bei Leistungen aus den Versicherungsfällen des Alters mit der Erreichung des Anfallsalters;“
* **§ 223 Abs 1 Z 2 lit a ASVG:** „im Falle der Invalidität, Berufsunfähigkeit oder Dienstunfähigkeit mit deren Eintritt, wenn
  aber dieser Zeitpunkt nicht feststellbar ist, mit der Antragstellung;“
* **§ 223 Abs 1 Z 3 ASVG:** „bei Leistungen aus dem Versicherungsfall des Todes mit dem Tod.“
* **§ 223 Abs 2 ASVG:** „Der Stichtag für die Feststellung, ob der Versicherungsfall eingetreten ist und auch die anderen
  Anspruchsvoraussetzungen erfüllt sind, sowie in welchem Zweig der Pensionsversicherung und in welchem Ausmaß eine Leistung
  gebührt, ist bei Anträgen auf eine Leistung nach Abs. 1 Z 1 oder 2 der Tag der Antragstellung, wenn dieser auf einen
  Monatsersten fällt, sonst der dem Tag der Antragstellung folgende Monatserste.“ „Bei Anträgen auf eine Leistung nach Abs. 1
  Z 3 ist der Stichtag der Todestag, wenn dieser auf einen Monatsersten fällt, sonst der dem Todestag folgende Monatserste.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) zu ‚ASVG §223‘: 26 Treffer (abgefragt am 29. Dezember 2026), zehn Rechtssätze im Wortlaut gelesen. VwGH und VfGH nicht
abgefragt.
* **OGH RS0110083** (`ECLI:AT:OGH0002:1998:RS0110083`): »Beim Versicherungsfall handelt es sich um eine (primäre)
  Leistungsvoraussetzung der Pensionsversicherung (SSV-NF 8/34, 10 ObS 251/97b, 10 ObS 298/97i), beim Stichtag hingegen um den
  Beurteilungszeitpunkt für das Vorliegen der sog. sekundären Leistungsvoraussetzungen.« Darum führt das Modell beides getrennt.
* **OGH RS0084524** (`ECLI:AT:OGH0002:1989:RS0084524`): »Die Frage, ob eine Leistung der Pensionsversicherung gebührt, ist nach
  den Verhältnissen an dem durch den Versicherungsfall ausgelösten Stichtag zu prüfen.«
* **OGH RS0084543** (`ECLI:AT:OGH0002:1990:RS0084543`): Wer invalid oder im Anfallsalter ist, kann durch den gewählten Antragstag
  zwar nicht den Versicherungsfall, wohl aber den Stichtag bestimmen.
* **OGH RS0084533** (`ECLI:AT:OGH0002:1990:RS0084533`): Entsteht der Anspruch erst während des Verfahrens, wird ein neuer
  Stichtag ausgelöst (zu einer Gesetzesänderung 1988). Das ist hier nicht gerechnet.
* **OGH RS0110084** (`ECLI:AT:OGH0002:1998:RS0110084`): »Nur die primären Leistungsvoraussetzungen sind nach der Rechtslage zum
  Zeitpunkt des Eintrittes des Versicherungsfalles zu beurteilen.« Der erste Satz stammt aus der Rechtsprechung vor der 55.
  ASVG-Novelle (BGBl. I Nr. 138/1998); der zweite Satz (Höhe der Leistung nach der Rechtslage am Stichtag) passt zu ihr.
* **OGH RS0115809** (`ECLI:AT:OGH0002:2001:RS0115809`): »Die zum Stichtag geltende Rechtslage ist der Prüfung aller
  Pensionsanspruchsvoraussetzungen inklusive des Eintritts des Versicherungsfalles zugrunde zu legen.« Die Ausgangsentscheidung
  10 ObS 175/01k sagt, dass die 55. ASVG-Novelle § 223 Abs 2 ab 1. September 1996 authentisch so auslegt und damit die Ansicht
  aus 10 ObS 298/97i überholt hat. Ein offener Widerspruch zu RS0110084 besteht darum nicht. Das Modell rechnet die gelesene
  Fassung ab ihrem Geltungsbeginn.
* **OGH RS0111054** (`ECLI:AT:OGH0002:1998:RS0111054`): Bei geminderter Arbeitsfähigkeit ist der Eintritt ausschließlich zum
  Stichtag zu prüfen, der durch die Antragstellung ausgelöst wird.

## Annahmen

* `stichtag` rechnet mit der gelesenen Fassung (in Kraft seit 1. Jänner 2011) für Anträge und Todesfälle ab diesem Tag; davor und
  bei einem ungültigen Datum kommt kein Ergebnis (`none`). `versicherungsfall` prüft weder Fassung noch Datum; das tut die
  Aufruferin.
* Die Antragstellung selbst (Einbringung, Weiterleitung) und das Anfallsalter (§§ 253 ff, APG) sind Eingaben.
* Stichtag (Beurteilungszeitpunkt) und Anfall der Pension (Beginn der Auszahlung) sind nicht dasselbe; der Anfall steht in den
  Vorschriften der einzelnen Leistungen und ist hier nicht gerechnet.

## Nicht modelliert

@nicht-modelliert p221/t1: Aufgabenbeschreibung ohne Rechenregel
@nicht-modelliert p222/abs1: Katalog der Leistungen der Arbeiter- und Angestelltenversicherung, die Voraussetzungen stehen bei den Leistungen
@nicht-modelliert p222/abs2: Katalog der Leistungen der knappschaftlichen Versicherung
@nicht-modelliert p222/abs3: Aufgaben der Träger (Rehabilitation, Gesundheitsvorsorge, Beiträge nach § 73)
@nicht-modelliert p222/abs4: Zuweisung nach dem Arbeit-und-Gesundheit-Gesetz, Verfahrensaufgabe der Träger

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 221 bis 223 ASVG (Versicherungsfall, Stichtag), OGH RS0110083, RS0084524 | `asvg_stichtag_antrag_grenzen`, `asvg_versicherungsfall_invaliditaet`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.VersicherungsfallPension223

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-- Ab diesem Tag gilt die gelesene Fassung des § 223. -/
def fassungAb : Datum := ⟨2011, 1, 1⟩

/-- Der Tag selbst, wenn er ein Monatserster ist, sonst der folgende Monatserste. -/
def naechsterErster (d : Datum) : Datum :=
  if d.tag = 1 then d
  else if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩
  else ⟨d.jahr, d.monat + 1, 1⟩

/-- Wovon der Stichtag abhängt: vom Antrag (Z 1 und 2) oder vom Todestag (Z 3). -/
inductive Anlass where
  /-- Antrag auf eine Leistung aus dem Versicherungsfall des Alters oder der geminderten Arbeitsfähigkeit. -/
  | antragAlterOderMinderung (tag : Datum)
  /-- Antrag auf eine Leistung aus dem Versicherungsfall des Todes; maßgeblich ist der Todestag, nicht der Antrag. -/
  | tod (todestag : Datum)

/-- Der Tag, an den der Stichtag anknüpft. -/
def Anlass.tag : Anlass → Datum
  | .antragAlterOderMinderung t => t
  | .tod t => t

/-- § 223 Abs 2: der Stichtag. Vor der gelesenen Fassung und bei einem ungültigen Datum `none`.

    @key p223/abs2/satz1
    @key p223/abs2/satz2 -/
def stichtag (a : Anlass) : Option Datum :=
  if a.tag.gueltig then abStichtag fassungAb a.tag (naechsterErster a.tag) else none

/-- Ob die Invalidität, Berufs- oder Dienstunfähigkeit zeitlich feststellbar ist. -/
inductive Eintrittskenntnis where
  | feststellbar (tag : Datum)
  | nichtFeststellbar
  | nochOffen

/-- Die drei Versicherungsfälle des § 223 Abs 1 mit dem, was für den Zeitpunkt nötig ist. -/
inductive Fall where
  /-- Z 1: `anfallsalterErreicht` ist der Tag, an dem das Anfallsalter erreicht wird. -/
  | alter (anfallsalterErreicht : Datum)
  /-- Z 2 lit a. -/
  | geminderteArbeitsfaehigkeit (eintritt : Eintrittskenntnis) (antrag : Datum)
  /-- Z 3. -/
  | tod (todestag : Datum)

/-- § 223 Abs 1: der Tag, an dem der Versicherungsfall als eingetreten gilt.

    @key p223/abs1 -/
def versicherungsfall : Fall → Option Datum
  | .alter t => some t
  | .geminderteArbeitsfaehigkeit (.feststellbar t) _ => some t
  | .geminderteArbeitsfaehigkeit .nichtFeststellbar antrag => some antrag
  | .geminderteArbeitsfaehigkeit .nochOffen _ => none
  | .tod t => some t

/-- Am 1. bleibt der Tag, ab dem 2. und am Letzten kommt der nächste Monatserste; der Jahreswechsel zählt mit. -/
theorem asvg_stichtag_antrag_grenzen :
    stichtag (.antragAlterOderMinderung ⟨2027, 3, 1⟩) = some ⟨2027, 3, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2027, 3, 2⟩) = some ⟨2027, 4, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2027, 3, 31⟩) = some ⟨2027, 4, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2026, 12, 2⟩) = some ⟨2027, 1, 1⟩ ∧
    stichtag (.antragAlterOderMinderung ⟨2026, 11, 30⟩) = some ⟨2026, 12, 1⟩ := by decide

/-- Beim Todesfall zählt der Todestag nach derselben Regel. -/
theorem asvg_stichtag_todestag :
    stichtag (.tod ⟨2026, 5, 1⟩) = some ⟨2026, 5, 1⟩ ∧ stichtag (.tod ⟨2026, 5, 17⟩) = some ⟨2026, 6, 1⟩ := by decide

/-- Vor der Fassung und bei einem Tag, den es nicht gibt, kommt nichts. -/
theorem asvg_stichtag_ohne_ergebnis :
    stichtag (.antragAlterOderMinderung ⟨2010, 12, 31⟩) = none ∧
    stichtag (.antragAlterOderMinderung ⟨2011, 1, 1⟩) = some ⟨2011, 1, 1⟩ ∧
    stichtag (.tod ⟨2027, 2, 29⟩) = none := by decide

/-- Feststellbare Invalidität gilt mit ihrem Tag, sonst mit dem Antrag; solange das offen ist, gibt es keinen Tag. -/
theorem asvg_versicherungsfall_invaliditaet :
    versicherungsfall (.geminderteArbeitsfaehigkeit (.feststellbar ⟨2025, 7, 9⟩) ⟨2026, 2, 3⟩) = some ⟨2025, 7, 9⟩ ∧
    versicherungsfall (.geminderteArbeitsfaehigkeit .nichtFeststellbar ⟨2026, 2, 3⟩) = some ⟨2026, 2, 3⟩ ∧
    versicherungsfall (.geminderteArbeitsfaehigkeit .nochOffen ⟨2026, 2, 3⟩) = none ∧
    versicherungsfall (.alter ⟨2026, 8, 1⟩) = some ⟨2026, 8, 1⟩ ∧
    versicherungsfall (.tod ⟨2026, 1, 5⟩) = some ⟨2026, 1, 5⟩ := by decide

/-- Versicherungsfall und Stichtag sind verschiedene Tage: Invalidität ab 9. Juli 2025, Antrag am 3. Februar 2026. -/
example :
    versicherungsfall (.geminderteArbeitsfaehigkeit (.feststellbar ⟨2025, 7, 9⟩) ⟨2026, 2, 3⟩) ≠
      stichtag (.antragAlterOderMinderung ⟨2026, 2, 3⟩) := by decide

end AustrianLawLean.ASVG.VersicherungsfallPension223
