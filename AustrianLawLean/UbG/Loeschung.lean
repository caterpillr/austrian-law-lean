import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Fristen

/-!
# Speicherung, Löschung und Vernichtung der Daten (§§ 39f, 44 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 39f (`NOR40245892`), § 44 (`NOR12039338`).

Zitate:
* **§ 39f UbG:** Abs 1: „Die in § 8 Abs. 1 genannten Ärzte, die Sicherheitsbehörden, denen die Amtshandlungen nach § 9 zuzurechnen sind, sowie die nach § 39b Abs. 3 und 4 informierten Behörden dürfen die Aufzeichnungen über die genannten Amtshandlungen sowie die Bescheinigungen im Sinn des § 8 nur in einer Weise speichern, dass die Aufzeichnungen und Bescheinigungen nicht, auch nicht erleichtert, nach einem auf die psychische Krankheit oder die Unterbringung hindeutenden Merkmal aufgefunden werden können.“ Abs 2: „Die Aufzeichnungen und Bescheinigungen sind, soweit sie nicht Bestandteil der Krankengeschichte oder der Gerichtsakten geworden sind, nach drei Jahren, sollte zu diesem Zeitpunkt ein Verfahren zur Überprüfung der Amtshandlung anhängig sein, nach dessen Abschluss, unverzüglich zu löschen.“ Abs 3: „Die in § 8 Abs. 3 Z 2 und 3 genannten Stellen haben die nach dieser Bestimmung erhaltenen personenbezogenen Daten über die Krankheit und den Betreuungsbedarf der betroffenen Person, deren Betreuung sie übernommen haben, spätestens bei Beendigung der Betreuung zu löschen. Sonstige Aufbewahrungs- und Löschungspflichten, denen die in § 8 Abs. 3 Z 2 und 3 genannten Stellen unterliegen, bleiben unberührt.“
* **§ 44 UbG:** Abs 1: „Bescheinigungen nach § 8 dieses Bundesgesetzes, die vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 12/1997 ausgestellt worden sind, und Bescheinigungen nach § 49 Abs. 1 Krankenanstaltengesetz, BGBl. Nr. 27/1958, in der vor dem Inkrafttreten des Bundesgesetzes BGBl. Nr. 157/1990 geltenden Fassung sowie Aufzeichnungen über damit im Zusammenhang stehende Amtshandlungen sind spätestens drei Jahre nach Inkrafttreten des Bundesgesetzes BGBl. I Nr. 12/1997, sollte zu diesem Zeitpunkt ein Verfahren zur Überprüfung der Amtshandlung anhängig sein, nach dessen Abschluß, unverzüglich zu vernichten.“ Abs 2: „Evidenzen, die eine, wenn auch nur erleichterte, Auffindbarkeit der Bescheinigungen und Aufzeichnungen nach Abs. 1 nach einem auf die psychische Erkrankung oder die Unterbringung hindeutenden Merkmal ermöglichen würden, sind spätestens sechs Monate nach Inkrafttreten des Bundesgesetzes BGBl. I Nr. 12/1997 völlig zu vernichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien:** ErläutRV 1527 BlgNR 27. GP, Zu § 39f: Abs 1 und 2 binden auch die nach § 39b Abs 3 und 4 informierten Behörden.

## Rechtsprechung

Abgefragt: RIS (Justiz) nach Norm „UbG §39f“ und „UbG §44“: keine Rechtssätze.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der drei Jahre** (§ 39f Abs 2): Der Text sagt nicht, ab wann. `loeschung` nimmt den Beginn als Eingabe; naheliegend ist der Tag, an dem die Aufzeichnung oder Bescheinigung erstellt wurde.

## Befunde

* **§ 44 ist abgelaufen** (`ubgLoeschung_alte_fristen`): Die Fristen endeten am 1. Jänner 1998 (Evidenzen) und am 1. Juli 2000 (Bescheinigungen), aus dem Inkrafttreten der Novelle BGBl. I Nr. 12/1997 am 1. Juli 1997 (§ 42 Abs 2).
* **Ein bei Ablauf der drei Jahre anhängiges Verfahren schiebt die Löschung auf seinen Abschluss** (`ubgLoeschung_anhaengig_schiebt`); ein erst danach beginnendes Verfahren schiebt nichts.

**Annahmen:**

* § 39f Abs 2 wird als Fälligkeit gerechnet (derselbe Tag drei Jahre später), nicht als Frist mit Verschiebung an freien Tagen; es ist keine Frist für eine Verfahrenshandlung.
* Übergang §§ 39f nach § 42 Abs 5 Z 4 (Verarbeitung).

## Nicht modelliert

* Sonstige Aufbewahrungs- und Löschungspflichten (§ 39f Abs 3 Satz 2), die DSGVO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39f, 44 UbG (Speicherung, Löschung nach drei Jahren, alte Bescheinigungen) | `ubgLoeschung_speicherung_beispiele`, `ubgLoeschung_drei_jahre`, `ubgLoeschung_anhaengig_schiebt`, `ubgLoeschung_betreuung`, `ubgLoeschung_alte_fristen`

namespace AustrianLawLean.UbG.Loeschung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Geltung (Zeitlich anwendenDaten)

/-- Wer speichert (§ 39f Abs 1). -/
inductive Speichernder where
  /-- Ein Arzt nach § 8 Abs 1. -/
  | arzt
  /-- Die zuständige Sicherheitsbehörde. -/
  | sicherheitsbehoerde
  /-- Eine nach § 39b Abs 3 oder 4 informierte Behörde. -/
  | informierteBehoerde
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- § 39f Abs 1: Ist diese Art der Speicherung zulässig? `.ja`: nach Abs 1 nicht verboten; `.offen`: Abs 1 gilt für diese Stelle nicht.
    `auffindbar`: nach einem auf die Krankheit oder die Unterbringung hindeutenden Merkmal, auch nur erleichtert.

    @key 10002936/p39f/abs1 -/
def speicherung (verarbeitung : Option Datum) (wer : Speichernder) (auffindbar : Wertung) : Zeitlich Wertung :=
  anwendenDaten verarbeitung (match wer with
    | .andere => .offen
    | _ => auffindbar.nicht)

/-- Ein Verfahren zur Überprüfung der Amtshandlung: Beginn und, sobald abgeschlossen, Ende (Tageszahlen). -/
structure Pruefverfahren where
  /-- Tag, an dem es anhängig wurde. -/
  beginn : Nat
  /-- Tag des Abschlusses, `none`, solange es läuft. -/
  abschluss : Option Nat
  deriving DecidableEq, Repr

/-- Wann nach § 39f Abs 2 zu löschen ist. -/
inductive Loeschzeit where
  /-- Soweit Bestandteil der Krankengeschichte oder der Gerichtsakten: Abs 2 verlangt keine Löschung. -/
  | nichtNachAbs2
  /-- Unverzüglich ab diesem Tag. -/
  | ab (tag : Nat)
  /-- Erst nach dem Abschluss des anhängigen Verfahrens, noch ohne Datum. -/
  | nachAbschluss
  deriving DecidableEq, Repr

/-- § 39f Abs 2: Löschung nach drei Jahren ab `beginn`, bei einem zu diesem Zeitpunkt anhängigen Überprüfungsverfahren nach dessen Abschluss.

    @key 10002936/p39f/abs2 -/
def loeschung (verarbeitung : Option Datum) (beginn : Datum) (bestandteilDerAkten : Bool) (verfahren : Option Pruefverfahren) : Zeitlich Loeschzeit :=
  let frist := (Datum.plusJahre beginn 3).toTag
  anwendenDaten verarbeitung (if bestandteilDerAkten = true then .nichtNachAbs2 else
    match verfahren with
    | none => .ab frist
    | some v =>
      if v.beginn ≤ frist then
        match v.abschluss with
        | none => .nachAbschluss
        | some e => .ab (if e ≤ frist then frist else e)
      else .ab frist)

/-- § 39f Abs 3 Satz 1: Ist die Löschung der Angaben über Krankheit und Betreuungsbedarf bei einer Stelle nach § 8 Abs 3 Z 2 oder 3 fällig?

    @key 10002936/p39f/abs3/satz1 -/
def betreuungLoeschen (verarbeitung : Option Datum) (betreuungUebernommen betreuungBeendet : Bool) : Zeitlich Bool :=
  anwendenDaten verarbeitung (betreuungUebernommen && betreuungBeendet)

/-! ## Bescheinigungen aus der Zeit vor dem 1. Juli 1997 (§ 44) -/

/-- Inkrafttreten des BGBl. I Nr. 12/1997 (§ 42 Abs 2). -/
def inkraft1997 : Datum := ⟨1997, 7, 1⟩

/-- § 44 Abs 1: Die Vernichtung ist spätestens drei Jahre nach dem Inkrafttreten auszuführen. -/
def fristBescheinigungen : Datum := Datum.plusJahre inkraft1997 3

/-- § 44 Abs 2: Evidenzen sind spätestens sechs Monate nach dem Inkrafttreten zu vernichten. -/
def fristEvidenzen : Datum := Datum.plusMonate inkraft1997 6

/-- § 44 Abs 1: Sind die alten Bescheinigungen und Aufzeichnungen am Tag `heute` zu vernichten? Aufschub gibt nur ein Verfahren, das am 1. Juli 2000 (Ablauf der
    drei Jahre) anhängig war und noch läuft (`verfahrenVom2000LaeuftNoch`); ein später begonnenes schiebt nichts.

    @key 10002936/p44/abs1 -/
def vernichtenPflicht (heute : Datum) (verfahrenVom2000LaeuftNoch : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.lt fristBescheinigungen heute)) verfahrenVom2000LaeuftNoch.nicht

/-- § 44 Abs 2: Sind Evidenzen am Tag `heute` schon überfällig?

    @key 10002936/p44/abs2 -/
def evidenzenUeberfaellig (heute : Datum) : Bool := Datum.lt fristEvidenzen heute

/-! ## Sätze und Beispiele -/

/-- Der Tag, an dem die Beispiele verarbeiten. -/
def tag : Option Datum := some ⟨2024, 3, 4⟩

/-- § 39f Abs 1: auffindbar verboten, sonst erlaubt; andere Stellen nicht geregelt. -/
theorem ubgLoeschung_speicherung_beispiele :
    speicherung tag .arzt .ja = .geprueft .nein ∧ speicherung tag .sicherheitsbehoerde .nein = .geprueft .ja ∧
    speicherung tag .informierteBehoerde .offen = .geprueft .offen ∧ speicherung tag .andere .ja = .geprueft .offen ∧
    speicherung (some ⟨2023, 6, 30⟩) .arzt .ja = .nichtNeueFassung := by
  decide

/-- § 39f Abs 2: Aufzeichnung vom 4. März 2024, Löschung ab dem 4. März 2027; in Akten nicht. -/
theorem ubgLoeschung_drei_jahre :
    loeschung tag ⟨2024, 3, 4⟩ false none = .geprueft (.ab (tagNr 2027 3 4)) ∧
    loeschung tag ⟨2024, 3, 4⟩ true none = .geprueft .nichtNachAbs2 := by
  decide

set_option maxRecDepth 20000 in
/-- § 39f Abs 2: Ein bei Ablauf anhängiges Verfahren verschiebt auf seinen Abschluss; ein nach Ablauf begonnenes verschiebt nicht; endet es vor Ablauf, bleibt es beim Ablauf. -/
theorem ubgLoeschung_anhaengig_schiebt :
    loeschung tag ⟨2024, 3, 4⟩ false (some ⟨tagNr 2027 3 4, none⟩) = .geprueft .nachAbschluss ∧
    loeschung tag ⟨2024, 3, 4⟩ false (some ⟨tagNr 2027 1 1, some (tagNr 2027 9 1)⟩) = .geprueft (.ab (tagNr 2027 9 1)) ∧
    loeschung tag ⟨2024, 3, 4⟩ false (some ⟨tagNr 2024 4 1, some (tagNr 2024 5 1)⟩) = .geprueft (.ab (tagNr 2027 3 4)) ∧
    loeschung tag ⟨2024, 3, 4⟩ false (some ⟨tagNr 2027 3 5, none⟩) = .geprueft (.ab (tagNr 2027 3 4)) := by
  decide

/-- § 39f Abs 3: Löschung erst mit dem Ende der übernommenen Betreuung. -/
theorem ubgLoeschung_betreuung :
    betreuungLoeschen tag true true = .geprueft true ∧ betreuungLoeschen tag true false = .geprueft false ∧
    betreuungLoeschen tag false true = .geprueft false := by
  decide

/-- § 44: die beiden abgelaufenen Fristen (1. Juli 2000 und 1. Jänner 1998), beide Grenztage; `.ja`/`.offen` heißt: ein am 1. Juli 2000 anhängiges Verfahren läuft (oder das ist unbekannt). -/
theorem ubgLoeschung_alte_fristen :
    fristBescheinigungen = ⟨2000, 7, 1⟩ ∧ fristEvidenzen = ⟨1998, 1, 1⟩ ∧
    vernichtenPflicht ⟨2000, 7, 1⟩ .nein = .nein ∧ vernichtenPflicht ⟨2000, 7, 2⟩ .nein = .ja ∧
    vernichtenPflicht ⟨2024, 1, 1⟩ .ja = .nein ∧ vernichtenPflicht ⟨2024, 1, 1⟩ .offen = .offen ∧
    vernichtenPflicht ⟨2024, 1, 1⟩ .nein = .ja ∧
    evidenzenUeberfaellig ⟨1998, 1, 1⟩ = false ∧ evidenzenUeberfaellig ⟨1998, 1, 2⟩ = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/- @nicht-modelliert 10002936/p39f/abs3/satz2: Unberührtheitsklausel für andere Aufbewahrungs- und Löschungspflichten -/

end AustrianLawLean.UbG.Loeschung
