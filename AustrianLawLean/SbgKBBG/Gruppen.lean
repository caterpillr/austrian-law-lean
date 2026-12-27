import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Gruppen (§§ 19 bis 19e, 82)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217 (LGBl. Nr. 57/2019, zuletzt geändert durch LGBl. Nr. 31/2026 und
LGBl. Nr. 109/2026; § 82 in der Fassung LGBl. Nr. 51/2026), abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 19 LSB40030200, § 19a LSB40030581,
§ 19b LSB40030204, § 19c LSB40030205, § 19d LSB40030206, § 19e LSB40030207, § 21 LSB40032046, § 26 LSB40030214, § 82 LSB40030694.

§ 19 Abs 1 Satz 2: „Pro Gruppe darf die Zahl der gleichzeitig anwesenden Kinder mit IE-Bedarf, zu deren Betreuung nach
der Feststellung der Landesregierung eine sonderpädagogische Fachkraft unterstützend heranzuziehen ist (§ 21 Abs 4),
vier nicht überschreiten.“

§ 19 Abs 3: „Eine Zusammenlegung mehrerer Gruppen verschiedener Organisationsformen ist nur während der Randzeiten
zulässig. Pro Gruppe darf die Zahl der gleichzeitig anwesenden Kinder sechs nicht überschreiten, wobei Kinder bis zur
Vollendung des 3. Lebensjahres und Kinder mit IE-Bedarf doppelt zu zählen sind.“

§ 19a Abs 4: „Die Zahl der in einer Kleinkindgruppe gleichzeitig anwesenden Kinder darf 8 nicht überschreiten.“

§ 19b Abs 4: „Die Zahl der in einer alterserweiterten Gruppe gleichzeitig anwesenden Kinder darf 16 nicht überschreiten.
Dabei sind doppelt zu zählen: 1. Kinder vor Vollendung ihres dritten Lebensjahres und 2. Kinder mit IE-Bedarf.“

§ 19b Abs 6: „Die Zahl der gleichzeitig anwesenden schulpflichtigen Kinder darf – unbeschadet des Abs 4 – 11 nicht
überschreiten, wobei schulpflichtige Kinder mit IE-Bedarf doppelt zu zählen sind.“ Satz 2: diese Höchstzahl gilt nicht für
Volksschulkinder an schulfreien Tagen und in den Hauptferien.

§ 19c Abs 4: „Die Zahl der angemeldeten Kinder pro Gruppe darf – unbeschadet des Abs 5 – 22 nicht übersteigen.“
(Kinder unter 3 Jahren und Kinder mit IE-Bedarf zählen doppelt.) Abs 5: „Eine Überschreitung der Zahl der angemeldeten
Kinder pro Gruppe auf bis zu 25 Kinder ist zulässig, wenn die funktionale Fläche für 25 Kinder ausreicht.“

§ 19d Abs 2: „Die Zahl der in einer Schulkindgruppe gleichzeitig anwesenden Kinder darf 11 nicht überschreiten. Dabei
sind Kinder mit IE-Bedarf doppelt zu zählen.“

§ 19e Abs 2: „Die Zahl der angemeldeten Kinder pro Gruppe darf 25 nicht übersteigen. Dabei sind Kinder mit IE-Bedarf
doppelt zu zählen.“

§ 82: „Abweichend von den §§ 19a Abs 4, 19b Abs 4 und 6, 19c Abs 5, 19d Abs 2 und 19e Abs 2 können die dort jeweils
festgelegten Höchstzahlen im Zeitraum vom 1. Juni 2026 bis zum Ablauf des 31. August 2026 um bis zu zwei Kinder
überschritten werden.“

## Geltungsbeginn

§§ 19, 19b bis 19e gelten in der modellierten Fassung seit 1. Jänner 2026 (§ 80 Abs 1 Z 1), § 19a (LSB40030581) seit
1. Mai 2026. Für einen früheren Stichtag sagt `hoechstzahl` nichts (`none`); die früheren Fassungen sind nicht verglichen.
§ 82 wirkt nur vom 1. Juni bis 31. August 2026; in Kraft ist er laut RIS seit 11. Juni 2026, sein Text nennt aber schon den
1. Juni, und das Modell folgt dem Text.

## Lesarten

* **Unter drei und IE-Bedarf zugleich gibt es nicht.** § 21 Abs 2: Eine Feststellung wird „frühestens mit der Vollendung des
  3. Lebensjahres wirksam“; § 4 Z 16 nennt daneben nur den sonderpädagogischen Förderbedarf nach dem Schulpflichtgesetz.
  Jedes Kind steht darum in genau einem Feld von `Kinder`.
* **„Um bis zu zwei Kinder“ (§ 82).** Ob zwei Kinder nach Köpfen (samt Doppelzählung bis zu vier Plätze) oder zwei
  gewichtete Plätze gemeint sind, sagt der Text nicht. Passt die Gruppe nach der engen Lesart, antwortet das Modell `ja`, passt
  sie nach keiner, `nein`, sonst `offen` (`sommer_offen`).
* **§ 82 und die Kindergartengruppe.** § 82 nennt § 19c Abs 5 (25 mit Fläche), nicht Abs 4 (22). Das Modell erhöht darum
  nur die 25 auf 27 und lässt 22 unverändert.
* **Jüngere Kinder in den Ferien.** § 19c Abs 6 Z 1 verlangt höchstens 16 anwesende Kinder und dass „der Personalschlüssel gemäß
  § 26 Abs 4“ eingehalten wird. § 26 Abs 5 Z 4 ordnet für jüngere Kinder „gemäß § 19c Abs 6 letzter Satz“ den Schlüssel „gemäß Abs 2“ an. Der
  letzte Satz des § 19c Abs 6 ist aber die Z 2 über Volksschulkinder; gemeint ist offenbar die Z 1 (Spannung). Abs 4 ist
  in jedem Fall nötig. Ist auch der Schlüssel des Abs 2 erfüllt, antwortet das Modell `ja`, sonst `offen`.
* **§ 19b Abs 6 in Ferien.** Satz 2 nimmt die Höchstzahl 11 nur für Volksschulkinder an schulfreien Tagen und in den
  Hauptferien aus; andere Schulpflichtige zählen weiter.

## Rechtsprechung

Abgefragt am 27. 12. 2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG 2 Rechtssätze zum OÖ KBBG; VwGH, VfGH 0),
Norm ‚S.KBBG‘ (LVwG, VwGH, VfGH 0). Keine Entscheidung zu den §§ 19 bis 19e.

## Befunde

* Außerhalb des Zeitraums von § 82 ist eine alterserweiterte Gruppe mit acht Kindern unter drei Jahren voll; neun sind zu viel.
* Im Sommer 2026 kann offen sein, ob eine Gruppe noch passt, weil § 82 die Zählweise der zwei Kinder nicht nennt.
* Für jüngere Kinder in den Ferien verweist § 26 Abs 5 Z 4 auf den falschen Satz und auf einen anderen Schlüssel als
  § 19c Abs 6 Z 1 (`mindestalter_grenzen`).

## Spannungen

### Der Verweis auf den letzten Satz (`mindestalter_grenzen`)

§ 26 Abs 5 Z 4 nennt „§ 19c Abs 6 letzter Satz“. Bis Ende 2025 verwies die Vorgängerregel auf den letzten Satz des damaligen
§ 19 Abs 7, der die jüngeren Kinder in den Ferien betraf. Seit dem LGBl. Nr. 130/2025 steht die Regel in § 19c Abs 6 Z 1,
letzter Satz ist die Z 2 über die Volksschulkinder.

## Nicht modelliert

* Abweichungen in genehmigten Pilotprojekten (§ 12) und durch Verordnung in Krisenzeiten (§ 65a); ob eine solche
  Verordnung gilt, ist nicht geprüft.
* § 19 Abs 1 Satz 1 und Abs 2 (Grundsätze, Zusammenlegung derselben Organisationsform am Nachmittag).
* § 19a Abs 3, § 19b Abs 3 und § 19c Abs 3 Z 1 (Weiterbetreuung von Kindern mit IE-Bedarf), § 19b Abs 7 Satz 3.
* Die Höchstalter (§§ 19a Abs 1, 19b Abs 1, 19d Abs 1, 19e Abs 1): Die Funktionen `mindestalter…` prüfen nur das
  Mindestalter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 19e und 82 S. KBBG 2019 (Salzburg): Höchstzahlen je Gruppenart mit Doppelzählung, Ausnahme Juni bis August 2026, Randzeit-Sammelgruppe, frühe Aufnahme, Schulkinder | `hoechstzahl_frueher`, `sbg82_fenster`, `sommer_offen`, `aeg_zaehlung`

namespace AustrianLawLean.SbgKBBG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Kinder einer Gruppe. Jedes Kind steht in genau einem Feld (unter drei und IE zugleich gibt es nicht, Kopf). -/
structure Kinder where
  /-- Weder unter drei noch IE-Bedarf. -/
  ohne : Nat
  /-- Unter drei Jahren. -/
  u3 : Nat
  /-- IE-Bedarf (ab drei Jahren). -/
  ie : Nat
  deriving DecidableEq, Repr

/-- Zahl der Kinder ohne Gewichtung (Köpfe). -/
def Kinder.koepfe (k : Kinder) : Nat := k.ohne + k.u3 + k.ie

/-- Gewichtete Zählung, wenn unter drei und IE doppelt zählen (§§ 19 Abs 3, 19b Abs 4, 19c Abs 4). -/
def Kinder.gezaehlt (k : Kinder) : Nat := k.ohne + 2 * (k.u3 + k.ie)

/-- Gewicht der zwei schwersten Kinder, wenn `doppelt` Kinder zweifach und `einfach` einfach zählen (für § 82, Lesart nach
Köpfen). -/
def zweiSchwerste (doppelt einfach : Nat) : Nat :=
  2 * min 2 doppelt + min (2 - min 2 doppelt) einfach

/-- Vergleich mit Höchstzahl `m` und Zusatz `z` nach § 82 bei `doppelt` zweifach und `einfach` einfach zählenden Kindern:
`ja`, wenn auch die enge Lesart (z Plätze) reicht; `nein`, wenn auch die weite (bis zu zwei Kinder) nicht reicht. -/
def passt (doppelt einfach m z : Nat) : Wertung :=
  if einfach + 2 * doppelt ≤ m + z then .ja
  else if z ≠ 0 ∧ einfach + 2 * doppelt ≤ m + zweiSchwerste doppelt einfach then .offen
  else .nein

/-- Die Arten der Gruppen mit Höchstzahl. -/
inductive Art where
  | kleinkind
  | alterserweitert
  /-- Kindergartengruppe; `flaeche`: die funktionale Fläche reicht für 25 Kinder (§ 19c Abs 5). -/
  | kindergarten (flaeche : Bool)
  | schulkind
  | hort
  deriving DecidableEq, Repr

/-- Zusätzliche Kinder nach § 82: zwei vom 1. Juni bis 31. August 2026, sonst keine. -/
def zusatz82 (stichtag : Datum) : Nat :=
  if Datum.le ⟨2026, 6, 1⟩ stichtag && Datum.le stichtag ⟨2026, 8, 31⟩ then 2 else 0

/-- Beginn der modellierten Fassung je Art: § 19a seit 1. Mai 2026, die übrigen seit 1. Jänner 2026. -/
def fassungAb : Art → Datum
  | .kleinkind => ⟨2026, 5, 1⟩
  | _ => ⟨2026, 1, 1⟩

/-- Die Höchstzahl der Gruppe am Stichtag ohne § 82; `none` vor Beginn der modellierten Fassung. -/
def grundzahl (stichtag : Datum) (a : Art) : Option Nat :=
  if Datum.lt stichtag (fassungAb a) then none else
  some <| match a with
    | .kleinkind => 8
    | .alterserweitert => 16
    | .kindergarten flaeche => if flaeche then 25 else 22
    | .schulkind => 11
    | .hort => 25

/-- Der Zusatz nach § 82 für die Art: nicht für die Kindergartengruppe ohne ausreichende Fläche (Kopf). -/
def zusatzFuer (stichtag : Datum) : Art → Nat
  | .kindergarten false => 0
  | _ => zusatz82 stichtag

/-- Die Höchstzahl samt § 82 (Zählweise wie in `einhaltung`). -/
def hoechstzahl (stichtag : Datum) (a : Art) : Option Nat :=
  (grundzahl stichtag a).map (· + zusatzFuer stichtag a)

/-- Hält die Gruppe die Höchstzahl ein? Kleinkindgruppen zählen Köpfe (§ 19a Abs 4), alterserweiterte und
Kindergartengruppen doppelt für unter drei und IE (§§ 19b Abs 4, 19c Abs 4), Schulkind- und Hortgruppen doppelt nur für IE
(§§ 19d Abs 2, 19e Abs 2). `k` sind die nach dem Text maßgeblichen Kinder: gleichzeitig anwesende, bei Kindergarten- und
Hortgruppen angemeldete. `none` vor Beginn der Fassung. -/
def einhaltung (stichtag : Datum) (a : Art) (k : Kinder) : Option Wertung :=
  (grundzahl stichtag a).map fun m =>
    let z := zusatzFuer stichtag a
    match a with
    | .kleinkind => passt 0 k.koepfe m z
    | .alterserweitert | .kindergarten _ => passt (k.u3 + k.ie) k.ohne m z
    | .schulkind | .hort => passt k.ie (k.ohne + k.u3) m z

/-- § 19b Abs 6: höchstens 11 gleichzeitig anwesende schulpflichtige Kinder (IE doppelt, zuzüglich § 82). An schulfreien
Tagen und in den Hauptferien (`ferien`) zählen Volksschulkinder nicht (Satz 2). `volksschueler` und `andere` sind Kinder ohne,
`volksschuelerIE` und `andereIE` Kinder mit IE-Bedarf. -/
def schulpflichtigeAeg (stichtag : Datum) (ferien : Bool) (volksschueler volksschuelerIE andere andereIE : Nat) :
    Option Wertung :=
  if Datum.lt stichtag (fassungAb .alterserweitert) then none
  else some (passt ((if ferien then 0 else volksschuelerIE) + andereIE) ((if ferien then 0 else volksschueler) + andere) 11
    (zusatz82 stichtag))

/-- § 19b Abs 5: Darf ein schulpflichtiges Kind jetzt in der alterserweiterten Gruppe betreut werden? Am Nachmittag immer;
am Vormittag nur mit IE-Bedarf im ersten Jahr der Schulpflicht (bereits betreut) oder als Volksschulkind an schulfreien
Tagen und in den Hauptferien. -/
def schulkindZeit (stichtag : Datum) (nachmittag ieErstesJahrSchonBetreut volksschulkindUndFerien : Bool) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    nachmittag || ieErstesJahrSchonBetreut || volksschulkindUndFerien

/-- § 19c Abs 3 Z 2: höchstens sieben andere volksschulpflichtige Kinder ab Mittag, gezählt über alle Kindergartengruppen
der Einrichtung, wenn das Organisationskonzept es vorsieht. An schulfreien Tagen und in den Hauptferien dürfen es mehr sein,
wenn das Konzept die Aufnahme von Volksschulkindern während des Jahres vorsieht (`ferienMitKonzept`, Abs 6 Z 2). Lesart: An diesen Tagen gilt auch die Beschränkung auf
die Zeit ab Mittag nicht, weil kein Unterricht ist; Abs 6 Z 2 nennt nur die Zahl. -/
def schulkinderImKindergarten (stichtag : Datum) (ferienMitKonzept konzept abMittag : Bool) (anzahlInEinrichtung : Nat) :
    Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    anzahlInEinrichtung == 0 || ferienMitKonzept || (konzept && abMittag && decide (anzahlInEinrichtung ≤ 7))

/-- § 19 Abs 1 Satz 2: höchstens vier gleichzeitig anwesende Kinder je Gruppe, für die eine sonderpädagogische Fachkraft
heranzuziehen ist. -/
def ieJeGruppe (stichtag : Datum) (kinderMitSonderpaedagogik : Nat) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    decide (kinderMitSonderpaedagogik ≤ 4)

/-- § 19 Abs 3: Eine organisationsformübergreifende Sammelgruppe ist nur in Randzeiten zulässig und hat höchstens sechs
gleichzeitig anwesende Kinder (unter drei und IE doppelt). -/
def sammelgruppe (stichtag : Datum) (randzeit : Bool) (k : Kinder) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    randzeit && decide (k.gezaehlt ≤ 6)

/-- §§ 19a Abs 2, 19b Abs 2: nur das Mindestalter in vollendeten Monaten für die Kleinkind- oder alterserweiterte Gruppe:
zwölf Monate; zehn Monate, wenn es wegen der Umstände des Einzelfalles oder zur Eingewöhnung notwendig ist. Höchstalter und
höhere Mindestalter eines Organisationskonzepts prüft die Funktion nicht. -/
def mindestalterKlein (stichtag : Datum) (kleinkindgruppe : Bool) (alterMonate : Nat) (notwendig : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag (fassungAb (if kleinkindgruppe then .kleinkind else .alterserweitert)) then none else some <|
  if 12 ≤ alterMonate then .ja else if 10 ≤ alterMonate then notwendig else .nein

/-- § 19c Abs 2 und § 19b Abs 7, nur das Mindestalter für Kindergarten- und Waldgruppen: 36 Monate; ab 33 Monaten für ein
oder zwei Kinder (`fruehere` schon früh aufgenommen), wenn das Kindeswohl gewahrt ist, keine andere Betreuungsform möglich ist
und alle angemeldeten Kindergartenkinder Platz haben (`voraussetzungen`). `ferien`: Kindergartengruppe an schulfreien Tagen
oder in den Hauptferien mit höchstens 16 anwesenden Kindern; dann dürfen auch jüngere und mehr als zwei betreut werden, wenn
der Schlüssel des § 26 Abs 4 eingehalten ist (`schluesselAbs4`, § 19c Abs 6 Z 1). Ist zusätzlich der Schlüssel des § 26 Abs 2
eingehalten (`schluesselAbs2`), ja, sonst offen (§ 26 Abs 5 Z 4, ‚Lesarten‘ im Kopf). -/
def mindestalterKindergarten (stichtag : Datum) (alterMonate fruehere : Nat) (voraussetzungen : Wertung)
    (ferien schluesselAbs4 schluesselAbs2 : Bool) : Option Wertung :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    if 36 ≤ alterMonate then .ja
    else
      let ordentlich : Wertung := if 33 ≤ alterMonate ∧ fruehere < 2 then voraussetzungen else .nein
      let inFerien : Wertung := if ferien && schluesselAbs4 then (if schluesselAbs2 then .ja else .offen) else .nein
      ordentlich.oder inFerien

/-! ## Grenzen und Beispiele -/

/-- Muster: acht Kinder unter drei Jahren. -/
def musterAchtKleine : Kinder := ⟨0, 8, 0⟩

/-- Die alterserweiterte Gruppe: acht Kinder unter drei passen (16), neun nicht (18); vierzehn ältere und eines unter drei
passen (16). -/
theorem aeg_zaehlung :
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert musterAchtKleine = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨0, 9, 0⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨14, 1, 0⟩ = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨15, 1, 0⟩ = some .nein := by
  decide

/-- Sommer 2026: 20 gewichtete Plätze (10 ältere, 5 unter drei) passen nach Köpfen (zwei Kleine weniger ergibt 16), nicht nach
Plätzen: offen. 18 passen nach beiden, 21 nach keiner; im Dezember ist 18 zu viel. -/
theorem sommer_offen :
    einhaltung ⟨2026, 7, 1⟩ .alterserweitert ⟨10, 5, 0⟩ = some .offen ∧
    einhaltung ⟨2026, 7, 1⟩ .alterserweitert ⟨8, 5, 0⟩ = some .ja ∧
    einhaltung ⟨2026, 7, 1⟩ .alterserweitert ⟨11, 5, 0⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨8, 5, 0⟩ = some .nein := by
  decide

/-- § 82 an beiden Rändern: am 31. Mai 8 Kleinkinder, am 1. Juni und am 31. August 10, am 1. September wieder 8; die
Kindergartengruppe mit Fläche 27 nur im Fenster, ohne Fläche immer 22. -/
theorem sbg82_fenster :
    hoechstzahl ⟨2026, 5, 31⟩ .kleinkind = some 8 ∧ hoechstzahl ⟨2026, 6, 1⟩ .kleinkind = some 10 ∧
    hoechstzahl ⟨2026, 8, 31⟩ .kleinkind = some 10 ∧ hoechstzahl ⟨2026, 9, 1⟩ .kleinkind = some 8 ∧
    hoechstzahl ⟨2026, 7, 1⟩ (.kindergarten true) = some 27 ∧ hoechstzahl ⟨2026, 9, 1⟩ (.kindergarten true) = some 25 ∧
    hoechstzahl ⟨2026, 7, 1⟩ (.kindergarten false) = some 22 ∧ hoechstzahl ⟨2026, 7, 1⟩ .alterserweitert = some 18 ∧
    hoechstzahl ⟨2026, 7, 1⟩ .schulkind = some 13 ∧ hoechstzahl ⟨2026, 7, 1⟩ .hort = some 27 := by
  decide

/-- Vor Beginn der Fassung keine Aussage: Kleinkindgruppe bis 30. April 2026, die übrigen bis 31. Dezember 2025. -/
theorem hoechstzahl_frueher :
    hoechstzahl ⟨2026, 4, 30⟩ .kleinkind = none ∧ hoechstzahl ⟨2025, 12, 31⟩ .hort = none ∧
    hoechstzahl ⟨2026, 1, 1⟩ .hort = some 25 := by
  decide

/-- Hort und Schulkindgruppe: IE-Bedarf zählt doppelt, das Alter nicht. -/
theorem hort_ie :
    einhaltung ⟨2026, 12, 27⟩ .hort ⟨23, 0, 1⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .hort ⟨24, 0, 1⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .schulkind ⟨9, 0, 1⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .schulkind ⟨10, 0, 1⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .kleinkind ⟨0, 8, 0⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .kleinkind ⟨1, 8, 0⟩ = some .nein := by
  decide

/-- Schulpflichtige in der alterserweiterten Gruppe: elf passen, zwölf nicht; in den Ferien zählen nur die Volksschulkinder
nicht. -/
theorem aeg_schulpflichtige :
    schulpflichtigeAeg ⟨2026, 12, 27⟩ false 11 0 0 0 = some .ja ∧ schulpflichtigeAeg ⟨2026, 12, 27⟩ false 12 0 0 0 = some .nein ∧
    schulpflichtigeAeg ⟨2026, 12, 27⟩ true 13 0 0 0 = some .ja ∧ schulpflichtigeAeg ⟨2026, 12, 27⟩ true 0 0 13 0 = some .nein ∧
    schulpflichtigeAeg ⟨2026, 12, 27⟩ false 9 1 0 0 = some .ja ∧ schulpflichtigeAeg ⟨2026, 12, 27⟩ false 10 1 0 0 = some .nein ∧
    schulpflichtigeAeg ⟨2026, 7, 15⟩ false 0 0 14 0 = some .nein ∧ schulpflichtigeAeg ⟨2025, 12, 31⟩ false 1 0 0 0 = none := by
  decide

/-- Randzeit-Sammelgruppe und Vormittag: außerhalb der Randzeit nie, sonst höchstens sechs gewichtete Kinder. -/
theorem sammel_und_schulzeit :
    sammelgruppe ⟨2026, 12, 27⟩ false ⟨1, 0, 0⟩ = some false ∧ sammelgruppe ⟨2026, 12, 27⟩ true ⟨2, 2, 0⟩ = some true ∧
    sammelgruppe ⟨2026, 12, 27⟩ true ⟨3, 2, 0⟩ = some false ∧
    schulkindZeit ⟨2026, 12, 27⟩ false false false = some false ∧ schulkindZeit ⟨2026, 12, 27⟩ false false true = some true ∧
    schulkindZeit ⟨2026, 12, 27⟩ true false false = some true ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ false true true 7 = some true ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ false true true 8 = some false ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ true true true 8 = some true ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ false false true 1 = some false ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ false true false 1 = some false ∧
    ieJeGruppe ⟨2026, 12, 27⟩ 4 = some true ∧ ieJeGruppe ⟨2026, 12, 27⟩ 5 = some false := by
  decide

/-- Mindestalter: zwölf Monate immer, zehn nur wenn notwendig, neun nie; Kindergarten 36, ab 33 für höchstens zwei, in den
Ferien auch jünger, mit beiden Schlüsseln ja, nur mit dem des § 26 Abs 4 offen, ohne ihn nein. -/
theorem mindestalter_grenzen :
    mindestalterKlein ⟨2026, 12, 27⟩ true 12 .nein = some .ja ∧ mindestalterKlein ⟨2026, 12, 27⟩ true 11 .nein = some .nein ∧
    mindestalterKlein ⟨2026, 12, 27⟩ true 10 .ja = some .ja ∧ mindestalterKlein ⟨2026, 12, 27⟩ true 9 .ja = some .nein ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 36 5 .nein false false false = some .ja ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 33 1 .ja false false false = some .ja ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 33 2 .ja false false false = some .nein ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 32 0 .ja false false false = some .nein ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 35 0 .offen false false false = some .offen ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 30 5 .nein true true true = some .ja ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 30 5 .nein true true false = some .offen ∧
    mindestalterKindergarten ⟨2026, 12, 27⟩ 30 5 .nein true false true = some .nein ∧
    mindestalterKindergarten ⟨2026, 1, 1⟩ 36 0 .nein false false false = some .ja ∧
    mindestalterKindergarten ⟨2025, 12, 31⟩ 36 0 .nein false false false = none := by
  decide

/-! ## Sätze -/

/-- Die gewichtete Zählung liegt zwischen der Kopfzahl und ihrem Doppelten. -/
theorem gezaehlt_ordnung (k : Kinder) : k.koepfe ≤ k.gezaehlt ∧ k.gezaehlt ≤ 2 * k.koepfe := by
  simp only [Kinder.koepfe, Kinder.gezaehlt]
  omega

/-- Außerhalb des Zeitraums von § 82 ist die Antwort nie offen. -/
theorem ausserhalb_entschieden (stichtag : Datum) (a : Art) (k : Kinder) (h : zusatz82 stichtag = 0) (w : Wertung)
    (hw : einhaltung stichtag a k = some w) : w ≠ .offen := by
  have hz : zusatzFuer stichtag a = 0 := by
    cases a with
    | kindergarten f => cases f <;> simp [zusatzFuer, h]
    | _ => simp [zusatzFuer, h]
  have hp : ∀ d e m, passt d e m 0 ≠ .offen := by
    intro d e m
    unfold passt
    split
    · decide
    · rw [ite_eq_right (by omega)]; decide
  unfold einhaltung at hw
  cases hm : grundzahl stichtag a with
  | none => simp [hm] at hw
  | some m =>
    simp only [hm, Option.map_some, Option.some.injEq, hz] at hw
    subst hw
    cases a <;> exact hp _ _ _

example : (⟨1, 2, 3⟩ : Kinder).koepfe ≤ (⟨1, 2, 3⟩ : Kinder).gezaehlt := (gezaehlt_ordnung _).1

example : Wertung.ja ≠ Wertung.offen :=
  ausserhalb_entschieden ⟨2026, 12, 27⟩ .alterserweitert musterAchtKleine (by decide) .ja (by decide)

end AustrianLawLean.SbgKBBG.Gruppen
