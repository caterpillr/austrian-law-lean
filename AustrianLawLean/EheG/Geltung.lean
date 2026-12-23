import AustrianLawLean.Grundlagen.Datum

/-!
# Zeitliches Regime des EheG (§§ 131, Novellen 2017 und 2025)

Welche Fassung der §§ 1 bis 66 anzuwenden ist, hängt je nach Bestimmung am Tag der **Eheschließung** oder am Tag, an dem der
**verfahrenseinleitende Schriftsatz** bei Gericht eingebracht wird. Dieses Modul rechnet nur diese Weichen; die Fassungsunterschiede
selbst stehen in den Modulen der Bestimmungen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Ehegesetz (Gesetzesnummer `10001871`): § 131 (`NOR40270609`).

Zitate:
* **§ 131 Abs 1 Z 1 EheG** (`NOR40270609`): „Die §§ 1, 15, 22, 28, 29, 35, 39a, 40, 41, 47, 50, 54, 61, 69 und 69b samt
  Überschriften, die Überschrift vor § 31 und der Entfall der §§ 2, 3, 51 und 102 samt Überschriften in der Fassung des 2. ErwSchG
  treten mit 1. Juli 2018 in Kraft.“
* **§ 131 Abs 1 Z 2 Satz 1 EheG:** „§§ 1 und 22 in der Fassung des 2. ErwSchG sind anzuwenden, wenn die Ehe nach dem 30. Juni 2018 begründet wird.“
* **§ 131 Abs 1 Satz 1 und Abs 2 Satz 1 EheG:** „Für das Inkrafttreten des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), gilt Folgendes:“ „Für das Inkrafttreten des Ehe- und Partnerschaftsrechts-Änderungsgesetzes 2025 (EPaRÄG 2025), BGBl. I Nr. 46/2025, gilt Folgendes:“
* **Art VII Z 1 und 5 BGBl I 125/1999** (`NOR12160385`): „Dieses Bundesgesetz tritt mit 1. Jänner 2000 in Kraft.“ „§ 82 Abs. 2 und § 91 Ehegesetz sind in der Fassung dieses Bundesgesetzes auf Ansprüche auf Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse auf Grund von Scheidungen, bei denen die mündliche Streitverhandlung erster Instanz im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch nicht geschlossen war, ansonsten aber in der bisher in Geltung gestandenen Fassung anzuwenden.“
* **§ 131 Abs 2 Z 1 EheG:** „Die §§ 1, 6, 10, § 22 Abs. 1, § 28 Abs. 1, § 33, § 40 Abs. 1 (Anm.: wohl gemeint: § 40 Abs. 2) ,
  § 42 Abs. 2 samt Überschriften und die Aufhebung des § 35 samt Überschrift treten mit 1. August 2025 in Kraft.“
* **§ 131 Abs 2 Z 2 EheG:** „Die §§ 1 und 6, 10, 22, 35, 40 und 42 sind in der Fassung vor dem EPaRÄG 2025 anzuwenden, wenn die
  Ehe vor Inkrafttreten des EPaRÄG 2025 geschlossen wurde.“
* **§ 131 Abs 1 Z 2 Satz 2 EheG:** „Die §§ 28, 29, 35, 39a, 40, 41, 47, 50, 54, 61, 69 und 69b in dieser Fassung sind auf Verfahren
  anzuwenden, in denen der verfahrenseinleitende Schriftsatz nach dem 30. Juni 2018 bei Gericht eingebracht wurde.“
* **Art VII Z 4 BGBl I 125/1999** (`NOR12160385`): „§§ 68a und 69b Ehegesetz sind auf Unterhaltsansprüche auf Grund von Scheidungen
  anzuwenden, bei denen die mündliche Streitverhandlung erster Instanz im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch
  nicht geschlossen war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Inkrafttreten (‚in Kraft‘) und die Anwendbarkeit auf Ehen oder Verfahren sind zwei Fragen und hier getrennt gerechnet. Der Entfall
der §§ 2, 3, 51 und 102 tritt mit dem Inkrafttreten ein (Z 1).

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 131: 1 Treffer, **RS0053371** (`ECLI:AT:OGH0002:1965:RS0053371`): »Die 6.DVEheG durfte gemäß § 131 EheG rechtsändernde und rechtsergänzende Vorschriften enthalten (vgl Schwind, Eherecht S 276 f) und die Weitergeltung der Verordnung ergibt sich aus dem Gesetze vom 01.05.1945, StGBl Nr 6.« Einordnung: betrifft eine frühere Fassung des § 131 (Verordnungsermächtigung), nicht gerechnet.

## Spannungen

### § 28 Abs 1 und § 33 haben 2025 keine Übergangsbestimmung für frühere Ehen

**Art:** Ergänzung
**Wortlaut:** § 131 Abs 2 Z 2 nennt „§§ 1 und 6, 10, 22, 35, 40 und 42“, nicht § 28 und nicht § 33.
**Rechtsprechung:** Dazu ist keine bekannt (nicht gesondert gesucht).
**Modell:** Für §§ 28 und 33 zählt die seit 1. August 2025 geltende Fassung auch bei älteren Ehen, für § 35 in der alten Fassung die
alte (Z 2). Daraus folgt eine Reibung: Der neue § 33 nennt § 35 nicht mehr, § 35 alt bleibt aber für Ehen vor dem 1. August 2025
anwendbar (Modul `EheG.Aufhebung`).

**Wortlautfragen:**
* § 131 Abs 2 Z 1 nennt § 40 Abs 1 (RIS-Anmerkung: ‚wohl gemeint: § 40 Abs. 2‘). Für ältere Ehen zählt Z 2, die den ganzen § 40 nennt.

## Annahmen

* Die Novelle 2025 knüpft an den Tag der Eheschließung an, die Verfahrensregeln von 2018 an den Tag des verfahrenseinleitenden
  Schriftsatzes; beide Tage sind Eingaben.
* Für §§ 28 und 33 seit 2025 zählt ohne Übergangsregel der Tag des Verfahrens (Schriftsatz), siehe Spannung.

## Nicht modelliert

* Übergangsbestimmungen anderer Novellen, soweit sie hier nicht gerechnet sind: Modul `EheG.UebergangNovellen`. Hier steht
  zusätzlich die Weiche 1978 (Art XXIII § 3 Abs 5 BGBl 280/1978, `neuesRecht`), weil mehrere Module sie brauchen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 131 EheG (Inkrafttreten 2018 und 2025, Weiche Eheschließungstag, Schriftsatz nach dem 30. 6. 2018, Verhandlungsschluss 2000) | `ehegNeuesRechtGrenze`, `ehegVerfahren2018Grenze`, `ehegUnterhalt1999Grenze`, `ehegInkrafttreten131Grenze`

namespace AustrianLawLean.EheG.Geltung

open AustrianLawLean.Grundlagen

/-- Welche Fassung der Novelle 2025 (§ 131 Abs 2 Z 2) auf eine Ehe anzuwenden ist. -/
inductive Ehefassung where
  /-- Ehe vor dem 1. August 2025 geschlossen: die Fassung davor. -/
  | vor2025
  /-- Ehe ab dem 1. August 2025 geschlossen (oder erst geplant): die geltende Fassung. -/
  | ab2025
  deriving DecidableEq, Repr

/-- § 131 Abs 2 Z 2: Weiche nach dem Tag der Eheschließung.
    * @key 10001871/p131/abs2/z2
    * @nicht-modelliert 10001871/p131/abs1/satz1: Einleitungssatz.
    * @nicht-modelliert 10001871/p131/abs2/satz1: Einleitungssatz. -/
def ehefassung (geschlossen : Datum) : Ehefassung :=
  if Datum.lt geschlossen ⟨2025, 8, 1⟩ then .vor2025 else .ab2025

/-- § 131 Abs 1 Z 2: Gelten die Verfahrensregeln des 2. ErwSchG? Ja, wenn der verfahrenseinleitende Schriftsatz nach dem
    30. Juni 2018 eingebracht wurde.
    * @key 10001871/p131/abs1/z2/satz2 -/
def verfahren2018 (schriftsatz : Datum) : Bool := Datum.lt ⟨2018, 6, 30⟩ schriftsatz

/-- § 131 Abs 1 Z 1: Sind die dort genannten Bestimmungen des 2. ErwSchG und der Entfall der §§ 2, 3, 51 und 102 in Kraft?
    Seit dem 1. Juli 2018. Auf welche Ehen oder Verfahren sie anzuwenden sind, sagt Z 2.
    * @key 10001871/p131/abs1/z1 -/
def inKraft2018 (tag : Datum) : Bool := Datum.le ⟨2018, 7, 1⟩ tag

/-- § 131 Abs 1 Z 2 Satz 1: Sind §§ 1 und 22 in der Fassung des 2. ErwSchG anzuwenden? Wenn die Ehe nach dem 30. Juni 2018
    begründet wird.
    * @key 10001871/p131/abs1/z2/satz1 -/
def ehefaehigkeit2018 (begruendet : Datum) : Bool := Datum.lt ⟨2018, 6, 30⟩ begruendet

/-- § 131 Abs 2 Z 1: Sind die dort genannten Bestimmungen des EPaRÄG 2025 (und die Aufhebung des § 35) in Kraft? Seit dem
    1. August 2025. Für ältere Ehen gilt für die in Z 2 genannten Paragraphen die alte Fassung (`ehefassung`).
    * @key 10001871/p131/abs2/z1 -/
def inKraft2025 (tag : Datum) : Bool := Datum.le ⟨2025, 8, 1⟩ tag

/-- Art VII Z 4 BGBl I 125/1999: §§ 68a und 69b gelten für Unterhaltsansprüche aus Scheidungen, deren mündliche
    Streitverhandlung erster Instanz am 1. Jänner 2000 noch nicht geschlossen war, also am 1. Jänner 2000 oder später
    geschlossen wurde. Dasselbe gilt nach Z 5 für § 82 Abs 2 und § 91 in der Fassung 2000 (sonst die bisherige Fassung), und
    das Gesetz trat am 1. Jänner 2000 in Kraft (Z 1).
    * @key 10001871/art7@NOR12160385/z1
    * @key 10001871/art7@NOR12160385/z4
    * @key 10001871/art7@NOR12160385/z5 -/
def unterhalt1999 (schlussDerVerhandlung : Datum) : Bool := !Datum.lt schlussDerVerhandlung ⟨2000, 1, 1⟩

/-- Art XXIII § 3 Abs 5 BGBl 280/1978: Gelten die 1978 eingeführten Aufteilungsbestimmungen und die §§ 66 und 67 in der Fassung
    1978? Nicht, wenn das Urteil vor dem 1. Juli 1978 rechtskräftig wurde oder die mündliche Verhandlung, auf die das Urteil ergeht,
    davor geschlossen war. Nach OGH 4 Ob 509/82 (16. März 1982) ist das wegen des fehlenden Neuerungsverbots im Eheverfahren die
    Berufungsverhandlung, nicht die letzte Verhandlung erster Instanz (anders Art VII Z 4 und 5 BGBl I 125/1999, ‚erster Instanz‘,
    `unterhalt1999`). `schlussDerVerhandlung`: `none`, wenn das Urteil vorliegt und dafür kein Tag angegeben ist. Nach Abs 6 ist
    sonst das bisher geltende Recht maßgeblich (nicht gerechnet).
    * @key 10001871/art23p3/abs5
    * @key 10001871/art23p3/abs6 -/
def neuesRecht (rechtskraft : Datum) (schlussDerVerhandlung : Option Datum) : Bool :=
  !Datum.lt rechtskraft ⟨1978, 7, 1⟩ &&
    (match schlussDerVerhandlung with | some s => !Datum.lt s ⟨1978, 7, 1⟩ | none => true)

/-- § 131 Abs 2 Z 2: Gilt für den Paragraphen bei einer Ehe von vor dem 1. August 2025 weiter die alte Fassung? Die Z 2 nennt
    §§ 1, 6, 10, 22, 35, 40 und 42; §§ 28 und 33 nennt sie nicht.
    * @key 10001871/p131/abs2/z2 -/
def altfassungFuerAltehen (paragraf : Nat) : Bool := [1, 6, 10, 22, 35, 40, 42].contains paragraf

/-- § 131 Abs 2 Z 1: Hat die Novelle 2025 den Paragraphen geändert oder (§ 35) aufgehoben? Genannt sind §§ 1, 6, 10, 22, 28, 33,
    40, 42 und die Aufhebung des § 35, also keine Bestimmung über Scheidung, Unterhalt oder Aufteilung (§§ 46 ff).
    * @key 10001871/p131/abs2/z1 -/
def geaendert2025 (paragraf : Nat) : Bool := [1, 6, 10, 22, 28, 33, 35, 40, 42].contains paragraf

/-- Die Novelle 2025 ändert keine Bestimmung ab § 46: Scheidung, Unterhalt und Aufteilung bleiben gleich. -/
theorem ehegNovelle2025OhneScheidungsfolgen (p : Nat) (h : 46 ≤ p) : geaendert2025 p = false := by
  simp [geaendert2025]; omega

/-- Die Paragraphen bis 45, die die Novelle 2025 geändert hat, vollzählig. -/
theorem ehegNovelle2025Liste : (List.range 46).filter geaendert2025 = [1, 6, 10, 22, 28, 33, 35, 40, 42] := by decide

/-- Alte Fassung für alte Ehen: die genannten Paragraphen, nicht §§ 28 und 33, obwohl auch diese 2025 geändert wurden. -/
theorem ehegAltfassungNurGenannte :
    [1, 6, 10, 22, 35, 40, 42].map altfassungFuerAltehen = [true, true, true, true, true, true, true] ∧
    altfassungFuerAltehen 28 = false ∧ altfassungFuerAltehen 33 = false ∧ geaendert2025 28 = true ∧ geaendert2025 33 = true := by
  decide

/-- Art XXIII § 3 Abs 5: Grenztage für Rechtskraft und Verhandlungsschluss. -/
theorem ehegNeuesRecht1978Grenze :
    neuesRecht ⟨1978, 6, 30⟩ none = false ∧ neuesRecht ⟨1978, 7, 1⟩ none = true ∧
    neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) = false ∧ neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 7, 1⟩) = true := by decide

/-- Grenztag 1999: eine am 31. Dezember 1999 geschlossene Verhandlung zählt nicht. -/
theorem ehegUnterhalt1999Grenze :
    unterhalt1999 ⟨1999, 12, 31⟩ = false ∧ unterhalt1999 ⟨2000, 1, 1⟩ = true := by decide

/-- Grenztage der Weiche 2025: Der 31. Juli 2025 ist alt, der 1. August 2025 neu. -/
theorem ehegNeuesRechtGrenze :
    ehefassung ⟨2025, 7, 31⟩ = .vor2025 ∧ ehefassung ⟨2025, 8, 1⟩ = .ab2025 := by decide

/-- Grenztage der Weiche 2018: Am 30. Juni 2018 gilt sie noch nicht, am 1. Juli 2018 schon. -/
theorem ehegVerfahren2018Grenze :
    verfahren2018 ⟨2018, 6, 30⟩ = false ∧ verfahren2018 ⟨2018, 7, 1⟩ = true := by decide

/-- § 131: Inkrafttreten und Anknüpfung an die Eheschließung, je beide Grenztage. -/
theorem ehegInkrafttreten131Grenze :
    inKraft2018 ⟨2018, 6, 30⟩ = false ∧ inKraft2018 ⟨2018, 7, 1⟩ = true ∧
    ehefaehigkeit2018 ⟨2018, 6, 30⟩ = false ∧ ehefaehigkeit2018 ⟨2018, 7, 1⟩ = true ∧
    inKraft2025 ⟨2025, 7, 31⟩ = false ∧ inKraft2025 ⟨2025, 8, 1⟩ = true := by decide

end AustrianLawLean.EheG.Geltung
