import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Sicherungsmaßnahmen und Verordnungsermächtigung (§§ 9 und 10 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 9 (`NOR40244886`), § 10 (`NOR40229029`).

Zitate:
* **§ 9 SMG:**
  * § 9 Abs 1 Satz 1: „Die nach § 6 Abs. 1 bis 6 zum Besitz von Suchtmitteln Berechtigten, die Krankenanstalten sowie alle anderen Einrichtungen, die über ein Arzneimitteldepot verfügen, haben ihren Suchtmittelvorrat durch geeignete, den jeweiligen Umständen entsprechende Maßnahmen gegen unbefugte Entnahme zu sichern.“
  * § 9 Abs 1 Satz 2: „Suchtgifte sind gesondert aufzubewahren.“
  * § 9 Abs 2: „Die Bezirksverwaltungsbehörde hat mit Bescheid Sicherungsmaßnahmen anzuordnen, die sich nach der Art und Menge sowie dem Gefährdungsgrad der Suchtmittel richten, wenn Umstände vorliegen, die die Annahme rechtfertigen, daß ein Suchtmittelvorrat nicht gemäß Abs. 1 aufbewahrt oder nicht gegen unbefugte Entnahme gesichert wird.“
  * § 9 Abs 3: „Die Anordnung von Sicherungsmaßnahmen betreffend die fachlich befassten Dienststellen des Bundesheeres (§ 6 Abs. 4) obliegt dem Bundesminister oder der Bundesministerin für Landesverteidigung und Sport.“
* **§ 10 SMG:**
  * § 10 Abs 1 Satz 1: „Soweit dies zur Abwehr der durch den Missbrauch von Suchtmitteln für das Leben oder die Gesundheit von Menschen drohenden Gefahren und zur Überwachung des geordneten Verkehrs und der Gebarung mit Suchtmitteln geboten ist, hat der Bundesminister oder die Bundesministerin für Gesundheit mit Verordnung nähere Vorschriften zu erlassen über“
  * § 10 Abs 1 Z 1: „die Ein-, Aus- und Durchfuhr von Suchtmitteln, der Cannabispflanze und von Mohnstroh,“
  * § 10 Abs 1 Z 2: „die Erzeugung und Verarbeitung von Suchtmitteln einschließlich der Beschränkung der Erzeugung auf bestimmte Mengen und Bezugsquellen,“
  * § 10 Abs 1 Z 3: „die Erteilung von Bezugsbewilligungen sowie die Ausstellung von Bedarfsbestätigungen für Suchtmittel,“
  * § 10 Abs 1 Z 4: „die Führung von Vormerkungen und die Erstattung fortlaufender Berichte über die Herstellung und Verarbeitung, den Erwerb, die Veräußerung, die Ein-, Aus- und Durchfuhr und die Abgabe von, über den sonstigen Verkehr mit und über vorhandene Vorräte an Suchtmitteln,“
  * § 10 Abs 1 Z 5: „die Verschreibung, Abgabe und Verwendung von Suchtmitteln einschließlich der Rahmenbedingungen, Qualitätssicherung und Kontrolle der Substitutionsbehandlung,“
  * § 10 Abs 1 Z 6: „den sonstigen Verkehr und die Gebarung mit Suchtmitteln,“
  * § 10 Abs 1 Z 7: „die Kontrolle des Anbaus von Pflanzen der Gattung Cannabis zwecks Gewinnung von Suchtgift für die Herstellung von Arzneimitteln.“
  * § 10 Abs 2 Satz 1: „Der Bundesminister oder die Bundesministerin für Gesundheit hat durch Verordnung Regelungen über die Ausstellung sowie über die behördliche Beglaubigung von Bescheinigungen im Sinne des Artikels 75 des Schengener Durchführungsübereinkommens von 1990 zu treffen.“
  * § 10 Abs 2 Satz 2: „Sie kann die Gesundheitsbehörden ermächtigen, Ärzte, soweit sie zur Verschreibung suchtmittelhaltiger Arzneimittel befugt sind, mit der Berechtigung zur behördlichen Beglaubigung solcher Bescheinigungen zu beleihen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu §§ 9 und 10): 0 Treffer.

## Spannungen

* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 9 Abs 1 Satz 1 nennt die „nach § 6 Abs. 1 bis 6 zum Besitz von Suchtmitteln Berechtigten“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** § 6 Abs 6 regelt die Abgabe und gibt keinen Besitz; die AGES (§ 6a Abs 2, Besitzberechtigte) ist in den Abs 1 bis 6 nicht genannt. Für die Cannabispflanzen gilt § 9 über § 6a Abs 4; das Besitzrecht am gewonnenen Cannabis nach § 6a Abs 2 erfasst das Modell ebenfalls, weil § 6a Abs 4 die Sicherungsmaßnahmen für Suchtmittel auf die Pflanzen erstreckt (Lesart).

## Befunde

* **Die Sicherungspflicht trifft nicht nur Berechtigte, sondern auch Krankenanstalten und Einrichtungen mit Arzneimitteldepot (`smgSicherungsPflichtige`).**
* **Die Anordnung folgt erst auf Umstände, die die Annahme mangelnder Sicherung rechtfertigen (`smgAnordnungNurBeiAnlass`).**

**Annahmen:** Ob Umstände die Annahme rechtfertigen und ob eine Maßnahme geeignet ist, sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p10/abs1/satz1: Verordnungsermächtigung, die Regeln stehen in der Verordnung.
* @nicht-modelliert p10/abs1/z1: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z2: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z3: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z4: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z5: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z6: Verordnungsgegenstand.
* @nicht-modelliert p10/abs1/z7: Verordnungsgegenstand.
* @nicht-modelliert p10/abs2/satz1: Verordnungsermächtigung für Schengen-Bescheinigungen.
* @nicht-modelliert p10/abs2/satz2: Ermächtigung zur Beleihung durch Verordnung.
* @nicht-modelliert p10/abs2/satz3: Anmerkung der Redaktion, Abs 3 ist mit Ablauf des 30. Juni 2023 außer Kraft getreten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10 SMG (Sicherung des Suchtmittelvorrats) | `smgSicherungsPflichtige`, `smgAnordnungNurBeiAnlass`

namespace AustrianLawLean.SMG.Sicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Wer einen Vorrat hat (§ 9 Abs 1, § 6a Abs 4). -/
inductive Traeger where
  /-- Nach § 6 Abs 1 bis 6 zum Besitz berechtigt. -/
  | nachParagraf6Berechtigt
  | krankenanstalt
  /-- Arzt, Zahnarzt oder Tierarzt: zum Besitz nach § 7 Abs 1 und 2 berechtigt und an § 9 Abs 1 gebunden (VwGH
      Ro 2024/11/0015). -/
  | arzt
  | einrichtungMitArzneimitteldepot
  /-- § 6a: Cannabisanbauer (AGES oder Tochtergesellschaft). -/
  | cannabisAnbauer
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 1 und § 6a Abs 4: Wer muss gegen unbefugte Entnahme sichern?

    @key p9/abs1/satz1
    @key p6a/abs4 -/
def sicherungspflicht (tag : Datum) (t : Traeger) : Option Bool :=
  Geltung.ab (if t == .cannabisAnbauer then Geltung.ab2008 else Geltung.ab1998) tag (t != .sonstige)

/-- § 9 Abs 1 Satz 2: Suchtgifte sind gesondert aufzubewahren.

    @key p9/abs1/satz2 -/
def gesondertAufbewahren (tag : Datum) (t : Traeger) (suchtgift : Bool) : Option Bool :=
  Geltung.ab Geltung.ab1998 tag (t != .sonstige && suchtgift)

/-- Wer die Maßnahmen anordnet (§ 9 Abs 2 und 3). -/
inductive Zustaendig where
  | bezirksverwaltungsbehoerde
  /-- „Bundesminister oder der Bundesministerin für Landesverteidigung und Sport“ (Bezeichnung des Wortlauts). -/
  | verteidigungsministerium
  deriving DecidableEq, Repr

/-- Ergebnis zur Anordnung. -/
inductive Anordnung where
  | durch (z : Zustaendig)
  /-- Kein Anlass: § 9 Abs 2 verlangt keine Anordnung. -/
  | keine
  /-- Ob die Umstände die Annahme rechtfertigen, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2 und 3: Rechtfertigen Umstände die Annahme, dass nicht gesichert aufbewahrt wird, ist mit Bescheid anzuordnen;
    für die fachlich befassten Dienststellen des Bundesheeres (§ 6 Abs 4) obliegt das dem Verteidigungsministerium.

    @key p9/abs2
    @key p9/abs3 -/
def anordnung (tag : Datum) (umstaendeRechtfertigenAnnahme : Wertung) (dienststelleDesBundesheeres : Bool) :
    Option Anordnung :=
  Geltung.ab (if dienststelleDesBundesheeres then Geltung.abMitte2022 else Geltung.ab1998) tag
    (match umstaendeRechtfertigenAnnahme with
     | .nein => .keine
     | .offen => .offen
     | .ja => .durch (if dienststelleDesBundesheeres then .verteidigungsministerium else .bezirksverwaltungsbehoerde))

/-- Sicherungspflichtig sind alle genannten Träger, nicht andere. -/
theorem smgSicherungsPflichtige :
    [Traeger.nachParagraf6Berechtigt, .krankenanstalt, .arzt, .einrichtungMitArzneimitteldepot, .cannabisAnbauer,
        .sonstige].map (sicherungspflicht heute)
      = [some true, some true, some true, some true, some true, some false]
      ∧ sicherungspflicht ⟨1997, 12, 31⟩ .krankenanstalt = none ∧ sicherungspflicht ⟨1998, 1, 1⟩ .krankenanstalt = some true
      ∧ sicherungspflicht ⟨2008, 12, 19⟩ .cannabisAnbauer = none
      ∧ sicherungspflicht ⟨2008, 12, 20⟩ .cannabisAnbauer = some true := by decide

/-- Gesondert aufzubewahren sind Suchtgifte, nicht psychotrope Stoffe. -/
theorem smgSuchtgiftGesondert :
    gesondertAufbewahren heute .krankenanstalt true = some true
      ∧ gesondertAufbewahren heute .krankenanstalt false = some false
      ∧ gesondertAufbewahren heute .sonstige true = some false
      ∧ gesondertAufbewahren ⟨1997, 12, 31⟩ .krankenanstalt true = none
      ∧ gesondertAufbewahren ⟨1998, 1, 1⟩ .krankenanstalt true = some true := by decide

/-- Ohne Anlass keine Anordnung; beim Bundesheer ordnet das Verteidigungsministerium an. -/
theorem smgAnordnungNurBeiAnlass :
    anordnung heute .nein false = some .keine ∧ anordnung heute .offen false = some .offen
      ∧ anordnung heute .ja false = some (.durch .bezirksverwaltungsbehoerde)
      ∧ anordnung heute .ja true = some (.durch .verteidigungsministerium)
      ∧ anordnung ⟨2022, 6, 30⟩ .ja true = none ∧ anordnung ⟨2022, 7, 1⟩ .ja true = some (.durch .verteidigungsministerium)
      ∧ anordnung ⟨1997, 12, 31⟩ .ja false = none
      ∧ anordnung ⟨1998, 1, 1⟩ .ja false = some (.durch .bezirksverwaltungsbehoerde) := by decide

end AustrianLawLean.SMG.Sicherung
