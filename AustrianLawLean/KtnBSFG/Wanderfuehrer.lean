import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Berg- und Schiführergesetz: Schluchtenführer und Bergwanderführer (§§ 20, 23, 27, 30, Übergangsrecht)

Fassung: RIS, Landesrecht Kärnten, K-BSFG, Gesetzesnummer `10000263` (Abruf 26. Dezember 2026). Dokumentnummern: § 20 `LKT40020835`
(ab 23. 12. 2025), § 22 `LKT40002360`, § 23 `LKT40007451` (ab 1. 9. 2012), § 25 `LKT40016780`, § 27 `LKT40020836` (ab 23. 12. 2025;
davor `LKT40016782`, ab 9. 8. 2022), § 30 `LKT40005787`, § 32 `LKT40016784`. Die Übergangsbestimmungen LGBl Nr 60/2001 und
LGBl Nr 12/2010 stehen in der Anlage zum Gesetz (Anl. 1, `LKT12004830`).

## Geltungsbeginn

Jede Funktion mit Stichtag antwortet vor dem Beginn der verwendeten Fassung mit `none`. § 27 Abs 4 wird in beiden Fassungen
gerechnet: vom 9. August 2022 bis 22. Dezember 2025 galt als Gefällegrenze 25 %, seit 23. Dezember 2025 gelten 30 Grad. § 27 Abs 2, 3 und 5 lauten seit
9. August 2022 gleich und werden ab diesem Tag beantwortet. § 20 Abs 3
(höchstens ein Schluchtenführer-Anwärter zur Unterstützung, `LKT40002358`) ist seit 23. Dezember 2025 entfallen und nicht
modelliert. `kommissionVollstaendig`, `bestanden` und `ausscheidensgrund` nehmen keinen Stichtag: Sie geben nur den Wortlaut der
verwendeten Fassungen wieder.

## Wortlaut

* **§ 20 Abs 2:** „Zur Benützung eines Wasserfahrzeuges oder sonstigen Schwimmkörpers sind Schluchtenführer nicht berechtigt.“
* **§ 20 Abs 4:** „Als Schluchtentour im Sinne dieses Gesetzes gilt das Begehen wildwasserführender Schluchten mittels Klettern,
  Abseilen, Rutschen, Schwimmen und Springen.“
* **§ 23 Abs 1 Satz 2:** „Die Prüfungskommission besteht aus mindestens drei Mitgliedern, welche über die Genehmigungen zur Ausübung der
  Tätigkeit als Berg- und Schiführer und als Schluchtenführer verfügen und eine zumindest fünfjährige praktische Ausübung dieser
  Tätigkeiten nachweisen müssen.“
* **§ 23 Abs 9:** „Über das Ergebnis der Prüfung entscheidet die Prüfungskommission mit Stimmenmehrheit. Bei Stimmengleichheit
  entscheidet die Stimme des Vorsitzenden.“
* **§ 27 Abs 2:** „Als Bergwanderung im Sinne dieses Gesetzes gilt das Begehen von alpinen Wegen und Steigen außerhalb von urbanen und
  besiedelten Gebieten, die bei einem durchschnittlich bergerfahrenen Wanderer keine Zuhilfenahme von Sicherungseinrichtungen oder
  sonstigen alpintechnischen Hilfsmitteln wie insbesondere Steigeisen erfordern.“
* **§ 27 Abs 3:** „Ein Bergwanderführer ist berechtigt Bergwanderungen durchzuführen, a) die sich nicht auf den Gletscherbereich
  erstrecken, b) bei denen kein alpiner Schwierigkeitsgrad zu überwinden ist, c) die nicht bei einem bergunerfahrenen Wanderer wegen
  des steilen, absturzgefährlichen Geländes, gefährlicher Schneefelder, bekannter großer Steinschlaggefahr oder anderer
  vorhersehbarer Gegebenheiten die Anwendung von Sicherheitsausrüstung oder persönlicher Hilfe notwendig machen, oder d) bei denen
  keine Schier verwendet werden.“
* **§ 27 Abs 4:** „Ein Bergwanderführer darf bei Schneelage gebahnte und markierte Wege nur verlassen, wenn die Lawinenwarnstufe
  höchstens 2 beträgt und das Gefälle im lawinengefährdeten Bereich 30 Grad nicht übersteigt.“
* **§ 27 Abs 4 in der Fassung bis 22. Dezember 2025 (`LKT40016782`, Ende):** „und das Gefälle im lawinengefährdeten Bereich 25% nicht
  übersteigt.“
* **§ 27 Abs 5:** „Abweichend von Abs. 2 bis 4 sind geringfügige Schneefeldquerungen oder Wegquerungen mit vorhandener Seilsicherung
  zulässig. Dabei ist das selbstständige Anbringen von Seilsicherungen durch den Bergwanderführer nicht zulässig.“
* **Anlage, LGBl Nr 60/2001, Art II Abs 4 (Anfang):** „Personen, die bis zum 31. Dezember 2001 um die Genehmigung der Tätigkeit eines
  Schluchtenführers ansuchen und die innerhalb eines Zeitraumes von fünf Jahren vor dem Inkrafttreten dieses Gesetzes (Abs. 1) durch
  drei aufeinander folgende Jahre eine dem Schluchtenführer im Sinne dieses Gesetzes entsprechende Tätigkeit ausgeübt haben, gelten als
  Schluchtenführer im Sinne dieses Gesetzes.“ Nach Art II Abs 1 ist Inkrafttreten der 1. August 2001.
* **Anlage, LGBl Nr 12/2010, Art II Abs 4 (Anfang):** „Personen, die bis sechs Monate ab Inkrafttreten (Abs. 1) dieses Gesetzes um die
  Genehmigung der Tätigkeit eines Bergwanderführers ansuchen und die innerhalb eines Zeitraumes von fünf Jahren vor dem Inkrafttreten
  dieses Gesetzes (Abs. 1) durch drei aufeinander folgende Jahre eine dem Bergwanderführer im Sinne dieses Gesetzes entsprechende
  Tätigkeit ausgeübt haben, gelten als Bergwanderführer im Sinne dieses Gesetzes.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. Dezember 2026: Justiz-Rechtssätze zu ‚Wanderführer‘, ‚Bergwanderführer‘, ‚Bergsteigerschule‘ und
‚Schluchtenführer‘ ohne Treffer. Die Volltextsuche bei VwGH und LVwG nach diesen Wörtern und ‚Bergführergesetz‘ findet
Entscheidungen zu den Gesetzen anderer Länder und zum Sozialversicherungs- und Steuerrecht; in ihren Normenangaben kommt das K-BSFG
nicht vor (nicht alle im Volltext gelesen). Kein Rechtssatz in diesem Modul.

## Befunde

* **Gletschertouren sind dem Bergwanderführer versagt (`gletscher_nein`):** Sie sind Bergtouren im Sinn des § 1 Abs 3, deren
  entgeltliche Führung nach § 1 Abs 1 den Berg- und Schiführern vorbehalten ist.
* **§ 27 Abs 3 verbindet die vier Merkmale mit „oder“ (`abs3_gemischt_offen`):** Wörtlich genommen genügte schon eines, etwa dass der
  Weg nicht über einen Gletscher führt, auch für eine Tour mit Schiern. Gemeint ist offenbar, dass alle vier vorliegen müssen. Das
  Modell sagt `ja`, wenn alle erfüllt sind, `nein` bei Gletscher oder nötigen Hilfsmitteln (Abs 2), sonst `offen` (**Wortlautfrage ohne
  eigenen Rechtssatz**).
* **Die Gefällegrenze wurde angehoben (`gefaelle_angehoben`, `gefaelle_neu_weiter_als_alt`):** 25 % sind rund 14 Grad; seit
  23. Dezember 2025 sind es 30 Grad.
* **Seilsicherungen (`selbst_angebracht_nie`):** Die Ausnahme des Abs 5 gilt nie, wenn der Führer die Sicherung selbst anbringt.

## Nicht modelliert

* §§ 20a, 27a (Gesellschaften), § 21 und § 28 (Genehmigung: dieselben Merkmale wie § 4 Abs 2, siehe `KtnBSFG.Bergfuehrer`; §§ 5
  und 6 gelten sinngemäß), § 22 und § 29 (Ausbildung), § 24 und § 31 (Anerkennung), § 26 und § 33 (Fortbildung: Abstand wie § 17 Abs 1,
  siehe `KtnBSFG.Befugnis.kursRechtzeitig`).
* §§ 25 und 32: Enden, Aussetzen, Pflichten und Versicherung der §§ 8 bis 18 gelten sinngemäß und stehen in `KtnBSFG.Befugnis`.
* § 20 Abs 2 (keine Benützung von Wasserfahrzeugen oder Schwimmkörpern): ein Verbot ohne Rechenregel.
* § 23 Abs 5 (Ausschlussgründe für Mitglieder der Kommission).
* § 27 Abs 6 und § 20 Abs 5 (Ausnahmen des § 2) und der Vorbehalt des § 20 Abs 1 und § 27 Abs 1: ob entgeltlich geführt wird.
* § 23 Abs 2 bis 4 Satz 1, Abs 7, 8 und 10 (Bestellung, Ersatzmitglieder, Wahl, Verständigung, Überwachung), ausgenommen die
  Vorschlagsfrist des Abs 2.
* Art II Abs 3 und 5 von LGBl Nr 60/2001 und Abs 3 von LGBl Nr 12/2010 (Ausbildungsbestätigung, alte Bergsteigerschulen).
* Verfolgungsverjährung und Strafen (`KtnBSFG.Befugnis`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 23, 27, 30 und Übergangsrecht des Kärntner Berg- und Schiführergesetzes | `gefaelle_neu_weiter_als_alt`, `abs3_gemischt_offen`

namespace AustrianLawLean.KtnBSFG.Wanderfuehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- `some antwort` ab dem Beginn der verwendeten Fassung, sonst `none`. -/
def ab {α : Type} (beginn tag : Datum) (antwort : α) : Option α :=
  if Datum.le beginn tag then some antwort else none

/-- Beginn von §§ 20 und 27 in der geltenden Fassung (LGBl Nr 89/2025). -/
def geltungsbeginn2025 : Datum := ⟨2025, 12, 23⟩
/-- Beginn der früheren Fassung des § 27 (LGBl Nr 69/2022). -/
def geltungsbeginn2022 : Datum := ⟨2022, 8, 9⟩

/-! ## Bergwanderung (§ 27 Abs 2 und 3) -/

/-- § 27 Abs 2: die Merkmale einer Bergwanderung. -/
structure Weg where
  /-- Ein alpiner Weg oder Steig. -/
  alpinerWegOderSteig : Bool
  /-- Außerhalb von urbanen und besiedelten Gebieten. -/
  ausserhalbSiedlung : Bool
  /-- Ein durchschnittlich bergerfahrener Wanderer braucht Sicherungseinrichtungen oder alpintechnische Hilfsmittel (Steigeisen u. a.). -/
  hilfsmittelNoetig : Wertung

/-- § 27 Abs 2: Ist es eine Bergwanderung? Feststehende Ausschlüsse (kein alpiner Weg, im Siedlungsgebiet) gehen der Wertung vor. -/
def istBergwanderung (tag : Datum) (w : Weg) : Option Wertung :=
  ab geltungsbeginn2022 tag <|
    if !w.alpinerWegOderSteig || !w.ausserhalbSiedlung then .nein else Wertung.nicht w.hilfsmittelNoetig

/-- § 27 Abs 3 lit a bis d, je als Merkmal der Tour. -/
structure Merkmale where
  /-- Die Wanderung erstreckt sich auf den Gletscherbereich (lit a). -/
  gletscher : Bool
  /-- Ein alpiner Schwierigkeitsgrad ist zu überwinden (lit b). -/
  alpinerSchwierigkeitsgrad : Bool
  /-- Ein bergunerfahrener Wanderer braucht Sicherheitsausrüstung oder persönliche Hilfe (lit c). -/
  sicherungNoetig : Wertung
  /-- Es werden Schier verwendet (lit d). -/
  schier : Bool
  /-- Auch ein durchschnittlich bergerfahrener Wanderer braucht Sicherungseinrichtungen oder alpintechnische Hilfsmittel (§ 27
  Abs 2); dann ist es keine Bergwanderung, sondern Gelände des § 1 Abs 3. -/
  hilfsmittelNoetig : Wertung

/-- Die vier Merkmale einzeln, als „erfüllt“. -/
def abs3Erfuellt (m : Merkmale) : List Wertung :=
  [Wertung.ofBool (!m.gletscher), Wertung.ofBool (!m.alpinerSchwierigkeitsgrad), Wertung.nicht m.sicherungNoetig,
    Wertung.ofBool (!m.schier)]

/-- § 27 Abs 3 mit § 1 Abs 1 und 3: Darf der Bergwanderführer die Tour führen? Erstreckt sie sich auf den Gletscherbereich, ist sie
eine Bergtour im Sinn des § 1 Abs 3, und deren entgeltliche Führung ist den Berg- und Schiführern vorbehalten (`nein`). Braucht auch ein
bergerfahrener Wanderer Hilfsmittel, ist es keine Bergwanderung (§ 27 Abs 2, `nein`). Sonst `ja`, wenn feststeht, dass keine Hilfsmittel
nötig sind, und alle vier Merkmale erfüllt sind (dann nach beiden Lesarten), sonst `offen`, weil der Wortlaut mit „oder“ und der Zweck
auseinandergehen (Befunde). -/
def abs3 (tag : Datum) (m : Merkmale) : Option Wertung :=
  ab geltungsbeginn2022 tag <|
    if m.gletscher || m.hilfsmittelNoetig == .ja then .nein
    else if m.hilfsmittelNoetig == .nein && (abs3Erfuellt m |>.all (· == .ja)) then .ja
    else .offen

/-- Eine gewöhnliche Bergwanderung ohne Gletscher, Kletterschwierigkeit, Sicherungsbedarf und Schier. -/
def musterMerkmale : Merkmale :=
  { gletscher := false, alpinerSchwierigkeitsgrad := false, sicherungNoetig := .nein, schier := false, hilfsmittelNoetig := .nein }

/-- Die drei Ausgänge und die Wegmerkmale des Abs 2. -/
theorem abs3_beispiele :
    abs3 ⟨2026, 7, 1⟩ musterMerkmale = some .ja ∧
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with gletscher := true } = some .nein ∧
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with alpinerSchwierigkeitsgrad := true, sicherungNoetig := .ja, schier := true } = some .offen ∧
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with hilfsmittelNoetig := .ja } = some .nein ∧
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with hilfsmittelNoetig := .offen } = some .offen ∧
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with schier := true } = some .offen ∧
    abs3 ⟨2022, 8, 9⟩ musterMerkmale = some .ja ∧
    abs3 ⟨2022, 8, 8⟩ musterMerkmale = none ∧
    istBergwanderung ⟨2026, 7, 1⟩ ⟨true, true, .nein⟩ = some .ja ∧
    istBergwanderung ⟨2026, 7, 1⟩ ⟨true, false, .offen⟩ = some .nein ∧
    istBergwanderung ⟨2026, 7, 1⟩ ⟨false, true, .nein⟩ = some .nein ∧
    istBergwanderung ⟨2026, 7, 1⟩ ⟨true, true, .ja⟩ = some .nein := by decide

/-- Eine Tour über einen Gletscher darf der Bergwanderführer nie führen, was immer sonst vorliegt. -/
theorem gletscher_nein (tag : Datum) (h : Datum.le geltungsbeginn2022 tag = true) (m : Merkmale)
    (hg : m.gletscher = true) : abs3 tag m = some .nein := by
  simp [abs3, ab, h, hg]

example : abs3 ⟨2026, 8, 1⟩ { musterMerkmale with gletscher := true, schier := true } = some .nein :=
  gletscher_nein _ (by decide) _ rfl

/-- Ohne Gletscher und ohne Bedarf an Hilfsmitteln, aber mit Schiern, gehen die Lesarten auseinander. -/
theorem abs3_gemischt_offen (tag : Datum) (h : Datum.le geltungsbeginn2022 tag = true) (m : Merkmale)
    (hg : m.gletscher = false) (hh : m.hilfsmittelNoetig = .nein) (hs : m.schier = true) : abs3 tag m = some .offen := by
  have hA : (abs3Erfuellt m).all (· == .ja) = false := by simp [abs3Erfuellt, hs, Wertung.ofBool]
  simp [abs3, ab, h, hg, hh, hA]

example : abs3 ⟨2026, 8, 1⟩ { musterMerkmale with schier := true } = some .offen :=
  abs3_gemischt_offen _ (by decide) _ rfl rfl rfl

/-! ## Schneelage (§ 27 Abs 4) -/

/-- § 27 Abs 4 in den beiden Fassungen: Schließt die Bestimmung das Verlassen gebahnter und markierter Wege bei Schneelage **nicht** aus?
`lawinenstufe` ist die Lawinenwarnstufe (1 bis 5), `grad` und `prozent` sind das Gefälle im lawinengefährdeten Bereich, je in der Einheit
der jeweiligen Fassung. `none` vor dem 9. August 2022 oder bei einer Stufe außerhalb 1 bis 5. „nur, wenn“ ist eine notwendige
Bedingung: `true` sagt nicht, dass das Verlassen sonst erlaubt ist. -/
def abweichenNichtAusgeschlossen (tag : Datum) (lawinenstufe grad prozent : Nat) : Option Bool :=
  if lawinenstufe < 1 || 5 < lawinenstufe then none
  else if Datum.le geltungsbeginn2025 tag then some (decide (lawinenstufe ≤ 2) && decide (grad ≤ 30))
  else ab geltungsbeginn2022 tag (decide (lawinenstufe ≤ 2) && decide (prozent ≤ 25))

/-- Grenzen: Stufe 2 gegen 3, 30 gegen 31 Grad, 25 gegen 26 %, Tag des Wechsels. -/
theorem abweichen_grenzen :
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 30 58 = some true ∧
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 3 20 36 = some false ∧
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 31 60 = some false ∧
    abweichenNichtAusgeschlossen ⟨2025, 12, 23⟩ 1 20 36 = some true ∧
    abweichenNichtAusgeschlossen ⟨2025, 12, 22⟩ 1 20 36 = some false ∧
    abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ 2 14 25 = some true ∧
    abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ 2 15 26 = some false ∧
    abweichenNichtAusgeschlossen ⟨2022, 8, 8⟩ 1 10 17 = none ∧
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 0 10 17 = none ∧
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 6 10 17 = none := by decide

/-- War das Verlassen der Wege an einem Tag der alten Fassung nicht ausgeschlossen und hat der Hang höchstens 14 Grad (25 % sind rund
14 Grad; dieser Zusammenhang ist Voraussetzung des Satzes, nicht des Modells), so ist es auch nach der neuen Fassung nicht ausgeschlossen. -/
theorem gefaelle_neu_weiter_als_alt (s grad p : Nat) (hg : grad ≤ 14)
    (h : abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ s grad p = some true) :
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ s grad p = some true := by
  have h1 : Datum.le geltungsbeginn2025 ⟨2025, 1, 15⟩ = false := by decide
  have h2 : Datum.le geltungsbeginn2022 ⟨2025, 1, 15⟩ = true := by decide
  have h4 : Datum.le geltungsbeginn2025 ⟨2026, 1, 15⟩ = true := by decide
  have h3 : grad ≤ 30 := by omega
  unfold abweichenNichtAusgeschlossen at h ⊢
  by_cases hs : (decide (s < 1) || decide (5 < s)) = true
  · simp only [hs, ite_true] at h
    cases h
  · simp only [hs, h1, h4, ab, h2, ite_true, Bool.false_eq_true, ite_false, Option.some.injEq, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, by simpa using h3⟩

example : abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 14 25 = some true :=
  gefaelle_neu_weiter_als_alt 2 14 25 (by decide) (by decide)

/-- Die neue Grenze lässt mehr zu: Ein Hang mit 28 Grad (53 %) schloss das Verlassen der Wege früher aus, seit 23. Dezember 2025
nicht mehr. -/
theorem gefaelle_angehoben :
    abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ 2 28 53 = some false ∧
    abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 28 53 = some true := by decide

/-! ## Querungen (§ 27 Abs 5) -/

/-- § 27 Abs 5: die beiden Arten der Querung. -/
inductive Querung where
  /-- Querung eines Schneefelds. -/
  | schneefeld
  /-- Querung eines Weges, für die eine Seilsicherung in Betracht kommt. -/
  | weg
  deriving DecidableEq

/-- § 27 Abs 5: Ist die Querung abweichend von Abs 2 bis 4 zulässig? `selbstAngebracht` sagt, dass der Führer die Seilsicherung selbst
anbringt. „mit vorhandener Seilsicherung“ gilt nur für die Wegquerung. Ob auch die Wegquerung „geringfügig“ sein muss, sagt der Satzbau
nicht sicher: Steht die Geringfügigkeit nicht fest, ist eine gesicherte Wegquerung `offen`.
`nein` heißt nur: die Ausnahme greift nicht (die Abs 2 bis 4 bleiben). -/
def querungAusnahme (tag : Datum) (q : Querung) (geringfuegig : Wertung) (seilVorhanden selbstAngebracht : Bool) : Option Wertung :=
  ab geltungsbeginn2022 tag <|
    if selbstAngebracht then .nein
    else match q with
      | .schneefeld => geringfuegig
      | .weg => if seilVorhanden then Wertung.oder geringfuegig .offen else .nein

/-- Beide Arten, mit und ohne Seil, selbst angebracht, offene Wertung. -/
theorem querung_beispiele :
    querungAusnahme ⟨2026, 7, 1⟩ .schneefeld .ja false false = some .ja ∧
    querungAusnahme ⟨2026, 7, 1⟩ .weg .ja true false = some .ja ∧
    querungAusnahme ⟨2026, 7, 1⟩ .weg .ja false false = some .nein ∧
    querungAusnahme ⟨2026, 7, 1⟩ .weg .offen true false = some .offen ∧
    querungAusnahme ⟨2026, 7, 1⟩ .weg .nein true false = some .offen ∧
    querungAusnahme ⟨2026, 7, 1⟩ .schneefeld .nein false false = some .nein ∧
    querungAusnahme ⟨2022, 8, 8⟩ .weg .ja true false = none := by decide

/-- Selbst angebrachte Seilsicherungen öffnen die Ausnahme nie. -/
theorem selbst_angebracht_nie (tag : Datum) (q : Querung) (g : Wertung) (s : Bool) :
    querungAusnahme tag q g s true ≠ some .ja ∧ querungAusnahme tag q g s true ≠ some .offen := by
  unfold querungAusnahme ab
  split <;> simp

example : querungAusnahme ⟨2026, 7, 1⟩ .weg .ja true true ≠ some .ja := (selbst_angebracht_nie _ _ _ _).1

/-! ## Schluchtentour (§ 20 Abs 4) -/

/-- § 20 Abs 4: Begehen einer wildwasserführenden Schlucht mittels Klettern, Abseilen, Rutschen, Schwimmen und Springen. Ob eine Tour ohne
eines dieser Mittel noch darunter fällt, sagt der Wortlaut nicht (`offen`). -/
def istSchluchtentour (tag : Datum) (wildwasserSchlucht alleFuenfMittel : Bool) : Option Wertung :=
  ab geltungsbeginn2025 tag <|
    if !wildwasserSchlucht then .nein else if alleFuenfMittel then .ja else .offen

/-- Die drei Ausgänge der Schluchtentour. -/
theorem schlucht_beispiele :
    istSchluchtentour ⟨2026, 7, 1⟩ true true = some .ja ∧
    istSchluchtentour ⟨2026, 7, 1⟩ true false = some .offen ∧
    istSchluchtentour ⟨2026, 7, 1⟩ false true = some .nein ∧
    istSchluchtentour ⟨2025, 7, 1⟩ true true = none := by decide

/-! ## Prüfungskommissionen (§ 23, § 30) -/

/-- Welche Prüfung. -/
inductive Sparte where
  /-- Schluchtenführerprüfung (§ 23). -/
  | schlucht
  /-- Bergwanderführerprüfung (§ 30). -/
  | wander
  deriving DecidableEq

/-- Ein Mitglied einer Prüfungskommission. -/
structure Mitglied where
  /-- Genehmigung als Berg- und Schiführer. -/
  bergfuehrer : Bool
  /-- Genehmigung als Schluchtenführer. -/
  schluchtenfuehrer : Bool
  /-- Genehmigung als Bergwanderführer. -/
  wanderfuehrer : Bool
  /-- Jahre praktischer Ausübung (ganze Jahre; „zumindest fünfjährige“). Bei der Schluchtenführerprüfung, die die Praxis „dieser
  Tätigkeiten“ verlangt, ist die kürzere der beiden einzutragen. -/
  praxisJahre : Nat
  /-- Von der Österreichischen Bergrettung vorgeschlagen. -/
  vonBergrettung : Bool

/-- § 23 Abs 1 (mindestens drei Mitglieder), § 30 Abs 1 (mindestens fünf). -/
def mindestzahl : Sparte → Nat
  | .schlucht => 3
  | .wander => 5

/-- Erfüllt das Mitglied die Voraussetzungen des Abs 1? Für das Mitglied, das die Bergrettung vorgeschlagen hat, darf von
„einzelnen Erfordernissen“ abgesehen werden (§ 23 Abs 2, § 30 Abs 2): fehlt ihm **eines** (Genehmigung oder Praxis), ist das Ergebnis
`offen`, fehlen beide, `nein`. -/
def mitgliedGeeignet (s : Sparte) (m : Mitglied) : Wertung :=
  let genehmigt := match s with
    | .schlucht => m.bergfuehrer && m.schluchtenfuehrer
    | .wander => m.wanderfuehrer
  let praxis := decide (5 ≤ m.praxisJahre)
  if genehmigt && praxis then .ja
  else if m.vonBergrettung && (genehmigt || praxis) then .offen
  else .nein

/-- § 23 Abs 1 und § 30 Abs 1: Ist die Kommission richtig zusammengesetzt? Das Vorschlagsrecht der Bergrettung gilt für ein
Mitglied: brauchen zwei oder mehr Mitglieder die Nachsicht, ist das Ergebnis `nein`. -/
def kommissionVollstaendig (s : Sparte) (ms : List Mitglied) : Wertung :=
  if ms.length < mindestzahl s then .nein
  else if ms.any (fun m => mitgliedGeeignet s m == .nein) then .nein
  else match ms.countP (fun m => mitgliedGeeignet s m == .offen) with
    | 0 => .ja
    | 1 => .offen
    | _ => .nein

/-- Ein Mitglied mit allen Genehmigungen und fünf Jahren Praxis. -/
def musterMitglied : Mitglied :=
  { bergfuehrer := true, schluchtenfuehrer := true, wanderfuehrer := true, praxisJahre := 5, vonBergrettung := false }

/-- Mindestzahlen und Praxisgrenze beider Sparten. -/
theorem kommission_grenzen :
    kommissionVollstaendig .schlucht (List.replicate 3 musterMitglied) = .ja ∧
    kommissionVollstaendig .schlucht (List.replicate 2 musterMitglied) = .nein ∧
    kommissionVollstaendig .wander (List.replicate 5 musterMitglied) = .ja ∧
    kommissionVollstaendig .wander (List.replicate 4 musterMitglied) = .nein ∧
    kommissionVollstaendig .schlucht [musterMitglied, musterMitglied, { musterMitglied with praxisJahre := 4 }] = .nein ∧
    kommissionVollstaendig .schlucht [musterMitglied, musterMitglied, { musterMitglied with schluchtenfuehrer := false }] = .nein ∧
    kommissionVollstaendig .schlucht [musterMitglied, musterMitglied, { musterMitglied with bergfuehrer := false, vonBergrettung := true }] = .offen ∧
    kommissionVollstaendig .schlucht
      [musterMitglied, { musterMitglied with praxisJahre := 0, vonBergrettung := true }, { musterMitglied with praxisJahre := 0, vonBergrettung := true }] = .nein ∧
    kommissionVollstaendig .wander
      (List.replicate 4 musterMitglied ++ [{ musterMitglied with wanderfuehrer := false, praxisJahre := 0, vonBergrettung := true }]) = .nein ∧
    kommissionVollstaendig .wander
      (List.replicate 5 { musterMitglied with bergfuehrer := false, schluchtenfuehrer := false }) = .ja := by decide

/-- § 23 Abs 9 (nach § 30 Abs 3 auch für die Bergwanderführerprüfung): Stimmenmehrheit, bei Gleichheit die Stimme des Vorsitzenden.
`vorsitzBejaht` zählt nur bei Gleichheit. -/
def bestanden (dafuer dagegen : Nat) (vorsitzBejaht : Bool) : Bool :=
  if dagegen < dafuer then true else if dafuer < dagegen then false else vorsitzBejaht

/-- Mehrheit und Stimmengleichheit. -/
theorem bestanden_beispiele :
    bestanden 2 1 false = true ∧ bestanden 1 2 true = false ∧ bestanden 2 2 true = true ∧ bestanden 2 2 false = false := by
  decide

/-- Bei Gleichheit entscheidet allein der Vorsitz. -/
theorem gleichstand_vorsitz (n : Nat) (v : Bool) : bestanden n n v = v := by
  simp [bestanden]

example : bestanden 3 3 true = true := gleichstand_vorsitz 3 true

/-- § 23 Abs 6: Gründe, aus denen ein Mitglied abzuberufen ist und ausscheidet. -/
structure Mitgliedslage where
  /-- lit a: verlangt seine Abberufung. -/
  verlangt : Bool
  /-- lit b: Zahl der aufeinanderfolgenden Prüfungstermine, denen es trotz Aufforderung unentschuldigt ferngeblieben ist. -/
  unentschuldigtInFolge : Nat
  /-- lit c: die Voraussetzungen der Bestellung bestehen nicht mehr. -/
  voraussetzungenWeg : Bool
  /-- lit d: sonst gröblich verletzte Pflichten. -/
  groeblich : Wertung

/-- § 23 Abs 6: Ist das Mitglied abzuberufen? -/
def ausscheidensgrund (m : Mitgliedslage) : Wertung :=
  if m.verlangt || decide (3 ≤ m.unentschuldigtInFolge) || m.voraussetzungenWeg then .ja else m.groeblich

/-- Zwei gegen drei unentschuldigte Termine. -/
theorem ausscheiden_grenzen :
    ausscheidensgrund ⟨false, 2, false, .nein⟩ = .nein ∧
    ausscheidensgrund ⟨false, 3, false, .nein⟩ = .ja ∧
    ausscheidensgrund ⟨true, 0, false, .nein⟩ = .ja ∧
    ausscheidensgrund ⟨false, 0, true, .nein⟩ = .ja ∧
    ausscheidensgrund ⟨false, 0, false, .offen⟩ = .offen := by decide

/-- § 23 Abs 2 (nach § 30 Abs 2 gleich): „binnen vier Wochen“ Vorschläge. Ob der letzte Tag nach § 33 Abs 2 AVG oder nach Art 5 EuFrÜb
rückt, ist offen (`Grundlagen/Fristende`). `aufforderung` ist der Tag der Aufforderung, `eingang` der Tag, an dem der Vorschlag einlangt.
`none` vor dem 1. September 2012. -/
def vorschlagRechtzeitig (aufforderung eingang : Datum) : Option Wertung :=
  if Datum.lt eingang aufforderung then none
  else ab ⟨2012, 9, 1⟩ aufforderung (rechtzeitigAvgOderArt5 (aufforderung.plusTage 28) eingang)

/-- Ende am Donnerstag (4. Juni 2026 ist Fronleichnam, Aufforderung 7. Mai) und ein gewöhnlicher Tag. -/
theorem vorschlag_grenzen :
    vorschlagRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ = some .ja ∧
    vorschlagRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 2⟩ = some .nein ∧
    vorschlagRechtzeitig ⟨2026, 5, 7⟩ ⟨2026, 6, 5⟩ = some .ja ∧
    vorschlagRechtzeitig ⟨2026, 5, 7⟩ ⟨2026, 6, 6⟩ = some .nein ∧
    vorschlagRechtzeitig ⟨2026, 5, 7⟩ ⟨2026, 5, 6⟩ = none := by decide

/-! ## Übergangsrecht: Berufspraxis vor dem Inkrafttreten -/

/-- Eine Tätigkeit ohne Unterbrechung ab dem Tag `beginn`; `danach` ist der erste Tag, an dem sie nicht mehr ausgeübt wird. (Ein Tag
später als der letzte, weil die Datumsrechnung mit Tageszahlen erst ab 2000 gilt und hier nicht gebraucht wird.) -/
structure Taetigkeit where
  /-- Erster Tag. -/
  beginn : Datum
  /-- Erster Tag nach der Tätigkeit. -/
  danach : Datum

/-- Drei aufeinanderfolgende Jahre innerhalb der fünf Jahre vor `inkrafttreten`. **Lesart:** Die drei Jahre müssen ganz im Fenster der
letzten fünf Jahre liegen und zusammenhängen. `Taetigkeit` ist der Zeitraum, in dem die Tätigkeit im Sinn des Gesetzes ausgeübt wurde;
ob eine saisonale Tätigkeit als durchgehend gilt, ist damit beim Eintragen zu entscheiden und nicht modelliert. -/
def dreiJahreImFenster (inkrafttreten : Datum) (t : Taetigkeit) : Bool :=
  let fensterBeginn : Datum := ⟨inkrafttreten.jahr - 5, inkrafttreten.monat, inkrafttreten.tag⟩
  let von := if Datum.lt t.beginn fensterBeginn then fensterBeginn else t.beginn
  let ende := (von.plusJahre 3)
  Datum.le ende t.danach && Datum.le ende inkrafttreten

/-- LGBl Nr 60/2001 Art II Abs 4: Sind Ansuchen und Berufspraxis für die Geltung als Schluchtenführer erfüllt? `true` sagt nur das;
die Bescheinigungen und die Anhörung des Verbandes, die die Bestimmung außerdem verlangt, sind nicht geprüft. Das Inkrafttreten ist der 1. August 2001; das
Ansuchen muss bis zum 31. Dezember 2001 gestellt sein (ein Montag, eine Verschiebung stellt sich nicht). `false`: nach diesen Angaben greift die Regel nicht. -/
def schluchtKraftPraxis (antrag : Datum) (t : Taetigkeit) : Bool :=
  Datum.le antrag ⟨2001, 12, 31⟩ && dreiJahreImFenster ⟨2001, 8, 1⟩ t

/-- Ansuchen bis Jahresende und drei Jahre im Fenster, beide Grenzen. -/
theorem schlucht_praxis_grenzen :
    schluchtKraftPraxis ⟨2001, 12, 31⟩ ⟨⟨1998, 8, 1⟩, ⟨2001, 8, 1⟩⟩ = true ∧
    schluchtKraftPraxis ⟨2002, 1, 1⟩ ⟨⟨1998, 8, 1⟩, ⟨2001, 8, 1⟩⟩ = false ∧
    schluchtKraftPraxis ⟨2001, 9, 1⟩ ⟨⟨1998, 8, 2⟩, ⟨2001, 8, 1⟩⟩ = false ∧
    schluchtKraftPraxis ⟨2001, 9, 1⟩ ⟨⟨1996, 8, 1⟩, ⟨1999, 8, 1⟩⟩ = true ∧
    schluchtKraftPraxis ⟨2001, 9, 1⟩ ⟨⟨1993, 1, 1⟩, ⟨1999, 7, 31⟩⟩ = false := by decide

/-- LGBl Nr 12/2010 Art II Abs 4: Sind Ansuchen und Berufspraxis für die Geltung als Bergwanderführer erfüllt (die Nachweise sind nicht
geprüft)? `inkrafttreten` ist der Tag des Inkrafttretens der Novelle (der
der Kundmachung folgende Monatserste; er ist Eingabe); das Ansuchen muss ‚bis sechs Monate ab Inkrafttreten‘
gestellt sein (zitiert im Dateikopf). Ob ein Ende an einem freien Tag rückt, ist offen (`Grundlagen/Fristende`). -/
def wanderKraftPraxis (inkrafttreten antrag : Datum) (t : Taetigkeit) : Wertung :=
  if dreiJahreImFenster inkrafttreten t then rechtzeitigAvgOderArt5 (inkrafttreten.plusMonate 6) antrag else .nein

/-- Sechs Monate ab einem für das Beispiel angenommenen Inkrafttreten am 1. März 2010: Ende am Mittwoch, 1. September 2010. -/
theorem wander_praxis_grenzen :
    wanderKraftPraxis ⟨2010, 3, 1⟩ ⟨2010, 9, 1⟩ ⟨⟨2006, 1, 1⟩, ⟨2010, 1, 1⟩⟩ = .ja ∧
    wanderKraftPraxis ⟨2010, 3, 1⟩ ⟨2010, 9, 2⟩ ⟨⟨2006, 1, 1⟩, ⟨2010, 1, 1⟩⟩ = .nein ∧
    wanderKraftPraxis ⟨2010, 3, 1⟩ ⟨2010, 4, 1⟩ ⟨⟨2008, 1, 1⟩, ⟨2010, 1, 1⟩⟩ = .nein := by decide

end AustrianLawLean.KtnBSFG.Wanderfuehrer
