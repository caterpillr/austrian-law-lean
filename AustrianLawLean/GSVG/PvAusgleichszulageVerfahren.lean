import AustrianLawLean.ASVG.AusgleichszulageFeststellung
import AustrianLawLean.ASVG.Pensionsbonus299a
import AustrianLawLean.GSVG.Meldung
import AustrianLawLean.GSVG.PvAusgleichszulage

/-!
# GSVG: Höhe, Feststellung, Meldung und Bonus der Ausgleichszulage (§§ 152 bis 156a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 152 (`NOR12098649`),
§ 153 (`NOR40270625`), § 154 (`NOR12098651`), § 155 (`NOR40114581`), § 156 (`NOR12098653`), § 156a (`NOR40270626`).
Beträge des Bonus 2026 (RIS-Anmerkungen) und 2027 (BGBl. II Nr. 386/2026). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Personenkreis: Bezieher einer Pension nach dem GSVG; kein Geburtsjahrgang. § 153 entspricht § 296 ASVG, § 155 Abs 2 dem § 298
Abs 2 ASVG, § 156a dem § 299a ASVG (auch die Beträge 2027); die Rechenregeln sind von dort importiert. Eigens gerechnet ist die
Anzeige nach § 155 Abs 1 über § 20 GSVG.

Zitate:
* **§ 153 Abs 1 GSVG:** „Die Ausgleichszulage gebührt in der Höhe des Unterschiedes“
* **§ 153 Abs 2 GSVG:** „frühestens ab dem Beginn des vor dem Tag der Antragstellung liegenden vollen Kalendermonates.“
* **§ 153 Abs 5 GSVG:** „kann er beim leistungszuständigen Versicherungsträger bis 31. März des folgenden Kalenderjahres die
  Durchführung eines Jahresausgleiches beantragen.“
* **§ 155 Abs 1 GSVG:** „jede Änderung des Nettoeinkommens oder der Umstände, die eine Änderung des Richtsatzes bedingen, dem
  Versicherungsträger gemäß § 20 anzuzeigen.“
* **§ 156a Abs 1 Z 1 GSVG:** „mindestens 360 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §155` 1 Treffer (gelesen), `GSVG §156a` 0 Treffer. § 153 und §§ 152, 154 und
156: nicht abgefragt. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0083665** (`ECLI:AT:OGH0002:1989:RS0083665`): »Der Leistungsempfänger oder Zahlungsempfänger muss dem Versicherungsträger schon den Beginn einer Erwerbstätigkeit anzeigen, auch wenn zu dieser Zeit noch nicht feststeht, in welcher Höhe ihm ein Einkommen zufließen wird.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 155 Abs 1 nennt für die Anzeige nur die Änderung des Nettoeinkommens und der Richtsatzumstände und verweist auf § 20; die
  Frist dort (zwei Wochen, für Erwerbseinkommen während eines Pensionsbezugs sieben Tage) wird sinngemäß übernommen.

## Befunde

* **Die Ausgleichszulage füllt genau auf den Richtsatz auf (`gsvg_az_hoehe_differenz`).**
* **Erwerb wird binnen sieben Tagen, sonstige Änderungen binnen zwei Wochen angezeigt (`gsvg_az_anzeige`).**

## Annahmen und Lesarten

* „gemäß § 20“ übernimmt die Fristen des § 20 Abs 1; die Gegenlesart, nur die Art der Anzeige sei gemeint, ändert die Fristen nicht,
  weil § 20 sie selbst für jede maßgebende Änderung vorschreibt.
* Die Fristenden sind ohne Verschiebung an freien Tagen gerechnet (wie `ASVG.AusgleichszulageFeststellung`).

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Das Ergebnis:
* Drei Überlebende vertauschen Argumente, deren Reihenfolge nichts ändert: `aufrechnung` (Minimum), `jahresausgleichZulaessig`
  (Oder) und `gesamteinkommen` (Summe); daher haben `aufrechnung` und `gesamteinkommen` keinen Killer.
* Die reinen Weitergaben an die ASVG-Regeln (etwa `anspruchsende`, `betraege`, `steuerbefreit`) erlauben keinen gültigen
  Mutanten; die Beispiele sichern die Werte.

## Nicht modelliert

* @nicht-modelliert p152/abs1: Verweis auf die Bestimmungen über die Pensionen und das Verfahren; gerechnet in deren Modulen.
* @nicht-modelliert p152/abs2: Bei den §§ 61a, 62 und 63 bleibt die Ausgleichszulage außer Betracht; diese Ruhensrechnung gehört zu jenen Paragraphen.
* @nicht-modelliert p154/t1/satz2: Beispiel (‚insbesondere‘) für den Gegenstand der Verwaltungshilfe.
* @nicht-modelliert p155/abs3: Mitteilungspflicht der Sozialhilfeträger an den Versicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p153/abs6/z1/satz2: Für die Sonderzahlungen gilt der Richtsatz Mai oder Oktober; die Ansätze der Summe sind Eingabe.
* @nicht-modelliert p156/abs1/satz1: Ersatz des Aufwandes durch das Land, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p156/abs1/satz2: Bevorschussung zwischen Land und Versicherungsträger, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p156/abs2: Bundesbeteiligung nach dem Finanzausgleich, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p156/abs3: Aufteilung auf die Träger der Sozialhilfe, keine Rechtsfolge für den Bezieher.
* @nicht-modelliert p156/abs4: Verordnungsermächtigung.
* @nicht-modelliert p156a/abs10/satz1: Sinngemäße Anwendung der §§ 149 Abs 13, 150 Abs 3, 152, 153 Abs 2 bis 7 und 154 bis 156; die Regeln rechnen die Funktionen zur Ausgleichszulage.
* @nicht-modelliert p156a/abs10/satz3: RIS-Anmerkung mit den Beträgen; die Werte sind in `ASVG.Pensionsbonus299a.betraege`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 152 bis 156a GSVG (Höhe, Beginn, Jahresausgleich, Meldung, Bonus), OGH RS0083665 | `gsvg_az_hoehe_differenz`, `gsvg_az_anzeige`, `gsvg_bonus_faelle`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvAusgleichszulageVerfahren

open AustrianLawLean.Grundlagen (Datum Meldefrist)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.AusgleichszulageFeststellung (Erhoehungsgrund Neufeststellung Nachzahlungsempfaenger Monatslage)
open AustrianLawLean.ASVG.Pensionsbonus299a (Betraege Bonus Zulagenart)

/-! ## § 153: Höhe, Beginn, Ende, Neufeststellung -/

/-- § 153 Abs 1: Richtsatz minus Pension, Nettoeinkommen und Beträge nach § 151 (Cent je Monat), nie unter 0. Das Nettoeinkommen
    schließt das des Partners im Haushalt ein (§ 149 Abs 2).
    @key p153/abs1 -/
def hoehe (richtsatz pension netto unterhalt : Nat) : Nat := AusgleichszulageFeststellung.hoehe richtsatz pension netto unterhalt

theorem gsvg_az_hoehe_differenz :
    (∀ r p n u, p + n + u ≤ r → p + n + u + hoehe r p n u = r) ∧ hoehe 135157 100000 10000 5000 = 20157 ∧
    hoehe 135157 135156 0 0 = 1 ∧ hoehe 135157 135157 0 0 = 0 ∧ hoehe 135157 200000 0 0 = 0 :=
  ⟨AusgleichszulageFeststellung.asvg_az_hoehe_differenz.1, by decide, by decide, by decide, by decide⟩

/-- § 153 Abs 2 Satz 1 bis 3: Festzustellen auf Grund des Pensionsantrags; beantragt erst später, beginnt sie frühestens mit
    dem vollen Kalendermonat vor dem Antragstag.
    @key p153/abs2/satz1
    @key p153/abs2/satz2
    @key p153/abs2/satz3 -/
def beginnBeiAntrag (erfuellt antrag : Datum) : Datum := AusgleichszulageFeststellung.beginnBeiAntrag erfuellt antrag

/-- § 153 Abs 2 Satz 4: Ende mit dem Monatsende, in dem die Voraussetzungen wegfallen.
    @key p153/abs2/satz4 -/
def anspruchsende (wegfall : Datum) : Datum := AusgleichszulageFeststellung.anspruchsende wegfall

/-- § 153 Abs 2 Satz 5 und 6: Wirksamwerden einer Herabsetzung oder Erhöhung: beruht sie auf einer gesetzlich bedingten
    Änderung, mit dem Ende des Vormonats, sonst mit dem Monatsende.
    @key p153/abs2/satz5
    @key p153/abs2/satz6 -/
def herabsetzungWirksam (gesetzlicheAenderung : Bool) (aenderung : Datum) : Datum :=
  AusgleichszulageFeststellung.herabsetzungWirksam gesetzlicheAenderung aenderung

/-- § 153 Abs 2 Satz 7: Erhöhungen auf Grund des Lehrlingsfreibetrags oder der Richtsatzanpassung von Amts wegen.
    @key p153/abs2/satz7 -/
def erhoehungVonAmtsWegen (grund : Erhoehungsgrund) : Wertung := AusgleichszulageFeststellung.erhoehungVonAmtsWegen grund

/-- § 153 Abs 3: Neufeststellung bei geänderter Sach- und Rechtslage, auf Antrag oder von Amts wegen.
    @key p153/abs3 -/
def neufeststellung (lageGeaendert : Bool) : Neufeststellung := AusgleichszulageFeststellung.neufeststellung lageGeaendert

/-- § 153 Abs 4: Aufrechnung eines Überbezugs gegen eine rückwirkende Nachzahlung (auch des Partners im Haushalt).
    @key p153/abs4/satz1
    @key p153/abs4/satz2 -/
def aufrechnung (e : Nachzahlungsempfaenger) (ueberbezug nachzahlung : Nat) : Option Nat :=
  AusgleichszulageFeststellung.aufrechnung e ueberbezug nachzahlung

/-- § 153 Abs 5 Satz 1: Jahresausgleich nur bei weniger als 14 oder ungleichen Zuflüssen.
    @key p153/abs5/satz1 -/
def jahresausgleichZulaessig (wenigerAls14 unterschiedlich : Bool) : Bool :=
  AusgleichszulageFeststellung.jahresausgleichZulaessig wenigerAls14 unterschiedlich

/-- § 153 Abs 5 Satz 1: Antrag bis 31. März des folgenden Jahres.
    @key p153/abs5/satz1 -/
def jahresausgleichRechtzeitig (jahr : Nat) (antrag : Datum) : Wertung :=
  AusgleichszulageFeststellung.jahresausgleichRechtzeitig jahr antrag

/-- § 153 Abs 5 Satz 2: Auch von Amts wegen möglich; kein Anspruch darauf.
    @key p153/abs5/satz2 -/
def jahresausgleichAmtswegig (imFolgejahr : Bool) : Wertung := AusgleichszulageFeststellung.jahresausgleichAmtswegig imFolgejahr

/-- § 153 Abs 6 Z 1 und 2 und Abs 7: Monatsansatz: der Richtsatz, bei Auslandsaufenthalt oder Haft die Pension.
    @key p153/abs6/satz1
    @key p153/abs6/z1/satz1
    @key p153/abs6/z2 -/
def ansatz (lage : Monatslage) (richtsatz pension angehoerigenPension : Nat) : Nat :=
  AusgleichszulageFeststellung.ansatz lage richtsatz pension angehoerigenPension

/-- § 153 Abs 6 Z 3 und Abs 7: Erstattungsbetrag: Summe der Ansätze minus was gebührte oder anzurechnen ist, nie unter 0.
    @key p153/abs6/z3/satz1
    @key p153/abs6/z3/satz2
    @key p153/abs7 -/
def jahresausgleichBetrag (ansaetze : List Nat) (gebuehrtUndAnzurechnen : Nat) : Nat :=
  AusgleichszulageFeststellung.jahresausgleichBetrag ansaetze gebuehrtUndAnzurechnen

theorem gsvg_az_feststellung :
    beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2028, 1, 20⟩ = ⟨2027, 12, 1⟩ ∧ beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2027, 2, 28⟩ = ⟨2027, 1, 10⟩ ∧
    anspruchsende ⟨2027, 2, 1⟩ = ⟨2027, 2, 28⟩ ∧ herabsetzungWirksam true ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧
    herabsetzungWirksam false ⟨2027, 1, 1⟩ = ⟨2027, 1, 31⟩ ∧ erhoehungVonAmtsWegen .freibetragOderAnpassung = ja ∧
    neufeststellung true = .pflicht ∧ aufrechnung .pensionsberechtigte 500 300 = some 300 ∧
    jahresausgleichZulaessig false false = false ∧ jahresausgleichZulaessig true false = true ∧
    jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧ jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein ∧
    jahresausgleichAmtswegig true = offen ∧ ansatz .ausland 135157 90000 40000 = 90000 ∧
    jahresausgleichBetrag [135157, 135157] 270000 = 314 := by decide +kernel

/-! ## § 154: Verwaltungshilfe -/

/-- § 154 Satz 1: Die Verwaltungshilfe ‚kann‘ der Träger nutzen, wenn nicht schon das bekannte Einkommen den Richtsatz
    übersteigt.
    @key p154/t1/satz1 -/
def verwaltungshilfeErlaubt (bekanntesEinkommenUeberRichtsatz : Bool) : Wertung :=
  AusgleichszulageAnspruch.verwaltungshilfeErlaubt bekanntesEinkommenUeberRichtsatz

theorem gsvg_az_verwaltungshilfe : verwaltungshilfeErlaubt true = nein ∧ verwaltungshilfeErlaubt false = ja := by decide

/-! ## § 155: Meldungen -/

/-- § 155 Abs 1 mit § 20 Abs 1 und 2: Frist der Anzeige für Ausgleichszulagenbezieher: sieben Tage für Erwerbseinkommen während
    eines Pensionsbezugs (außer Waisenpension), sonst zwei Wochen.
    @key p155/abs1 -/
def anzeigeFristAusgleichszulage (pensionOhneWaisen erwerb : Bool) : Option Meldefrist :=
  GSVG.Meldung.anzeigeFrist true pensionOhneWaisen true (if erwerb then .erwerb else .verhaeltnisse)

theorem gsvg_az_anzeige :
    anzeigeFristAusgleichszulage true true = some (.tage 7) ∧ anzeigeFristAusgleichszulage false true = some (.wochen 2) ∧
    anzeigeFristAusgleichszulage true false = some (.wochen 2) := by decide

/-- § 155 Abs 2 Satz 1: Spätestens alle drei Jahre Aufforderung zur Meldung, bei Zweifeln am Aufenthalt jährlich.
    @key p155/abs2/satz1 -/
def aufforderungsAbstandMonate (zweifelAmAufenthalt : Bool) : Nat :=
  AusgleichszulageFeststellung.aufforderungsAbstandMonate zweifelAmAufenthalt

/-- § 155 Abs 2 Satz 2: Zwei Monate ab Zustellung; danach Zurückhaltung ab dem Monatsersten nach weiteren zwei Monaten.
    @key p155/abs2/satz2 -/
def zurueckhaltungAb (zustellung : Datum) : Datum := AusgleichszulageFeststellung.zurueckhaltungAb zustellung

/-- § 155 Abs 2 Satz 2: Ende der zwei Monate. -/
def meldefristEnde (zustellung : Datum) : Datum := AusgleichszulageFeststellung.meldefristEnde zustellung

/-- § 155 Abs 2 Satz 3: Nachzahlung, wenn gemeldet oder bekannt und nicht wegzufallen.
    @key p155/abs2/satz3 -/
def nachzuzahlen (meldungOderKenntnis hatWegzufallen : Bool) : Wertung :=
  AusgleichszulageFeststellung.nachzuzahlen meldungOderKenntnis hatWegzufallen

theorem gsvg_az_meldeaufforderung :
    aufforderungsAbstandMonate true = 12 ∧ aufforderungsAbstandMonate false = 36 ∧ meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ ∧
    zurueckhaltungAb ⟨2027, 1, 15⟩ = ⟨2027, 6, 1⟩ ∧ zurueckhaltungAb ⟨2027, 2, 1⟩ = ⟨2027, 7, 1⟩ ∧
    nachzuzahlen true false = ja ∧ nachzuzahlen true true = nein := by decide +kernel

/-! ## § 156a: Ausgleichszulagen- oder Pensionsbonus -/

/-- § 156a Abs 9: Die Beträge des Jahres (2026 und 2027).
    @key p156a/abs9 -/
def betraege (jahr : Nat) : Option Betraege := Pensionsbonus299a.betraege jahr

/-- § 156a Abs 7: Beitragsmonate auf Grund einer Erwerbstätigkeit mit bis zu 12 Monaten Präsenz- oder Zivildienst und bis zu 60
    Monaten Kindererziehung, soweit sie sich nicht decken.
    @key p156a/abs7/satz1
    @key p156a/abs7/z1
    @key p156a/abs7/z2
    @key p156a/abs7/s1 -/
def beitragsmonate (erwerb praesenz kindererziehung : Nat) : Nat := Pensionsbonus299a.beitragsmonate erwerb praesenz kindererziehung

/-- § 156a Abs 8: Gesamteinkommen: Pension samt Ausgleichszulage ohne Kinderanteil, sonstiges Nettoeinkommen und Unterhalt.
    @key p156a/abs8/satz1
    @key p156a/abs8/z1
    @key p156a/abs8/z2
    @key p156a/abs8/z3 -/
def gesamteinkommen (pension zulage zulageKindAnteil sonstiges unterhalt : Nat) : Nat :=
  Pensionsbonus299a.gesamteinkommen pension zulage zulageKindAnteil sonstiges unterhalt

/-- § 156a Abs 1 bis 6: Bonus zur eigenen Pension bei gewöhnlichem Aufenthalt im Inland, mit Einzel- und Paargrenzen.
    @key p156a/abs1/satz1
    @key p156a/abs1/z1
    @key p156a/abs1/z2
    @key p156a/abs2
    @key p156a/abs3/satz1
    @key p156a/abs3/z1
    @key p156a/abs3/z2
    @key p156a/abs4
    @key p156a/abs5/satz1
    @key p156a/abs5/z1
    @key p156a/abs5/z2
    @key p156a/abs6/satz1 -/
def bonus (b : Betraege) (aufenthalt : Wertung) (eigenePension paarImHaushalt : Bool) (monate ge partner : Nat) : Bonus :=
  Pensionsbonus299a.bonus b aufenthalt eigenePension paarImHaushalt monate ge partner

/-- § 156a Abs 6 Satz 2: Haben beide Anspruch nach Abs 5, gebührt der Bonus zur früher entstandenen Pension.
    @key p156a/abs6/satz2 -/
def bonusZuPension (ersteEntstanden zweiteEntstanden : Datum) : Option Bool :=
  Pensionsbonus299a.zuPension ersteEntstanden zweiteEntstanden

/-- § 156a Abs 10 Satz 2: Die Einkommensteuerbefreiung gilt nicht für den Bonus.
    @key p156a/abs10/satz2 -/
def steuerbefreit (art : Zulagenart) : Wertung := Pensionsbonus299a.steuerbefreit art

theorem gsvg_bonus_faelle :
    betraege 2027 = some ⟨146563, 19940, 175093, 50856, 236341, 50802⟩ ∧ betraege 2028 = none ∧
    beitragsmonate 300 24 90 = 372 ∧ gesamteinkommen 90000 45157 20854 5000 1000 = 120303 ∧
    bonus Pensionsbonus299a.b2027 ja true false 480 120000 0 = .hoehe 50856 ∧
    bonus Pensionsbonus299a.b2027 ja true false 479 120000 0 = .hoehe 19940 ∧
    bonus Pensionsbonus299a.b2027 ja true false 359 120000 0 = .keiner ∧
    bonus Pensionsbonus299a.b2027 ja true true 480 180000 40000 = .hoehe 16341 ∧
    bonus Pensionsbonus299a.b2027 nein true false 480 120000 0 = .keiner ∧
    bonus Pensionsbonus299a.b2027 ja false false 480 120000 0 = .keiner ∧
    bonusZuPension ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = some true ∧ steuerbefreit .bonus = nein := by decide +kernel

end AustrianLawLean.GSVG.PvAusgleichszulageVerfahren
