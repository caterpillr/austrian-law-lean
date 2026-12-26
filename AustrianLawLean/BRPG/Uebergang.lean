import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BRPG.Kommission
import AustrianLawLean.BRPG.Pruefung

/-!
# Berufsreifeprüfung: Übergangsrecht (§§ 11b, 11c, 12 BRPG) und Wiederholung bei alten Antritten

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Berufsreifeprüfungsgesetz (BRPG), BGBl. I Nr. 68/1997
(Gesetzesnummer `10010064`): § 11b (`NOR40100911`, seit 1. September 2008), § 11c (`NOR40128633`, seit 21. Mai 2011), § 12
(`NOR40275532`); frühere Fassungen § 7 (`NOR40100905`) und § 8a (`NOR40100907`, `NOR40173184`).

Zitate:
* **§ 11b Satz 1 BRPG:** „Prüfungskandidaten, die zum Zeitpunkt des In-Kraft-Tretens des Bundesgesetzes BGBl. I Nr.
  118/2008 bereits zur Berufsreifeprüfung zugelassen wurden, sind berechtigt, die Berufsreifeprüfung nach der zum
  Zeitpunkt der Zulassung geltenden Rechtslage zu absolvieren oder im Wege über den Vorsitzenden der zulassenden
  Prüfungskommission eine neuerliche Zulassung nach Maßgabe der Bestimmungen dieses Bundesgesetzes in der Fassung des
  Bundesgesetzes BGBl. I Nr. 118/2008 zu begehren.“
* **§ 11b Satz 2 BRPG** (Auszug): „bis zum Ablauf des 31. Dezember 2008 den Antrag zu stellen, die Berufsreifeprüfung
  nach der am 31. August 2008 geltenden Rechtslage zu absolvieren.“
* **§ 11c Satz 2 BRPG** (Auszug): „bis zum Ablauf des 31. Dezember 2011 den Antrag zu stellen, die Berufsreifeprüfung
  nach der am 1. Jänner 2011 geltenden Rechtslage zu absolvieren.“
* **§ 12 Abs 4 letzter Satz BRPG:** „Gemäß § 8 dieses Bundesgesetzes in der Fassung vor der Novelle BGBl. I Nr. 91/2005
  anerkannte Lehrgänge zur Vorbereitung auf die Berufsreifeprüfung gelten für die Dauer der Anerkennung als Lehrgänge im
  Sinne des neuen § 8.“
* **§ 12 Abs 11 BRPG** (Auszug): „§ 7 Abs. 4 und § 8a Abs. 5 gelten für Prüfungen, die ab diesem Zeitpunkt abgelegt
  wurden.“ (Zeitpunkt: 1. September 2015.)
* **§ 8a Abs 5 BRPG:** „Nicht bestandene Abschlussprüfungen oder Abschlussprüfungen, die wegen vorgetäuschter Leistungen
  nicht beurteilt wurden, dürfen jeweils nach Ablauf von zwei Monaten höchstens dreimal wiederholt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 11b und § 12 Abs 5: BGBl. I Nr. 118/2008 trat am 1. September 2008 in Kraft. (§ 11c Satz 1 betrifft nur § 3
Abs 1a; Satz 2 für noch nicht Zugelassene nennt diese Einschränkung nicht.) § 11c: BGBl. I Nr. 32/2011, in Kraft mit
Ablauf des Tages der Kundmachung; das RIS führt § 11c ab 21. Mai 2011. Die Wiederholungsregeln nehmen den Tag des
nicht bestandenen Antritts als `stichtag`.

## Rechtsprechung

Abfrage am 26. Dezember 2026 (`BRPG 1997` §§ 11b, 11c): 0 Rechtssätze. Entscheidungstexte: nur die in `BRPG.Widerspruch` genannten Suchen; die Treffer sind, soweit nicht dort genannt, nicht gelesen.

## Annahmen

1. Der Tag der Zulassung am Inkrafttretenstag selbst ist `offen` (‚zum Zeitpunkt des In-Kraft-Tretens bereits
   zugelassen‘).
2. Für Antritte vor dem 1. September 2015 gilt die Vorfassung: drei Monate, höchstens zwei Wiederholungen. Für die
   Abschlussprüfung eines Lehrgangs (§ 8a) stand in der Fassung 1. September 2015 bis 1. April 2017 in Abs 2 zugleich
   ‚frühestens nach Ablauf von drei Monaten‘ (für ‚Teilprüfungen‘) und in Abs 5 ‚zwei Monate‘: zwischen beiden Enden
   `offen`.
3. Ist der Antritt, der wiederholt wird, vor dem 1. September 2015 abgelegt, der neue danach, lässt § 12 Abs 11
   (‚Prüfungen, die ab diesem Zeitpunkt abgelegt wurden‘) offen, welche Regel gilt: Ergeben beide dasselbe, steht das
   Ergebnis fest, sonst `offen`.

## Befunde

* **Alte Antritte, alte Regel** (`alte_antritte_hoechstens_zwei`): Für Wiederholungen vor dem 1. September 2015
  (Antritt ab 1. September 2008) gab es nach der Vorfassung höchstens zwei.
* **Frist am Samstag:** Der 31. Dezember 2011 ist ein Samstag; ob der Antrag nach § 11c noch am 2. Jänner 2012 rechtzeitig
  war, ist `offen` (§ 74 SchUG verschiebt; das BVwG wendet ihn auf die Frist des § 10 an, W227 2221233-2,
  für die Anträge nach §§ 11b und 11c ist nichts entschieden).

## Nicht modelliert

* Die früheren Rechtslagen selbst (die vor dem 1. September 2008 und der § 3 Abs 1a der Fassung vor 2011).
* Die übrigen Inkrafttretensvorschriften des § 12 (Datumsangaben ohne Rechtsfolge für den Prüfungskandidaten).
* Die Verordnung nach § 11d für das Schuljahr 2019/2020, die auch von § 8a abweichen konnte: Die Wiederholung einer
  Abschlussprüfung eines Lehrgangs in dieser Zeit ist `offen` (`BRPG.Kommission.schuljahr2019`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11b, 11c, 12 Abs 4 und 11 BRPG (Übergangsrecht, Wiederholung bei alten Antritten) | `alte_antritte_hoechstens_zwei`, `wahl_nur_bei_zulassung_vor_novelle`

namespace AustrianLawLean.BRPG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Wahlrecht der Rechtslage (§ 11b, § 11c) -/

/-- Die beiden Novellen mit Wahlrecht. -/
inductive Novelle where
  /-- BGBl. I Nr. 118/2008 (§ 11b), in Kraft 1. September 2008 -/
  | n2008
  /-- BGBl. I Nr. 32/2011 (§ 11c), in Kraft 21. Mai 2011 -/
  | n2011
  deriving DecidableEq, Repr

def inKraft : Novelle → Datum
  | .n2008 => ⟨2008, 9, 1⟩
  | .n2011 => ⟨2011, 5, 21⟩

/-- Letzter Tag des Antrags nach Satz 2: 31. Dezember 2008 bzw. 31. Dezember 2011, als rechnerischer und als nach
    § 74 Abs 4 SchUG verschobener Tag. -/
def antragsEnde : Novelle → Ende
  | .n2008 => .am (Datum.toTag ⟨2008, 12, 31⟩)
  | .n2011 => Ende.aus (Datum.toTag ⟨2011, 12, 31⟩) (Regel.art5.verschiebe argKalender false (Datum.toTag ⟨2011, 12, 31⟩))

/-- Welche Rechtslage kann die Kandidatin oder der Kandidat wählen? -/
inductive Wahlrecht where
  /-- zugelassen: Rechtslage bei Zulassung oder neuerliche Zulassung nach neuem Recht; bei § 11c nur hinsichtlich
      des § 3 Abs 1a -/
  | zulassungsrechtOderNeuZulassung
  /-- nicht zugelassen, Antrag rechtzeitig: die Rechtslage vor der Novelle -/
  | altrechtAufAntrag
  /-- Antrag zu spät: nur das neue Recht -/
  | neuesRecht
  | offen
  deriving DecidableEq, Repr

/-- § 11b, § 11c: `zulassung` ist der Tag der Zulassung (falls schon erfolgt), `antrag` der Tag des Antrags nach Satz 2.
    Bei `.n2011` betrifft das Wahlrecht nur § 3 Abs 1a (§ 11c Satz 1: ‚hinsichtlich des § 3 Abs. 1a‘), nicht die übrige
    Rechtslage. -/
def wahlrecht (n : Novelle) (zulassung : Option Datum) (antrag : Option Datum) : Wahlrecht :=
  let ohne : Wahlrecht :=
    match antrag with
    | none => .neuesRecht
    | some a => if Datum.lt a ⟨2000, 1, 1⟩ then .offen else match (antragsEnde n).rechtzeitig (Datum.toTag a) with
      | .ja => .altrechtAufAntrag
      | .nein => .neuesRecht
      | .offen => .offen
  match zulassung with
  | none => ohne
  | some z =>
    if Datum.lt z (inKraft n) then .zulassungsrechtOderNeuZulassung
    else if z = inKraft n then .offen
    else ohne

/-- **Das Wahlrecht der Zugelassenen setzt eine Zulassung vor dem Inkrafttreten voraus.** -/
theorem wahl_nur_bei_zulassung_vor_novelle (n : Novelle) (z a : Option Datum)
    (h : wahlrecht n z a = .zulassungsrechtOderNeuZulassung) : ∃ d, z = some d ∧ Datum.lt d (inKraft n) = true := by
  cases z with
  | none =>
    exfalso
    simp only [wahlrecht] at h
    cases a with
    | none => simp at h
    | some a => simp only at h; split at h <;> (try split at h) <;> simp at h
  | some d =>
    by_cases hd : Datum.lt d (inKraft n) = true
    · exact ⟨d, rfl, hd⟩
    · exfalso
      simp only [wahlrecht, hd] at h
      by_cases he : d = inKraft n
      · simp [he] at h
      · simp only [Bool.false_eq_true, ↓reduceIte, he] at h
        cases a with
        | none => simp at h
        | some a => simp only at h; split at h <;> (try split at h) <;> simp at h

theorem brpg_wahlrecht_grenzen :
    wahlrecht .n2008 (some ⟨2008, 8, 31⟩) none = .zulassungsrechtOderNeuZulassung ∧
    wahlrecht .n2008 (some ⟨2008, 9, 1⟩) none = .offen ∧
    wahlrecht .n2008 (some ⟨2008, 9, 2⟩) none = .neuesRecht ∧
    wahlrecht .n2008 none (some ⟨2008, 12, 31⟩) = .altrechtAufAntrag ∧
    wahlrecht .n2008 none (some ⟨2009, 1, 1⟩) = .neuesRecht ∧
    wahlrecht .n2011 (some ⟨2011, 5, 20⟩) none = .zulassungsrechtOderNeuZulassung ∧
    wahlrecht .n2011 none (some ⟨2011, 12, 31⟩) = .altrechtAufAntrag ∧
    wahlrecht .n2011 none (some ⟨2012, 1, 2⟩) = .offen ∧
    wahlrecht .n2011 none (some ⟨2012, 1, 3⟩) = .neuesRecht := by decide +kernel

/-! ## Altanerkennungen (§ 12 Abs 4) -/

/-- § 12 Abs 4: Gilt ein vor der Novelle BGBl. I Nr. 91/2005 anerkannter Lehrgang am Tag `tag` als Lehrgang im Sinne
    des neuen § 8? Nur für die Dauer seiner Anerkennung. -/
def altanerkennungGilt (anerkanntVorNovelle : Bool) (anerkanntBis tag : Datum) : Bool :=
  anerkanntVorNovelle && Datum.le ⟨2006, 3, 1⟩ tag && Datum.le tag anerkanntBis

example : altanerkennungGilt true ⟨2008, 6, 30⟩ ⟨2008, 6, 30⟩ = true ∧
    altanerkennungGilt true ⟨2008, 6, 30⟩ ⟨2008, 7, 1⟩ = false ∧
    altanerkennungGilt true ⟨2008, 6, 30⟩ ⟨2006, 2, 28⟩ = false ∧
    altanerkennungGilt false ⟨2008, 6, 30⟩ ⟨2007, 1, 1⟩ = false := by decide

/-! ## Wiederholung der Teilprüfung und der Abschlussprüfung (§ 7 Abs 4, § 8a Abs 5, § 12 Abs 11) -/

/-- Die Regel zur Wiederholung, nach dem Tag des nicht bestandenen Antritts. -/
structure Regelung where
  /-- Wartezeit in Monaten -/
  monate : Nat
  /-- höchste Zahl der Wiederholungen -/
  hoechstens : Nat
  deriving DecidableEq, Repr

/-- § 7 Abs 4 und § 8a Abs 5 mit § 12 Abs 11: Regel nach dem Tag des nicht bestandenen Antritts. Für Antritte vor dem
    1. September 2008 gibt das Modell nichts an. -/
def regelung (antritt : Datum) : Option Regelung :=
  if Datum.lt antritt ⟨2008, 9, 1⟩ then none
  else if Datum.lt antritt ⟨2015, 9, 1⟩ then some ⟨3, 2⟩
  else some ⟨2, 3⟩

/-- Ist nach der Regel `r` die Wartezeit abgelaufen und die Zahl der Wiederholungen nicht erschöpft? -/
def nachRegel (r : Regelung) (fehlversuche : Nat) (vorher neu : Datum) : Bool :=
  decide (fehlversuche ≤ r.hoechstens) && Datum.lt (Datum.plusMonate vorher r.monate) neu

/-- Darf die Teilprüfung oder Abschlussprüfung am Tag `neu` wiederholt werden? `lehrgang`: die Abschlussprüfung eines
    anerkannten Lehrgangs; `fehlversuche`: bisher nicht bestandene Antritte, `vorher`: Tag des letzten. Überschreitet der
    neue Antritt den 1. September 2015, werden alte und neue Regel gerechnet; nur wo sie abweichen, ist es `offen`. -/
def wiederholung (lehrgang : Bool) (fehlversuche : Nat) (vorher neu : Datum) : Wertung :=
  match regelung vorher with
  | none => .offen
  | some r =>
    if lehrgang && (Kommission.schuljahr2019 vorher || Kommission.schuljahr2019 neu) then .offen
    else if Datum.lt vorher ⟨2015, 9, 1⟩ = true ∧ Datum.le ⟨2015, 9, 1⟩ neu = true then
      if nachRegel r fehlversuche vorher neu = nachRegel ⟨2, 3⟩ fehlversuche vorher neu then
        .ofBool (nachRegel r fehlversuche vorher neu)
      else .offen
    else if nachRegel r fehlversuche vorher neu = false then .nein
    else if lehrgang ∧ Datum.le ⟨2015, 9, 1⟩ vorher = true ∧ Datum.lt neu ⟨2017, 4, 2⟩ = true ∧
        Datum.le neu (Datum.plusMonate vorher 3) = true then .offen
    else .ja

/-- **Liegen alter und neuer Antritt zwischen 1. September 2008 und 31. August 2015, höchstens zwei
    Wiederholungen.** -/
theorem alte_antritte_hoechstens_zwei (l : Bool) (f : Nat) (v n : Datum) (h2 : 2 < f)
    (hv : Datum.lt v ⟨2015, 9, 1⟩ = true) (hn : Datum.lt n ⟨2015, 9, 1⟩ = true)
    (hr : Datum.lt v ⟨2008, 9, 1⟩ = false) : wiederholung l f v n = .nein := by
  have hle : Datum.le ⟨2015, 9, 1⟩ n = false := Datum.le_eq_false_of_lt _ _ hn
  have h : decide (f ≤ 2) = false := by simp; omega
  have hs (d : Datum) (hd : Datum.lt d ⟨2015, 9, 1⟩ = true) : Kommission.schuljahr2019 d = false := by
    simp only [Kommission.schuljahr2019, Datum.le, Datum.lt, Bool.and_eq_false_iff, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq, beq_iff_eq] at hd ⊢
    simp
    omega
  simp [wiederholung, regelung, nachRegel, hv, hr, hle, h, hs v hv, hs n hn]

theorem wiederholung_alt_neu :
    wiederholung false 1 ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .nein ∧ wiederholung false 1 ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .ja ∧
    wiederholung false 3 ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .ja ∧ wiederholung false 4 ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein ∧
    wiederholung false 1 ⟨2015, 1, 15⟩ ⟨2015, 4, 15⟩ = .nein ∧ wiederholung false 1 ⟨2015, 1, 15⟩ ⟨2015, 4, 16⟩ = .ja ∧
    wiederholung false 3 ⟨2015, 1, 15⟩ ⟨2015, 4, 16⟩ = .nein ∧ wiederholung false 2 ⟨2015, 1, 15⟩ ⟨2015, 4, 16⟩ = .ja ∧
    wiederholung false 1 ⟨2015, 6, 15⟩ ⟨2016, 1, 15⟩ = .ja ∧ wiederholung false 3 ⟨2015, 6, 15⟩ ⟨2016, 1, 15⟩ = .offen ∧
    wiederholung false 10 ⟨2015, 8, 31⟩ ⟨2016, 1, 1⟩ = .nein ∧ wiederholung false 1 ⟨2015, 8, 31⟩ ⟨2015, 9, 1⟩ = .nein ∧
    wiederholung false 1 ⟨2015, 8, 31⟩ ⟨2015, 11, 15⟩ = .offen ∧ wiederholung false 1 ⟨2008, 8, 31⟩ ⟨2016, 1, 1⟩ = .offen ∧
    wiederholung true 1 ⟨2016, 1, 15⟩ ⟨2016, 3, 16⟩ = .offen ∧ wiederholung true 1 ⟨2016, 1, 15⟩ ⟨2016, 4, 16⟩ = .ja ∧
    wiederholung false 1 ⟨2016, 1, 15⟩ ⟨2016, 3, 16⟩ = .ja ∧ wiederholung true 1 ⟨2017, 4, 2⟩ ⟨2017, 6, 3⟩ = .ja ∧
    wiederholung true 1 ⟨2020, 1, 15⟩ ⟨2020, 3, 1⟩ = .offen ∧ wiederholung false 1 ⟨2020, 1, 15⟩ ⟨2020, 3, 1⟩ = .nein := by
  decide

/-- Nach geltendem Recht stimmt die Wartezeit mit `BRPG.Pruefung.wiederholungZulaessig` überein. -/
theorem wie_pruefung_beispiele :
    wiederholung false 1 ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    BRPG.Pruefung.wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = true ∧
    wiederholung false 1 ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .nein ∧
    BRPG.Pruefung.wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = false := by decide

/-- Lehrgang: Liegt die Wiederholung ab dem 2. April 2017, stellt sich die Frage der drei Monate nicht mehr. -/
example : wiederholung true 1 ⟨2017, 3, 31⟩ ⟨2017, 6, 15⟩ = .ja := by decide +kernel

end AustrianLawLean.BRPG.Uebergang
