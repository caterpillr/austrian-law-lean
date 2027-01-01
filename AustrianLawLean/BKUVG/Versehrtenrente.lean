import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.ASVG.Rentenaenderung183

/-!
# Beamten-Kranken- und Unfallversicherung: Versehrtenrente, Zusatzrente, Kinderzuschuss und Abfindung (§§ 95, 101, 103, 104, 105 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 95 (`NOR12095575`), § 101 (`NOR12095587`), § 103 (`NOR12095589`), § 104 (`NOR40016206`), § 105 (`NOR40151015`). Personenkreis: nach diesem Gesetz Unfallversicherte; für § 1 Abs 1 Z 25 bis 37 gilt nach § 117 das ASVG.

Zitate:
* **§ 101 Abs 1:** „Anspruch auf Versehrtenrente besteht, wenn die Erwerbsfähigkeit des Versehrten durch die Folgen eines Dienstunfalles oder einer Berufskrankheit über drei Monate nach dem Eintritt des Versicherungsfalles hinaus um mindestens 20 v. H. vermindert ist;
  die Versehrtenrente gebührt für die Dauer der Minderung der Erwerbsfähigkeit um mindestens 20 v. H.“
* **§ 101 Abs 2:** „Wegen einer Berufskrankheit im Sinne des § 92 Abs. 3 besteht nur dann Anspruch auf Versehrtenrente, wenn die dadurch bewirkte Minderung der Erwerbsfähigkeit über drei Monate nach dem Eintritt des Versicherungsfalles hinaus mindestens 50 v. H. beträgt.“
* **§ 103 Abs 2:** „Als Rente ist zu gewähren, solange der Versehrte infolge des Dienstunfalles oder der Berufskrankheit 1. völlig erwerbsunfähig ist, 66⅔ v. H. der Bemessungsgrundlage (Vollrente); 2. teilweise erwerbsunfähig ist, der dem Grad seiner Erwerbsfähigkeitsminderung
  entsprechende Hundertsatz der Vollrente (Teilrente).“
* **§ 103 Abs 3:** „Versehrte, die Anspruch auf eine Versehrtenrente von mindestens 50 v. H. oder auf mehrere Versehrtenrenten nach diesem oder einem anderen Bundesgesetz haben, deren Hundertsätze zusammen die Zahl 50 erreichen, gelten als Schwerversehrte.“
* **§ 104 Abs 1:** „Schwerversehrten (§ 103 Abs. 3) gebührt eine Zusatzrente 1. bei einer unter 70% verminderten Erwerbsfähigkeit in der Höhe von 20%, 2. bei einer um zumindest 70% verminderten Erwerbsfähigkeit in der Höhe von 50% ihrer Versehrtenrente oder der Summe ihrer Versehrtenrenten.“
* **§ 105 Abs 1 (Auszug):** „Schwerversehrten wird für jedes Kind bis zum vollendeten 18. Lebensjahr ein Kinderzuschuß im Ausmaß von 10 v. H. der Versehrtenrente gewährt. […] Der sich aus der Summe von Versehrtenrente und Zusatzrente (§ 104) ergebende Betrag des Kinderzuschusses darf
  den Betrag von 76,31 € nicht übersteigen. Die Rente und die Kinderzuschüsse dürfen zusammen die Bemessungsgrundlage nicht übersteigen.“
* **§ 95 Abs 1 Satz 1:** „Versehrtenrenten von nicht mehr als 25 v. H. der Vollrente (§ 103 Abs. 2 Z. 1) können mit Zustimmung des Versehrten durch Gewährung eines dem Werte der Rente entsprechenden Kapitals abgefunden werden.“
* **§ 95 Abs 2:** „Auf Antrag des Anspruchsberechtigten kann die Versicherungsanstalt auch eine Versehrtenrente von mehr als 25 v. H. der Vollrente ganz oder teilweise mit dem dem Werte der Rente oder des Rententeiles entsprechenden Kapital abfinden, wenn die Verwendung des
  Abfindungsbetrages zum Zwecke der wirtschaftlichen Sicherung des Versehrten gewährleistet erscheint.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §101"`, `"B-KUVG §103"`, `"B-KUVG §95"`, `"B-KUVG §104"` und `"B-KUVG §105"` beim Verwaltungsgerichtshof und beim Obersten Gerichtshof: keine Treffer. Die Höhe der Rente ist Rechenregel des Gesetzes; der Grad der Minderung der Erwerbsfähigkeit ist Eingabe (Sachverständigenfrage).

## Befunde

* **Die Rente beginnt bei 20 v. H., bei Berufskrankheiten nach § 92 Abs 3 erst bei 50 v. H. (`berufskrankheit_schwelle_50`):** Wer nach drei Monaten noch um 20 v. H. in der Erwerbsfähigkeit gemindert ist, bekommt eine Versehrtenrente; bei einer Berufskrankheit nach § 92 Abs 3 braucht es 50 v. H.
* **Vollrente ist zwei Drittel der Bemessungsgrundlage (`vollrente_zwei_drittel`):** 66⅔ v. H. der Bemessungsgrundlage, die Teilrente der entsprechende Hundertsatz davon (`teilrente_hoechstens_vollrente`).
* **Rente und Zusatzrente übersteigen die Bemessungsgrundlage nie (`rente_plus_zusatz_hoechstens_bemessungsgrundlage`):** Zwei Drittel mal anderthalb ist eins. Der Kinderzuschuss wird auf den Rest bis zur Bemessungsgrundlage begrenzt (`gesamt_hoechstens_bemessungsgrundlage`).
* **Zusatzrente und Kinderzuschuss gibt es nur für Schwerversehrte (`ohne_schwerversehrtheit_kein_zusatz`):** Unter 50 v. H. gibt es beides nicht.
* **Eine Rente mit 25 v. H. kann mit Zustimmung abgefunden werden, eine höhere nur auf Antrag und bei gesicherter Verwendung (`abfindung_bis_25`, `abfindung_ueber_25`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `teilrente_monoton`, `rente_plus_zusatz_hoechstens_bemessungsgrundlage`, `gesamt_hoechstens_bemessungsgrundlage` und die Beispiele.

**Annahmen und Lesarten:**
* Rundung: Das Modell rundet die Vollrente (zwei Drittel der Bemessungsgrundlage) auf Cent ab, ebenso die Teilrente, die Zusatzrente und den Kinderzuschuss je Kind (jede Stufe einzeln); der Wortlaut sagt nichts zur Rundung (Lesart).
* **Kinderzuschuss je Kind (Lesart):** § 105 Abs 1 sagt „für jedes Kind“ 10 v. H. und „darf den Betrag von 76,31 € nicht übersteigen“. Der Wortlaut lässt offen, ob die Obergrenze für jedes Kind oder für alle Kinderzuschüsse zusammen gilt; das Modell liest sie je Kind (Lesart, auch in Frage und Fall so ausgewiesen). Der Betrag steht nicht in der Anpassungsverordnung BGBl. II Nr. 263/2025 und § 105 ist unverändert; eine Anpassung des Betrags ist im RIS nicht zu finden. **Issue #157, teilweise:** Eine Entscheidung, die die Obergrenze behandelt, ist nicht gefunden (OGH, VwGH; auch zur Parallelnorm § 207 Abs 1 ASVG mit gleichem Wortlaut, Analogie; RS0083720 betrifft § 207 Abs 2 ASVG, die Antragstellung). **Praxis (Nachtrag, 23. 12. 2026):** Die genannte frühere Suche übersah Entscheidungen, die Beträge zusprechen, ohne die Frage zu behandeln. Eine Suche in den Entscheidungstexten nach ‚Kinderzuschuss UND Versehrtenrente UND Zusatzrente‘ findet OGH 10 Ob S 113/06z (ECLI:AT:OGH0002:2006:010OBS00113.06Z.0817.000): Der Spruch gibt für zwei Kinder je 60,77 Euro, zusammen mehr als 76,31 Euro, was mit einem gemeinsamen Höchstbetrag nicht möglich ist. OGH 10 Ob S 314/01a (ECLI:AT:OGH0002:2001:010OBS00314.01A.1030.000) zeigt dasselbe in Schilling, wenn sich beim Wegfall eines Kindes die Rente nicht ändert (`Praxisfaelle/ASVGKinderzuschuss.lean`). Beide Sachen sind solche der Unfallversicherung nach dem ASVG; die Übertragung auf § 105 B-KUVG ist eine Analogie. Ein Wortlautargument innerhalb des § 105 Abs 1 (kein Rechtssatz, Lesart): Der dritte Satz begrenzt den „Betrag des Kinderzuschusses“ in der Einzahl, der vierte Satz nennt für die Summe ausdrücklich „die Kinderzuschüsse“ in der Mehrzahl (und der erste Satz gewährt „für jedes Kind“ „ein Kinderzuschuß“); das stützt die Lesart je Kind, entscheidet sie aber nicht. **Offen.**
* Die Kürzung nach dem letzten Satz („Die Rente und die Kinderzuschüsse dürfen zusammen die Bemessungsgrundlage nicht übersteigen“) trifft im Modell die Kinderzuschüsse insgesamt, nicht die Rente (Lesart).
* Der Hundertsatz des § 104 richtet sich im Modell nach der Minderung der Erwerbsfähigkeit der einen Rente (nicht nach der Summe mehrerer Renten).
* Die Bemessungsgrundlage (§ 93) ist Eingabe in Cent je Monat; der Grad der Minderung der Erwerbsfähigkeit in ganzen Hundertsteln (v. H., höchstens 100).
* „Über drei Monate nach dem Eintritt des Versicherungsfalles hinaus“ ist ein Wahrheitswert als Eingabe von `entscheidung`, keine Fristberechnung.

## Nicht modelliert

* @nicht-modelliert 10008215/p95/abs1/satz2: Die Höhe des Abfindungskapitals bestimmt eine Verordnung; sie ist nicht gelesen.
* @nicht-modelliert 10008215/p104/abs2: Die Bestimmungen über die Versehrtenrenten gelten für die Zusatzrente entsprechend (Anfall, Ruhen, Neufeststellung); die Funktionen dazu rechnen die Summe nicht getrennt.
* Berufskrankheiten im Einzelnen (§ 92, `BKUVG.UvAllgemein`), Anfall, Ruhen, vorläufige Rente, Gesamtrente, Versehrtengeld (`BKUVG.UvRenten`) und Neufeststellung (`BKUVG.UvBemessung`).
* Die Höhe der Zusatzrente bei mehreren Renten rechnet nur die Summe der Grade (`ASVG.Versehrtenrente.zusatzrente`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95, 101, 103, 104, 105 B-KUVG (Versehrtenrente, Zusatzrente, Kinderzuschuss, Abfindung) | `vollrente_zwei_drittel`, `teilrente_hoechstens_vollrente`, `rente_plus_zusatz_hoechstens_bemessungsgrundlage`, `gesamt_hoechstens_bemessungsgrundlage`, `ohne_schwerversehrtheit_kein_zusatz`, `kinderzuschuss_gedeckelt`, `berufskrankheit_schwelle_50`, `abfindung_bis_25`, `abfindung_ueber_25`, `bkuvg_104_mehrere`, `bkuvg_105_kinder`, `bkuvg_105_alter`, `bkuvg_95_abfindung_folgen`

namespace AustrianLawLean.BKUVG.Versehrtenrente

/-- § 103 Abs 2 Z 1: die Vollrente, 66⅔ v. H. (zwei Drittel) der Bemessungsgrundlage `bgl` (Cent je Monat), abgerundet auf Cent (Lesart).
    @key p103/abs2/satz1 @key p103/abs2/z1 -/
def vollrente (bgl : Nat) : Nat := bgl * 2 / 3

/-- § 103 Abs 2 Z 2: die Teilrente, der dem Grad `mde` (v. H., höchstens 100) der Minderung der Erwerbsfähigkeit entsprechende Hundertsatz der Vollrente, abgerundet (Lesart).
    @key p103/abs1 @key p103/abs2/z2 -/
def teilrente (bgl mde : Nat) : Nat := vollrente bgl * (min mde 100) / 100

/-- Befund: Die Vollrente beträgt zwei Drittel der Bemessungsgrundlage (nach unten gerundet): Dreimal die Vollrente übersteigt die doppelte Bemessungsgrundlage nie, ist ihr aber um höchstens 2 Cent unterlegen. -/
theorem vollrente_zwei_drittel (bgl : Nat) : 3 * vollrente bgl ≤ 2 * bgl ∧ 2 * bgl < 3 * vollrente bgl + 3 := by
  unfold vollrente
  omega

/-- Befund: Die Teilrente ist nie höher als die Vollrente. -/
theorem teilrente_hoechstens_vollrente (bgl mde : Nat) : teilrente bgl mde ≤ vollrente bgl := by
  unfold teilrente
  have h : min mde 100 ≤ 100 := Nat.min_le_right _ _
  have : vollrente bgl * min mde 100 ≤ vollrente bgl * 100 := Nat.mul_le_mul_left _ h
  omega

/-- Befund: Die Teilrente wächst nie mit abnehmender Minderung: Bei höherem Grad der Minderung ist die Teilrente nie niedriger. -/
theorem teilrente_monoton (bgl m m' : Nat) (h : m ≤ m') : teilrente bgl m ≤ teilrente bgl m' := by
  unfold teilrente
  have h1 : min m 100 ≤ min m' 100 := by omega
  have : vollrente bgl * min m 100 ≤ vollrente bgl * min m' 100 := Nat.mul_le_mul_left _ h1
  omega

/-- § 103 Abs 3: Schwerversehrt ist, wer Anspruch auf eine Versehrtenrente von mindestens 50 v. H. hat (die Variante mehrerer Renten ist nicht modelliert).
    @key p103/abs3 -/
def schwerversehrt (mde : Nat) : Bool := decide (50 ≤ mde)

/-- § 104 Abs 1: die Zusatzrente in Cent: bei Schwerversehrten mit unter 70 v. H. Minderung 20 % der Versehrtenrente `rente`, ab 70 v. H. 50 %; sonst keine. Abgerundet (Lesart).
    @key p104/abs1/satz1 @key p104/abs1/z1 @key p104/abs1/z2 @key p104/abs1/s1 -/
def zusatzrente (mde rente : Nat) : Nat :=
  if mde < 50 then 0 else if mde < 70 then rente * 20 / 100 else rente * 50 / 100

/-- § 105 Abs 1: der Kinderzuschuss je Kind in Cent: 10 v. H. der Summe aus Versehrtenrente und Zusatzrente, höchstens 76,31 € (7 631 Cent; Lesart: je Kind); nur bei Schwerversehrten.
    @key p105/abs1/satz1 @key p105/abs1/satz3 -/
def kinderzuschussJeKind (mde rente zusatz : Nat) : Nat :=
  if schwerversehrt mde then min ((rente + zusatz) * 10 / 100) 7631 else 0

/-- § 105 Abs 1 letzter Satz: die Kinderzuschüsse für `kinder` Kinder in Cent, begrenzt so, dass Rente, Zusatzrente und Kinderzuschüsse zusammen die Bemessungsgrundlage nicht übersteigen.
    @key p105/abs1/satz4 -/
def kinderzuschussGesamt (bgl mde rente zusatz kinder : Nat) : Nat :=
  min (kinder * kinderzuschussJeKind mde rente zusatz) (bgl - (rente + zusatz))

/-- Die Bestandteile der monatlichen Leistung in Cent. -/
structure Leistung where
  /-- Versehrtenrente (Voll- oder Teilrente, § 103 Abs 2). -/
  versehrtenrente : Nat
  /-- Zusatzrente für Schwerversehrte (§ 104). -/
  zusatzrente : Nat
  /-- Kinderzuschüsse insgesamt (§ 105). -/
  kinderzuschuesse : Nat
  deriving DecidableEq, Repr

/-- Die Summe aller drei Bestandteile (Cent je Monat). -/
def Leistung.summe (l : Leistung) : Nat := l.versehrtenrente + l.zusatzrente + l.kinderzuschuesse

/-- Berechnung der Leistung nach §§ 103 bis 105 aus Bemessungsgrundlage, Grad der Minderung und Zahl der Kinder (unter 18). -/
def berechne (bgl mde kinder : Nat) : Leistung :=
  let r := teilrente bgl mde
  let z := zusatzrente (min mde 100) r
  { versehrtenrente := r, zusatzrente := z, kinderzuschuesse := kinderzuschussGesamt bgl (min mde 100) r z kinder }

/-- Befund: Rente und Zusatzrente zusammen übersteigen die Bemessungsgrundlage nie (zwei Drittel mal anderthalb ist eins). -/
theorem rente_plus_zusatz_hoechstens_bemessungsgrundlage (bgl mde : Nat) :
    (berechne bgl mde 0).versehrtenrente + (berechne bgl mde 0).zusatzrente ≤ bgl := by
  have h1 := teilrente_hoechstens_vollrente bgl mde
  have h2 := (vollrente_zwei_drittel bgl).1
  show teilrente bgl mde + zusatzrente (min mde 100) (teilrente bgl mde) ≤ bgl
  generalize teilrente bgl mde = r at *
  unfold zusatzrente
  split
  · omega
  · split <;> omega

/-- Befund: Rente, Zusatzrente und Kinderzuschüsse zusammen übersteigen die Bemessungsgrundlage nie (§ 105 Abs 1 letzter Satz). -/
theorem gesamt_hoechstens_bemessungsgrundlage (bgl mde kinder : Nat) : (berechne bgl mde kinder).summe ≤ bgl := by
  have h := rente_plus_zusatz_hoechstens_bemessungsgrundlage bgl mde
  unfold Leistung.summe berechne at *
  unfold kinderzuschussGesamt at *
  simp only at *
  omega

/-- Befund (ausgewiesen: entfaltet die Definition): Unter 50 v. H. Minderung gibt es weder Zusatzrente noch Kinderzuschuss. -/
theorem ohne_schwerversehrtheit_kein_zusatz (bgl mde kinder : Nat) (h : mde < 50) :
    (berechne bgl mde kinder).zusatzrente = 0 ∧ (berechne bgl mde kinder).kinderzuschuesse = 0 := by
  have h1 : ¬ 50 ≤ mde := by omega
  have h2 : min mde 100 < 50 := by omega
  have h3 : ¬ 50 ≤ min mde 100 := by omega
  simp [berechne, zusatzrente, kinderzuschussGesamt, kinderzuschussJeKind, schwerversehrt, h2, h3]

/-- Befund (ausgewiesen: entfaltet die Definition): Der Kinderzuschuss je Kind übersteigt 76,31 € (7 631 Cent) nie. -/
theorem kinderzuschuss_gedeckelt (mde rente zusatz : Nat) : kinderzuschussJeKind mde rente zusatz ≤ 7631 := by
  unfold kinderzuschussJeKind
  split <;> omega

/-! ## Anspruch (§ 101) -/

/-- Gründe, aus denen kein Anspruch auf Versehrtenrente besteht. -/
inductive Grund where
  /-- Die Minderung hält nicht über drei Monate nach dem Eintritt des Versicherungsfalles hinaus an (§ 101 Abs 1). -/
  | nichtUeberDreiMonate
  /-- Die Minderung der Erwerbsfähigkeit ist zu gering (unter 20 v. H., bei Berufskrankheit nach § 92 Abs 3 unter 50 v. H.). -/
  | minderungZuGering
  deriving DecidableEq, Repr

/-- Ergebnis der Entscheidung über den Anspruch. -/
inductive Ergebnis where
  /-- Kein Anspruch auf Versehrtenrente; der Grund ist genannt. -/
  | keineRente (grund : Grund)
  /-- Anspruch auf Versehrtenrente mit der Leistung nach §§ 103 bis 105. -/
  | rente (leistung : Leistung)
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und 2: die Mindestminderung in v. H. (20, bei Berufskrankheit nach § 92 Abs 3: 50). -/
def schwelle (berufskrankheitAbs3 : Bool) : Nat := if berufskrankheitAbs3 then 50 else 20

/-- § 101 mit §§ 103 bis 105: Anspruch und Höhe. `ueberDreiMonate`: Die Minderung hält über drei Monate nach dem Eintritt des Versicherungsfalles hinaus an.
    @key p101/abs1 @key p101/abs2 -/
def entscheidung (bgl mde kinder : Nat) (ueberDreiMonate berufskrankheitAbs3 : Bool) : Ergebnis :=
  if ueberDreiMonate = false then .keineRente .nichtUeberDreiMonate
  else if mde < schwelle berufskrankheitAbs3 then .keineRente .minderungZuGering
  else .rente (berechne bgl mde kinder)

/-- Befund: Bei einer Berufskrankheit nach § 92 Abs 3 besteht der Anspruch erst ab 50 v. H.: Bei 49 v. H. nicht, bei 50 v. H. ja; bei einem Dienstunfall schon bei 20 v. H. -/
theorem berufskrankheit_schwelle_50 (bgl kinder : Nat) :
    entscheidung bgl 49 kinder true true = .keineRente .minderungZuGering ∧
    entscheidung bgl 50 kinder true true = .rente (berechne bgl 50 kinder) ∧
    entscheidung bgl 20 kinder true false = .rente (berechne bgl 20 kinder) := by
  simp [entscheidung, schwelle]

/-! ## Abfindung (§ 95) -/

/-- Wege einer Abfindung der Rente. -/
inductive Abfindung where
  /-- § 95 Abs 1: Rente bis 25 v. H., mit Zustimmung des Versehrten. -/
  | mitZustimmungAbs1
  /-- § 95 Abs 2: Rente über 25 v. H., auf Antrag und bei gewährleisteter wirtschaftlicher Sicherung (Ermessen der Anstalt). -/
  | aufAntragAbs2
  /-- Eine Abfindung kommt nach dem Modell nicht in Betracht. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- § 95 Abs 1 und 2: Welcher Weg der Abfindung ist offen? `mde` ist der Grad der Rente in v. H. der Vollrente; `zustimmung` die Zustimmung des Versehrten (Abs 1); `antrag` der Antrag des
    Anspruchsberechtigten und `sicherung` die gewährleistete wirtschaftliche Sicherung (Abs 2). Dass die Anstalt abfinden „kann“ (Ermessen), liegt außerhalb der Funktion.
    @key p95/abs1/satz1 @key p95/abs2 -/
def abfindung (mde : Nat) (zustimmung antrag sicherung : Bool) : Abfindung :=
  if mde ≤ 25 then (if zustimmung then .mitZustimmungAbs1 else .ausgeschlossen)
  else if antrag && sicherung then .aufAntragAbs2 else .ausgeschlossen

/-- Befund (ausgewiesen: entfaltet die Definition): Bis 25 v. H. genügt die Zustimmung des Versehrten, Antrag und Sicherung sind nicht nötig. -/
theorem abfindung_bis_25 (mde : Nat) (h : mde ≤ 25) (antrag sicherung : Bool) :
    abfindung mde true antrag sicherung = .mitZustimmungAbs1 := by
  simp [abfindung, h]

/-- Befund (ausgewiesen: entfaltet die Definition): Über 25 v. H. genügt die Zustimmung allein nicht: ohne Antrag oder ohne gewährleistete Sicherung ist eine Abfindung ausgeschlossen. -/
theorem abfindung_ueber_25 (mde : Nat) (h : 25 < mde) (zustimmung : Bool) :
    abfindung mde zustimmung false true = .ausgeschlossen ∧ abfindung mde zustimmung true false = .ausgeschlossen ∧
    abfindung mde zustimmung true true = .aufAntragAbs2 := by
  have : ¬ mde ≤ 25 := by omega
  simp [abfindung, this]

/-! ## Beispiele -/

/-- Nicht-Leerheit der Rente: Bemessungsgrundlage 3 000 Euro (300 000 Cent). Bei 40 v. H. Minderung: Vollrente 200 000, Teilrente 80 000, keine Zusatzrente, kein Kinderzuschuss auch bei zwei Kindern.
    Bei 60 v. H. (Schwerversehrt): Teilrente 120 000, Zusatzrente 24 000 (20 %), Kinderzuschuss je Kind 10 % von 144 000 = 14 400, gedeckelt auf 7 631, bei zwei Kindern 15 262.
    Bei 100 v. H.: Rente 200 000 und Zusatzrente 100 000 (50 %) erreichen die Bemessungsgrundlage 300 000 schon; der Kinderzuschuss wird auf 0 begrenzt. -/
theorem beispiel_rente :
    berechne 300000 40 2 = { versehrtenrente := 80000, zusatzrente := 0, kinderzuschuesse := 0 } ∧
    berechne 300000 60 2 = { versehrtenrente := 120000, zusatzrente := 24000, kinderzuschuesse := 15262 } ∧
    berechne 300000 100 2 = { versehrtenrente := 200000, zusatzrente := 100000, kinderzuschuesse := 0 } := by
  decide

/-- Beispiel (Anspruch, jeder Ausgang): Minderung nur drei Monate lang: kein Anspruch; 15 v. H.: zu gering; 25 v. H. bei Dienstunfall: Teilrente 50 000 Cent (25 v. H. der Vollrente 200 000). -/
theorem beispiel_anspruch :
    entscheidung 300000 30 0 false false = .keineRente .nichtUeberDreiMonate ∧
    entscheidung 300000 15 0 true false = .keineRente .minderungZuGering ∧
    entscheidung 300000 25 0 true false = .rente { versehrtenrente := 50000, zusatzrente := 0, kinderzuschuesse := 0 } := by
  decide

/-- Beispiel (Abfindung, jeder Ausgang): 25 v. H. mit Zustimmung; 25 v. H. ohne Zustimmung ausgeschlossen; 30 v. H. auf Antrag mit Sicherung; 30 v. H. ohne Antrag ausgeschlossen. -/
theorem beispiel_abfindung :
    abfindung 25 true false false = .mitZustimmungAbs1 ∧ abfindung 25 false true true = .ausgeschlossen ∧
    abfindung 30 false true true = .aufAntragAbs2 ∧ abfindung 30 true false true = .ausgeschlossen := by
  decide

/-! ## Mehrere Versehrtenrenten (§ 103 Abs 3, § 104) -/

/-- § 103 Abs 3: Schwerversehrt ist auch, wer Versehrtenrenten nach diesem oder einem anderen Bundesgesetz hat, deren Hundertsätze zusammen 50 erreichen. -/
def schwerversehrtMehrere (grade : List Nat) : Bool := ASVG.Versehrtenrente.schwerversehrt grade

/-- § 104 Abs 1 bei mehreren Renten: Zusatzrente (Cent) von der Summe der Renten `renten`, der Satz nach der Summe der Grade. -/
def zusatzrenteMehrere (grade : List Nat) (renten : Nat) : Nat := ASVG.Versehrtenrente.zusatzrente grade renten

/-- Befund: 25 und 25 v. H. ergeben Schwerversehrtheit und 20 % Zusatzrente, 40 und 30 v. H. 50 %, 20 und 25 nichts. -/
theorem bkuvg_104_mehrere :
    schwerversehrtMehrere [25, 25] = true ∧ schwerversehrtMehrere [20, 25] = false ∧ zusatzrenteMehrere [25, 25] 100000 = 20000 ∧
    zusatzrenteMehrere [40, 30] 100000 = 50000 ∧ zusatzrenteMehrere [20, 25] 100000 = 0 ∧
    zusatzrente 69 100000 = 20000 ∧ zusatzrente 70 100000 = 50000 ∧ kinderzuschussJeKind 50 50000 10000 = 6000 ∧
    Leistung.summe ⟨10000, 2000, 500⟩ = 12500 ∧ schwelle false = 20 := by decide

/-! ## Wer als Kind zählt (§ 105 Abs 1 Satz 2, Abs 2 und 3) -/

/-- Die Kinder des § 105 Abs 2. -/
inductive KindArt where
  /-- Z 1: Kind oder Wahlkind. -/
  | kindOderWahlkind
  /-- Z 4: Stiefkind. -/
  | stiefkind
  /-- Z 5: Enkel. -/
  | enkel
  deriving DecidableEq, Repr

/-- Tatsachen für Stiefkinder und Enkel. -/
structure Hausgemeinschaft where
  /-- Ständig in Hausgemeinschaft mit dem Versicherten (Schlussteil Satz 1). -/
  staendig : Bool
  /-- Nur vorübergehend, wegen Ausbildung oder zeitweilig wegen Heilbehandlung außerhalb (Satz 2). -/
  voruebergehendAbwesend : Bool
  /-- In Pflege eines Dritten auf Veranlassung und überwiegend auf Kosten des Versicherten oder auf Anordnung der Jugendfürsorge oder des Gerichts (Satz 3). -/
  pflegeDurchDritte : Bool
  /-- Enkel: gegenüber dem Versicherten im Sinne des § 232 ABGB unterhaltsberechtigt. -/
  unterhaltsberechtigt : Bool
  /-- Enkel: Wohnsitz des Enkels und des Versicherten im Inland. -/
  beideInland : Bool

/-- § 105 Abs 2: Besteht die Hausgemeinschaft im Sinne des Schlussteils? -/
def hausgemeinschaft (h : Hausgemeinschaft) : Bool := h.staendig || h.voruebergehendAbwesend || h.pflegeDurchDritte

/-- § 105 Abs 2: Gilt die Person als Kind?
    @key p105/abs2/satz1 @key p105/abs2/z1 @key p105/abs2/z4 @key p105/abs2/z5 @key p105/abs2/s1/satz1 @key p105/abs2/s1/satz2 @key p105/abs2/s1/satz3 -/
def giltAlsKind (art : KindArt) (h : Hausgemeinschaft) : Bool :=
  match art with
  | .kindOderWahlkind => true
  | .stiefkind => hausgemeinschaft h
  | .enkel => hausgemeinschaft h && h.unterhaltsberechtigt && h.beideInland

/-- § 105 Abs 1 Satz 2: Für ein Kind, das sowohl als eigenes Kind als auch als Stiefkind oder Enkel gilt, gibt es nur einen Zuschuss.
    @key p105/abs1/satz2 -/
def zuschuesseFuerKind (alsEigenesKind alsStiefOderEnkel : Bool) : Nat := if alsEigenesKind || alsStiefOderEnkel then 1 else 0

/-- § 105 Abs 3: Kinderzuschuss ab 18 nur auf besonderen Antrag, solange Ausbildung (bis 27, Studierende nur mit Familienbeihilfe oder zielstrebigem Studium), Freiwilligendienst (bis 27) oder Erwerbsunfähigkeit.
    @key p105/abs3/satz1 @key p105/abs3/z1/satz1 @key p105/abs3/z1/lita @key p105/abs3/z1/litb @key p105/abs3/z2 @key p105/abs3/z3 -/
def kinderzuschussAlter (k : ASVG.Kindeseigenschaft.Kind) (antrag : Bool) (freiwilligendienst : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  ASVG.Kindeseigenschaft.waisenpension k false antrag freiwilligendienst

/-- Befund: Stiefkinder brauchen die Hausgemeinschaft, Enkel zusätzlich Unterhaltsberechtigung und Inlandswohnsitz; doppelt zählt keines. -/
theorem bkuvg_105_kinder :
    giltAlsKind .kindOderWahlkind ⟨false, false, false, false, false⟩ = true ∧ giltAlsKind .stiefkind ⟨false, false, false, false, false⟩ = false ∧
    giltAlsKind .stiefkind ⟨true, false, false, false, false⟩ = true ∧ giltAlsKind .stiefkind ⟨false, true, false, false, false⟩ = true ∧
    giltAlsKind .stiefkind ⟨false, false, true, false, false⟩ = true ∧ giltAlsKind .enkel ⟨true, false, false, true, true⟩ = true ∧
    giltAlsKind .enkel ⟨true, false, false, false, true⟩ = false ∧ giltAlsKind .enkel ⟨true, false, false, true, false⟩ = false ∧
    giltAlsKind .enkel ⟨false, false, false, true, true⟩ = false ∧ zuschuesseFuerKind true true = 1 ∧ zuschuesseFuerKind false true = 1 ∧
    zuschuesseFuerKind false false = 0 := by decide

/-- Befund: Ab 18 braucht es Antrag und Grund, mit 27 trägt nur noch die Erwerbsunfähigkeit. -/
theorem bkuvg_105_alter :
    kinderzuschussAlter (ASVG.Kindeseigenschaft.lernend 26) true .nein = .ja ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.lernend 26) false .nein = .nein ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.lernend 27) true .nein = .nein ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.ohneGrund 17) false .nein = .ja ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.ohneGrund 18) true .nein = .nein ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.ohneGrund 26) true .ja = .ja ∧
    kinderzuschussAlter (ASVG.Kindeseigenschaft.ohneGrund 27) true .ja = .nein := by decide

/-! ## Nach der Abfindung (§ 95 Abs 3 und 4) -/

/-- § 95 Abs 3: Rente (Cent je Monat) nach der Abfindung bei wesentlicher Verschlimmerung: die neue Teilrente, gekürzt um den Betrag der abgefundenen Minderung; ohne Verschlimmerung keine
    Rente (`some 0`), `none`, wenn offen.
    @key p95/abs3/satz1 @key p95/abs3/satz2 -/
def renteNachAbfindung (bgl neu abgefunden : Nat) (wesentlicheVerschlimmerung : Grundlagen.Wertung.Wertung) : Option Nat :=
  match wesentlicheVerschlimmerung with
  | .ja => some (teilrente bgl neu - teilrente bgl abgefunden)
  | .nein => some 0
  | .offen => none

/-- § 95 Abs 4: Welche Ansprüche berührt die Abfindung nicht? Heilbehandlung, Hilfsmittel, Kinderzuschuss und Hinterbliebene (`some false`); für die Versehrtenrente selbst
    gilt Abs 3 (`none`), Berufsfürsorge nennt Abs 4 nicht.
    @key p95/abs4 -/
def beruehrtDurchAbfindung : ASVG.Rentenaenderung183.Anspruch → Option Bool
  | .berufsfuersorge => none
  | a => ASVG.Rentenaenderung183.beruehrt a

/-- Befund: Die neue Rente wird um den abgefundenen Anteil gekürzt; Heilbehandlung und Hinterbliebene bleiben unberührt. -/
theorem bkuvg_95_abfindung_folgen :
    renteNachAbfindung 300000 50 25 .ja = some 50000 ∧ renteNachAbfindung 300000 50 25 .nein = some 0 ∧
    renteNachAbfindung 300000 50 25 .offen = none ∧ beruehrtDurchAbfindung .heilbehandlung = some false ∧
    beruehrtDurchAbfindung .hilfsmittel = some false ∧ beruehrtDurchAbfindung .kinderzuschuss = some false ∧
    beruehrtDurchAbfindung .hinterbliebene = some false ∧ beruehrtDurchAbfindung .versehrtenrente = none ∧
    beruehrtDurchAbfindung .berufsfuersorge = none := by decide

end AustrianLawLean.BKUVG.Versehrtenrente
