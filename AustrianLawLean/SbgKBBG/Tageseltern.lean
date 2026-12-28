import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-! # Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Tagesmütter und Tagesväter (§§ 36, 37, 37a, 37b, 37c, 37d, 38c, 39 und 42 S. KBBG)

Keine Rechtsauskunft. Siehe README.

**Fassung:** Stand 28. 12. 2026. Dokumentnummern: § 36 LSB40030226, § 37 LSB40030227, § 37a LSB40030232, § 37b LSB40030233, § 37c LSB40030234,
§ 37d LSB40030235, § 38c LSB40030238, § 39 LSB40030229 (je in Kraft seit 1. 1. 2026, LGBl. Nr. 130/2025), § 42 LSB40030585 (seit 1. 5. 2026,
LGBl. Nr. 31/2026: Abs 4 neu), § 80 LSB40030595.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, CC BY 4.0. Wer Tageskinder betreuen darf, wie viele gleichzeitig, und wann eine Genehmigung
erlischt.

**§ 36:** „Die regelmäßige und entgeltliche Betreuung von Tageskindern bedarf 1. einer Genehmigung der Landesregierung zur Ausübung der
Betreuung und 2. einer Genehmigung der Räumlichkeiten und Freiflächen, in denen die Betreuung stattfindet, durch die Landesregierung.“

**§ 37a Abs 1:** fachlich geeignet ist, wer eine der Ausbildungen der Z 1 bis 3 hat „und jedenfalls“ Deutsch auf Niveau C1 (Z 4) und einen
Erste-Hilfe-Kurs „innerhalb der letzten zwei Jahre vor Erteilung der Bewilligung“ (Z 5) nachweist.

**§ 42 Abs 1:** „Vorbehaltlich abweichender Festlegungen gemäß § 37c Abs 5, 6 und 8 sowie § 38b Abs 5 und 8 dürfen Tageseltern Tageskinder
gleichzeitig betreuen: 1. bei Kindern im nicht schulpflichtigen Alter höchstens bis zu vier Kinder; 2. bei zum Teil auch älteren Kindern
höchstens bis zu sechs Kinder, wenn diese nicht ganztägig betreut werden. Bei Kindern mit inklusiver Entwicklungsbegleitung darf die Zahl
dieser Kinder jedenfalls zwei bei gleichzeitiger Betreuung nicht übersteigen. Eigene Kinder der Tagesmutter oder des Tagesvaters unter 12
Jahren sind auf die Höchstzahlen gemäß Z 1 und 2 anzurechnen.“

## Lesarten

* **Der Verweis in § 37a Abs 2 Z 3** („zusätzlich zu den Anforderungen des Abs 2 Z 1, 2 und 3“): Abs 2 Z 3 verweist damit auf sich selbst, und
  Z 1 und 2 reichen für sich schon aus. Sinn ergibt die Ziffer erst, wenn Abs 1 Z 1 bis 3 gemeint ist. Das entscheidet das Modell nicht:
  `verweisMeintAbsEins` ist eine Eingabe.
* **„wenn diese nicht ganztägig betreut werden“** (§ 42 Abs 1 Z 2): Ob „diese“ alle Kinder oder nur die älteren meint, sagt der Satz nicht. Ist
  nur eine der beiden Gruppen ganztägig da, ist das Ergebnis bei fünf und sechs Kindern `offen`. Sind nur Schulkinder da, nennt Z 1 sie nicht
  und Z 2 spricht von „zum Teil auch älteren“: bei fünf und sechs ebenfalls `offen`.
* **Eigene Schulkinder** (§ 42 Abs 1 letzter Satz): Sind sonst nur jüngere Kinder da, ist bei fünf und sechs offen, ob ein eigenes
  schulpflichtiges Kind die Gruppe zu einer mit ‚zum Teil auch älteren Kindern‘ macht. Ob die Vier der Z 1 in der gemischten Gruppe für die
  nicht schulpflichtigen Kinder (eigene eingerechnet) weiter gilt, sagt der Text nicht; bei mehr als vier ist das Ergebnis `offen`. Dass eigene
  Kinder nur zählen, wenn sie gleichzeitig anwesend sind, ist eine Annahme aus ‚gleichzeitig betreuen‘.
* **Unmögliche Angaben** (mehr Kinder mit inklusiver Entwicklungsbegleitung als Kinder, mehr eigene Schulkinder als eigene Kinder unter 12,
  mehr nachträglich festgestellte als Kinder mit Bedarf) entscheidet das Modell nicht (`offen`).
* **Zwei Monate des § 42 Abs 1a:** Solange die Untersagungsfrist läuft, ist das Zusatzjahr `offen`.
* **Ohne jede Ausbildung** ist die Person nach § 37a Abs 1 nicht fachlich geeignet, § 37c Abs 6 setzt aber eine Genehmigung trotz fehlender
  Grundausbildung voraus (mit Bedingung und halber Zahl). Beides wird getrennt gerechnet (`fachlichGeeignet`,
  `grundausbildungsAuflage`); welches vorgeht, entscheidet das Modell nicht.
* **Erlöschen** (§§ 37d, 38c): Der bloße Zeitablauf wird nicht an freien Tagen verschoben; die Gegenlesart verschiebt nach § 33 Abs 2 AVG.
  Liegt der Fristbeginn vor 2026, ist offen, ob die Zeit davor mitzählt (`offen`, solange sie ab 1. 1. 2026 gerechnet noch nicht abgelaufen
  ist). Genehmigungen nach altem Recht gelten nach § 80 Abs 8 Z 1 als solche nach neuem.
* **Einstellung** (§ 39 Abs 1 Z 4): Als voraussichtliches Ende gilt der erwartete Tag der Wiederaufnahme.
* **Mittagszeit und Vertretungszuschlag zugleich** (Abs 2 und 3): Ob beide Überschreitungen zusammentreffen dürfen, sagt das Gesetz nicht.
* **Nachträgliche Feststellung** (§ 42 Abs 6): Bis zum Ende des Kinderbetreuungsjahres ist „§ 42 Abs 1 Z 2“ nicht anzuwenden, also auch nicht
  die Grenze von zwei Kindern. Ob dann mehr als vier Kinder ohne Festlegung im Bescheid zulässig bleiben (die sechs stehen ebenfalls in Z 2)
  und was gilt, wenn schon ohne die nachträglich festgestellten Kinder mehr als zwei da sind, sagt der Text nicht (`offen`).
* **Grundausbildung offen bei anderem Abschluss** (§ 37c Abs 6): Der Wortlaut verlangt die Bedingung, wenn „die Grundausbildung für Tageseltern (§ 37a Abs 1
  Z 1) nicht abgeschlossen“ ist, auch wenn die Person über den Abschluss nach Z 2 fachlich geeignet ist. Das Modell antwortet dort `offen`.
* **Vollendung des 14. Lebensjahres** (§ 42 Abs 1a): Für am 1. September Geborene hängt das Kinderbetreuungsjahr davon ab, ob das Lebensjahr
  am Geburtstag oder schon mit Ablauf des Vortags vollendet ist. Beide Lesarten werden gerechnet. Für die frühere spricht § 4 Z 3 lit a:
  Kind ist, wer ‚zu Beginn des jeweiligen Kinderbetreuungsjahres‘ das 14. Lebensjahr noch nicht vollendet hat; wie das neben § 42 Abs 1a wirkt,
  entscheidet das Modell nicht.

## Rechtsprechung

VwGH 10. 8. 2022, Ra 2021/11/0103 (ECLI:AT:VWGH:2022:RA2021110103.L00): Zurückweisung einer Revision. Der Beschluss gibt die Begründung des
LVwG Salzburg wieder, wonach wegen des Wortes ‚allein‘ in der Begriffsbestimmung der Tagesmutter (§ 4 Z 9) eine gemeinsame Betreuung durch
Tageseltern im gemeinsamen Haushalt seit dem 1. September 2019 nicht mehr zulässig sei. Der VwGH hat darüber nicht in der Sache entschieden;
es ist kein Rechtssatz. Weitere Entscheidungen zum Gesetz: Abfragen vom 28. 12. 2026 (VwGH nach ‚S.KBBG‘, nur dieser Treffer; LVwG Salzburg
nach ‚S.KBBG‘ und nach dem Gesetzesnamen, keiner); in den Rechtssätzen von OGH und VfGH zur Norm ‚S.KBBG‘ keiner.

## Befunde

* Ohne Deutsch C1 oder ohne aktuellen Erste-Hilfe-Kurs hilft keine Ausbildung (`ohne_c1_oder_kurs_nie`).
* Für den 1. September 2014 als Geburtstag liegen die Betreuungsgrenzen der zwei Lesarten ein ganzes Jahr auseinander
  (`september_kind_2014_zwei_lesarten`).

## Geltungsbeginn

Die Funktionen mit `stichtag` rechnen die Fassung ab 1. Jänner 2026 (§ 80 Abs 1 Z 1 S. KBBG, LGBl Nr 130/2025) und geben davor `none`.
§ 42 Abs 4 (ein Tageselternteil je Standort) hat seit 1. Mai 2026 die hier gerechnete Fassung; die Funktion hat keinen Stichtag. Alle Funktionen
ohne `stichtag` beschreiben den am 28. Dezember 2026 geltenden Text.

## Nicht modelliert

§ 37c Abs 2 (Beilagen im Einzelnen), Abs 7 und 10, §§ 38, 38a und 38b (Genehmigung der Räumlichkeiten), § 39 Abs 2 und 3, § 40, § 41, § 43
(Betreuungsvereinbarung), § 42 Abs 5, § 42 Abs 1b zweiter Satz, § 44 (darunter Pflichten der Tageseltern selbst: nach Abs 3 jährlich 15 Stunden Fortbildung und alle
2 Jahre Erste-Hilfe-Auffrischung, nach Abs 4 eine pädagogische Konzeption binnen eines Jahres), die Ausnahmen des § 37c Abs 5 Z 2 als Ermessen über die Eingabe
hinaus.
-/

-- Modultabelle: §§ 36 bis 37d, 38c, 39 und 42 S. KBBG 2019 (Salzburg): Eignung, Genehmigung und Erlöschen, Höchstzahlen der Tageskinder | `ohne_c1_oder_kurs_nie`, `mehr_als_zwei_ie_unzulaessig`, `september_kind_2014_zwei_lesarten`

namespace AustrianLawLean.SbgKBBG.Tageseltern

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung Ende)

/-- Die hier gerechnete Fassung gilt ab 1. Jänner 2026. -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-! ## § 37a: fachliche Eignung -/

/-- Die Ausbildung der antragstellenden Person. -/
structure Ausbildung where
  /-- Abs 1 Z 1: Grundausbildung bei einer Einrichtung mit Gütesiegel. -/
  grundausbildung : Bool
  /-- Abs 1 Z 2: Ausbildungsabschluss nach § 28 Abs 1, Abs 2 Z 1 bis 3 oder Abs 3 Z 1. -/
  abschlussZ2 : Bool
  /-- Abs 1 Z 3: Ausbildungsabschluss nach § 28 Abs 2 Z 4 bis 6 (zählt nur für Schulkinder). -/
  abschlussZ3 : Bool
  /-- § 80 Abs 8 Z 2: Abschluss nach § 28 Abs 3 Z 2 bis 4 alt und Zusatzschulung rechtzeitig (bis 31. 8. 2025 beendet, oder bis dahin
      begonnen und bis 31. 8. 2026 beendet). -/
  uebergang : Bool
  /-- Abs 1 Z 4: Deutsch auf Niveau C1 nachgewiesen. -/
  deutschC1 : Bool
  /-- Abs 1 Z 5: Tag des letzten Erste-Hilfe-Kurses, `none`: kein Kurs. -/
  ersteHilfe : Option Datum

/-- § 80 Abs 8 Z 2 lit a und b: Die Zusatzschulung nach § 28 Abs 6 alt war rechtzeitig. Wer sie bis 31. 8. 2025 beendet hat (lit a), hat sie
    auch bis dahin begonnen und vor dem 31. 8. 2026 beendet, lit b deckt lit a also mit ab (`beginn` vor `ende`). -/
def uebergangsschulungRechtzeitig (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2025, 8, 31⟩ && Datum.le ende ⟨2026, 8, 31⟩

example : uebergangsschulungRechtzeitig ⟨2024, 1, 1⟩ ⟨2025, 8, 31⟩ = true ∧ uebergangsschulungRechtzeitig ⟨2025, 8, 31⟩ ⟨2026, 8, 31⟩ = true ∧
    uebergangsschulungRechtzeitig ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩ = false ∧ uebergangsschulungRechtzeitig ⟨2025, 3, 1⟩ ⟨2026, 9, 1⟩ = false := by decide

/-- Abs 1 Z 5: „innerhalb der letzten zwei Jahre vor Erteilung der Bewilligung“. Ein Kurs nach der Erteilung zählt nicht; genau am Tag zwei Jahre davor `offen`. -/
def kursAktuell (kurs : Option Datum) (erteilung : Datum) : Wertung :=
  match kurs with
  | none => .nein
  | some k =>
    if Datum.lt erteilung k then .nein
    else if Datum.lt erteilung (k.plusJahre 2) then .ja
    else if erteilung == k.plusJahre 2 then .offen
    else .nein

example : kursAktuell (some ⟨2025, 3, 10⟩) ⟨2027, 3, 9⟩ = .ja ∧ kursAktuell (some ⟨2025, 3, 10⟩) ⟨2027, 3, 10⟩ = .offen ∧
    kursAktuell (some ⟨2025, 3, 10⟩) ⟨2027, 3, 11⟩ = .nein ∧ kursAktuell none ⟨2027, 3, 9⟩ = .nein ∧
    kursAktuell (some ⟨2027, 3, 9⟩) ⟨2027, 3, 9⟩ = .ja ∧ kursAktuell (some ⟨2027, 3, 10⟩) ⟨2027, 3, 9⟩ = .nein := by decide

/-- Abs 1 Z 1 bis 3 und § 80 Abs 8 Z 2: eine der Ausbildungen. `nurSchulkinder`: Es werden ausschließlich Schulkinder betreut. -/
def hatAusbildung (a : Ausbildung) (nurSchulkinder : Bool) : Bool :=
  a.grundausbildung || a.abschlussZ2 || (a.abschlussZ3 && nurSchulkinder) || a.uebergang

/-- **§ 37a Abs 1:** eine Ausbildung „und jedenfalls“ Z 4 und Z 5. -/
def fachlichGeeignet (a : Ausbildung) (nurSchulkinder : Bool) (erteilung : Datum) : Wertung :=
  (Wertung.ofBool (hatAusbildung a nurSchulkinder && a.deutschC1)).und (kursAktuell a.ersteHilfe erteilung)

/-- Grundausbildung, C1, Erste-Hilfe-Kurs vom 10. März 2026. -/
def musterAusbildung : Ausbildung := ⟨true, false, false, false, true, some ⟨2026, 3, 10⟩⟩

example : fachlichGeeignet musterAusbildung false ⟨2027, 1, 4⟩ = .ja ∧
    fachlichGeeignet { musterAusbildung with deutschC1 := false } false ⟨2027, 1, 4⟩ = .nein ∧
    fachlichGeeignet { musterAusbildung with grundausbildung := false } false ⟨2027, 1, 4⟩ = .nein ∧
    fachlichGeeignet { musterAusbildung with grundausbildung := false, abschlussZ2 := true } false ⟨2027, 1, 4⟩ = .ja ∧
    fachlichGeeignet { musterAusbildung with grundausbildung := false, abschlussZ3 := true } false ⟨2027, 1, 4⟩ = .nein ∧
    fachlichGeeignet { musterAusbildung with grundausbildung := false, abschlussZ3 := true } true ⟨2027, 1, 4⟩ = .ja ∧
    fachlichGeeignet { musterAusbildung with grundausbildung := false, uebergang := true } false ⟨2027, 1, 4⟩ = .ja ∧
    fachlichGeeignet musterAusbildung false ⟨2028, 6, 1⟩ = .nein := by decide

/-- **Ohne C1 oder ohne aktuellen Kurs ist niemand fachlich geeignet**, gleich welche Ausbildung. -/
theorem ohne_c1_oder_kurs_nie (a : Ausbildung) (s : Bool) (t : Datum) (h : a.deutschC1 = false ∨ kursAktuell a.ersteHilfe t = .nein) :
    fachlichGeeignet a s t = .nein := by
  unfold fachlichGeeignet
  rcases h with h | h
  · rw [h, Bool.and_false]
    cases kursAktuell a.ersteHilfe t <;> rfl
  · rw [h]
    cases (hatAusbildung a s && a.deutschC1) <;> rfl

example : fachlichGeeignet { musterAusbildung with abschlussZ2 := true, deutschC1 := false } false ⟨2027, 1, 4⟩ = .nein :=
  ohne_c1_oder_kurs_nie _ _ _ (Or.inl rfl)

/-- Ein Kurs, der bei der Erteilung zu alt ist. -/
example : fachlichGeeignet musterAusbildung false ⟨2028, 6, 1⟩ = .nein :=
  ohne_c1_oder_kurs_nie _ _ _ (Or.inr (by decide))

/-- **§ 37a Abs 2:** die zusätzliche Eignung für Kinder mit Bedarf an inklusiver Entwicklungsbegleitung. Z 4 und 5 des Abs 1 gelten
    „unbeschadet“. `abschluss28aAbs1`, `abschluss28aAbs2` (nur Schulkinder), `vierzigEinheiten` (Z 3), `verweisMeintAbsEins` (Kopf). -/
def geeignetIE (a : Ausbildung) (nurSchulkinder abschluss28aAbs1 abschluss28aAbs2 vierzigEinheiten : Bool)
    (verweisMeintAbsEins : Wertung) (erteilung : Datum) : Wertung :=
  let sonder := abschluss28aAbs1 || (abschluss28aAbs2 && nurSchulkinder)
  (Wertung.ofBool a.deutschC1).und ((kursAktuell a.ersteHilfe erteilung).und
    ((Wertung.ofBool sonder).oder ((Wertung.ofBool (vierzigEinheiten && hatAusbildung a nurSchulkinder)).und verweisMeintAbsEins)))

example : geeignetIE musterAusbildung false true false false .offen ⟨2027, 1, 4⟩ = .ja ∧
    geeignetIE musterAusbildung false false true false .offen ⟨2027, 1, 4⟩ = .nein ∧
    geeignetIE musterAusbildung true false true false .offen ⟨2027, 1, 4⟩ = .ja ∧
    geeignetIE musterAusbildung false false false true .offen ⟨2027, 1, 4⟩ = .offen ∧
    geeignetIE musterAusbildung false false false true .ja ⟨2027, 1, 4⟩ = .ja ∧
    geeignetIE musterAusbildung false false false false .ja ⟨2027, 1, 4⟩ = .nein ∧
    geeignetIE { musterAusbildung with deutschC1 := false } false true false true .ja ⟨2027, 1, 4⟩ = .nein ∧
    geeignetIE { musterAusbildung with grundausbildung := false, abschlussZ3 := true } true false false true .ja ⟨2027, 1, 4⟩ = .ja ∧
    geeignetIE { musterAusbildung with grundausbildung := false, abschlussZ3 := true } false false false true .ja ⟨2027, 1, 4⟩ = .nein := by decide

/-! ## §§ 37b und 37: persönliche Eignung und Genehmigung -/

/-- **§ 37b Abs 1:** volljährig und handlungsfähig, zuverlässig (§ 7 Abs 3 und 4), gesundheitlich geeignet und umfassend in der Lage. Z 4 ist
    „insbesondere dann zu verneinen“, wenn eine Maßnahme der Kinder- und Jugendhilfe in der Familie eine Beeinträchtigung möglich erscheinen
    lässt (lit a) oder sonst eine Gefahr ausgeht (lit b). -/
def persoenlichGeeignet (volljaehrig : Bool) (handlungsfaehig zuverlaessig gesund inDerLage : Wertung)
    (massnahmeInFamilie gefahr : Wertung) : Wertung :=
  (Wertung.ofBool volljaehrig).und (handlungsfaehig.und (zuverlaessig.und (gesund.und (inDerLage.und (massnahmeInFamilie.oder gefahr).nicht))))

example : persoenlichGeeignet true .ja .ja .ja .ja .nein .nein = .ja ∧ persoenlichGeeignet false .ja .ja .ja .ja .nein .nein = .nein ∧
    persoenlichGeeignet true .ja .ja .ja .ja .ja .nein = .nein ∧ persoenlichGeeignet true .ja .ja .ja .ja .nein .ja = .nein ∧
    persoenlichGeeignet true .ja .ja .offen .ja .nein .nein = .offen ∧ persoenlichGeeignet true .ja .nein .offen .offen .offen .offen = .nein := by
  decide

/-- **§ 36:** Liegen die beiden Genehmigungen vor, die § 36 für die regelmäßige und entgeltliche Betreuung verlangt? Das ist nur eine
    Voraussetzung: Untersagung (§ 39 Abs 1) und Höchstzahl (§ 42) prüft die Funktion nicht. `none`: nicht regelmäßig oder nicht entgeltlich,
    dafür sagt § 36 nichts. -/
def genehmigungenNach36Vorhanden (regelmaessig entgeltlich genehmigungPerson genehmigungRaeume : Bool) : Option Bool :=
  if regelmaessig && entgeltlich then some (genehmigungPerson && genehmigungRaeume) else none

example : genehmigungenNach36Vorhanden true true true true = some true ∧ genehmigungenNach36Vorhanden true true true false = some false ∧
    genehmigungenNach36Vorhanden true true false true = some false ∧ genehmigungenNach36Vorhanden false true false false = none ∧
    genehmigungenNach36Vorhanden true false false false = none := by
  decide

/-! ## § 37c Abs 2, 3, 6 und 9: Verfahren -/

/-- § 37c Abs 3: Entscheidung „innerhalb von 4 Monaten ab dessen vollständigem Einlangen“. -/
def rechtzeitigEntschieden (vollstaendig tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (vollstaendig.plusMonate 4) tag

example : rechtzeitigEntschieden ⟨2027, 1, 4⟩ ⟨2027, 5, 4⟩ = .ja ∧ rechtzeitigEntschieden ⟨2027, 1, 4⟩ ⟨2027, 5, 5⟩ = .nein := by decide

/-- Die Art der Genehmigung nach § 37c Abs 4 und 6. -/
structure Auflage where
  /-- Bedingung: Grundausbildung binnen eines Jahres ab der Genehmigung abzuschließen. -/
  bisDatum : Option Datum
  /-- Höchstzahl bis zum Abschluss (die Hälfte). -/
  hoechstzahl : Nat
  deriving DecidableEq, Repr

/-- **§ 37c Abs 6:** Ohne Grundausbildung: Bedingung und halbe Kinderzahl. Mit Grundausbildung keine. Ohne Grundausbildung, aber mit einem
    anderen Abschluss (§ 37a Abs 1 Z 2): `none` (Kopf, Lesarten). `zahl`: die sonst genehmigte Höchstzahl. -/
def grundausbildungsAuflage (a : Ausbildung) (erteilung : Datum) (zahl : Nat) : Option Auflage :=
  if a.grundausbildung then some ⟨none, zahl⟩
  else if a.abschlussZ2 || a.abschlussZ3 || a.uebergang then none
  else some ⟨some (erteilung.plusJahre 1), zahl / 2⟩

example : grundausbildungsAuflage musterAusbildung ⟨2027, 1, 4⟩ 4 = some ⟨none, 4⟩ ∧
    grundausbildungsAuflage { musterAusbildung with grundausbildung := false } ⟨2027, 1, 4⟩ 4 = some ⟨some ⟨2028, 1, 4⟩, 2⟩ ∧
    grundausbildungsAuflage { musterAusbildung with grundausbildung := false } ⟨2027, 1, 4⟩ 5 = some ⟨some ⟨2028, 1, 4⟩, 2⟩ ∧
    grundausbildungsAuflage { musterAusbildung with grundausbildung := false, abschlussZ2 := true } ⟨2027, 1, 4⟩ 4 = none ∧
    grundausbildungsAuflage { musterAusbildung with grundausbildung := false, abschlussZ3 := true } ⟨2027, 1, 4⟩ 4 = none ∧
    grundausbildungsAuflage { musterAusbildung with grundausbildung := false, uebergang := true } ⟨2027, 1, 4⟩ 4 = none := by decide

/-- § 37c Abs 9: Die `n`-te Überprüfung der persönlichen Eignung fällt fünf mal `n` Jahre nach der erstmaligen Erteilung an, „wenn innerhalb
    dieses Zeitraums eine Betreuung aufgenommen wurde“ (`aufgenommen`); sonst `none`. -/
def ueberpruefungFaellig (erteilung : Datum) (aufgenommen : Bool) (n : Nat) : Option Datum :=
  if aufgenommen then some (erteilung.plusJahre (5 * n)) else none

example : ueberpruefungFaellig ⟨2027, 1, 4⟩ true 1 = some ⟨2032, 1, 4⟩ ∧ ueberpruefungFaellig ⟨2027, 1, 4⟩ true 2 = some ⟨2037, 1, 4⟩ ∧
    ueberpruefungFaellig ⟨2027, 1, 4⟩ false 1 = none := by decide

/-! ## §§ 37d und 38c: Erlöschen -/

/-- Wann die Betreuung zuletzt lief. -/
inductive Betreuungsstand where
  /-- Seit der Erteilung nie aufgenommen. -/
  | nieAufgenommen
  /-- Läuft. -/
  | laeuft
  /-- Die letzte angezeigte Betreuung ist eingestellt (Tag der Einstellung). -/
  | eingestellt (tag : Datum)
  deriving DecidableEq, Repr

/-- Ab welchem Tag die Frist läuft, `none` solange betreut wird. -/
def fristbeginn (erteilung : Datum) : Betreuungsstand → Option Datum
  | .nieAufgenommen => some erteilung
  | .laeuft => none
  | .eingestellt t => some t

/-- Gemeinsame Regel: erloschen, wenn entzogen oder seit dem Fristbeginn mehr als `jahre` Jahre vergangen sind („nach Ablauf von“). Liegt der
    Fristbeginn vor 2026 und ist die Zeit nur mit den Jahren davor abgelaufen, `offen` (Kopf, Lesarten). -/
def erloschenNach (jahre : Nat) (entzogen : Bool) (erteilung : Datum) (s : Betreuungsstand) (tag : Datum) : Wertung :=
  if entzogen then .ja
  else match fristbeginn erteilung s with
    | none => .nein
    | some b =>
      let neu : Datum := if Datum.lt b ⟨2026, 1, 1⟩ then ⟨2026, 1, 1⟩ else b
      if Datum.lt (neu.plusJahre jahre) tag then .ja
      else if Datum.lt (b.plusJahre jahre) tag then .offen
      else .nein

/-- **§ 37d:** die Genehmigung zur Betreuung: fünf Jahre. -/
def genehmigungErloschen (stichtag : Datum) (entzogen : Bool) (erteilung : Datum) (s : Betreuungsstand) : Option Wertung :=
  if ab2026 stichtag then some (erloschenNach 5 entzogen erteilung s stichtag) else none

/-- **§ 38c:** die Genehmigung der Räume: ein Jahr, außerdem mit dem Verlust der Verfügungsgewalt (Z 2) oder der Betriebszugehörigkeit (Z 3). -/
def raumgenehmigungErloschen (stichtag : Datum) (entzogen verfuegungsgewaltVerloren betriebszugehoerigkeitVerloren : Bool)
    (erteilung : Datum) (s : Betreuungsstand) : Option Wertung :=
  if ab2026 stichtag then
    some (if verfuegungsgewaltVerloren || betriebszugehoerigkeitVerloren then .ja else erloschenNach 1 entzogen erteilung s stichtag)
  else none

example : genehmigungErloschen ⟨2032, 1, 4⟩ false ⟨2027, 1, 4⟩ .nieAufgenommen = some .nein ∧
    genehmigungErloschen ⟨2032, 1, 5⟩ false ⟨2027, 1, 4⟩ .nieAufgenommen = some .ja ∧
    genehmigungErloschen ⟨2040, 1, 1⟩ false ⟨2027, 1, 4⟩ .laeuft = some .nein ∧
    genehmigungErloschen ⟨2033, 3, 1⟩ false ⟨2027, 1, 4⟩ (.eingestellt ⟨2028, 2, 29⟩) = some .ja ∧
    genehmigungErloschen ⟨2033, 2, 28⟩ false ⟨2027, 1, 4⟩ (.eingestellt ⟨2028, 2, 29⟩) = some .nein ∧
    genehmigungErloschen ⟨2027, 1, 5⟩ true ⟨2027, 1, 4⟩ .laeuft = some .ja ∧
    genehmigungErloschen ⟨2025, 1, 1⟩ false ⟨2024, 1, 4⟩ .laeuft = none ∧
    raumgenehmigungErloschen ⟨2028, 1, 4⟩ false false false ⟨2027, 1, 4⟩ .nieAufgenommen = some .nein ∧
    raumgenehmigungErloschen ⟨2028, 1, 5⟩ false false false ⟨2027, 1, 4⟩ .nieAufgenommen = some .ja ∧
    raumgenehmigungErloschen ⟨2027, 2, 1⟩ false true false ⟨2027, 1, 4⟩ .laeuft = some .ja ∧
    raumgenehmigungErloschen ⟨2027, 2, 1⟩ false false true ⟨2027, 1, 4⟩ .laeuft = some .ja ∧
    raumgenehmigungErloschen ⟨2025, 12, 31⟩ false true false ⟨2024, 1, 4⟩ .laeuft = none ∧
    genehmigungErloschen ⟨2026, 1, 1⟩ false ⟨2024, 1, 4⟩ .laeuft = some .nein := by decide

/-- Fristbeginn vor 2026: offen, bis die Zeit auch ab 1. Jänner 2026 gerechnet abgelaufen ist. -/
example : genehmigungErloschen ⟨2026, 6, 1⟩ false ⟨2019, 1, 1⟩ .nieAufgenommen = some .offen ∧
    genehmigungErloschen ⟨2031, 1, 1⟩ false ⟨2019, 1, 1⟩ .nieAufgenommen = some .offen ∧
    genehmigungErloschen ⟨2031, 1, 2⟩ false ⟨2019, 1, 1⟩ .nieAufgenommen = some .ja ∧
    genehmigungErloschen ⟨2026, 6, 1⟩ false ⟨2025, 12, 31⟩ .nieAufgenommen = some .nein := by decide

/-- Die Grenze des Übergangs: Ereignisse vom Jahreswechsel 2025 und aus 2026. -/
example : raumgenehmigungErloschen ⟨2027, 1, 1⟩ false false false ⟨2025, 12, 31⟩ .nieAufgenommen = some .offen ∧
    genehmigungErloschen ⟨2031, 3, 1⟩ false ⟨2026, 6, 1⟩ .nieAufgenommen = some .nein := by decide

/-! ## § 39: Anzeigen -/

/-- § 39 Abs 1 Z 4: Die Einstellung ist anzuzeigen, wenn sie „voraussichtlich einen Monat übersteigt“. -/
def einstellungAnzuzeigen (beginn voraussichtlichesEnde : Datum) : Bool := Datum.lt (beginn.plusMonate 1) voraussichtlichesEnde

example : einstellungAnzuzeigen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = false ∧ einstellungAnzuzeigen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = true := by decide

/-- § 39 Abs 1 Z 2: „die Betreuung von Tageskindern an mehr als zwei Standorten ist unzulässig“. -/
def standorteZulaessig (anzahl : Nat) : Bool := decide (anzahl ≤ 2)

example : standorteZulaessig 2 = true ∧ standorteZulaessig 3 = false := by decide

/-- § 39 Abs 1: Untersagung „innerhalb eines Monats, gerechnet ab dem Zeitpunkt der Anzeige“, wenn die Voraussetzungen nicht vorliegen. Das Gesetz sagt „hat … zu untersagen“; § 37c Abs 5 (Auflagen) ist „sinngemäß anzuwenden“
    und nicht mitgerechnet. -/
def darfUntersagen (anzeige tag : Datum) (voraussetzungen : Wertung) : Wertung :=
  voraussetzungen.nicht.und (rechtzeitigMitOderOhneVerschiebung (anzeige.plusMonate 1) tag)

example : darfUntersagen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .nein = .ja ∧ darfUntersagen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ .nein = .nein ∧
    darfUntersagen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = .nein := by decide

/-! ## § 42 Abs 1: Höchstzahlen -/

/-- Die gleichzeitig betreuten Kinder. -/
structure Belegung where
  /-- Tageskinder im nicht schulpflichtigen Alter. -/
  juengere : Nat
  /-- Ältere (schulpflichtige) Tageskinder. -/
  aeltere : Nat
  /-- Eigene Kinder unter 12 Jahren, soweit sie gleichzeitig anwesend sind. -/
  eigeneUnter12 : Nat
  /-- Die jüngeren werden ganztägig betreut. -/
  juengereGanztags : Bool
  /-- Die älteren werden ganztägig betreut. -/
  aeltereGanztags : Bool
  /-- Davon Kinder mit Bedarf an inklusiver Entwicklungsbegleitung. -/
  mitIE : Nat
  /-- Von den eigenen (`eigeneUnter12`) die schulpflichtigen. -/
  eigeneSchulpflichtig : Nat

/-- Die anzurechnende Gesamtzahl. -/
def anzahl (b : Belegung) : Nat := b.juengere + b.aeltere + b.eigeneUnter12

/-- Lassen sich die Angaben überhaupt zugleich erfüllen? -/
def moeglich (b : Belegung) : Bool := decide (b.mitIE ≤ anzahl b) && decide (b.eigeneSchulpflichtig ≤ b.eigeneUnter12)

/-- Die anzurechnenden Kinder im nicht schulpflichtigen Alter, eigene unter 12 eingeschlossen. -/
def nichtSchulpflichtige (b : Belegung) : Nat := b.juengere + (b.eigeneUnter12 - b.eigeneSchulpflichtig)

/-- Die Höchstzahl vier oder sechs nach Z 1 und 2, ohne die Grenze für IE. -/
def alterRegel (b : Belegung) : Wertung :=
  let n := anzahl b
  if n ≤ 4 then .ja
  else if 6 < n then .nein
  else if b.aeltere == 0 then (if b.eigeneSchulpflichtig == 0 then .nein else .offen)
  else if b.juengere == 0 then .offen
  else if b.juengereGanztags && b.aeltereGanztags then .nein
  else if b.juengereGanztags || b.aeltereGanztags then .offen
  else if 4 < nichtSchulpflichtige b then .offen
  else .ja

/-- **§ 42 Abs 1** ohne abweichende Festlegung im Bescheid: Z 1 oder 2 und höchstens zwei Kinder mit IE. -/
def zahlZulaessig (b : Belegung) : Wertung :=
  if moeglich b then (Wertung.ofBool (decide (b.mitIE ≤ 2))).und (alterRegel b) else .offen

/-- Mit abweichender Festlegung nach § 37c Abs 5, 6, 8 oder § 38b Abs 5, 8 (`bescheid`): Sie tritt an die Stelle der Zahlen der Z 1 und 2;
    die Grenze für IE gilt „jedenfalls“. -/
def zahlZulaessigMitBescheid (b : Belegung) (bescheid : Option Nat) : Wertung :=
  match bescheid with
  | none => zahlZulaessig b
  | some n => if moeglich b then Wertung.ofBool (decide (b.mitIE ≤ 2) && decide (anzahl b ≤ n)) else .offen

/-- Nur ältere Kinder: offen, gleich welcher Wert bei den jüngeren steht. -/
example : zahlZulaessig ⟨0, 6, 0, true, true, 0, 0⟩ = .offen ∧ zahlZulaessig ⟨0, 6, 0, false, true, 0, 0⟩ = .offen := by decide

/-- Vier kleine Kinder; fünf kleine; sechs mit zwei Schulkindern halbtags; ein eigenes Kind zählt. -/
example : zahlZulaessig ⟨4, 0, 0, true, false, 0, 0⟩ = .ja ∧ zahlZulaessig ⟨5, 0, 0, false, false, 0, 0⟩ = .nein ∧
    zahlZulaessig ⟨4, 2, 0, false, false, 0, 0⟩ = .ja ∧ zahlZulaessig ⟨4, 2, 0, true, true, 0, 0⟩ = .nein ∧
    zahlZulaessig ⟨4, 2, 0, true, false, 0, 0⟩ = .offen ∧ zahlZulaessig ⟨4, 2, 0, false, true, 0, 0⟩ = .offen ∧
    zahlZulaessig ⟨0, 6, 0, false, false, 0, 0⟩ = .offen ∧ zahlZulaessig ⟨5, 2, 0, false, false, 0, 0⟩ = .nein ∧
    zahlZulaessig ⟨4, 0, 1, false, false, 0, 0⟩ = .nein ∧ zahlZulaessig ⟨3, 0, 1, false, false, 0, 0⟩ = .ja ∧
    zahlZulaessig ⟨3, 0, 0, false, false, 3, 0⟩ = .nein ∧ zahlZulaessig ⟨2, 0, 0, false, false, 2, 0⟩ = .ja ∧
    zahlZulaessigMitBescheid ⟨3, 0, 0, false, false, 0, 0⟩ (some 2) = .nein ∧ zahlZulaessigMitBescheid ⟨5, 0, 0, false, false, 0, 0⟩ (some 5) = .ja ∧
    zahlZulaessigMitBescheid ⟨5, 0, 0, false, false, 0, 0⟩ none = .nein := by decide

/-- **Gemischte Gruppe:** fünf nicht schulpflichtige Kinder und ein Schulkind halbtags sind offen, vier und zwei zulässig. Ein eigenes Kleinkind
    zählt zu den nicht schulpflichtigen. -/
example : zahlZulaessig ⟨5, 1, 0, false, false, 0, 0⟩ = .offen ∧ zahlZulaessig ⟨4, 1, 1, false, false, 0, 0⟩ = .offen ∧
    zahlZulaessig ⟨4, 2, 0, false, false, 0, 0⟩ = .ja ∧ zahlZulaessig ⟨3, 2, 1, false, false, 0, 0⟩ = .ja ∧
    zahlZulaessig ⟨4, 1, 1, false, false, 0, 1⟩ = .ja := by decide

/-- **Unmögliche Angaben** bleiben offen, auch mit Bescheid. -/
example : zahlZulaessig ⟨1, 0, 0, false, false, 2, 0⟩ = .offen ∧ zahlZulaessig ⟨1, 0, 0, false, false, 0, 1⟩ = .offen ∧
    zahlZulaessigMitBescheid ⟨1, 0, 0, false, false, 3, 0⟩ (some 5) = .offen ∧
    zahlZulaessig ⟨2, 0, 0, false, false, 2, 0⟩ = .ja := by decide

/-- Ein eigenes Schulkind neben vier oder fünf jüngeren Tageskindern: offen. -/
example : zahlZulaessig ⟨4, 0, 1, false, false, 0, 1⟩ = .offen ∧ zahlZulaessig ⟨5, 0, 1, false, false, 0, 1⟩ = .offen ∧
    zahlZulaessig ⟨6, 0, 1, false, false, 0, 1⟩ = .nein ∧ zahlZulaessig ⟨3, 0, 1, false, false, 0, 1⟩ = .ja := by decide

/-- **Mehr als zwei Kinder mit inklusiver Entwicklungsbegleitung sind unzulässig**, auch bei höherer Zahl im Bescheid (Z 2: „jedenfalls“).
    Die Ausnahme des Abs 6 nach einer nachträglichen Feststellung rechnet `zahlNachFeststellung`. -/
theorem mehr_als_zwei_ie_unzulaessig (b : Belegung) (bescheid : Option Nat) (h : 2 < b.mitIE) (hm : moeglich b = true) :
    zahlZulaessigMitBescheid b bescheid = .nein := by
  have hn : decide (b.mitIE ≤ 2) = false := by simp; omega
  cases bescheid with
  | none =>
    simp only [zahlZulaessigMitBescheid, zahlZulaessig, hn, hm, ite_true]
    cases alterRegel b <;> rfl
  | some n => simp [zahlZulaessigMitBescheid, hn, hm, Wertung.ofBool]

example : zahlZulaessigMitBescheid ⟨3, 0, 0, false, false, 3, 0⟩ (some 10) = .nein := mehr_als_zwei_ie_unzulaessig _ _ (by decide) (by decide)

/-- Beide Genehmigungen liegen vor, und doch sind fünf kleine Kinder ohne Festlegung im Bescheid zu viel. -/
example : genehmigungenNach36Vorhanden true true true true = some true ∧ zahlZulaessig ⟨5, 0, 0, false, false, 0, 0⟩ = .nein := by decide

/-! ## § 42 Abs 2 bis 4: Überschreitungen -/

/-- **§ 42 Abs 2:** Mittagszeit: zwischen 11:00 und 14:00 Uhr, für 2 Stunden, um bis zu 2 Kinder, nie um mehr als die Hälfte der bewilligten
    Zahl. Zeiten in Minuten ab Mitternacht. -/
def mittagsUeberschreitung (bewilligt zusaetzlich vonMinute bisMinute : Nat) : Bool :=
  decide (zusaetzlich ≤ 2) && decide (2 * zusaetzlich ≤ bewilligt) && decide (660 ≤ vonMinute) && decide (bisMinute ≤ 840)
    && decide (vonMinute < bisMinute) && decide (bisMinute - vonMinute ≤ 120)

example : mittagsUeberschreitung 4 2 660 780 = true ∧ mittagsUeberschreitung 4 2 720 840 = true ∧ mittagsUeberschreitung 4 3 660 780 = false ∧
    mittagsUeberschreitung 3 2 660 780 = false ∧ mittagsUeberschreitung 6 3 660 780 = false ∧ mittagsUeberschreitung 3 1 660 780 = true ∧ mittagsUeberschreitung 4 2 659 779 = false ∧
    mittagsUeberschreitung 4 2 721 841 = false ∧ mittagsUeberschreitung 4 2 660 781 = false ∧
    mittagsUeberschreitung 4 2 840 660 = false ∧ mittagsUeberschreitung 4 2 700 700 = false := by decide

/-- Die Voraussetzungen des § 42 Abs 3. -/
structure Vertretung where
  /-- Dringender Bedarf durch Verhinderung eines Tageselternteils oder Bedarf für eigene Kinder. -/
  anlass : Bool
  /-- „die Höchstzahl gemäß Abs 1 Z 1 ohne zahlenmäßige Beschränkung genehmigt“. -/
  vierOhneBeschraenkung : Bool
  /-- Die Genehmigung schließt die Überschreitung ausdrücklich aus. -/
  ausgeschlossen : Bool
  /-- Die Landesregierung hat sie untersagt. -/
  untersagt : Bool
  /-- Kalenderwochen mit Überschreitung im Kinderbetreuungsjahr, die laufende eingeschlossen. -/
  wochen : Nat
  /-- Die Landesregierung hat auf Antrag mehr als 12 Wochen zugelassen. -/
  mehrZugelassen : Bool

/-- **§ 42 Abs 3:** um ein Kind, höchstens 12 Wochen pro Kinderbetreuungsjahr. Die Anzeige ist Pflicht, aber keine Bedingung. -/
def vertretungsUeberschreitung (v : Vertretung) (zusaetzlich : Nat) : Bool :=
  v.anlass && v.vierOhneBeschraenkung && !v.ausgeschlossen && !v.untersagt && (decide (v.wochen ≤ 12) || v.mehrZugelassen)
    && decide (zusaetzlich ≤ 1)

/-- Vertretung in der elften Woche. -/
def musterVertretung : Vertretung := ⟨true, true, false, false, 11, false⟩

example : vertretungsUeberschreitung musterVertretung 1 = true ∧ vertretungsUeberschreitung musterVertretung 2 = false ∧
    vertretungsUeberschreitung { musterVertretung with wochen := 12 } 1 = true ∧
    vertretungsUeberschreitung { musterVertretung with wochen := 13 } 1 = false ∧
    vertretungsUeberschreitung { musterVertretung with wochen := 13, mehrZugelassen := true } 1 = true ∧
    vertretungsUeberschreitung { musterVertretung with anlass := false } 1 = false ∧
    vertretungsUeberschreitung { musterVertretung with vierOhneBeschraenkung := false } 1 = false ∧
    vertretungsUeberschreitung { musterVertretung with ausgeschlossen := true } 1 = false ∧
    vertretungsUeberschreitung { musterVertretung with untersagt := true } 1 = false := by decide

/-- § 42 Abs 4: „In den genehmigten Räumlichkeiten eines Standorts ist die gleichzeitige Betreuung von Tageskindern durch mehr als einen
    Tageselternteil unzulässig.“ -/
def tageselternGleichzeitig (anzahlPersonen : Nat) : Bool := decide (anzahlPersonen ≤ 1)

example : tageselternGleichzeitig 1 = true ∧ tageselternGleichzeitig 2 = false := by decide

/-! ## § 42 Abs 1a und 1b: Alter und Ferien -/

/-- Das Ende des Kinderbetreuungsjahres (§ 4 Z 18: 1. September bis 31. August), in das der Tag `d` fällt. -/
def kbjEnde (d : Datum) : Datum := if d.monat ≤ 8 then ⟨d.jahr, 8, 31⟩ else ⟨d.jahr + 1, 8, 31⟩

/-- Das Ende der Betreuung nach beiden Lesarten der Vollendung: am 14. Geburtstag, bzw. schon mit Ablauf des Vortags. -/
def betreuungBis (geburt : Datum) : Ende :=
  let g := geburt.plusJahre 14
  Ende.aus (kbjEnde g.vortag).toTag (kbjEnde g).toTag

/-- **§ 42 Abs 1a erster Satz:** Darf das Kind am Tag `tag` noch betreut werden? -/
def alterZulaessig (stichtag geburt tag : Datum) : Option Wertung :=
  if ab2026 stichtag then some ((betreuungBis geburt).rechtzeitig tag.toTag) else none

example : alterZulaessig ⟨2027, 1, 4⟩ ⟨2014, 5, 20⟩ ⟨2028, 8, 31⟩ = some .ja ∧
    alterZulaessig ⟨2027, 1, 4⟩ ⟨2014, 5, 20⟩ ⟨2028, 9, 1⟩ = some .nein ∧
    alterZulaessig ⟨2027, 1, 4⟩ ⟨2014, 9, 2⟩ ⟨2029, 8, 31⟩ = some .ja ∧
    alterZulaessig ⟨2027, 1, 4⟩ ⟨2014, 9, 1⟩ ⟨2028, 8, 31⟩ = some .ja ∧
    alterZulaessig ⟨2027, 1, 4⟩ ⟨2014, 9, 1⟩ ⟨2028, 9, 1⟩ = some .offen ∧
    alterZulaessig ⟨2025, 1, 4⟩ ⟨2014, 9, 1⟩ ⟨2025, 9, 1⟩ = none := by decide

/-- **Geboren am 1. September 2014:** Die beiden Lesarten liegen ein ganzes Kinderbetreuungsjahr auseinander. -/
theorem september_kind_2014_zwei_lesarten :
    betreuungBis ⟨2014, 9, 1⟩ = .offen (Datum.toTag ⟨2028, 8, 31⟩) (Datum.toTag ⟨2029, 8, 31⟩) := by decide

/-- **§ 42 Abs 6:** Wird der Bedarf eines schon betreuten Kindes erst nachträglich festgestellt (§ 21), steht das der Weiterbetreuung „bis zum
    Ende des jeweiligen Kinderbetreuungsjahres nicht entgegen“; „§ 42 Abs 1 Z 2 ist nicht anzuwenden.“ `nachtraeglich`: wie viele der Kinder in
    `mitIE` so festgestellt wurden, alle am Tag `feststellung`. Offene Fälle: Kopf, Lesarten. -/
def zahlNachFeststellung (b : Belegung) (bescheid : Option Nat) (nachtraeglich : Nat) (feststellung tag : Datum) : Wertung :=
  if !moeglich b || decide (b.mitIE < nachtraeglich) then .offen
  else if 1 ≤ nachtraeglich && Datum.le feststellung tag && Datum.le tag (kbjEnde feststellung) then
    let zahl := zahlZulaessigMitBescheid { b with mitIE := 0 } bescheid
    if decide (b.mitIE ≤ nachtraeglich + 2) && (bescheid.isSome || decide (anzahl b ≤ 4)) then zahl else zahl.und .offen
  else zahlZulaessigMitBescheid b bescheid

/-- Drittes Kind mit Bedarf, festgestellt am 10. März 2027: bis 31. August 2027 zulässig, ab 1. September nicht mehr. -/
example : zahlNachFeststellung ⟨3, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 8, 31⟩ = .ja ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 9, 1⟩ = .nein ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .nein ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 3, 0⟩ none 0 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧
    zahlNachFeststellung ⟨4, 0, 0, false, false, 4, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .offen ∧
    zahlNachFeststellung ⟨3, 2, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .offen ∧
    zahlNachFeststellung ⟨3, 2, 0, false, false, 3, 0⟩ (some 5) 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    zahlNachFeststellung ⟨5, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 1, 0⟩ none 2 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .offen ∧
    zahlNachFeststellung ⟨1, 0, 0, false, false, 2, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .offen := by decide

/-- Grenzen: genau vier Kinder; so viele Kinder mit Bedarf wie nachträglich festgestellte; im Bescheid zählen auch die älteren Kinder. -/
example : zahlNachFeststellung ⟨4, 0, 0, false, false, 3, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    zahlNachFeststellung ⟨3, 0, 0, false, false, 1, 0⟩ none 1 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    zahlZulaessigMitBescheid ⟨3, 2, 0, false, false, 0, 0⟩ (some 4) = .nein := by decide

/-- § 42 Abs 1a zweiter Satz: Kinder mit IE-Bedarf, die schon betreut werden, „zweimal ein weiteres Kinderbetreuungsjahr“, wenn im Voraus
    angezeigt und „nicht innerhalb von 2 Monaten untersagt“. `jahr`: das wievielte Zusatzjahr (1 oder 2). `untersagt`: Die Landesregierung hat
    innerhalb der zwei Monate untersagt. `anzeige`: Tag der Anzeige, `tag`: Tag der Betrachtung; solange die zwei Monate laufen, `offen`. -/
def zusatzjahrZulaessig (mitIE schonBetreut angezeigt untersagt : Bool) (jahr : Nat) (anzeige tag : Datum) : Wertung :=
  if mitIE && schonBetreut && angezeigt && !untersagt && decide (1 ≤ jahr) && decide (jahr ≤ 2) then
    match rechtzeitigMitOderOhneVerschiebung (anzeige.plusMonate 2) tag with
    | .nein => .ja
    | _ => .offen
  else .nein

/-- Anzeige am 1. März 2027: bis 1. Mai (ein Samstag) und am verschobenen Ende offen, danach zulässig. -/
example : zusatzjahrZulaessig true true true false 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    zusatzjahrZulaessig true true true false 1 ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    zusatzjahrZulaessig true true true false 1 ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .ja ∧
    zusatzjahrZulaessig true true true false 2 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    zusatzjahrZulaessig true true true false 3 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    zusatzjahrZulaessig true true true false 0 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    zusatzjahrZulaessig true true true true 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧
    zusatzjahrZulaessig false true true false 1 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    zusatzjahrZulaessig true false true false 1 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein ∧
    zusatzjahrZulaessig true true false false 1 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .nein := by decide

/-- § 42 Abs 1b erster Satz: bei ganzjähriger Betreuung mindestens fünf Wochen Ferien außerhalb, davon durchgehend zwei (in Tagen). Von der
    Pflicht „kann“ in begründeten Ausnahmefällen mit Einverständnis des Rechtsträgers abgesehen werden. -/
def ferienGenuegen (ganzjaehrig : Bool) (tageGesamt laengsterBlock : Nat) (ausnahmeMitEinverstaendnis : Bool) : Bool :=
  !ganzjaehrig || ausnahmeMitEinverstaendnis || (decide (35 ≤ tageGesamt) && decide (14 ≤ laengsterBlock))

example : ferienGenuegen true 35 14 false = true ∧ ferienGenuegen true 34 14 false = false ∧ ferienGenuegen true 35 13 false = false ∧
    ferienGenuegen true 0 0 true = true ∧ ferienGenuegen false 0 0 false = true := by decide

end AustrianLawLean.SbgKBBG.Tageseltern
