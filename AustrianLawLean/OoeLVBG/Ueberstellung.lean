import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Überstellung und Vorrückung (§§ 19 und 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 19 (`LOO40010951`, seit 1. März 2011), § 22 (`LOO40022559`, seit 1. August 2021).

Zitate:
* **§ 19 Abs 3**: „so ändern sich seine Entlohnungsstufe und sein Vorrückungstermin nicht.“
* **§ 19 Abs 9**: „wenn die Überstellung in ein anderes Entlohnungsschema oder in eine niedrigere Entlohnungsgruppe auf die
  Initiative des Vertragsbediensteten zurückgeht, sofern nicht ein besonderes dienstliches Interesse an der Überstellung vorliegt.“
* **§ 22 Abs 1a**: „nach Ablauf einer zweijährigen Frist, jeweils gerechnet ab dem Tag der letzten Vorrückung.“
* **§ 22 Abs 2**: „maximal 4,5 Jahre an Erfahrungszeiten angerechnet werden können.“

## Geltungsbeginn

`ueberstellungZeit` und `ergaenzungszulage` nehmen den Tag der Überstellung (ab 1. März 2011), `naechsteVorrueckung` den Tag der
letzten Vorrückung (Vorrückungen ab 1. August 2021). Davor `none`: Die Fassungen vor 2011 (§ 19) und vor 2021 (§ 22) sind nicht
verglichen.

## Rechtsprechung

Nicht gesucht: Modelliert sind die Zahlen und Fallgruppen des Wortlauts.

## Befunde

* **Der Zeitraum der Tabelle hängt vom abgeschlossenen Studium ab** (`studium_verkuerzt`): Ab Entlohnungsgruppe 1 in Gruppe 3 sind
  es vier Jahre mit abgeschlossenem Studium, sechs ohne; aus Gruppe 2 zwei bzw. vier.

## Lesarten

* Die Gruppen des § 19 Abs 2 heißen hier `g1`, `g2`, `g3`. Ob eine Entlohnungsgruppe derselben Ziffer höher oder niedriger ist,
  sagt das Gesetz nicht und ist Eingabe (`niedriger`).
* Die maßgebende Zeit wird in vollen Monaten gerechnet; ein Rest unter einem Monat ist nicht modelliert.
* „nach Ablauf einer zweijährigen Frist“ ist der Jahrestag zwei Jahre nach der letzten Vorrückung (§ 902 Abs 2 ABGB).

## Nicht modelliert

* Ob das Oö. GG 2001 anzuwenden ist: Die Funktionen setzen voraus, dass es nicht anzuwenden ist (bzw. eine Vertragslehrkraft).
* § 19 Abs 5 (Neufestsetzung beim nachgeholten Studium) und Abs 6, 7 (fiktive Laufbahn): Das Ergebnis ist eine Laufbahnrechnung,
  die §§ 7 bis 9 Oö. GG 2001 braucht; die Funktion gibt nur, welche Laufbahn maßgebend ist.
* § 85 (endgültige Einstufung zum 1. Jänner 2017) und die Beförderungsrichtlinien: Bei Richtlinien gibt `naechsteVorrueckung`
  `none`.
* @nicht-modelliert 10000420/p19/abs1: Geltungsbereich (Gehaltsgesetz, Lehrkräfte): Annahme, siehe oben.
* @nicht-modelliert 10000420/p19/abs1a: Begriffsbestimmung.
* @nicht-modelliert 10000420/p19/abs5: Neufestsetzung nach nachgeholtem Studium, wie Abs 4 gerechnet; der Tag ist Eingabe.
* @nicht-modelliert 10000420/p22/abs1: Geltungsbereich und Verweis auf die Präklusion des Oö. GG 2001.
-/

-- Modultabelle: §§ 19, 22 Oö. LVBG (Überstellung, Ergänzungszulage, Vorrückung nach zwei Jahren) | `studium_verkuerzt`, `keine_zulage_bei_initiative`

namespace AustrianLawLean.OoeLVBG.Ueberstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- § 19 Abs 2: die Zusammenfassung der Entlohnungsgruppen. -/
inductive Ziffer where
  /-- Z 1: b, c, d, e, p 1 bis p 5, l 2b, l 3. -/
  | g1
  /-- Z 2: l 2a. -/
  | g2
  /-- Z 3: a, l pa, l 1. -/
  | g3
  deriving DecidableEq, Repr

/-- Die Entlohnungsgruppen, die § 19 Abs 2 nennt. -/
inductive Gruppe where
  | a | b | c | d | e | p (n : Fin 5) | l2b | l3 | l2a | lpa | l1
  deriving DecidableEq, Repr

/-- § 19 Abs 2: welcher Ziffer die Gruppe angehört.
@key 10000420/p19/abs2 -/
def ziffer : Gruppe → Ziffer
  | .b | .c | .d | .e | .p _ | .l2b | .l3 => .g1
  | .l2a => .g2
  | .a | .lpa | .l1 => .g3

/-- Die Ordnung der Ziffern für „höhere Entlohnungsgruppe einer anderen Ziffer“: Z 1 unter Z 2 unter Z 3, so wie die Tabelle des
Abs 4 aufsteigt. -/
def Ziffer.rang : Ziffer → Nat
  | .g1 => 1 | .g2 => 2 | .g3 => 3

/-- § 19 Abs 4, Tabelle: der Zeitraum in Jahren, um den die maßgebende Zeit bei der Überstellung in eine höhere Ziffer gekürzt wird;
`studium` = abgeschlossenes Hochschulstudium. `none` für Paare, die die Tabelle nicht nennt.
@key 10000420/p19/abs4 -/
def tabelle : Ziffer → Ziffer → Bool → Option Nat
  | .g1, .g2, _ => some 2
  | .g1, .g3, true => some 4
  | .g1, .g3, false => some 6
  | .g2, .g3, true => some 2
  | .g2, .g3, false => some 4
  | _, _, _ => none

/-- § 19 Abs 3 und 4: die in der neuen Gruppe als zurückgelegt geltende Zeit in Monaten, ausgehend von `monate` (maßgebende Zeit in
der bisherigen Gruppe). Abs 3 (gleiche Ziffer, gleichartige oder höhere Gruppe): unverändert. Abs 4 (höhere Ziffer): nur das den
Zeitraum Übersteigende. Bei einer niedrigeren Gruppe (Abs 6, 7): `none`. Vor dem 1. März 2011: `none`.
@key 10000420/p19/abs3
@key 10000420/p19/abs6
@key 10000420/p19/abs7 -/
def ueberstellungZeit (stichtag : Datum) (alt neu : Gruppe) (niedriger studium : Bool) (monate : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2011, 3, 1⟩ then none
  else if niedriger || (ziffer neu).rang < (ziffer alt).rang then none
  else if ziffer neu = ziffer alt then some monate
  else (tabelle (ziffer alt) (ziffer neu) studium).map fun jahre => monate - 12 * jahre

/-- Acht Jahre in Gruppe c, dann in a: mit Studium bleiben vier, ohne Studium zwei Jahre. -/
theorem studium_verkuerzt :
    ueberstellungZeit ⟨2026, 1, 1⟩ .c .a false true 96 = some 48 ∧
    ueberstellungZeit ⟨2026, 1, 1⟩ .c .a false false 96 = some 24 ∧
    ueberstellungZeit ⟨2026, 1, 1⟩ .l2a .l1 false true 96 = some 72 ∧
    ueberstellungZeit ⟨2026, 1, 1⟩ .l2a .l1 false false 96 = some 48 ∧
    ueberstellungZeit ⟨2026, 1, 1⟩ .c .l2a false false 96 = some 72 := by decide

/-- **Gleiche Ziffer: nichts ändert sich.** -/
theorem gleiche_ziffer_unveraendert (stichtag : Datum) (alt neu : Gruppe) (studium : Bool) (m : Nat)
    (h : ziffer alt = ziffer neu) (ht : Datum.lt stichtag ⟨2011, 3, 1⟩ = false) :
    ueberstellungZeit stichtag alt neu false studium m = some m := by
  unfold ueberstellungZeit
  simp [ht, h]

example : ueberstellungZeit ⟨2026, 1, 1⟩ .c .b false false 40 = some 40 :=
  gleiche_ziffer_unveraendert _ _ _ _ _ rfl (by decide)

/-- **Abs 4 bringt nie mehr Zeit mit** als in der bisherigen Gruppe maßgebend war. -/
theorem nie_mehr_zeit (stichtag : Datum) (alt neu : Gruppe) (niedriger studium : Bool) (m r : Nat)
    (h : ueberstellungZeit stichtag alt neu niedriger studium m = some r) : r ≤ m := by
  unfold ueberstellungZeit at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h; exact Nat.le_refl m
  · cases hz : tabelle (ziffer alt) (ziffer neu) studium with
    | none => simp [hz] at h
    | some j => simp [hz] at h; omega

example : (ueberstellungZeit ⟨2026, 1, 1⟩ .d .a false false 100).all (· ≤ 100) = true := by decide

/-- § 19 Abs 8 und 9: die Art der Ergänzungszulage. -/
inductive Zulage where
  /-- Kein Anspruch. -/
  | keine
  /-- Ergänzungszulage auf das Monatsentgelt (Abs 8 erster Satz). -/
  | ergaenzung (cent : Nat)
  /-- Einzuziehende Ergänzungszulage auf das bisherige Monatsentgelt (Abs 8 zweiter Satz). -/
  | einzuziehen (cent : Nat)
  /-- Abs 9 hängt an der Wertung des besonderen dienstlichen Interesses. -/
  | offen
  deriving DecidableEq, Repr

/-- § 19 Abs 8 und 9. `schemaOderNiedriger`: Überstellung in ein anderes Entlohnungsschema oder in eine niedrigere
Entlohnungsgruppe. `aufInitiative` und `interesse` (besonderes dienstliches Interesse) nur dort von Bedeutung. `msl`: Überstellung
auf Antrag nach § 78 Abs 2 (Musikschullehrkräfte), für die § 78 Abs 3 die Zulage ausschließt. Vor dem 1. März 2011: `none`.
@key 10000420/p19/abs8
@key 10000420/p19/abs9 -/
def ergaenzungszulage (stichtag : Datum) (altCent neuCent : Nat) (schemaOderNiedriger aufInitiative msl : Bool)
    (interesse : Wertung) : Option Zulage :=
  if Datum.lt stichtag ⟨2011, 3, 1⟩ then none
  else some <|
    if neuCent ≥ altCent || msl then .keine
    else if !schemaOderNiedriger then .ergaenzung (altCent - neuCent)
    else if !aufInitiative then .einzuziehen (altCent - neuCent)
    else match interesse with
      | .ja => .einzuziehen (altCent - neuCent)
      | .nein => .keine
      | .offen => .offen

/-- **Ohne Initiative, ohne Wechsel: die Differenz.** 2 800 auf 2 600 Euro: 200 Euro; im anderen Schema ebenso, aber einzuziehen. -/
theorem differenz :
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 false false false .offen = some (.ergaenzung 20000) ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 true false false .offen = some (.einzuziehen 20000) ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 260000 260000 true false false .offen = some .keine ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 false false true .ja = some .keine := by decide

/-- **Aus eigener Initiative** in eine niedrigere Gruppe: keine Zulage, außer ein besonderes dienstliches Interesse liegt vor. -/
theorem keine_zulage_bei_initiative :
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 true true false .nein = some .keine ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 true true false .ja = some (.einzuziehen 20000) ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 true true false .offen = some .offen ∧
    ergaenzungszulage ⟨2026, 1, 1⟩ 280000 260000 false true false .nein = some (.ergaenzung 20000) := by decide

/-- § 22 Abs 2 Satz 2: höchstens 4,5 Jahre (54 Monate) Erfahrungszeiten bei Vertragslehrkräften, die nach dem 31. Dezember 2016
in den Landesdienst eintreten; sonst `none` (die §§ 7 bis 9 Oö. GG 2001 gelten, nicht modelliert).
@key 10000420/p22/abs2 -/
def anrechenbar (eintritt : Datum) (lehrkraft : Bool) (vordienstMonate : Nat) : Option Nat :=
  if lehrkraft && Datum.lt ⟨2016, 12, 31⟩ eintritt then some (min vordienstMonate 54) else none

/-- 60 Monate werden auf 54 gekürzt, 40 bleiben 40; vor 2017 sagt die Funktion nichts. -/
theorem hoechstens_vierundeinhalb :
    anrechenbar ⟨2017, 1, 1⟩ true 60 = some 54 ∧ anrechenbar ⟨2017, 1, 1⟩ true 40 = some 40 ∧
    anrechenbar ⟨2016, 12, 31⟩ true 60 = none ∧ anrechenbar ⟨2020, 9, 1⟩ false 60 = none := by decide

/-- § 22 Abs 1a: Tag der nächsten Vorrückung nach der letzten. Mit Beförderungsrichtlinien `none` (nicht modelliert); ohne sie nach
zwei Jahren. Vor dem 1. August 2021: `none`.
@key 10000420/p22/abs1a -/
def naechsteVorrueckung (stichtag : Datum) (richtlinien : Bool) : Option Datum :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ || richtlinien then none else some (Datum.plusJahre stichtag 2)

/-- Letzte Vorrückung 1. Jänner 2025: die nächste am 1. Jänner 2027; vom 29. Februar 2024 am 28. Februar 2026. -/
theorem zwei_jahre :
    naechsteVorrueckung ⟨2025, 1, 1⟩ false = some ⟨2027, 1, 1⟩ ∧
    naechsteVorrueckung ⟨2024, 2, 29⟩ false = some ⟨2026, 2, 28⟩ ∧
    naechsteVorrueckung ⟨2025, 1, 1⟩ true = none ∧
    naechsteVorrueckung ⟨2021, 7, 31⟩ false = none := by decide

/-- **Die Vorrückung liegt immer in einem späteren Kalenderjahr:** genau zwei Jahre nach der letzten. -/
theorem zwei_kalenderjahre (stichtag d : Datum) (hm : 1 ≤ stichtag.monat) (hm12 : stichtag.monat ≤ 12)
    (h : naechsteVorrueckung stichtag false = some d) : d.jahr = stichtag.jahr + 2 := by
  unfold naechsteVorrueckung at h
  split at h
  · cases h
  · cases h
    simp [Datum.plusJahre, Datum.plusMonate]
    omega

end AustrianLawLean.OoeLVBG.Ueberstellung
