import AustrianLawLean.Grundlagen.Datum

/-!
# Strafrahmen der sechs Strafbestimmungen (Schifffahrtsgesetz 1997, §§ 42, 72, 88, 97, 114 und 155 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 25. Dezember 2026. § 42 (`NOR40272805`)
(gültig ab 1. Jänner 2026), § 72 (`NOR40208843`) (ab 1. Dezember 2018), § 88 (`NOR40170220`) (ab 28. Mai 2015), § 97 (`NOR40026683`)
(ab 1. Jänner 2002), § 114 (`NOR40064670`) (ab 10. Juni 2005), § 155 (`NOR40240240`) (ab 17. Jänner 2022). CC BY 4.0, Quelle:
Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 42 Abs 1:** „wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung
  bildet oder nicht nach anderen Verwaltungsvorschriften mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist
  mit einer Geldstrafe von 72 Euro bis zu 3 633 Euro zu bestrafen.“
* **§ 42 Abs 3:** „eine Verwaltungsübertretung und ist abweichend von Abs. 1 mit einer Geldstrafe von 726 Euro bis zu 50 870
  Euro zu bestrafen“
* **§ 42 Abs 2 Z 2:** „der Versuch ist strafbar“ (ebenso Z 2a).

## Geltungsbeginn

Jede Bestimmung ab dem oben genannten Tag (`gueltigAb`); § 42 Abs 4 wurde zum 1. Jänner 2026 geändert (§ 158 Abs 18). Für frühere
Taten sagt das Modell nichts.
**Örtlich:** vorausgesetzt ist, dass der jeweilige Teil auf dem Gewässer gilt (§§ 1, 3, 99, 116).

## Rechtsprechung

* VwGH 27. Jänner 2011, 2009/03/0105 (ECLI:AT:VWGH:2011:2009030105.X02): Das Errichten einer Schifffahrtsanlage ohne Bewilligung
  (§ 72 Abs 2 Z 1) ist ein Zustandsdelikt; nicht Gegenstand dieses Moduls, das nur die Spannen und die Sperren führt.

Abgefragt am 25. Dezember 2026 (RIS, Rechtssätze zur Norm ‚SchFG‘): Justiz zu den §§ 6, 42, 76, 79, 85, 101, 106, 155 und 156 keine Treffer, zu § 117 ein Rechtssatz zu einer früheren Gliederung (RS0053060, § 117 Z 7, Frachtrecht); VwGH alle 16 Treffer angesehen. Entscheidungstexte und LVwG nicht abgefragt.

## Befunde

* **Fünf der sechs Bestimmungen nennen dieselbe Spanne von 72 bis 3 633 Euro.** Nur § 42 Abs 3
  (gefährliche Güter) hat eine höhere Spanne.
* **Die Subsidiarität ist verschieden formuliert:** § 42 Abs 1 tritt auch hinter eine
  strengere Strafe nach anderen Verwaltungsvorschriften zurück, § 42 Abs 3 und die §§ 72, 88, 97 und 114 nennen nur die
  Gerichtszuständigkeit; § 155 nennt gar keine Ausnahme. Für die gerichtlich strafbare Tat ist das Ergebnis trotzdem bei allen
  gleich, bei § 155 nach § 22 Abs 1 VStG.

**Annahmen und Lesarten:** (1) `gerichtlich` heißt: Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung. (2)
Dass § 155 ohne eigene Ausnahme gerichtlich strafbare Taten trotzdem nicht erfasst, folgt aus § 22 Abs 1 VStG (Lesart, weil
der Text des § 155 schweigt). (3) Ein Tatbestand mit strengerer Strafe nach anderen Verwaltungsvorschriften hindert die übrigen
Bestimmungen im Modell nicht; dort bleiben die allgemeinen Regeln über das Zusammentreffen (§ 22 Abs 2 VStG) unberührt. (4)
Für frühere Zeiten sagt das Modell nichts.

## Nicht modelliert

* Die einzelnen Tatbestände der Abs 2 (außer dem Versuch bei § 42 Abs 2 Z 2 und 2a), die Zurechnung zum Täter, das Verschulden,
  die Strafbemessung, die Ersatzfreiheitsstrafe, die Verfolgungs- und Strafbarkeitsverjährung (§ 31 VStG).
* Organstrafverfügungen und ihr Höchstbetrag (§ 42 Abs 4 bis 6) und das Verfahren gegen Ausländer (§ 43).
* Frühere Fassungen und Übergangsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 Abs 1 bis 3, 72, 88, 97, 114, 155 SchFG | `schfg_rahmen_grenzen`

namespace AustrianLawLean.SchFG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die sechs Strafbestimmungen nach Teilen des Gesetzes; § 42 ist in die Abs 1 und 3 geteilt. -/
inductive Tatbereich where
  /-- § 42 Abs 1 (Schifffahrtspolizei). -/
  | polizei
  /-- § 42 Abs 3 (gefährliche Güter). -/
  | gefaehrlicheGueter
  /-- § 72 (Schifffahrtsanlagen). -/
  | anlagen
  /-- § 88 (Konzessionen). -/
  | konzession
  /-- § 97 (Schiffseichung). -/
  | eichung
  /-- § 114 (Schiffszulassung). -/
  | zulassung
  /-- § 155 (Befähigung). -/
  | befaehigung
  deriving DecidableEq, Repr

/-- Beginn der zitierten Fassung je Bestimmung. -/
def gueltigAb : Tatbereich → Datum
  | .polizei | .gefaehrlicheGueter => ⟨2026, 1, 1⟩
  | .anlagen => ⟨2018, 12, 1⟩
  | .konzession => ⟨2015, 5, 28⟩
  | .eichung => ⟨2002, 1, 1⟩
  | .zulassung => ⟨2005, 6, 10⟩
  | .befaehigung => ⟨2022, 1, 17⟩

/-- Eine Geldstrafspanne in Cent. -/
structure Rahmen where
  min : Nat
  max : Nat
  deriving DecidableEq, Repr

/-- Die Spanne der Geldstrafe (§§ 42 Abs 1 und 3, 72 Abs 1, 88 Abs 1, 97 Abs 1, 114 Abs 1, 155 Abs 1 SchFG) in Cent;
`none` für Tage vor dem Beginn der zitierten Fassung.
@key 10012703/p42/abs1
@key 10012703/p42/abs3
@key 10012703/p72/abs1
@key 10012703/p88/abs1
@key 10012703/p97/abs1
@key 10012703/p114/abs1
@key 10012703/p155/abs1 -/
def rahmen (stichtag : Datum) (t : Tatbereich) : Option Rahmen :=
  if Datum.lt stichtag (gueltigAb t) then none
  else some (match t with
    | .gefaehrlicheGueter => ⟨72600, 5087000⟩
    | _ => ⟨7200, 363300⟩)

/-- Außer bei gefährlichen Gütern ist die Spanne überall dieselbe. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem grundrahmen_gleich (s : Datum) (t : Tatbereich) (ht : t ≠ .gefaehrlicheGueter) (r : Rahmen) (h : rahmen s t = some r) :
    r = ⟨7200, 363300⟩ := by
  unfold rahmen at h
  split at h
  · simp at h
  · cases t <;> simp at h ⊢ <;> first | exact h.symm | exact absurd rfl ht

/-- Beispiel zum Satz. -/
example := grundrahmen_gleich ⟨2026, 7, 1⟩ .anlagen (by decide) ⟨7200, 363300⟩ (by decide)

/-- Beispiele: die höhere Spanne bei gefährlichen Gütern (Untergrenze 726 Euro) und die Fassungsgrenzen. -/
theorem schfg_rahmen_grenzen :
    rahmen ⟨2026, 1, 1⟩ .gefaehrlicheGueter = some ⟨72600, 5087000⟩ ∧
    rahmen ⟨2025, 12, 31⟩ .gefaehrlicheGueter = none ∧
    rahmen ⟨2026, 1, 1⟩ .polizei = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2025, 12, 31⟩ .polizei = none ∧
    rahmen ⟨2018, 12, 1⟩ .anlagen = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2018, 11, 30⟩ .anlagen = none ∧
    rahmen ⟨2015, 5, 28⟩ .konzession = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2002, 1, 1⟩ .eichung = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2005, 6, 10⟩ .zulassung = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2022, 1, 17⟩ .befaehigung = some ⟨7200, 363300⟩ ∧
    rahmen ⟨2022, 1, 16⟩ .befaehigung = none := by decide

/-- Sperrt eine Bestimmung wegen der Art der Tat die Verwaltungsstrafe? Gerichtlich strafbar sperrt überall (bei § 155 nach
§ 22 Abs 1 VStG); eine strengere Strafe nach anderen Verwaltungsvorschriften sperrt nur bei § 42 Abs 1.
@key 10012703/p42/abs1
@key 10012703/p72/abs1 -/
def gesperrt (t : Tatbereich) (gerichtlich strengerAnderswo : Bool) : Bool :=
  gerichtlich || (decide (t = .polizei) && strengerAnderswo)

/-- Die Gerichtszuständigkeit schließt jede der Verwaltungsstrafen aus. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem gericht_schliesst_ueberall_aus (t : Tatbereich) (s : Bool) : gesperrt t true s = true := by
  simp [gesperrt]

/-- Beispiel zum Satz. -/
example := gericht_schliesst_ueberall_aus .befaehigung false

/-- Eine strengere Strafe nach anderen Verwaltungsvorschriften sperrt genau bei § 42 Abs 1. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem strenger_andere_nur_paragraph_42 (t : Tatbereich) : gesperrt t false true = true ↔ t = .polizei := by
  cases t <;> simp [gesperrt]

/-- Beispiel zum Satz: beide Seiten. -/
example : gesperrt .polizei false true = true ∧ gesperrt .gefaehrlicheGueter false true = false := by decide

/-- Die Ziffern des § 42 Abs 2, soweit für den Versuch unterschieden. -/
inductive Ziffer42 where
  /-- Z 2: Führen ohne Eignung oder Befähigung. -/
  | z2
  /-- Z 2a: Tätigkeit an Bord ohne Eignung. -/
  | z2a
  /-- Jede andere Ziffer. -/
  | andere
  deriving DecidableEq, Repr

/-- § 42 Abs 2 Z 2 und 2a SchFG: Der Versuch ist strafbar, sonst nennt der Text das nicht; nach § 8 Abs 1 VStG ist der Versuch
nur strafbar, wenn eine Verwaltungsvorschrift ihn ausdrücklich für strafbar erklärt.
@key 10012703/p42/abs2/z2
@key 10012703/p42/abs2/z2a -/
def versuchStrafbar : Ziffer42 → Bool
  | .z2 | .z2a => true
  | .andere => false

/-- Ausgewiesen (entfaltet die Definition): Nur bei Z 2 und 2a ist der Versuch strafbar. -/
theorem versuch_nur_z2_z2a (z : Ziffer42) : versuchStrafbar z = true ↔ z = .z2 ∨ z = .z2a := by
  cases z <;> simp [versuchStrafbar]

/-- Beispiel zum Satz. -/
example : versuchStrafbar .z2 = true ∧ versuchStrafbar .andere = false := by decide

/-! ### Bewusst offen gelassene Stellen

* @nicht-modelliert p42/abs2/satz1: Einleitung: ‚insbesondere‘ begeht eine Übertretung nach Abs 1, wer die folgenden Tatbestände setzt.
* @nicht-modelliert p42/abs2/z1: Tatbestand ‚Verfügungsberechtigte ohne ausreichende Besatzung‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z3: Tatbestand ‚Verweigerung der Alkoholuntersuchung‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z4: Tatbestand ‚Schiffsführer und die sichere Durchführung des Betriebs‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z5: Tatbestand ‚Sorgfaltspflichten des Schiffsführers‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z6: Tatbestand ‚Besatzung befolgt Anweisungen nicht‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z7: Tatbestand ‚Fahrgäste befolgen Anweisungen nicht‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z8: Tatbestand ‚Auskunft nach § 5 Abs 8 nicht erteilt‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z9: Tatbestand ‚Pflichten bei schwimmenden Anlagen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z10: Tatbestand ‚Verfügungsberechtigte und Zustand des Fahrzeugs‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z11: Tatbestand ‚fehlende Kennzeichnung‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z12: Tatbestand ‚Veranstaltung ohne Erlaubnis‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z13: Tatbestand ‚Sondertransport ohne Erlaubnis‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z14: Tatbestand ‚Vorrang bevorrechtigter Fahrzeuge‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z15: Tatbestand ‚Maßnahmen gegenüber schutzbedürftigen Fahrzeugen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z16: Tatbestand ‚Schifffahrtszeichen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z16a: Tatbestand ‚Ausrüstungspflichten‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z16b: Tatbestand ‚Meldepflichten‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z16c: Tatbestand ‚wiederholter Verstoß gegen § 24 Abs 12‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z17: Tatbestand ‚Sachen neben Wasserstraßen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z18: Tatbestand ‚Verlagerung oder Entfernung von Sachen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z19: Tatbestand ‚Zutritt zu Ufergrundstücken‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z20: Tatbestand ‚Havariemeldung auf Wasserstraßen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z21: Tatbestand ‚Havariemeldung auf anderen Gewässern‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z21a: Tatbestand ‚Verzögerung der Untersuchung einer Havarie‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z22: Tatbestand ‚Benützungsvereinbarungen in Häfen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z23: Tatbestand ‚Benützung der Treppelwege‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs2/z24: Tatbestand ‚Anordnungen von Organen‘ nicht gerechnet; Strafrahmen in Abs 1.
* @nicht-modelliert p42/abs4: Organstrafverfügung, Verfahren
* @nicht-modelliert p42/abs5: Verordnungsermächtigung für Höchst- und Einheitsbeträge
* @nicht-modelliert p42/abs6: Widmung der Strafgelder
* @nicht-modelliert p72/abs2: Offene Lücke: einzelne Tatbestände zu den Schifffahrtsanlagen; der Strafrahmen steht in Abs 1
* @nicht-modelliert p72/abs3: Offene Lücke: Beseitigungsauftrag neben dem Strafverfahren
* @nicht-modelliert p72/abs4: Verweis auf die Verfahrensregeln des § 43
* @nicht-modelliert p88/abs2: Offene Lücke: einzelne Tatbestände; der Strafrahmen steht in Abs 1
* @nicht-modelliert p97/abs2: Offene Lücke: Tatbestand des Einsatzes ohne Eichschein; der Strafrahmen steht in Abs 1
* @nicht-modelliert p114/abs2: Offene Lücke: einzelne Tatbestände zur Zulassung; der Strafrahmen steht in Abs 1
* @nicht-modelliert p114/abs3: Verweis auf die Verfahrensregeln des § 43
* @nicht-modelliert p155/abs2: Offene Lücke: einzelne Tatbestände zur Befähigung; der Strafrahmen steht in Abs 1
* @nicht-modelliert p155/abs3: Verweis auf die Verfahrensregeln des § 43
-/

end AustrianLawLean.SchFG.Strafen
