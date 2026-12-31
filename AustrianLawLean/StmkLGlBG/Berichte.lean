import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023: Benachrichtigung und Berichtsfolge (§ 40), Auskünfte und Anzeige (§ 44), Berichtspflichten (§§ 51, 51a, 57b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001756). Quellen (RIS, Landesnormen, CC BY 4.0): § 40 (LST40036351, seit
22. 7. 2026), § 44 (LST40036354, seit 22. 7. 2026), § 51 (LST40036356, seit 22. 7. 2026), § 51a (LST40036360, neu seit 22. 7. 2026),
§ 57b (LST40036361, seit 22. 7. 2026).

## Anwendungsbereich

Der 2. und der 4. Teil gelten für Bedienstete und Bewerberinnen und Bewerber zum Land, zu einer Gemeinde oder einem Gemeindeverband
(§ 2 Abs 1). Für Lehrerinnen und Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen
gelten nur die §§ 41, 46 und 49 (§ 2 Abs 3); für sie sagen die Funktionen dieses Moduls nichts. Ob jemand darunter fällt, wird
vorausgesetzt und nicht geprüft.

## Geltungsbeginn

Die Funktionen geben die Fassung seit dem 22. 7. 2026 wieder (§ 58a Abs 2). § 44 Abs 1 Z 15 und § 51a sind neu: Die Funktionen mit
Datum geben für frühere Verlangen `none`. Vor dem 22. 7. 2026 berichteten Kommission, Beauftragte und Landesregierung nach § 51 alle
drei Jahre (Kommission und Beauftragte bis 31. März, Landtagsbericht bis 30. Juni) und auch die Jahre der Schriftstücke vor 2027
gibt das Modell nicht an (`none`). Die alte Regelung ist nicht gerechnet. Die Unterbrechung der Fristen im Frühjahr 2020 (COVID-19)
spielt keine Rolle: Alle gerechneten Fristen hängen an Ereignissen ab dem 22. 7. 2026.

## Lesarten und Annahmen

* **Berichtsjahr.** Die Funktionen nehmen als Jahr das Jahr, in dem der Bericht zu erstellen ist (§ 57b spricht so). Welches
  Kalenderjahr ein Bericht über Entgeltgefälle abdeckt, sagt § 51a nicht.
* **Zahl der Bediensteten.** Sie ist eine Eingabe; einen Stichtag der Zählung nennt das Gesetz nicht.
* **Alle drei Jahre.** Vom Erstjahr des § 57b Abs 2 an gerechnet: 2027, 2030, … bzw. 2031, 2034, …
* **Alle vier Jahre.** Vom Erstjahr 2031 an gerechnet: 2031, 2035, …
* **Benachrichtigung nach § 40 Abs 7.** Der Text nennt die Dauer von zwei Wochen, aber keinen Beginn. Der Beginn ist eine Eingabe.
* **Freie Tage.** Ob ein Fristende am freien Tag auf den nächsten Werktag rückt, bleibt zwischen den beiden Lesarten offen.

## Befunde

* **Gemeinden mit 150 bis 249 und mit 100 bis 149 Bediensteten berichten in verschiedenen Jahren zum ersten Mal** (2027 und 2031),
  beide danach alle drei Jahre. Eine Gemeinde mit 120 Bediensteten hat also bis 2031 Zeit (`erstes_jahr_je_groesse` zeigt für 100 bis 149, dass vor 2031 kein Bericht fällig ist).
* **§ 57b Abs 2 nennt Gemeinden ‚mit 150 bis 250 Bediensteten‘ beim dreijährigen Bericht**, obwohl § 51a Abs 1 bei 250 schon die
  jährliche Pflicht anordnet. Für das Ergebnis ist das ohne Folge: Beide Reihen beginnen 2027.
* **Unter 100 Bediensteten ordnet § 51a keinen Bericht an.**

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 40 Abs 7 nennt die Frist von zwei Wochen ohne Beginn; gemeint ist wohl das Einlangen des Antrags wie in Abs 8, gesagt ist es nicht.
* § 51a Abs 1 verlangt vier ‚gleich große‘ Gruppen; bei einer Zahl, die nicht durch vier teilbar ist, geht das nicht genau.

## Rechtsprechung

Siehe den Abschnitt in `StmkLGlBG/Organe.lean`.

## Nicht modelliert

* Der Inhalt der Berichte nach § 51 Abs 1, 2 und § 51a und die Datenerhebung nach § 51 Abs 5 über die Pflicht zur Bekanntgabe hinaus.
* § 40 Abs 11 (Aufnahme in den Bericht, wenn Vorschlägen nicht nachgekommen wird): Der Beginn der acht Wochen und das Vorliegen eines
  Vorschlags sind hier nicht abgebildet.
* § 44 Abs 1 Z 1 bis 5, 7 bis 14 und 16 und Abs 2: Aufgaben und Befugnisse ohne Frist oder Rechtsfolge.
-/

-- Modultabelle: § 40 Abs 7, § 44 Abs 1 Z 6 und 15, §§ 51, 51a und 57b Abs 1 und 2 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `berichtPflicht`, `klarstellungRechtzeitig`, `landtagsBerichtRechtzeitig`, `entgeltAuskunftSchuldet`, `erstes_jahr_je_groesse`

namespace AustrianLawLean.StmkLGlBG.Berichte

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Ab diesem Tag gilt die gerechnete Fassung (LGBl. Nr. 70/2026, § 58a Abs 2). -/
def geltungsbeginn : Datum := Fristen.fassungAb27

/-! ## Einkommensbericht der Gemeinden (§ 51a, § 57b Abs 2) -/

/-- Ob eine Gemeinde in einem Jahr berichten muss. -/
inductive Bericht where
  /-- Fällig bis zu diesem Tag (§ 51a Abs 1: bis zum 7. Juni). -/
  | faellig (bis_ : Datum)
  /-- In diesem Jahr kein Bericht. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 51a Abs 1 mit § 57b Abs 2: ab 250 Bediensteten jährlich ab 2027; 150 bis 249 alle drei Jahre ab 2027; 100 bis 149 alle drei
Jahre ab 2031; unter 100 keiner.
@key 20001756/p51a@LST40036360/abs1
@key 20001756/p57b@LST40036361/abs2 -/
def berichtPflicht (bedienstete jahr : Nat) : Bericht :=
  if jahr < 2027 then .keiner
  else if 250 ≤ bedienstete then .faellig ⟨jahr, 6, 7⟩
  else if 150 ≤ bedienstete then
    if (jahr - 2027) % 3 == 0 then .faellig ⟨jahr, 6, 7⟩ else .keiner
  else if 100 ≤ bedienstete then
    if 2031 ≤ jahr && (jahr - 2031) % 3 == 0 then .faellig ⟨jahr, 6, 7⟩ else .keiner
  else .keiner

example : berichtPflicht 250 2026 = .keiner := by decide
example : berichtPflicht 250 2027 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflicht 250 2028 = .faellig ⟨2028, 6, 7⟩ := by decide
example : berichtPflicht 249 2027 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflicht 249 2028 = .keiner := by decide
example : berichtPflicht 150 2030 = .faellig ⟨2030, 6, 7⟩ := by decide
example : berichtPflicht 149 2027 = .keiner ∧ berichtPflicht 149 2030 = .keiner ∧ berichtPflicht 149 2031 = .faellig ⟨2031, 6, 7⟩ := by
  decide
example : berichtPflicht 100 2034 = .faellig ⟨2034, 6, 7⟩ ∧ berichtPflicht 99 2031 = .keiner := by decide

/-- **Satz (kleine Gemeinden):** Unter 100 Bediensteten ist in keinem Jahr zu berichten. -/
theorem kein_bericht_unter_100 (n jahr : Nat) (h : n < 100) : berichtPflicht n jahr = .keiner := by
  have h1 : ¬ 250 ≤ n := by omega
  have h2 : ¬ 150 ≤ n := by omega
  have h3 : ¬ 100 ≤ n := by omega
  simp [berichtPflicht, h1, h2, h3]

example : berichtPflicht 60 2040 = .keiner := kein_bericht_unter_100 60 2040 (by decide)

/-- **Satz (ab 250):** Ab 250 Bediensteten ist jedes Jahr ab 2027 zu berichten. -/
theorem jedes_jahr_ab_250 (n jahr : Nat) (h : 250 ≤ n) (hj : 2027 ≤ jahr) : berichtPflicht n jahr = .faellig ⟨jahr, 6, 7⟩ := by
  have h1 : ¬ jahr < 2027 := by omega
  simp [berichtPflicht, h1, h]

example : berichtPflicht 700 2039 = .faellig ⟨2039, 6, 7⟩ := jedes_jahr_ab_250 700 2039 (by decide) (by decide)

/-- **Satz (Erstjahr nach Größe):** Zwischen 100 und 149 Bediensteten ist vor 2031 nichts zu berichten. -/
theorem erstes_jahr_je_groesse (n jahr : Nat) (h : 100 ≤ n) (h' : n < 150) (hj : jahr < 2031) : berichtPflicht n jahr = .keiner := by
  have h1 : ¬ 250 ≤ n := by omega
  have h2 : ¬ 150 ≤ n := by omega
  have h3 : ¬ 2031 ≤ jahr := by omega
  simp [berichtPflicht, h1, h2, h, h3]

example : berichtPflicht 120 2030 = .keiner := erstes_jahr_je_groesse 120 2030 (by decide) (by decide) (by decide)

/-- Was am Bericht selbst fehlen kann. -/
inductive BerichtsMangel where
  /-- Die Personalvertretung wurde nicht vorher angehört. -/
  | keineAnhoerung
  /-- Die vier Gruppen fehlen oder sind nicht gleich groß. -/
  | gruppen
  /-- Nicht auf der Website der Gemeinde veröffentlicht. -/
  | nichtVeroeffentlicht
  deriving DecidableEq, Repr

/-- § 51a Abs 1 Schlussteil: alle Bediensteten nach Entgelthöhe in vier gleich große Gruppen. `gruppen` sind die vier Stärken. Summe
gleich der Zahl der Bediensteten; alle gleich: ja. Ist die Zahl nicht durch vier teilbar und unterscheiden sich die Stärken um höchstens
eins: offen. Sonst nein.
@key 20001756/p51a@LST40036360/abs1 -/
def vierGruppen (bedienstete a b c d : Nat) : Wertung :=
  if a + b + c + d ≠ bedienstete then .nein
  else if a = b ∧ b = c ∧ c = d then .ja
  else if bedienstete % 4 ≠ 0 ∧ max a (max b (max c d)) ≤ min a (min b (min c d)) + 1 then .offen
  else .nein

example : vierGruppen 200 50 50 50 50 = .ja := by decide
example : vierGruppen 202 51 51 50 50 = .offen := by decide
example : vierGruppen 200 60 40 50 50 = .nein := by decide
example : vierGruppen 202 52 50 50 50 = .nein := by decide
example : vierGruppen 200 50 50 50 40 = .nein := by decide

/-- § 51a Abs 1: feststehende Mängel eines Berichts.
@key 20001756/p51a@LST40036360/abs1 -/
def berichtsMaengel (angehoert : Bool) (gruppen : Wertung) (veroeffentlicht : Bool) : List BerichtsMangel :=
  (if angehoert then [] else [.keineAnhoerung]) ++
  (if gruppen = .nein then [.gruppen] else []) ++
  (if veroeffentlicht then [] else [.nichtVeroeffentlicht])

example : berichtsMaengel true .ja true = [] ∧ berichtsMaengel true .offen true = [] := by decide
example : berichtsMaengel false .nein false = [.keineAnhoerung, .gruppen, .nichtVeroeffentlicht] := by decide

/-- § 51a Abs 2: Ein Verlangen der oder des Beauftragten nach Klarstellungen ist binnen vier Wochen zu beantworten. `ja` bis zum
rechnerischen Ende, `nein` nach dem auf einen Werktag verschobenen, dazwischen `offen`.
@key 20001756/p51a@LST40036360/abs2 -/
def klarstellungRechtzeitig (verlangen antwort : Datum) : Option Wertung :=
  if Datum.lt verlangen geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 28) antwort)

example : klarstellungRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 7, 12⟩ = some .ja := by decide +kernel
example : klarstellungRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 7, 13⟩ = some .nein := by decide +kernel
example : klarstellungRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 7, 12⟩ = some .offen := by decide +kernel
example : klarstellungRechtzeitig ⟨2026, 7, 21⟩ ⟨2026, 8, 1⟩ = none := by decide +kernel

/-! ## Berichte der Kommission und der Beauftragten (§ 51, § 57b Abs 1) -/

/-- Die drei Schriftstücke der oder des Beauftragten nach § 51 Abs 2. -/
inductive Schriftstueck where
  /-- Z 1: Arbeitsprogramm für die Funktionsdauer. -/
  | arbeitsprogramm
  /-- Z 2: Tätigkeitsbericht für jedes Kalenderjahr. -/
  | taetigkeitsbericht
  /-- Z 3: alle vier Jahre ein Bericht mit Empfehlungen. -/
  | empfehlungsbericht
  deriving DecidableEq, Repr

/-- § 57b Abs 1: das Jahr, in dem das Schriftstück erstmals zu erstellen ist.
@key 20001756/p57b@LST40036361/abs1 -/
def erstmalig : Schriftstueck → Nat
  | .arbeitsprogramm => 2027
  | .taetigkeitsbericht => 2028
  | .empfehlungsbericht => 2031

/-- Ob das Schriftstück im Jahr `jahr` zu erstellen ist. Das Arbeitsprogramm richtet sich nach der Funktionsdauer; nach dem Erstjahr
gibt die Funktion dafür `none`, ebenso für jedes Jahr vor 2027 (alte Regelung).
@key 20001756/p51@LST40036356/abs2 -/
def imJahrZuErstellen (s : Schriftstueck) (j : Nat) : Option Bool :=
  if j < 2027 then none
  else match s with
    | .arbeitsprogramm => if j = 2027 then some true else none
    | .taetigkeitsbericht => some (decide (2028 ≤ j))
    | .empfehlungsbericht => some (decide (2031 ≤ j) && (j - 2031) % 4 == 0)

example : erstmalig .arbeitsprogramm = 2027 ∧ erstmalig .taetigkeitsbericht = 2028 ∧ erstmalig .empfehlungsbericht = 2031 := by decide
example : imJahrZuErstellen .taetigkeitsbericht 2027 = some false ∧ imJahrZuErstellen .taetigkeitsbericht 2028 = some true := by decide
example : imJahrZuErstellen .empfehlungsbericht 2030 = some false ∧ imJahrZuErstellen .empfehlungsbericht 2031 = some true ∧
    imJahrZuErstellen .empfehlungsbericht 2034 = some false ∧ imJahrZuErstellen .empfehlungsbericht 2035 = some true := by decide
example : imJahrZuErstellen .arbeitsprogramm 2027 = some true ∧ imJahrZuErstellen .arbeitsprogramm 2029 = none ∧
    imJahrZuErstellen .taetigkeitsbericht 2026 = none := by decide

/-- § 51 Abs 2 Schlusssatz: Tätigkeitsbericht und Empfehlungsbericht sind im Internet zu veröffentlichen.
@key 20001756/p51@LST40036356/abs2 -/
def zuVeroeffentlichen : Schriftstueck → Bool
  | .arbeitsprogramm => false
  | _ => true

example : zuVeroeffentlichen .taetigkeitsbericht = true ∧ zuVeroeffentlichen .empfehlungsbericht = true ∧
    zuVeroeffentlichen .arbeitsprogramm = false := by decide

/-- § 51 Abs 3 und 4: Die Landesregierung berichtet dem Landtag, die oder der Grazer Beauftragte dem Stadtsenat bis zum 30. Juni des
Folgejahres über die Empfehlungen. `berichtsjahr` ist das Jahr des Empfehlungsberichts; für andere Jahre `none`.
@key 20001756/p51@LST40036356/abs3
@key 20001756/p51@LST40036356/abs4 -/
def landtagsBerichtRechtzeitig (berichtsjahr : Nat) (vorlage : Datum) : Option Wertung :=
  if imJahrZuErstellen .empfehlungsbericht berichtsjahr ≠ some true then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 6, 30⟩ vorlage)

example : landtagsBerichtRechtzeitig 2031 ⟨2032, 6, 30⟩ = some .ja := by decide +kernel
example : landtagsBerichtRechtzeitig 2031 ⟨2032, 7, 1⟩ = some .nein := by decide +kernel
example : landtagsBerichtRechtzeitig 2035 ⟨2036, 7, 1⟩ = some .nein := by decide +kernel
example : landtagsBerichtRechtzeitig 2030 ⟨2031, 6, 1⟩ = none := by decide +kernel
example : landtagsBerichtRechtzeitig 2032 ⟨2033, 6, 1⟩ = none := by decide +kernel

/-- § 51 Abs 1: Sind die beiden Pflichten zum Jahresbericht der Kommission (anonymisiert, veröffentlicht) erfüllt? Eine Rechtsfolge
der Verletzung nennt der Text nicht.
@key 20001756/p51@LST40036356/abs1 -/
def kommissionsberichtZulaessig (anonymisiert veroeffentlicht : Bool) : Bool := anonymisiert && veroeffentlicht

example : kommissionsberichtZulaessig true true = true ∧ kommissionsberichtZulaessig false true = false ∧
    kommissionsberichtZulaessig true false = false := by decide

/-- § 51 Abs 5 Satz 2: Der Dienstgeber hat die für die Berichte nach Abs 2 Z 2 und 3 notwendigen Daten bekanntzugeben. Für das
Arbeitsprogramm (Z 1) sagt der Satz nichts (`none`).
@key 20001756/p51@LST40036356/abs5/satz2 -/
def datenBekanntzugeben (s : Schriftstueck) (notwendig : Wertung) : Option Wertung :=
  if s = .arbeitsprogramm then none else some notwendig

example : datenBekanntzugeben .taetigkeitsbericht .ja = some .ja ∧ datenBekanntzugeben .arbeitsprogramm .ja = none ∧
    datenBekanntzugeben .empfehlungsbericht .offen = some .offen := by decide

/-! ## Benachrichtigung (§ 40 Abs 7) -/

/-- § 40 Abs 7: Die oder der Vorsitzende benachrichtigt binnen zwei Wochen die antragstellende Person und die Vertretung der
Dienstgeberseite; bei Ablehnung sind die Gründe bekannt zu geben. Die Antwort nennt, was fehlt. -/
inductive Benachrichtigungsmangel where
  /-- Die antragstellende Person wurde nicht benachrichtigt (Z 1). -/
  | antragsteller
  /-- Die Vertretung der Dienstgeberseite wurde nicht benachrichtigt (Z 2). -/
  | dienstgeber
  /-- Die Ablehnung nennt keine Gründe (Schlussteil). -/
  | gruende
  deriving DecidableEq, Repr

/-- @key 20001756/p40@LST40036351/abs7 -/
def benachrichtigungsMaengel (anAntragsteller anDienstgeber gutachtenWirdErstellt gruendeGenannt : Bool) :
    List Benachrichtigungsmangel :=
  (if anAntragsteller then [] else [.antragsteller]) ++
  (if anDienstgeber then [] else [.dienstgeber]) ++
  (if gutachtenWirdErstellt || gruendeGenannt then [] else [.gruende])

example : benachrichtigungsMaengel true true true false = [] := by decide
example : benachrichtigungsMaengel true true false false = [.gruende] := by decide
example : benachrichtigungsMaengel false false false true = [.antragsteller, .dienstgeber] := by decide

/-- § 40 Abs 7: binnen zwei Wochen ab dem vom Gesetz nicht genannten Beginn (Eingabe). § 42 Abs 4 erklärt § 33 AVG für das Verfahren
vor der Kommission für sinngemäß anwendbar; ob das diese Frist erfasst, ist hier nicht entschieden, an einem freien Tag bleibt es offen.
@key 20001756/p40@LST40036351/abs7 -/
def benachrichtigungRechtzeitig (beginn tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (beginn.plusTage 14) tag

example : benachrichtigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja := by decide +kernel
example : benachrichtigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel
example : benachrichtigungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .offen := by decide +kernel

/-! ## Entgeltauskunft und Disziplinaranzeige (§ 44 Abs 1) -/

/-- Was eine Bedienstete oder ein Bediensteter nach § 44 Abs 1 Z 15 verlangen kann. -/
inductive Auskunft where
  /-- Höhe des eigenen Entgelts. -/
  | eigenesEntgelt
  /-- Durchschnittliche Höhe in der eigenen Gruppe, nach Geschlecht aufgeschlüsselt. -/
  | gruppenDurchschnitt
  deriving DecidableEq, Repr

/-- § 44 Abs 1 Z 15: Geschuldet ist, was verlangt wird und was der Dienstgeber nicht bereits auf andere Weise zur Verfügung gestellt
hat.
@key 20001756/p44@LST40036354/abs1/z15 -/
def entgeltAuskunftSchuldet (verlangt : Bool) (eigenesVomDienstgeber durchschnittVomDienstgeber : Bool) : List Auskunft :=
  if !verlangt then []
  else (if eigenesVomDienstgeber then [] else [.eigenesEntgelt]) ++ (if durchschnittVomDienstgeber then [] else [.gruppenDurchschnitt])

example : entgeltAuskunftSchuldet true false false = [.eigenesEntgelt, .gruppenDurchschnitt] := by decide
example : entgeltAuskunftSchuldet true true false = [.gruppenDurchschnitt] := by decide
example : entgeltAuskunftSchuldet true true true = [] := by decide
example : entgeltAuskunftSchuldet false false false = [] := by decide

/-- § 44 Abs 1 Z 15: innerhalb von zwei Monaten schriftlich.
@key 20001756/p44@LST40036354/abs1/z15 -/
def entgeltAuskunftRechtzeitig (verlangen erteilt : Datum) : Option Wertung :=
  if Datum.lt verlangen geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (verlangen.plusMonate 2) erteilt)

example : entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ = some .ja := by decide +kernel
example : entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ = some .nein := by decide +kernel
example : entgeltAuskunftRechtzeitig ⟨2027, 1, 30⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel
example : entgeltAuskunftRechtzeitig ⟨2026, 7, 21⟩ ⟨2026, 8, 1⟩ = none := by decide +kernel

/-- § 44 Abs 1 Z 6: Bei begründetem Verdacht einer Diskriminierung durch eine Beamtin oder einen Beamten ist mit schriftlicher
Zustimmung der betroffenen Person unverzüglich Disziplinaranzeige zu erstatten.
@key 20001756/p44@LST40036354/abs1/z6 -/
def anzeigePflicht (verdachtBegruendet : Wertung) (beamter schriftlicheZustimmung : Bool) : Wertung :=
  verdachtBegruendet.und (Wertung.ofBool (beamter && schriftlicheZustimmung))

example : anzeigePflicht .ja true true = .ja := by decide
example : anzeigePflicht .ja true false = .nein := by decide
example : anzeigePflicht .ja false true = .nein := by decide
example : anzeigePflicht .offen true true = .offen := by decide
example : anzeigePflicht .nein true true = .nein := by decide

/-!
@nicht-modelliert 20001756/p51/abs5/satz3: Fundstellenvermerk.
@nicht-modelliert 20001756/p40@LST40036351/abs11: Aufnahme in den Bericht; Beginn der acht Wochen und Vorliegen eines Vorschlags nicht abgebildet.
@nicht-modelliert 20001756/p51@LST40036356/abs5/satz1: laufende Erhebung der Daten, ohne Frist.
@nicht-modelliert 20001756/p44@LST40036354/abs1: die übrigen Ziffern sind Aufgaben und Befugnisse, nicht gerechnet; darunter die Pflicht der Z 11, mindestens einmal im Jahr Besprechungen mit den Kontaktpersonen abzuhalten.
@nicht-modelliert 20001756/p44@LST40036354/abs2: Vernehmung als Zeuge, Verfahren.
-/

end AustrianLawLean.StmkLGlBG.Berichte
