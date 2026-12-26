import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Veranstaltungsgesetz 2003: Pflichten während der Veranstaltung (§§ 10 Abs 4, 16, 17, 22)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 10 LTI40035726 (in Kraft seit 1. Jänner 2014), § 16
LTI40049212 (seit 6. Mai 2023), § 17 LTI40034343 (seit 21. November 2012), § 22 LTI40041928 (seit 1. Jänner 2019); abgerufen am
26. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 10 Abs 4 (Satzteile): „Die Verpflichtungen nach den Z 1 bis 3 bestehen nicht, sofern der Veranstalter dadurch sich selbst oder eine
der im § 38 VStG genannten Personen der Gefahr einer Strafverfolgung aussetzen würde. Derartige Gründe sind glaubhaft zu machen.“

§ 16 Abs 1 Satz 1: „Der Veranstalter hat während der Veranstaltung im Bereich der Betriebsanlage anwesend zu sein oder für die
Anwesenheit einer volljährigen, entscheidungsfähigen, körperlich und geistig geeigneten, verlässlichen und mit dem Betrieb
vertrauten Aufsichtsperson zu sorgen.“

§ 16 Abs 3: „Der Veranstalter hat die Veranstaltung sofort zu unterbrechen, abzubrechen oder abzusagen sowie alle sonst
erforderlichen Maßnahmen zu treffen, wenn er erkennt, dass die Erfordernisse nach § 3 erheblich beeinträchtigt werden.“

§ 16 Abs 8 Satz 1: „Soweit die Betriebsanlage hiefür nicht geeignet ist, ist bei Veranstaltungen in Gebäuden das Rauchen und die
Verwendung offenen Feuers (z. B. das Schwenken brennender Feuerzeuge bei Konzerten) oder sonstiger rauchender, glimmender oder
pyrotechnischer Gegenstände im Zuschauerraum verboten.“

§ 17 Abs 2: „Im sachlichen, örtlichen und zeitlichen Zusammenhang einer Veranstaltung ist es verboten, seine Gesichtszüge durch
Kleidung oder andere Gegenstände zu verhüllen oder zu verbergen, um seine Wiedererkennung zu verhindern.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Die Fassung des § 16 bis
5. Mai 2023 verweist in Abs 4 auf § 21 Abs 6 statt § 21 Abs 2; Abs 4 ist hier nicht modelliert.

## Rechtsprechung

Gesucht am 26. Dezember 2026 im RIS nach der Norm ‚VeranstaltungsG Tir 2003‘ (VwGH 15, LVwG 31 Treffer; die Rechtssätze des VwGH zu
§§ 2, 16 und 32 gelesen). »Adressat der im § 16 Tir VeranstG
normierten besonderen Pflichten ist ebenfalls der Veranstalter.« (VwGH 2005/05/0192, ECLI:AT:VWGH:2005:2005050192.X01). Die
Voraussetzungen der Aufsichtsperson prüft die Behörde gegenüber dem Veranstalter (ECLI:AT:VWGH:2005:2005050192.X02); die
Aufsichtsperson selbst hat daraus kein Recht auf Zulassung. Zu §§ 10, 17 und 22 kein Rechtssatz unter den Treffern des VwGH.

## Annahmen und Lesarten

1. **Wertungen** (Eignung und Verlässlichkeit, Beeinträchtigung nach § 3, „erkennt“, Eignung der Betriebsanlage) setzt der Aufrufer.
2. **§ 16 Abs 2 Satz 2:** Die Überwachungsbehörde ist zusätzlich zu verständigen, wenn die Gemeinde sie nicht ist. Die Voraussetzung
   („erfahrungsgemäß nicht ausgeschlossen“) ist eine Wertung.
3. **§ 17 Abs 2:** Zusammenhang und Zweck („um seine Wiedererkennung zu verhindern“) sind je eine Wertung; die Verhüllung ist eine
   Tatsache. Ohne den Zweck verbietet der Satz nichts.
4. **§ 10 Abs 4:** Die Ausnahme gilt nur für Einsicht, Kopien und Auskünfte (Z 1 bis 3), nicht für die Duldung der Maßnahmen (lit a) und
   nicht für die Sitzplätze (Z 4). Die Gründe müssen glaubhaft gemacht sein.

## Befunde

* Wer sich selbst belasten würde, darf Unterlagen und Auskünfte verweigern, muss aber den Zutritt dulden und Sitzplätze stellen
  (`selbstbelastung_nur_unterlagen`).

## Nicht modelliert

* § 16 Abs 4 (Mindestalter, siehe `TirVAG.Filmalter`), § 17 Abs 1 (allgemeines Verhalten der Besucher ohne greifbare Voraussetzung);
  § 10 Abs 1, 2, 3, 5 und 6 stehen in `TirVAG.Vollzug`.
* § 22 Satz 2: Die Ankündigung „jugendfrei“ und „Jugendverbot“ ist ein Recht („kann“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 Abs 4, 16, 17, 22 Tiroler Veranstaltungsgesetz (Aufsicht, Abbruch, Rauchen, Vermummung) | `selbstbelastung_nur_unterlagen`, `verhuellung_ohne_zweck_erlaubt`

namespace AustrianLawLean.TirVAG.Pflichten

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 16. -/
def fassung16 : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- Inkrafttreten der modellierten Fassung des § 10. -/
def fassung10 : Datum := { jahr := 2014, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 17. -/
def fassung17 : Datum := { jahr := 2012, monat := 11, tag := 21 }

/-- Inkrafttreten der modellierten Fassung des § 22. -/
def fassung22 : Datum := { jahr := 2019, monat := 1, tag := 1 }

/-- Eine Aufsichtsperson nach § 16 Abs 1. -/
structure Aufsicht where
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  geeignet : Wertung
  verlaesslich : Wertung
  mitBetriebVertraut : Wertung
  anwesend : Bool
  deriving Repr

/-- § 16 Abs 1: Ist die Anwesenheit gesichert? Der Veranstalter selbst oder eine geeignete, anwesende Aufsichtsperson. -/
def anwesenheit (stichtag : Datum) (veranstalterAnwesend : Bool) (aufsicht : Option Aufsicht) : Option Wertung :=
  if Datum.le fassung16 stichtag then
    some (if veranstalterAnwesend then .ja
      else match aufsicht with
        | none => .nein
        | some a => Wertung.und (Wertung.ofBool (a.anwesend && a.volljaehrig))
            (Wertung.und a.entscheidungsfaehig (Wertung.und a.geeignet (Wertung.und a.verlaesslich a.mitBetriebVertraut))))
  else none

/-- § 16 Abs 2 Satz 1: Darf der Veranstalter die Veranstaltung in einem Gebäude zulassen? `umfasst`: Sie ist vom baurechtlichen
Verwendungszweck oder von der gewerberechtlichen Betriebsform umfasst. -/
def inGebaeudeZulaessig (stichtag : Datum) (umfasst : Wertung) : Option Wertung :=
  if Datum.le fassung16 stichtag then some umfasst else none

/-- Wen der Veranstalter nach § 16 Abs 2 Satz 2 zu verständigen hat. -/
inductive Verstaendigung where
  | keine
  | gemeinde
  /-- Gemeinde und zusätzlich die Überwachungsbehörde. -/
  | gemeindeUndUeberwachung
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2: `nichtAusgeschlossen`: Eine Beeinträchtigung der Erfordernisse nach § 3 kann erfahrungsgemäß nicht
ausgeschlossen werden. -/
def verstaendigung (stichtag : Datum) (nichtAusgeschlossen : Wertung) (gemeindeIstUeberwachung : Bool) : Option Verstaendigung :=
  if Datum.le fassung16 stichtag then
    some (match nichtAusgeschlossen with
      | .ja => if gemeindeIstUeberwachung then .gemeinde else .gemeindeUndUeberwachung
      | .nein => .keine
      | .offen => .offen)
  else none

/-- § 16 Abs 3: Muss der Veranstalter sofort unterbrechen, abbrechen oder absagen? Er muss die erhebliche Beeinträchtigung
erkennen. -/
def mussAbbrechen (stichtag : Datum) (erheblichBeeintraechtigt erkannt : Wertung) : Option Wertung :=
  if Datum.le fassung16 stichtag then some (Wertung.und erheblichBeeintraechtigt erkannt) else none

/-- Eine Person, die als Filmvorführer beschäftigt werden soll. -/
structure Vorfuehrer where
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  geeignet : Wertung
  /-- Mit Vorführeinrichtungen, Schaltanlagen und Sicherheitsvorrichtungen vertraut. -/
  vertraut : Wertung
  deriving Repr

/-- § 16 Abs 5: Darf die Person als Filmvorführer beschäftigt werden? -/
def vorfuehrerZulaessig (stichtag : Datum) (v : Vorfuehrer) : Option Wertung :=
  if Datum.le fassung16 stichtag then
    some (Wertung.und (Wertung.ofBool v.volljaehrig)
      (Wertung.und v.entscheidungsfaehig (Wertung.und v.geeignet v.vertraut)))
  else none

/-- § 16 Abs 7: Braucht es einen Ordnungs-, Feuerschutz- und Rettungsdienst? Unbeschadet des Ordnerdienstes nach § 18 Abs 2. -/
def sicherheitsdienstPflicht (stichtag : Datum) (nichtAusgeschlossen : Wertung) : Option Wertung :=
  if Datum.le fassung16 stichtag then some nichtAusgeschlossen else none

/-- § 16 Abs 8 Satz 1: Sind Rauchen, offenes Feuer und glimmende oder pyrotechnische Gegenstände im Zuschauerraum verboten?
`anlageGeeignet`: die Betriebsanlage ist hiefür geeignet. Außerhalb von Gebäuden regelt Abs 8 nichts (`none`). -/
def rauchverbot (stichtag : Datum) (inGebaeude imZuschauerraum : Bool) (anlageGeeignet : Wertung) : Option Wertung :=
  if Datum.le fassung16 stichtag then
    if inGebaeude && imZuschauerraum then some (Wertung.nicht anlageGeeignet) else none
  else none

/-- § 17 Abs 2: Verstößt eine Verhüllung gegen das Verbot? -/
def vermummungVerboten (stichtag : Datum) (verhuellt : Bool) (zusammenhang zurVerhinderungDerWiedererkennung : Wertung) :
    Option Wertung :=
  if Datum.le fassung17 stichtag then
    some (Wertung.und (Wertung.ofBool verhuellt) (Wertung.und zusammenhang zurVerhinderungDerWiedererkennung))
  else none

/-- Was die Organe nach § 10 Abs 4 vom Veranstalter verlangen. -/
inductive Verlangen where
  /-- lit a: die Maßnahmen nach Abs 1 bis 3 dulden. -/
  | dulden
  /-- lit b Z 1: Einsicht in Unterlagen. -/
  | einsicht
  /-- lit b Z 2: Kopien zulassen. -/
  | kopien
  /-- lit b Z 3: Auskünfte. -/
  | auskunft
  /-- lit b Z 4: unentgeltliche Sitzplätze. -/
  | sitzplaetze
  deriving DecidableEq, Repr

/-- § 10 Abs 4: Besteht die Pflicht? `selbstbelastung`: Er würde sich oder eine Person des § 38 VStG der Gefahr einer
Strafverfolgung aussetzen; `glaubhaft`: die Gründe sind glaubhaft gemacht. -/
def pflichtNach10 (stichtag : Datum) (v : Verlangen) (selbstbelastung glaubhaft : Wertung) : Option Wertung :=
  if Datum.le fassung10 stichtag then
    some (match v with
      | .dulden | .sitzplaetze => .ja
      | .einsicht | .kopien | .auskunft => Wertung.nicht (Wertung.und selbstbelastung glaubhaft))
  else none

/-- § 22 Satz 1: Was der Kinoveranstalter aushängen muss. -/
inductive Aushang where
  /-- die Altersstufe, ab der der Film zugelassen ist. -/
  | abAlter (jahre : Nat)
  /-- dass er für Kinder und Jugendliche nicht zugelassen ist. -/
  | nichtFuerJugendliche
  deriving DecidableEq, Repr

/-- § 22 Satz 1: Pflichtinhalt des Aushangs im Eingangsbereich. `zugelassenAb = none`: nicht zugelassen. -/
def aushang (stichtag : Datum) (zugelassenAb : Option Nat) : Option Aushang :=
  if Datum.le fassung22 stichtag then
    some (match zugelassenAb with
      | some n => .abAlter n
      | none => .nichtFuerJugendliche)
  else none

/-- § 10 Abs 4: Die Selbstbelastung befreit nur von Unterlagen und Auskünften. -/
theorem selbstbelastung_nur_unterlagen (s : Datum) (hs : Datum.le fassung10 s = true) (v : Verlangen) :
    pflichtNach10 s v .ja .ja = some .nein ↔ v = .einsicht ∨ v = .kopien ∨ v = .auskunft := by
  cases v <;> simp [pflichtNach10, hs, Wertung.und, Wertung.nicht]

/-- § 17 Abs 2: Ohne den Zweck, die Wiedererkennung zu verhindern, ist eine Verhüllung nicht verboten. -/
theorem verhuellung_ohne_zweck_erlaubt (s : Datum) (hs : Datum.le fassung17 s = true) (v : Bool) (z : Wertung) :
    vermummungVerboten s v z .nein = some .nein := by
  cases v <;> cases z <;> simp [vermummungVerboten, hs, Wertung.und, Wertung.ofBool]

/-- Stichtag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

def beispielAufsicht : Aufsicht :=
  { volljaehrig := true, entscheidungsfaehig := .ja, geeignet := .ja, verlaesslich := .ja, mitBetriebVertraut := .ja,
    anwesend := true }

example : anwesenheit beispielTag true none = some .ja := by decide +kernel
example : anwesenheit beispielTag false none = some .nein := by decide +kernel
example : anwesenheit beispielTag false (some beispielAufsicht) = some .ja := by decide +kernel
example : anwesenheit beispielTag false (some { beispielAufsicht with anwesend := false }) = some .nein := by decide +kernel
example : anwesenheit beispielTag false (some { beispielAufsicht with volljaehrig := false }) = some .nein := by decide +kernel
example : anwesenheit beispielTag false (some { beispielAufsicht with verlaesslich := .offen }) = some .offen := by decide +kernel
example : anwesenheit ⟨2023, 5, 5⟩ true none = none := by decide +kernel
example : inGebaeudeZulaessig beispielTag .nein = some .nein := by decide +kernel
example : verstaendigung beispielTag .ja true = some .gemeinde := by decide +kernel
example : verstaendigung beispielTag .ja false = some .gemeindeUndUeberwachung := by decide +kernel
example : verstaendigung beispielTag .nein false = some .keine := by decide +kernel
example : verstaendigung beispielTag .offen false = some .offen := by decide +kernel
example : mussAbbrechen beispielTag .ja .ja = some .ja ∧ mussAbbrechen beispielTag .ja .nein = some .nein := by decide +kernel
example : vorfuehrerZulaessig beispielTag ⟨true, .ja, .ja, .ja⟩ = some .ja := by decide +kernel
example : vorfuehrerZulaessig beispielTag ⟨false, .ja, .ja, .ja⟩ = some .nein := by decide +kernel
example : sicherheitsdienstPflicht beispielTag .ja = some .ja := by decide +kernel
example : rauchverbot beispielTag true true .nein = some .ja := by decide +kernel
example : rauchverbot beispielTag true true .ja = some .nein := by decide +kernel
example : rauchverbot beispielTag false true .nein = none := by decide +kernel
example : rauchverbot beispielTag true false .nein = none := by decide +kernel
example : vermummungVerboten beispielTag true .ja .ja = some .ja := by decide +kernel
example : vermummungVerboten beispielTag false .ja .ja = some .nein := by decide +kernel
example : pflichtNach10 beispielTag .auskunft .ja .ja = some .nein := by decide +kernel
example : pflichtNach10 beispielTag .auskunft .ja .nein = some .ja := by decide +kernel
example : pflichtNach10 beispielTag .dulden .ja .ja = some .ja := by decide +kernel
example : aushang beispielTag (some 14) = some (.abAlter 14) := by decide +kernel
example : aushang beispielTag none = some .nichtFuerJugendliche := by decide +kernel
example : aushang ⟨2018, 12, 31⟩ none = none := by decide +kernel
example : pflichtNach10 beispielTag .kopien .ja .ja = some .nein :=
  (selbstbelastung_nur_unterlagen _ (by decide +kernel) _).mpr (Or.inr (Or.inl rfl))
example : vermummungVerboten beispielTag true .ja .nein = some .nein :=
  verhuellung_ohne_zweck_erlaubt _ (by decide +kernel) _ _

end AustrianLawLean.TirVAG.Pflichten
