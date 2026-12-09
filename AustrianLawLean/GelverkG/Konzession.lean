import AustrianLawLean.Grundlagen.Datum

/-!
# Gelegenheitsverkehr: Konzessionspflicht, Arten, Umfang, Behörde (§§ 2, 3, 4, 16, 19 GelverkG 1996)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gelegenheitsverkehrs-Gesetz 1996 (GelverkG) § 2 (`NOR40147505`),
§ 3 (`NOR40216002`), § 4 (`NOR40147506`), § 16 (`NOR40229020`), § 19 (`NOR40222689`), § 21 (`NOR40270587`, nur Inkrafttreten). Eine Abfrage der
Gesetzesliste mit Datum 1. Jänner 2027 und 1. Jänner 2030 liefert für alle Bestimmungen dieselben Dokumentnummern; eine kundgemachte künftige
Fassung gibt es nicht.

Zitate:
* **§ 2 Abs 1 GelverkG:** „Die gewerbsmäßige Beförderung von Personen mit Kraftfahrzeugen im Umfang des § 1 Abs. 1 darf nur auf Grund einer
  Konzession ausgeübt werden.“
* **§ 2 Abs 3 Satz 3 GelverkG:** „Die Frist für die Bearbeitung des Antrags auf Erteilung einer Konzession richtet sich nach § 73
  Allgemeines Verwaltungsverfahrensgesetz 1991 (AVG), BGBl.Nr 51, mit der Maßgabe, dass ab dem Zeitpunkt, zu dem alle erforderlichen Belege bei der
  Behörde eingelangt sind, für das Ausflugswagen-Gewerbe, das Stadtrundfahrten-Gewerbe und das Mietwagen-Gewerbe mit Omnibussen eine Frist von drei
  Monaten gemäß Art. 11 Abs. 3 Verordnung (EG) Nr. 1071/09 nicht überschritten werden darf.“
* **§ 3 Abs 1 GelverkG:** „Konzessionen für die gewerbsmäßige Beförderung von Personen mit Kraftfahrzeugen (§ 2 Abs. 1) dürfen nur für folgende Arten des
  gewerbsmäßigen Gelegenheitsverkehrs erteilt werden: 1. für die Personenbeförderung mit Omnibussen, die zu jedermanns Gebrauch unter Einzelvergebung der
  Sitzplätze an öffentlichen Orten bereitgehalten oder angeboten werden (Ausflugswagen-Gewerbe; ein auf das Gebiet einer Gemeinde beschränktes
  Ausflugswagen-Gewerbe heißt Stadtrundfahrten-Gewerbe); oder 2. für die Beförderung eines geschlossenen Teilnehmerkreises mit Omnibussen, unter
  Beistellung des Lenkers auf Grund besonderer Aufträge (Bestellungen) (Mietwagen-Gewerbe); oder 3. für die Personenbeförderung mit Personenkraftwagen, die zu
  jedermanns Gebrauch an öffentlichen Orten bereitgehalten werden oder durch Zuhilfenahme von Kommunikationsdiensten angefordert werden
  (Personenbeförderungsgewerbe mit Pkw – Taxi); […] oder 4. für die Beförderung der Wohngäste (Pfleglinge) und der Bediensteten von Gastgewerbebetrieben
  mit Beherbergung von Gästen, von Heilanstalten, von Erholungsheimen u. dgl. durch die Kraftfahrzeuge dieser Unternehmen vom eigenen Betrieb zu
  Aufnahmestellen des öffentlichen Verkehrs und umgekehrt […] (Gästewagen-Gewerbe).“
* **§ 4 Abs 1 bis 3 GelverkG:** „Die Konzession ist für eine bestimmte Zahl von Fahrzeugen zu erteilen.“ „Eine Vermehrung der Zahl der Fahrzeuge bedarf einer
  Genehmigung, für die, ausgenommen das Erfordernis der Erbringung des Befähigungsnachweises, dieselben Vorschriften wie für die Erteilung der Konzession
  gelten.“ „Setzt der Konzessionsinhaber weniger Kraftfahrzeuge ein, als vom Konzessionsumfang umfasst sind, so bedarf dies keiner Genehmigung. Die
  finanzielle Leistungsfähigkeit ist jedoch, solange keine entsprechende Änderung des Konzessionsumfanges beantragt wird, weiterhin für den in der Konzession
  angeführten Umfang nachzuweisen.“
* **§ 16 Abs 1 und 2 GelverkG:** „Die Landeshauptfrau/der Landeshauptmann ist zuständig für die Erteilung der Konzessionen für den Betrieb des
  Ausflugswagen-(Stadtrundfahrten-)Gewerbes (§ 3 Abs. 1 Z 1) und des Mietwagen-Gewerbes (§ 3 Abs. 1 Z 2) […].“ „Konzessionen für das
  Personenbeförderungsgewerbe mit Pkw (§ 3 Abs. 1 Z 3 – Taxi) und für das Gästewagen-Gewerbe (§ 3 Abs. 1 Z 4) erteilt die Bezirksverwaltungsbehörde.“
* **§ 19 Abs 7 und 8 GelverkG:** „Ab dem Inkrafttreten dieses Bundesgesetzes in der Fassung BGBl. I Nr. 83/2019 dürfen Konzessionen für das mit
  Personenkraftwagen betriebene Mietwagen-Gewerbe nicht mehr erteilt werden.“ „Bestehende Konzessionen für das mit Personenkraftwagen betriebene
  Mietwagen-Gewerbe und für das Taxi-Gewerbe gelten ab dem Inkrafttreten dieses Bundesgesetzes in der Fassung BGBl. I Nr. 83/2019 als Konzessionen für das
  Personenbeförderungsgewerbe mit Pkw.“
* **§ 21 Abs 8 GelverkG:** „Die §§ 3 Abs. 1 Z 2 und 3, 5 Abs. 2b, 2c, 4, 5a, 7 und 8 Z 1, 5 und 7, 6 Abs. 1 und 2, 10 Abs. 4 und 6, 13 Abs. 3 und 4, 14 Abs. 4,
  16 Abs. 2 und 19 Abs. 8 und 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 83/2019 treten mit 1. Jänner 2021 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §4" --gericht Vwgh --text` (4 Treffer, alle gelesen).
* **VwGH Ra 2016/04/0002 (ECLI:AT:VWGH:2017:RA2016040002.L02):** „Nach § 4 Abs. 1 GelverkG 1996 ist eine Konzession für eine bestimmte Zahl von Fahrzeugen zu erteilen.
  Eine - von der Anzahl an Fahrzeugen losgelöste - Konzession dem Grunde nach sieht das GelverkG 1996 nicht vor.“ Gleich **VwGH Ra 2022/03/0201**
  (ECLI:AT:VWGH:2022:RA2022030201.L01): „Eine - von der Anzahl an Fahrzeugen losgelöste - Konzession dem Grunde nach sieht das GelverkG 1996 nicht vor
  (vgl. VwGH 1.2.2017, Ra 2016/04/0002, Rn. 35).“ Das Modell hat deshalb keine Konzession ohne Fahrzeugzahl (`Konzession.umfang`).

## Annahmen (Lesart)

* **Fristende:** Das Gesetz sagt zur Berechnung der Dreimonatsfrist (§ 2 Abs 3) und der Sechsmonatsfrist (§ 73 AVG) nichts. Das Modul rechnet Monatsfristen
  nach der Konvention von `Grundlagen.Datum.plusMonate` (Ende am Tag gleicher Zahl, Klemmregel am Monatsende, wie § 32 Abs 2 AVG für Verwaltungsverfahren). Das
  ist **Lesart**, nicht ausdrücklich angeordnet; das Ende ist der letzte Tag, an dem der Bescheid noch rechtzeitig erlassen ist. Keine Verschiebung
  auf einen Werktag.
* **Gewerbearten:** § 3 Abs 1 nennt vier Arten. Das Gästewagen-Gewerbe wird hier nach dem Fahrzeug geteilt (Pkw oder Omnibus), weil §§ 5 Abs 2, 13 Abs 3 und 14
  daran verschiedene Folgen knüpfen. Das Stadtrundfahrten-Gewerbe ist eine örtliche Beschränkung des Ausflugswagen-Gewerbes und hat dieselben Folgen
  (`Gewerbeart.ausflugswagen`).
* **Übergang:** Die Umwandlung nach § 19 Abs 8 gilt nach § 21 Abs 8 ab 1. Jänner 2021; das Modell kennt für die Zeit davor keine Gewerbeart (`Option.none`).
  Der Tag der Kundmachung von BGBl. I Nr. 83/2019, mit dem § 19 Abs 7 in Kraft trat, wurde nicht gelesen; `mietwagenPkwNeuErteilbar` gilt deshalb nur für
  Zeiten ab 2021.

## Befunde

* **Behörde nach Fahrzeug (`pkw_gewerbe_bezirksverwaltungsbehoerde`, Definitionssatz, ausgewiesen):** Alle Gewerbe mit Pkw (Taxi, Gästewagen mit Pkw) erteilt die Bezirksverwaltungsbehörde, die
  Gewerbe mit Omnibussen für Ausflugs- und Mietwagenfahrten die Landeshauptfrau oder der Landeshauptmann; das Gästewagen-Gewerbe mit Omnibussen fällt wegen des
  Wortlauts von § 16 Abs 2 unter die Bezirksverwaltungsbehörde.
* **Frist drei Monate nur für drei Gewerbe (`entscheidungsfrist_beispiele`):** Die kürzere Frist von drei Monaten ab vollständigen Belegen gilt für das
  Ausflugswagen-, Stadtrundfahrten- und Mietwagen-Gewerbe mit Omnibussen; für Taxi und Gästewagen bleibt es bei § 73 AVG (sechs Monate ab Einlangen des Antrags).
* **Weniger Fahrzeuge einsetzen ändert den Nachweis nicht (`nachweisUmfang_ohne_antrag`, Definitionssatz, ausgewiesen):** Wer weniger Fahrzeuge einsetzt, braucht keine Genehmigung, muss aber die
  finanzielle Leistungsfähigkeit weiter für den vollen Konzessionsumfang nachweisen, bis eine Änderung beantragt ist.
* **Mietwagen mit Pkw gibt es seit 2021 nicht mehr (`altkonzessionen_werden_taxi`):** Bestehende Konzessionen für das Mietwagen-Gewerbe mit Pkw und für das Taxi-Gewerbe
  gelten seit 1. Jänner 2021 als Konzessionen für das Personenbeförderungsgewerbe mit Pkw; neue Mietwagen-Konzessionen mit Pkw dürfen nicht mehr erteilt werden.

## Nicht modelliert

* Antragsinhalt (§ 2 Abs 3 Satz 2: Belege nach § 339 Abs 3 Z 1 bis 3 GewO und Nachweise nach § 5), Zuständigkeit nach dem beabsichtigten Standort, Verkehr aufgrund einer
  Konzession nach dem Kraftfahrliniengesetz (§ 2 Abs 2), Beförderung von Sachen und geschlossenem Teilnehmerkreis beim Taxi (§ 3 Abs 1 Z 3), Kombinationskraftwagen (Abs 3).
* Die Genehmigung der Vermehrung selbst (§ 4 Abs 2: gleiche Vorschriften wie bei der Konzession; siehe `GelverkG.Berufszugang`), überzählige Abschriften der Gemeinschaftslizenz (§ 4 Abs 3 Satz 3).
* Die weiteren Zuständigkeiten der Konzessionsbehörde nach § 16 Abs 3 bis 7, die Verwendungsbestimmungen und Pächter (§ 19 Abs 1 bis 6); § 19 Abs 8 Satz 2 (Konzessionen, bei deren Erteilung von § 6 Abs 1 in der Fassung vor
  BGBl. I Nr. 83/2019 befreit wurde, „bleiben aufrecht“; das Modell kennt die Befreiung nur als Parameter `befreitGegenseitigkeit` in `GelverkG.Berufszugang`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Konzession

open AustrianLawLean.Grundlagen

/-! ## Arten (§ 3 Abs 1) -/

/-- Die Gewerbearten des § 3 Abs 1 GelverkG; das Gästewagen-Gewerbe (Z 4) ist nach dem Fahrzeug geteilt (siehe Dateikopf). -/
inductive Gewerbeart where
  /-- § 3 Abs 1 Z 1: Ausflugswagen-Gewerbe (mit Omnibussen; beschränkt auf eine Gemeinde: Stadtrundfahrten-Gewerbe). -/
  | ausflugswagen
  /-- § 3 Abs 1 Z 2: Mietwagen-Gewerbe mit Omnibussen. -/
  | mietwagenOmnibus
  /-- § 3 Abs 1 Z 3: Personenbeförderungsgewerbe mit Pkw (Taxi). -/
  | taxi
  /-- § 3 Abs 1 Z 4: Gästewagen-Gewerbe mit Personenkraftwagen. -/
  | gaestewagenPkw
  /-- § 3 Abs 1 Z 4: Gästewagen-Gewerbe mit Omnibussen. -/
  | gaestewagenOmnibus
  deriving DecidableEq, Repr

/-- Wird das Gewerbe mit Omnibussen ausgeübt (§ 3 Abs 1 Z 1, Z 2 und Z 4 mit Omnibussen)? -/
def Gewerbeart.mitOmnibus : Gewerbeart → Bool
  | .ausflugswagen | .mietwagenOmnibus | .gaestewagenOmnibus => true
  | .taxi | .gaestewagenPkw => false

/-! ## Behörde (§ 16 Abs 1 und 2) und Entscheidungsfrist (§ 2 Abs 3) -/

/-- Die zur Erteilung zuständige Behörde. -/
inductive Behoerde where
  /-- Landeshauptfrau oder Landeshauptmann. -/
  | landeshauptmann
  /-- Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2 GelverkG: Landeshauptmann für Ausflugswagen und Mietwagen (Omnibusse), Bezirksverwaltungsbehörde für Taxi und Gästewagen. -/
def konzessionsbehoerde : Gewerbeart → Behoerde
  | .ausflugswagen | .mietwagenOmnibus => .landeshauptmann
  | .taxi | .gaestewagenPkw | .gaestewagenOmnibus => .bezirksverwaltungsbehoerde

/-- (Definitionssatz, ausgewiesen: entfaltet `konzessionsbehoerde`.) Befund: Alle Gewerbe mit Pkw erteilt die Bezirksverwaltungsbehörde. -/
theorem pkw_gewerbe_bezirksverwaltungsbehoerde (a : Gewerbeart) (h : a.mitOmnibus = false) :
    konzessionsbehoerde a = .bezirksverwaltungsbehoerde := by
  cases a <;> simp_all [Gewerbeart.mitOmnibus, konzessionsbehoerde]

/-- Die Art der Entscheidungsfrist. -/
inductive Entscheidungsfrist where
  /-- Drei Monate ab Einlangen aller Belege (§ 2 Abs 3 Satz 3, Art. 11 Abs. 3 Verordnung (EG) Nr. 1071/09). -/
  | dreiMonateAbBelegen
  /-- Sechs Monate nach Einlangen des Antrags (§ 73 Abs 1 AVG, auf den § 2 Abs 3 verweist). -/
  | sechsMonateAbEinlangen
  deriving DecidableEq, Repr

/-- § 2 Abs 3 GelverkG: Drei Monate gelten für Ausflugswagen-, Stadtrundfahrten- und Mietwagen-Gewerbe mit Omnibussen, sonst § 73 AVG. -/
def entscheidungsfrist : Gewerbeart → Entscheidungsfrist
  | .ausflugswagen | .mietwagenOmnibus => .dreiMonateAbBelegen
  | .taxi | .gaestewagenPkw | .gaestewagenOmnibus => .sechsMonateAbEinlangen

/-- Letzter Tag, an dem der Bescheid rechtzeitig ist (Lesart zum Fristende, siehe Dateikopf): drei Monate ab dem Tag, an dem alle Belege
    eingelangt sind, oder sechs Monate ab dem Tag, an dem der Antrag eingelangt ist. -/
def bescheidSpaetestens (a : Gewerbeart) (antragEingelangt belegeVollstaendig : Datum) : Datum :=
  match entscheidungsfrist a with
  | .dreiMonateAbBelegen => belegeVollstaendig.plusMonate 3
  | .sechsMonateAbEinlangen => antragEingelangt.plusMonate 6

/-- Befund: Die Fristarten; die Beispiele zeigen jede Art mit Zahlen (Antrag und Belege am 15. Jänner 2027 beziehungsweise Belege am 15. März). -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfrist .mietwagenOmnibus = .dreiMonateAbBelegen ∧
    entscheidungsfrist .taxi = .sechsMonateAbEinlangen ∧
    bescheidSpaetestens .ausflugswagen ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ ∧
    bescheidSpaetestens .taxi ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = ⟨2027, 7, 15⟩ ∧
    -- Belege kommen später: die Dreimonatsfrist läuft erst ab ihnen
    bescheidSpaetestens .mietwagenOmnibus ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = ⟨2027, 6, 15⟩ := by
  decide

/-! ## Konzessionsumfang (§ 4) -/

/-- Eine Konzession hat eine bestimmte Zahl von Fahrzeugen (§ 4 Abs 1; VwGH Ra 2016/04/0002, RS L02). -/
structure Konzession where
  /-- Gewerbeart. -/
  art : Gewerbeart
  /-- Zahl der Fahrzeuge, für die die Konzession erteilt ist (`umfang`). -/
  umfang : Nat
  deriving DecidableEq, Repr

/-- Die Folge für die Zahl der eingesetzten Fahrzeuge. -/
inductive Fahrzeugzahl where
  /-- Höchstens so viele Fahrzeuge wie konzessioniert: keine Genehmigung nötig (§ 4 Abs 3 Satz 1). -/
  | imUmfang
  /-- Mehr als konzessioniert: die Vermehrung bedarf einer Genehmigung (§ 4 Abs 2). -/
  | genehmigungNoetig
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und 3 Satz 1 GelverkG: Zahl der eingesetzten gegen den Konzessionsumfang. -/
def Konzession.pruefeFahrzeugzahl (k : Konzession) (eingesetzt : Nat) : Fahrzeugzahl :=
  if eingesetzt ≤ k.umfang then .imUmfang else .genehmigungNoetig

/-- § 4 Abs 3 Satz 2 GelverkG: Für welchen Umfang ist die finanzielle Leistungsfähigkeit nachzuweisen? Solange keine Änderung des Konzessionsumfangs
    beantragt ist (`none`), für den vollen Umfang der Konzession, unabhängig von der Zahl der eingesetzten Fahrzeuge; ist eine Änderung beantragt
    (`some n`), für den beantragten Umfang `n`. -/
def Konzession.nachweisUmfang (k : Konzession) (beantragterUmfang : Option Nat) : Nat :=
  match beantragterUmfang with
  | none => k.umfang
  | some n => n

/-- (Definitionssatz, ausgewiesen: entfaltet `pruefeFahrzeugzahl` und `nachweisUmfang`.) Befund: Wer höchstens so viele Fahrzeuge einsetzt, wie die Konzession umfasst, muss die finanzielle Leistungsfähigkeit trotzdem für den vollen
    Umfang nachweisen, solange keine Änderung beantragt ist: Der Nachweisumfang ist nie kleiner als die Zahl der eingesetzten Fahrzeuge und gleich dem
    Konzessionsumfang. -/
theorem nachweisUmfang_ohne_antrag (k : Konzession) (eingesetzt : Nat) (h : k.pruefeFahrzeugzahl eingesetzt = .imUmfang) :
    eingesetzt ≤ k.nachweisUmfang none ∧ k.nachweisUmfang none = k.umfang := by
  unfold Konzession.pruefeFahrzeugzahl at h
  by_cases he : eingesetzt ≤ k.umfang
  · exact ⟨he, rfl⟩
  · simp [he] at h

/-- Die Genehmigungspflicht ist monoton: Wer mit einer Zahl von Fahrzeugen im Umfang bleibt, bleibt es mit weniger Fahrzeugen. -/
theorem imUmfang_monoton (k : Konzession) (a b : Nat) (hab : a ≤ b) (h : k.pruefeFahrzeugzahl b = .imUmfang) :
    k.pruefeFahrzeugzahl a = .imUmfang := by
  unfold Konzession.pruefeFahrzeugzahl at *
  by_cases hb : b ≤ k.umfang
  · have : a ≤ k.umfang := Nat.le_trans hab hb
    simp [this]
  · simp [hb] at h

/-- Beispiele: Taxi mit drei konzessionierten Fahrzeugen. Zwei eingesetzte brauchen nichts, das vierte eine Genehmigung. -/
theorem fahrzeugzahl_beispiele :
    ({ art := .taxi, umfang := 3 } : Konzession).pruefeFahrzeugzahl 2 = .imUmfang ∧
    ({ art := .taxi, umfang := 3 } : Konzession).pruefeFahrzeugzahl 3 = .imUmfang ∧
    ({ art := .taxi, umfang := 3 } : Konzession).pruefeFahrzeugzahl 4 = .genehmigungNoetig ∧
    ({ art := .taxi, umfang := 3 } : Konzession).nachweisUmfang none = 3 ∧
    ({ art := .taxi, umfang := 3 } : Konzession).nachweisUmfang (some 2) = 2 := by
  decide

/-! ## Übergang: Mietwagen mit Pkw und Taxi (§ 19 Abs 7 und 8, § 21 Abs 8) -/

/-- Die vor 2021 bestehenden Arten der Konzession für Personenkraftwagen. -/
inductive Altkonzession where
  /-- Mietwagen-Gewerbe mit Personenkraftwagen. -/
  | mietwagenPkw
  /-- Taxi-Gewerbe. -/
  | taxiGewerbe
  deriving DecidableEq, Repr

/-- Erster Tag, ab dem § 19 Abs 8 gilt (§ 21 Abs 8 GelverkG: 1. Jänner 2021). -/
def umwandlungAb : Datum := ⟨2021, 1, 1⟩

/-- § 19 Abs 8 GelverkG: Ab dem 1. Jänner 2021 gilt jede bestehende Konzession für Mietwagen mit Pkw oder Taxi als Konzession für das
    Personenbeförderungsgewerbe mit Pkw (`Gewerbeart.taxi`). Für die Zeit davor kennt das Modell keine Gewerbeart (`none`). -/
def gewerbeartAm (_a : Altkonzession) (am : Datum) : Option Gewerbeart :=
  if umwandlungAb.le am then some .taxi else none

/-- § 19 Abs 7 GelverkG: Konzessionen für das Mietwagen-Gewerbe mit Pkw dürfen nicht mehr erteilt werden; neue Konzessionen für Pkw gibt es nur
    als Personenbeförderungsgewerbe mit Pkw. Gilt für Zeiten ab 2021 (siehe Dateikopf). -/
def mietwagenPkwNeuErteilbar : Bool := false

/-- Befund: Beide Altkonzessionen werden zum 1. Jänner 2021 zur Konzession für das Personenbeförderungsgewerbe mit Pkw. -/
theorem altkonzessionen_werden_taxi (a : Altkonzession) :
    gewerbeartAm a ⟨2020, 12, 31⟩ = none ∧ gewerbeartAm a ⟨2021, 1, 1⟩ = some .taxi ∧ gewerbeartAm a ⟨2026, 12, 9⟩ = some .taxi := by
  cases a <;> decide

example : mietwagenPkwNeuErteilbar = false := rfl

end AustrianLawLean.GelverkG.Konzession
