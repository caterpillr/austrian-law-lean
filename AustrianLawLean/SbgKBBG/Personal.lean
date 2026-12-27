import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Personal (§§ 25 bis 26a, 32a, 33)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 25 LSB40030211,
§ 25a LSB40030213, § 26 LSB40030214, § 26a LSB40030216, § 32a LSB40030224, § 33 LSB40030225.

§ 25 Abs 4: Vertretung der Leitung durch „eine zur Vertretung bestimmte pädagogische Fachkraft“, sonst „durch eine zur
Vertretung bestimmte volljährige Zusatzkraft, welche die fachlichen Anstellungserfordernisse gemäß § 29 erfüllt und
mindestens eine sechsmonatige Dienstzeit aufweist, jedoch höchstens für die Dauer von sechs Wochen.“

§ 25a Abs 4: Vertretung einer pädagogischen Fachkraft durch eine Zusatzkraft mit mindestens dreimonatiger Dienstzeit
„jedoch höchstens für die Dauer von sechs Wochen“; bei besonderen Gründen, innerhalb der sechs Wochen dargelegt, „kann die
Dauer der Vertretung bis auf vier Monate erstreckt werden, sofern sich die Landesregierung nicht dagegen ausspricht“.

§ 26 Abs 1: In Kleinkindgruppen ist „ab einer Anwesenheit von fünf Kindern“ weiteres pädagogisches Personal einzusetzen:
bei einer oder zwei Gruppen mindestens eine zusätzliche Person, bei drei oder vier Gruppen mindestens zwei, bei fünf
Gruppen mindestens drei „und“ „bei mehr als fünf Gruppen für je zwei weitere Gruppen mindestens eine weitere Person“.

§ 26 Abs 2 gilt ebenso für alterserweiterte Gruppen ab fünf anwesenden Kindern, von denen mindestens 2 unter drei Jahren
sind; Abs 3: in Waldgruppen „in Zeiten, in denen fünf oder mehr Kinder angemeldet sind, ständig eine zusätzliche Person“.

§ 26 Abs 4: In Kindergartengruppen ist „für jede Gruppe in Zeiten, in denen laut Betreuungsvereinbarung 20 oder mehr
Kinder angemeldet sind, mindestens eine zusätzliche Person“ einzusetzen; sind weniger als 20 angemeldet, genügt die
Staffel nach Gruppenzahl; bei „16 Kinder oder weniger“ kann der Einsatz entfallen.

§ 26 Abs 5 Z 3: „ab zwei Gruppen haben zumindest die Hälfte des zusätzlichen pädagogischen Personals pädagogische
Fachkräfte zu sein“.

§ 26a: Eine sonderpädagogische Fachkraft ist zumindest zeitweise einzusetzen; „Werden in einer Gruppe mehr als zwei Kinder
mit IE-Bedarf, für die eine sonderpädagogische Fachkraft unterstützend heranzuziehen ist (§ 21 Abs 4), betreut, ist eine
sonderpädagogische Fachkraft ständig zusätzlich einzusetzen.“

§ 32a Abs 1 (Leitungsstunden je Woche nach Zahl der Gruppen): 1 Gruppe 2 Stunden, 2 Gruppen 4, 3 Gruppen 6, 4 Gruppen 10,
5 Gruppen 50 % eines Vollzeitäquivalents, 6 oder mehr 100 %.

§ 33 Abs 1: Fortbildung „im Ausmaß von mindestens 16 Stunden“; bei Beschäftigungsausmaß unter 50 % „kann das
vorgeschriebene Ausmaß um maximal 50% reduziert werden“. Abs 5: Leiterinnen und Leiter „spätestens alle 7 Jahre“ ein
Auffrischungsmodul von mindestens 8 Unterrichtseinheiten.

## Geltungsbeginn

Alle Bestimmungen gelten in der modellierten Fassung seit 1. Jänner 2026 (§ 80 Abs 1 Z 1). § 26 gilt laut RIS bis
31. August 2027 (Änderung des Abs 5 nach § 83 Z 2, LGBl. Nr. 109/2026, ab 1. September 2027). Außerhalb dieser Zeiträume
antworten die Funktionen `none`.

## Lesarten

* **Staffel.** Bei 1 bis 5 Gruppen ergibt die Staffel die aufgerundete Hälfte. „für je zwei weitere Gruppen“ nach fünf
  (also je volles Paar) ergibt dasselbe: 6 Gruppen 3, 7 Gruppen 4 (Satz `staffel_aufgerundet`).
* **Fünf Kinder.** Ob die Anwesenheit je Gruppe oder für die Einrichtung zählt, sagt der Text nicht; die Funktionen nehmen
  als Eingabe, ob die Schwelle erreicht ist.
* **Gleiche Gruppen.** `kindergartenZusatz` setzt gleich viele Kinder je Gruppe voraus; gemischte Gruppen sind nicht
  gerechnet.
* **Teilweise anwesend.** § 26 Abs 1 und 2 letzter Satz: Sind nur ein Teil der Kinder da, „richtet sich die Anzahl der
  erforderlichen Personen nach der Zahl der anwesenden Kinder“, ohne Rechenregel. Bei `teilweise` sagen die Funktionen
  nichts (`none`), außer die Schwelle von fünf Kindern wird nicht erreicht.
* **Vertretung bei geringer Größe.** § 25 Abs 5 und § 25a Abs 4 Z 3 nennen weder Volljährigkeit noch, dass keine
  pädagogische Fachkraft verfügbar ist. Volljährigkeit verlangt das Modell dort nicht; ist eine Fachkraft verfügbar, gibt es
  keine Antwort (`none`), weil offen ist, ob der Vorrang der Z 1 auch dort gilt.
* **§ 32a** steht im Unterabschnitt für Einrichtungen öffentlicher Rechtsträger; für private gibt das Modell `none`.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚S.KBBG‘): keine Entscheidung zu §§ 25 bis 33.

## Befunde

* Bei sieben Kleinkindgruppen mit je mindestens fünf anwesenden Kindern braucht es mindestens vier zusätzliche Personen.
* Im Kindergarten mit sechs Gruppen zu je 19 Kindern genügen drei zusätzliche Personen (nach der Lesart zur Staffel), mit je 20
  Kindern sechs (jeweils ohne Schulkinder).

## Nicht modelliert

* Abweichungen in genehmigten Pilotprojekten (§ 12) und durch Verordnung in Krisenzeiten (§ 65a); ob eine solche
  Verordnung gilt, ist nicht geprüft.
* Die Verordnungsermächtigung bei Fachkräftemangel (§ 26 Abs 5 letzter Satz).
* § 25 Abs 1 bis 3, § 25a Abs 3 (etwa die durchgehende Betreuung durch mindestens eine pädagogische Fachkraft) und Abs 5,
  § 32a Abs 2 und 3.
* § 16a Abs 1: beim Widerruf die Rücksicht auf Kindeswohl und pädagogische Qualität.
* §§ 27, 27a bis 31 (persönliche und fachliche Anstellungserfordernisse), § 32 (gruppenarbeitsfreie Dienstzeit).
* § 26 Abs 5 Z 1, 2 und 4 (Fachkräfte bei Schulkindern, Schlüssel in den Ferien), § 26 Abs 5 Z 5 über die Schwelle
  hinaus (Qualifikation der Kraft für Lernzeiten).
* § 33 Abs 1 Satz 3 (Fortbildung für ein Jahr auch im Jahr davor oder danach, „sofern es zweckmäßig ist“) und Abs 2 bis 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 25a, 26, 26a, 32a und 33 S. KBBG 2019 (Salzburg): Vertretung durch Zusatzkräfte, zusätzliches Personal je Gruppenart, Kraft für inklusive Entwicklungsbegleitung, Leitungsstunden, Fortbildung | `staffel_aufgerundet`, `kiga_schwellen`, `vertretung_grenzen`

namespace AustrianLawLean.SbgKBBG.Personal

open AustrianLawLean.Grundlagen

/-- Liegt der Stichtag in der modellierten Fassung der Personalregeln (ab 1. Jänner 2026)? -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 1, 1⟩ stichtag

/-- § 26 ist laut RIS bis 31. August 2027 in Kraft. -/
def par26Gilt (stichtag : Datum) : Bool := ab2026 stichtag && Datum.le stichtag ⟨2027, 8, 31⟩

/-- Die Staffel des § 26 Abs 1, 2 und 4 nach der Zahl der Gruppen: ein bis zwei Gruppen eine Person, drei bis vier zwei,
fünf drei, und für je zwei weitere Gruppen eine weitere. -/
def staffel (gruppen : Nat) : Nat :=
  if gruppen = 0 then 0 else if gruppen ≤ 2 then 1 else if gruppen ≤ 4 then 2 else 3 + (gruppen - 5) / 2

/-- § 26 Abs 1: Mindestzahl zusätzlicher Personen in Kleinkindgruppen; `fuenfAnwesend`: mindestens fünf Kinder anwesend. -/
def kleinkindZusatz (stichtag : Datum) (gruppen : Nat) (fuenfAnwesend teilweise : Bool) : Option Nat :=
  if !par26Gilt stichtag || (fuenfAnwesend && teilweise) then none
  else some (if fuenfAnwesend then staffel gruppen else 0)

/-- § 26 Abs 2: alterserweiterte Gruppen; ab fünf anwesenden Kindern, von denen mindestens zwei unter drei Jahren sind. -/
def aegZusatz (stichtag : Datum) (gruppen anwesend unterDrei : Nat) (teilweise : Bool) : Option Nat :=
  if !par26Gilt stichtag || anwesend < unterDrei then none
  else if 5 ≤ anwesend ∧ 2 ≤ unterDrei then (if teilweise then none else some (staffel gruppen))
  else some 0

/-- § 26 Abs 3: Waldgruppe; ab fünf angemeldeten Kindern ständig eine zusätzliche Person. -/
def waldZusatz (stichtag : Datum) (angemeldet : Nat) : Option Nat :=
  if !par26Gilt stichtag then none else some (if 5 ≤ angemeldet then 1 else 0)

/-- § 26 Abs 4: Kindergartengruppen mit gleich vielen (gewichtet gezählten, Kinder unter drei und mit IE-Bedarf doppelt)
angemeldeten Kindern je Gruppe: bis 16 kann die Person entfallen (`0`), bis 19 gilt die Staffel, ab 20 eine Person je
Gruppe. `0` heißt nur: nach Abs 4 kann die Person entfallen; Abs 5 kann trotzdem mehr verlangen (Z 4: jüngere Kinder an
Ferientagen, Z 5: `lernzeitFachkraft`). -/
def kindergartenZusatz (stichtag : Datum) (gruppen kinderJeGruppe : Nat) : Option Nat :=
  if !par26Gilt stichtag then none
  else some (if kinderJeGruppe ≤ 16 then 0 else if 20 ≤ kinderJeGruppe then gruppen else staffel gruppen)

/-- § 26 Abs 5 Z 3: Mindestzahl pädagogischer Fachkräfte unter dem zusätzlichen Personal ab zwei Gruppen (die Hälfte,
aufgerundet) im Kindergarten, beim Einsatz zusätzlicher Personen nach Abs 4; für eine Gruppe sagt Z 3 nichts (`none`). -/
def mindestFachkraefte (stichtag : Datum) (gruppen zusatz : Nat) : Option Nat :=
  if !par26Gilt stichtag || gruppen < 2 then none else some ((zusatz + 1) / 2)

/-- § 26 Abs 5 Z 5: In Kindergartengruppen mit Schulkindern ist für die Lernzeiten schon ab sieben Kindern, davon
mindestens drei Schulkinder, eine zusätzliche pädagogische Fachkraft einzusetzen. Mehr Schulkinder als Kinder: `none`. -/
def lernzeitFachkraft (stichtag : Datum) (kinder schulkinder : Nat) : Option Bool :=
  if !par26Gilt stichtag || kinder < schulkinder then none else some <|
    decide (7 ≤ kinder ∧ 3 ≤ schulkinder)

/-- Ergebnis nach § 26a für Kinder, die eine sonderpädagogische Fachkraft brauchen. -/
inductive Sonderpaedagogik where
  | keine
  /-- Zumindest zeitweise zusätzlich. -/
  | zeitweise
  /-- Ständig zusätzlich. -/
  | staendig
  deriving DecidableEq, Repr

/-- § 26a: Einsatz der sonderpädagogischen Fachkraft nach der Zahl dieser Kinder in der Gruppe. -/
def sonderpaedagogik (stichtag : Datum) (kinder : Nat) : Option Sonderpaedagogik :=
  if !ab2026 stichtag then none else some <|
    if kinder = 0 then .keine else if 2 < kinder then .staendig else .zeitweise

/-- Vertretung durch eine Zusatzkraft. `monate` sind die vollendeten Monate der Dienstzeit, `erfuellt29` die
Anstellungserfordernisse des § 29, `kleineGenehmigt` die Genehmigung der Landesregierung bei geringer Größe. -/
structure Zusatzkraft where
  volljaehrig : Bool
  erfuellt29 : Bool
  monate : Nat
  kleineGenehmigt : Bool

/-- Ob die Leitung oder eine pädagogische Fachkraft vertreten wird. -/
inductive Vertretene where
  /-- § 25 Abs 4 und 5 (sechs Monate Dienstzeit, keine Verlängerung). -/
  | leitung
  /-- § 25a Abs 4 (drei Monate Dienstzeit, Verlängerung bis vier Monate). -/
  | fachkraft
  deriving DecidableEq, Repr

/-- Darf die Zusatzkraft von `beginn` bis einschließlich `ende` vertreten? Voraussetzungen: keine pädagogische Fachkraft
verfügbar, die zur Vertretung bestimmte Kraft (Bestimmung vorausgesetzt, § 25 Abs 4 Z 2, § 25a Abs 4 Z 2) erfüllt § 29 (mit Genehmigung bei geringer Größe auch ohne § 29) und hat die Dienstzeit; bei
der Zusatzkraft nach Z 2 Volljährigkeit, bei geringer Größe nicht (Kopf).
Dauer höchstens sechs Wochen (42 Tage); bei der Fachkraft mit rechtzeitig dargelegten Gründen ohne Widerspruch der
Landesregierung (`verlaengert`) höchstens vier Monate. Bei geringer Größe mit verfügbarer Fachkraft ist das Ergebnis offen (`none`), außer
Dienstzeit oder Dauer fehlen ohnehin. -/
def vertretung (stichtag : Datum) (v : Vertretene) (z : Zusatzkraft) (fachkraftVerfuegbar verlaengert : Bool)
    (beginn ende : Datum) : Option Bool :=
  if !ab2026 stichtag || !ab2026 beginn || Datum.lt ende beginn then none
  else
  let dienst := match v with | .leitung => 6 | .fachkraft => 3
  let geeignet := (z.volljaehrig && z.erfuellt29) || z.kleineGenehmigt
  let dauer :=
    if v = .fachkraft && verlaengert then Datum.lt ende (Datum.plusMonate beginn 4)
    else decide (Datum.toTag ende < Datum.toTag beginn + 42)
  if z.kleineGenehmigt && fachkraftVerfuegbar then
    if decide (dienst ≤ z.monate) && dauer then none else some false
  else some (!fachkraftVerfuegbar && geeignet && decide (dienst ≤ z.monate) && dauer)

/-- Leitungsstunden je Woche. -/
inductive Leitungszeit where
  | stunden (n : Nat)
  /-- Anteil eines Vollzeitäquivalents in Prozent. -/
  | prozent (n : Nat)
  deriving DecidableEq, Repr

/-- § 32a Abs 1: Freistellung der Leitung nach der Zahl der Gruppen; `none` für private Rechtsträger (nicht in diesem
Unterabschnitt; § 25 Abs 2 verweist für alle Rechtsträger auf dieses Ausmaß, was hier nicht gerechnet ist), ohne Gruppen und vor 2026. -/
def leitungsstunden (stichtag : Datum) (oeffentlich : Bool) (gruppen : Nat) : Option Leitungszeit :=
  if !ab2026 stichtag || !oeffentlich || gruppen = 0 then none
  else some <|
    if gruppen ≤ 3 then .stunden (2 * gruppen) else if gruppen = 4 then .stunden 10
    else if gruppen = 5 then .prozent 50 else .prozent 100

/-- § 33 Abs 1: Mindeststunden der Fortbildung je Kinderbetreuungsjahr für Beschäftigte öffentlicher Rechtsträger;
`ermaessigt`: das Ausmaß wurde bei unter 50 % Beschäftigung reduziert (höchstens um die Hälfte: nicht unter 8). Liefert die
kleinste noch zulässige Stundenzahl; `none` für private Rechtsträger. Die Zahl gilt je Jahr ohne Verschiebung: „Sofern es
zweckmäßig ist, kann die Fort- und Weiterbildung für ein Kinderbetreuungsjahr auch im Kinderbetreuungsjahr davor oder
danach absolviert werden.“ (§ 33 Abs 1 Satz 3); ob das zweckmäßig ist, prüft die Funktion nicht. -/
def fortbildungMindest (stichtag : Datum) (oeffentlich : Bool) (beschaeftigungProzent : Nat) (ermaessigt : Bool) :
    Option Nat :=
  if !ab2026 stichtag || !oeffentlich then none
  else some (if ermaessigt && decide (beschaeftigungProzent < 50) then 8 else 16)

/-- § 33 Abs 5: Spätestens alle sieben Jahre ein Auffrischungsmodul: Liegen zwischen `letztes` und `naechstes` höchstens
sieben Jahre? -/
def auffrischungRechtzeitig (stichtag : Datum) (letztes naechstes : Datum) : Option Bool :=
  if !ab2026 stichtag then none else some <|
    Datum.le naechstes (Datum.plusJahre letztes 7)

/-! ## Sätze und Beispiele -/

/-- Die Staffel ist für jede Zahl von Gruppen die aufgerundete Hälfte. -/
theorem staffel_aufgerundet (n : Nat) : staffel n = (n + 1) / 2 := by
  unfold staffel
  (repeat' split) <;> omega

/-- Die Staffel wächst mit der Gruppenzahl. -/
theorem sbg_staffel_monoton (m n : Nat) (h : m ≤ n) : staffel m ≤ staffel n := by
  rw [staffel_aufgerundet, staffel_aufgerundet]
  omega

example : staffel 7 = 4 := by rw [staffel_aufgerundet]
example : staffel 2 ≤ staffel 9 := sbg_staffel_monoton 2 9 (by decide)

/-- Kleinkind-, alterserweiterte und Waldgruppen an den Schwellen. -/
theorem zusatz_schwellen :
    kleinkindZusatz ⟨2026, 12, 27⟩ 1 true false = some 1 ∧ kleinkindZusatz ⟨2026, 12, 27⟩ 1 false true = some 0 ∧
    kleinkindZusatz ⟨2026, 12, 27⟩ 7 true false = some 4 ∧
    kleinkindZusatz ⟨2026, 12, 27⟩ 7 true true = none ∧ aegZusatz ⟨2026, 12, 27⟩ 1 5 2 false = some 1 ∧ aegZusatz ⟨2026, 12, 27⟩ 1 5 2 true = none ∧
    aegZusatz ⟨2026, 12, 27⟩ 1 5 1 false = some 0 ∧ aegZusatz ⟨2026, 12, 27⟩ 1 4 2 false = some 0 ∧
    aegZusatz ⟨2026, 12, 27⟩ 1 1 2 false = none ∧ waldZusatz ⟨2026, 12, 27⟩ 5 = some 1 ∧ waldZusatz ⟨2026, 12, 27⟩ 4 = some 0 ∧
    mindestFachkraefte ⟨2026, 12, 27⟩ 3 2 = some 1 ∧ mindestFachkraefte ⟨2026, 12, 27⟩ 6 3 = some 2 ∧ mindestFachkraefte ⟨2026, 12, 27⟩ 1 1 = none ∧
    lernzeitFachkraft ⟨2026, 12, 27⟩ 7 3  = some true ∧ lernzeitFachkraft ⟨2026, 12, 27⟩ 7 2  = some false ∧ lernzeitFachkraft ⟨2026, 12, 27⟩ 6 3  = some false := by
  decide

/-- Kindergartengruppen an den Schwellen 16/17 und 19/20; vor 2026 und ab September 2027 keine Aussage. -/
theorem kiga_schwellen :
    kindergartenZusatz ⟨2026, 12, 27⟩ 6 16 = some 0 ∧ kindergartenZusatz ⟨2026, 12, 27⟩ 6 17 = some 3 ∧
    kindergartenZusatz ⟨2026, 12, 27⟩ 6 19 = some 3 ∧ kindergartenZusatz ⟨2026, 12, 27⟩ 6 20 = some 6 ∧
    kindergartenZusatz ⟨2025, 12, 31⟩ 1 20 = none ∧ kindergartenZusatz ⟨2026, 1, 1⟩ 1 20 = some 1 ∧
    kindergartenZusatz ⟨2027, 8, 31⟩ 1 20 = some 1 ∧ kindergartenZusatz ⟨2027, 9, 1⟩ 1 20 = none := by
  decide

/-- Die Staffel verlangt nie mehr als eine Person je Gruppe; ab 20 Kindern je Gruppe ist es genau eine je Gruppe. -/
theorem staffel_le_gruppen (gruppen : Nat) : staffel gruppen ≤ gruppen := by
  rw [staffel_aufgerundet]
  omega

example : staffel 6 ≤ 6 := staffel_le_gruppen 6

/-- § 26a: kein Kind keine, ein und zwei Kinder zeitweise, drei ständig. -/
theorem sonderpaedagogik_grenze :
    sonderpaedagogik ⟨2026, 12, 27⟩ 0  = some .keine ∧ sonderpaedagogik ⟨2026, 12, 27⟩ 1  = some .zeitweise ∧ sonderpaedagogik ⟨2026, 12, 27⟩ 2  = some .zeitweise ∧
    sonderpaedagogik ⟨2026, 12, 27⟩ 3  = some .staendig := by
  decide

/-- Muster: volljährige Zusatzkraft mit sechs Monaten Dienstzeit, die § 29 erfüllt. -/
def musterZusatzkraft : Zusatzkraft := ⟨true, true, 6, false⟩

/-- Sechs Wochen sind 42 Tage: 1. März bis 11. April 2027 geht, bis 12. April nicht; die Verlängerung trägt bei der
Fachkraft bis 30. Juni, nicht bis 1. Juli; bei der Leitung nie. -/
theorem vertretung_grenzen :
    vertretung ⟨2027, 3, 1⟩ .fachkraft musterZusatzkraft false false ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = some true ∧
    vertretung ⟨2027, 3, 1⟩ .fachkraft musterZusatzkraft false false ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .fachkraft musterZusatzkraft false true ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ = some true ∧
    vertretung ⟨2027, 3, 1⟩ .fachkraft musterZusatzkraft false true ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .leitung musterZusatzkraft false true ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .fachkraft musterZusatzkraft true false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by
  decide +kernel

/-- Dienstzeit und Eignung: drei Monate für die Fachkraft, sechs für die Leitung; ohne § 29 nur mit Genehmigung. -/
theorem vertretung_dienstzeit :
    vertretung ⟨2027, 3, 1⟩ .fachkraft { musterZusatzkraft with monate := 3 } false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    vertretung ⟨2027, 3, 1⟩ .fachkraft { musterZusatzkraft with monate := 2 } false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .leitung { musterZusatzkraft with monate := 5 } false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .leitung { musterZusatzkraft with erfuellt29 := false } false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some false ∧
    vertretung ⟨2027, 3, 1⟩ .leitung ⟨false, false, 6, true⟩ false false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    vertretung ⟨2027, 3, 1⟩ .leitung musterZusatzkraft false false ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧
    vertretung ⟨2027, 3, 1⟩ .leitung ⟨false, false, 6, true⟩ true false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = none ∧
    vertretung ⟨2026, 1, 1⟩ .leitung musterZusatzkraft false false ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ = none := by
  decide +kernel

/-- Leitungsstunden: 2, 4, 6, 10 Stunden, ab fünf Gruppen Anteile; private Einrichtungen nicht. -/
theorem leitung_staffel :
    leitungsstunden ⟨2026, 12, 27⟩ true 1 = some (.stunden 2) ∧ leitungsstunden ⟨2026, 12, 27⟩ true 3 = some (.stunden 6) ∧
    leitungsstunden ⟨2026, 12, 27⟩ true 4 = some (.stunden 10) ∧ leitungsstunden ⟨2026, 12, 27⟩ true 5 = some (.prozent 50) ∧
    leitungsstunden ⟨2026, 12, 27⟩ true 6 = some (.prozent 100) ∧ leitungsstunden ⟨2026, 12, 27⟩ false 6 = none ∧
    leitungsstunden ⟨2026, 12, 27⟩ true 0 = none := by
  decide

/-- Fortbildung: 16 Stunden, bei unter 50 % auf 8 reduzierbar; Auffrischung binnen sieben Jahren. -/
theorem sbg_fortbildung_grenzen :
    fortbildungMindest ⟨2026, 12, 27⟩ true 49 true = some 8 ∧ fortbildungMindest ⟨2026, 12, 27⟩ true 50 true = some 16 ∧
    fortbildungMindest ⟨2026, 12, 27⟩ true 30 false = some 16 ∧ fortbildungMindest ⟨2026, 12, 27⟩ false 30 false = none ∧
    auffrischungRechtzeitig ⟨2034, 5, 1⟩ ⟨2027, 5, 1⟩ ⟨2034, 5, 1⟩  = some true ∧ auffrischungRechtzeitig ⟨2034, 5, 1⟩ ⟨2027, 5, 1⟩ ⟨2034, 5, 2⟩  = some false := by
  decide

end AustrianLawLean.SbgKBBG.Personal
