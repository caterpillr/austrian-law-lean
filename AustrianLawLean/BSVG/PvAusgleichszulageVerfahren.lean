import AustrianLawLean.GSVG.PvAusgleichszulageVerfahren
import AustrianLawLean.BSVG.Meldung

/-!
# BSVG: Höhe, Feststellung, Meldung und Bonus der Ausgleichszulage (§§ 143 bis 147a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 143 (`NOR40006194`), § 144 (`NOR40270635`), § 145 (`NOR40006196`), § 146 (`NOR40114666`), § 147 (`NOR40006198`), § 147a (`NOR40270636`).
Beträge des Bonus 2026 (RIS-Anmerkungen) und 2027 (BGBl. II Nr. 386/2026: dieselben wie § 299a ASVG). BGBl. I Nr. 146/2026
ändert diese Paragraphen nicht.

Personenkreis: Bezieher einer Pension nach dem BSVG; kein Geburtsjahrgang. Die Fassungen der §§ 144 und 147a gelten seit
25. Juli 2025.

**Wortvergleich mit §§ 152 bis 156a GSVG:** gleich bis auf die Verweise (§ 146 Abs 1 verweist auf § 18). Zwei Abweichungen im
Text: § 146 Abs 3 schreibt ‚bekanntgewordene‘ zusammen, und § 147a Abs 7 Z 1 nennt statt des GSVG zum zweiten Mal das „BSVG“
(Spannung). Gerechnet ist über die ASVG- und GSVG-Regeln.

Zitate:
* **§ 144 Abs 1 BSVG:** „Die Ausgleichszulage gebührt in der Höhe des Unterschiedes“
* **§ 144 Abs 2 Satz 3 BSVG:** „frühestens ab dem Beginn des vor dem Tag der Antragstellung liegenden vollen Kalendermonates.“
* **§ 144 Abs 5 BSVG:** „bis 31. März des folgenden Kalenderjahres die Durchführung eines Jahresausgleiches beantragen.“
* **§ 146 Abs 1 BSVG:** „dem Versicherungsträger gemäß § 18 anzuzeigen.“
* **§ 147a Abs 1 Z 1 BSVG:** „mindestens 360 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit“
* **§ 147a Abs 7 Z 1 BSVG:** „§§ 3 Abs. 3 Z 1 und 2 oder 116 Abs. 1 Z 3 BSVG“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz): `BSVG §144` 5 Treffer, `§146` 7 Treffer, `§143`, `§145`, `§147`, `§147a` je 0 Treffer
(heißt nur: unter dieser Norm nichts verzeichnet). VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0104907** (`ECLI:AT:OGH0002:1996:RS0104907`) und **RS0114062** (`ECLI:AT:OGH0002:2000:RS0114062`): Nur die erstmalige Feststellung geht von Amts wegen mit dem Pensionsantrag; wer die Voraussetzungen erst später erfüllt, braucht einen Antrag.
* **OGH RS0104909** (`ECLI:AT:OGH0002:1996:RS0104909`): Die amtswegige Neufeststellung nach Abs 3 gilt nur für laufende Ausgleichszulagen.
* **OGH RS0104908** (`ECLI:AT:OGH0002:1996:RS0104908`): Abs 2 Satz 2 und 3 sind materiell-rechtlich, Abs 3 ist eine Verfahrensregel.
* **OGH RS0083688** (`ECLI:AT:OGH0002:1993:RS0083688`): Wer nach §§ 18 und 146 melden muss, muss bei Anhaltspunkten nachforschen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 147a Abs 7 Z 1 nennt neben den Wehr- und Zivildienstzeiten des BSVG (‚dieses Bundesgesetzes‘) und des ASVG die „§§ 3
  Abs. 3 Z 1 und 2 oder 116 Abs. 1 Z 3 BSVG“. Nach der Parallele in § 156a Abs 7 Z 1 GSVG und nach Z 2, die dort das GSVG nennt,
  ist offenbar das GSVG gemeint; so schon die Kundmachung BGBl. I Nr. 84/2019. Die Rechnung hängt davon nicht ab: Die Monate sind Eingabe.
* § 146 Abs 1 nennt für die Anzeige nur Nettoeinkommen und Richtsatzumstände und verweist auf § 18; die Fristen dort (zwei
  Wochen, für Erwerbseinkommen während eines Pensionsbezugs sieben Tage) werden sinngemäß übernommen.

## Befunde

* **Die Zulage füllt genau auf den Richtsatz auf (`bsvg_az_hoehe_differenz`).**
* **Rückwirkend höchstens ein voller Monat vor dem Antrag (`bsvg_az_feststellung`).**

## Annahmen und Lesarten

* Die Fristenden sind ohne Verschiebung an freien Tagen gerechnet (wie `ASVG.AusgleichszulageFeststellung`).

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Drei Überlebende vertauschen Argumente, deren Reihenfolge nichts ändert:
`aufrechnung` (Minimum), `jahresausgleichZulaessig` (Oder) und `gesamteinkommen` (Summe); daher haben `aufrechnung` und
`gesamteinkommen` keinen Killer. Die reinen Weitergaben erlauben keinen gültigen Mutanten; die Beispiele sichern die Werte.

## Nicht modelliert

* @nicht-modelliert p143/abs1: Verweis auf die Bestimmungen über die Pensionen und das Verfahren; gerechnet in deren Modulen.
* @nicht-modelliert p143/abs2: Bei §§ 57a, 58 und 59 bleibt die Zulage außer Betracht; diese Rechnung gehört zu jenen Paragraphen (`BSVG/Ruhen.lean`).
* @nicht-modelliert p144/abs2/satz1: Erstfeststellung mit dem Pensionsantrag ist keine Voraussetzung mit eigenem Ergebnis (RS0104907); der Beginn steht in `beginnBeiAntrag`.
* @nicht-modelliert p144/abs6/z1/satz2: Für die Sonderzahlungen gilt der Richtsatz Mai oder Oktober; die Ansätze der Summe sind Eingabe.
* @nicht-modelliert p145/t1/satz2: Beispiel (‚insbesondere‘) für den Gegenstand der Verwaltungshilfe.
* @nicht-modelliert p146/abs3: Mitteilungspflicht der Sozialhilfeträger an den Versicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p147/abs1/satz1: Ersatz des Aufwandes durch das Land, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p147/abs1/satz2: Bevorschussung zwischen Land und Versicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p147/abs2: Bundesbeteiligung nach dem Finanzausgleich, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p147/abs3: Aufteilung auf die Träger der Sozialhilfe, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p147/abs4: Verordnungsermächtigung.
* @nicht-modelliert p147a/abs10/satz1: Sinngemäße Anwendung der §§ 140 Abs 13, 141 Abs 3, 143, 144 Abs 2 bis 7, 145, 146 und 147; die Regeln rechnen die Funktionen zur Ausgleichszulage.
* @nicht-modelliert p147a/abs10/satz3: RIS-Anmerkung mit den Beträgen; die Werte sind in `ASVG.Pensionsbonus299a.betraege`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143 bis 147a BSVG (Höhe, Beginn, Jahresausgleich, Meldung, Bonus), OGH RS0104907, RS0114062 | `bsvg_az_hoehe_differenz`, `bsvg_az_feststellung`, `bsvg_bonus_faelle`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvAusgleichszulageVerfahren

open AustrianLawLean.Grundlagen (Datum Meldefrist)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.AusgleichszulageFeststellung (Erhoehungsgrund Neufeststellung Nachzahlungsempfaenger Monatslage)
open AustrianLawLean.ASVG.Pensionsbonus299a (Betraege Bonus Zulagenart)

/-! ## § 144: Höhe, Beginn, Ende, Neufeststellung -/

/-- § 144 Abs 1: Richtsatz minus Pension, Nettoeinkommen und Beträge nach § 142 (Cent je Monat), nie unter 0. Das Nettoeinkommen
    schließt das des Partners im Haushalt ein (§ 140 Abs 2).
    @key p144/abs1 -/
def hoehe (richtsatz pension netto unterhalt : Nat) : Nat := AusgleichszulageFeststellung.hoehe richtsatz pension netto unterhalt

theorem bsvg_az_hoehe_differenz :
    (∀ r p n u, p + n + u ≤ r → p + n + u + hoehe r p n u = r) ∧ hoehe 135157 100000 10000 5000 = 20157 ∧
    hoehe 135157 135156 0 0 = 1 ∧ hoehe 135157 135157 0 0 = 0 ∧ hoehe 135157 200000 0 0 = 0 :=
  ⟨AusgleichszulageFeststellung.asvg_az_hoehe_differenz.1, by decide, by decide, by decide, by decide⟩

/-- § 144 Abs 2 Satz 2 und 3: beantragt erst später, beginnt sie frühestens mit dem vollen Kalendermonat vor dem Antragstag. Ob ein
    eigener Antrag nötig ist, hängt nach RS0104907 und RS0114062 davon ab, ob die Voraussetzungen erst nach der
    Erstfeststellung mit dem Pensionsantrag erfüllt werden.
    @key p144/abs2/satz2
    @key p144/abs2/satz3 -/
def beginnBeiAntrag (erfuellt antrag : Datum) : Datum := AusgleichszulageFeststellung.beginnBeiAntrag erfuellt antrag

/-- § 144 Abs 2 Satz 4: Ende mit dem Monatsende, in dem die Voraussetzungen wegfallen.
    @key p144/abs2/satz4 -/
def anspruchsende (wegfall : Datum) : Datum := AusgleichszulageFeststellung.anspruchsende wegfall

/-- § 144 Abs 2 Satz 5 und 6: Wirksamwerden einer Herabsetzung oder Erhöhung: beruht die Herabsetzung auf einer gesetzlich
    bedingten Änderung, mit dem Ende des Vormonats, sonst mit dem Monatsende.
    @key p144/abs2/satz5
    @key p144/abs2/satz6 -/
def herabsetzungWirksam (gesetzlicheAenderung : Bool) (aenderung : Datum) : Datum :=
  AusgleichszulageFeststellung.herabsetzungWirksam gesetzlicheAenderung aenderung

/-- § 144 Abs 2 Satz 7: Erhöhungen auf Grund des Lehrlingsfreibetrags oder der Richtsatzanpassung von Amts wegen.
    @key p144/abs2/satz7 -/
def erhoehungVonAmtsWegen (grund : Erhoehungsgrund) : Wertung := AusgleichszulageFeststellung.erhoehungVonAmtsWegen grund

/-- § 144 Abs 3 mit RS0104909: Neufeststellung einer laufenden Zulage bei geänderter Sach- und Rechtslage, auf Antrag oder von
    Amts wegen.
    @key p144/abs3 -/
def neufeststellung (laufend lageGeaendert : Bool) : Neufeststellung :=
  if laufend then AusgleichszulageFeststellung.neufeststellung lageGeaendert else .keine

/-- § 144 Abs 4: Aufrechnung eines Überbezugs gegen eine rückwirkende Nachzahlung (auch des Partners im Haushalt).
    @key p144/abs4/satz1
    @key p144/abs4/satz2 -/
def aufrechnung (e : Nachzahlungsempfaenger) (ueberbezug nachzahlung : Nat) : Option Nat :=
  AusgleichszulageFeststellung.aufrechnung e ueberbezug nachzahlung

/-- § 144 Abs 5 Satz 1: Jahresausgleich nur bei weniger als 14 oder ungleichen Zuflüssen.
    @key p144/abs5/satz1 -/
def jahresausgleichZulaessig (wenigerAls14 unterschiedlich : Bool) : Bool :=
  AusgleichszulageFeststellung.jahresausgleichZulaessig wenigerAls14 unterschiedlich

/-- § 144 Abs 5 Satz 1: Antrag bis 31. März des folgenden Jahres.
    @key p144/abs5/satz1 -/
def jahresausgleichRechtzeitig (jahr : Nat) (antrag : Datum) : Wertung :=
  AusgleichszulageFeststellung.jahresausgleichRechtzeitig jahr antrag

/-- § 144 Abs 5 Satz 2: Auch von Amts wegen möglich; kein Anspruch darauf.
    @key p144/abs5/satz2 -/
def jahresausgleichAmtswegig (imFolgejahr : Bool) : Wertung := AusgleichszulageFeststellung.jahresausgleichAmtswegig imFolgejahr

/-- § 144 Abs 6 Z 1 und 2 und Abs 7: Monatsansatz: der Richtsatz, bei Auslandsaufenthalt oder Haft die Pension.
    @key p144/abs6/satz1
    @key p144/abs6/z1/satz1
    @key p144/abs6/z2 -/
def ansatz (lage : Monatslage) (richtsatz pension angehoerigenPension : Nat) : Nat :=
  AusgleichszulageFeststellung.ansatz lage richtsatz pension angehoerigenPension

/-- § 144 Abs 6 Z 3 und Abs 7: Erstattungsbetrag: Summe der Ansätze minus was gebührte oder anzurechnen ist, nie unter 0.
    @key p144/abs6/z3/satz1
    @key p144/abs6/z3/satz2
    @key p144/abs7 -/
def jahresausgleichBetrag (ansaetze : List Nat) (gebuehrtUndAnzurechnen : Nat) : Nat :=
  AusgleichszulageFeststellung.jahresausgleichBetrag ansaetze gebuehrtUndAnzurechnen

theorem bsvg_az_feststellung :
    beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2028, 1, 20⟩ = ⟨2027, 12, 1⟩ ∧ beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2027, 2, 28⟩ = ⟨2027, 1, 10⟩ ∧
    anspruchsende ⟨2027, 2, 1⟩ = ⟨2027, 2, 28⟩ ∧ herabsetzungWirksam true ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧
    herabsetzungWirksam false ⟨2027, 1, 1⟩ = ⟨2027, 1, 31⟩ ∧ erhoehungVonAmtsWegen .freibetragOderAnpassung = ja ∧
    neufeststellung true true = .pflicht ∧ neufeststellung true false = .keine ∧ neufeststellung false true = .keine ∧
    aufrechnung .pensionsberechtigte 500 300 = some 300 ∧ jahresausgleichZulaessig false false = false ∧
    jahresausgleichZulaessig true false = true ∧ jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein ∧ jahresausgleichAmtswegig true = offen ∧
    ansatz .ausland 135157 90000 40000 = 90000 ∧ jahresausgleichBetrag [135157, 135157] 270000 = 314 := by decide +kernel

/-! ## § 145: Verwaltungshilfe -/

/-- § 145 Satz 1: Die Verwaltungshilfe ‚kann‘ der Träger nutzen, wenn nicht schon das bekannte Einkommen den Richtsatz
    übersteigt.
    @key p145/t1/satz1 -/
def verwaltungshilfeErlaubt (bekanntesEinkommenUeberRichtsatz : Bool) : Wertung :=
  AusgleichszulageAnspruch.verwaltungshilfeErlaubt bekanntesEinkommenUeberRichtsatz

theorem bsvg_az_verwaltungshilfe : verwaltungshilfeErlaubt true = nein ∧ verwaltungshilfeErlaubt false = ja := by decide

/-! ## § 146: Meldungen -/

/-- § 146 Abs 1 mit § 18 Abs 1: Frist der Anzeige für Ausgleichszulagenbezieher: sieben Tage für Erwerbseinkommen während eines
    Pensionsbezugs (außer Waisenpension), sonst zwei Wochen.
    @key p146/abs1 -/
def anzeigeFristAusgleichszulage (pensionOhneWaisen erwerb : Bool) : Option Meldefrist :=
  BSVG.Meldung.anzeigeFrist true pensionOhneWaisen true (if erwerb then .erwerb else .verhaeltnisse)

theorem bsvg_az_anzeige :
    anzeigeFristAusgleichszulage true true = some (.tage 7) ∧ anzeigeFristAusgleichszulage false true = some (.wochen 2) ∧
    anzeigeFristAusgleichszulage true false = some (.wochen 2) ∧
    (∀ a b, anzeigeFristAusgleichszulage a b = GSVG.PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage a b) :=
  ⟨by decide, by decide, by decide, fun _ _ => rfl⟩

/-- § 146 Abs 2 Satz 1: Spätestens alle drei Jahre Aufforderung zur Meldung, bei Zweifeln am Aufenthalt jährlich.
    @key p146/abs2/satz1 -/
def aufforderungsAbstandMonate (zweifelAmAufenthalt : Bool) : Nat :=
  AusgleichszulageFeststellung.aufforderungsAbstandMonate zweifelAmAufenthalt

/-- § 146 Abs 2 Satz 2: Zwei Monate ab Zustellung; danach Zurückhaltung ab dem Monatsersten nach weiteren zwei Monaten.
    @key p146/abs2/satz2 -/
def zurueckhaltungAb (zustellung : Datum) : Datum := AusgleichszulageFeststellung.zurueckhaltungAb zustellung

/-- § 146 Abs 2 Satz 2: Ende der zwei Monate. -/
def meldefristEnde (zustellung : Datum) : Datum := AusgleichszulageFeststellung.meldefristEnde zustellung

/-- § 146 Abs 2 Satz 3: Nachzahlung, wenn gemeldet oder bekannt und nicht wegzufallen.
    @key p146/abs2/satz3 -/
def nachzuzahlen (meldungOderKenntnis hatWegzufallen : Bool) : Wertung :=
  AusgleichszulageFeststellung.nachzuzahlen meldungOderKenntnis hatWegzufallen

theorem bsvg_az_meldeaufforderung :
    aufforderungsAbstandMonate true = 12 ∧ aufforderungsAbstandMonate false = 36 ∧ meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ ∧
    zurueckhaltungAb ⟨2027, 1, 15⟩ = ⟨2027, 6, 1⟩ ∧ zurueckhaltungAb ⟨2027, 2, 1⟩ = ⟨2027, 7, 1⟩ ∧
    nachzuzahlen true false = ja ∧ nachzuzahlen true true = nein := by decide +kernel

/-! ## § 147a: Ausgleichszulagen- oder Pensionsbonus -/

/-- § 147a Abs 9: Die Beträge des Jahres (2026 und 2027).
    @key p147a/abs9 -/
def betraege (jahr : Nat) : Option Betraege := Pensionsbonus299a.betraege jahr

/-- § 147a Abs 7: Beitragsmonate auf Grund einer Erwerbstätigkeit mit bis zu 12 Monaten Präsenz- oder Zivildienst und bis zu 60
    Monaten Kindererziehung, soweit sie sich nicht decken.
    @key p147a/abs7/satz1
    @key p147a/abs7/z1
    @key p147a/abs7/z2
    @key p147a/abs7/s1 -/
def beitragsmonate (erwerb praesenz kindererziehung : Nat) : Nat := Pensionsbonus299a.beitragsmonate erwerb praesenz kindererziehung

/-- § 147a Abs 8: Gesamteinkommen: Pension samt Ausgleichszulage ohne Kinderanteil, sonstiges Nettoeinkommen und Unterhalt.
    @key p147a/abs8/satz1
    @key p147a/abs8/z1
    @key p147a/abs8/z2
    @key p147a/abs8/z3 -/
def gesamteinkommen (pension zulage zulageKindAnteil sonstiges unterhalt : Nat) : Nat :=
  Pensionsbonus299a.gesamteinkommen pension zulage zulageKindAnteil sonstiges unterhalt

/-- § 147a Abs 1 bis 6: Bonus zur eigenen Pension bei gewöhnlichem Aufenthalt im Inland, mit Einzel- und Paargrenzen.
    @key p147a/abs1/satz1
    @key p147a/abs1/z1
    @key p147a/abs1/z2
    @key p147a/abs2
    @key p147a/abs3/satz1
    @key p147a/abs3/z1
    @key p147a/abs3/z2
    @key p147a/abs4
    @key p147a/abs5/satz1
    @key p147a/abs5/z1
    @key p147a/abs5/z2
    @key p147a/abs6/satz1 -/
def bonus (b : Betraege) (aufenthalt : Wertung) (eigenePension paarImHaushalt : Bool) (monate ge partner : Nat) : Bonus :=
  Pensionsbonus299a.bonus b aufenthalt eigenePension paarImHaushalt monate ge partner

/-- § 147a Abs 6 Satz 2: Haben beide Anspruch nach Abs 5, gebührt der Bonus zur früher entstandenen Pension.
    @key p147a/abs6/satz2 -/
def bonusZuPension (ersteEntstanden zweiteEntstanden : Datum) : Option Bool :=
  Pensionsbonus299a.zuPension ersteEntstanden zweiteEntstanden

/-- § 147a Abs 10 Satz 2: Die Einkommensteuerbefreiung gilt nicht für den Bonus.
    @key p147a/abs10/satz2 -/
def steuerbefreit (art : Zulagenart) : Wertung := Pensionsbonus299a.steuerbefreit art

theorem bsvg_bonus_faelle :
    betraege 2027 = some ⟨146563, 19940, 175093, 50856, 236341, 50802⟩ ∧ betraege 2028 = none ∧
    beitragsmonate 300 24 90 = 372 ∧ gesamteinkommen 90000 45157 20854 5000 1000 = 120303 ∧
    bonus Pensionsbonus299a.b2027 ja true false 480 120000 0 = .hoehe 50856 ∧
    bonus Pensionsbonus299a.b2027 ja true false 479 120000 0 = .hoehe 19940 ∧
    bonus Pensionsbonus299a.b2027 ja true false 359 120000 0 = .keiner ∧
    bonus Pensionsbonus299a.b2027 ja true true 480 180000 40000 = .hoehe 16341 ∧
    bonus Pensionsbonus299a.b2027 nein true false 480 120000 0 = .keiner ∧
    bonus Pensionsbonus299a.b2027 ja false false 480 120000 0 = .keiner ∧
    bonusZuPension ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = some true ∧ steuerbefreit .bonus = nein := by decide +kernel

end AustrianLawLean.BSVG.PvAusgleichszulageVerfahren
