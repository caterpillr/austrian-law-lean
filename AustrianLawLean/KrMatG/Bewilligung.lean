import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Kriegsmaterialgesetz: Verbringung, Ausnahmen, Globalbewilligung und Aufbewahrung (§§ 1, 3, 4, 5 KMG)

Quelle: Kriegsmaterialgesetz (KMG), BGBl. Nr. 540/1977, Gesetzesnummer 10000609, Gesamtfassung im RIS, Stand 2026-12-31.
Dokumentnummern der zitierten Wortlaute: § 3 NOR40154680, § 4 NOR40129948.
Fassungen, auf die sich die Funktionen stützen: § 3 Abs 1 in der Fassung BGBl. I Nr. 161/2013 (ab 2014-01-01, NOR40154680),
§ 5 Abs 2a und 3 sowie § 3 Abs 5 in den Fassungen ab 2012-06-30 (BGBl. I Nr. 72/2011). Das Modul nimmt einheitlich den
Fassungsstichtag 2014-01-01 (`fassungsstichtag`): Für Verbringungen davor gibt `befreitNach2aAb` `none` zurück. Die übrigen Funktionen (`befreitNach5Abs3`, `globalbewilligung`, `globalEnde`, `aufbewahrungBis`) prüfen den Stichtag nicht selbst. Das
heißt ‚nicht modelliert‘, nicht ‚nein‘.

Annahmen:
* Die Liste des Kriegsmaterials (§ 2 KMG, Verordnung) und die Güterkategorien lit a bis e (§ 5 Abs 2a Z 2) sind Tatsachen-Eingaben
  (`Gegenstand`); das Modul kennt keine Verordnung.
* Die Ausfuhrbewilligung des Herkunftsstaates (§ 5 Abs 2a Z 1) ist eine Tatsachen-Eingabe.
* Jahresfristen zählen den Jahrestag mit (wie in `Grundlagen.Strafenfenster`).

Lesarten (der Wortlaut entscheidet sie nicht):
* `globalEnde`: „für einen Zeitraum von drei Jahren“ (§ 3 Abs 5, NOR40154680) wird als Gültigkeit bis zum Jahrestag der Erteilung gelesen.
* `aufbewahrungBis`: „fünf Jahre, gerechnet ab Ende des Kalenderjahres“ (§ 4 Abs 2, NOR40129948) wird als Ende am 31. Dezember des fünften Jahres nach dem
  Verbringungsjahr gelesen.

## Geltungsbeginn

KMG § 10 Abs 2c: § 3 Abs 1, 1a, 5, § 4, § 5 Abs 1 bis 3 in der Fassung BGBl. I Nr. 72/2011 ab 2012-06-30; § 3 Abs 1 in der Fassung BGBl. I Nr. 161/2013 ab 2014-01-01 (§ 10 Abs 2e). Verbringungen vor 2014-01-01 sind nicht geprüft (`befreitNach2aAb`: `none`); für 2012-06-30 bis 2013-12-31 gibt es keinen eigenen Wert.

Die Voraussetzungen der Bewilligung nach § 3 Abs 1 (Z 1 bis 6, Abs 1a) sind Ermessensleitlinien; sie stehen nur als `Wertung`-Eingabe `abs1` bei der Globalbewilligung, sonst nicht modelliert. Die Erteilung selbst ist Ermessen („kann“); `globalbewilligung` gibt deshalb nie `ja`.

## Rechtsprechung

VwGH 97/01/1156 (Ermessensentscheidung nach § 3 Abs 1) und VwGH 2007/05/0160 (Tatbestände des § 3 Abs 1 Z 1 bis 6 sind Ermessensleitlinien, keine absoluten Versagungsgründe) stützen die offene Wertung `abs1`. Im RIS gesucht (31. 12. 2026): VwGH zur Norm § 4 und § 5 ohne Treffer; Volltexttreffer nur teilweise gesichtet.

## Befunde

Die Ausschlüsse der Globalbewilligung sind Tatsachen und fest; die Erteilung selbst ist Ermessen.

## Nicht modelliert

§ 3 Abs 1 Z 1 bis 6 und Abs 1a (Wertungen), § 3 Abs 2, 2a, 3, 4, 6 (absolutes Verbot für unzulässiges Kriegsmaterial, Tatsache, offen), 7, 8, 9; § 4 Abs 3 (Meldung); § 5 Abs 1 und 2 (Bundesminister); § 1 Abs 4 (Vermittlung); § 8 Abs 2 (Versuch).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 2, 3 Abs 5, 4 Abs 2, 5 Abs 2a und 3 KMG (Verbringung, Ausnahmen, Globalbewilligung, Aufbewahrung) | `beispielEinfuhrEU`, `beispielGlobal`

namespace AustrianLawLean.KrMatG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassungsstichtag dieses Moduls (siehe Dateikopf). -/
def fassungsstichtag : Datum := ⟨2014, 1, 1⟩

/-- Art der Verbringung über die Staatsgrenze (§ 1 Abs 2 KMG). -/
inductive Art where
  | einfuhr
  | ausfuhr
  | durchfuhr
  deriving DecidableEq, BEq, Repr

/-- Eine Verbringung. `innerhalbEU` ist wahr für § 1 Abs 2 Z 1 bis 3: Einfuhr aus einem anderen EU-Mitgliedstaat, Ausfuhr in einen
anderen EU-Mitgliedstaat, Durchfuhr aus einem anderen in einen anderen EU-Mitgliedstaat. Pflichtfeld, keine Voreinstellung. -/
structure Verbringung where
  art : Art
  innerhalbEU : Bool
  deriving DecidableEq, Repr

/-- Die Güter, die § 5 Abs 2a Z 2 lit a bis e von der Ausnahme ausnimmt. Jedes Feld ist eine Tatsache ohne Voreinstellung. -/
structure Gegenstand where
  /-- lit a: Kriegsmaterial im Sinne des § 1 Abschnitt I Z 7 der Kriegsmaterialverordnung, BGBl. Nr. 624/1977. -/
  kmvAbschnittIZ7 : Bool
  /-- lit b: Anti-Personen-Minen (BGBl. I Nr. 13/1997). -/
  antiPersonenMinen : Bool
  /-- lit c: blindmachende Laserwaffen (BGBl. I Nr. 4/1998). -/
  blindmachendeLaserwaffen : Bool
  /-- lit d: Streumunition (BGBl. I Nr. 12/2008). -/
  streumunition : Bool
  /-- lit e: sonstige Güter mit vergleichbaren gesetzlichen Beschränkungen. -/
  vergleichbarBeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Kein Gut nach lit a bis e (`wahr`, wenn alle fünf Tatsachen `falsch` sind). -/
def Gegenstand.ohneBesondere (g : Gegenstand) : Bool :=
  !(g.kmvAbschnittIZ7 || g.antiPersonenMinen || g.blindmachendeLaserwaffen || g.streumunition || g.vergleichbarBeschraenkt)

/-- § 5 Abs 2a KMG: Ein- oder Durchfuhr aus einem anderen EU-Mitgliedstaat ohne Bewilligung nach § 3. `herkunftOk` ist die Tatsache,
dass eine Ausfuhrbewilligung des Herkunftsstaates vorliegt oder nach dessen Recht nicht nötig ist (Z 1).
Ergebnis `false` heißt nur: diese Ausnahme greift nicht. Ob dann eine Bewilligung nach § 3 nötig ist, sagt dieses Modul nicht. -/
def befreitNach2a (v : Verbringung) (herkunftOk : Bool) (g : Gegenstand) : Bool :=
  v.innerhalbEU && (decide (v.art = Art.einfuhr) || decide (v.art = Art.durchfuhr)) && herkunftOk && g.ohneBesondere

/-- Fassungsstichtag: vor 2014-01-01 keine Antwort (`none`), sonst `befreitNach2a`. -/
def befreitNach2aAb (tatzeit : Datum) (v : Verbringung) (herkunftOk : Bool) (g : Gegenstand) : Option Bool :=
  Fassungsstichtag.abStichtag fassungsstichtag tatzeit (befreitNach2a v herkunftOk g)

/-- Zweck einer Ausfuhr nach § 5 Abs 3 KMG; `anderer` erfasst jeden anderen Zweck. -/
inductive Zweck where
  | vorfuehrung
  | ausstellung
  | wartung
  | reparatur
  /-- Rücksendung im Anschluss an einen derartigen Vorgang. -/
  | ruecksendung
  | anderer
  deriving DecidableEq, BEq, Repr

/-- § 5 Abs 3 KMG: Ausfuhr in einen anderen EU-Mitgliedstaat ohne Bewilligung zu Vorführung, Ausstellung, Wartung, Reparatur oder
zur Rücksendung. Die Ausnahme gilt nicht für Güter nach § 5 Abs 2a Z 2 (`ohneBesondere = false`). -/
def befreitNach5Abs3 (v : Verbringung) (z : Zweck) (g : Gegenstand) : Bool :=
  v.innerhalbEU && decide (v.art = Art.ausfuhr) && decide (z ≠ Zweck.anderer) && g.ohneBesondere

/-- Tatsachen eines Antrags auf Globalbewilligung (§ 3 Abs 5 KMG). Alle Felder sind Pflichtfelder. -/
structure Globalantrag where
  /-- Inhaber einer Gewerbeberechtigung für das Waffengewerbe (§ 139 Abs 1 Z 2 GewO). -/
  waffengewerbe : Bool
  /-- glaubhaft gemacht: regelmäßige Verbringungen innerhalb der EU (§ 1 Abs 2 Z 2). -/
  regelmaessigInnerhalbEU : Bool
  /-- Kriegsmaterial nach § 5 Abs 2a Z 2 lit a bis e; dafür darf keine Globalbewilligung erteilt werden. -/
  besondereGueter : Bool
  deriving DecidableEq, Repr

/-- Die Tatsachen schließen eine Globalbewilligung aus (§ 3 Abs 5 Satz 1 und 3 KMG). -/
def Globalantrag.ausgeschlossen (a : Globalantrag) : Bool :=
  !(a.waffengewerbe && a.regelmaessigInnerhalbEU) || a.besondereGueter

/-- Ob eine Globalbewilligung erteilt wird: `nein`, wenn die Tatsachen sie ausschließen (feststehend schlägt offen) oder die
Voraussetzungen des § 3 Abs 1 KMG (Wertung `abs1`) verneint sind, sonst höchstens `offen`: § 3 Abs 5 sagt „kann erteilt werden“,
und die Entscheidung ist Ermessen (§ 3 Abs 1, VwGH 97/01/1156). -/
def globalbewilligung (a : Globalantrag) (abs1 : Wertung) : Wertung :=
  if a.ausgeschlossen then .nein
  else match abs1 with
    | .nein => .nein
    | _ => .offen

/-- Ende der Gültigkeit einer Globalbewilligung, die am Tag `erteilt` beginnt und `n` Zeiträume von je drei Jahren umfasst
(Erteilung und Verlängerungen, § 3 Abs 5 KMG). Lesart: der Jahrestag zählt mit. -/
def globalEnde (erteilt : Datum) (n : Nat) : Datum :=
  erteilt.plusJahre (3 * n)

/-- Letzter Tag der Aufbewahrung nach § 4 Abs 2 KMG für Verbringungen im Kalenderjahr `j`: fünf Jahre ab dem Ende dieses Jahres.
Lesart (siehe Dateikopf). -/
def aufbewahrungBis (j : Nat) : Datum :=
  (⟨j, 12, 31⟩ : Datum).plusJahre 5

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Einfuhr aus einem anderen EU-Staat. -/
def beispielEinfuhrEU : Verbringung := ⟨.einfuhr, true⟩

/-- Gut ohne die Güter lit a bis e. -/
def beispielOhne : Gegenstand :=
  ⟨false, false, false, false, false⟩

/-- Gut der Anti-Personen-Minen (lit b). -/
def beispielMinen : Gegenstand :=
  { beispielOhne with antiPersonenMinen := true }

/-- Ein Antrag, der die Tatsachen erfüllt. -/
def beispielGlobal : Globalantrag := ⟨true, true, false⟩

example : befreitNach2a beispielEinfuhrEU true beispielOhne = true := by decide
example : befreitNach2a beispielEinfuhrEU true beispielMinen = false := by decide
example : befreitNach2a beispielEinfuhrEU false beispielOhne = false := by decide
example : befreitNach5Abs3 ⟨.ausfuhr, true⟩ .reparatur beispielOhne = true := by decide
example : befreitNach5Abs3 ⟨.ausfuhr, true⟩ .reparatur beispielMinen = false := by decide
example : globalbewilligung beispielGlobal .offen = .offen := by decide
example : globalbewilligung beispielGlobal .ja = .offen := by decide
example : globalbewilligung beispielGlobal .nein = .nein := by decide
example : globalbewilligung { beispielGlobal with besondereGueter := true } .ja = .nein := by decide
example : globalEnde ⟨2027, 3, 15⟩ 1 = ⟨2030, 3, 15⟩ := by decide
example : aufbewahrungBis 2026 = ⟨2031, 12, 31⟩ := by decide
example : befreitNach2aAb ⟨2013, 12, 31⟩ beispielEinfuhrEU true beispielOhne = none := by decide

/-! ### Sätze -/

/-- Eine Ausfuhr fällt nie unter die Ausnahme des § 5 Abs 2a KMG (die nur Ein- und Durchfuhren nennt). -/
theorem ausfuhr_nie_nach_2a (b herkunftOk : Bool) (g : Gegenstand) :
    befreitNach2a ⟨.ausfuhr, b⟩ herkunftOk g = false := by
  cases herkunftOk <;> simp [befreitNach2a]

/-- Besondere Güter (lit a bis e) sind nie nach § 5 Abs 2a befreit, auch nicht bei Einfuhr aus einem EU-Staat mit Ausfuhrbewilligung. -/
theorem besondere_nie_nach_2a (v : Verbringung) (herkunftOk : Bool) (g : Gegenstand)
    (h : g.ohneBesondere = false) : befreitNach2a v herkunftOk g = false := by
  simp [befreitNach2a, h]

/-- Dieselbe Grenze gilt für die Ausfuhr zu Vorführung und Co. nach § 5 Abs 3 KMG. -/
theorem besondere_nie_nach_5Abs3 (v : Verbringung) (z : Zweck) (g : Gegenstand)
    (h : g.ohneBesondere = false) : befreitNach5Abs3 v z g = false := by
  simp [befreitNach5Abs3, h]

/-- Schließen die Tatsachen eine Globalbewilligung aus, ist das Ergebnis `nein`, egal welche Wertung der Voraussetzungen gilt. -/
theorem global_ausgeschlossen_nein (a : Globalantrag) (abs1 : Wertung)
    (h : a.ausgeschlossen = true) : globalbewilligung a abs1 = .nein := by
  simp [globalbewilligung, h]

/-- Besondere Güter schließen die Globalbewilligung aus (§ 3 Abs 5 Satz 3 KMG). -/
theorem global_besondere_ausgeschlossen (a : Globalantrag) (h : a.besondereGueter = true) :
    a.ausgeschlossen = true := by
  simp [Globalantrag.ausgeschlossen, h]

end AustrianLawLean.KrMatG.Bewilligung
