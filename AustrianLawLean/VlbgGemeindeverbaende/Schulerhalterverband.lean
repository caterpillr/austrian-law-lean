import AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schulerhalterverband Hauptschule Sulz-Röthis: Kostenschlüssel, Organe, Vergabe (Verordnung 20000780)

Gesetzesnummer `20000780` (Vorarlberg, „Verordnung der Landesregierung über die Bildung des Gemeindeverbandes
‚Schulerhalterverband Hauptschule Sulz-Röthis‘“). Die Verordnung bildet den Verband aus Sulz und Röthis.
Quelle: RIS, Gesamtfassung (Abruf 1. Jänner 2027, Geltung 2. Jänner 2027), Dokumentnummern: `LVB40010175` (§ 2),
`LVB40010176` (§ 4), `LVB40010178` (§ 9), `LVB40010181` (§ 12), `LVB40010182` (§ 13), `LVB40010184` (§ 3), `LVB40010185` (§ 6, seit 2002-01-01), `LVB40010186` (§ 7, seit 2002-01-01),
`LVB40010187` (§ 8, seit 2002-01-01). § 2 stammt in dieser Fassung von 1983.

Wörtlich (Auszüge):

§ 2 Abs 1: „Den nicht durch eigene Einnahmen des Gemeindeverbandes und den Beitrag gemäß Abs. 2 gedeckten Investitionsaufwand und Aufwand für den Kapitaldienst für die Hauptschule Sulz-Röthis in Sulz haben die verbandsangehörigen Gemeinden nach folgendem Aufteilungsschlüssel zu tragen:“ (Tabelle: Sulz 53,24 v.H., Röthis 46,76 v.H.)

§ 2 Abs 2: „Die nach dem 1. Jänner 1980 getätigten und künftig vorzunehmenden Investitionen haben die Gemeinden Sulz und Röthis
im Verhältnis ihrer Einwohner mit österreichischer Staatsbürgerschaft zu tragen.“

§ 3: „die sich ergebende Kopfquote mit der Zahl jener Schüler vervielfacht wird, die in den verbandsangehörigen Gemeinden den ordentlichen Wohnsitz haben. Für die Ermittlung der Schülerzahl ist der Stand der Schüler am 1. Februar des Abrechnungsjahres maßgebend.“

§ 4 Abs 2: „Der Bauschbetrag wird mit 3 v.H. des Betriebsaufwandes der Schule festgesetzt.“

§ 6 Abs 1: „Dem Verwaltungsausschuss gehören 9 Mitglieder an …“ (Sulz 5, Röthis 4). Abs 5: „Der Verwaltungsausschuss ist
beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung eingeladen wurden und wenigstens die Hälfte der Mitglieder
anwesend ist. Zu einem gültigen Beschluss ist die einfache Stimmenmehrheit erforderlich.“ Abs 6 e: Vergabe über 14.530 Euro im Einzelfall
(Planung, Lieferungen und Leistungen für Erweiterungsbauten, Einrichtung und Erhaltung der Schule).

§ 7 Abs 2 e: „die Vergabe von Lieferungen und Leistungen mit einem Kostenaufwand zwischen 725 Euro und 14.530 Euro im Einzelfall“.
§ 7 Abs 7: „Der Vorstand ist beschlussfähig, wenn mindestens zwei Drittel seiner Mitglieder anwesend sind. Er entscheidet mit einfacher
Stimmenmehrheit.“

§ 8 Abs 3 e: „die Vergabe von Lieferungen und Leistungen bis zu einem Kostenaufwand von 725 Euro im Einzelfall“.

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz
(Abruf 1. Jänner 2027).

## Spannungen

Keine belegte Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 2 Abs 1 und Abs 2 (`investitionsGrundlage`): Für Investitionen nach dem 1. Jänner 1980 nennt Abs 2 den Einwohnerschlüssel; Abs 1
  erfasst nur, was nicht durch den Beitrag nach Abs 2 gedeckt ist. Das Modell folgt Abs 2. Ob auch der Kapitaldienst für eine solche
  Investition nach Einwohnern geteilt wird, sagt der Text nicht (`offen`), denn Abs 2 nennt nur Investitionen.
* § 6 Abs 5 und § 7 Abs 7 („einfache Stimmenmehrheit“): ob Stimmenthaltungen zählen, sagt der Text nicht. Das Modell vergleicht beide
  Lesarten und gibt `none`, wenn sie auseinandergehen.
* 725 Euro: § 8 Abs 3 lit e („bis zu“) nennt den Obmann, § 7 Abs 2 lit e („zwischen“) den Vorstand. Das Modell gibt den Obmann, weil der
  Vorstand nur zuständig ist, soweit eine Aufgabe nicht ausdrücklich einem anderen Organ vorbehalten ist (Lesart).
* Über 14.530 Euro ohne Schulbezug: § 7 Abs 2 lit e endet bei 14.530 Euro, § 6 Abs 6 lit e erfasst nur die Schule. Das Modell gibt
  nach dem Auffangsatz des § 7 Abs 2 den Vorstand (Lesart).
* § 9 Abs 1 nennt auch die Gemeindevertretung von Viktorsberg, obwohl Viktorsberg dem Verband nicht angehört; das Modell folgt dem Text.

## Befunde

* **Sulz stellt fünf der neun Mitglieder des Verwaltungsausschusses (`sulzAbsolutMehrheit`, `vlbgSulzEntscheidetAllein`):** Sind alle
  neun anwesend und stimmen die fünf aus Sulz zu und die vier aus Röthis dagegen, ist der Beschluss gefasst.
* **Vergaben (`vergabeZustaendigkeit`):** Bis einschließlich 725 Euro der Obmann, darüber bis einschließlich 14.530 Euro der Vorstand,
  darüber der Verwaltungsausschuss bei Planung, Erweiterung, Einrichtung und Erhaltung der Schule, sonst der Vorstand. In dringenden
  Fällen darf der Vorstand für den Ausschuss und der Obmann für den Vorstand handeln (`darfVergeben`).

## Annahmen

* Der Aufteilungsschlüssel in § 2 Abs 1 steht im RIS-Text als Tabelle, in der die Werte hinter „Gemeinde Sulz“ stehen. Das Modell liest Sulz 53,24 v.H. und Röthis 46,76 v.H.; der Text ist an dieser Stelle verzerrt, die Reihenfolge ist die des Satzes.
* Beträge in Cent (72 500 Cent für 725 Euro, 1 453 000 Cent für 14.530 Euro), ganzzahlig. Der Aufwand in § 2 Abs 1, § 3 und § 4 Abs 1 ist
  der durch eigene Einnahmen nicht gedeckte Teil; den Bauschbetrag bemisst § 4 Abs 2 nach dem ganzen Betriebsaufwand der Schule; die Einwohnerzahlen sind der Durchschnitt nach § 2 Abs 2 (Eingabe).
* Einladungsfristen in Tagen: zwei Wochen sind 14 Tage, acht Tage sind 8. Verschiebungen wegen eines Wochenendes rechnet das Modell nicht.
* Die Verhältnisanteile (§ 2 Abs 2, § 3, § 4 Abs 2) gehen nur auf, wenn sie ohne Rest sind. Das Gesetz nennt keine Rundung.

## Geltungsbeginn

§§ 6 bis 8 stehen im RIS in der Fassung LGBl. Nr. 60/2001 seit 2002-01-01 (Beträge in Euro); eine frühere Fassung führt das RIS nicht,
`vergabeZustaendigkeit` gibt davor `nichtModelliert`. Die übrigen Bestimmungen stehen seit 1983-07-22 unverändert. § 2 Abs 2 gilt für
Investitionen nach dem 1. Jänner 1980.

## Nicht modelliert

* @nicht-modelliert 20000780/p1: Bildung, Name und Sitz des Verbandes; keine Rechnung.
* @nicht-modelliert 20000780/p2/abs3: Grund und Wasseranschlussgebühr trägt Sulz; Leistung ohne Betrag.
* @nicht-modelliert 20000780/p5: Aufzählung der Organe.
* @nicht-modelliert 20000780/p6/abs2: Bestellung der Mitglieder und Ersatzmitglieder auf die Funktionsperiode.
* @nicht-modelliert 20000780/p6/abs3: Beratende Mitglieder aus Sprengelgemeinden nach Beschluss des Ausschusses.
* @nicht-modelliert 20000780/p6/abs6/lita: Wahlen, Voranschlag, Rechnungsabschluss; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/litb: Wahlen, Voranschlag, Rechnungsabschluss; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/litc: Wahlen, Voranschlag, Rechnungsabschluss; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/litd: Wahlen, Voranschlag, Rechnungsabschluss; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/litf: Grundstücke, Darlehen, Entschädigungen, Geschäftsordnung; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/litg: Grundstücke, Darlehen, Entschädigungen, Geschäftsordnung; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/lith: Grundstücke, Darlehen, Entschädigungen, Geschäftsordnung; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs6/liti: Grundstücke, Darlehen, Entschädigungen, Geschäftsordnung; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p7/abs1: Zusammensetzung und Wahl des Vorstandes, zweiter Wahlgang und Los; Wahlverfahren.
* @nicht-modelliert 20000780/p7/abs2/lita: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs2/litb: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs2/litc: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs2/litd: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs2/litf: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs2/litg: Aufgaben ohne Betrag.
* @nicht-modelliert 20000780/p7/abs3: Vorlagefristen für Voranschlag (15. Oktober, 15. November) und Rechnungsabschluss (31. März, 15. Mai)
  und zwei Wochen für Einwendungen; Verfahren innerhalb des Verbandes, hier nicht gerechnet.
* @nicht-modelliert 20000780/p7/abs5: Form und Mitteilung der Dringlichkeitsverfügungen des Vorstandes.
* @nicht-modelliert 20000780/p8/abs1: Wahl des Obmannes.
* @nicht-modelliert 20000780/p8/abs2: Kein Stimmrecht des Obmannes, der nicht Mitglied des Ausschusses ist.
* @nicht-modelliert 20000780/p8/abs3/lita: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs3/litb: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs3/litc: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs3/litd: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs3/litf: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs3/litg: Aufgaben des Obmannes ohne Betrag.
* @nicht-modelliert 20000780/p8/abs5: Form und Mitteilung der Dringlichkeitsverfügungen des Obmannes.
* @nicht-modelliert 20000780/p9/abs2: Jährliche Prüfung und Bericht; Verfahren.
* @nicht-modelliert 20000780/p10: Räume stellt Sulz; Verwaltungsjahr gleich dem Rechnungsjahr.
* @nicht-modelliert 20000780/p11: Beiziehung von Sachverständigen.

Von § 6 Abs 4 ist nur die Zustellfrist der Einladung (Satz 3) abgebildet, von § 7 Abs 6 nicht die Einberufung auf Verlangen zweier
Vorstandsmitglieder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 7, 8, 9, 12, 13 Schulerhalterverband Sulz-Röthis (Kosten, Ausschuss, Vergabe, Urkunden) | `investitionsBeitrag`, `vergabeZustaendigkeit`, `vlbgSulzEntscheidetAllein`

set_option autoImplicit false

namespace AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband

open AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die zwei Gemeinden des Verbandes (§ 1 Abs 1). -/
inductive SvGemeinde where
  | sulz
  | roethis
  deriving DecidableEq, Repr

/-- Aufteilungsschlüssel (§ 2 Abs 1) in Hundertstel Prozent: 53,24 v.H. Sulz, 46,76 v.H. Röthis.
    @key 20000780/p2/abs1 -/
def schluesselAnteil : SvGemeinde → Nat
  | .sulz => 5324
  | .roethis => 4676

/-- Aufwand nach § 2: eine Investition oder Kapitaldienst für eine Investition, je mit dem Tag der Investition. -/
inductive Aufwandsart where
  | investition (getaetigt : Datum)
  | kapitaldienst (investiert : Datum)
  deriving Repr

/-- Welcher Maßstab gilt. -/
inductive Investitionsgrundlage where
  | schluessel
  | einwohner
  | offen
  deriving DecidableEq, Repr

/-- § 2: Investitionen „nach dem 1. Jänner 1980“ gehen nach Einwohnern (Abs 2), frühere nach dem Schlüssel (Abs 1); der 1. Jänner 1980
    selbst ist nicht „nach“ diesem Tag. Kapitaldienst für eine spätere Investition ist `offen` (Abs 2 nennt ihn nicht).
    @key 20000780/p2/abs2 -/
def investitionsGrundlage : Aufwandsart → Investitionsgrundlage
  | .investition t => if Datum.lt ⟨1980, 1, 1⟩ t then .einwohner else .schluessel
  | .kapitaldienst t => if Datum.lt ⟨1980, 1, 1⟩ t then .offen else .schluessel

/-- Beitrag einer Gemeinde zum ungedeckten Aufwand in Cent (§ 2 Abs 1 und 2). `einwohner` sind die Einwohner mit österreichischer
    Staatsbürgerschaft (Durchschnitt). `none`, wenn der Maßstab offen ist oder die Teilung nicht in ganzen Cent aufgeht.
    @key 20000780/p2/abs1
    @key 20000780/p2/abs2 -/
def investitionsBeitrag (art : Aufwandsart) (aufwandCent : Nat) (einwohner : SvGemeinde → Nat) (g : SvGemeinde) : Option Nat :=
  match investitionsGrundlage art with
  | .schluessel => verhaeltnisAnteil aufwandCent (schluesselAnteil g) 10000
  | .einwohner => verhaeltnisAnteil aufwandCent (einwohner g) (einwohner .sulz + einwohner .roethis)
  | .offen => none

/-- Anteil einer Gemeinde am Betriebsaufwand (§ 3): Aufwand durch die Gesamtzahl der Schüler aus den Verbandsgemeinden, mal Zahl der
    Schüler der Gemeinde (Stand am 1. Februar). Ebenso beim Verwaltungsaufwand und beim Bauschbetrag („gilt sinngemäß“, § 4).
    @key 20000780/p3
    @key 20000780/p4/abs1 -/
def betriebsbeitrag (aufwandCent schuelerGesamt schuelerGemeinde : Nat) : Option Nat :=
  verhaeltnisAnteil aufwandCent schuelerGemeinde schuelerGesamt

/-- Bauschbetrag für die Geschäftsstelle (§ 4 Abs 2): 3 v.H. des Betriebsaufwandes der Schule; `none`, wenn das keine ganzen Cent sind.
    @key 20000780/p4/abs2 -/
def bauschbetrag (betriebsaufwandCent : Nat) : Option Nat :=
  verhaeltnisAnteil betriebsaufwandCent 3 100

/-- Was die Gemeinde, deren Gemeindeamt Geschäftsstelle ist, vom Aufwand der Geschäftsstelle allein trägt: den durch den Bauschbetrag
    nicht gedeckten Teil (§ 4 Abs 2 Satz 1). Deckt der Bauschbetrag alles, ist es null.
    @key 20000780/p4/abs2/satz1 -/
def geschaeftsstelleAllein (geschaeftsstelleCent betriebsaufwandCent : Nat) : Option Nat :=
  (bauschbetrag betriebsaufwandCent).map (geschaeftsstelleCent - ·)

/-- Sitze im Verwaltungsausschuss (§ 6 Abs 1).
    @key 20000780/p6/abs1 -/
def sitze : SvGemeinde → Nat
  | .sulz => 5
  | .roethis => 4

/-- Mitglieder des Verwaltungsausschusses. -/
def ausschussGroesse : Nat := 9

/-- Sulz hat mehr als die Hälfte der Sitze. -/
def sulzAbsolutMehrheit : Bool := decide (ausschussGroesse < 2 * sitze .sulz)

/-- Einladung zum Verwaltungsausschuss (§ 6 Abs 4 Satz 3): spätestens zwei Wochen vor der Sitzung.
    @key 20000780/p6/abs4 -/
def ausschussEinladungGewahrt (tageVorDerSitzung : Nat) : Bool := einladungFrist tageVorDerSitzung 14

/-- Beschlussfähigkeit des Verwaltungsausschusses (§ 6 Abs 5 Satz 1); `none` bei mehr Anwesenden als Mitgliedern.
    @key 20000780/p6/abs5/satz1 -/
def ausschussBeschlussfaehig (alleEingeladen : Bool) (anwesend : Nat) : Option Bool :=
  if ausschussGroesse < anwesend then none else some (alleEingeladen && halbeAnwesend ausschussGroesse anwesend)

/-- Beschluss des Verwaltungsausschusses (§ 6 Abs 5), ordnungsgemäße Einladung vorausgesetzt: ohne die Hälfte der Mitglieder kein
    Beschluss (`some false`); `none` auch, wenn die zwei Lesarten auseinandergehen.
    @key 20000780/p6/abs5/satz2 -/
def ausschussStimmen (anwesend ja nein : Nat) : Option Bool :=
  if ausschussGroesse < anwesend then none
  else if !halbeAnwesend ausschussGroesse anwesend then some false
  else beschlussStimmenmehrheit anwesend ja nein

/-- Einladung zum Vorstand (§ 7 Abs 6): mindestens acht Tage vor der Sitzung, und die Sitzung binnen zwei Wochen nach der Einladung.
    @key 20000780/p7/abs6 -/
def vorstandEinladungGewahrt (tageVorDerSitzung : Nat) : Bool :=
  einladungFrist tageVorDerSitzung 8 && decide (tageVorDerSitzung ≤ 14)

/-- Beschlussfähigkeit des Vorstandes (§ 7 Abs 7 Satz 1): zwei Drittel der vier Mitglieder; `none` bei mehr als vier.
    @key 20000780/p7/abs7/satz1 -/
def vorstandBeschlussfaehig (anwesend : Nat) : Option Bool :=
  if 4 < anwesend then none else some (zweiDrittelAnwesend 4 anwesend)

/-- Beschluss des Vorstandes (§ 7 Abs 7): ohne zwei Drittel der Mitglieder kein Beschluss (`some false`).
    @key 20000780/p7/abs7/satz2 -/
def vorstandStimmen (anwesend ja nein : Nat) : Option Bool :=
  if 4 < anwesend then none
  else if !zweiDrittelAnwesend 4 anwesend then some false
  else beschlussStimmenmehrheit anwesend ja nein

/-- Organ, das eine Vergabe entscheidet. -/
inductive Vergabeorgan where
  | obmann
  | vorstand
  | ausschuss
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Wer im Regelfall eine Vergabe entscheidet (§ 8 Abs 3 lit e, § 7 Abs 2, § 6 Abs 6 lit e). `schulbezogen`: Planung, Lieferungen oder
    Leistungen für Erweiterungsbauten, Einrichtung oder Erhaltung der Schule. Vor 2002 `nichtModelliert`.
    @key 20000780/p6/abs6/lite
    @key 20000780/p7/abs2/lite
    @key 20000780/p8/abs3/lite -/
def vergabeZustaendigkeit (stichtag : Datum) (wertCent : Nat) (schulbezogen : Bool) : Vergabeorgan :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then .nichtModelliert
  else if wertCent ≤ 72500 then .obmann
  else if wertCent ≤ 1453000 then .vorstand
  else if schulbezogen then .ausschuss
  else .vorstand

/-- Darf `handelnd` die Vergabe vornehmen, für die im Regelfall `regulaer` zuständig ist? `dringlich`: der Beschluss kann nicht ohne
    Nachteil oder Gefahr eines Schadens abgewartet werden. Dann handelt der Vorstand für den Ausschuss (§ 7 Abs 4) und der Obmann für
    den Vorstand (§ 8 Abs 4). Ob der Obmann so auch für den Ausschuss handeln darf, sagt der Text nicht (`offen`).
    @key 20000780/p7/abs4
    @key 20000780/p8/abs4 -/
def darfVergeben (handelnd regulaer : Vergabeorgan) (dringlich : Wertung) : Wertung :=
  if regulaer = .nichtModelliert then .offen
  else if handelnd = regulaer then .ja
  else if (handelnd = .vorstand ∧ regulaer = .ausschuss) ∨ (handelnd = .obmann ∧ regulaer = .vorstand) then dringlich
  else if handelnd = .obmann ∧ regulaer = .ausschuss then
    (match dringlich with
     | .nein => .nein
     | _ => .offen)
  else .nein

/-- Woher ein Rechnungsprüfer kommt. -/
inductive Gemeindevertretung where
  | sulz
  | roethis
  | viktorsberg
  | andere
  deriving DecidableEq, Repr

/-- Wählbar als Rechnungsprüfer (§ 9 Abs 1): aus einer der drei genannten Gemeindevertretungen, weder im Ausschuss noch im Vorstand.
    @key 20000780/p9/abs1 -/
def rechnungsprueferWaehlbar (aus : Gemeindevertretung) (imAusschuss imVorstand : Bool) : Bool :=
  decide (aus ≠ .andere) && !imAusschuss && !imVorstand

/-- Unterschriften einer verpflichtenden Urkunde gegenüber Dritten (§ 12): Obmann und ein weiteres Mitglied des Verwaltungsausschusses
    aus einer anderen Gemeinde als der Obmann.
    @key 20000780/p12 -/
def urkundeFormGewahrt (obmannUnterschreibt mitgliedUnterschreibt gleicheGemeindeWieObmann : Bool) : Bool :=
  obmannUnterschreibt && mitgliedUnterschreibt && !gleicheGemeindeWieObmann

/-- Vermögensaufteilung bei Auflösung (§ 13): im Verhältnis der Beteiligung an den Kosten im Sinne des § 2.
    @key 20000780/p13 -/
def aufloesungsAnteil (vermoegenCent : Nat) (kostenbeitrag : SvGemeinde → Nat) (g : SvGemeinde) : Option Nat :=
  verhaeltnisAnteil vermoegenCent (kostenbeitrag g) (kostenbeitrag .sulz + kostenbeitrag .roethis)

/-! ## Sätze -/

/-- Der Schlüssel und die Sitze sind vollständig verteilt. -/
theorem vlbgSchluesselSumme :
    schluesselAnteil .sulz + schluesselAnteil .roethis = 10000 ∧ sitze .sulz + sitze .roethis = ausschussGroesse := by decide

/-- Bei voller Besetzung genügen die fünf Stimmen aus Sulz gegen die vier aus Röthis. -/
theorem vlbgSulzEntscheidetAllein :
    ausschussStimmen ausschussGroesse (sitze .sulz) (sitze .roethis) = some true := by decide

/-- Über 725 Euro und bis 14.530 Euro entscheidet seit 2002 der Vorstand, bei jedem Betrag dazwischen. -/
theorem vlbgVorstandZwischen (st : Datum) (w : Nat) (e : Bool) (hj : Datum.lt st ⟨2002, 1, 1⟩ = false)
    (h1 : 72500 < w) (h2 : w ≤ 1453000) :
    vergabeZustaendigkeit st w e = .vorstand := by
  have hw : ¬ w ≤ 72500 := by omega
  simp [vergabeZustaendigkeit, hj, hw, h2]

example : vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72501 true = .vorstand :=
  vlbgVorstandZwischen ⟨2027, 1, 1⟩ 72501 true (by decide) (by decide) (by decide)
example : vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72500 false = .obmann := by decide
example : vergabeZustaendigkeit ⟨2027, 1, 1⟩ 1453000 true = .vorstand := by decide
example : vergabeZustaendigkeit ⟨2027, 1, 1⟩ 1453001 true = .ausschuss := by decide
example : vergabeZustaendigkeit ⟨2027, 1, 1⟩ 1453001 false = .vorstand := by decide
example : vergabeZustaendigkeit ⟨2001, 12, 31⟩ 10000 true = .nichtModelliert := by decide
example : vergabeZustaendigkeit ⟨2002, 1, 1⟩ 10000 true = .obmann := by decide

example : darfVergeben .vorstand .ausschuss .ja = .ja := by decide
example : darfVergeben .vorstand .ausschuss .nein = .nein := by decide
example : darfVergeben .obmann .vorstand .ja = .ja := by decide
example : darfVergeben .obmann .ausschuss .ja = .offen := by decide
example : darfVergeben .obmann .ausschuss .nein = .nein := by decide
example : darfVergeben .ausschuss .obmann .ja = .nein := by decide
example : darfVergeben .obmann .obmann .nein = .ja := by decide
example : darfVergeben .obmann .nichtModelliert .ja = .offen := by decide

example : investitionsGrundlage (.investition ⟨1980, 1, 1⟩) = .schluessel := by decide
example : investitionsGrundlage (.investition ⟨1980, 1, 2⟩) = .einwohner := by decide
example : investitionsGrundlage (.kapitaldienst ⟨1980, 1, 1⟩) = .schluessel := by decide
example : investitionsGrundlage (.kapitaldienst ⟨1990, 5, 1⟩) = .offen := by decide
example : investitionsBeitrag (.investition ⟨1975, 1, 1⟩) 1000000 (fun _ => 1) .sulz = some 532400 := by decide
example : investitionsBeitrag (.investition ⟨2000, 1, 1⟩) 1000000 (fun g => match g with | .sulz => 3 | .roethis => 2) .sulz
    = some 600000 := by decide

example : betriebsbeitrag 100000 5 2 = some 40000 := by decide
example : betriebsbeitrag 100000 3 1 = none := by decide
example : bauschbetrag 10000 = some 300 := by decide
example : bauschbetrag 101 = none := by decide
example : geschaeftsstelleAllein 500 10000 = some 200 := by decide
example : geschaeftsstelleAllein 200 10000 = some 0 := by decide
example : ausschussEinladungGewahrt 14 = true := by decide
example : ausschussEinladungGewahrt 13 = false := by decide
example : ausschussBeschlussfaehig true 4 = some false := by decide
example : ausschussBeschlussfaehig true 5 = some true := by decide
example : ausschussBeschlussfaehig false 9 = some false := by decide
example : ausschussBeschlussfaehig true 10 = none := by decide
example : ausschussStimmen 6 3 1 = none := by decide
example : ausschussStimmen 1 1 0 = some false := by decide
example : vorstandStimmen 1 1 0 = some false := by decide
example : vorstandEinladungGewahrt 7 = false := by decide
example : vorstandEinladungGewahrt 8 = true := by decide
example : vorstandEinladungGewahrt 14 = true := by decide
example : vorstandEinladungGewahrt 15 = false := by decide
example : vorstandBeschlussfaehig 2 = some false := by decide
example : vorstandBeschlussfaehig 3 = some true := by decide
example : vorstandStimmen 3 2 1 = some true := by decide
example : vorstandStimmen 5 3 2 = none := by decide
example : rechnungsprueferWaehlbar .viktorsberg false false = true := by decide
example : rechnungsprueferWaehlbar .sulz true false = false := by decide
example : rechnungsprueferWaehlbar .roethis false true = false := by decide
example : rechnungsprueferWaehlbar .andere false false = false := by decide
example : urkundeFormGewahrt true true false = true := by decide
example : urkundeFormGewahrt true true true = false := by decide
example : urkundeFormGewahrt true false false = false := by decide
example : aufloesungsAnteil 900 (fun g => match g with | .sulz => 2 | .roethis => 1) .roethis = some 300 := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband
