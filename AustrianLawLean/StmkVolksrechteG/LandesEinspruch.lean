import AustrianLawLean.StmkVolksrechteG.GemeindeAbstimmung

/-!
# Steiermärkisches Volksrechtegesetz, Landesebene: Volksbegehren und Initiative, Einleitungsantrag, Einspruch

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 14 `LST40008983`, § 15 `LST40008984`, § 16 `LST40008985`, § 17 `LST40021354`,
§ 18 `LST40008987`, § 34 `LST40009003`, § 35 `LST40009004`, § 37 `LST40009006`, § 38 `LST40009007`, § 79 `LST40009047`,
§ 80 `LST40009048`, § 190 `LST40009153`.

Wortlaut (Auszug):

* § 15 Abs 3: „Eine Initiative liegt vor, wenn sie von mindestens 85.000 der für die Wahl zum Landtag Stimmberechtigten unterstützt wird.“
* § 15 Abs 4: „Eine Initiative für einen politischen Bezirk liegt vor, wenn sie von mindestens 20 v.H. oder 10.000 der für die Wahl zum Landtag
  Stimmberechtigten unterstützt wird, die im betroffenen politischen Bezirk ihren Hauptwohnsitz haben.“
* § 16 Abs 1: „Der Antrag muß von mindestens 1700 der für die Wahl zum Landtag Stimmberechtigten unterzeichnet sein.“
* § 16 Abs 2: „Der Antrag muß von mindestens 8500 der für die Wahl zum Landtag Stimmberechtigten unterzeichnet sein.“
* § 16 Abs 3: „Der Antrag muß von mindestens 2 v.H. oder 1000 der für die Wahl zum Landtag Stimmberechtigten unterzeichnet sein, die im
  betroffenen politischen Bezirk ihren Hauptwohnsitz haben.“
* § 34 Abs 1: „Innerhalb von vier Wochen nach Verlautbarung des Ergebnisses kann wegen Unrichtigkeit in der Ermittlung des Ergebnisses und
  wegen Rechtswidrigkeit des Verfahrens bei der Landeswahlbehörde Einspruch erhoben werden.“
* § 37 Abs 2: „Der Landtag hat das Volksbegehren innerhalb eines Jahres zu behandeln und jedenfalls darüber zu beschließen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Laut RIS gelten § 14, § 18, § 34, § 35, § 37, § 38, § 79 und § 80 in dieser Form seit
1. Jänner 1987, § 15 seit 19. Oktober 1995, § 16 seit 14. Oktober 2005, § 17 seit 1. September 2017. Die mit `…Ab` gekennzeichneten
Funktionen geben davor `none`; die übrigen rechnen nach der heutigen Fassung. § 193a (Übergang zur Novelle LGBl. Nr. 94/2005) betrifft
nur Volksabstimmungen, die am 14. Oktober 2005 liefen.

## Lesarten

* **„mindestens 20 v.H. oder 10.000“ (§ 15 Abs 4) und „2 v.H. oder 1000“ (§ 16 Abs 3):** Eines von beiden genügt, also gilt die kleinere
  Zahl; der Hundertsatz wird aufgerundet („mindestens“). Vom betroffenen Bezirk aus gerechnet.
* **Fristen:** wie im Modul `Volksrechte` (§ 190 mit §§ 32, 33 AVG; `binnen`). Frühjahr 2020: `offen` statt `nein`.
* **Einspruch (§ 34, § 79):** Ein Einspruch vor der Verlautbarung ist `offen`.
* **Jahresfrist des Landtages (§ 37 Abs 2):** Der Text nennt keinen Beginn; gerechnet wird ab der Vorlage an den Landtag (Abs 1). Ein
  Beschluss davor ist `offen`. Der Landtag ist keine Behörde eines Verwaltungsverfahrens, die Unterbrechung im Frühjahr 2020 wird
  nicht angewandt (Lesart). Eine Rechtsfolge der Fristüberschreitung nennt das Gesetz nicht.
* **Nachreichung (§ 18 Abs 3, sechs Wochen):** gleichlautend mit § 119 Abs 3 für die Gemeinde; `ergaenzungZulaessig` wird übernommen,
  der Ausschluss anderer Mängel stützt sich dort auf eine Entscheidung zu § 119 und ist hier **Analogie**.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: ‚VolksrechteG Stmk 1986‘ bei Vwgh (Rechtssätze, alle 12 Treffer gesehen) und Lvwg (21 Treffer), am
28. Dezember 2026 bei Vfgh und Justiz (null Treffer).
Kein Treffer betrifft §§ 14 bis 18, 34 bis 38, 79 oder 80.

## Nicht modelliert

* § 16 Abs 4 (Identitätsnachweis, Anmerkung in der Wählerevidenz), § 16 Abs 6 (Adressat), § 17 Abs 1, 3 und 4 (Form der Listen),
  § 18 Abs 2 (Zustellung), § 34 Abs 1 Satz 2 (Vorlage), § 35 Abs 1 und 2 (Begründung, Richtigstellung), § 37 Abs 1 (unverzüglich),
  § 38 Abs 1 und 2 (Verständigung, Zustellung), § 39, § 80 Abs 1 und 2.
* Ob ein Gegenstand in den selbständigen Wirkungsbereich fällt und ob er eine bestimmte Person betrifft, sind Eingaben.

* @nicht-modelliert 20000542/p14/abs3: im Modul `Volksrechte` (`volksbegehrenVorliegt`).
* @nicht-modelliert 20000542/p16/abs6: Adressat des Antrags.
* @nicht-modelliert 20000542/p18/abs2: Zustellung und Anschlag der Entscheidung.
* @nicht-modelliert 20000542/p17/abs1: Form der einzelnen Eintragung.
* @nicht-modelliert 20000542/p17/abs3: Kopf der Antragslisten, wie § 16 Abs 1 lit c und Abs 2 lit c.
* @nicht-modelliert 20000542/p17/abs4: kostenlose Formulare.
* @nicht-modelliert 20000542/p35/abs1: Zuständigkeit der Landesregierung und Begründung.
* @nicht-modelliert 20000542/p35/abs2: Richtigstellung eines Ermittlungsfehlers.
* @nicht-modelliert 20000542/p37/abs1: Vorlage „unverzüglich“ ohne Zahl.
* @nicht-modelliert 20000542/p38/abs1: „rechtzeitig“ verständigen, ohne Zahl.
* @nicht-modelliert 20000542/p38/abs2: Zustellung des Beschlusses.
* @nicht-modelliert 20000542/p80/abs1: Zuständigkeit der Landesregierung und Begründung.
* @nicht-modelliert 20000542/p80/abs2: Richtigstellung eines Ermittlungsfehlers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 18, 34, 35, 37, 38, 79, 80 Stmk VolksrechteG (Landesebene) | `stmkvolksrechteg_einleitung_grenzen`, `bezirk_nie_ueber_hoechstzahl`, `einspruch_land_grenzen`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Gegenstand und Form (§§ 14, 15) -/

/-- § 14 Abs 1: Volksbegehren verlangt Erlass, Änderung oder Aufhebung eines Landesgesetzes; konkrete Personalfragen, Wahlen und
    Entscheidungen über bestimmte Personen sind ausgeschlossen.
    @key 20000542/p14/abs1 -/
def volksbegehrenGegenstand (landesgesetz personenOderWahl : Wertung) : Wertung :=
  Wertung.und landesgesetz (Wertung.nicht personenOderWahl)

/-- § 14 Abs 2: Form eines Gesetzesentwurfs mit Begründung, Aufstellung der Gesamtbelastung und Begründung der Notwendigkeit.
    @key 20000542/p14/abs2 -/
def volksbegehrenForm (gesetzesentwurf begruendung aufstellung notwendigkeit : Bool) : Bool :=
  gesetzesentwurf && begruendung && aufstellung && notwendigkeit

/-- § 15 Abs 1: Maßnahmen im selbständigen Wirkungsbereich des Landes, im Interesse des ganzen Landes oder einzelner politischer
    Bezirke; keine Personalfragen, Wahlen oder Entscheidungen über bestimmte Personen.
    @key 20000542/p15/abs1 -/
def initiativeLandGegenstand (selbstaendig interesseLandOderBezirk personenOderWahl : Wertung) : Wertung :=
  Wertung.und selbstaendig (Wertung.und interesseLandOderBezirk (Wertung.nicht personenOderWahl))

/-- § 15 Abs 2: Form (Anregung oder Vorlage) wie in § 116 Abs 3 für die Gemeinde.
    @key 20000542/p15/abs2 -/
theorem initiative_form_land (b a n : Bool) :
    initiativeFormErfuellt .anregung b a n = b ∧ initiativeFormErfuellt .vorlage b a n = (b && a && n) := by
  cases b <;> cases a <;> cases n <;> decide

/-! ## Unterstützungen (§ 15 Abs 3 und 4) -/

/-- Zwanzig vom Hundert, aufgerundet. -/
def zwanzigProzent (stimmberechtigte : Nat) : Nat := (stimmberechtigte + 4) / 5

/-- § 15 Abs 4 (ebenso § 82 Abs 4 lit b und § 84 Abs 2): 20 v.H. oder 10.000 der Stimmberechtigten mit Hauptwohnsitz im Bezirk, die
    kleinere Zahl genügt (Lesart).
    @key 20000542/p15/abs4 -/
def bezirkSchwelle (stimmberechtigteImBezirk : Nat) : Nat := Nat.min (zwanzigProzent stimmberechtigteImBezirk) 10000

/-- § 15 Abs 3: Initiative ab 85.000 Stimmberechtigten.
    @key 20000542/p15/abs3 -/
def initiativeLandVorliegt (unterstuetzer : Nat) : Bool := decide (85000 ≤ unterstuetzer)

/-- § 15 Abs 4: Initiative für einen Bezirk. Ohne Stimmberechtigte oder mit mehr Unterstützern als Stimmberechtigten ist die Eingabe
    unmöglich (`none`). -/
def initiativeBezirkVorliegt (stimmberechtigteImBezirk unterstuetzer : Nat) : Option Bool :=
  if stimmberechtigteImBezirk = 0 ∨ stimmberechtigteImBezirk < unterstuetzer then none
  else some (decide (bezirkSchwelle stimmberechtigteImBezirk ≤ unterstuetzer))

/-- Die Bezirksschwelle liegt nie über 10.000 und nie über einem Fünftel (aufgerundet) der Stimmberechtigten im Bezirk. -/
theorem bezirk_nie_ueber_hoechstzahl (n : Nat) : bezirkSchwelle n ≤ 10000 ∧ 5 * bezirkSchwelle n ≤ n + 4 := by
  refine ⟨Nat.min_le_right _ _, ?_⟩
  have h : bezirkSchwelle n ≤ zwanzigProzent n := Nat.min_le_left _ _
  unfold zwanzigProzent at h
  omega

example : bezirkSchwelle 60000 ≤ 10000 ∧ 5 * bezirkSchwelle 60000 ≤ 60004 := bezirk_nie_ueber_hoechstzahl 60000

/-- Ab 50.000 Stimmberechtigten im Bezirk genügen 10.000. -/
theorem grosser_bezirk (n : Nat) (h : 50000 ≤ n) : bezirkSchwelle n = 10000 := by
  unfold bezirkSchwelle zwanzigProzent
  exact Nat.min_eq_right (by omega)

example : bezirkSchwelle 80000 = 10000 := grosser_bezirk 80000 (by omega)

/-! ## Einleitungsantrag (§§ 16 bis 18) -/

/-- § 16 Abs 1 bis 3: wofür der Einleitungsantrag gestellt wird. -/
inductive Einleitung where
  | volksbegehren
  | initiative
  | bezirksinitiative (stimmberechtigteImBezirk : Nat)
  deriving DecidableEq, Repr

/-- § 16 Abs 3: 2 v.H. (aufgerundet) oder 1000, die kleinere Zahl genügt (Lesart).
    @key 20000542/p16/abs3 -/
def bezirkEinleitungSchwelle (stimmberechtigteImBezirk : Nat) : Nat := Nat.min ((stimmberechtigteImBezirk + 49) / 50) 1000

/-- § 16 Abs 1 bis 3: nötige Unterschriften für den Antrag.
    @key 20000542/p16/abs1
    @key 20000542/p16/abs2 -/
def einleitungSchwelle : Einleitung → Nat
  | .volksbegehren => 1700
  | .initiative => 8500
  | .bezirksinitiative n => bezirkEinleitungSchwelle n

/-- § 16: genug Unterschriften; bei der Bezirksinitiative ohne Stimmberechtigte oder mit mehr Unterschriften als Stimmberechtigten `none`. -/
def einleitungGenug (e : Einleitung) (unterschriften : Nat) : Option Bool :=
  match e with
  | .bezirksinitiative n =>
    if n = 0 ∨ n < unterschriften then none else some (decide (bezirkEinleitungSchwelle n ≤ unterschriften))
  | e => some (decide (einleitungSchwelle e ≤ unterschriften))

/-- § 16 Abs 1 lit a bis c, Abs 2 lit a bis c und Abs 3 Satz 1: Inhalt des Antrags. `text` ist der Gesetzesentwurf bzw. die Initiative;
    `aufstellungBegruendet` die Aufstellung der Gesamtbelastung samt Begründung der Notwendigkeit; `bezirkBezeichnet` zählt nur bei der
    Bezirksinitiative.
    @key 20000542/p16/abs1
    @key 20000542/p16/abs2 -/
def einleitungInhalt (e : Einleitung) (form : Initiativform) (text begruendung aufstellungBegruendet bezirkBezeichnet : Bool) : Bool :=
  text && begruendung &&
    match e with
    | .volksbegehren => aufstellungBegruendet
    | .initiative => decide (form = .anregung) || aufstellungBegruendet
    | .bezirksinitiative _ => (decide (form = .anregung) || aufstellungBegruendet) && bezirkBezeichnet

theorem einleitung_inhalt_grenzen :
    einleitungInhalt .volksbegehren .anregung true true false false = false ∧
    einleitungInhalt .volksbegehren .vorlage true true true false = true ∧
    einleitungInhalt .volksbegehren .vorlage false true true false = false ∧
    einleitungInhalt .volksbegehren .vorlage true false true false = false ∧
    einleitungInhalt .initiative .anregung true true false false = true ∧
    einleitungInhalt .initiative .vorlage true true false false = false ∧
    einleitungInhalt (.bezirksinitiative 30000) .anregung true true false false = false ∧
    einleitungInhalt (.bezirksinitiative 30000) .anregung true true false true = true := by decide

/-- § 16 Abs 5: ein Zustellungsbevollmächtigter und ein Stellvertreter, beide stimmberechtigt und zwei verschiedene Personen.
    @key 20000542/p16/abs5 -/
def bevollmaechtigteBenannt (bevollmaechtigter stellvertreter verschieden : Bool) : Bool :=
  bevollmaechtigter && stellvertreter && verschieden

/-- § 16 Abs 4 Satz 3: die Stimmrechtsbestätigung ist auszustellen, wenn die Person in der Wählerevidenz steht und bei der Ausstellung
    zum Landtag wahlberechtigt ist.
    @key 20000542/p16/abs4 -/
def bestaetigungAuszustellen (inEvidenz wahlberechtigt : Bool) : Bool := inEvidenz && wahlberechtigt

/-- § 17 Abs 2: Mehrfacheintragungen zählen einmal (ebenso § 85 Abs 2).
    @key 20000542/p17/abs2 -/
theorem antragslisten_mehrfach_einmal : unterstuetzungen [7, 7, 8] = 2 := by decide

/-- § 18 Abs 1: Entscheidung der Landesregierung über den Einleitungsantrag innerhalb von vier Wochen.
    @key 20000542/p18/abs1 -/
theorem einleitung_entscheidung_grenze :
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- § 18 Abs 3: ein Antrag, dem nur aus formalen Gründen Unterstützungen fehlen, darf durch den Zustellungsbevollmächtigten binnen sechs
    Wochen wieder eingebracht werden; bei anderen Mängeln nicht (**Analogie** zu § 119 Abs 3).
    @key 20000542/p18/abs3 -/
theorem einleitung_nachreichen :
    ergaenzungZulaessig .ja true ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .ja ∧
    ergaenzungZulaessig .ja true ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ = .nein ∧
    ergaenzungZulaessig .nein true ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .nein ∧
    ergaenzungZulaessig .ja false ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .nein := by decide +kernel

/-! ## Einspruch (§§ 34, 35, 79, 80) -/

/-- Auf wessen Verlangen das Verfahren geführt wurde (§ 79 Abs 2, § 107 Abs 2). -/
inductive Grundlage where
  | landesbuerger
  | landtag
  | drittelLandtag
  | landesregierung
  | gemeinden
  deriving DecidableEq, Repr

/-- Wer Einspruch erhebt: Stimmberechtigte (mit ihrer Zahl), der Zustellungsbevollmächtigte, der Landtag, das Drittel seiner
    Mitglieder oder die zustellungsbevollmächtigte Gemeinde. -/
inductive Einsprecher where
  | stimmberechtigte (zahl : Nat)
  | bevollmaechtigter
  | landtag
  | drittelLandtag
  | gemeinde
  deriving DecidableEq, Repr

/-- § 34 Abs 2 (Volksbegehren und Initiative): 200 Stimmberechtigte oder der Zustellungsbevollmächtigte.
    @key 20000542/p34/abs2 -/
def einspruchBegehrenLegitimiert : Einsprecher → Bool
  | .stimmberechtigte n => decide (200 ≤ n)
  | .bevollmaechtigter => true
  | _ => false

/-- § 79 Abs 2 (Volksabstimmung): 200 Stimmberechtigte; dazu je nach Grundlage der Zustellungsbevollmächtigte (Antrag von Landesbürgern),
    der Landtag (sein Beschluss) oder die zustellungsbevollmächtigte Gemeinde (Antrag von Gemeinden).
    @key 20000542/p79/abs2 -/
def einspruchAbstimmungLegitimiert : Einsprecher → Grundlage → Bool
  | .stimmberechtigte n, _ => decide (200 ≤ n)
  | .bevollmaechtigter, .landesbuerger => true
  | .landtag, .landtag => true
  | .gemeinde, .gemeinden => true
  | _, _ => false

/-- § 34 Abs 1, § 79 Abs 1 (ebenso § 107 Abs 1): binnen vier Wochen nach der Verlautbarung; davor `offen`.
    @key 20000542/p34/abs1
    @key 20000542/p79/abs1 -/
def einspruchFrist (verlautbarung einspruch : Datum) : Wertung :=
  if Datum.le verlautbarung einspruch then binnen verlautbarung 28 einspruch else .offen

/-- § 34: Einspruch gegen das Ergebnis eines Volksbegehrens oder einer Initiative. -/
def einspruchBegehren (wer : Einsprecher) (verlautbarung einspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (einspruchBegehrenLegitimiert wer)) (einspruchFrist verlautbarung einspruch)

/-- § 79: Einspruch gegen das Ergebnis einer Volksabstimmung. -/
def einspruchAbstimmung (wer : Einsprecher) (g : Grundlage) (verlautbarung einspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (einspruchAbstimmungLegitimiert wer g)) (einspruchFrist verlautbarung einspruch)

/-- § 35 Abs 3 und § 80 Abs 3: aufgehoben wird nur, soweit die Rechtswidrigkeit auf das Ergebnis von Einfluss sein konnte.
    @key 20000542/p35/abs3
    @key 20000542/p80/abs3 -/
theorem aufhebung_nur_mit_einfluss (w : Wertung) : verfahrenAufzuheben w .nein = .nein := by
  cases w <;> decide

/-! ## Landtag (§§ 37, 38) -/

/-- § 37 Abs 2: Behandlung und Beschluss innerhalb eines Jahres ab `vorlage` (Lesart).
    @key 20000542/p37/abs2 -/
def landtagRechtzeitig (vorlage beschluss : Datum) : Wertung :=
  if vorlage.jahr < 2000 ∨ Datum.lt beschluss vorlage then .offen
  else Wertung.ofBool (Datum.le beschluss (fristende (Datum.plusMonate vorlage 12)))

/-- § 38 Abs 3: Äußerung des Zustellungsbevollmächtigten innerhalb von drei Wochen nach der Beschlussfassung, wie in § 123 Abs 2 für die
    Gemeinde (`aeusserungRechtzeitig`).
    @key 20000542/p38/abs3 -/
theorem aeusserung_land_grenze :
    aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja ∧ aeusserungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = .nein := by
  decide +kernel

/-! ## Fassungsgrenzen -/

/-- § 15 Abs 3 in der Fassung seit 19. Oktober 1995. -/
def initiativeLandVorliegtAb (stichtag : Datum) (unterstuetzer : Nat) : Option Bool :=
  mitFassung ⟨1995, 10, 19⟩ stichtag (initiativeLandVorliegt unterstuetzer)

/-- § 16 in der Fassung seit 14. Oktober 2005. -/
def einleitungGenugAb (stichtag : Datum) (e : Einleitung) (unterschriften : Nat) : Option Bool :=
  (mitFassung ⟨2005, 10, 14⟩ stichtag (einleitungGenug e unterschriften)).join

/-! ## Grenzfälle -/

theorem stmkvolksrechteg_einleitung_grenzen :
    einleitungGenug .volksbegehren 1700 = some true ∧ einleitungGenug .volksbegehren 1699 = some false ∧
    einleitungGenug .initiative 8500 = some true ∧ einleitungGenug .initiative 8499 = some false ∧
    einleitungGenug (.bezirksinitiative 30000) 600 = some true ∧ einleitungGenug (.bezirksinitiative 30000) 599 = some false ∧
    einleitungGenug (.bezirksinitiative 90000) 1000 = some true ∧ einleitungGenug (.bezirksinitiative 90000) 999 = some false ∧
    einleitungGenug (.bezirksinitiative 30001) 601 = some true ∧ einleitungGenug (.bezirksinitiative 30001) 600 = some false ∧
    einleitungGenug (.bezirksinitiative 0) 0 = none ∧ einleitungGenug (.bezirksinitiative 100) 101 = none ∧
    einleitungGenugAb ⟨2005, 10, 13⟩ .volksbegehren 1700 = none ∧ einleitungGenugAb ⟨2005, 10, 14⟩ .volksbegehren 1700 = some true := by
  decide +kernel

theorem initiative_land_grenzen :
    initiativeLandVorliegt 85000 = true ∧ initiativeLandVorliegt 84999 = false ∧
    initiativeBezirkVorliegt 30000 6000 = some true ∧ initiativeBezirkVorliegt 30000 5999 = some false ∧
    initiativeBezirkVorliegt 30001 6001 = some true ∧ initiativeBezirkVorliegt 30001 6000 = some false ∧
    initiativeBezirkVorliegt 80000 10000 = some true ∧ initiativeBezirkVorliegt 80000 9999 = some false ∧
    initiativeBezirkVorliegt 0 0 = none ∧ initiativeBezirkVorliegt 5 6 = none ∧
    initiativeLandVorliegtAb ⟨1995, 10, 18⟩ 85000 = none ∧ initiativeLandVorliegtAb ⟨1995, 10, 19⟩ 85000 = some true := by
  decide +kernel

theorem einleitung_voraussetzungen :
    volksbegehrenGegenstand .ja .nein = .ja ∧ volksbegehrenGegenstand .ja .ja = .nein ∧ volksbegehrenGegenstand .nein .nein = .nein ∧
    volksbegehrenForm true true true true = true ∧ volksbegehrenForm false true true true = false ∧
    volksbegehrenForm true false true true = false ∧ volksbegehrenForm true true false true = false ∧
    volksbegehrenForm true true true false = false ∧
    initiativeLandGegenstand .ja .ja .nein = .ja ∧ initiativeLandGegenstand .ja .nein .nein = .nein ∧
    initiativeLandGegenstand .nein .ja .nein = .nein ∧ initiativeLandGegenstand .ja .ja .ja = .nein ∧
    bevollmaechtigteBenannt true true true = true ∧ bevollmaechtigteBenannt false true true = false ∧
    bevollmaechtigteBenannt true false true = false ∧ bevollmaechtigteBenannt true true false = false ∧
    bestaetigungAuszustellen true true = true ∧ bestaetigungAuszustellen false true = false ∧
    bestaetigungAuszustellen true false = false := by decide

theorem einspruch_land_grenzen :
    einspruchBegehren (.stimmberechtigte 200) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchBegehren (.stimmberechtigte 200) ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    einspruchBegehren (.stimmberechtigte 199) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchBegehren .bevollmaechtigter ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchBegehren .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung (.stimmberechtigte 200) .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchAbstimmung (.stimmberechtigte 199) .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung .bevollmaechtigter .landesbuerger ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchAbstimmung .bevollmaechtigter .gemeinden ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung .landtag .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchAbstimmung .landtag .landesbuerger ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung .gemeinde .gemeinden ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    einspruchAbstimmung .gemeinde .landtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung .drittelLandtag .drittelLandtag ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein ∧
    einspruchAbstimmung (.stimmberechtigte 200) .landtag ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen := by
  decide +kernel

theorem landtag_jahr_grenze :
    landtagRechtzeitig ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = .ja ∧ landtagRechtzeitig ⟨2027, 1, 4⟩ ⟨2028, 1, 5⟩ = .nein ∧
    landtagRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧ landtagRechtzeitig ⟨1999, 1, 4⟩ ⟨1999, 2, 3⟩ = .offen ∧
    landtagRechtzeitig ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .ja := by decide +kernel

end AustrianLawLean.StmkVolksrechteG
