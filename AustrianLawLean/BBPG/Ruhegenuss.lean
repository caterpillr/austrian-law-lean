import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung

/-!
# Bundesbahn-Pensionsgesetz (BB-PG): Ruhegenuss-Kern (§ 3a Abs 1, § 5 Abs 2, 3 und 5, § 6 Abs 2, § 8 Abs 1 und 2)

Gesetzesnummer 20001457 (BGBl. I Nr. 86/2001, zuletzt geändert durch BGBl. I Nr. 25/2025), Fassung vom 26. Dezember 2026,
RIS, CC BY 4.0. Dokumentnummern (NOR): § 3a NOR40020885 (ab 2003-01-01), § 5 NOR40185830 (ab 2016-07-31),
§ 6 NOR40020565 (ab 2000-10-01), § 8 NOR40043229 (ab 2004-01-01).

Zitate (Wortlaut der Norm; die Anmerkungen des RIS sind nicht mitzitiert):
* **§ 3a Abs 1 BB-PG:** „Dem Beamten gebührt ein monatlicher Ruhegenuss, wenn seine ruhegenussfähige Gesamtdienstzeit mindestens zehn Jahre beträgt.“
* **§ 5 Abs 2 BB-PG:** „Für jeden vollen Monat, der zwischen dem Tag der Wirksamkeit der Versetzung in den Ruhestand und dem Tag liegt, […] ist der Ruhebezug (mit Ausnahme der Kinderzulage) um 0,35% zu vermindern. Die Kürzung darf insgesamt 15% nicht überschreiten. Bei Ruhestandsversetzungen nach § 2 Abs. 1 Z 4 oder § 2 Abs. 2 Z 6 findet keine Verminderung des Ruhebezuges statt.“
* **§ 5 Abs 3 BB-PG:** „Bei einer Ruhestandsversetzung nach § 2a beträgt das Ausmaß der Kürzung abweichend von Abs. 2 0,15% pro Monat, bei einer Ruhestandsversetzung nach § 2b 0,525% pro Monat.“
* **§ 5 Abs 5 BB-PG:** „Abs. 2 ist nur auf Beamte anzuwenden, die nach dem 31. Dezember 1954 geboren sind.“
* **§ 6 Abs 2 BB-PG:** „Die ruhegenussfähige Gesamtdienstzeit ist in vollen Jahren auszudrücken. Hiebei werden Bruchteile eines Jahres, wenn sie mindestens sechs Monate betragen, als ein volles Jahr gerechnet, andernfalls bleiben sie unberücksichtigt.“
* **§ 8 Abs 1 BB-PG:** „Der Ruhegenuss beträgt für die ersten zehn Dienstjahre 40% und für jedes weitere ruhegenussfähige Dienstjahr 1,229% und für jeden weiteren Dienstmonat 0,1024% der Ruhegenussberechnungsgrundlage. Das sich daraus ergebende Prozentausmaß ist auf zwei Kommastellen zu runden.“
* **§ 8 Abs 2 BB-PG:** „Das Höchstausmaß des Ruhegenusses beträgt 83% der Ruhegenussberechnungsgrundlage.“

Die Fassung vor 2004 (§ 8: 40 vH, dann je Jahr 1,7 vH bis zum 34. Jahr) und die Fassung von § 5 vor dem 31. Juli 2016
(ohne die Ausnahme des § 2 Abs 2 Z 6) sind nicht modelliert: Jede Funktion gibt für Versetzungen davor `nichtGeregelt`.

Mit Zahlen in Tausendstel Prozent: 1 % ist 1000 (40 % sind 40000); 0,35 % sind 350; 15 % sind 15000.
Der Ruhegenuss, die Berechnungsgrundlage in Euro und die Kürzung in Euro sind nicht modelliert.

## Geltungsbeginn

Die Fassungen der hier zitierten Bestimmungen (RIS, Stand 26. Dezember 2026): § 3a seit 1. Januar 2003, § 6 seit 1. Oktober 2000,
§ 8 seit 1. Januar 2004, § 5 seit 31. Juli 2016 (die Fassung von 2012 hatte noch keine Ausnahme nach § 2 Abs 2 Z 6). Das Modul
rechnet nur Versetzungen ab 31. Juli 2016 (`fassungAb`); davor sagt jede Funktion `nichtGeregelt`. Die Übergangs- und
Schlussbestimmungen des Gesetzes (§§ 53a bis 72, Art 79 für andere Gesetze) sind gelesen; welcher Fall vorliegt, ist eine
Eingabe (`Lage`), nie aus dem Datum geraten.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS: Verwaltungsgerichtshof, Rechtssätze und Entscheidungstexte mit ‚Bundesbahn-Pensionsgesetz‘
und mit ‚Bundesbahn-Pensionsgesetz § 8‘ (je 0 Treffer); Verfassungsgerichtshof, Entscheidungstexte (0 Treffer); Oberster
Gerichtshof, Entscheidungstexte (0 Treffer, das RIS warnt, dass dort neuere Entscheidungen die Norm nicht tragen). Keine
Rechtsprechung gefunden. Die Materialien (Regierungsvorlagen zu den Fassungen von 2012 und 2016) sind nicht gelesen.

## Befunde

* **Gleiche Dienstzeit, gleiches Ergebnis über die Rundung der Jahre.** Eine Gesamtdienstzeit von 9 Jahren und 6 Monaten
  zählt nach § 6 Abs 2 als zehn Jahre und begründet den Anspruch (`anspruch_grenze`, `ruhegenuss_neun_jahre_sechs_monate`);
  bei 9 Jahren und 5 Monaten gibt es keinen Ruhegenuss (`ruhegenuss_neun_jahre_fuenf_monate`).
* **Höchstsatz ab 45 Jahren** (`hoechstsatz_ab_45`): Der Rechenweg der 1,229 % je Jahr erreicht die 83 % genau nach 35
  Jahren über den zehn ersten (`prozent_45_jahre`); 44 Jahre bleiben bei 81,79 %.
* **Die Kürzung wird am Monat abgeschnitten, nicht nach Jahren.** Bei 42 Monaten sind es 14,70 %, ab 43 Monaten die
  Höchstgrenze von 15 % (`kuerzung_grenze_allgemein`). Die Grenze gilt für Abs 2 ausdrücklich; für § 2a und § 2b
  (Abs 3) sagt der Text nur die Rate und nicht, ob der Deckel mitgilt. Darum gibt das Modell oberhalb von 15 % dort
  `offen` aus (`kuerzung_schwer_grenze`, `kuerzung_vorzeitig_grenze`).
* **Die Kürzung trifft nur Beamte, die nach dem 31. Dezember 1954 geboren sind** (§ 5 Abs 5). Für jüngere Geburtsjahre
  gilt sie nicht (`kuerzung_geburt_grenze`); die Vorschrift gilt nur für Abs 2, nicht für Abs 3.
* **Übergangsfälle verändern die Grundformel.** Wer vor dem 1. Jänner 2004 Zeiten erworben hat, rechnet sie nach § 64 Abs 1
  mit 1,7 % ab dem 11. und 2,2 % im 35. Dienstjahr; wer am 31. Dezember 2002 schon einen Anspruch hatte, bleibt nach § 53a
  beim alten Recht; § 53b bis 53d rechnen einen Vergleichsruhegenuss; § 66 begrenzt Jahrgänge 1955 bis 1975 im Dienststand am
  31. Dezember 2004 auf das Ausmaß der bis dahin erworbenen Zeit; § 72 ersetzt für Jahrgänge ab 1976 den Ruhebezug durch
  eine Kontoerstgutschrift. Das Modell rechnet diese Fälle nicht: Mit `Lage.uebergangsfall` gibt jede Funktion `nichtGeregelt`
  (`uebergang_nicht_modelliert`).
* **Versetzung nach § 2 Abs 1 Z 2 (dauernde Unfähigkeit)** kommt in § 5 Abs 2 und 3 nicht vor: Das Modell sagt dort
  ‚nicht geregelt‘ und nicht ‚keine Kürzung‘ (`kuerzung_gesundheit`).

## Lesarten

* **Monatssatz des § 8 Abs 1 nicht gerechnet.** Der Text gibt auch 0,1024 % für jeden weiteren Dienstmonat. § 6 Abs 2
  sagt aber, die Gesamtdienstzeit sei in vollen Jahren auszudrücken, Bruchteile unter sechs Monaten bleiben unberücksichtigt.
  Ob der Monatssatz daneben wirkt, ist offen; das Modell rechnet nur die Jahre. Das Ergebnis ist darum höchstens so hoch,
  wie es die Jahre allein tragen; elf Monate über einem vollen Jahr würden nach der anderen Lesart bis zu 1,1264 Punkte
  mehr bringen.
* **Rundung.** Das Ergebnis wird kaufmännisch (halb aufwärts) auf zwei Kommastellen gerundet (`runde`). Der Text sagt nur
  „zu runden“.
* **Deckel für § 2a und § 2b.** Siehe Befunde.

## Nicht modelliert

* § 2 (Versetzung in den Ruhestand, Alters- und Wartefristen, Antragsrecht): nur die Art der Versetzung als Eingabe.
* § 3 und § 3a Abs 2 bis 4 (Anwartschaft, Ruhebezug, Dienstunfähigkeit durch Krankheit oder Unfall: fünf bis zehn Jahre
  gelten als zehn; § 3a Abs 4 ohne Mindestdauer).
* § 4 (Ruhegenussberechnungsgrundlage aus den Beitragsmonaten) und § 5 Abs 1 (83 % als Bemessungsgrundlage in Euro).
* § 5 Abs 4 (Erhöhung bei Dienst nach dem 65. Lebensjahr, bis 12,6 %).
* § 6 Abs 1 und § 7 (Zusammensetzung der Gesamtdienstzeit, Beamtendienstzeit ab 1. Mai 1945).
* § 9 bis § 14e (Zurechnung bei Erwerbsunfähigkeit, Vordienstzeiten, Hinterbliebenen-Ruhegenuss).
* Der Monatssatz des § 8 Abs 1 (Lesart, siehe oben) und die Kinderzulage.
* Die Übergangsfälle der §§ 53a bis 53d, 54, 64, 66 und 72 (nur als Eingabe `uebergangsfall`); § 54a (Tabelle der
  Lebensmonate und Gesamtdienstzeiten für Jahrgänge 1946 bis 1955) nur als Eingabe in Monaten.
* Die Witwen-, Waisen- und Hinterbliebenenversorgung (§§ 13 bis 22) und die Sonderzahlung (§ 26).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BBPG.Ruhegenuss

open AustrianLawLean.Grundlagen

/-- Fassung, ab der dieses Modul den Wortlaut von § 3a, § 5, § 6 und § 8 trägt (§ 5 Abs 2 mit der Ausnahme des
§ 2 Abs 2 Z 6 seit 31. Juli 2016). Für frühere Versetzungen geben alle Funktionen `nichtGeregelt`. -/
def fassungAb : Datum := { jahr := 2016, monat := 7, tag := 31 }

/-- Ergebnis des Ruhegenusses. `prozent p`: Ruhegenuss in Tausendstel Prozent der Ruhegenussberechnungsgrundlage
(40 % sind 40000), nach § 8 Abs 1 und 2 auf zwei Kommastellen gerundet. -/
inductive Ruhegenuss where
  /-- § 3a Abs 1: unter zehn Jahren kein Anspruch. -/
  | keinAnspruch
  /-- Versetzung vor `fassungAb` oder kein gültiges Datum: das Modell sagt dazu nichts. -/
  | nichtGeregelt
  /-- § 8 Abs 1 und 2. -/
  | prozent (p : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis der Kürzung des Ruhebezugs (ohne Kinderzulage) in Tausendstel Prozent. -/
inductive Kuerzung where
  /-- Keine Verminderung: Versetzung nach § 2 Abs 1 Z 4 oder § 2 Abs 2 Z 6 (§ 5 Abs 2 letzter Satz). -/
  | keine
  /-- Beamter nach dem 31. Dezember 1954 nicht geboren: § 5 Abs 5 erfasst ihn nicht. -/
  | nichtAnwendbar
  /-- Der Text sagt zu diesem Fall nichts (§ 2 Abs 1 Z 2 in § 5 Abs 2 und 3 nicht genannt). -/
  | nichtGeregelt
  /-- Kürzung in Tausendstel Prozent. -/
  | prozent (p : Nat)
  /-- Über 15 %: Ob der Deckel des § 5 Abs 2 auch für § 2a und § 2b gilt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art der Ruhestandsversetzung, soweit § 5 sie unterscheidet. -/
inductive VersetzungsArt where
  /-- § 2 Abs 1 Z 1 oder 3 in Verbindung mit § 54a (§ 5 Abs 2). -/
  | allgemein
  /-- § 2a (Schwerarbeit): 0,15 % je Monat (§ 5 Abs 3). -/
  | schwerarbeit
  /-- § 2b (vorzeitig auf Antrag ab 63): 0,525 % je Monat (§ 5 Abs 3). -/
  | vorzeitig
  /-- § 2 Abs 1 Z 4 oder § 2 Abs 2 Z 6: keine Verminderung (§ 5 Abs 2 letzter Satz). -/
  | ausgenommen
  /-- § 2 Abs 1 Z 2 (dauernde Unfähigkeit): in § 5 nicht geregelt. -/
  | gesundheit
  deriving DecidableEq, Repr

/-- Ob einer der Übergangsfälle des Gesetzes zutrifft (§§ 53a bis 53d, 54, 64, 66, 72). Eingabe, kein Datum-Schluss.
`ohneUebergang`: keine Zeiten vor 2004, kein Übergangsfall. `uebergangsfall`: das Modell rechnet nicht. -/
inductive Lage where
  | ohneUebergang
  | uebergangsfall
  deriving DecidableEq, Repr

/-- `true` bei einem Übergangsfall (dann rechnet das Modell nicht). -/
def Lage.offenerFall : Lage → Bool
  | .ohneUebergang => false
  | .uebergangsfall => true

/-- § 6 Abs 2: Gesamtdienstzeit in vollen Jahren; Bruchteile ab sechs Monaten zählen als volles Jahr, darunter
bleiben sie unberücksichtigt. Eingabe ist die Gesamtdienstzeit in Monaten. @key p6/abs2 -/
def volleJahre (monate : Nat) : Nat := (monate + 6) / 12

/-- § 3a Abs 1: Anspruch auf monatlichen Ruhegenuss, wenn die Gesamtdienstzeit nach § 6 Abs 2 mindestens zehn Jahre
beträgt. @key p3a/abs1 -/
def hatAnspruch (monate : Nat) : Bool := decide (10 ≤ volleJahre monate)

/-- § 8 Abs 1 und 2, nur die Jahre (Lesart: der Monatssatz wirkt nicht zusätzlich, siehe Dateikopf). Unter zehn Jahren
`none`; sonst 40 % für die ersten zehn Jahre, 1,229 % für jedes weitere Jahr (je 1229 Tausendstel), höchstens 83 %
(`min` mit 83000), kaufmännisch auf zwei Kommastellen gerundet (Grundlagen.rundeKaufmaennisch mit Einheit 10).
@key p8/abs1 @key p8/abs2 -/
def prozentJahre (jahre : Nat) : Option Nat :=
  if jahre < 10 then none
  else some (rundeKaufmaennisch (min (40000 + 1229 * (jahre - 10)) 83000) 1 10)

/-- Ruhegenuss bei Versetzung am Tag `stichtag` mit `monate` Monaten ruhegenussfähiger Gesamtdienstzeit. Vor `fassungAb`,
bei einem ungültigen Datum oder bei einem Übergangsfall `nichtGeregelt`; sonst zuerst der Anspruch (§ 3a Abs 1), dann das Ausmaß (§ 8). -/
def ruhegenuss (stichtag : Datum) (lage : Lage) (monate : Nat) : Ruhegenuss :=
  if !stichtag.gueltig || stichtag.lt fassungAb || lage.offenerFall then .nichtGeregelt
  else if !hatAnspruch monate then .keinAnspruch
  else match prozentJahre (volleJahre monate) with
    | some p => .prozent p
    | none => .keinAnspruch

/-- Geburt nach dem 31. Dezember 1954 (§ 5 Abs 5, Wortlaut „nach dem 31. Dezember 1954 geboren“). -/
def nachStichtagGeboren (geburt : Datum) : Bool :=
  Datum.lt { jahr := 1954, monat := 12, tag := 31 } geburt

/-- Kürzung nach § 5 Abs 2 (allgemein: 0,35 % je vollem Monat, höchstens 15 %, nur für nach dem 31. Dezember 1954
Geborene), § 5 Abs 3 (§ 2a: 0,15 % je Monat, § 2b: 0,525 % je Monat). `monate` sind die vollen Monate zwischen der
Wirksamkeit der Versetzung und dem frühesten Zeitpunkt nach § 2 und § 54a; diese Zahl ist Eingabe, nicht berechnet. -/
def kuerzung (stichtag : Datum) (lage : Lage) (geburt : Datum) (art : VersetzungsArt) (monate : Nat) : Kuerzung :=
  if !stichtag.gueltig || stichtag.lt fassungAb || lage.offenerFall then .nichtGeregelt
  else match art with
    | .ausgenommen => .keine
    | .gesundheit => .nichtGeregelt
    | .allgemein =>
        if !nachStichtagGeboren geburt then .nichtAnwendbar
        else .prozent (min (350 * monate) 15000)
    | .schwerarbeit =>
        if 150 * monate ≤ 15000 then .prozent (150 * monate) else .offen
    | .vorzeitig =>
        if 525 * monate ≤ 15000 then .prozent (525 * monate) else .offen

/-! ## Sätze -/

/-- § 6 Abs 2: ab sechs Monaten ein volles Jahr, darunter keines. -/
theorem volleJahre_grenze :
    volleJahre 5 = 0 ∧ volleJahre 6 = 1 ∧ volleJahre 17 = 1 ∧ volleJahre 18 = 2 := by
  decide

/-- § 8 Abs 1: unter zehn Jahren gibt es keinen Prozentsatz (`none`), weil § 3a Abs 1 den Anspruch erst ab zehn Jahren gibt. -/
theorem prozent_unter_zehn : prozentJahre 9 = none := by
  decide

/-- § 3a Abs 1 mit § 6 Abs 2: 9 Jahre und 5 Monate reichen nicht, 9 Jahre und 6 Monate (als 10 Jahre) reichen. -/
theorem anspruch_grenze : hatAnspruch 113 = false ∧ hatAnspruch 114 = true := by
  decide

/-- § 8 Abs 1: die ersten zehn Jahre ergeben 40 %, elf Jahre 41,23 % (41229 gerundet). -/
theorem prozent_10_und_11_jahre : prozentJahre 10 = some 40000 ∧ prozentJahre 11 = some 41230 := by
  decide

/-- § 8 Abs 1 und 2: 44 Jahre ergeben 81,79 %, 45 Jahre erreichen den Höchstsatz von 83 %. -/
theorem prozent_44_und_45_jahre : prozentJahre 44 = some 81790 ∧ prozentJahre 45 = some 83000 := by
  decide

/-- § 8 Abs 2 allgemein: von 45 Jahren an ist der Höchstsatz erreicht (1,229 % je Jahr überschreiten 83 % nach 35 Jahren
über den ersten zehn). -/
theorem hoechstsatz_ab_45 (j : Nat) (h : 45 ≤ j) : prozentJahre j = some 83000 := by
  have hj : ¬ j < 10 := by omega
  have h1 : 83000 ≤ 40000 + 1229 * (j - 10) := by omega
  have h2 : min (40000 + 1229 * (j - 10)) 83000 = 83000 := Nat.min_eq_right h1
  unfold prozentJahre
  simp only [hj, h2, ↓reduceIte]
  all_goals rfl

/-- § 8 Abs 1: der Prozentsatz steigt mit jedem Jahr; 1,229 Prozentpunkte je Jahr über den ersten zehn. Hier als
Gleichung für das Beispiel 30 Jahre: 40 % + 20 × 1,229 % = 64,58 %. -/
theorem beispiel_30_jahre : prozentJahre 30 = some 64580 := by
  decide

/-- Beispiel für § 3a Abs 1 und § 8 bei 9 Jahren und 6 Monaten (Gesamtdienstzeit 114 Monate): Anspruch mit 40 %. -/
theorem ruhegenuss_neun_jahre_sechs_monate : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 114 = .prozent 40000 := by
  decide

/-- Beispiel: 9 Jahre und 5 Monate (113 Monate) ergeben keinen Anspruch. -/
theorem ruhegenuss_neun_jahre_fuenf_monate : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 113 = .keinAnspruch := by
  decide

/-- Beispiel für das Ausmaß: 30 Jahre (360 Monate) ergeben 64,58 %, bei Versetzung nach der Fassung von 2016. -/
theorem ruhegenuss_30_jahre : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 360 = .prozent 64580 := by
  decide

/-- Übergangsfall: das Modell rechnet ihn nicht, also `nichtGeregelt` und nicht ein Ausmaß. -/
theorem uebergang_nicht_modelliert :
    ruhegenuss ⟨2026, 9, 1⟩ .uebergangsfall 360 = .nichtGeregelt ∧
      kuerzung ⟨2026, 9, 1⟩ .uebergangsfall ⟨1960, 5, 5⟩ .allgemein 42 = .nichtGeregelt := by
  decide

/-- Vor der Fassung vom 31. Juli 2016 sagt das Modell nichts, auch bei 30 Jahren (letzter Tag vor der Fassung). -/
theorem ruhegenuss_vor_fassung : ruhegenuss ⟨2016, 7, 30⟩ .ohneUebergang 360 = .nichtGeregelt := by
  decide

/-- Grenze des Anspruchs am Tag der Fassung: am 31. Juli 2016 gilt die Fassung, am 30. Juli nicht. -/
theorem ruhegenuss_fassung_grenze :
    ruhegenuss ⟨2016, 7, 31⟩ .ohneUebergang 360 = .prozent 64580 ∧ ruhegenuss ⟨2016, 7, 30⟩ .ohneUebergang 360 = .nichtGeregelt := by
  decide

/-- § 5 Abs 2 allgemein: 42 Monate ergeben 14,70 %, 43 Monate erreichen den Deckel von 15 %. -/
theorem kuerzung_grenze_allgemein :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .allgemein 42 = .prozent 14700 ∧
      kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .allgemein 43 = .prozent 15000 := by
  decide

/-- § 5 Abs 5: Geburt am 31. Dezember 1954 fällt nicht unter Abs 2, am 1. Januar 1955 schon. -/
theorem kuerzung_geburt_grenze :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1954, 12, 31⟩ .allgemein 10 = .nichtAnwendbar ∧
      kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1955, 1, 1⟩ .allgemein 10 = .prozent 3500 := by
  decide

/-- § 5 Abs 3 § 2a: 100 Monate ergeben 15 %, 101 Monate sind offen (ob der Deckel gilt). -/
theorem kuerzung_schwer_grenze :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .schwerarbeit 100 = .prozent 15000 ∧
      kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .schwerarbeit 101 = .offen := by
  decide

/-- § 5 Abs 3 § 2b: 28 Monate ergeben 14,70 %, 29 Monate sind offen (ob der Deckel gilt). -/
theorem kuerzung_vorzeitig_grenze :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .vorzeitig 28 = .prozent 14700 ∧
      kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .vorzeitig 29 = .offen := by
  decide

/-- § 5 Abs 2 letzter Satz: bei § 2 Abs 1 Z 4 oder § 2 Abs 2 Z 6 keine Verminderung, auch nach vielen Monaten. -/
theorem kuerzung_ausgenommen : kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .ausgenommen 60 = .keine := by
  decide

/-- § 5 Abs 2 und 3 nennen § 2 Abs 1 Z 2 nicht: das Modell sagt ‚nicht geregelt‘ und nicht ‚keine Kürzung‘. -/
theorem kuerzung_gesundheit_nicht_geregelt :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .gesundheit 40 = .nichtGeregelt := by
  decide

/-- § 5 Abs 2 allgemein: die Kürzung ist nie höher als 15 %, auch nicht nach beliebig vielen Monaten. -/
theorem kuerzung_allgemein_deckel (v g : Datum) (l : Lage) (m p : Nat)
    (h : kuerzung v l g .allgemein m = .prozent p) : p ≤ 15000 := by
  unfold kuerzung at h
  cases hv : (!v.gueltig || v.lt fassungAb || l.offenerFall)
  · cases hg : nachStichtagGeboren g <;> simp [hv, hg] at h <;> omega
  · simp [hv] at h

end AustrianLawLean.BBPG.Ruhegenuss
