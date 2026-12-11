import AustrianLawLean.Grundlagen.Wertung

/-!
# Bauträgervertrag: gesetzliche Rücktrittsrechte des Erwerbers (§ 5 BTVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer 10003474):
§ 5 (`NOR40097180`, ab 1. 7. 2008); zur Fristberechnung ABGB § 902 (`NOR12018626`).

Zitate:
* **§ 5 Abs 1 BTVG** (Einleitung): „Der Erwerber kann von seiner Vertragserklärung oder vom Vertrag zurücktreten, wenn ihm der
  Bauträger nicht spätestens eine Woche vor Abgabe der Vertragserklärung schriftlich Folgendes mitgeteilt hat: 1. den
  vorgesehenen Vertragsinhalt (§ 4); […]“ (Z 2 bis 5: der Wortlaut der jeweiligen Sicherung).
* **§ 5 Abs 2 BTVG:** „Der Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden. Die
  Rücktrittsfrist beginnt mit dem Tag, an dem der Erwerber die in Abs. 1 genannten Informationen sowie eine Belehrung über das
  Rücktrittsrecht schriftlich erhält, frühestens jedoch mit dem Zustandekommen des Vertrags. Das Rücktrittsrecht erlischt
  spätestens sechs Wochen nach dem Zustandekommen des Vertrags.“
* **§ 5 Abs 3 BTVG:** „Darüber hinaus kann der Erwerber von seiner Vertragserklärung zurücktreten, wenn eine von den Parteien dem
  Vertrag zugrunde gelegte Wohnbauförderung ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt
  wird. Der Rücktritt ist binnen 14 Tagen zu erklären. Die Rücktrittsfrist beginnt, sobald der Erwerber vom Unterbleiben der
  Wohnbauförderung informiert wird und gleichzeitig oder nachher eine schriftliche Belehrung über das Rücktrittsrecht erhält.
  Das Rücktrittsrecht erlischt jedoch spätestens sechs Wochen nach Erhalt der Information über das Unterbleiben der
  Wohnbauförderung.“
* **§ 5 Abs 4 Satz 1 und 2 BTVG:** „Der Erwerber kann den Rücktritt dem Bauträger oder dem Treuhänder gegenüber erklären. Für die
  Rücktrittserklärung gilt § 3 Abs. 4 KSchG sinngemäß.“
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen,
  daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der
  Fristenlauf beginnt.“

Tage sind ganze Zahlen relativ zum Tag, an dem der Vertrag zustande kommt (Tag 0); negative Tage liegen davor. Für Abs 3 zählen
die Tage ab dem Tag, an dem der Erwerber vom Unterbleiben der Förderung erfährt (Tag 0).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BTVG §5"` beim OGH (`Justiz`), 11. 12. 2026, ein Treffer: **OGH RS0119293** (6 Ob 85/04z,
ECLI:AT:OGH0002:2004:RS0119293): „Das Vorliegen der Rücktrittsvoraussetzungen hat der Erwerber zu behaupten und zu beweisen.“
Das ist eine Beweislastregel; das Modell nimmt die Tatsachen (Tag der Information, Tag der Erklärung) als festgestellt und
bildet die Beweislast nicht ab. Zu den Fristen selbst fand die Abfrage keinen Rechtssatz.

## Lesarten

* **Fristberechnung:** Das BTVG sagt nicht, wie die 14 Tage und sechs Wochen zu zählen sind. Das Modell wendet § 902 ABGB an:
  der Tag des Ereignisses zählt nicht, die 14-Tage-Frist endet am Tag `Beginn + 14`, die Sechs-Wochen-Frist am Tag 42 (gleicher
  Wochentag sechs Wochen später, § 902 Abs 2 ABGB). Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, verschiebt § 903
  ABGB es; das ist nicht modelliert. Gegenlesart: „beginnt mit dem Tag, an dem“ könnte eine Festsetzung im Sinn von „vorbehaltlich anderer Festsetzung“ in
  § 902 Abs 1 ABGB sein, dann zählte der Tag des Erhalts mit und die Frist endete einen Tag früher (`Beginn + 13`). Das Modell
  folgt der für den Erwerber günstigeren Zählung nach § 902 ABGB; Rechtsprechung dazu fand die Abfrage nicht.
* **„eine Woche vor Abgabe“ (Abs 1):** Eine Information, die genau sieben Tage vor der Vertragserklärung einlangt, gilt als
  rechtzeitig (`vorlauf_grenze`).
* **Erklärungstag:** Nach § 5 Abs 4 gilt § 3 Abs 4 KSchG sinngemäß (nicht zitiert, nicht modelliert); das Modell nimmt den Tag,
  an dem der Rücktritt im Sinn dieser Bestimmung erklärt ist, als Eingabe.

## Befunde

* **Spätestens nach sechs Wochen ist Schluss** (`nie_nach_sechs_wochen`): Für jede Lage der Information ist ein Rücktritt nach
  Abs 1 und 2 nach Tag 42 verspätet, auch wenn der Erwerber nie belehrt wurde (`ohne_info_sechs_wochen`).
* **Die 14 Tage laufen frühestens ab Vertragsschluss** (`info_vor_vertrag_wie_bei_vertrag`): Ist die Information zwar vor dem
  Vertrag, aber zu spät (weniger als eine Woche vor der Erklärung) gekommen, endet die Frist an Tag 14 (`frist_grenze`).
* **Ab Tag 29 schneidet die Sechs-Wochen-Grenze die 14 Tage ab** (`kappe_ab_tag_28`, `kappe_grenze`): Ab einer Information an
  Tag 28 endet die Frist immer an Tag 42; an Tag 28 sind das noch genau 14 Tage, ab Tag 29 weniger (an Tag 35: sieben Tage,
  `spaete_info_sieben_tage`). Das Ende der Frist rückt durch eine spätere Information nie nach vorn
  (`spaetere_info_nie_kuerzer`); die verbleibende Dauer kann aber schrumpfen (Information an Tag 20: 14 Tage, an Tag 35: 7).
* **Wohnbauförderung (Abs 3):** gleicher Aufbau, aber gezählt ab der Information über das Unterbleiben der Förderung
  (`foerderung_grenze`, `foerderung_nie_nach_sechs_wochen`). Eine Belehrung vor dieser Information zählt nach dem Wortlaut
  („gleichzeitig oder nachher“) nicht; das steckt ausgewiesen im Eingabetyp (Tag der Belehrung ab Tag 0 der Information).

## Nicht modelliert

* Ob die Wohnbauförderung „von den Parteien dem Vertrag zugrunde gelegt“ war (§ 5 Abs 3): Tatsache, Eingabe
  `zugrundeGelegt`; wie sie festzustellen ist, ist nicht modelliert.
* Welche Angaben vollständig sein müssen (§ 5 Abs 1 Z 1 bis 5, § 4): Eingabe ist nur, wann die vollständige Information
  einlangte.
* § 903 ABGB (Fristende am Wochenende oder Feiertag), § 3 Abs 4 KSchG, die Form der Erklärung und ihr Adressat (Abs 4).
* Folgen des Rücktritts, der Rücktritt vom Vertrag mit dem Dritten (Abs 5), andere Aufhebungsrechte (Abs 4 Satz 3).
* Das vertragliche Rücktrittsrecht des Bauträgers (§ 6).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BTVG.Ruecktritt

open Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung eines Rücktritts. -/
inductive Ergebnis where
  /-- Kein gesetzliches Rücktrittsrecht nach dieser Bestimmung. -/
  | keinRecht
  /-- Der Rücktritt ist rechtzeitig erklärt. -/
  | rechtzeitig
  /-- Das Rücktrittsrecht bestand, ist aber erloschen oder die Frist ist abgelaufen. -/
  | verspaetet
  /-- Das Modell entscheidet nicht (eine Wertung ist offen). -/
  | offen
  deriving DecidableEq, Repr

/-! ## § 5 Abs 1 und 2: fehlende Information vor der Vertragserklärung -/

/-- § 5 Abs 1: Das Rücktrittsrecht entsteht, wenn die Information nicht „spätestens eine Woche vor Abgabe der
    Vertragserklärung“ schriftlich vorlag. `vorlaufTage`: so viele Tage vor der Vertragserklärung lag die vollständige
    Information schriftlich vor; `none`: gar nicht vor der Erklärung. -/
def rechtEntsteht : Option Nat → Bool
  | none => true
  | some v => decide (v < 7)

/-- § 5 Abs 1 (Lesart „eine Woche“ = sieben Tage): sieben Tage vorher reicht, sechs nicht. -/
theorem vorlauf_grenze : rechtEntsteht (some 7) = false ∧ rechtEntsteht (some 6) = true ∧ rechtEntsteht none = true := by
  decide

/-- § 5 Abs 2 Satz 2: Beginn der Frist am Tag, an dem Information und Belehrung schriftlich einlangen, „frühestens jedoch mit
    dem Zustandekommen des Vertrags“ (Tag 0). -/
def fristbeginn (infoTag : Int) : Int := max infoTag 0

/-- § 5 Abs 2 mit § 902 ABGB (Lesart): letzter Tag für den Rücktritt. 14 Tage ab dem Beginn, aber höchstens Tag 42 („erlischt
    spätestens sechs Wochen nach dem Zustandekommen“). Ohne Information und Belehrung (`none`) beginnt die 14-Tage-Frist nie,
    es bleibt die Grenze von Tag 42. -/
def letzterTag : Option Int → Int
  | none => 42
  | some i => min (fristbeginn i + 14) 42

/-- § 5 Abs 1 und 2: Prüfung eines Rücktritts am Tag `tag` (negativ: vor dem Zustandekommen, dann „bis zum Zustandekommen“
    jedenfalls möglich). -/
def pruefen (vorlaufTage : Option Nat) (infoTag : Option Int) (tag : Int) : Ergebnis :=
  if !rechtEntsteht vorlaufTage then .keinRecht
  else if tag ≤ letzterTag infoTag then .rechtzeitig
  else .verspaetet

/-- § 5 Abs 2: Information und Belehrung bei Vertragsschluss: Tag 14 ist rechtzeitig, Tag 15 verspätet. -/
theorem frist_grenze : pruefen (some 2) (some 0) 14 = .rechtzeitig ∧ pruefen (some 2) (some 0) 15 = .verspaetet := by decide

/-- § 5 Abs 1: Lag die Information eine Woche vorher vor, gibt es kein Rücktrittsrecht nach § 5 Abs 1. -/
theorem kein_recht_bei_rechtzeitiger_information : pruefen (some 7) (some (-7)) 3 = .keinRecht := by decide

/-- § 5 Abs 2 Satz 1: Vor dem Zustandekommen ist der Rücktritt immer rechtzeitig, wenn das Recht besteht (für alle Tage). -/
theorem vor_zustandekommen_rechtzeitig (v : Option Nat) (i : Option Int) (t : Int) (hv : rechtEntsteht v = true)
    (ht : t ≤ 0) : pruefen v i t = .rechtzeitig := by
  have : t ≤ letzterTag i := by
    cases i with
    | none => simp [letzterTag]; omega
    | some i => simp [letzterTag, fristbeginn]; omega
  simp [pruefen, hv, this]

/-- § 5 Abs 2 Satz 2 („frühestens jedoch“): Eine Information vor dem Vertrag wirkt wie eine bei Vertragsschluss, für alle
    Tage davor. -/
theorem info_vor_vertrag_wie_bei_vertrag (i : Int) (h : i ≤ 0) : letzterTag (some i) = letzterTag (some 0) := by
  simp [letzterTag, fristbeginn]; omega

/-- **Befund:** § 5 Abs 2 Satz 3: Nach Tag 42 ist jeder Rücktritt nach Abs 1 und 2 verspätet oder es gab kein Recht, für alle
    Eingaben. -/
theorem nie_nach_sechs_wochen (v : Option Nat) (i : Option Int) (t : Int) (h : pruefen v i t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTag i ≤ 42 := by
    cases i with
    | none => simp [letzterTag]
    | some i => simp [letzterTag]; omega
  unfold pruefen at h
  split at h
  · cases h
  · split at h
    · omega
    · cases h

/-- § 5 Abs 2 Satz 3: Ohne Information und Belehrung bleibt das Recht bis Tag 42, an Tag 43 ist es erloschen. -/
theorem ohne_info_sechs_wochen : pruefen none none 42 = .rechtzeitig ∧ pruefen none none 43 = .verspaetet := by decide

/-- **Befund:** Ab einer Information an Tag 28 endet die Frist immer an Tag 42 (für alle späteren Tage); an Tag 28 sind das
    noch genau 14 Tage, ab Tag 29 werden sie gekürzt. -/
theorem kappe_ab_tag_28 (i : Int) (h : 28 ≤ i) : letzterTag (some i) = 42 := by
  simp [letzterTag, fristbeginn]; omega

/-- Grenzen an Tag 27 und 28: An Tag 27 informiert, endet die Frist an Tag 41 (volle 14 Tage), an Tag 28 an Tag 42. -/
theorem kappe_grenze : letzterTag (some 27) = 41 ∧ letzterTag (some 28) = 42 ∧ letzterTag (some 29) = 42 := by decide

/-- An Tag 35 informiert: noch sieben Tage, Tag 42 rechtzeitig, Tag 43 verspätet. -/
theorem spaete_info_sieben_tage :
    pruefen none (some 35) 42 = .rechtzeitig ∧ pruefen none (some 35) 43 = .verspaetet := by decide

/-- **Befund:** Das Ende der Frist rückt durch eine spätere Information nie nach vorn (für alle Tage). Die verbleibende Dauer ab
    der Information kann trotzdem kürzer werden (`spaete_info_sieben_tage`). -/
theorem spaetere_info_nie_kuerzer (i i' : Int) (h : i ≤ i') : letzterTag (some i) ≤ letzterTag (some i') := by
  simp [letzterTag, fristbeginn]; omega

/-! ## § 5 Abs 3: Wohnbauförderung bleibt aus -/

/-- § 5 Abs 3 mit § 902 ABGB (Lesart): letzter Tag, gezählt ab der Information über das Unterbleiben der Förderung (Tag 0).
    `belehrungTag`: Tag der schriftlichen Belehrung, „gleichzeitig oder nachher“ (also ab Tag 0); `none`: keine. -/
def letzterTagFoerderung : Option Nat → Nat
  | none => 42
  | some b => min (b + 14) 42

/-- § 5 Abs 3 Satz 1: Rücktritt, wenn eine „von den Parteien dem Vertrag zugrunde gelegte“ Förderung (`zugrundeGelegt`,
    Tatsache) „ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt wird“. Die beiden letzten Teile
    sind Wertungen: `erheblich` (bei völligem Ausbleiben `ja`) und `nichtBeimErwerber`. -/
def pruefenFoerderung (zugrundeGelegt : Bool) (erheblich nichtBeimErwerber : Wertung) (belehrungTag : Option Nat)
    (tag : Nat) : Ergebnis :=
  if !zugrundeGelegt then .keinRecht else
  match Grundlagen.Wertung.Wertung.und erheblich nichtBeimErwerber with
  | .nein => .keinRecht
  | .offen => .offen
  | .ja => if tag ≤ letzterTagFoerderung belehrungTag then .rechtzeitig else .verspaetet

/-- § 5 Abs 3: Belehrung mit der Information (Tag 0): Tag 14 rechtzeitig, Tag 15 verspätet; Belehrung an Tag 30: Tag 42
    rechtzeitig, Tag 43 verspätet; die übrigen Ausgänge. -/
theorem foerderung_grenze :
    pruefenFoerderung true .ja .ja (some 0) 14 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 0) 15 = .verspaetet ∧
    pruefenFoerderung true .ja .ja (some 30) 42 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 30) 43 = .verspaetet ∧
    pruefenFoerderung true .ja .nein (some 0) 3 = .keinRecht ∧ pruefenFoerderung true .offen .ja (some 0) 3 = .offen ∧
    pruefenFoerderung false .ja .ja (some 0) 3 = .keinRecht := by decide

/-- § 5 Abs 3 Satz 4: Auch nach Abs 3 ist ein Rücktritt nach Tag 42 nie rechtzeitig, für alle Eingaben. -/
theorem foerderung_nie_nach_sechs_wochen (z : Bool) (e n : Wertung) (b : Option Nat) (t : Nat)
    (h : pruefenFoerderung z e n b t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTagFoerderung b ≤ 42 := by
    cases b with
    | none => simp [letzterTagFoerderung]
    | some b => simp [letzterTagFoerderung]; omega
  unfold pruefenFoerderung at h
  split at h
  · cases h
  split at h
  · cases h
  · cases h
  · split at h
    · omega
    · cases h

end AustrianLawLean.BTVG.Ruecktritt
