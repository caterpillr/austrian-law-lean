import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Ansprüche bei Dienstverhinderung (§ 113)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
25. Dezember 2026. **§ 113 Gem-VBG (LSB40026969, in Kraft seit 1. Jänner 2023):**

Abs 1: „Sind Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder frühestens 14 Tage nach Dienstantritt durch
Krankheit an der Dienstleistung verhindert, ohne dass sie die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit
herbeigeführt haben, behalten sie den Anspruch auf Monatsentgelt und Kinderzulage innerhalb folgender Zeiträume:“ bis zu fünf
Jahren 42 Kalendertage, bei einem Arbeitsunfall oder einer Berufskrankheit 56; fünf bis zehn Jahre 91; „ab einschließlich zehn
Jahre“ 182 Kalendertage.

Abs 2: Bei einer Schädigung mit Rente nach dem Kriegsopferversorgungsgesetz oder dem Opferfürsorgegesetz wird die Verhinderung
bei mindestens 50 % Minderung der Erwerbsfähigkeit „nur zu zwei Dritteln“, bei mindestens 70 % nur „zur Hälfte“ auf die
Zeiträume angerechnet.

Abs 3: Danach ein Zuschuss für die gleichen Zeiträume „im Ausmaß des jeweiligen Unterschiedes zwischen der laufenden
Geldleistung aus der gesetzlichen Krankenversicherung und dem Nettomonatsbezug mit der Maßgabe, dass dieser Zuschuss 49 %
dieses Nettomonatsbezugs nicht übersteigen darf.“

Abs 5: Verhinderungen, bei denen zwischen Dienstantritt und neuerlicher Verhinderung „jeweils ein Zeitraum von weniger als
183 Kalendertagen liegt“, werden zusammengezählt. „Nicht mitgezählt wird die jeweils erste Dienstverhinderung auf Grund eines
neuen Unfalls im Dienst“, wenn er weder vorsätzlich noch grob fahrlässig herbeigeführt wurde.

Abs 7: Bei anderen wichtigen persönlichen Gründen nach einem Monat Dienst „die ersten 15 Kalendertage in voller Höhe, für
weitere 15 Kalendertage in halber Höhe.“

Abs 9: Haben Verhinderungen „365 Tage gedauert, endet das Dienstverhältnis mit Ablauf dieser Frist, es sei denn, dass vorher
seine Fortsetzung vereinbart wurde.“ Zusammengezählt werden nur die in „einem Zeitraum von 912 Kalendertagen“ liegenden
Verhinderungen; bei Vollendung des 50. Lebensjahres und zehn Dienstjahren 548 Tage. Nach einer 270 Tage dauernden
Verhinderung ist vom bevorstehenden Ende zu verständigen; „Erfolgt die Verständigung später“, endet das Dienstverhältnis erst,
wenn die Verhinderungen nach der Zustellung „noch mindestens weitere 95 Kalendertage angedauert haben“ und die Voraussetzungen
der ersten drei Sätze vorliegen.

## Geltungsbeginn

§ 113 steht in der seit dem 1. Jänner 2023 geltenden Fassung (LSB40026969). Die Funktionen nehmen den Beginn der
Dienstverhinderung bzw. den Tag, an dem die Frage gestellt ist, als `stichtag` und geben für frühere Tage `none`; die früheren
Fassungen sind nicht gelesen.

## Lesarten

* **14 Tage:** „frühestens 14 Tage nach Dienstantritt“ heißt: ab dem 14. Tag nach dem Tag des Antritts.
* **Abs 9, Verständigung:** Ohne Verständigung rechnet das Modell kein Ende; eine Verständigung vor dem 270. Tag wirkt wie eine
  rechtzeitige. Beides sagt der Text nicht ausdrücklich.
* **Berufskrankheit:** Ob die 14 Tage auch für sie gelten, bleibt offen.
* **Staffel:** Die Dauer in vollen Monaten; genau fünf Jahre (60 volle Monate) zählen zur mittleren Zeile. Der Text ist an dieser
  Stelle nicht eindeutig („bis zu fünf Jahren“ und „fünf bis zehn Jahre“).
* **Zusammenzählen:** Die Folge der Verhinderungen ist die Eingabe in zeitlicher Ordnung; ein Abstand von 183 oder mehr Tagen
  beginnt eine neue Kette.
* **Abs 9:** Die Eingabe sind die im Zeitraum (912 oder 548 Tage) zusammengezählten Verhinderungstage; die Auswahl der Tage im
  Zeitraum ist nicht modelliert.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
‚Gemeindevertragsbedienstetengesetz‘ mit ‚Entgeltfortzahlung‘ (keine Treffer) und ‚Dienstverhinderung‘ (1 und 4 Treffer). Die
Treffer betreffen auch Gesetze anderer Länder und wurden nur zum Teil gelesen; eine zu § 113 wurde dabei nicht gefunden.
Rechtssätze der Justiz zu ‚Dienstverhinderung‘: keine Treffer. Das Modul stützt sich auf den Wortlaut.

## Befunde

* **Das Ende kommt nie vor dem 365. Tag (`sbg_ende_nie_vor_365`):** Auch eine frühe Verständigung beschleunigt nichts; eine späte
  Verständigung schiebt das Ende auf mindestens 95 Tage nach ihr.
* **Kettenzählung (`sbg_kette_bricht`):** Ein Abstand ab 183 Tagen beginnt eine neue Zählung.

## Nicht modelliert

* § 113 Abs 4 (Ansprüche enden mit dem Dienstverhältnis), Abs 6 und 6a (freiwillige Weitergewährung, Freistellung durch
  Behörden), Abs 8 (Mutterschutz) und Abs 10 (Zurechnung: Eingabe).
* § 27 (Anzeige- und Untersuchungspflicht, Verlust der Bezüge bei Säumnis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 113 Abs 1, 2, 3, 5, 7, 9 Gem-VBG (Salzburg) | `sbg_fortzahlung_grenzen`, `sbg_ende_nie_vor_365`, `sbg_kette_bricht`

namespace AustrianLawLean.SbgGVBG.Entgeltfortzahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag, für den das Modul gilt: § 113 in der Fassung seit dem 1. Jänner 2023. -/
def geltungsbeginn : Datum := ⟨2023, 1, 1⟩

/-- § 113 Abs 1: Ursache der Verhinderung. -/
inductive Ursache where
  /-- Krankheit. -/
  | krankheit
  /-- Unfall, der kein Arbeitsunfall ist. -/
  | unfall
  /-- Arbeitsunfall. -/
  | arbeitsunfall
  /-- Berufskrankheit. -/
  | berufskrankheit
  deriving DecidableEq, Repr

/-- Ausgang des § 113 Abs 1. -/
inductive Anspruch where
  /-- Kein Anspruch. -/
  | keiner
  /-- Verschulden offen, oder Berufskrankheit in den ersten 14 Tagen. -/
  | offen
  /-- Fortzahlung für `tage` Kalendertage. -/
  | kalendertage (tage : Nat)
  deriving DecidableEq, Repr

/-- § 113 Abs 1: Zeitraum in Kalendertagen nach der Dauer in vollen Monaten. Lesart (siehe Kopf): Bei genau fünf Jahren
(60 Monaten) gilt schon der längere Zeitraum, obwohl „bis zu fünf Jahren“ auch den kürzeren tragen könnte. -/
def zeitraum (u : Ursache) (dienstMonate : Nat) : Nat :=
  if dienstMonate < 60 then (if u = .arbeitsunfall ∨ u = .berufskrankheit then 56 else 42)
  else if dienstMonate < 120 then 91
  else 182

/-- Die Lesart bei genau fünf Jahren am Beispiel: 59 Monate 42 Tage, 60 Monate 91 Tage (die Gegenlesart gäbe 42). -/
example : zeitraum .krankheit 59 = 42 ∧ zeitraum .krankheit 60 = 91 := by decide

/-- § 113 Abs 1: Anspruch auf Monatsentgelt und Kinderzulage. `tageNachAntritt`: Tage nach dem Tag des Dienstantritts.
Die Wartezeit steht vor der Wertung. Eine Berufskrankheit ist eine Krankheit, die § 113 Abs 1 bei den 56 Tagen neben den
Arbeitsunfall stellt; ob für sie die Wartezeit gilt, gibt das Modell als `offen` aus. `none` vor dem Geltungsbeginn. -/
def anspruch (stichtag : Datum) (u : Ursache) (tageNachAntritt dienstMonate : Nat) (verschuldet : Wertung) :
    Option Anspruch :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if u = .krankheit ∧ tageNachAntritt < 14 then .keiner
    else if u = .berufskrankheit ∧ tageNachAntritt < 14 then (if verschuldet = .ja then .keiner else .offen)
    else match verschuldet with
      | .ja => .keiner
      | .offen => .offen
      | .nein => .kalendertage (zeitraum u dienstMonate)

/-- § 113 Abs 2: angerechnete Verhinderung in Sechsteltagen (6 = voll, 4 = zwei Drittel, 3 = die Hälfte) für eine Verhinderung
infolge einer Schädigung mit Rente nach dem Kriegsopferversorgungs- oder Opferfürsorgegesetz mit der Minderung `mde`;
ohne eine solche Folge ist `mde` 0. -/
def angerechnetSechstel (mde tage : Nat) : Nat :=
  tage * (if 70 ≤ mde then 3 else if 50 ≤ mde then 4 else 6)

/-- § 113 Abs 3: Zuschuss je Monat in Hundertstelcent: Unterschied zwischen Geldleistung der Krankenversicherung und
Nettomonatsbezug, höchstens 49 % des Nettomonatsbezugs (beide in Cent). -/
def zuschussHundertstelCent (nettoCent geldleistungCent : Nat) : Nat :=
  min (100 * (nettoCent - geldleistungCent)) (49 * nettoCent)

/-- Eine Verhinderung in der zeitlichen Folge für § 113 Abs 5. -/
structure Verhinderung where
  /-- Kalendertage zwischen dem letzten Dienstantritt und diesem Beginn (`none` bei der ersten). -/
  abstand : Option Nat
  /-- Dauer in Kalendertagen. -/
  tage : Nat
  /-- Erste Verhinderung aufgrund eines neuen Dienstunfalls, weder vorsätzlich noch grob fahrlässig herbeigeführt. -/
  ersteNachDienstunfall : Bool
  deriving DecidableEq, Repr

/-- § 113 Abs 5: zusammengezählte Tage am Ende der Folge (älteste zuerst). Ein Abstand von 183 oder mehr Tagen beginnt
die Zählung neu; die erste Verhinderung aus einem neuen unverschuldeten Dienstunfall zählt nicht mit. -/
def kette (folge : List Verhinderung) : Nat :=
  folge.foldl (fun summe v =>
    let basis := match v.abstand with
      | some a => if a < 183 then summe else 0
      | none => 0
    basis + (if v.ersteNachDienstunfall then 0 else v.tage)) 0

/-- § 113 Abs 9 Satz 2 und 3: Zeitraum in Kalendertagen, aus dem die Verhinderungen zusammengezählt werden. -/
def zeitfenster (alterMonate dienstMonate : Nat) : Nat :=
  if 600 ≤ alterMonate ∧ 120 ≤ dienstMonate then 548 else 912

/-- § 113 Abs 9: der Verhinderungstag (gezählt im Zeitfenster), mit dessen Ablauf das Dienstverhältnis endet.
`verstaendigtAm` ist der gezählte Verhinderungstag der Zustellung der Verständigung (`none`: keine). `vereinbart`: die
Fortsetzung wurde vorher vereinbart. Ergebnis `none`: kein Ende nach Abs 9 (auch vor dem Geltungsbeginn ohne Aussage,
siehe `endeAbs9`). -/
def endeTag (verstaendigtAm : Option Nat) (vereinbart : Bool) : Option Nat :=
  if vereinbart then none
  else verstaendigtAm.map fun n => max 365 (n + 95)

/-- § 113 Abs 9: Ende des Dienstverhältnisses. `none` vor dem Geltungsbeginn; `some none`: (noch) kein Ende. -/
def endeAbs9 (stichtag : Datum) (verstaendigtAm : Option Nat) (vereinbart : Bool) : Option (Option Nat) :=
  if Datum.lt stichtag geltungsbeginn then none else some (endeTag verstaendigtAm vereinbart)

/-- § 113 Abs 7: Ausgang am `tag`-ten Kalendertag (1 = erster) einer Verhinderung aus anderen wichtigen Gründen. -/
inductive Belassung where
  /-- Volle Höhe. -/
  | voll
  /-- Halbe Höhe. -/
  | halb
  /-- Kein Anspruch. -/
  | keine
  /-- Verschulden offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 113 Abs 7: nach wenigstens einmonatiger Dienstleistung. `none` vor dem Geltungsbeginn. -/
def belassung (stichtag : Datum) (tag dienstMonate : Nat) (verschuldet : Wertung) : Option Belassung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if dienstMonate < 1 ∨ tag = 0 ∨ 30 < tag then .keine
    else match verschuldet with
      | .ja => .keine
      | .offen => .offen
      | .nein => if tag ≤ 15 then .voll else .halb

/-! ## Sätze -/

/-- Grenze beidseitig (§ 113 Abs 1): 42 Tage (56 bei Arbeitsunfall) unter fünf Jahren, 91 ab fünf, 182 ab zehn. -/
theorem sbg_fortzahlung_grenzen :
    zeitraum .krankheit 59 = 42 ∧ zeitraum .arbeitsunfall 59 = 56 ∧ zeitraum .berufskrankheit 59 = 56 ∧
    zeitraum .krankheit 60 = 91 ∧ zeitraum .arbeitsunfall 60 = 91 ∧ zeitraum .unfall 119 = 91 ∧ zeitraum .unfall 120 = 182 := by
  decide

/-- Der Zeitraum wird mit der Dauer nie kürzer. -/
theorem sbg_zeitraum_monoton (u : Ursache) (a b : Nat) (h : a ≤ b) : zeitraum u a ≤ zeitraum u b := by
  unfold zeitraum
  repeat' (first | split)
  all_goals omega

/-- Beispiel: Anwendung der Monotonie. -/
example : zeitraum .krankheit 10 ≤ zeitraum .krankheit 100 := sbg_zeitraum_monoton .krankheit 10 100 (by decide)

/-- Grenze beidseitig (§ 113 Abs 1): am 13. Tag nach dem Antritt kein Anspruch bei Krankheit, am 14. schon; ein Unfall von
Anfang an. -/
theorem sbg_wartezeit_grenze :
    anspruch ⟨2027, 1, 1⟩ .krankheit 13 0 .nein = some .keiner ∧
    anspruch ⟨2027, 1, 1⟩ .krankheit 14 0 .nein = some (.kalendertage 42) ∧
    anspruch ⟨2027, 1, 1⟩ .unfall 0 0 .nein = some (.kalendertage 42) ∧
    anspruch ⟨2027, 1, 1⟩ .arbeitsunfall 0 0 .nein = some (.kalendertage 56) ∧
    anspruch ⟨2027, 1, 1⟩ .berufskrankheit 13 0 .nein = some .offen ∧
    anspruch ⟨2027, 1, 1⟩ .berufskrankheit 14 0 .nein = some (.kalendertage 56) ∧
    anspruch ⟨2027, 1, 1⟩ .unfall 0 0 .offen = some .offen ∧
    anspruch ⟨2027, 1, 1⟩ .unfall 0 0 .ja = some .keiner ∧
    anspruch ⟨2022, 12, 31⟩ .unfall 0 0 .nein = none := by
  decide

/-- Grenze (§ 113 Abs 2): 30 Tage zählen bei 49 % voll (180 Sechstel), bei 50 % als 20 (120), bei 70 % als 15 (90). -/
theorem sbg_anrechnung_grenze :
    angerechnetSechstel 49 30 = 180 ∧ angerechnetSechstel 50 30 = 120 ∧ angerechnetSechstel 69 30 = 120 ∧
    angerechnetSechstel 70 30 = 90 := by
  decide

/-- Der Zuschuss (§ 113 Abs 3) übersteigt nie 49 % des Nettomonatsbezugs und nie den Unterschied zur Geldleistung. -/
theorem sbg_zuschuss_deckel (n g : Nat) :
    zuschussHundertstelCent n g ≤ 49 * n ∧ zuschussHundertstelCent n g ≤ 100 * (n - g) := by
  simp only [zuschussHundertstelCent]; omega

/-- Beispiel: 2 000 Euro netto, 1 200 Euro Krankengeld: 800 Euro Zuschuss (unter 980); 500 Euro Krankengeld: 980 Euro. -/
example : zuschussHundertstelCent 200000 120000 = 80000 * 100 ∧ zuschussHundertstelCent 200000 50000 = 98000 * 100 := by
  decide

/-- § 113 Abs 5: Zwei Verhinderungen mit 182 Tagen Abstand werden zusammengezählt, mit 183 Tagen beginnt die Zählung neu. -/
theorem sbg_kette_bricht :
    kette [⟨none, 30, false⟩, ⟨some 182, 20, false⟩] = 50 ∧ kette [⟨none, 30, false⟩, ⟨some 183, 20, false⟩] = 20 := by
  decide

/-- Beispiel: die erste Verhinderung aus einem neuen unverschuldeten Dienstunfall zählt nicht. -/
example : kette [⟨none, 40, true⟩, ⟨some 10, 20, false⟩] = 20 := by decide

/-- § 113 Abs 9: Ein Ende liegt nie vor dem 365. Verhinderungstag und nie weniger als 95 Tage nach der Zustellung der
Verständigung. -/
theorem sbg_ende_nie_vor_365 (v : Nat) (t : Nat) (h : endeTag (some v) false = some t) : 365 ≤ t ∧ v + 95 ≤ t := by
  simp [endeTag] at h
  omega

/-- Grenze beidseitig (§ 113 Abs 9): Verständigung am 270. Tag: Ende mit Ablauf des 365.; am 271. Tag erst mit dem 366.; ohne
Verständigung oder bei Fortsetzung kein Ende. -/
theorem sbg_verstaendigung_grenze :
    endeTag (some 270) false = some 365 ∧ endeTag (some 271) false = some 366 ∧ endeTag none false = none ∧
    endeTag (some 270) true = none := by
  decide

/-- Beispiel: Anwendung bei einer späten Verständigung am 300. Tag: Ende am 395. -/
example : 365 ≤ 395 ∧ 300 + 95 ≤ 395 := sbg_ende_nie_vor_365 300 395 (by decide)

/-- Grenze (§ 113 Abs 9 Satz 3): 50 Jahre und zehn Dienstjahre kürzen das Fenster auf 548 Tage. -/
theorem sbg_zeitfenster_grenze :
    zeitfenster 599 200 = 912 ∧ zeitfenster 600 119 = 912 ∧ zeitfenster 600 120 = 548 := by
  decide

/-- Grenze beidseitig (§ 113 Abs 7): 15. Tag voll, 16. halb, 30. halb, 31. keine; ohne einen Monat Dienst keine. -/
theorem sbg_belassung_grenzen :
    belassung ⟨2027, 1, 1⟩ 15 1 .nein = some .voll ∧ belassung ⟨2027, 1, 1⟩ 16 1 .nein = some .halb ∧
    belassung ⟨2027, 1, 1⟩ 30 1 .nein = some .halb ∧ belassung ⟨2027, 1, 1⟩ 31 1 .nein = some .keine ∧
    belassung ⟨2027, 1, 1⟩ 1 0 .nein = some .keine ∧ belassung ⟨2027, 1, 1⟩ 1 1 .offen = some .offen ∧
    belassung ⟨2027, 1, 1⟩ 0 1 .nein = some .keine := by
  decide

/-- Beispiel: § 113 Abs 9 mit Stichtag; vor dem Geltungsbeginn ohne Aussage. -/
example : endeAbs9 ⟨2027, 1, 1⟩ (some 270) false = some (some 365) ∧ endeAbs9 ⟨2022, 6, 1⟩ (some 270) false = none := by
  decide

end AustrianLawLean.SbgGVBG.Entgeltfortzahlung
