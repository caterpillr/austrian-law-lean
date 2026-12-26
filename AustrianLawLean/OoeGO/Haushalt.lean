import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Gemeindeordnung 1990: Kassenkredite, Darlehen, Haftungen, Nachtrag, Rechnungsabschluss und Genehmigungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Gemeindeordnung 1990, Gesetzesnummer 10000288, Fassung vom 26. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LOO…`):

* **§ 79 Abs 2** (`LOO40021582`): Ein Nachtragsvoranschlag ist jedenfalls erforderlich, „wenn Kreditüberschreitungen oder
  -übertragungen insgesamt 10 % der Einzahlungen der laufenden Geschäftstätigkeit gemäß dem Gemeindevoranschlag übersteigen“
  (Z 1) oder durch eine Kreditüberschreitung der Haushaltsausgleich oder der Ausgleich eines investiven Einzelvorhabens nicht
  mehr gegeben ist (Z 2; beides ist die Eingabe `ausgleichVerloren`).
* **§ 83** (`LOO40021583`): Kassenkredite, die auf Euro lauten, mit fixem oder EURIBOR-gebundenem Zinssatz; „aus den Einzahlungen
  der laufenden Geschäftstätigkeit binnen Jahresfrist zurückzuzahlen“ und höchstens „ein Viertel der Einzahlungen der laufenden
  Geschäftstätigkeit“; durch Verordnung der Landesregierung „bis zu einem Drittel“ (Abs 3). Für Investitionen nur, wenn der
  Haushaltsausgleich erreicht ist, die Einzahlung im selben Haushaltsjahr gesichert ist und die Rückzahlung nicht gefährdet wird
  (Abs 2).
* **§ 84 Abs 3 und 5** (`LOO40020339`): Ein Euro-Darlehen mit fixem oder EURIBOR-Zinssatz, das nicht endfällig ist oder der
  Vorfinanzierung von Förderungen dient, braucht die Genehmigung nur, wenn „der Gesamtstand an Darlehensschulden der Gemeinde
  ein Drittel der Einzahlungen der laufenden Geschäftstätigkeit“ überschreiten würde; die Gewährung eines Darlehens, wenn „der
  Gesamtstand an Darlehensforderungen der Gemeinde ein Viertel“ davon überschreiten würde.
* **§ 85 Abs 3 und 4** (`LOO40019996`): Haftungen brauchen die Genehmigung, wenn der Gesamtstand „ein Viertel der Einzahlungen der
  laufenden Geschäftstätigkeit“ übersteigen würde; sonst sind sie anzuzeigen, und die Aufsichtsbehörde hat „binnen acht Wochen
  nach Einlangen der vollständigen Anzeige“ zu untersagen, wenn die Haftungsobergrenze überschritten würde.
* **§ 92 Abs 3** (`LOO40025960`) und **§ 93 Abs 3** (`LOO40025961`): Vorlage an den Gemeinderat „spätestens drei Monate nach
  Ablauf des Haushaltsjahres“, Kenntnisnahme durch die Aufsichtsbehörde möglich „spätestens vier Monate nach Ablauf“.
* **§ 106 Abs 1 und 3** (`LOO40021585`): Genehmigung für den Erwerb unbeweglicher Sachen über 20 % der Einzahlungen, der nicht
  binnen drei Monaten zur Gänze zu entrichten ist „oder durch Übernahme von Hypothekarschulden gedeckt wird“, für Verpfändung und
  Veräußerung über 20 % und für Immobilienleasing. „Die Genehmigung gilt als erteilt, wenn die Aufsichtsbehörde nicht binnen drei
  Monaten nach Einlangen des vollständigen Antrags die Genehmigung versagt oder schriftlich der Gemeinde hierüber Bedenken
  geäußert oder um Aufklärung ersucht hat.“

## Geltungsbeginn

§§ 79, 83 und 106 ab dem 30. Oktober 2020, §§ 84 und 85 im Modell ab dem 1. Jänner 2020
(in Kraft seit 17. September bzw. 13. Juli 2019, aber nach den Übergangsbestimmungen zu LGBl. Nr. 52/2019 und 72/2019 gelten
für Maßnahmen des Haushaltsjahres 2019 die bisherigen haushaltsrechtlichen Bestimmungen weiter), §§ 92 und 93 ab dem
1. Juli 2025; für einen früheren Stichtag antwortet das Modell mit `none`. In § 83 Abs 2 Z 1 verlangte die Fassung bis
29. Oktober 2020 (`LOO40021357`) ein ausgeglichenes Ergebnis der laufenden Geschäftstätigkeit statt des Haushaltsausgleichs.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 in den Rechtssätzen (Justiz, VwGH, VfGH, LVwG): ‚GdO OÖ 1990‘ §§ 79, 83, 84 und 85 ohne
Treffer; § 106 nur VwGH 2 (18. Mai 2010, 2010/06/0035, und 28. Juni 1994, 94/05/0146: einen Rechtsanspruch in Verfahren
nach § 106 hat nach 2010/06/0035 nur die Gemeinde; nach 94/05/0146 hat außerhalb der §§ 102 und 106 niemand einen Anspruch auf
Ausübung des Aufsichtsrechts; beide ändern an den Antworten nichts). Allgemein zur Genehmigungspflicht eines
Leasingelements nach einer anderen Gemeindeordnung: OGH 25. Juni 2021, 8 Ob 103/20k (`ECLI:AT:OGH0002:2022:E132369`,
§ 104 K-AGO): ein nicht genehmigtes Geschäft ist schwebend unwirksam (nicht auf Oberösterreich übertragen).

## COVID-19

LGBl. Nr. 35/2020 (außer Kraft seit 31. Dezember 2020) Art I § 1 Abs 1: Bei Anzeigen und Anträgen mit Genehmigungsfiktion, die
ab dem 14. April 2020 und bis zum 29. Mai 2020 einlangten, begann die Frist am 2. Juni 2020. LGBl. Nr. 116/2020 Art I § 1
Abs 1: Bei Einlangen ab dem 24. November 2020 und bis zum 31. März 2021 verdoppelt sich die Frist, höchstens auf sechs Monate.
Beides ist in `untersagungsfristOffen` (§ 85) und `alsErteilt` (§ 106) gerechnet. *Lesart:* Die Nichtuntersagung nach § 85
Abs 4 zählt als Genehmigungsfiktion. Verordnungen, die diese Zeiten verlängern, wurden nicht gefunden (RIS, Landesgesetzblatt).

## Lesarten

* **§ 106 Abs 1 Z 1, Hypothekarschulden.** Der Satz lässt offen, ob die Übernahme von Hypothekarschulden die 20 %-Grenze auch
  braucht. Liegt der Preis nicht über 20 % und wird durch Hypotheken gedeckt, gibt das Modell `offen`.
* **§ 84 Abs 3 und 4 zusammen.** Abs 4 nimmt Darlehen von Bund, Land, Fonds und andere von der Genehmigungspflicht „gemäß Abs. 2“
  aus. Ob das auch für ein Darlehen der Art des Abs 3 gilt, das die Gesamtschuld über ein Drittel hebt, lässt der Text offen;
  das Modell gibt `offen`.
* **§ 79.** Abs 2 sagt, wann ein Nachtrag „jedenfalls“ erforderlich ist; ohne diese Fälle gibt `nachtragPflicht` `offen`.
* **§ 83 Abs 3.** Wie hoch die Verordnung die Grenze anhebt, ist Eingabe; mehr als ein Drittel erlaubt das Gesetz nicht. Ohne den
  gesonderten Beschluss des Gemeinderates bleibt es beim Viertel.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Viertel, Drittel, Viertel (`OoeGO.Haushalt.kassenkredit_nie_ueber_drittel`, `darlehen_bis_drittel_frei`).** Kassenkredite
  höchstens ein Viertel, mit Verordnung bis ein Drittel; Ein Euro-Darlehen mit fixem oder EURIBOR-Zins, das nicht endfällig ist oder der Vorfinanzierung öffentlicher
  Fördermittel dient, braucht bis zu einem Drittel Gesamtschuld keine Genehmigung.
* **Schweigen der Aufsicht gilt als Genehmigung (`ooego_schweigen_genehmigt`),** nach drei Monaten ab vollständigem Antrag.

## Nicht modelliert

* §§ 76 bis 78 (Voranschlag, Kundmachung, Haushaltsprovisorium), 80, 82, 84 Abs 1 (Zweck, Bedarf, Risikoanalyse als
  Voraussetzungen), Abs 2 (Verordnung), Abs 6 (Veranlagungen), 85 Abs 1, 2, 5 und 6 (Haftungsziele, Befristung), 86, 91.
* § 106 Abs 1 Z 3 (Immobilienleasing: immer genehmigungspflichtig, ohne eigene Funktion).
* § 106 Abs 2 (Versagungsgründe), Abs 3 Satz 3 (Hinweis in der Urkunde), Abs 4 (Anleihen).
* § 76 Abs 6: Der Gemeinderat setzt mit dem Voranschlag die Höhe der allenfalls aufzunehmenden Kassenkredite und Darlehen
  fest. Ob ein Betrag diese Höhe einhält, prüft kein Ergebnis des Modells; ein Ja heißt nur: die Grenzen des § 83 bzw. § 84
  sind eingehalten.

-/

-- Modultabelle: §§ 79, 83, 84, 85, 92, 93 und 106 Oö. GemO (Oberösterreich) | `kassenkredit_nie_ueber_drittel`, `darlehen_bis_drittel_frei`, `ooego_schweigen_genehmigt`

namespace AustrianLawLean.OoeGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 79 Abs 2: Nachtragsvoranschlag -/

/-- § 79 Abs 2 Z 1 und 2: Ist ein Nachtragsvoranschlag „jedenfalls“ erforderlich? `summe` sind alle Kreditüberschreitungen und
-übertragungen zusammen, `einzahlungen` die der laufenden Geschäftstätigkeit in Cent. Ohne Z 1 und 2 ist die Antwort `offen`:
Abs 1 kann den Nachtrag auch dann verlangen (neue Mittelverwendung). -/
def nachtragPflicht (summe einzahlungen : Nat) (ausgleichVerloren : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 10, 30⟩ stichtag
    (Wertung.oder (if imAnteil summe einzahlungen 10 100 then .offen else .ja) ausgleichVerloren)

/-- Beispiel. -/
example : nachtragPflicht 10000000 100000000 .nein ⟨2026, 1, 1⟩ = some .offen ∧
    nachtragPflicht 10000001 100000000 .nein ⟨2026, 1, 1⟩ = some .ja ∧
    nachtragPflicht 1 100000000 .ja ⟨2026, 1, 1⟩ = some .ja ∧
    nachtragPflicht 1 100000000 .offen ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-! ## § 83: Kassenkredite -/

/-- Ein Kassenkredit. `verordnet` ist die durch Verordnung angehobene Grenze in Cent, `beschlossen` der gesonderte Beschluss
des Gemeinderates dazu. -/
structure Kassenkredit where
  betrag : Nat
  einzahlungen : Nat
  euro : Bool
  zinsFixOderEuribor : Bool
  verordnet : Option Nat
  beschlossen : Bool

/-- § 83 Abs 1 und 3: Währung, Zinssatz und Höhe (Zweck und Rückzahlung prüfen `investitionsBedingungenErfuellt` und
`rueckzahlungRechtzeitig`). -/
def kassenkreditGrenzeEingehalten (k : Kassenkredit) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 10, 30⟩ stichtag
    (k.euro && k.zinsFixOderEuribor &&
      (imAnteil k.betrag k.einzahlungen 1 4 ||
        match k.verordnet with
        | some g => k.beschlossen && decide (k.betrag ≤ g) && imAnteil k.betrag k.einzahlungen 1 3
        | none => false))

/-- Über ein Drittel der Einzahlungen geht es auch mit Verordnung nicht. -/
theorem kassenkredit_nie_ueber_drittel (k : Kassenkredit) (s : Datum) (h : k.einzahlungen < k.betrag * 3) :
    kassenkreditGrenzeEingehalten k s ≠ some true := by
  have h3 : imAnteil k.betrag k.einzahlungen 1 3 = false := by
    unfold imAnteil
    rw [decide_eq_false_iff_not]
    omega
  have h4 : imAnteil k.betrag k.einzahlungen 1 4 = false := by
    unfold imAnteil
    rw [decide_eq_false_iff_not]
    omega
  unfold kassenkreditGrenzeEingehalten seit
  rw [h3, h4]
  split
  · cases k.verordnet <;> simp
  · simp

/-- Beispiel: 1,2 Mio. Euro Einzahlungen: 300 000 Euro gehen, 400 000 nur mit Verordnung und Beschluss. -/
example : kassenkreditGrenzeEingehalten ⟨30000000, 120000000, true, true, none, false⟩ ⟨2026, 1, 1⟩ = some true ∧
    kassenkreditGrenzeEingehalten ⟨40000000, 120000000, true, true, none, false⟩ ⟨2026, 1, 1⟩ = some false ∧
    kassenkreditGrenzeEingehalten ⟨40000000, 120000000, true, true, some 40000000, true⟩ ⟨2026, 1, 1⟩ = some true ∧
    kassenkreditGrenzeEingehalten ⟨40000000, 120000000, true, true, some 40000000, false⟩ ⟨2026, 1, 1⟩ = some false ∧
    kassenkreditGrenzeEingehalten ⟨30000000, 120000000, false, true, none, false⟩ ⟨2026, 1, 1⟩ = some false ∧
    kassenkreditGrenzeEingehalten ⟨30000000, 120000000, true, true, none, false⟩ ⟨2020, 10, 29⟩ = none := by decide +kernel

/-- § 83 Abs 2: Verwendung für Investitionen. -/
def investitionsBedingungenErfuellt (ausgleich : Wertung) (einzahlungImJahr rueckzahlungNichtGefaehrdet : Wertung)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 10, 30⟩ stichtag (Wertung.und ausgleich (Wertung.und einzahlungImJahr rueckzahlungNichtGefaehrdet))

/-- § 83 Abs 1 Satz 2: Rückzahlung binnen Jahresfrist. `none`: Rückzahlung vor der Aufnahme. -/
def rueckzahlungRechtzeitig (aufnahme rueckzahlung stichtag : Datum) : Option Wertung :=
  if Datum.lt rueckzahlung aufnahme then none
  else seit ⟨2020, 10, 30⟩ stichtag (binnenMonaten aufnahme rueckzahlung 12)

/-- Beispiel. -/
example : investitionsBedingungenErfuellt .ja .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧
    investitionsBedingungenErfuellt .ja .nein .offen ⟨2026, 1, 1⟩ = some .nein ∧
    investitionsBedingungenErfuellt .offen .ja .ja ⟨2026, 1, 1⟩ = some .offen ∧
    rueckzahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    rueckzahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    rueckzahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = none := by decide +kernel

/-! ## § 84: Darlehen -/

/-- § 84 Abs 3 und 4: Darlehensaufnahme. `euroZins` heißt: Euro und fixer oder EURIBOR-Zinssatz, `nichtEndfaelligOderVorfinanz`
ist Abs 3 Z 3, `abs4` eine der Gruppen des Abs 4 (Bund, Land oder Fonds; Siedlungswasserwirtschaft mit Umgliederung;
Finanzierungsplan). -/
structure Darlehen where
  euroZins : Bool
  nichtEndfaelligOderVorfinanz : Bool
  abs4 : Bool
  schuldenDanach : Nat
  einzahlungen : Nat

/-- § 84 Abs 2 bis 4: braucht die Aufnahme die aufsichtsbehördliche Genehmigung? -/
def darlehenGenehmigungNoetig (d : Darlehen) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if d.euroZins && d.nichtEndfaelligOderVorfinanz then
       (if imAnteil d.schuldenDanach d.einzahlungen 1 3 then .nein else if d.abs4 then .offen else .ja)
     else if d.euroZins && d.abs4 then .nein
     else .ja)

/-- Ein Euro-Darlehen mit fixem oder EURIBOR-Zins, nicht endfällig, bis zur Gesamtschuld von einem Drittel ist
genehmigungsfrei. -/
theorem darlehen_bis_drittel_frei (d : Darlehen) (s : Datum) (hs : Datum.le ⟨2020, 1, 1⟩ s = true) (hz : d.euroZins = true)
    (hn : d.nichtEndfaelligOderVorfinanz = true) (h : d.schuldenDanach * 3 ≤ d.einzahlungen) :
    darlehenGenehmigungNoetig d s = some .nein := by
  have h3 : imAnteil d.schuldenDanach d.einzahlungen 1 3 = true := by
    unfold imAnteil
    rw [decide_eq_true_eq]
    omega
  unfold darlehenGenehmigungNoetig seit
  rw [ite_eq_left hs, hz, hn, h3]
  rfl

/-- § 84 Abs 5: Gewährung eines Darlehens; `forderungenDanach` ist der Gesamtstand an Darlehensforderungen. -/
def gewaehrungGenehmigungNoetig (forderungenDanach einzahlungen : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (!imAnteil forderungenDanach einzahlungen 1 4)

/-- Beispiel: 900 000 Euro Einzahlungen. -/
example : darlehenGenehmigungNoetig ⟨true, true, false, 30000000, 90000000⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    darlehenGenehmigungNoetig ⟨true, true, false, 30000001, 90000000⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    darlehenGenehmigungNoetig ⟨true, true, true, 30000001, 90000000⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    darlehenGenehmigungNoetig ⟨true, false, false, 1, 90000000⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    darlehenGenehmigungNoetig ⟨true, false, true, 90000000, 90000000⟩ ⟨2026, 1, 1⟩ = some .nein ∧
    darlehenGenehmigungNoetig ⟨false, true, true, 1, 90000000⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    gewaehrungGenehmigungNoetig 22500000 90000000 ⟨2026, 1, 1⟩ = some false ∧
    gewaehrungGenehmigungNoetig 22500001 90000000 ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-! ## § 85: Haftungen -/

/-- § 85 Abs 3: Genehmigung, wenn der Gesamtstand der Haftungen ein Viertel übersteigen würde. -/
def haftungGenehmigungNoetig (stand einzahlungen : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (!imAnteil stand einzahlungen 1 4)

/-! ### Fristen in der Pandemie -/

/-- LGBl. Nr. 35/2020 Art I § 1 Abs 1: Bei Einlangen vom 14. April bis 29. Mai 2020 beginnt die Frist am 2. Juni 2020. -/
def fristbeginn (einlangen : Datum) : Datum :=
  if Datum.le ⟨2020, 4, 14⟩ einlangen && Datum.le einlangen ⟨2020, 5, 29⟩ then ⟨2020, 6, 2⟩ else einlangen

/-- LGBl. Nr. 116/2020 Art I § 1 Abs 1: Bei Einlangen vom 24. November 2020 bis 31. März 2021 verdoppelt sich die Frist. -/
def fristVerdoppelt (einlangen : Datum) : Bool :=
  Datum.le ⟨2020, 11, 24⟩ einlangen && Datum.le einlangen ⟨2021, 3, 31⟩

/-- § 85 Abs 4: Läuft die Achtwochenfrist zur Untersagung am Tag `tag` noch? `none`: Tag vor dem Einlangen. -/
def untersagungsfristOffen (einlangen tag stichtag : Datum) : Option Wertung :=
  if Datum.lt tag einlangen then none
  else seit ⟨2020, 1, 1⟩ stichtag
    (let b := fristbeginn einlangen
     if Datum.lt tag b then .ja else binnenTagen b tag (if fristVerdoppelt einlangen then 112 else 56))

/-- Beispiel: Anzeige vollständig am 2. März 2026, Fristende 27. April 2026. -/
example : haftungGenehmigungNoetig 25 100 ⟨2026, 1, 1⟩ = some false ∧ haftungGenehmigungNoetig 26 100 ⟨2026, 1, 1⟩ = some true ∧
    untersagungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    untersagungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    untersagungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- Die Ränder der Pandemiefristen: 13. April 2020 noch ab Einlangen, 14. April und 29. Mai ab 2. Juni (acht Wochen bis 28.
Juli), 30. Mai wieder ab Einlangen; ab 24. November 2020 verdoppelt. -/
example : untersagungsfristOffen ⟨2020, 4, 13⟩ ⟨2020, 6, 9⟩ ⟨2020, 6, 9⟩ = some .nein ∧
    untersagungsfristOffen ⟨2020, 4, 14⟩ ⟨2020, 7, 28⟩ ⟨2020, 6, 2⟩ = some .ja ∧
    untersagungsfristOffen ⟨2020, 4, 14⟩ ⟨2020, 7, 29⟩ ⟨2020, 6, 2⟩ = some .nein ∧
    untersagungsfristOffen ⟨2020, 4, 14⟩ ⟨2020, 5, 1⟩ ⟨2020, 5, 1⟩ = some .ja ∧
    untersagungsfristOffen ⟨2020, 5, 29⟩ ⟨2020, 7, 28⟩ ⟨2020, 6, 2⟩ = some .ja ∧
    untersagungsfristOffen ⟨2020, 5, 30⟩ ⟨2020, 7, 28⟩ ⟨2020, 6, 2⟩ = some .nein ∧
    untersagungsfristOffen ⟨2020, 11, 23⟩ ⟨2021, 1, 19⟩ ⟨2020, 11, 24⟩ = some .nein ∧
    untersagungsfristOffen ⟨2020, 11, 24⟩ ⟨2021, 3, 16⟩ ⟨2020, 11, 24⟩ = some .ja ∧
    untersagungsfristOffen ⟨2021, 3, 31⟩ ⟨2021, 5, 27⟩ ⟨2021, 3, 31⟩ = some .ja ∧
    untersagungsfristOffen ⟨2021, 4, 1⟩ ⟨2021, 5, 28⟩ ⟨2021, 4, 1⟩ = some .nein := by decide +kernel

/-- Der letzte Tag der verdoppelten Frist (112 Tage ab 1. März 2021: 21. Juni 2021) und der Tag danach. -/
example : untersagungsfristOffen ⟨2021, 3, 1⟩ ⟨2021, 6, 21⟩ ⟨2021, 3, 1⟩ = some .ja ∧
    untersagungsfristOffen ⟨2021, 3, 1⟩ ⟨2021, 6, 22⟩ ⟨2021, 3, 1⟩ = some .nein := by decide +kernel

/-! ## §§ 92, 93: Rechnungsabschluss -/

/-- § 92 Abs 3: Vorlage an den Gemeinderat spätestens drei Monate nach Ablauf des Haushaltsjahres. -/
def abschlussAnGemeinderat (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2025 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2025, 7, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 3)

/-- § 93 Abs 3: Kenntnis der Aufsichtsbehörde spätestens vier Monate nach Ablauf. -/
def abschlussAnAufsicht (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2025 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2025, 7, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 4)

/-- Beispiel. -/
example : abschlussAnGemeinderat 2026 ⟨2027, 3, 31⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnGemeinderat 2026 ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnAufsicht 2026 ⟨2027, 4, 30⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussAnGemeinderat 2024 ⟨2025, 3, 31⟩ ⟨2025, 7, 1⟩ = none ∧
    abschlussAnGemeinderat 2025 ⟨2026, 3, 31⟩ ⟨2025, 6, 30⟩ = none ∧
    abschlussAnGemeinderat 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnGemeinderat 2025 ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    abschlussAnAufsicht 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

/-! ## § 106: Erwerb, Verkauf und Leasing -/

/-- § 106 Abs 1 Z 1: Genehmigung für den Erwerb; `binnenDreiMonaten` heißt: der Preis ist binnen drei Monaten nach Abschluss
zur Gänze zu entrichten. -/
def erwerbGenehmigungNoetig (preis einzahlungen : Nat) (binnenDreiMonaten hypotheken : Bool) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2020, 10, 30⟩ stichtag
    (if !imAnteil preis einzahlungen 20 100 then Wertung.ofBool (!binnenDreiMonaten || hypotheken)
     else if hypotheken then .offen else .nein)

/-- § 106 Abs 1 Z 2: Verpfändung und Veräußerung über 20 %. -/
def veraeusserungGenehmigungNoetig (wert einzahlungen : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 10, 30⟩ stichtag (!imAnteil wert einzahlungen 20 100)

/-- § 106 Abs 3: Gilt die Genehmigung am Tag `tag` als erteilt? `reagiertAm`: Tag, an dem die Aufsichtsbehörde versagt, Bedenken
geäußert oder um Aufklärung ersucht hat (`none`: nicht). Nur eine Reaktion innerhalb der Frist hindert die Fiktion. Mit den
Pandemiefristen (`fristbeginn`, `fristVerdoppelt`). `none`: Tag oder Reaktion vor dem Einlangen. -/
def alsErteilt (vollstaendigerAntrag tag : Datum) (reagiertAm : Option Datum) (stichtag : Datum) : Option Wertung :=
  if Datum.lt tag vollstaendigerAntrag || reagiertAm.any (Datum.lt · vollstaendigerAntrag) then none
  else seit ⟨2020, 10, 30⟩ stichtag
    (let b := fristbeginn vollstaendigerAntrag
     let n := if fristVerdoppelt vollstaendigerAntrag then 6 else 3
     let abgelaufen := if Datum.lt tag b then .nein else Wertung.nicht (binnenMonaten b tag n)
     match reagiertAm with
     | none => abgelaufen
     | some d => Wertung.und abgelaufen (Wertung.nicht (if Datum.lt d b then .ja else binnenMonaten b d n)))

/-- Schweigt die Aufsichtsbehörde bis nach dem Ende der Frist, gilt die Genehmigung als erteilt (ohne Pandemiefristen). -/
theorem ooego_schweigen_genehmigt (a t s : Datum) (hs : Datum.le ⟨2020, 10, 30⟩ s = true) (ha : Datum.lt t a = false)
    (hb : fristbeginn a = a) (hv : fristVerdoppelt a = false) (h : binnenMonaten a t 3 = .nein) :
    alsErteilt a t none s = some .ja := by
  unfold alsErteilt seit
  simp [ha, ite_eq_left hs, hb, hv, h, Wertung.nicht]

/-- Beispiel: Einzahlungen 1 Mio. Euro, 20 % sind 200 000 Euro. -/
example : erwerbGenehmigungNoetig 20000001 100000000 false false ⟨2026, 1, 1⟩ = some .ja ∧
    erwerbGenehmigungNoetig 20000001 100000000 true false ⟨2026, 1, 1⟩ = some .nein ∧
    erwerbGenehmigungNoetig 20000000 100000000 false false ⟨2026, 1, 1⟩ = some .nein ∧
    erwerbGenehmigungNoetig 100 100000000 false true ⟨2026, 1, 1⟩ = some .offen ∧
    veraeusserungGenehmigungNoetig 20000000 100000000 ⟨2026, 1, 1⟩ = some false ∧
    veraeusserungGenehmigungNoetig 20000001 100000000 ⟨2026, 1, 1⟩ = some true ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ none ⟨2026, 3, 2⟩ = some .ja ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ none ⟨2026, 3, 2⟩ = some .nein ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 3, 2⟩ = some .nein ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 6, 4⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 3, 2⟩ = some .ja ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ none ⟨2026, 3, 2⟩ = none ∧
    alsErteilt ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 2⟩ = none ∧
    alsErteilt ⟨2020, 4, 14⟩ ⟨2020, 9, 2⟩ none ⟨2020, 11, 1⟩ = some .nein ∧
    alsErteilt ⟨2020, 4, 14⟩ ⟨2020, 9, 3⟩ none ⟨2020, 11, 1⟩ = some .ja ∧
    alsErteilt ⟨2020, 4, 14⟩ ⟨2020, 5, 1⟩ none ⟨2020, 11, 1⟩ = some .nein ∧
    alsErteilt ⟨2020, 11, 24⟩ ⟨2021, 5, 23⟩ none ⟨2020, 11, 24⟩ = some .nein ∧
    alsErteilt ⟨2020, 11, 24⟩ ⟨2021, 5, 25⟩ none ⟨2020, 11, 24⟩ = some .offen ∧
    alsErteilt ⟨2020, 11, 24⟩ ⟨2021, 5, 26⟩ none ⟨2020, 11, 24⟩ = some .ja := by decide +kernel

/-- Eine Reaktion noch vor dem 2. Juni 2020 hindert die Fiktion. -/
example : alsErteilt ⟨2020, 4, 14⟩ ⟨2020, 9, 3⟩ (some ⟨2020, 5, 1⟩) ⟨2020, 11, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.OoeGO.Haushalt
