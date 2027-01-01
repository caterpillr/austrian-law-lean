import AustrianLawLean.AMG.Zulassungspflicht

/-!
# Wer stellt den Antrag, und welche Unterlagen braucht er? (§§ 9 bis 9e, 14 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 9 (`NOR40071207`), § 9a (`NOR40256863`), § 9b (`NOR40071209`), § 9c (`NOR40256798`), § 9d (`NOR40256799`), § 9e (`NOR40107345`), § 11a (`NOR40107483`), § 14 (`NOR40071222`).

* **Wer darf:** Gewerbetreibende mit Berechtigung für die Arzneispezialität, inländische öffentliche Apotheken und berechtigte Unternehmer aus dem übrigen EWR (§ 9 Abs 1).
* **Je Variante ein Antrag:** Für jede Arzneiform, Zusammensetzung, Stärke und Anwendungsart, mit Ausnahmen für radioaktive Mittel und für Dentalmittel, die sich nur in der Farbe unterscheiden (§ 9 Abs 2 bis 4).
* **Unterlagen:** § 9a zählt sie auf; §§ 9b bis 9d, 10, 10a, 11a und 12a lassen für bestimmte Mittel welche weg.
* **Seit wann:** § 9 in dieser Fassung seit 2. Jänner 2006, §§ 9a, 9c und 9d seit 1. Jänner 2024.

## Rechtsprechung

VwGH zu §§ 9 und 9a abgefragt (1. Jänner 2027): zu § 9 ein Rechtssatz zu einer früheren Fassung mit anderem Inhalt (85/10/0034), zu § 9a keiner. OGH nicht abgefragt.

## Annahmen

* **Ziffer 11a in Bereichen:** ‚1 bis 11‘ (§ 12a Abs 1) liest das Modell einschließlich der eingeschobenen Ziffer 11a (Lesart).
* **Lesart § 9a:** Die Ziffern 24 bis 28 verlangt das Gesetz nur, wenn die genannte Eigenschaft vorliegt; die übrigen Ziffern gelten für jeden vollen Antrag.

## Nicht modelliert

* @nicht-modelliert p9a/abs1/satz1: Einleitung der Aufzählung; welche Ziffer verlangt ist, rechnet `unterlageVerlangt`.
* @nicht-modelliert p9a/abs1/z1-3: Inhalt der Angaben (Antragsteller, Name, Zusammensetzung); ob sie richtig und vollständig sind, prüft die Behörde im Einzelfall.
* @nicht-modelliert p9a/abs1/z4-11: Inhalt weiterer Angaben und Entwürfe, ohne eigene Rechtsfolge außer der Vollständigkeit.
* @nicht-modelliert p9a/abs1/z11a: Bestätigung über Audits des Wirkstoffherstellers, Inhalt einer Urkunde.
* @nicht-modelliert p9a/abs1/z12-23: Inhalt der Prüfvorschriften, Daten und Nachweise; Beurteilung ist Fachfrage.
* @nicht-modelliert p9a/abs1/z29: Inhalt der Zusammenfassung des Pharmakovigilanz-Systems (lit a bis d), Angaben ohne eigene Rechtsfolge außer der Vollständigkeit.
* @nicht-modelliert p9a/abs2/satz1: Welche Zusammenfassungen beizufügen sind, steht in der Aufzählung; ob sie vorliegen, ist die Vollständigkeit.
* @nicht-modelliert p9a/abs2/z1-3: die drei Gegenstände der Zusammenfassungen.
* @nicht-modelliert p9a/abs2/s1: Inhalt und Qualifikation der Verfasser der Zusammenfassungen.
* @nicht-modelliert p9a/abs3: Verhältnismäßigkeit des Risikomanagements, Wertung ohne eigene Rechtsfolge hier.
* @nicht-modelliert p9a/abs4: Beilagen, die es nur gibt, wenn die genannte Genehmigung, Entscheidung oder Ausweisung vorliegt; ihr Bestand ist Tatsache.
* @nicht-modelliert p9a/abs5: Erklärungspflicht bei reinem Export, allein die Abgabe einer Erklärung.
* @nicht-modelliert p9a/abs6: Verantwortung des Antragstellers für Richtigkeit, ohne eigene Rechtsfolge in diesem Abschnitt.
* @nicht-modelliert p9b/abs1/z1-2: Unterlagen zur Toxikologie und zur homöopathischen oder anthroposophischen Wirksamkeit, die statt der Zusammenfassungen anzuschließen sind; Inhalt.
* @nicht-modelliert p9b/abs1/s1: Schlussteil zu diesen beiden Ziffern.
* @nicht-modelliert p9e: Zusätzliche Unterlagen für Generatoren, Inhalt von Beschreibungen.
* @nicht-modelliert p11a/abs1/satz2: Einleitung der Aufzählung der zusätzlichen Beilagen.
* @nicht-modelliert p11a/abs1/z1-2: Zusätzliche Angaben zur Registrierung apothekeneigener Spezialitäten (Spezifikation und Zusammenfassungen), Inhalt von Beilagen.
* @nicht-modelliert p11a/abs3: Ablehnung nach den Gründen des § 19 Abs 1, die erst mit den Versagungsgründen formalisiert werden.
* @nicht-modelliert p14: Verordnungsermächtigung zu Anträgen und Unterlagen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 9e, 11a, 12a AMG: Antragsberechtigung, Zahl der Anträge, welche Unterlagen entfallen | `amg_berechtigung_beispiele`, `amg_farbe_ein_antrag`, `amg_unterlagen_beispiele`

namespace AustrianLawLean.AMG.Antrag

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 9 Abs 1: Berechtigung -/

/-- Wer den Antrag stellt. -/
structure Antragsteller where
  /-- Gewerbetreibender nach der Gewerbeordnung mit Berechtigung zur Herstellung oder zum Großhandel mit dieser Spezialität (Z 1). -/
  gewerbeFuerDieseSpezialitaet : Bool
  /-- Betreiber einer inländischen öffentlichen Apotheke (Z 2). -/
  oeffentlicheApotheke : Bool
  /-- Im übrigen EWR ansässiger pharmazeutischer Unternehmer (Z 3). -/
  unternehmerImUebrigenEwr : Bool
  /-- Zum Inverkehrbringen dieser Spezialität berechtigt (Z 3). -/
  zumInverkehrbringenBerechtigt : Bool

/-- § 9 Abs 1: antragsberechtigt.
    * @key p9/abs1/satz1
    * @key p9/abs1/z1
    * @key p9/abs1/z2
    * @key p9/abs1/z3 -/
def antragsberechtigt (a : Antragsteller) : Bool :=
  a.gewerbeFuerDieseSpezialitaet || a.oeffentlicheApotheke || (a.unternehmerImUebrigenEwr && a.zumInverkehrbringenBerechtigt)

/-- Jede der drei Gruppen genügt; der Unternehmer aus dem übrigen EWR braucht die Berechtigung. -/
theorem amg_berechtigung_beispiele :
    antragsberechtigt ⟨true, false, false, false⟩ = true ∧ antragsberechtigt ⟨false, true, false, false⟩ = true ∧ antragsberechtigt ⟨false, false, true, true⟩ = true ∧
    antragsberechtigt ⟨false, false, true, false⟩ = false ∧ antragsberechtigt ⟨false, false, false, true⟩ = false := by
  decide

/-! ## § 9 Abs 2 bis 4: Wie viele Anträge? -/

/-- Worin sich zwei Varianten unterscheiden. -/
structure Varianten where
  /-- Arzneiform, Zusammensetzung, Stärke oder Anwendungsart sind verschieden. -/
  anders : Bool
  /-- Radioaktive Spezialität mit einem Radionuklid, verschieden ist nur die Aktivitätsmenge (Abs 3). -/
  nurAktivitaetsmengeEinRadionuklid : Bool
  /-- Dentalarzneimittel, die sich ausschließlich in der Farbe unterscheiden (Abs 4). -/
  dentalNurFarbe : Bool
  /-- Der Farbstoff kann Wirksamkeit, Haltbarkeit oder Verträglichkeit nicht beeinflussen (Abs 4). -/
  farbstoffOhneEinfluss : Wertung

/-- § 9 Abs 2 bis 4: Reicht ein Antrag für beide Varianten? Die Ausnahmen der Abs 3 und 4 gehen der Regel vor.
    * @key p9/abs2
    * @key p9/abs3
    * @key p9/abs4 -/
def einAntragReicht (v : Varianten) : Wertung :=
  if v.nurAktivitaetsmengeEinRadionuklid then .ja
  else if v.dentalNurFarbe then v.farbstoffOhneEinfluss
  else ofBool (!v.anders)

/-- **Nur die Farbe:** Bei Dentalmitteln, deren Farbstoff nichts bewirken kann, genügt ein Antrag, auch wenn sich die Zusammensetzung unterscheidet. -/
theorem amg_farbe_ein_antrag :
    einAntragReicht ⟨true, false, true, .ja⟩ = .ja ∧ einAntragReicht ⟨true, false, true, .nein⟩ = .nein ∧ einAntragReicht ⟨true, false, true, .offen⟩ = .offen ∧
    einAntragReicht ⟨true, true, false, .nein⟩ = .ja ∧ einAntragReicht ⟨true, false, false, .ja⟩ = .nein ∧ einAntragReicht ⟨false, false, false, .nein⟩ = .ja := by
  decide

/-! ## Welche Unterlagen verlangt das Gesetz? -/

/-- Eine Ziffer des § 9a Abs 1; `z11a` ist die eingeschobene Ziffer 11a. -/
inductive Ziffer where
  | z (n : Nat)
  | z11a
  deriving DecidableEq, Repr

/-- Art des Antrags. -/
inductive Art where
  /-- Voller Antrag auf Zulassung nach § 9a. -/
  | voll
  /-- Homöopathische Arzneispezialität (§ 9b). -/
  | homoeopathisch
  /-- Arzneibuch-Monographie ohne die Voraussetzungen des § 7 Abs 2, nicht in § 7 Abs 12 genannt, nicht traditionell pflanzlich (§ 9c). `andereMethoden`: Herstellung und Prüfung mit anderen Methoden oder Geräten als im Arzneibuch. -/
  | monographie (andereMethoden : Bool)
  /-- Injektion oder sterile Spülflüssigkeit nach Arzneibuch-Monographie (§ 9d). -/
  | injektionOderSpuelMonographie
  /-- Bezugnehmende Zulassung als Generikum oder bibliographisch (§§ 10, 10a). -/
  | bezugnehmendOderBibliographisch
  /-- Apothekeneigene Arzneispezialität, Registrierung (§ 11a). `aeusserlichOderNichtAnliegend`: nur äußerlich oder Packung berührt das Mittel nicht voll und dauernd; `laufzeitHoechstensEinJahr`. -/
  | apothekeneigen (aeusserlichOderNichtAnliegend laufzeitHoechstensEinJahr : Bool)
  /-- Traditionelle pflanzliche Arzneispezialität (§ 12a). -/
  | traditionell
  deriving DecidableEq, Repr

/-- Eigenschaften, von denen die Ziffern 24 bis 28 abhängen. -/
structure Eigenschaften where
  /-- Z 24: mehrere Bestandteile mit Einfluss auf Wirksamkeit oder Verträglichkeit. -/
  mehrereWirksameBestandteile : Bool
  /-- Z 25: antimikrobielle Wirksamkeit, chemisch-physikalische Prüfungen reichen nicht. -/
  antimikrobiellOhneAusreichendePruefung : Bool
  /-- Z 26: Sterilität nötig. -/
  sterilitaetNoetig : Bool
  /-- Z 27: Prüfung auf pyrogene Stoffe nötig. -/
  pyrogenpruefungNoetig : Bool
  /-- Z 28: klinische Prüfungen außerhalb des EWR. -/
  pruefungenAusserhalbEwr : Bool

/-- Ziffern, die das Gesetz beim vollen Antrag nur unter einer Bedingung verlangt (24 bis 28); sonst `true`.
    * @key p9a/abs1/z24
    * @key p9a/abs1/z25
    * @key p9a/abs1/z26
    * @key p9a/abs1/z27
    * @key p9a/abs1/z28 -/
def bedingungErfuellt (e : Eigenschaften) : Ziffer → Bool
  | .z 24 => e.mehrereWirksameBestandteile
  | .z 25 => e.antimikrobiellOhneAusreichendePruefung
  | .z 26 => e.sterilitaetNoetig
  | .z 27 => e.pyrogenpruefungNoetig
  | .z 28 => e.pruefungenAusserhalbEwr
  | _ => true

/-- Lässt diese Art die Ziffer weg (§§ 9b bis 9d, 10, 10a, 11a, 12a)? Für Ziffern außerhalb von 1 bis 29 bleibt es beim Nein.
    * @key p9b/abs1/satz1
    * @key p9c/t1/satz1
    * @key p9c/t1/satz2
    * @key p9d/t1/satz1
    * @key p9d/t1/satz2
    * @key p11a/abs1/satz1
    * @key p11a/abs2/satz1
    * @key p11a/abs2/satz2
    * @key p12a/abs1/satz1 -/
def entfaellt : Art → Ziffer → Bool
  | .voll, _ => false
  | .homoeopathisch, .z n => n == 18 || n == 19 || n == 20
  | .homoeopathisch, .z11a => false
  | .monographie andere, .z n => n == 8 || (12 ≤ n && n ≤ 15) || (18 ≤ n && n ≤ 21) || (24 ≤ n && n ≤ 27) || ((n == 5 || n == 11) && !andere)
  | .monographie _, .z11a => false
  | .injektionOderSpuelMonographie, .z n => !((1 ≤ n && n ≤ 9) || n == 14 || n == 15)
  | .injektionOderSpuelMonographie, .z11a => true
  | .bezugnehmendOderBibliographisch, .z n => n == 19 || n == 20
  | .bezugnehmendOderBibliographisch, .z11a => false
  | .apothekeneigen aussen kurz, .z n => n == 8 || n == 12 || (18 ≤ n && n ≤ 20) || n == 23 || (n == 16 && aussen) || (n == 17 && kurz)
  | .apothekeneigen _ _, .z11a => false
  | .traditionell, .z n => !((1 ≤ n && n ≤ 11) || n == 13 || n == 14 || n == 17 || n == 21 || n == 23)
  | .traditionell, .z11a => false

/-- § 9a Abs 1 mit den Erleichterungen: Ist die Unterlage zu dieser Ziffer beizulegen? Es zählt nur die Ziffer, nicht ihr Inhalt. -/
def unterlageVerlangt (art : Art) (e : Eigenschaften) (z : Ziffer) : Bool := !entfaellt art z && bedingungErfuellt e z

/-- § 9a Abs 2: Die wissenschaftlichen Zusammenfassungen entfallen bei homöopathischen (§ 9b) und apothekeneigenen Spezialitäten (§ 11a), bei Injektionen und Spülflüssigkeiten nach Monographie, für die § 9a nicht gilt (§ 9d), und bei traditionellen pflanzlichen (§ 12a verweist nicht darauf). §§ 9b, 11a und 12a verlangen dafür eigene Unterlagen. Bei Generika und bibliographischen Anträgen bleiben sie.
    * @key p9b/abs1/satz2
    * @key p11a/abs1/satz1 -/
def zusammenfassungenVerlangt : Art → Bool
  | .homoeopathisch => false
  | .apothekeneigen _ _ => false
  | .traditionell => false
  | .injektionOderSpuelMonographie => false
  | _ => true

/-- § 9b Abs 2: Für homöopathische Spezialitäten aus nur einem Stoff genügt ein Antrag für den Stoff und seine Verdünnungen.
    * @key p9b/abs2 -/
def einAntragFuerVerduennungen (homoeopathisch ausEinemStoff : Bool) : Wertung := if homoeopathisch && ausEinemStoff then .ja else .offen

/-- Alle Eigenschaften, ohne die die Ziffern 24 bis 28 entfallen. -/
def keineBesonderheit : Eigenschaften := ⟨false, false, false, false, false⟩

/-- Je Antragsart eine Ziffer, die bleibt, und eine, die wegfällt; die bedingten Ziffern mit und ohne Bedingung. -/
theorem amg_unterlagen_beispiele :
    unterlageVerlangt .voll keineBesonderheit (.z 19) = true ∧ unterlageVerlangt .bezugnehmendOderBibliographisch keineBesonderheit (.z 19) = false ∧
    unterlageVerlangt .bezugnehmendOderBibliographisch keineBesonderheit (.z 20) = false ∧ unterlageVerlangt .bezugnehmendOderBibliographisch keineBesonderheit (.z 18) = true ∧
    unterlageVerlangt .homoeopathisch keineBesonderheit (.z 18) = false ∧ unterlageVerlangt .homoeopathisch keineBesonderheit (.z 20) = false ∧ unterlageVerlangt .homoeopathisch keineBesonderheit (.z 21) = true ∧
    unterlageVerlangt (.monographie false) keineBesonderheit (.z 5) = false ∧ unterlageVerlangt (.monographie true) keineBesonderheit (.z 5) = true ∧
    unterlageVerlangt (.monographie false) keineBesonderheit (.z 11) = false ∧ unterlageVerlangt (.monographie true) keineBesonderheit (.z 11) = true ∧
    unterlageVerlangt (.monographie true) keineBesonderheit (.z 12) = false ∧ unterlageVerlangt (.monographie true) keineBesonderheit (.z 16) = true ∧
    unterlageVerlangt (.monographie true) keineBesonderheit (.z 22) = true ∧ unterlageVerlangt (.monographie true) ⟨true, true, true, true, true⟩ (.z 26) = false ∧
    unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit (.z 9) = true ∧ unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit (.z 10) = false ∧
    unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit (.z 14) = true ∧ unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit (.z 15) = true ∧
    unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit (.z 13) = false ∧ unterlageVerlangt .injektionOderSpuelMonographie keineBesonderheit .z11a = false ∧
    unterlageVerlangt (.apothekeneigen false false) keineBesonderheit (.z 16) = true ∧ unterlageVerlangt (.apothekeneigen true false) keineBesonderheit (.z 16) = false ∧
    unterlageVerlangt (.apothekeneigen false false) keineBesonderheit (.z 17) = true ∧ unterlageVerlangt (.apothekeneigen false true) keineBesonderheit (.z 17) = false ∧
    unterlageVerlangt (.apothekeneigen false false) keineBesonderheit (.z 23) = false ∧
    unterlageVerlangt .traditionell keineBesonderheit (.z 21) = true ∧ unterlageVerlangt .traditionell keineBesonderheit (.z 19) = false ∧
    unterlageVerlangt .traditionell keineBesonderheit (.z 12) = false ∧ unterlageVerlangt .traditionell keineBesonderheit .z11a = true ∧
    unterlageVerlangt .voll keineBesonderheit (.z 24) = false ∧ unterlageVerlangt .voll ⟨true, false, false, false, false⟩ (.z 24) = true ∧
    unterlageVerlangt .voll ⟨false, true, false, false, false⟩ (.z 25) = true ∧ unterlageVerlangt .voll ⟨false, false, true, false, false⟩ (.z 26) = true ∧
    unterlageVerlangt .voll ⟨false, false, false, true, false⟩ (.z 27) = true ∧ unterlageVerlangt .voll ⟨false, false, false, false, true⟩ (.z 28) = true ∧
    unterlageVerlangt .voll keineBesonderheit (.z 28) = false ∧
    zusammenfassungenVerlangt .voll = true ∧ zusammenfassungenVerlangt .homoeopathisch = false ∧ zusammenfassungenVerlangt (.apothekeneigen false false) = false ∧
    einAntragFuerVerduennungen true true = .ja ∧ einAntragFuerVerduennungen true false = .offen := by
  decide

/-- Die wegfallenden Ziffern je Antragsart, vollständig für 0 bis 30. -/
theorem amg_entfallende_ziffern :
    (List.range 31).filter (fun n => entfaellt .voll (.z n)) = [] ∧
    (List.range 31).filter (fun n => entfaellt .homoeopathisch (.z n)) = [18, 19, 20] ∧
    (List.range 31).filter (fun n => entfaellt (.monographie false) (.z n)) = [5, 8, 11, 12, 13, 14, 15, 18, 19, 20, 21, 24, 25, 26, 27] ∧
    (List.range 31).filter (fun n => entfaellt (.monographie true) (.z n)) = [8, 12, 13, 14, 15, 18, 19, 20, 21, 24, 25, 26, 27] ∧
    (List.range 31).filter (fun n => entfaellt .injektionOderSpuelMonographie (.z n)) = [0, 10, 11, 12, 13, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30] ∧
    (List.range 31).filter (fun n => entfaellt .bezugnehmendOderBibliographisch (.z n)) = [19, 20] ∧
    (List.range 31).filter (fun n => entfaellt (.apothekeneigen false false) (.z n)) = [8, 12, 18, 19, 20, 23] ∧
    (List.range 31).filter (fun n => entfaellt (.apothekeneigen true false) (.z n)) = [8, 12, 16, 18, 19, 20, 23] ∧
    (List.range 31).filter (fun n => entfaellt (.apothekeneigen false true) (.z n)) = [8, 12, 17, 18, 19, 20, 23] ∧
    (List.range 31).filter (fun n => entfaellt .traditionell (.z n)) = [0, 12, 15, 16, 18, 19, 20, 22, 24, 25, 26, 27, 28, 29, 30] := by
  decide

/-- Die Ziffer 11a und die Zusammenfassungen des § 9a Abs 2 je Antragsart. -/
theorem amg_ziffer_11a_und_zusammenfassungen :
    entfaellt .voll .z11a = false ∧ entfaellt .homoeopathisch .z11a = false ∧ entfaellt (.monographie false) .z11a = false ∧
    entfaellt .injektionOderSpuelMonographie .z11a = true ∧ entfaellt .bezugnehmendOderBibliographisch .z11a = false ∧
    entfaellt (.apothekeneigen false false) .z11a = false ∧ entfaellt .traditionell .z11a = false ∧
    zusammenfassungenVerlangt .traditionell = false ∧ zusammenfassungenVerlangt .injektionOderSpuelMonographie = false ∧ zusammenfassungenVerlangt .bezugnehmendOderBibliographisch = true ∧ zusammenfassungenVerlangt (.monographie true) = true := by
  decide

example : keineBesonderheit = ⟨false, false, false, false, false⟩ := rfl

end AustrianLawLean.AMG.Antrag
