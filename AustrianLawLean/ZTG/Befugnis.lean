import AustrianLawLean.Grundlagen.Wertung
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
* **§ 6 Abs 4 ZTG:** „Auf die Dauer der praktischen Betätigung gemäß Abs. 1 sind Praxiszeiten, die während des Masterstudiums oder
  des letzten Abschnittes des Diplomstudiums […] absolviert wurden, bis zu einem Ausmaß von 12 Monaten anzurechnen.“
* **§ 6 Abs 5 ZTG:** „Praktische Betätigung gemäß Abs. 1, die in Kurzarbeit erbracht wurde, wird verhältnismäßig zur tatsächlich
  geleisteten Arbeitszeit angerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ziviltechnikergesetz" --gericht Vwgh --text` (0 Treffer). Eine Rechtsprechung zu § 6 ist hier nicht zitiert; die Modelle folgen dem Wortlaut.

## Befunde

* **Drei Jahre Praxis (`praxis_drei_jahre_vollzeit`, `praxis_drei_jahre_halbe_zeit`):** Mit 36 Monaten Vollzeit erfüllt die
  Praxis das Erfordernis, mit 35 Monaten nicht. Bei halber Arbeitszeit braucht es 72 Monate, weil die Anrechnung verhältnismäßig
  ist und die Grenze bei 36 angerechneten Monaten bleibt.
* **Unter der Hälfte keine Anrechnung (`praxis_unter_halb_nie`):** Eine Praxis mit 49 Prozent der Normalarbeitszeit zählt nie,
  auch nicht über lange Zeit. Der Wortlaut sagt nur „bis maximal zur Hälfte“; dass darunter nichts zählt, ist eine **Lesart**.
* **Deckel für die Praxis im Masterstudium (`studium_deckel`, `studiumAnrechnung_le`; Lesart, Annahmen 3 und 6):** Mehr als 12 Monate während des Studiums
  zählen nie; 24 Monate im Studium und 23 danach reichen nicht (3 500 von 3 600 Hundertstel-Monaten), 24 danach reichen.
* **Ohne Praxis keine Befugnis, auch mit allen anderen Voraussetzungen (`ohne_praxis_nicht_verleihbar`).**
* **Ausschließungsgründe schließen aus, ohne Wertung (`ausschluss_schliesst_aus`):** Steht einer der Gründe des § 4 Abs 3 Z 1 bis 6
  fest, ist das Ergebnis `nichtVerleihbar` bei jeder Entscheidung der Zuverlässigkeit (Z 7).
* **Zuverlässigkeit ist eine Wertung (`offen_nur_bei_offener_wertung`):** Nur wenn alle Tatsachen feststehen und die
  Zuverlässigkeit offen ist, ist das Ergebnis offen. Das Ergebnis ist monoton (`verleihung_monoton`).

**Annahmen (Lesarten):** (1) Die Praxis wird in Hundertstel-Monaten gerechnet: Monate mal Prozent der Normalarbeitszeit; die
Anrechnung ist damit exakt, ohne Rundung (`praxisGewicht` in Hundertstel-Monaten, drei Jahre sind 3 600). (2) Eine Praxis unter
50 Prozent zählt nicht (Lesart, siehe oben). (3) Der Deckel des Abs 4 gilt für das gewichtete Ergebnis der Studienzeit, nicht für
die Kalendermonate. (4) Die Ausnahmen des § 4 Abs 3 Z 2 und 3 (Sanierungsplan, Zahlungsplan, Abweisung mangels Vermögens) sind bei
der Eingabe `konkursOderInsolvenz` schon berücksichtigt: Das Modell prüft sie nicht. (5) Die Prüfung nach § 5 Abs 1 Z 3 ist eine
Tatsache (bestanden oder nicht). (6) Lesart: Praxis außerhalb des Masterstudiums oder des letzten Abschnitts des
Diplomstudiums zählt nicht (Umkehrschluss aus § 6 Abs 4); die Eingabe `imStudium` ist entsprechend zu setzen.

## Nicht modelliert

* Die Staatsangehörigkeit im Einzelnen (§ 4 Abs 1 Z 2: Familienangehörige, Abs 2) und die Gleichstellung nach Z 4: nur als Wahrheitswert.
* Die Fachgebiete des Studiums (§ 5 Abs 2), die Nostrifizierung (§ 5 Abs 3) und die Berufsqualifikationen (§ 5 Abs 4).
* Die Bauplatz- und Vermessungspraxis nach § 6 Abs 2 (mindestens ein Jahr auf Baustellen oder in der Grenzvermessung) und die
  Gleichstellung nach § 6 Abs 3 (Beschäftigungsverbot nach dem Mutterschutzgesetz, Leistungen aus dem Versicherungsfall Mutterschaft).
* Die Ziviltechnikerprüfung im Einzelnen (§ 7: Zulassung, Gegenstände, Kommission) und das Verfahren der Verleihung.
* Die Ausschließungsgründe des § 4 Abs 3 Z 1 bis 6 als Rechtsfolgen (Aberkennung, Verurteilung nach § 16 Abs 1 Z 2): nur Wahrheitswerte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6 ZTG 2019 (Verleihung, drei Jahre Praxis, Studiendeckel) | `praxis_drei_jahre_halbe_zeit`, `studium_deckel`, `verleihung_monoton`, `ausschluss_schliesst_aus`

namespace AustrianLawLean.ZTG.Befugnis

open Grundlagen
open Grundlagen.WertungSchnittstelle

/-- Ein Block praktischer Betätigung. `monate` sind Kalendermonate, `anteil` die Prozent der Normalarbeitszeit (Kurzarbeit:
    der tatsächlich geleisteten Arbeitszeit, § 6 Abs 5). `imStudium` nur für Praxis im Masterstudium oder im letzten Abschnitt des Diplomstudiums (§ 6 Abs 4); `art` nach § 6 Abs 1 Z 1 bis 3. -/
structure Praxisblock where
  monate : Nat
  anteil : Nat
  imStudium : Bool
  art : Bool
  deriving Repr

/-- § 6 Abs 1 und 5, in Hundertstel-Monaten (Monate mal Prozent): Zeit mit mindestens der halben Normalarbeitszeit
    wird verhältnismäßig angerechnet, darunter nicht (Lesart). Nur die Arten des § 6 Abs 1 Z 1 bis 3 zählen. -/
def Praxisblock.gewicht (p : Praxisblock) : Nat :=
  if p.art = true ∧ 50 ≤ p.anteil then p.monate * p.anteil else 0

/-- § 6 Abs 4 Satz 1: Praxiszeiten im Masterstudium oder im letzten Abschnitt des Diplomstudiums zählen höchstens 12 Monate
    (1 200 Hundertstel-Monate). -/
def studiumAnrechnung (ps : List Praxisblock) : Nat :=
  min 1200 ((ps.filter (fun p => p.imStudium)).map Praxisblock.gewicht).sum

/-- § 6 Abs 1 Satz 1, nach Abschluss des Studiums zurückgelegt: alle übrigen Praxiszeiten. -/
def nachStudium (ps : List Praxisblock) : Nat :=
  ((ps.filter (fun p => !p.imStudium)).map Praxisblock.gewicht).sum

/-- Die angerechnete Praxis in Hundertstel-Monaten (§ 6 Abs 1, 4, 5). -/
def praxisGewicht (ps : List Praxisblock) : Nat :=
  studiumAnrechnung ps + nachStudium ps

/-- § 6 Abs 1 Satz 1: „mindestens drei Jahre“, also 36 Monate, das sind 3 600 Hundertstel-Monate. -/
def praxisErfuellt (ps : List Praxisblock) : Bool :=
  decide (3600 ≤ praxisGewicht ps)

/-- Befund (§ 6 Abs 4): Die Anrechnung während des Studiums ist durch 1 200 Hundertstel-Monate (12 Monate) gedeckelt. -/
theorem studiumAnrechnung_le (ps : List Praxisblock) : studiumAnrechnung ps ≤ 1200 :=
  Nat.min_le_left _ _

/-- Beispiele zu § 6 Abs 1, Vollzeit: 36 Monate genügen, 35 nicht. -/
theorem praxis_drei_jahre_vollzeit :
    praxisErfuellt [⟨36, 100, false, true⟩] = true ∧ praxisErfuellt [⟨35, 100, false, true⟩] = false := by
  decide

/-- Befund (§ 6 Abs 1, verhältnismäßige Anrechnung): Die Grenze liegt bei halber Arbeitszeit bei 72 Monaten, bei 71 fehlt
    ein Monat. Die Anrechnung ist exakt, ohne Rundung. -/
theorem praxis_drei_jahre_halbe_zeit :
    praxisErfuellt [⟨72, 50, false, true⟩] = true ∧ praxisErfuellt [⟨71, 50, false, true⟩] = false := by
  decide

/-- Befund (§ 6 Abs 1, Lesart): Eine Praxis unter der halben Normalarbeitszeit wird nicht angerechnet, auch nicht über
    viele Jahre. -/
theorem praxis_unter_halb_nie :
    praxisErfuellt [⟨120, 49, false, true⟩] = false := by
  decide

/-- Befund (§ 6 Abs 4): 24 Monate im Studium zählen nur 12. Mit 23 weiteren Monaten nach dem Studium fehlt die
    Befugnis, mit 24 weiteren genügt es. -/
theorem studium_deckel :
    praxisErfuellt [⟨24, 100, true, true⟩, ⟨23, 100, false, true⟩] = false ∧
    praxisErfuellt [⟨24, 100, true, true⟩, ⟨24, 100, false, true⟩] = true := by
  decide

/-- Befund (§ 6 Abs 1 Z 1 bis 3): Praxis, die nicht in einem der drei Arten geleistet wurde, zählt nicht. -/
theorem praxis_art_zaehlt :
    praxisErfuellt [⟨36, 100, false, false⟩] = false := by
  decide

/-! ## Verleihung (§ 4 Abs 1 und 3, § 5 Abs 1) -/

/-- Die Bewerberin oder der Bewerber. Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Zuverlässigkeit (§ 4
    Abs 3 Z 7) ist kein Feld, sondern das Argument `w` von `verleihung`. -/
structure Bewerber where
  /-- § 4 Abs 1 Z 1 bis 4: Staatsangehörigkeit oder gleichgestellte Person. -/
  staatsangehoerigkeit : Bool
  /-- § 5 Abs 1 Z 1 und Abs 2: Studium des angestrebten Fachgebiets. -/
  studium : Bool
  /-- § 5 Abs 1 Z 2, § 6: praktische Betätigung. -/
  praxis : List Praxisblock
  /-- § 5 Abs 1 Z 3, § 7: Ziviltechnikerprüfung erfolgreich abgelegt. -/
  pruefungBestanden : Bool
  /-- § 4 Abs 3 Z 1: nicht die volle Handlungsfähigkeit. -/
  handlungsunfaehig : Bool
  /-- § 4 Abs 3 Z 2 und 3: Konkurs oder Insolvenz, soweit die Ausnahmen nicht greifen (Eingabe: bereits bereinigt). -/
  konkursOderInsolvenz : Bool
  /-- § 4 Abs 3 Z 4: Befugnis nach § 16 Abs 2 Z 2 aberkannt. -/
  befugnisAberkannt : Bool
  /-- § 4 Abs 3 Z 5: öffentliches Dienstverhältnis des Dienststandes (Lehrer ausgenommen). -/
  oeffentlichDienstverhaeltnis : Bool
  /-- § 4 Abs 3 Z 6: Verurteilung nach § 16 Abs 1 Z 2. -/
  verurteilung : Bool
  /-- § 4 Abs 3 Z 5 zweiter Teil: aus dem öffentlichen Dienst aufgrund eines Disziplinarerkenntnisses entlassen. -/
  disziplinarEntlassen : Bool

/-- Das Ergebnis: Die Befugnis ist zu verleihen, nicht zu verleihen oder offen (nur bei offener Zuverlässigkeit). -/
inductive Verleihung where
  /-- Zu verleihen: alle Voraussetzungen stehen fest, die Zuverlässigkeit ist bejaht. -/
  | verleihbar
  /-- Nicht zu verleihen: eine Voraussetzung fehlt oder ein Ausschließungsgrund liegt vor, oder die Zuverlässigkeit ist verneint. -/
  | nichtVerleihbar
  /-- Offen: nur die Zuverlässigkeit (§ 4 Abs 3 Z 7) ist als Wertung offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang ist offen oder entschieden; nur `offen` ist offen. -/
instance : Verfeinerbar Verleihung := Verfeinerbar.flach .offen

/-- § 4 Abs 3 Z 1 bis 6: Kein Ausschließungsgrund liegt fest vor. -/
def ausschlussFrei (b : Bewerber) : Bool :=
  !b.handlungsunfaehig && !b.konkursOderInsolvenz && !b.befugnisAberkannt && !b.oeffentlichDienstverhaeltnis &&
    !b.verurteilung && !b.disziplinarEntlassen

/-- Alle Tatsachen der § 4 Abs 1, § 5 Abs 1 und § 6 stehen fest und kein Ausschließungsgrund liegt vor. -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  b.staatsangehoerigkeit && b.studium && praxisErfuellt b.praxis && b.pruefungBestanden && ausschlussFrei b

/-- § 4 Abs 1 und 3, § 5 Abs 1: Verleihung als Funktion der Zuverlässigkeit `w`. Fehlt eine Tatsache, ist das Ergebnis
    `nichtVerleihbar` ohne Rücksicht auf `w`. -/
def verleihung (b : Bewerber) (w : Grundlagen.Wertung.Wertung) : Verleihung :=
  if tatsachenErfuellt b then
    match w with
    | .ja => .verleihbar
    | .nein => .nichtVerleihbar
    | .offen => .offen
  else .nichtVerleihbar

/-- Die Antwort als Wertung (W-Sicht). -/
def verliehenW : Verleihung → Grundlagen.Wertung.Wertung
  | .verleihbar => .ja
  | .nichtVerleihbar => .nein
  | .offen => .offen

/-- Befund (§ 4 Abs 3): Ein feststehender Ausschließungsgrund schließt aus, egal wie die Zuverlässigkeit zu werten ist. -/
theorem ausschluss_schliesst_aus (b : Bewerber) (h : ausschlussFrei b = false) (w : Grundlagen.Wertung.Wertung) :
    verleihung b w = .nichtVerleihbar := by
  simp [verleihung, tatsachenErfuellt, h]

/-- Befund (§ 6 Abs 1): Ohne ausreichende Praxis ist die Befugnis nicht zu verleihen, mit allen anderen Voraussetzungen. -/
theorem ohne_praxis_nicht_verleihbar (b : Bewerber) (h : praxisErfuellt b.praxis = false)
    (w : Grundlagen.Wertung.Wertung) : verleihung b w = .nichtVerleihbar := by
  simp [verleihung, tatsachenErfuellt, h]

/-- Befund (§ 4 Abs 3 Z 7): `offen` entsteht nur bei offener Zuverlässigkeit. -/
theorem offen_nur_bei_offener_wertung (b : Bewerber) (w : Grundlagen.Wertung.Wertung)
    (h : verleihung b w = .offen) : tatsachenErfuellt b = true ∧ w = .offen := by
  by_cases hc : tatsachenErfuellt b = true
  · refine ⟨hc, ?_⟩
    cases w <;> simp [verleihung, hc] at h ⊢
  · simp [verleihung, hc] at h

/-- Befund (Monotonie): Verfeinert sich die Zuverlässigkeit, verfeinert sich das Ergebnis. -/
theorem verleihung_monoton (b : Bewerber) : Monoton (fun w => verleihung b w) := by
  intro v v' h
  obtain hv | hv : v = .offen ∨ v = v' := h
  · subst hv
    by_cases hc : tatsachenErfuellt b = true
    · left
      simp [verleihung, hc]
    · right
      cases v' <;> simp [verleihung, hc]
  · subst hv
    exact Or.inr rfl

/-! ## Beispiele -/

/-- Eine Architektin mit Studium, drei Jahren Vollzeitpraxis nach dem Studium und bestandener Prüfung. -/
def architektin : Bewerber :=
  { staatsangehoerigkeit := true, studium := true, praxis := [⟨36, 100, false, true⟩],
    pruefungBestanden := true, handlungsunfaehig := false, konkursOderInsolvenz := false,
    befugnisAberkannt := false, oeffentlichDienstverhaeltnis := false, verurteilung := false,
    disziplinarEntlassen := false }

/-- Beispiele für jeden Ausgang von `verleihung` (und zugleich die Probe der Zuverlässigkeit). -/
example :
    verleihung architektin .ja = .verleihbar ∧
    verleihung architektin .offen = .offen ∧
    verleihung architektin .nein = .nichtVerleihbar := by
  decide

/-- Beispiel: Mit 35 Monaten Praxis ist die Befugnis trotz bejahter Zuverlässigkeit nicht zu verleihen. -/
example : verleihung { architektin with praxis := [⟨35, 100, false, true⟩] } .ja = .nichtVerleihbar := by
  decide

/-- Beispiel: Eine Verurteilung nach § 16 Abs 1 Z 2 schließt aus, auch bei offener Zuverlässigkeit (§ 4 Abs 3 Z 6). -/
example : verleihung { architektin with verurteilung := true } .offen = .nichtVerleihbar := by
  decide

/-- Beispiel: Wer nach einem Disziplinarerkenntnis aus dem öffentlichen Dienst entlassen wurde, ist ausgeschlossen (§ 4 Abs 3 Z 5
    zweiter Teil), auch wenn alle übrigen Tatsachen stimmen. -/
example : verleihung { architektin with disziplinarEntlassen := true } .ja = .nichtVerleihbar := by
  decide

/-- Beispiel (W-Sicht): verleihbar ist `ja`, nicht zu verleihen ist `nein`, offen bleibt offen. -/
example : verliehenW .verleihbar = .ja ∧ verliehenW .nichtVerleihbar = .nein ∧ verliehenW .offen = .offen := by
  decide

end AustrianLawLean.ZTG.Befugnis
