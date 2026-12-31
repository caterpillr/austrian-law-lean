import AustrianLawLean.StWG.Gesetze
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Starkstromwege: welches Gesetz gilt und wann eine Bewilligung entfällt (§§ 1 bis 3)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund: § 1 `NOR12069352`, § 2 `NOR12069353` (gültig ab 1. März 1968), § 3 `NOR40236759` (ab 28. Juli 2021).
* Wien: § 1 `LWI40001639` (ab 1. Jänner 2014), § 3 `LWI40015446` (ab 13. Juli 2022).
* § 3: Oö `LOO40023505` (ab 20. April 2022), Stmk `LST40028988` (ab 12. März 2022), Bgld `LBG40024603` (ab 21. April
  2022), Vbg `LVB40042494` (ab 23. Februar 2022 bis 31. Dezember 2026).

**Wortlaut** (Bund, § 1 Abs 1): „Den Vorschriften dieses Bundesgesetzes unterliegen elektrische Leitungsanlagen für
Starkstrom, die sich auf zwei oder mehrere Bundesländer erstrecken.“ § 2 Abs 3: „Starkstrom im Sinne dieses
Bundesgesetzes ist elektrischer Strom mit einer Spannung über 42 Volt oder einer Leistung von mehr als 100 Watt.“

Bund § 3 Abs 2: „Sofern keine Zwangsrechte gemäß § 11 oder § 18 in Anspruch genommen werden, sind von der
Bewilligungspflicht folgende Leitungsanlagen ausgenommen:“ Z 1 „elektrische Leitungsanlagen bis 45 000 Volt, nicht
jedoch Freileitungen über 1 000 Volt;“

Vorarlberg § 3 Abs 2: „Der Austausch oder die Erneuerung von Leiterseilen, Erdungen, Isolatoren und Zubehörteilen ist
jedenfalls keine wesentliche Änderung nach Abs. 1 letzter Satz; dies gilt nicht, soweit dadurch eine weitergehende
Inanspruchnahme von Grundstücken notwendig wird.“

Wien § 3 Abs 1 Satz 3: „Änderungen, die der Instandhaltung oder der Ertüchtigung der Leitungsanlage im Hinblick auf den
Stand der Technik dienen, gehen nicht über den Rahmen der erteilten Bewilligung hinaus.“

## Rechtsprechung

* VwGH 2. 4. 2009, 2007/05/0244 (Stmk § 3 Abs 2), ECLI:AT:VWGH:2009:2007050244.X00, als Rechtssatz wiedergegeben in VwGH
  8. 9. 2021, Ra 2018/04/0180, ECLI:AT:VWGH:2021:RA2018040180.L01: »die Ausnahme von der Bewilligungspflicht nur insoweit,
  als nach dem Inhalt und dem Umfang des eingereichten Vorhabens keine Zwangsrechte begründet werden sollen«
  (`zwangsrechte_keine_ausnahme`). Die Steiermark sagt das im Modell wie der Bund.

## Befunde

* Die Kompetenz folgt der Trasse: Überquert die Leitung die Grenze zweier Länder, gilt nur das Bundesgesetz, auch in
  Ländern ohne Ausführungsgesetz im Modell (`zwei_laender_bund`).
* Eine Freileitung über 1 000 Volt ist nie nach Z 1 ausgenommen, auch nicht unter 45 000 Volt (`freileitung_ueber_1000_nicht_z1`).
* Anlagen, die beim Inkrafttreten rechtmäßig bestanden, sind nicht berührt; Vorarlberg fingiert stattdessen eine
  Bewilligung (`vbg_altanlage_bewilligt`).
* Werden Zwangsrechte gebraucht, ist keine Anlage ausgenommen (`zwangsrechte_keine_ausnahme`).

## Geltungsbeginn

Jede Funktion mit Stichtag antwortet vor dem Beginn der modellierten Fassung (`fassungAb`) mit `none`.

## Nicht modelliert

Die Gesetze von Kärnten, Niederösterreich, Salzburg und Tirol; die bei Inkrafttreten oder einer Novelle anhängigen
Verfahren, die nach den früheren Vorschriften zu Ende zu führen sind (Bund § 28 Abs 3 und 5, Wien § 17 Abs 3 und 4, Vbg
§ 25 Abs 3, Bgld § 25 Abs 3 und 4, Oö und Stmk ebenso); Vorarlbergs § 25 Abs 4 und 5 (Novellen); Altanlagen, auf die eine Novelle des § 3 Abs 2
nicht anzuwenden ist (Stmk § 24a Abs 1: vor dem 19. Februar 1999 bestehende; Oö Art. IV Abs 3 der Novelle LGBl 20/1999):
`vonBewilligungAusgenommen` setzt eine danach errichtete Anlage voraus; die Behördenzuständigkeit; das Vorprüfungsverfahren (§ 4);
Bewilligungsansuchen (§ 6); die Abstimmungs- und Anhörungsregeln des § 7; die Leitungsdokumentation; das Grundsatzgesetz; die
Zugehörigkeit der Leitungsanlagen (Bund § 22, nach § 28 Abs 4 auch für Altanlagen); der Übergang der Bewilligung auf
Erwerber (Vbg § 7 Abs 6); Wien § 7 Abs 3 (ohne Bewilligung errichtete Anlagen sind zu beseitigen) und § 14b Abs 2
(Pflichten des Betreibers bei der Kontrolle).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 3 Starkstromwegegesetze (Geltungsbereich, Bewilligungsausnahmen, Änderungen) | `zwei_laender_bund`, `zwangsrechte_keine_ausnahme`, `freileitung_ueber_1000_nicht_z1`, `vbg_altanlage_bewilligt`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Leitungsanlage, soweit es für Geltung und Bewilligungsausnahme darauf ankommt. -/
structure Anlage where
  /-- Spannung in Volt. -/
  volt : Nat
  /-- Leistung in Watt. -/
  watt : Nat
  /-- Die Länder, auf die sich die Anlage erstreckt (Überquerung der Grenze nach Bund § 2 Abs 2). -/
  laender : List Bundesland
  /-- Liegt die Anlage innerhalb des dem Eigentümer der Anlage gehörenden Geländes? -/
  aufEigenemGelaende : Bool
  /-- Dient sie ausschließlich Eisenbahn, Bergbau, Luftfahrt, Schifffahrt, Post, Landesverteidigung oder Fernmeldezwecken? -/
  nurSonderzweck : Bool
  deriving Repr

/-- Welches der modellierten Gesetze gilt. -/
inductive Anwendung where
  /-- Kein Starkstrom im Sinn des § 2. -/
  | keinStarkstrom
  /-- Vom Geltungsbereich ausgenommen (§ 1). -/
  | ausgenommen
  /-- Dieses Gesetz gilt. -/
  | gesetz (g : Gesetz)
  /-- Das Land hat ein eigenes Gesetz, das hier nicht modelliert ist. -/
  | nichtModelliert (l : Bundesland)
  deriving DecidableEq, Repr

/-- Die Ausführungsgesetze der modellierten Länder. -/
def landesgesetz : Bundesland → Option Gesetz
  | .wien => some .wien
  | .oberoesterreich => some .ooe
  | .steiermark => some .stmk
  | .burgenland => some .bgld
  | .vorarlberg => some .vbg
  | _ => none

/-- Starkstrom: Spannung über 42 Volt oder Leistung von mehr als 100 Watt (§ 2 Abs 3 Bund, § 2 der Ländergesetze). -/
def istStarkstrom (volt watt : Nat) : Bool := decide (42 < volt) || decide (100 < watt)

/-- § 1 und § 2: welches Gesetz gilt. Ohne Land ist die Frage nicht beantwortbar (`none`). -/
def anwendung (a : Anlage) : Option Anwendung :=
  match a.laender.eraseDups with
  | [] => none
  | l :: rest =>
    if istStarkstrom a.volt a.watt = false then some .keinStarkstrom
    else if a.aufEigenemGelaende || a.nurSonderzweck then some .ausgenommen
    else if rest.isEmpty then
      match landesgesetz l with
      | some g => some (.gesetz g)
      | none => some (.nichtModelliert l)
    else some (.gesetz .bund)

/-- Teil einer Anlage im Sinn des § 3 Abs 2 Z 3. -/
inductive Anbindung where
  /-- Weder Kabelauf- oder -abführung noch Tragwerk oder Anbindungs-Freileitung. -/
  | keine
  /-- Kabelauf- oder -abführung samt dazugehörigem Freileitungstragwerk. -/
  | kabelMitTragwerk
  /-- Freileitung, die für die Anbindung eines solchen Tragwerks notwendig ist und nur diesem Zweck dient. -/
  | anbindungsFreileitung
  deriving DecidableEq, Repr

/-- Die Tatsachen für die Bewilligungsausnahme (§ 3 Abs 2, Vbg § 3 Abs 3). -/
structure Ausnahmefall where
  volt : Nat
  freileitung : Bool
  /-- Gehört die Anlage zu einer Eigenkraftanlage (Vbg: Eigenanlage)? -/
  eigenkraft : Bool
  anbindung : Anbindung
  /-- Werden Zwangsrechte (Leitungsrechte oder Enteignung) in Anspruch genommen? -/
  zwangsrechte : Bool
  deriving Repr

/-- Z 1: bis 45 000 Volt, nicht jedoch Freileitungen über 1 000 Volt. -/
def z1 (f : Ausnahmefall) : Bool := decide (f.volt ≤ 45000) && !(f.freileitung && decide (1000 < f.volt))

/-- Z 3: Kabelauf- und -abführungen mit Tragwerk; die Anbindungs-Freileitungen nur bis 45 000 Volt. -/
def z3 (f : Ausnahmefall) : Bool :=
  match f.anbindung with
  | .keine => false
  | .kabelMitTragwerk => true
  | .anbindungsFreileitung => decide (f.volt ≤ 45000)

/-- § 3 Abs 2 (Vbg § 3 Abs 3): ist die Anlage von der Bewilligungspflicht ausgenommen? -/
def vonBewilligungAusgenommen (g : Gesetz) (stichtag : Datum) (f : Ausnahmefall) : Option Bool :=
  if giltAm .bewilligung g stichtag = false then none
  else some (!f.zwangsrechte && (z1 f || f.eigenkraft || z3 f))

/-- Wien § 3 Abs 4: Recht auf ein Bewilligungsverfahren auch ohne Zwangsrechte, bei Anlagen nach Z 1 mit kundenseitigen
    Teilen auf einem Grundstück, das nicht im physischen Besitz des Kunden steht. -/
def antragsrechtOhneZwang (f : Ausnahmefall) (kundenTeileAufFremdemGrund : Bool) : Bool :=
  z1 f && kundenTeileAufFremdemGrund

/-- Die Art einer Änderung einer bestehenden Leitungsanlage, soweit die Ländertexte sie benennen. -/
inductive Aenderung where
  /-- Austausch oder Erneuerung von Leiterseilen, Erdungen, Isolatoren oder Zubehörteilen (Vbg § 3 Abs 2). -/
  | austauschZubehoer (weitergehendeInanspruchnahme : Bool)
  /-- Instandhaltung oder Ertüchtigung im Hinblick auf den Stand der Technik (Wien § 3 Abs 1). -/
  | instandhaltungOderErtuechtigung
  /-- Eine andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Braucht die Änderung nach den ausdrücklichen Regeln der Länder keine neue Bewilligung? `nein` heißt: keine neue
    Bewilligung. `offen`: Der Text sagt es nicht. -/
def aenderungBewilligungsbeduerftig (g : Gesetz) (stichtag : Datum) (a : Aenderung) : Option Wertung :=
  if giltAm .bewilligung g stichtag = false then none
  else match g, a with
    | .vbg, .austauschZubehoer false => some .nein
    | .wien, .instandhaltungOderErtuechtigung => some .nein
    | _, _ => some .offen

/-- Was die Übergangsbestimmungen über Anlagen sagen, die beim Inkrafttreten rechtmäßig bestanden. -/
inductive Altanlage where
  /-- Die Bestimmungen des Gesetzes berühren die Anlage nicht (beim Bund gilt § 22 trotzdem, § 28 Abs 4). -/
  | unberuehrt
  /-- Die Anlage gilt als nach diesem Gesetz bewilligt (Vorarlberg). -/
  | giltAlsBewilligt
  /-- Die Übergangsregel greift nicht: Es gilt das Gesetz. -/
  | keineAusnahme
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Bund, § 17 Abs 1 Wien, § 25 Abs 1 Oö, Bgld und Vbg, § 24 Stmk. `bestandBeiInkrafttreten`: bestand die
    Anlage nach den bisher geltenden Bestimmungen rechtmäßig, als das Gesetz in Kraft trat? -/
def altanlage (g : Gesetz) (bestandBeiInkrafttreten : Bool) : Altanlage :=
  if !bestandBeiInkrafttreten then .keineAusnahme
  else if g = .vbg then .giltAlsBewilligt
  else .unberuehrt

/-- Überquert die Anlage eine Ländergrenze, gilt das Bundesgesetz. -/
theorem zwei_laender_bund (a : Anlage) (l m : Bundesland) (rest : List Bundesland)
    (h : a.laender.eraseDups = l :: m :: rest) (hs : istStarkstrom a.volt a.watt = true)
    (he : a.aufEigenemGelaende = false) (hz : a.nurSonderzweck = false) :
    anwendung a = some (.gesetz .bund) := by
  simp [anwendung, h, hs, he, hz]

/-- Werden Zwangsrechte gebraucht, ist keine Anlage von der Bewilligung ausgenommen. -/
theorem zwangsrechte_keine_ausnahme (g : Gesetz) (stichtag : Datum) (f : Ausnahmefall)
    (h : f.zwangsrechte = true) (hs : giltAm .bewilligung g stichtag = true) :
    vonBewilligungAusgenommen g stichtag f = some false := by
  simp [vonBewilligungAusgenommen, h, hs]

/-- Eine Freileitung über 1 000 Volt fällt nie unter Z 1. -/
theorem freileitung_ueber_1000_nicht_z1 (f : Ausnahmefall) (hf : f.freileitung = true) (hv : 1000 < f.volt) :
    z1 f = false := by
  simp [z1, hf, hv]

/-- Nur Vorarlberg fingiert für Altanlagen eine Bewilligung. -/
theorem vbg_altanlage_bewilligt (g : Gesetz) : altanlage g true = .giltAlsBewilligt ↔ g = .vbg := by
  cases g <;> simp [altanlage]

example : altanlage .vbg true = .giltAlsBewilligt := by decide
example : altanlage .bund true = .unberuehrt := by decide
example : altanlage .wien false = .keineAusnahme := by decide

/-- Eine 30 000-Volt-Freileitung von Wien nach Niederösterreich: Bundesgesetz. -/
def beispielUeberGrenze : Anlage :=
  { volt := 30000, watt := 0, laender := [.wien, .niederoesterreich], aufEigenemGelaende := false, nurSonderzweck := false }

example : anwendung beispielUeberGrenze = some (.gesetz .bund) := by decide
example : anwendung { beispielUeberGrenze with laender := [.wien] } = some (.gesetz .wien) := by decide
example : anwendung { beispielUeberGrenze with laender := [.wien, .wien] } = some (.gesetz .wien) := by decide
example : anwendung { beispielUeberGrenze with laender := [.tirol] } = some (.nichtModelliert .tirol) := by decide
example : anwendung { beispielUeberGrenze with laender := [] } = none := by decide
example : anwendung { beispielUeberGrenze with aufEigenemGelaende := true } = some .ausgenommen := by decide
example : anwendung { beispielUeberGrenze with volt := 42, watt := 100 } = some .keinStarkstrom := by decide
example : anwendung { beispielUeberGrenze with volt := 43, watt := 100 } ≠ some .keinStarkstrom := by decide
example : anwendung { beispielUeberGrenze with volt := 42, watt := 101 } ≠ some .keinStarkstrom := by decide

/-- Ein Erdkabel mit 45 000 Volt ohne Zwangsrechte. -/
def beispielKabel : Ausnahmefall :=
  { volt := 45000, freileitung := false, eigenkraft := false, anbindung := .keine, zwangsrechte := false }

example : vonBewilligungAusgenommen .bund ⟨2026, 3, 1⟩ beispielKabel = some true := by decide
example : vonBewilligungAusgenommen .bund ⟨2026, 3, 1⟩ { beispielKabel with volt := 45001 } = some false := by decide
example : vonBewilligungAusgenommen .bund ⟨2026, 3, 1⟩ { beispielKabel with freileitung := true, volt := 1000 } = some true := by decide
example : vonBewilligungAusgenommen .bund ⟨2026, 3, 1⟩ { beispielKabel with freileitung := true, volt := 1001 } = some false := by decide
example : vonBewilligungAusgenommen .bund ⟨2026, 3, 1⟩ { beispielKabel with zwangsrechte := true } = some false := by decide
example : vonBewilligungAusgenommen .vbg ⟨2026, 3, 1⟩ { beispielKabel with volt := 110000, eigenkraft := true } = some true := by decide
example : vonBewilligungAusgenommen .stmk ⟨2026, 3, 1⟩
    { beispielKabel with volt := 110000, anbindung := .kabelMitTragwerk } = some true := by decide
example : vonBewilligungAusgenommen .stmk ⟨2026, 3, 1⟩
    { beispielKabel with volt := 110000, anbindung := .anbindungsFreileitung } = some false := by decide
example : vonBewilligungAusgenommen .bund ⟨1960, 1, 1⟩ beispielKabel = none := by decide
example : antragsrechtOhneZwang beispielKabel true = true := by decide
example : antragsrechtOhneZwang beispielKabel false = false := by decide
example : aenderungBewilligungsbeduerftig .vbg ⟨2026, 3, 1⟩ (.austauschZubehoer false) = some .nein := by decide
example : aenderungBewilligungsbeduerftig .vbg ⟨2026, 3, 1⟩ (.austauschZubehoer true) = some .offen := by decide
example : aenderungBewilligungsbeduerftig .wien ⟨2026, 3, 1⟩ .instandhaltungOderErtuechtigung = some .nein := by decide
example : aenderungBewilligungsbeduerftig .bund ⟨2026, 3, 1⟩ .instandhaltungOderErtuechtigung = some .offen := by decide
example : aenderungBewilligungsbeduerftig .wien ⟨1960, 1, 1⟩ .sonstige = none := by decide

end AustrianLawLean.StWG
