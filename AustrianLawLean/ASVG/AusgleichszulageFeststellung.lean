import AustrianLawLean.ASVG.AusgleichszulageAnspruch
import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.Grundlagen.Fristende

/-!
# Höhe, Beginn, Ende und Jahresausgleich der Ausgleichszulage (§§ 296, 298 Abs 2 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 296 (`NOR40270822`), § 298 Abs 2 (`NOR40114517`).

Zitate:
* **§ 296 Abs 1 ASVG:** „gebührt in der Höhe des Unterschiedes zwischen der Summe aus Pension, Nettoeinkommen (§ 292)“
* **§ 296 Abs 2 ASVG:** „Sie gebührt ab dem Tag, an dem die Voraussetzungen für den Anspruch erfüllt sind.“
  „so gebührt sie frühestens ab dem Beginn des vor dem Tag der Antragstellung liegenden vollen Kalendermonates.“
  „endet mit dem Ende des Monates, in dem die Voraussetzungen für den Anspruch wegfallen.“
  „so wird sie mit dem Ende des der Änderung vorangehenden Monates wirksam.“
* **§ 296 Abs 4 ASVG:** „so ist dieser Überbezug gegen die Pensionsnachzahlung aufzurechnen.“
* **§ 296 Abs 5 ASVG:** „bis 31. März des folgenden Kalenderjahres die Durchführung eines Jahresausgleiches beantragen.“
* **§ 298 Abs 2 ASVG:** „innerhalb von zwei Monaten nach ihrer Zustellung nicht nach“ „mit dem dem Ablauf von weiteren zwei Monaten folgenden Monatsersten zurückzuhalten.“
* **§ 296 Abs 6 Z 2 ASVG:** „ist anstelle des Richtsatzes die Pensionshöhe anzusetzen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz), ‚ASVG §296‘ abgefragt am 29. Dezember 2026 (18 Treffer, 10 gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0104907** (`ECLI:AT:OGH0002:1996:RS0104907`): »Da die erstmalige Feststellung der Ausgleichszulage von amtswegen erfolgt, ist neben dem Pensionsantrag kein gesonderter Antrag auf Ausgleichszulage erforderlich.«
* **OGH RS0114062** (`ECLI:AT:OGH0002:2000:RS0114062`): »Nur die erstmalige Entscheidung über die Ausgleichszulage im Zusammenhang mit der Pensionsgewährung erfolgt amtswegig.«
* **OGH RS0041270** (`ECLI:AT:OGH0002:1989:RS0041270`): »Bei der Neufeststellung der Ausgleichszulage nach § 296 Abs 3 ASVG besteht keine Bindung an die Grundlagen früherer Entscheidungen.«
* **OGH RS0135221** (`ECLI:AT:OGH0002:2024:RS0135221`): »in analoger Anwendung der §§ 99, 296 Abs 3 ASVG zur Entziehung des Ausgleichszulagenanspruchs berechtigt.« Diese Entziehung mit
  Bevorschussung ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Das gleiche gilt‘:** Satz 5 schließt an Satz 4 (Ende mit Monatsende) an und spricht von Erhöhung und Herabsetzung. Für die
  Erhöhung passt ein Ende mit Monatsende nicht zu den Sätzen 2 und 3; das Modell rechnet nur die Herabsetzung.
* **Jahresausgleich Z 3:** Satz 1 zieht auch die ausgezahlte Ausgleichszulage ab, Satz 2 vergleicht den Rest noch einmal mit ihr.
  Wörtlich zweimal abzuziehen ergibt keinen Sinn; das Modell erstattet den nach Satz 1 verbleibenden Betrag.

## Befunde

* **Höhe (`asvg_az_hoehe_differenz`):** Die Ausgleichszulage füllt genau auf den Richtsatz auf und ist nie negativ.
* **Später Antrag (`asvg_az_antrag_ein_monat_rueckwirkend`):** Wer die Voraussetzungen erst nach der Pensionsgewährung erfüllt
  und später beantragt, bekommt die Zulage frühestens ab Beginn des Monats vor dem Antragstag.
* **Jahresausgleich (`asvg_jahresausgleich_bis_31_maerz`):** Bei unregelmäßigen Einkünften kann der Ausgleich bis 31. März
  beantragt werden.

## Annahmen und Lesarten

* Der Beginn mit einem Antrag gilt für Fälle außerhalb der Erstfeststellung mit dem Pensionsantrag; für diese sagt RS0104907 nur,
  dass kein eigener Antrag nötig ist.
* Die Summe des Jahresausgleichs zieht Pensionen mit Sonderzahlungen, ausgezahlte Zulagen, Nettoeinkommen, Unterhalt und
  Einkünfte aus Land- und Forstwirtschaft als eine Eingabe ab.
* Ob sich der 31. März an einem freien Tag verschiebt, lässt das Modell an solchen Tagen offen.

## Mutation

Die Überlebenden sind gleichwertig (bei gleichem Tag liefern beide Zweige dasselbe; `anspruchsende` ist der Monatsletzte).
`monatsletzter`, `anspruchsende` und `ansatz` haben keinen Mutanten, ihre Sätze rechnen die Werte nach.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p298/abs1: Anzeigepflicht, gerechnet in `Meldungen`.
* @nicht-modelliert 10008147/p298/abs3: Mitteilungen der Sozialhilfeträger.
* @nicht-modelliert 10008147/p296/abs2/satz1: Zeitpunkt der erstmaligen Feststellung (RS0104907: keine eigene Voraussetzung).
* @nicht-modelliert 10008147/p296/abs2/satz5: Siehe Spannungen: Verweis auf Satz 4 für die Herabsetzung, dort gerechnet; die Erhöhung ist unklar.
* @nicht-modelliert 10008147/p296/abs6/satz1: Einleitungssatz der Grundsätze.
* @nicht-modelliert 10008147/p296/abs6/z1/satz2: Richtsatz der Sonderzahlungen: Eingabe in der Liste der Monatsansätze.
-/

-- Modultabelle: §§ 296, 298 Abs 2 ASVG, OGH RS0104907, RS0114062 | `asvg_az_hoehe_differenz`, `asvg_az_antrag_ein_monat_rueckwirkend`, `asvg_jahresausgleich_bis_31_maerz`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.AusgleichszulageFeststellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 296 Abs 1: Höhe (Cent je Monat): Richtsatz minus Pension, Nettoeinkommen und Beträge nach § 294, nie unter 0.
    @key 10008147/p296/abs1 -/
def hoehe (richtsatz pension netto unterhalt : Nat) : Nat := richtsatz - (pension + netto + unterhalt)

/-- Befund: Die Zulage füllt genau auf den Richtsatz auf. -/
theorem asvg_az_hoehe_differenz :
    (∀ r p n u, p + n + u ≤ r → p + n + u + hoehe r p n u = r) ∧ hoehe 135157 100000 10000 5000 = 20157 ∧
    hoehe 135157 135157 0 0 = 0 ∧ hoehe 135157 135156 0 0 = 1 ∧ hoehe 135157 200000 0 0 = 0 := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro r p n u h; simp [hoehe]; omega

/-- Der erste Tag des Monats vor dem Monat von `d`. -/
def ersterVormonat (d : Datum) : Datum :=
  if d.monat = 1 then ⟨d.jahr - 1, 12, 1⟩ else ⟨d.jahr, d.monat - 1, 1⟩

/-- § 296 Abs 2 Satz 2 und 3: Beginn bei einem Antrag: der Tag der erfüllten Voraussetzungen, frühestens aber der Beginn des
    vollen Kalendermonats vor dem Antragstag.
    @key 10008147/p296/abs2/satz2
    @key 10008147/p296/abs2/satz3 -/
def beginnBeiAntrag (erfuellt antrag : Datum) : Datum :=
  if Datum.lt erfuellt (ersterVormonat antrag) then ersterVormonat antrag else erfuellt

/-- Befund: Ein Jahr nach Erfüllung beantragt, beginnt die Zulage am Ersten des Vormonats; beantragt im Folgemonat, noch am Tag
    der Erfüllung. -/
theorem asvg_az_antrag_ein_monat_rueckwirkend :
    beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2028, 1, 20⟩ = ⟨2027, 12, 1⟩ ∧ beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2027, 2, 28⟩ = ⟨2027, 1, 10⟩ ∧
    beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2027, 3, 1⟩ = ⟨2027, 2, 1⟩ ∧ beginnBeiAntrag ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 2, 1⟩ ∧
    beginnBeiAntrag ⟨2027, 6, 5⟩ ⟨2027, 6, 5⟩ = ⟨2027, 6, 5⟩ := by decide +kernel

/-- Der letzte Tag des Monats von `d`. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 296 Abs 2 Satz 4: Ende des Anspruchs: mit Ende des Monats, in dem die Voraussetzungen wegfallen.
    @key 10008147/p296/abs2/satz4 -/
def anspruchsende (wegfall : Datum) : Datum := monatsletzter wegfall

theorem asvg_az_ende_monatsletzter :
    anspruchsende ⟨2027, 2, 1⟩ = ⟨2027, 2, 28⟩ ∧ anspruchsende ⟨2028, 2, 29⟩ = ⟨2028, 2, 29⟩ := by decide +kernel

/-- § 296 Abs 2 Satz 6: Wirksamwerden einer Herabsetzung: beruht sie auf einer gesetzlich bedingten Änderung der Pension oder
    des Nettoeinkommens, mit Ende des Vormonats der Änderung; sonst mit Ende des Änderungsmonats (Satz 4).
    @key 10008147/p296/abs2/satz6 -/
def herabsetzungWirksam (gesetzlicheAenderung : Bool) (aenderung : Datum) : Datum :=
  if gesetzlicheAenderung then monatsletzter (ersterVormonat aenderung) else monatsletzter aenderung

theorem asvg_herabsetzung_nach_gesetz_frueher :
    herabsetzungWirksam true ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧ herabsetzungWirksam false ⟨2027, 1, 1⟩ = ⟨2027, 1, 31⟩ := by
  decide +kernel

/-- Gründe einer Erhöhung der Ausgleichszulage. -/
inductive Erhoehungsgrund where
  /-- § 292 Abs 4 lit h (Freibetrag der Lehrlingsentschädigung) oder § 293 Abs 2 (Richtsatzanpassung). -/
  | freibetragOderAnpassung
  | andererGrund
  deriving DecidableEq, Repr

/-- § 296 Abs 2 Satz 7: Ob die Erhöhung von Amts wegen festzustellen ist; für andere Gründe sagt der Satz nichts.
    @key 10008147/p296/abs2/satz7 -/
def erhoehungVonAmtsWegen : Erhoehungsgrund → Wertung
  | .freibetragOderAnpassung => ja
  | .andererGrund => offen

theorem asvg_anpassung_von_amts_wegen :
    erhoehungVonAmtsWegen .freibetragOderAnpassung = ja ∧ erhoehungVonAmtsWegen .andererGrund = offen := by decide

/-- Ob neu festzustellen ist. -/
inductive Neufeststellung where
  | keine
  /-- Der Träger hat auf Antrag oder von Amts wegen neu festzustellen. -/
  | pflicht
  deriving DecidableEq, Repr

/-- § 296 Abs 3: Neufeststellung bei Änderung der maßgebenden Sach- und Rechtslage.
    @key 10008147/p296/abs3 -/
def neufeststellung (lageGeaendert : Bool) : Neufeststellung := if lageGeaendert then .pflicht else .keine

theorem asvg_neufeststellung : neufeststellung true = .pflicht ∧ neufeststellung false = .keine := by decide

/-- Wem die Pensionsnachzahlung zusteht. -/
inductive Nachzahlungsempfaenger where
  | pensionsberechtigte
  /-- Partner im gemeinsamen Haushalt mit rechtmäßigem Aufenthalt. -/
  | partnerImHaushalt
  | andere
  deriving DecidableEq, Repr

/-- § 296 Abs 4: Aufzurechnender Betrag (Cent): Überbezug der Zulage gegen die Nachzahlung; bei anderen Empfängern sagt der Text
    nichts.
    @key 10008147/p296/abs4 -/
def aufrechnung (e : Nachzahlungsempfaenger) (ueberbezug nachzahlung : Nat) : Option Nat :=
  match e with
  | .andere => none
  | _ => some (min ueberbezug nachzahlung)

theorem asvg_aufrechnung_hoechstens_nachzahlung :
    aufrechnung .pensionsberechtigte 500 300 = some 300 ∧ aufrechnung .partnerImHaushalt 300 500 = some 300 ∧
    aufrechnung .andere 300 500 = none := by decide

/-- § 296 Abs 5 Satz 1: Der Antrag auf Jahresausgleich setzt voraus, dass sonstige Nettoeinkünfte weniger als 14mal jährlich oder
    in unterschiedlicher Höhe bezogen wurden.
    @key 10008147/p296/abs5/satz1 -/
def jahresausgleichZulaessig (wenigerAls14 unterschiedlich : Bool) : Bool := wenigerAls14 || unterschiedlich

/-- § 296 Abs 5 Satz 1: Antrag beim Träger bis 31. März des folgenden Jahres.
    @key 10008147/p296/abs5/satz1 -/
def jahresausgleichRechtzeitig (jahr : Nat) (antrag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 3, 31⟩ antrag

/-- § 296 Abs 5 Satz 2: Der Ausgleich kann im Folgejahr auch von Amts wegen erfolgen; ein Anspruch darauf folgt daraus nicht.
    @key 10008147/p296/abs5/satz2 -/
def jahresausgleichAmtswegig (imFolgejahr : Bool) : Wertung := if imFolgejahr then offen else nein

/-- Befund: Der Antrag für 2027 ist bis 31. März 2028 rechtzeitig. -/
theorem asvg_jahresausgleich_bis_31_maerz :
    jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧ jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein ∧
    jahresausgleichZulaessig true false = true ∧ jahresausgleichZulaessig false true = true ∧
    jahresausgleichZulaessig false false = false ∧ jahresausgleichAmtswegig true = offen ∧
    jahresausgleichAmtswegig false = nein := by decide +kernel

/-- Warum in einem Monat statt des Richtsatzes die Pension angesetzt wird. -/
inductive Monatslage where
  | regulaer
  /-- Wegen Auslandsaufenthalts keine Zulage (Ansatz: die Pension). -/
  | ausland
  /-- Pension ruht wegen Haft (Ansatz: die Pension in der den Angehörigen gebührenden Höhe). -/
  | haft
  deriving DecidableEq, Repr

/-- § 296 Abs 6 Z 1 und 2: Ansatz eines Monats (Cent): Richtsatz, sonst die Pension.
    @key 10008147/p296/abs6/z1/satz1
    @key 10008147/p296/abs6/z2 -/
def ansatz (lage : Monatslage) (richtsatz pension angehoerigenPension : Nat) : Nat :=
  match lage with
  | .regulaer => richtsatz
  | .ausland => pension
  | .haft => angehoerigenPension

theorem asvg_ansatz_ausland_haft :
    ansatz .regulaer 135157 90000 40000 = 135157 ∧ ansatz .ausland 135157 90000 40000 = 90000 ∧
    ansatz .haft 135157 90000 40000 = 40000 := by decide

/-- § 296 Abs 6 Z 3 und Abs 7: Erstattungsbetrag: Summe der Monatsansätze (nur die Zeiträume mit Pension) minus alles, was im
    Jahr gebührte oder anzurechnen ist; nie unter 0.
    @key 10008147/p296/abs6/z3
    @key 10008147/p296/abs7 -/
def jahresausgleichBetrag (ansaetze : List Nat) (gebuehrtUndAnzurechnen : Nat) : Nat := ansaetze.sum - gebuehrtUndAnzurechnen

theorem asvg_jahresausgleich_teiljahr :
    jahresausgleichBetrag [135157, 135157] 270000 = 314 ∧ jahresausgleichBetrag [135157] 135157 = 0 ∧
    jahresausgleichBetrag [135157] 200000 = 0 ∧ jahresausgleichBetrag [] 0 = 0 := by decide

/-- § 298 Abs 2 Satz 1: Spätestens in diesem Abstand (Monate) muss der Träger zur Meldung auffordern.
    @key 10008147/p298/abs2/satz1 -/
def aufforderungsAbstandMonate (zweifelAmAufenthalt : Bool) : Nat := if zweifelAmAufenthalt then 12 else 36

/-- § 298 Abs 2 Satz 2: Letzter Tag der zwei Monate nach Zustellung der Aufforderung (ohne Verschiebung an freien Tagen).
    @key 10008147/p298/abs2/satz2 -/
def meldefristEnde (zustellung : Datum) : Datum := zustellung.plusMonate 2

/-- § 298 Abs 2 Satz 2: Ab wann die Zulage zurückzuhalten ist, wenn der Aufforderung nicht nachgekommen wird: mit dem
    Monatsersten, der auf den Ablauf weiterer zwei Monate folgt. -/
def zurueckhaltungAb (zustellung : Datum) : Datum :=
  VersicherungsfallPension223.naechsterErster ((zustellung.plusMonate 4).plusTage 1)

/-- § 298 Abs 2 Satz 3: Nachzahlung, wenn die Meldung nachgeholt ist oder der Träger sonst Kenntnis hat und die Zulage nicht
    wegzufallen hat.
    @key 10008147/p298/abs2/satz3 -/
def nachzuzahlen (meldungOderKenntnis hatWegzufallen : Bool) : Wertung :=
  if meldungOderKenntnis && !hatWegzufallen then ja else nein

/-- Befund: Wer der Aufforderung nicht binnen zwei Monaten folgt, dem wird die Zulage nach weiteren zwei Monaten
    zurückgehalten; sie wird nachgezahlt, wenn die Meldung kommt. -/
theorem asvg_az_meldeaufforderung :
    aufforderungsAbstandMonate true = 12 ∧ aufforderungsAbstandMonate false = 36 ∧
    meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ ∧ zurueckhaltungAb ⟨2027, 1, 15⟩ = ⟨2027, 6, 1⟩ ∧
    zurueckhaltungAb ⟨2027, 1, 31⟩ = ⟨2027, 6, 1⟩ ∧ zurueckhaltungAb ⟨2027, 2, 1⟩ = ⟨2027, 7, 1⟩ ∧
    nachzuzahlen true false = ja ∧ nachzuzahlen true true = nein ∧ nachzuzahlen false false = nein := by decide +kernel

end AustrianLawLean.ASVG.AusgleichszulageFeststellung
