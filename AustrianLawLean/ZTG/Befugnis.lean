import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ziviltechnikerinnen und Ziviltechniker: Verleihung der Befugnis und praktische Betätigung (§§ 4, 5, 6 ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 16. Dezember 2026, CC BY 4.0. Dokumentnummern: § 4 (`NOR40213930`),
§ 5 (`NOR40213931`), § 6 (`NOR40232099`), § 7 (`NOR40213933`).

Zitate (wörtlich, Auszug):
* **§ 4 Abs 1 ZTG:** „Die Befugnis eines Ziviltechnikers ist, wenn die für die Ausübung erforderliche fachliche Befähigung
  nachgewiesen wurde und kein Ausschließungsgrund vorliegt, zu verleihen: 1. österreichischen Staatsbürgern oder 2. Staatsangehörigen
  eines Mitgliedstaates der Europäischen Union (EU) oder eines Vertragsstaates des Europäischen Wirtschaftsraumes (EWR) […] oder
  3. Staatsangehörigen der Schweizerischen Eidgenossenschaft oder 4. den durch sonstige zwischenstaatliche Vereinbarungen den
  österreichischen Staatsbürgern gleichgestellten Personen.“
* **§ 4 Abs 3 ZTG** (Auszug): „Von der Verleihung einer Befugnis sind Personen ausgeschlossen: 1. die nicht die volle
  Handlungsfähigkeit haben oder 2. über deren Vermögen der Konkurs anhängig ist oder innerhalb der letzten drei Jahre eröffnet
  worden ist, sofern nicht der Konkurs durch vollständige Erfüllung eines Sanierungsplanes oder nach Bestätigung eines
  Zahlungsplanes aufgehoben worden ist oder 3. […] 4. denen die Befugnis gemäß § 16 Abs. 2 Z 2 aberkannt wurde oder 5. die in
  einem öffentlichen Dienstverhältnis des Dienststandes, es sei denn ausschließlich als Lehrer an öffentlichen […]
  Lehranstalten, stehen […] 6. bei denen eine Verurteilung gemäß § 16 Abs. 1 Z 2 vorliegt oder 7. die nicht über die zur Ausübung
  erforderliche Zuverlässigkeit verfügen.“
* **§ 5 Abs 1 ZTG:** „Die fachliche Befähigung ist nachzuweisen durch: 1. die Absolvierung des der angestrebten Befugnis
  entsprechenden Studiums, 2. die praktische Betätigung und 3. die erfolgreiche Ablegung der Ziviltechnikerprüfung.“
* **§ 6 Abs 1 ZTG:** „Die Praxis muss mindestens drei Jahre umfassen, nach Abschluss des Studiums zurückgelegt worden und geeignet
  sein, die für die Ausübung der Befugnis erforderlichen Kenntnisse zu vermitteln. […] Praxiszeiten, die die tägliche oder
  wöchentliche Normalarbeitszeit bis maximal zur Hälfte unterschreiten, werden verhältnismäßig angerechnet. Die Praxis muss
  absolviert worden sein: 1. in einem Dienstverhältnis einschließlich freier Dienstverträge oder 2. als persönlich ausübender
  Gewerbetreibender eines reglementierten Gewerbes oder 3. im öffentlichen Dienst.“
* **§ 6 Abs 2 ZTG** (Auszug): „Von der praktischen Betätigung muss mindestens ein Jahr entfallen: 1. bei Absolventen des
  Studiums der Architektur und bei Absolventen eines auf einem bautechnischen Fachgebiet gelegenen Studiums bzw.
  Fachhochschul-Studienganges auf eine praktische Betätigung auf Baustellen […].“
* **§ 6 Abs 4 ZTG:** „Auf die Dauer der praktischen Betätigung gemäß Abs. 1 sind Praxiszeiten, die während des Masterstudiums oder
  des letzten Abschnittes des Diplomstudiums […] absolviert wurden, bis zu einem Ausmaß von 12 Monaten anzurechnen.“
* **§ 6 Abs 5 ZTG:** „Praktische Betätigung gemäß Abs. 1, die in Kurzarbeit erbracht wurde, wird verhältnismäßig zur tatsächlich
  geleisteten Arbeitszeit angerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ziviltechnikergesetz" --gericht Vwgh --text` (0 Treffer) und `"ZTG §6"` (drei Rechtssätze,
alle zum Zolltarifgesetz, nicht zum Ziviltechnikergesetz: 1158/75, 2851/51, 96/16/0176). Eine Rechtsprechung zu § 6 ist
hier nicht zitiert; die Modelle folgen dem Wortlaut.

## Befunde

* **Drei Jahre Praxis (`praxis_drei_jahre_vollzeit`, `praxis_drei_jahre_halbe_zeit`):** Mit 36 Monaten Vollzeit erfüllt die
  Praxis das Erfordernis, mit 35 Monaten nicht. Bei halber Arbeitszeit braucht es 72 Monate.
* **Kurzarbeit (`praxis_kurzarbeit_verhaeltnismaessig`):** § 6 Abs 5 rechnet Kurzarbeit verhältnismäßig zur geleisteten
  Arbeitszeit an und nennt keine Untergrenze.
* **Unter der Hälfte nie ein Ja (`praxis_unter_halb_ohne_kurzarbeit_nie_ja`):** Praxis unter 50 Prozent der Normalarbeitszeit ohne Kurzarbeit allein (beliebig viele Blöcke) erfüllt
  das Erfordernis im Modell nie sicher. Der Wortlaut nennt nur die Anrechnung „bis maximal zur Hälfte“ Unterschreitung; zu
  weniger schweigt er, daher `offen`, wenn es mit dieser Zeit reichte.
* **Deckel für die Praxis im Masterstudium (`studium_deckel`, `studiumAnrechnung_le`):** Mehr als 12 Monate während des Studiums
  zählen nicht; 24 Monate im Studium und 23 danach reichen nicht, 24 danach reichen.
* **Baustellen- bzw. Grenzvermessungsjahr (`beispiel_fachpraxis`):** Wo § 6 Abs 2 es verlangt und die Angabe fehlt, ist das
  Ergebnis offen.
* **Ausschließungsgründe (`ausschluss_schliesst_aus`, `insolvenz_schliesst_aus`):** Steht einer fest, ist das Ergebnis
  `nichtVerleihbar` bei jeder Zuverlässigkeit.
* **Offen ist monoton (`verleihung_monoton`).**

**Annahmen (Lesarten):** (1) Die Praxis wird in Hundertstel-Monaten gerechnet (Monate mal Prozent); drei Jahre sind 3 600.
(2) Mehr als 100 Prozent zählt nicht mehr als volle Zeit. (3) Der Deckel des Abs 4 gilt für das gewichtete Ergebnis der
Studienzeit. (4) Die Jahresfrist des § 4 Abs 3 Z 2 und 3 wird ab dem Tag der Entscheidung gerechnet; der Jahrestag selbst ist
offen. (5) Die Prüfung nach § 5 Abs 1 Z 3 ist eine Tatsache. (6) Praxis vor oder während des Studiums, die nicht im Masterstudium oder im letzten
Abschnitt des Diplomstudiums liegt, zählt nicht (Schluss aus § 6 Abs 1 und 4); solche Zeiten werden nicht in `praxis`
eingegeben. `imStudium = true` kennzeichnet die nach Abs 4 anrechenbaren Zeiten, `false` die Zeiten nach dem Studium.
(7) Die Eignung der Praxis (§ 6 Abs 1, „geeignet“) wird nicht geprüft: In `praxis` stehen nur geeignete Zeiten.
(8) `fachpraxisMonate` sind nach § 6 Abs 1 zählende, bereits verhältnismäßig angerechnete Monate aus `praxis`; diese
Beziehung prüft das Modell nicht.
(9) § 4 Abs 1 sagt, wem zu verleihen ist; für andere Personen gibt das Modell `offen`. (10) Für Kurzarbeit (§ 6 Abs 5) gilt die
Untergrenze der Hälfte aus Abs 1 nicht: Abs 5 ordnet die verhältnismäßige Anrechnung an und nennt keine. Gegenlesart: Abs 1
Satz 3 begrenzt auch Abs 5; dann wäre Kurzarbeit unter der Hälfte so `offen` wie andere Teilzeit.

## Nicht modelliert

* Die Übergangsregel des § 117 Abs 5 (Zulassung zur Prüfung nach dem Ziviltechnikergesetz 1957).

* Die Staatsangehörigkeit im Einzelnen (§ 4 Abs 1 Z 2 bis 4, Abs 2).
* Die Fachgebiete des Studiums (§ 5 Abs 2), die Nostrifizierung (§ 5 Abs 3) und die Berufsqualifikationen (§ 5 Abs 4).
* Die Gleichstellung nach § 6 Abs 3 (Beschäftigungsverbot nach dem Mutterschutzgesetz, Leistungen aus dem Versicherungsfall
  Mutterschaft).
* Die Ziviltechnikerprüfung im Einzelnen (§ 7) und das Verfahren der Verleihung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6 ZTG 2019 (Verleihung, drei Jahre Praxis, Studiendeckel) | `praxis_drei_jahre_halbe_zeit`, `praxis_unter_halb_ohne_kurzarbeit_nie_ja`, `praxis_kurzarbeit_verhaeltnismaessig`, `studium_deckel`, `verleihung_monoton`, `ausschluss_schliesst_aus`

namespace AustrianLawLean.ZTG.Befugnis

open Grundlagen
open Grundlagen.WertungSchnittstelle

/-- Ein Block praktischer Betätigung. `monate` sind Kalendermonate, `anteil` die Prozent der Normalarbeitszeit (Kurzarbeit,
    `kurzarbeit`: der tatsächlich geleisteten Arbeitszeit, § 6 Abs 5). `imStudium` nur für Praxis im Masterstudium oder im letzten
    Abschnitt des Diplomstudiums (§ 6 Abs 4); `zaehlendeArt`: eine der Arten des § 6 Abs 1 Z 1 bis 3. -/
structure Praxisblock where
  monate : Nat
  anteil : Nat
  imStudium : Bool
  zaehlendeArt : Bool
  kurzarbeit : Bool
  deriving Repr

/-- § 6 Abs 1 und 5, in Hundertstel-Monaten. `auchUnterHalb = false`: Kurzarbeit (Abs 5, Annahme 10) und Zeit mit
    mindestens der halben Normalarbeitszeit; `true`: auch die Zeit darunter, verhältnismäßig (dazu schweigt der Text). -/
def Praxisblock.gewicht (auchUnterHalb : Bool) (p : Praxisblock) : Nat :=
  if p.zaehlendeArt = true ∧ (auchUnterHalb = true ∨ p.kurzarbeit = true ∨ 50 ≤ p.anteil) then p.monate * min p.anteil 100 else 0

/-- § 6 Abs 4 Satz 1: Praxiszeiten im Masterstudium oder im letzten Abschnitt des Diplomstudiums zählen höchstens 12 Monate
    (1 200 Hundertstel-Monate). -/
def studiumAnrechnung (u : Bool) (ps : List Praxisblock) : Nat :=
  min 1200 ((ps.filter (fun p => p.imStudium)).map (Praxisblock.gewicht u)).sum

/-- § 6 Abs 1 Satz 1, nach Abschluss des Studiums zurückgelegt: alle übrigen Praxiszeiten. -/
def nachStudium (u : Bool) (ps : List Praxisblock) : Nat :=
  ((ps.filter (fun p => !p.imStudium)).map (Praxisblock.gewicht u)).sum

/-- Die angerechnete Praxis in Hundertstel-Monaten (§ 6 Abs 1, 4, 5). -/
def praxisGewicht (u : Bool) (ps : List Praxisblock) : Nat :=
  studiumAnrechnung u ps + nachStudium u ps

/-- § 6 Abs 1 Satz 1: „mindestens drei Jahre“, also 3 600 Hundertstel-Monate. `ja`, wenn es mit der Zeit ab halber
    Normalarbeitszeit reicht; `offen`, wenn erst mit der Zeit darunter; sonst `nein`. -/
def praxisErfuellt (ps : List Praxisblock) : Grundlagen.Wertung.Wertung :=
  if 3600 ≤ praxisGewicht false ps then .ja else if 3600 ≤ praxisGewicht true ps then .offen else .nein

/-- Befund (ausgewiesen; § 6 Abs 4): Die Anrechnung während des Studiums ist durch 1 200 Hundertstel-Monate gedeckelt. -/
theorem studiumAnrechnung_le (u : Bool) (ps : List Praxisblock) : studiumAnrechnung u ps ≤ 1200 :=
  Nat.min_le_left _ _

/-- Beispiele zu § 6 Abs 1, Vollzeit: 36 Monate genügen, 35 nicht. -/
theorem praxis_drei_jahre_vollzeit :
    praxisErfuellt [⟨36, 100, false, true, false⟩] = .ja ∧ praxisErfuellt [⟨35, 100, false, true, false⟩] = .nein := by
  decide

/-- Befund (§ 6 Abs 1, verhältnismäßige Anrechnung): Bei halber Arbeitszeit liegt die Grenze bei 72 Monaten; bei 71 fehlt
    ein halber Vollzeitmonat. -/
theorem praxis_drei_jahre_halbe_zeit :
    praxisErfuellt [⟨72, 50, false, true, false⟩] = .ja ∧ praxisErfuellt [⟨71, 50, false, true, false⟩] = .nein := by
  decide

/-- Befund (§ 6 Abs 1, Allaussage): Liegen alle Blöcke unter der halben Normalarbeitszeit und ist keiner Kurzarbeit, ergibt
    sich nie ein `ja`, wie viele und wie lange sie auch sind. -/
theorem praxis_unter_halb_ohne_kurzarbeit_nie_ja (ps : List Praxisblock) (h : ∀ p ∈ ps, p.anteil < 50 ∧ p.kurzarbeit = false) :
    praxisErfuellt ps ≠ .ja := by
  have null : ∀ l : List Praxisblock, (∀ p ∈ l, p.anteil < 50 ∧ p.kurzarbeit = false) → (l.map (Praxisblock.gewicht false)).sum = 0 := by
    intro l
    induction l with
    | nil => intro _; rfl
    | cons p l ih =>
        intro hl
        have hp : ¬ 50 ≤ p.anteil := Nat.not_le.mpr (hl p (List.mem_cons_self ..)).1
        have hk : p.kurzarbeit = false := (hl p (List.mem_cons_self ..)).2
        simp [Praxisblock.gewicht, hp, hk, ih (fun q hq => hl q (List.mem_cons_of_mem _ hq))]
  have hw : praxisGewicht false ps = 0 := by
    unfold praxisGewicht studiumAnrechnung nachStudium
    rw [null _ (fun p hp => h p (List.mem_filter.mp hp).1), null _ (fun p hp => h p (List.mem_filter.mp hp).1)]
    rfl
  unfold praxisErfuellt
  rw [hw]
  split
  · omega
  · split <;> simp

/-- Beispiel: 120 Monate zu 49 Prozent wären verhältnismäßig mehr als drei Jahre (offen), 60 Monate nicht. -/
theorem praxis_unter_halb_beispiel :
    praxisErfuellt [⟨120, 49, false, true, false⟩] = .offen ∧ praxisErfuellt [⟨60, 49, false, true, false⟩] = .nein := by
  decide

/-- Befund (§ 6 Abs 5): Kurzarbeit zählt verhältnismäßig, auch unter der Hälfte: 120 Monate zu 30 Prozent sind 36 Monate
    (ja), 119 nicht; dieselbe Zeit ohne Kurzarbeit ist offen. -/
theorem praxis_kurzarbeit_verhaeltnismaessig :
    praxisErfuellt [⟨120, 30, false, true, true⟩] = .ja ∧ praxisErfuellt [⟨119, 30, false, true, true⟩] = .nein ∧
    praxisErfuellt [⟨120, 30, false, true, false⟩] = .offen := by
  decide

/-- Befund (§ 6 Abs 4): 24 Monate im Studium zählen nur 12. Mit 23 weiteren Monaten nach dem Studium fehlt die
    Praxis, mit 24 weiteren genügt es. -/
theorem studium_deckel :
    praxisErfuellt [⟨24, 100, true, true, false⟩, ⟨23, 100, false, true, false⟩] = .nein ∧
    praxisErfuellt [⟨24, 100, true, true, false⟩, ⟨24, 100, false, true, false⟩] = .ja := by
  decide

/-- Befund (§ 6 Abs 1 Z 1 bis 3): Praxis, die nicht in einer der drei Arten geleistet wurde, zählt nicht. -/
theorem praxis_art_zaehlt :
    praxisErfuellt [⟨36, 100, false, false, false⟩] = .nein := by
  decide

/-! ## Verleihung (§ 4 Abs 1 und 3, § 5 Abs 1) -/

/-- Konkurs oder mangels Vermögens nicht eröffnetes Verfahren (§ 4 Abs 3 Z 2 und 3). -/
inductive Insolvenz where
  | keine
  /-- Z 2 erster Fall: Der Konkurs ist anhängig. -/
  | anhaengig
  /-- Z 2: eröffnet am Tag `am`; `durchPlanAufgehoben`: durch vollständige Erfüllung eines Sanierungsplanes oder nach
      Bestätigung eines Zahlungsplanes aufgehoben. -/
  | eroeffnet (am : Datum) (durchPlanAufgehoben : Bool)
  /-- Z 3: am Tag `am` mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben. -/
  | mangelsVermoegen (am : Datum)
  deriving Repr

/-- „Innerhalb der letzten drei Jahre“: vor dem dritten Jahrestag `ja`, am Jahrestag `offen`, danach `nein`. Setzt voraus,
    dass `am` nicht nach `heute` liegt (nicht geprüft). -/
def innerhalbDreiJahre (am heute : Datum) : Grundlagen.Wertung.Wertung :=
  if Datum.lt heute (Datum.plusJahre am 3) then .ja
  else if Datum.le heute (Datum.plusJahre am 3) then .offen else .nein

/-- § 4 Abs 3 Z 2 und 3: Ist die Person wegen Insolvenz am Tag `heute` ausgeschlossen? -/
def insolvenzAusschluss : Insolvenz → Datum → Grundlagen.Wertung.Wertung
  | .keine, _ => .nein
  | .anhaengig, _ => .ja
  | .eroeffnet am plan, heute => if plan then .nein else innerhalbDreiJahre am heute
  | .mangelsVermoegen am, heute => innerhalbDreiJahre am heute

/-- Die Bewerberin oder der Bewerber. Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Zuverlässigkeit (§ 4
    Abs 3 Z 7) ist kein Feld, sondern das Argument `w` von `verleihung`. -/
structure Bewerber where
  /-- § 4 Abs 1 Z 1 bis 4: Staatsangehörigkeit oder gleichgestellte Person. -/
  staatsangehoerigkeit : Bool
  /-- § 5 Abs 1 Z 1 und Abs 2: Studium des angestrebten Fachgebiets. -/
  studium : Bool
  /-- § 5 Abs 1 Z 2, § 6 Abs 1: praktische Betätigung. -/
  praxis : List Praxisblock
  /-- § 6 Abs 2: Das Studium ist eines, für das ein Jahr Baustellen- oder Grenzvermessungspraxis verlangt ist. -/
  fachpraxisVorgeschrieben : Bool
  /-- § 6 Abs 2: verhältnismäßig angerechnete Monate solcher Praxis (Annahme 8); `none`: nicht angegeben. -/
  fachpraxisMonate : Option Nat
  /-- § 5 Abs 1 Z 3, § 7: Ziviltechnikerprüfung erfolgreich abgelegt. -/
  pruefungBestanden : Bool
  /-- § 4 Abs 3 Z 1: nicht die volle Handlungsfähigkeit. -/
  handlungsunfaehig : Bool
  /-- § 4 Abs 3 Z 2 und 3. -/
  insolvenz : Insolvenz
  /-- Tag, an dem die Voraussetzungen beurteilt werden. -/
  stichtag : Datum
  /-- § 4 Abs 3 Z 4: Befugnis nach § 16 Abs 2 Z 2 aberkannt. -/
  befugnisAberkannt : Bool
  /-- § 4 Abs 3 Z 5: öffentliches Dienstverhältnis des Dienststandes (Lehrer ausgenommen). -/
  oeffentlichDienstverhaeltnis : Bool
  /-- § 4 Abs 3 Z 6: Verurteilung nach § 16 Abs 1 Z 2. -/
  verurteilung : Bool
  /-- § 4 Abs 3 Z 5 zweiter Teil: aus dem öffentlichen Dienst aufgrund eines Disziplinarerkenntnisses entlassen. -/
  disziplinarEntlassen : Bool

/-- Das Ergebnis: Die Befugnis ist zu verleihen, nicht zu verleihen oder offen. -/
inductive Verleihung where
  | verleihbar
  | nichtVerleihbar
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang ist offen oder entschieden; nur `offen` ist offen. -/
instance : Verfeinerbar Verleihung := Verfeinerbar.flach .offen

/-- § 4 Abs 3 Z 1, 4, 5 und 6: Keiner dieser Ausschließungsgründe liegt vor (Z 2 und 3: `insolvenzAusschluss`). -/
def ausschlussFrei (b : Bewerber) : Bool :=
  !b.handlungsunfaehig && !b.befugnisAberkannt && !b.oeffentlichDienstverhaeltnis &&
    !b.verurteilung && !b.disziplinarEntlassen

/-- § 6 Abs 2: das Jahr Fachpraxis. -/
def fachpraxisErfuellt (b : Bewerber) : Grundlagen.Wertung.Wertung :=
  if b.fachpraxisVorgeschrieben then
    match b.fachpraxisMonate with
    | some n => if 12 ≤ n then .ja else .nein
    | none => .offen
  else .ja

/-- Alle Voraussetzungen außer der Zuverlässigkeit: feststehende Mängel gehen vor. -/
def voraussetzungen (b : Bewerber) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool (b.studium && b.pruefungBestanden && ausschlussFrei b))
    (Grundlagen.Wertung.Wertung.und (if b.staatsangehoerigkeit then .ja else .offen)
      (Grundlagen.Wertung.Wertung.und (praxisErfuellt b.praxis)
        (Grundlagen.Wertung.Wertung.und (fachpraxisErfuellt b)
          (Grundlagen.Wertung.Wertung.nicht (insolvenzAusschluss b.insolvenz b.stichtag)))))

/-- § 4 Abs 1 und 3, § 5 Abs 1: Verleihung als Funktion der Zuverlässigkeit `w`. -/
def verleihung (b : Bewerber) (w : Grundlagen.Wertung.Wertung) : Verleihung :=
  match Grundlagen.Wertung.Wertung.und (voraussetzungen b) w with
  | .ja => .verleihbar
  | .nein => .nichtVerleihbar
  | .offen => .offen

/-- Die Antwort als Wertung (W-Sicht). -/
def verliehenW : Verleihung → Grundlagen.Wertung.Wertung
  | .verleihbar => .ja
  | .nichtVerleihbar => .nein
  | .offen => .offen

/-- Befund (§ 4 Abs 3 Z 1, 4 bis 6): Ein feststehender Ausschließungsgrund schließt aus. -/
theorem ausschluss_schliesst_aus (b : Bewerber) (h : ausschlussFrei b = false) (w : Grundlagen.Wertung.Wertung) :
    verleihung b w = .nichtVerleihbar := by
  have hv : voraussetzungen b = .nein := by
    simp [voraussetzungen, h, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
  simp [verleihung, hv, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 4 Abs 3 Z 2 und 3): Ein feststehender Insolvenzausschluss schließt aus. -/
theorem insolvenz_schliesst_aus (b : Bewerber) (h : insolvenzAusschluss b.insolvenz b.stichtag = .ja)
    (w : Grundlagen.Wertung.Wertung) : verleihung b w = .nichtVerleihbar := by
  have hv : voraussetzungen b = .nein := by
    unfold voraussetzungen
    rw [h]
    cases (b.studium && b.pruefungBestanden && ausschlussFrei b) <;> cases b.staatsangehoerigkeit <;>
      cases praxisErfuellt b.praxis <;> cases fachpraxisErfuellt b <;> rfl
  simp [verleihung, hv, Grundlagen.Wertung.Wertung.und]

/-- Befund (§ 6 Abs 1): Steht fest, dass die Praxis nicht reicht, ist die Befugnis nicht zu verleihen. -/
theorem ohne_praxis_nicht_verleihbar (b : Bewerber) (h : praxisErfuellt b.praxis = .nein)
    (w : Grundlagen.Wertung.Wertung) : verleihung b w = .nichtVerleihbar := by
  have hv : voraussetzungen b = .nein := by
    unfold voraussetzungen
    rw [h]
    cases (b.studium && b.pruefungBestanden && ausschlussFrei b) <;> cases b.staatsangehoerigkeit <;> rfl
  simp [verleihung, hv, Grundlagen.Wertung.Wertung.und]

/-- Befund (Monotonie): Verfeinert sich die Zuverlässigkeit, verfeinert sich das Ergebnis. -/
theorem verleihung_monoton (b : Bewerber) : Monoton (fun w => verleihung b w) := by
  intro v v' h
  obtain hv | hv : v = .offen ∨ v = v' := h
  · subst hv
    cases hc : voraussetzungen b
    · exact Or.inl (show verleihung b .offen = .offen by simp [verleihung, hc, Grundlagen.Wertung.Wertung.und])
    · exact Or.inr (by cases v' <;> simp [verleihung, hc, Grundlagen.Wertung.Wertung.und])
    · exact Or.inl (show verleihung b .offen = .offen by simp [verleihung, hc, Grundlagen.Wertung.Wertung.und])
  · subst hv
    exact Or.inr rfl

/-- Satz: Stehen alle übrigen Voraussetzungen fest, führen `ja` und `nein` zu verschiedenen Ausgängen. -/
theorem verleihung_verschieden_ja_nein (b : Bewerber) (h : voraussetzungen b = .ja) :
    verleihung b .ja ≠ verleihung b .nein := by
  simp [verleihung, h, Grundlagen.Wertung.Wertung.und]

/-! ## Beispiele -/

/-- Eine Architektin mit Studium, drei Jahren Vollzeitpraxis (davon zwölf Monate auf Baustellen) und bestandener Prüfung. -/
def architektin : Bewerber :=
  { staatsangehoerigkeit := true, studium := true, praxis := [⟨36, 100, false, true, false⟩],
    fachpraxisVorgeschrieben := true, fachpraxisMonate := some 12,
    pruefungBestanden := true, handlungsunfaehig := false, insolvenz := .keine, stichtag := ⟨2026, 12, 16⟩,
    befugnisAberkannt := false, oeffentlichDienstverhaeltnis := false, verurteilung := false,
    disziplinarEntlassen := false }

/-- Beispiele für jeden Ausgang von `verleihung`. -/
example :
    verleihung architektin .ja = .verleihbar ∧
    verleihung architektin .offen = .offen ∧
    verleihung architektin .nein = .nichtVerleihbar := by
  decide +kernel

/-- § 6 Abs 2: Mit elf Monaten auf Baustellen nicht, ohne Angabe offen; wo das Jahr nicht vorgeschrieben ist, genügt es. -/
theorem beispiel_fachpraxis :
    verleihung { architektin with fachpraxisMonate := some 11 } .ja = .nichtVerleihbar ∧
    verleihung { architektin with fachpraxisMonate := none } .ja = .offen ∧
    verleihung { architektin with fachpraxisVorgeschrieben := false, fachpraxisMonate := none } .ja = .verleihbar := by
  decide +kernel

/-- § 4 Abs 3 Z 2 und 3: Konkurseröffnung am 16. Dezember 2023 (Jahrestag: offen), einen Tag später eröffnet (noch innerhalb),
    einen Tag früher (vorbei); mit erfülltem Sanierungsplan kein Ausschluss. -/
example :
    verleihung { architektin with insolvenz := .eroeffnet ⟨2023, 12, 16⟩ false } .ja = .offen ∧
    verleihung { architektin with insolvenz := .eroeffnet ⟨2023, 12, 17⟩ false } .ja = .nichtVerleihbar ∧
    verleihung { architektin with insolvenz := .eroeffnet ⟨2023, 12, 15⟩ false } .ja = .verleihbar ∧
    verleihung { architektin with insolvenz := .eroeffnet ⟨2025, 1, 1⟩ true } .ja = .verleihbar ∧
    verleihung { architektin with insolvenz := .anhaengig } .ja = .nichtVerleihbar ∧
    verleihung { architektin with insolvenz := .mangelsVermoegen ⟨2025, 1, 1⟩ } .ja = .nichtVerleihbar := by
  decide +kernel

/-- Mit 35 Monaten Praxis nicht; Verurteilung und Disziplinarentlassung schließen aus; ohne einen Fall des § 4 Abs 1 offen. -/
example :
    verleihung { architektin with praxis := [⟨35, 100, false, true, false⟩] } .ja = .nichtVerleihbar ∧
    verleihung { architektin with verurteilung := true } .offen = .nichtVerleihbar ∧
    verleihung { architektin with disziplinarEntlassen := true } .ja = .nichtVerleihbar ∧
    verleihung { architektin with staatsangehoerigkeit := false } .ja = .offen := by
  decide +kernel

/-- W-Sicht. -/
example : verliehenW .verleihbar = .ja ∧ verliehenW .nichtVerleihbar = .nein ∧ verliehenW .offen = .offen := by
  decide

/-- Mehr als die Normalarbeitszeit zählt nicht mehr als diese. -/
theorem gewicht_hoechstens_voll :
    Praxisblock.gewicht false { monate := 10, anteil := 150, imStudium := false, zaehlendeArt := true, kurzarbeit := false }
      = 1000 := by decide

end AustrianLawLean.ZTG.Befugnis
