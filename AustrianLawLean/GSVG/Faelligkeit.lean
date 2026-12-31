import AustrianLawLean.ASVG.Faelligkeit58
import AustrianLawLean.ASVG.Verzugszinsen59

/-!
# GSVG: Fälligkeit, Ratenzahlung, Verzugszinsen und Beitragszuschlag (§§ 35, 35c)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 35 (`NOR40264393`),
§ 35c (`NOR40134322`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Die Fassungen ab 1. Jänner 2027 sind im RIS
dieselben (Abfrage mit Stichtag 1. Jänner 2027).

Zitate:
* **§ 35 Abs 1 Satz 1 GSVG** (`NOR40264393`): „Die Beiträge sind, sofern im folgenden nichts anderes bestimmt wird, mit dem Ablauf
  des Kalendermonates fällig, für den sie zu leisten sind.“
* **§ 35 Abs 2 GSVG:** „so sind diese Beiträge mit dem Ablauf des zweiten Monates des betreffenden Kalendervierteljahres fällig“;
  bei nachträglicher Feststellung der Einkünfte „mit dem Letzten des zweiten Monates des Kalendervierteljahres fällig, in dem die
  Vorschreibung erfolgt“.
* **§ 35 Abs 3 Satz 1 GSVG:** „in vier gleichen Teilbeträgen jeweils am Letzten des zweiten Monates der Kalendervierteljahre
  abzustatten“; Satz 2: „in zwölf gleichen Teilbeträgen“, „der Antrag kann bis zum 31. März des Kalenderjahres, das der
  Feststellung der endgültigen Beitragsgrundlage folgt, gestellt werden“; Satz 5: „bis zum Ablauf eines Jahres nach Fälligkeit“.
* **§ 35 Abs 5 GSVG:** „Werden die Beiträge nicht innerhalb von 15 Tagen nach der Fälligkeit eingezahlt, so sind von diesen
  rückständigen Beiträgen Verzugszinsen in einem Hundertsatz der rückständigen Beiträge zu entrichten.“ Satz 2: „Erfolgt die
  Einzahlung zwar verspätet, aber noch innerhalb von drei Tagen nach Ablauf der 15-Tage-Frist, so bleibt diese Verspätung ohne
  Rechtsfolgen.“ Satz 3: „aus dem Basiszinssatz“ „zuzüglich vier Prozentpunkten“; „der Basiszinssatz, der am 31. Oktober eines
  Kalenderjahres gilt“, „für das nächste Kalenderjahr maßgebend“.
* **§ 35 Abs 6 GSVG:** „einen Zuschlag in der Höhe von 9,3% der Beiträge zu leisten“, nicht für Personen, die „einen Antrag nach
  § 3 Abs. 1 Z 2 gestellt haben“ oder „innerhalb von acht Wochen ab Ausstellung des maßgeblichen Einkommensteuerbescheides den
  Eintritt der Voraussetzungen für die Pflichtversicherung gemeldet haben“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: `GSVG § 35`, VwGH, 31 Treffer, die ersten zwanzig gesehen. Justiz, VfGH, BVwG nicht abgefragt.

* VwGH 24. 11. 2016, Ra 2015/08/0194 (`ECLI:AT:VWGH:2016:RA2015080194.L06`): »Wird die Vorschreibung nicht zum frühestmöglichen
  Zeitpunkt vorgenommen, so tritt die Fälligkeit nach Maßgabe jenes Zeitpunkts ein, in dem der Versicherungsanstalt auf Grund der
  Verfügbarkeit der Daten des Einkommensteuerbescheids eine Feststellung der endgültigen Beitragsgrundlage möglich gewesen wäre«
* VwGH 9. 12. 2020, Ra 2016/08/0059 (`ECLI:AT:VWGH:2020:RA2016080059.L02`): Teilzahlungen sind »anteilsmäßig und bei
  Beitragsrückständen auf den jeweils ältesten Rückstand anzurechnen«; eine abweichende Widmung ist nicht möglich.
* VwGH 27. 1. 2016, 2013/08/0126 (`ECLI:AT:VWGH:2016:2013080126.X01`): »Eine Nachsicht der Verzugszinsen im Sinne des § 35
  Abs. 5 GSVG kann nur durch einen Bescheid erfolgen«

## Spannungen

### § 35 Abs 2 Satz 2: Fälligkeit schon vor der Vorschreibung

**Art:** Höchstgericht.
**Wortlaut:** „mit dem Letzten des zweiten Monates des Kalendervierteljahres fällig, in dem die Vorschreibung erfolgt“.
**Rechtsprechung:** Wird zu spät vorgeschrieben, richtet sich die Fälligkeit nach dem Zeitpunkt, in dem die Feststellung möglich
gewesen wäre (Ra 2015/08/0194, `ECLI:AT:VWGH:2016:RA2015080194.L06`).
**Modell:** Der früheste mögliche Tag der Vorschreibung ist eine eigene Eingabe neben dem Tag der Vorschreibung; ohne ihn gilt der
Wortlaut.

## Befunde

* **Vier Termine (`quartalsFaellig`):** Bei Vorschreibung je Quartal sind die Beiträge Ende Februar, Mai, August und November fällig.
* **Nachbelastung in vier Raten, für die ersten drei Jahre auf Antrag in zwölf (`raten_beispiele`):** Die Nachzahlung aus der
  endgültigen Beitragsgrundlage ist im Folgejahr in vier Raten zu zahlen; für die ersten drei Jahre der ersten Pflichtversicherung
  auf Antrag bis 31. März in drei Folgejahren in zwölf Raten.
* **Verzugszinsen nach 15 Tagen, drei Tage Kulanz (`verzug_beispiele`).**
* **Zuschlag 9,3 Prozent bei rückwirkender Feststellung (`zuschlag_beispiele`):** außer wenn binnen acht Wochen ab dem
  Steuerbescheid gemeldet wurde oder ein Antrag nach § 3 Abs 1 Z 2 gestellt ist.

**Annahmen:** (1) Die Verschiebung eines Fristendes nach § 35 Abs 5 Satz 5 (§ 108 Abs 3 BAO) gilt für die 15 Tage und die drei
Tage; ob die drei Tage am verschobenen oder am rechnerischen Ende beginnen, ist offen, weichen die beiden Zählungen ab, ist das
Ergebnis offen. (2) Ob die Antragsfrist 31. März an einem freien Tag rückt, ist offen. (3) Die Höhe der Teilbeträge bei nicht
teilbarer Schuld regelt das Gesetz nicht; ausgegeben wird nur die Zahl.

## Nicht modelliert

* Der Basiszinssatz selbst ist Eingabe. Die Höhe der Verzugszinsen in Euro wird nicht gerechnet, weil § 35 Abs 5 keine Tageszählung
  nennt.
* Der anteilige Teil der Anrechnung innerhalb eines Zeitraums (Kranken-, Pensions-, Unfallversicherung) wird nicht gerechnet, weil
  eine Rundung fehlt.

@nicht-modelliert p35/abs1/satz2: Bringschuld, der Schuldner trägt Gefahr und Kosten der Zahlung; keine Frist und kein Betrag
@nicht-modelliert p35/abs1/satz3: Gemeinsame Schuld mit der Unfallversicherung; Folge ist die Anrechnung, die auf den ganzen Rückstand wirkt
@nicht-modelliert p35/abs5b/satz2: Erlaubt die Einziehung durch den Träger schon vor der Fälligkeit; ändert keine Frist und keinen Betrag
@nicht-modelliert p35/abs6/s1: Der Zuschlag teilt Fälligkeit, Verzugszinsen, Eintreibung und Verjährung; er ist als Beitrag in die Funktionen dieses Moduls und von GSVG.Eintreibung einzusetzen
@nicht-modelliert p35c/t1/satz2: Umfang der Haftung des Rechtsnachfolgers nach bürgerlichem Recht (ABGB), hier nicht berechnet

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py` (31. 12. 2026), nach ergänzten Beispielen nur die betroffenen Definitionen erneut. Verblieben sind
gleichwertige Mutanten: die Reihenfolge in `Wertung.und` (`teilbetraege`); die Wertung zur Meldung des Karfreitags `.ja` statt `.offen` (beide ergeben dieselben Ergebnisse, nur `.nein` weicht ab) in `ratenAntragRechtzeitig` und `zuschlagPflicht`;
`lt` statt `le` in der Nein-Bedingung von `verzugsfolgenlos` (das verschobene Ende liegt nie vor dem rechnerischen); vertauschte
Argumente von `nachlass` (die Nachsicht verlangt beide Bedingungen zugleich, die Definition hat deshalb keinen tötenden
Mutanten). `monatlichFaellig` und `zinsgrundlageAbgerundet` haben keinen gültigen Mutanten.

-/

-- Modultabelle: §§ 35, 35c GSVG, VwGH Ra 2015/08/0194 | `raten_beispiele`, `verzug_beispiele`, `zuschlag_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Faelligkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender fristendeBao108)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- § 35 Abs 1 Satz 1: Fälligkeit monatlich geschuldeter Beiträge: letzter Tag des Beitragsmonats.
    @key p35/abs1/satz1 -/
def monatlichFaellig (jahr monat : Nat) : Datum := ⟨jahr, monat, Datum.tageImMonat jahr monat⟩

/-- Zahlenmäßig das Kalendervierteljahr (1 bis 4) eines Monats. -/
def quartal (monat : Nat) : Nat := (monat + 2) / 3

/-- § 35 Abs 2 Satz 1: Bei gemeinsamer Vorschreibung je Quartal ist der letzte Tag des zweiten Quartalsmonats Fälligkeit.
    @key p35/abs2/satz1 -/
def quartalsFaellig (jahr q : Nat) : Datum := ⟨jahr, 3 * q - 1, Datum.tageImMonat jahr (3 * q - 1)⟩

/-- § 35 Abs 2 Satz 2 und Abs 2a: Der Letzte des zweiten Monats des Quartals, in dem vorgeschrieben wird (auch für die
    Unterschiedsbeiträge nach Hinaufsetzung, § 25a Abs 5).
    @key p35/abs2a -/
def faelligBeiVorschreibung (vorschreibung : Datum) : Datum :=
  quartalsFaellig vorschreibung.jahr (quartal vorschreibung.monat)

/-- § 35 Abs 2 Satz 2: Vorschreibung aus nachträglicher Feststellung der Einkünfte. Nach Ra 2015/08/0194 zählt der früheste
    Zeitpunkt, an dem vorgeschrieben hätte werden können (`fruehestMoeglich`), wenn er früher liegt; ohne Angabe der Wortlaut.
    @key p35/abs2/satz2 -/
def faelligNachtraeglich (vorschreibung : Datum) (fruehestMoeglich : Option Datum) : Datum :=
  match fruehestMoeglich with
  | none => faelligBeiVorschreibung vorschreibung
  | some f => if f.lt vorschreibung then faelligBeiVorschreibung f else faelligBeiVorschreibung vorschreibung

/-- § 35 Abs 1 Satz 4: Zahlung auf den jeweils ältesten Zeitraum: `rueckstaende` sind die Beträge je Zeitraum, ältester zuerst;
    zurück die offenen Beträge. Die anteilige Verteilung innerhalb eines Zeitraums ist nicht gerechnet.
    @key p35/abs1/satz4 -/
def anrechnen : List Nat → Nat → List Nat
  | [], _ => []
  | r :: rs, z => (r - z) :: anrechnen rs (z - r)

/-- § 35 Abs 3 Satz 1 und 2: Zahl der gleichen Teilbeträge einer Nachbelastung aus der endgültigen Beitragsgrundlage. Zwölf nur
    auf rechtzeitigen Antrag (`antragRechtzeitig`), nur für das Jahr des erstmaligen Eintritts und die zwei folgenden (`jahrNr` 1
    bis 3) und unter Bedachtnahme auf die wirtschaftlichen Verhältnisse; ist das offen, `none`.
    @key p35/abs3/satz1
    @key p35/abs3/satz2 -/
def teilbetraege (jahrNr : Nat) (antrag : Bool) (antragRechtzeitig wirtschaft : Wertung) : Option Nat :=
  if !antrag || decide (jahrNr < 1) || decide (3 < jahrNr) then some 4
  else match Wertung.und antragRechtzeitig wirtschaft with
    | .ja => some 12
    | .nein => some 4
    | .offen => none

/-- § 35 Abs 3 Satz 2 Halbsatz 2: Der Antrag auf zwölf Teilbeträge ist bis 31. März des Folgejahres der Feststellung möglich. -/
def ratenAntragRechtzeitig (feststellungsjahr : Nat) (antragstag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) ⟨feststellungsjahr + 1, 3, 31⟩ antragstag

/-- § 35 Abs 3 Satz 1 und 2: Termine der Teilbeträge im Jahr nach der Feststellung (vier) oder in den drei Jahren danach (zwölf):
    jeweils der Quartalstermin. -/
def ratenTermine (feststellungsjahr anzahl : Nat) : List Datum :=
  (List.range anzahl).map fun i => quartalsFaellig (feststellungsjahr + 1 + i / 4) (i % 4 + 1)

/-- § 35 Abs 3 Satz 3: Spätester Tag der Fälligkeit solcher Beiträge: Ende des Monats, der dem Ende der Pflichtversicherung folgt,
    oder des Monats, in dem der Pensionsstichtag liegt; `endeMonat` und `stichtag` als (Jahr, Monat). Treffen beide zu, zählt das frühere (Lesart, der Satz sagt nur „oder“).
    @key p35/abs3/satz3 -/
def spaetesteFaelligkeit (termin : Datum) (endeMonat stichtag : Option (Nat × Nat)) : Datum :=
  let ende := endeMonat.map fun (j, m) => if m = 12 then monatlichFaellig (j + 1) 1 else monatlichFaellig j (m + 1)
  let st := stichtag.map fun (j, m) => monatlichFaellig j m
  let fruehest (a : Datum) (b : Option Datum) : Datum :=
    match b with
    | none => a
    | some c => if c.lt a then c else a
  fruehest (fruehest termin ende) st

/-- § 35 Abs 3 Satz 4: Stundung oder Raten sind auf Antrag zulässig (Ermessen, `ja` heißt: dürfen), soweit nach den
    wirtschaftlichen Verhältnissen gerechtfertigt. Ohne Antrag nicht.
    @key p35/abs3/satz4 -/
def stundungZulaessig (antrag : Bool) (gerechtfertigt : Wertung) : Wertung :=
  if antrag then gerechtfertigt else .nein

/-- § 35 Abs 3 Satz 5: Letzter Tag, bis zu dem gestundet werden darf: ein Jahr nach Fälligkeit.
    @key p35/abs3/satz5 -/
def stundungBis (faellig : Datum) : Datum := faellig.plusJahre 1

/-- § 35 Abs 3 Satz 6: Die Abstattung in Raten hat innerhalb eines Jahres zu erfolgen (gerechnet ab der Fälligkeit, Lesart).
    @key p35/abs3/satz6 -/
def ratenBis (faellig : Datum) : Datum := faellig.plusJahre 1

/-- § 35 Abs 4 Satz 1 und 2: Ist die Pflichtversicherung bei der Feststellung beendet, ist die Schuld mit Ablauf des zweiten
    Kalendermonats nach der Feststellung fällig (Stundung wie in Abs 3 Satz 4).
    @key p35/abs4 -/
def faelligNachEnde (feststellungsjahr feststellungsmonat : Nat) : Datum :=
  let n := feststellungsmonat + 2
  monatlichFaellig (feststellungsjahr + (n - 1) / 12) ((n - 1) % 12 + 1)

/-- § 35 Abs 4a: Verrechnung eines Guthabens mit Rückständen und fälligen Beträgen: offene Schuld und Restguthaben.
    Offene Schuld bleibt nach Satz 3 zum Quartalstermin fällig (`quartalsFaellig`).
    @key p35/abs4a/satz2
    @key p35/abs4a/satz3 -/
def verrechnen (guthaben schuld : Nat) : Nat × Nat := (schuld - guthaben, guthaben - schuld)

/-- § 35 Abs 4a Satz 1: Auszuzahlen ist ein Guthaben nach Verrechnung auf Antrag (die Grenzen des § 41 prüft diese Funktion
    nicht).
    @key p35/abs4a/satz1 -/
def auszahlbar (antrag : Bool) (guthaben schuld : Nat) : Nat := if antrag then (verrechnen guthaben schuld).2 else 0

/-- § 35 Abs 5 Satz 1, 2 und 5: Bleibt eine Zahlung am Tag `tag` ohne Verzugsfolgen? 15 Tage ab Fälligkeit, drei Tage darüber hinaus,
    Fristende nach § 108 Abs 3 BAO verschoben. Ob die drei Tage vom verschobenen oder vom rechnerischen Ende laufen, sagt der Text
    nicht; weichen die beiden Zählungen ab, ist das Ergebnis offen.
    @key p35/abs5/satz1
    @key p35/abs5/satz2
    @key p35/abs5/satz5 -/
def verzugsfolgenlos (faellig tag : Datum) : Wertung :=
  let e := faellig.plusTage 15
  let verschoben := fristendeBao108 ((fristendeBao108 e).plusTage 3)
  let rechnerisch := fristendeBao108 (e.plusTage 3)
  if Datum.le tag rechnerisch && Datum.le tag verschoben then .ja
  else if !Datum.le tag rechnerisch && !Datum.le tag verschoben then .nein
  else .offen

/-- § 35 Abs 5a: Bei Vorschreibung (§ 40a Abs 1) laufen die 15 Tage erst ab dem Ablauf des zweiten Werktags nach Aufgabe zur
    Post (`ASVG.Faelligkeit58.faelligVorgeschrieben`). Ob der Samstag Werktag ist, sagt der Text nicht.
    @key p35/abs5a -/
def vorgeschriebenFolgenlos (aufgabe tag : Datum) : Wertung :=
  let mit_ := verzugsfolgenlos (ASVG.Faelligkeit58.faelligVorgeschrieben true (.post aufgabe)) tag
  if mit_ = verzugsfolgenlos (ASVG.Faelligkeit58.faelligVorgeschrieben false (.post aufgabe)) tag then mit_ else .offen

/-- § 35 Abs 5 Satz 3: Hundertsatz im Kalenderjahr in Basispunkten: Basiszinssatz vom 31. Oktober des Vorjahres plus vier
    Prozentpunkte; ohne diesen Zinssatz `none`.
    @key p35/abs5/satz3 -/
def zinssatzBp (jahr : Nat) (basisBpAm : Datum → Option Int) : Option Int :=
  (basisBpAm ⟨jahr - 1, 10, 31⟩).map (· + 400)

/-- § 35 Abs 5 Satz 4: Der geänderte Satz gilt für ältere Zeiträume, soweit die Zinsen noch nicht vorgeschrieben sind
    (`ASVG.Verzugszinsen59.geaenderterSatzBp`).
    @key p35/abs5/satz4 -/
def geaenderterSatzBp (zeitraumVorAenderung bereitsVorgeschrieben : Bool) (neu : Int) : Option Int :=
  ASVG.Verzugszinsen59.geaenderterSatzBp zeitraumVorAenderung bereitsVorgeschrieben neu

/-- § 35 Abs 5 Satz 6: Für die Zinsrechnung darf auf volle Euro abgerundet werden.
    @key p35/abs5/satz6 -/
def zinsgrundlageAbgerundet (cent : Nat) : Nat := ASVG.Verzugszinsen59.zinsgrundlageAbgerundet cent

/-- § 35 Abs 5 Satz 7 und 8: Herabsetzen oder Nachsehen bei Gefährdung der wirtschaftlichen Verhältnisse; Nachsehen überdies bei
    kurzfristigem Verzug und sonst regelmäßiger Erfüllung. `ja` heißt: dürfen (`ASVG.Verzugszinsen59.nachlass`).
    @key p35/abs5/satz7
    @key p35/abs5/satz8 -/
def nachlass (gefaehrdet kurzfristig sonstRegelmaessig : Wertung) : ASVG.Verzugszinsen59.Nachlass :=
  ASVG.Verzugszinsen59.nachlass gefaehrdet kurzfristig sonstRegelmaessig

/-- § 35 Abs 5b Satz 1: Auf Antrag dürfen die im Quartal vorgeschriebenen Beiträge in monatlichen Teilbeträgen gezahlt werden.
    @key p35/abs5b/satz1 -/
def monatsweise (antrag quartalsvorschreibung : Bool) : Bool := antrag && quartalsvorschreibung

/-- § 35 Abs 6: Ist der Zuschlag von 9,3 % zu zahlen? `rueckwirkend`: die Pflichtversicherung wurde nach dem rechtskräftigen
    Bescheid oder Einkommensnachweis rückwirkend festgestellt; `antragNachP3`: Antrag nach § 3 Abs 1 Z 2; `meldung`: Tag der
    Meldung des Eintritts der Voraussetzungen, `ausgestellt` der Tag des Bescheids. Ein Fristende an einem freien Tag ist offen.
    @key p35/abs6/satz1
    @key p35/abs6/satz2
    @key p35/abs6/z1
    @key p35/abs6/z2 -/
def zuschlagPflicht (rueckwirkend antragNachP3 : Bool) (ausgestellt : Datum) (meldung : Option Datum) : Wertung :=
  if !rueckwirkend || antragNachP3 then .nein
  else match meldung with
    | none => .ja
    | some m => (inFristVerschiebungOffen (argKalender .offen) (ausgestellt.plusTage 56) m).nicht

/-- § 35 Abs 6 Satz 1: Zuschlag in Tausendstel Cent (9,3 % der Beiträge in Cent); eine Rundung nennt der Text nicht.
    @key p35/abs6/satz1 -/
def zuschlagMal1000 (beitraege : Nat) : Nat := beitraege * 93

/-- Wer die Beiträge aus diesem Abschnitt schuldet und die Rechte daraus hat. -/
inductive Person where
  | versicherte
  | rechtsnachfolger
  deriving DecidableEq, Repr

/-- § 35c Satz 1: Stirbt die versicherte Person, gehen Rechte und Pflichten aus dem Abschnitt und § 86 auf den Rechtsnachfolger
    über.
    @key p35c/t1/satz1 -/
def traeger (verstorben : Bool) : Person := if verstorben then .rechtsnachfolger else .versicherte

/-- Befund: Quartalstermine und Fälligkeit je Vorschreibung. -/
theorem quartalstermine :
    quartalsFaellig 2026 1 = ⟨2026, 2, 28⟩ ∧ quartalsFaellig 2028 1 = ⟨2028, 2, 29⟩ ∧
    quartalsFaellig 2026 2 = ⟨2026, 5, 31⟩ ∧ quartalsFaellig 2026 3 = ⟨2026, 8, 31⟩ ∧
    quartalsFaellig 2026 4 = ⟨2026, 11, 30⟩ ∧ monatlichFaellig 2026 4 = ⟨2026, 4, 30⟩ ∧
    faelligBeiVorschreibung ⟨2026, 3, 31⟩ = ⟨2026, 2, 28⟩ ∧ faelligBeiVorschreibung ⟨2026, 4, 1⟩ = ⟨2026, 5, 31⟩ := by
  decide

/-- Ein früher möglicher Vorschreibungszeitpunkt zieht die Fälligkeit vor, ein späterer nicht. -/
theorem nachtraeglich_frueher :
    faelligNachtraeglich ⟨2027, 7, 5⟩ (some ⟨2026, 10, 2⟩) = ⟨2026, 11, 30⟩ ∧
    faelligNachtraeglich ⟨2027, 7, 5⟩ (some ⟨2027, 7, 5⟩) = ⟨2027, 8, 31⟩ ∧
    faelligNachtraeglich ⟨2027, 7, 5⟩ (some ⟨2027, 10, 1⟩) = ⟨2027, 8, 31⟩ ∧
    faelligNachtraeglich ⟨2027, 7, 5⟩ none = ⟨2027, 8, 31⟩ := by
  decide

/-- Befund: Vier Teilbeträge, für die ersten drei Jahre auf rechtzeitigen Antrag zwölf, sonst nicht. -/
theorem raten_beispiele :
    teilbetraege 1 false .ja .ja = some 4 ∧ teilbetraege 1 true .ja .ja = some 12 ∧ teilbetraege 3 true .ja .ja = some 12 ∧
    teilbetraege 4 true .ja .ja = some 4 ∧ teilbetraege 0 true .ja .ja = some 4 ∧ teilbetraege 2 true .nein .ja = some 4 ∧
    teilbetraege 2 true .ja .nein = some 4 ∧ teilbetraege 2 true .ja .offen = none ∧
    ratenAntragRechtzeitig 2026 ⟨2027, 3, 31⟩ = .ja ∧ ratenAntragRechtzeitig 2026 ⟨2027, 6, 1⟩ = .nein ∧
    (ratenTermine 2026 4) = [⟨2027, 2, 28⟩, ⟨2027, 5, 31⟩, ⟨2027, 8, 31⟩, ⟨2027, 11, 30⟩] ∧
    (ratenTermine 2026 12).getLast? = some ⟨2029, 11, 30⟩ ∧ (ratenTermine 2026 12).length = 12 := by
  decide +kernel

/-- Der Deckel nach Abs 3 Satz 3 wirkt, wenn er früher liegt, sonst nicht. -/
theorem deckel_beispiele :
    spaetesteFaelligkeit ⟨2027, 8, 31⟩ (some (2027, 3)) none = ⟨2027, 4, 30⟩ ∧
    spaetesteFaelligkeit ⟨2027, 8, 31⟩ (some (2027, 12)) none = ⟨2027, 8, 31⟩ ∧
    spaetesteFaelligkeit ⟨2028, 2, 29⟩ (some (2027, 12)) none = ⟨2028, 1, 31⟩ ∧
    spaetesteFaelligkeit ⟨2027, 8, 31⟩ none (some (2027, 5)) = ⟨2027, 5, 31⟩ ∧
    spaetesteFaelligkeit ⟨2027, 8, 31⟩ none none = ⟨2027, 8, 31⟩ ∧
    spaetesteFaelligkeit ⟨2027, 8, 31⟩ (some (2027, 3)) (some (2027, 2)) = ⟨2027, 2, 28⟩ := by
  decide +kernel

/-- Zahlungen tilgen zuerst den ältesten Rückstand. -/
theorem aeltester_zuerst :
    anrechnen [100, 100, 100] 150 = [0, 50, 100] ∧ anrechnen [100] 30 = [70] ∧ anrechnen [100] 130 = [0] := by
  decide

/-- Befund: 15 Tage und drei weitere; Fälligkeit 31. Mai 2027: 15. Juni, drei Tage bis 18. Juni (Freitag); bei Fälligkeit 30. April 2027 (15. Mai ist Samstag, 17. Mai Pfingstmontag) ist vom
    19. bis 21. Mai offen, welche Zählung gilt. -/
theorem verzug_beispiele :
    verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 18⟩ = .ja ∧ verzugsfolgenlos ⟨2027, 5, 31⟩ ⟨2027, 6, 19⟩ = .nein ∧
    verzugsfolgenlos ⟨2027, 4, 30⟩ ⟨2027, 5, 18⟩ = .ja ∧ verzugsfolgenlos ⟨2027, 4, 30⟩ ⟨2027, 5, 19⟩ = .offen ∧
    verzugsfolgenlos ⟨2027, 4, 30⟩ ⟨2027, 5, 21⟩ = .offen ∧ verzugsfolgenlos ⟨2027, 4, 30⟩ ⟨2027, 5, 22⟩ = .nein ∧
    vorgeschriebenFolgenlos ⟨2027, 3, 4⟩ ⟨2027, 3, 24⟩ = .ja ∧
    vorgeschriebenFolgenlos ⟨2027, 3, 4⟩ ⟨2027, 4, 9⟩ = .nein ∧
    vorgeschriebenFolgenlos ⟨2027, 3, 4⟩ ⟨2027, 3, 25⟩ = .offen := by
  decide +kernel

example : zinssatzBp 2027 (fun d => if d = ⟨2026, 10, 31⟩ then some 150 else none) = some 550 ∧
    zinssatzBp 2028 (fun d => if d = ⟨2026, 10, 31⟩ then some 150 else none) = none ∧
    geaenderterSatzBp true false 550 = some 550 ∧ geaenderterSatzBp true true 550 = none ∧
    zinsgrundlageAbgerundet 12345 = 12300 ∧ (nachlass .ja .nein .nein).herabsetzung = .ja ∧
    (nachlass .nein .ja .ja).nachsicht = .ja ∧ (nachlass .nein .ja .nein).nachsicht = .nein ∧
    monatsweise true true = true ∧ monatsweise true false = false ∧ monatsweise false true = false := by decide

/-- Befund: Zuschlag von 9,3 %, außer gemeldet binnen acht Wochen oder Antrag nach § 3 Abs 1 Z 2. -/
theorem zuschlag_beispiele :
    zuschlagPflicht true false ⟨2027, 3, 1⟩ none = .ja ∧
    zuschlagPflicht true false ⟨2027, 3, 1⟩ (some ⟨2027, 4, 26⟩) = .nein ∧
    zuschlagPflicht true false ⟨2027, 3, 1⟩ (some ⟨2027, 4, 27⟩) = .ja ∧
    zuschlagPflicht true false ⟨2027, 3, 6⟩ (some ⟨2027, 5, 3⟩) = .offen ∧
    zuschlagPflicht true true ⟨2027, 3, 1⟩ none = .nein ∧ zuschlagPflicht false false ⟨2027, 3, 1⟩ none = .nein ∧
    zuschlagMal1000 100000 = 9300000 := by
  decide +kernel

example : stundungZulaessig true .ja = .ja ∧ stundungZulaessig true .offen = .offen ∧ stundungZulaessig true .nein = .nein ∧
    stundungZulaessig false .ja = .nein ∧ stundungBis ⟨2027, 5, 31⟩ = ⟨2028, 5, 31⟩ ∧ ratenBis ⟨2027, 2, 28⟩ = ⟨2028, 2, 28⟩ ∧
    faelligNachEnde 2027 5 = ⟨2027, 7, 31⟩ ∧ faelligNachEnde 2027 11 = ⟨2028, 1, 31⟩ := by decide

example : verrechnen 500 300 = (0, 200) ∧ verrechnen 300 500 = (200, 0) ∧ auszahlbar true 500 300 = 200 ∧
    auszahlbar false 500 300 = 0 ∧ traeger true = .rechtsnachfolger ∧ traeger false = .versicherte := by decide

/-- Randfälle: der Antrag am 1. April ist zu spät, die fünfte Rate liegt im zweiten Jahr, eine Feststellung im Oktober ist Ende
    Dezember fällig; bei der Vorschreibung ist der 26. März offen. -/
example : ratenAntragRechtzeitig 2026 ⟨2027, 4, 1⟩ = .nein ∧ (ratenTermine 2026 12)[4]? = some ⟨2028, 2, 29⟩ ∧
    faelligNachEnde 2027 10 = ⟨2027, 12, 31⟩ ∧ vorgeschriebenFolgenlos ⟨2027, 3, 4⟩ ⟨2027, 3, 26⟩ = .offen := by
  decide +kernel

end AustrianLawLean.GSVG.Faelligkeit
