import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Eigentum

/-!
# Vergabe von Wohnungen: Beschränkungsverbot, Objektivität, Vorrang (§ 8 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 8 (`NOR40216869`).

Zitate:
* **§ 8 WGG (Auszug):**
  * § 8 Abs 1: „Eine Bauvereinigung darf, vorbehaltlich der Abs. 4 und 5, die Überlassung von Wohnungen zum Gebrauch und die Übertragung des Eigentums oder die Einräumung des Wohnungseigentums nicht auf bestimmte Personen, eine bestimmte Anzahl von Personen oder einen bestimmten Personenkreis beschränken.“
  * § 8 Abs 2 Satz 1: „Eine zulässige Beschränkung liegt jedoch vor, wenn“
  * § 8 Abs 2 Z 1: „eine Bauvereinigung ihre Tätigkeit auf Angehörige bestimmter Unternehmen (Betriebe) oder eines bestimmten Berufes beschränkt,“
  * § 8 Abs 2 Z 2: „eine Bauvereinigung sich verpflichtet, gegen die Gewährung von angemessenen Finanzierungshilfen Wohnungen zur Benützung durch die in Z. 1 genannten Personen zur Verfügung zu halten,“
  * § 8 Abs 2 Z 3: „eine Bauvereinigung in der Rechtsform der Genossenschaft Wohnungen ausschließlich ihren Mitgliedern überläßt oder“
  * § 8 Abs 2 Z 4: „eine Bauvereinigung eine bestimmte Anzahl von Wohnungen an Personen überläßt, die von einer Gebietskörperschaft namhaft gemacht werden.“
  * § 8 Abs 3 Satz 1: „Bei der, vorbehaltlich wohnbauförderungsrechtlicher Vorschriften der Länder, grundsätzlich unbefristeten Vergabe von Wohnungen hat sich die Bauvereinigung von objektiven Gesichtspunkten, insbesondere dem Wohnungsbedarf, der Haushaltsgröße und den Einkommensverhältnissen der Wohnungswerber, leiten zu lassen.“
  * § 8 Abs 3 Satz 2: „Unbeachtlich dieser Vorgaben können Personen, die als Opfer von Gewalt unter dem Schutz einstweiliger Verfügungen gemäß den §§ 382b oder 382e EO auf Grund des Zweiten Gewaltschutzgesetzes, BGBl. I Nr. 40/2009, stehen, bei der Wohnungsvergabe bevorzugt werden.“
  * § 8 Abs 3 Satz 3: „Die Vergabe darf, vorbehaltlich § 20 Abs. 1 Z 1 lit. c sublit. ee, nicht zur kurzfristigen gewerblichen (gewerbsmäßigen) Nutzung für touristische Beherbergungszwecke erfolgen.“
  * § 8 Abs 5 Z 1: „Ausländer, die die österreichische Staatsbürgerschaft nach dem 6. März 1933 verloren haben, aus politischen, rassischen oder religiösen Gründen aus Österreich auswandern mussten, wieder nach Österreich zurückgekehrt sind und beabsichtigen, sich ständig in Österreich niederzulassen;“
  * § 8 Abs 6 Satz 1: „Die Voraussetzung eines Prüfungszeugnisses des Österreichischen Integrationsfonds (ÖIF) über die erfolgreiche Absolvierung einer Integrationsprüfung gemäß Abs. 4 müssen nicht erfüllt werden, wenn:“
  * § 8 Abs 6 Z 1: „dies einer Person aufgrund eines physisch oder psychisch dauerhaft schlechten Gesundheitszustandes nicht zugemutet werden kann, wobei der Nachweis durch ein amtsärztliches Gutachten zu erfolgen hat, oder“
  * § 8 Abs 6 Z 2: „es sich um Personen handelt, die nach Vollendung des 60. Lebensjahres erstmals ihren Hauptwohnsitz in Österreich begründet haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „WGG §8“ (7 Treffer, alle gelesen): RS0083869, RS0083660, RS0083295, RS0038179, RS0083289, RS0083408 und RS0083413 betreffen das Gesetz von 1940 oder seine Durchführungsverordnung (auch als Übergangsrecht, `WGG.UebergangAltbau`), nicht die Vergabe nach der geltenden Fassung; keiner ist hier modelliert. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne Entscheidung im Gelesenen:**
* Abs 6 Z 2 stellt auf die ‚Vollendung des 60. Lebensjahres‘ ab. Am 60. Geburtstag selbst ist das Ergebnis offen gehalten.
* Abs 3 Satz 3 behält die Ausnahme des § 20 Abs 1 Z 1 lit c sublit ee vor; ob sie vorliegt, ist Eingabe.

## Befunde

* **Die Aufzählung des Abs 2 ist die einzige Ausnahme vom Beschränkungsverbot (`abs2_faelle`):** Andere Beschränkungen sind unzulässig, die Genossenschaftsbindung nur bei einer Genossenschaft.
* **Gewaltschutzopfer dürfen bevorzugt werden, ohne die objektiven Gesichtspunkte (`vergabe_faelle`).**
* **Das Prüfungszeugnis entfällt nur mit amtsärztlichem Gutachten oder nach dem 60. Geburtstag (`abs6_faelle`).** Ob jemand zum vorrangigen Personenkreis gehört, rechnet `WGG.Eigentum.imPersonenkreis` mit dem Ergebnis des Abs 6 als Eingabe.
  Der Vorrang des Abs 4 (‚auszurichten‘) ist nicht an `bevorzugungZulaessig` angeschlossen: Die Funktion rechnet nur die Bevorzugung
  nach Abs 3 Satz 2, und welche Folge der Vorrang für die einzelne Vergabe hat, sagt Abs 4 nicht.

**Annahmen:** (1) ‚Angemessene‘ Finanzierungshilfen und objektive Gesichtspunkte sind Wertungen. (2) Die Vergaberegeln des Landesförderungsrechts sind nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p8/abs5/satz1: Einleitungssatz der Gleichstellung.
* @nicht-modelliert p8/abs5/z2: Verweis auf Staatsverträge; ob eine Person gleichgestellt ist, ist Eingabe (`WGG.Eigentum.Gleichstellung.staatsvertrag`).
* @nicht-modelliert p8/abs5/z3: Begünstigte des EWR-Abkommens; ob eine Person dazu gehört, ist Eingabe (`WGG.Eigentum.Gleichstellung.ewr`).
* Die Unbefristetheit der Vergabe (Abs 3 Satz 1, vorbehaltlich Landesrecht) und der Wohnungsbedarf als solcher; die Befristung rechnet `WGG.Mietrecht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 WGG | `abs2_faelle`, `vergabe_faelle`, `abs6_faelle`, `abs5_rueckkehrer`

namespace AustrianLawLean.WGG.Wohnungsvergabe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Beschränkung, nach der gefragt wird. -/
inductive Beschraenkung where
  /-- Z 1: auf Angehörige bestimmter Unternehmen oder eines Berufes. -/
  | angehoerige
  /-- Z 2: gegen Finanzierungshilfen Wohnungen für die in Z 1 genannten Personen vorhalten. -/
  | gegenFinanzierungshilfen (angemessen : Wertung)
  /-- Z 3: ausschließlich an Mitglieder. -/
  | nurMitglieder (istGenossenschaft : Bool)
  /-- Z 4: an Personen, die eine Gebietskörperschaft namhaft macht (bestimmte Anzahl von Wohnungen). -/
  | gebietskoerperschaft
  /-- Jede andere Beschränkung. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 1 und 2: Ist die Beschränkung zulässig? Nur die Fälle des Abs 2.

    @key p8/abs1 p8/abs2/satz1 p8/abs2/z1 p8/abs2/z2 p8/abs2/z3 p8/abs2/z4 -/
def beschraenkungZulaessig : Beschraenkung → Wertung
  | .angehoerige => .ja
  | .gegenFinanzierungshilfen w => w
  | .nurMitglieder g => Wertung.ofBool g
  | .gebietskoerperschaft => .ja
  | .andere => .nein

/-- Abs 3 Satz 1 und 2: Darf die Person bevorzugt werden? Gewaltschutzopfer unbeachtlich der objektiven Gesichtspunkte,
    sonst nach diesen.

    @key p8/abs3/satz1 p8/abs3/satz2 -/
def bevorzugungZulaessig (schutzNachPar382bOder382eEO : Bool) (objektivBegruendet : Wertung) : Wertung :=
  if schutzNachPar382bOder382eEO then .ja else objektivBegruendet

/-- Abs 3 Satz 3: Darf die Vergabe zur kurzfristigen gewerblichen Beherbergung erfolgen? Nicht, außer die Ausnahme des § 20 Abs 1
    Z 1 lit c sublit ee liegt vor, was dieser Satz nicht selbst erlaubt (offen). Ohne solchen Zweck sagt der Satz nichts.

    @key p8/abs3/satz3 -/
def beherbergungsVergabe (kurzfristigTouristisch : Bool) (ausnahme20 : Wertung) : Wertung :=
  if kurzfristigTouristisch then
    match ausnahme20 with
    | .nein => .nein
    | _ => .offen
  else .offen

/-- Abs 5 Z 1: Rückkehrer mit Niederlassungsabsicht.

    @key p8/abs5/z1 -/
def rueckkehrer (verlustNachMaerz1933 ausgewandertAusGruenden zurueckgekehrt niederlassungsabsicht : Bool) :
    Option WGG.Eigentum.Gleichstellung :=
  if verlustNachMaerz1933 && ausgewandertAusGruenden && zurueckgekehrt && niederlassungsabsicht then some .rueckkehrer else none

/-- Abs 6 Z 2: Wurde der Hauptwohnsitz erstmals nach Vollendung des 60. Lebensjahres begründet? Am 60. Geburtstag selbst offen. -/
def nachVollendung60 (geburt erstesHauptwohnsitz : Datum) : Wertung :=
  let tag := Datum.plusJahre geburt 60
  if Datum.lt tag erstesHauptwohnsitz then .ja
  else if erstesHauptwohnsitz = tag then .offen
  else .nein

/-- Abs 6: Vom Prüfungszeugnis befreit? Z 1: dauerhaft schlechter Gesundheitszustand, amtsärztlich nachgewiesen; Z 2: erstmaliger
    Hauptwohnsitz nach Vollendung des 60. Lebensjahres (`none`: früher nicht festgestellt).

    @key p8/abs6/satz1 p8/abs6/z1 p8/abs6/z2 -/
def zeugnisBefreit6 (gesundheitUnzumutbar : Wertung) (amtsaerztlichesGutachten : Bool) (hauptwohnsitz60 : Wertung) : Wertung :=
  Wertung.oder (Wertung.und gesundheitUnzumutbar (Wertung.ofBool amtsaerztlichesGutachten)) hauptwohnsitz60

/-! ## Sätze -/

/-- Abs 1 und 2. -/
theorem abs2_faelle :
    beschraenkungZulaessig .angehoerige = .ja ∧ beschraenkungZulaessig (.gegenFinanzierungshilfen .ja) = .ja ∧
    beschraenkungZulaessig (.gegenFinanzierungshilfen .offen) = .offen ∧
    beschraenkungZulaessig (.gegenFinanzierungshilfen .nein) = .nein ∧ beschraenkungZulaessig (.nurMitglieder true) = .ja ∧
    beschraenkungZulaessig (.nurMitglieder false) = .nein ∧ beschraenkungZulaessig .gebietskoerperschaft = .ja ∧
    beschraenkungZulaessig .andere = .nein := by decide

/-- Abs 3. -/
theorem vergabe_faelle :
    bevorzugungZulaessig true .nein = .ja ∧ bevorzugungZulaessig false .nein = .nein ∧
    bevorzugungZulaessig false .offen = .offen ∧ beherbergungsVergabe true .nein = .nein ∧
    beherbergungsVergabe true .ja = .offen ∧ beherbergungsVergabe true .offen = .offen ∧
    beherbergungsVergabe false .nein = .offen := by decide

/-- Abs 5 Z 1: Alle vier Voraussetzungen sind nötig. -/
theorem abs5_rueckkehrer :
    rueckkehrer true true true true = some .rueckkehrer ∧ rueckkehrer false true true true = none ∧
    rueckkehrer true false true true = none ∧ rueckkehrer true true false true = none ∧
    rueckkehrer true true true false = none := by decide

/-- Abs 6: Geburtstag 1. Juni 1960, Grenztag 1. Juni 2020. -/
theorem abs6_faelle :
    nachVollendung60 ⟨1960, 6, 1⟩ ⟨2020, 5, 31⟩ = .nein ∧ nachVollendung60 ⟨1960, 6, 1⟩ ⟨2020, 6, 1⟩ = .offen ∧
    nachVollendung60 ⟨1960, 6, 1⟩ ⟨2020, 6, 2⟩ = .ja ∧ zeugnisBefreit6 .ja true .nein = .ja ∧
    zeugnisBefreit6 .ja false .nein = .nein ∧ zeugnisBefreit6 .nein true .nein = .nein ∧ zeugnisBefreit6 .nein false .ja = .ja ∧
    zeugnisBefreit6 .offen true .nein = .offen ∧ zeugnisBefreit6 .nein false .offen = .offen := by decide +kernel

end AustrianLawLean.WGG.Wohnungsvergabe
