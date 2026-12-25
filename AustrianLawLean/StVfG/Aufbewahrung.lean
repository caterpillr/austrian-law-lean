import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Sterbeverfügung: Aufbewahrung, Vernichtung und Auskunft (§§ 9 Abs 1 und 10 Abs 3 bis 5 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 25. Dezember 2026, CC BY 4.0.
§ 9 (`NOR40279542`), § 10 (`NOR40279543`), § 14 (`NOR40279544`). Zum Vergleich § 10 in der Stammfassung (historisch,
`NOR40240928`, bis 31. Mai 2026) und in der Fassung nach der Aufhebung durch den VfGH (historisch, `NOR40267600`, 1. Juni bis
29. Juli 2026).

Zitate:
* **§ 9 Abs 1:** „Die dokumentierende Person hat das Original der Sterbeverfügung der sterbewilligen Person auszuhändigen. Die
  für die Aufbewahrung verantwortliche Person (§ 3 Z 7) hat eine Abschrift der Sterbeverfügung für die in § 10 Abs. 3 und 4
  geregelte Dauer aufzubewahren und den Sicherheitsbehörden oder den Strafverfolgungsbehörden, die wegen eines Delikts gegen Leib
  und Leben zum Nachteil der sterbewilligen Person ermitteln, Auskunft über die Sterbeverfügung zu geben.“
* **§ 10 Abs 3:** „Die für die Aufbewahrung verantwortliche Person hat die Abschrift der Sterbeverfügung (§ 9 Abs. 1) zehn Jahre
  nach ihrer Errichtung zu vernichten, wenn die sterbewillige Person keine längere Aufbewahrung verfügt. Die Frist beginnt mit
  jeder Erneuerung einer Sterbeverfügung neu zu laufen.“
* **§ 10 Abs 4:** „Auf Wunsch der sterbewilligen Person hat die für die Aufbewahrung verantwortliche Person die Abschrift der
  Sterbeverfügung (§ 9 Abs. 1) bei Widerruf oder nach Ablauf der Jahresfrist (Abs. 2) nur dann zu vernichten, wenn 1. noch kein
  Präparat (§ 11) bezogen wurde oder das bezogene Präparat nachweislich zurückgegeben wurde, was die für die Aufbewahrung
  verantwortliche Person durch Einsichtnahme in das Sterbeverfügungsregister zu überprüfen hat, und 2. auch das Original der
  Sterbeverfügung nachweislich vernichtet wurde oder dessen Wirksamkeit abgelaufen ist.“
* **§ 10 Abs 5:** „Die für die Aufbewahrung verantwortliche Person hat die Vernichtung der Abschrift der Sterbeverfügung an den
  Verantwortlichen für das Register nach § 9 Abs. 2 unter Angabe des Datums eines allfälligen Widerrufs zu melden, welcher die
  darauf bezogenen Daten zu löschen hat.“
* **§ 10 Abs 3 Stammfassung (historisch, `NOR40240928`):** „Die für die Aufbewahrung verantwortliche Person hat die Abschrift der
  Sterbeverfügung (§ 9 Abs. 1) zu vernichten: 1. fünf Jahre nach Ablauf der Jahresfrist (Abs. 2), wenn kein Präparat (§ 11)
  bezogen wurde; dies hat die für die Aufbewahrung verantwortliche Person durch Einsichtnahme in das Sterbeverfügungsregister zu
  überprüfen; 2. ansonsten 10 Jahre nach ihrer Errichtung.“
* **§ 10 Abs 3 Z 1 nach der Aufhebung (historisch, `NOR40267600`):** „wenn kein Präparat (§ 11) bezogen wurde; dies hat die für
  die Aufbewahrung verantwortliche Person durch Einsichtnahme in das Sterbeverfügungsregister zu überprüfen;“

## Geltungsbeginn

Nach § 14 Abs 2 gilt § 10 Abs 2 und 3 in der Fassung der Novelle 2026 (BGBl. I Nr. 69/2026, laut RIS ab 30. Juli 2026) auch für
vorher errichtete Sterbeverfügungen. Die Funktion `pflicht` wählt die Fassung nach dem Tag `heute`, an dem gefragt wird; vor dem
1. Jänner 2022 gab es keine Sterbeverfügung. Zwischen dem 1. Juni und dem 29. Juli 2026 stand die Frist von fünf Jahren nach
der Jahresfrist nicht mehr im Text.

## Befunde

* **Zehn Jahre, neu mit jeder Erneuerung (`erneuerung_verlaengert`):** Nach der geltenden Fassung ist die Abschrift erst zehn
  Jahre nach der letzten Errichtung oder Erneuerung zu vernichten, oder später, wenn die Person es verfügt hat. Die Stammfassung
  sah für eine ungenutzte Verfügung sechs Jahre ab Errichtung vor; diese Frist konnte vor dem 1. Juni 2026 bei keiner Verfügung
  ablaufen, weil es Verfügungen erst seit dem 1. Jänner 2022 gibt (`stamm_und_zwischenzeit`, an einem Beispiel).
* **Widerruf allein genügt nicht für den Wunsch nach Vernichtung (`widerruf_offen_ohne_original`):** Ist eine Verfügung
  widerrufen, ihr Jahr aber noch nicht abgelaufen, Z 1 erfüllt und das Original nicht nachweislich vernichtet, ist offen, ob die Abschrift auf
  Wunsch zu vernichten ist: Z 2 nennt neben der Vernichtung des Originals nur den Fall, dass „dessen Wirksamkeit abgelaufen ist“.

**Annahmen (Lesarten):** (1) ‚Zehn Jahre nach ihrer Errichtung zu vernichten‘: die Pflicht besteht ab dem Tag nach dem zehnten
Jahrestag; am Jahrestag selbst ist sie offen. (2) Stammfassung Z 1: ‚fünf Jahre nach Ablauf der Jahresfrist‘ ist der sechste
Jahrestag der Errichtung (die Jahresfrist endet mit Ablauf des ersten). (3) Fassung nach der Aufhebung Z 1: Der Text nennt keinen
Zeitpunkt, zu dem die ungenutzte Verfügung zu vernichten ist; `offen`. (4) Ein Widerruf ist kein ‚Ablauf der Wirksamkeit‘ im
Sinne von Abs 4 Z 2; ob er darunter fällt, ist die offene Lesart (`Loeschwunsch`). Ob die Wirksamkeit abgelaufen ist, rechnet
das Modell mit `Wirksamkeit.wirksamAm` ohne den Widerruf. (5) Sind die Voraussetzungen von Abs 4 Z 1 und 2 erfüllt, ist auf
Wunsch zu vernichten (der Text sagt „hat … zu vernichten“).

## Rechtsprechung

Abfragen (RIS, 25. 12. 2026) Norm ‚StVfG‘ beim VfGH und bei der Justiz: kein Treffer in den Rechtssätzen. Die Aufhebung in § 10
Abs 2 und 3 ist VfGH G 229/2023 ua (`ECLI:AT:VFGH:2024:G229.2023`, siehe `StVfG.Wirksamkeit`).

## Nicht modelliert

* Die Aushändigung des Originals an die sterbewillige Person (§ 9 Abs 1 Satz 1): eine Pflicht ohne Frist oder Ausnahme.
* Form und Ort der Aufbewahrung, die Verschwiegenheit, das Löschen der Registerdaten selbst (§ 10 Abs 5 letzter Halbsatz).
* Die Verarbeitung der Registerdaten durch den Bundesminister (§ 9 Abs 2); sie regelt das Register, nicht die Rechte der
  Beteiligten an der Abschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 Abs 1, 10 Abs 3 bis 5 StVfG (Aufbewahrung, Vernichtung, Auskunft) | `erneuerung_verlaengert`, `widerruf_offen_ohne_original`

namespace AustrianLawLean.StVfG.Aufbewahrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StVfG.Wirksamkeit

/-- Die Fassungen von § 10 Abs 3, die für die Frage nach der Vernichtung maßgeblich sind. -/
inductive Fassung where
  /-- 1. Jänner 2022 bis 31. Mai 2026 (`NOR40240928`). -/
  | stamm
  /-- 1. Juni bis 29. Juli 2026, nach der Aufhebung durch den VfGH (`NOR40267600`). -/
  | nachAufhebung
  /-- Ab 30. Juli 2026 (`NOR40279543`). -/
  | novelle
  deriving DecidableEq, Repr

/-- Die am Tag `heute` geltende Fassung. -/
def fassungHeute (heute : Datum) : Fassung :=
  if Datum.lt heute ⟨2026, 6, 1⟩ then .stamm
  else if Datum.lt heute StVfG.Errichtung.inkrafttretenNovelle then .nachAufhebung
  else .novelle

/-- Eine Abschrift, soweit es auf die Vernichtung ankommt. -/
structure Abschrift where
  /-- Tag der Errichtung. -/
  errichtung : Datum
  /-- § 10 Abs 3 Satz 2: Tag der letzten Erneuerung, falls es eine gibt. -/
  letzteErneuerung : Option Datum
  /-- § 10 Abs 3 Stammfassung und Abs 4 Z 1: Es wurde ein Präparat bezogen. -/
  praeparatBezogen : Bool
  /-- § 10 Abs 3 Satz 1: bis wann die sterbewillige Person eine längere Aufbewahrung verfügt hat. -/
  laengereAufbewahrung : Option Datum
  deriving DecidableEq, Repr

/-- Ergebnis der Frage, ob die Abschrift am Tag `heute` nach Abs 3 zu vernichten ist. -/
inductive Pflicht where
  /-- Vor dem 1. Jänner 2022 oder `heute` vor der Errichtung. -/
  | nichtAnwendbar
  /-- Die Frist läuft noch. -/
  | nochNicht
  /-- Am Tag des Fristendes oder ohne Zeitpunkt im Text. -/
  | offen
  /-- Die Abschrift ist zu vernichten. -/
  | zuVernichten
  deriving DecidableEq, Repr

/-- Vergleich eines Fristendes `ende` mit `heute` (Annahme 1). -/
def abEnde (ende heute : Datum) : Pflicht :=
  if Datum.lt heute ende then .nochNicht else if Datum.lt ende heute then .zuVernichten else .offen

/-- Der Tag, ab dessen Jahrestag die zehn Jahre der geltenden Fassung laufen: die letzte Erneuerung, sonst die Errichtung. -/
def fristbeginn (a : Abschrift) : Datum :=
  match a.letzteErneuerung with
  | some e => if Datum.lt a.errichtung e then e else a.errichtung
  | none => a.errichtung

/-- § 10 Abs 3 Satz 1 und 2 der geltenden Fassung: zehn Jahre ab der letzten Errichtung oder Erneuerung, bei verfügter längerer
    Aufbewahrung bis zu deren Ende. -/
def ende (a : Abschrift) : Datum :=
  let zehn := Datum.plusJahre (fristbeginn a) 10
  match a.laengereAufbewahrung with
  | some d => if Datum.lt zehn d then d else zehn
  | none => zehn

/-- § 10 Abs 3 in der am Tag `heute` geltenden Fassung. -/
def pflicht (a : Abschrift) (heute : Datum) : Pflicht :=
  if Datum.lt a.errichtung StVfG.Errichtung.inkrafttretenGesetz || Datum.lt heute a.errichtung then .nichtAnwendbar
  else
    match fassungHeute heute with
    | .stamm =>
      if a.praeparatBezogen then abEnde (Datum.plusJahre a.errichtung 10) heute
      else abEnde (Datum.plusJahre a.errichtung 6) heute
    | .nachAufhebung =>
      if a.praeparatBezogen then abEnde (Datum.plusJahre a.errichtung 10) heute else .offen
    | .novelle => abEnde (ende a) heute

/-- Ein Muster: errichtet am 5. Oktober 2026, ohne Erneuerung, ohne Präparat, ohne längere Verfügung. -/
def muster : Abschrift :=
  { errichtung := ⟨2026, 10, 5⟩, letzteErneuerung := none, praeparatBezogen := false, laengereAufbewahrung := none }

/-- § 10 Abs 3 Satz 2: Eine Erneuerung beginnt die zehn Jahre neu; eine verfügte längere Aufbewahrung geht vor. -/
theorem erneuerung_verlaengert :
    pflicht muster ⟨2036, 10, 4⟩ = .nochNicht ∧
    pflicht muster ⟨2036, 10, 5⟩ = .offen ∧
    pflicht muster ⟨2036, 10, 6⟩ = .zuVernichten ∧
    pflicht { muster with letzteErneuerung := some ⟨2027, 3, 1⟩ } ⟨2036, 10, 6⟩ = .nochNicht ∧
    pflicht { muster with letzteErneuerung := some ⟨2027, 3, 1⟩ } ⟨2037, 3, 2⟩ = .zuVernichten ∧
    pflicht { muster with laengereAufbewahrung := some ⟨2046, 1, 1⟩ } ⟨2040, 1, 1⟩ = .nochNicht ∧
    pflicht { muster with laengereAufbewahrung := some ⟨2030, 1, 1⟩ } ⟨2036, 10, 6⟩ = .zuVernichten := by
  decide +kernel

/-- Stammfassung und Zwischenzeit an einer Verfügung vom 1. März 2022: bis 31. Mai 2026 läuft die Frist noch, danach nennt der
    Text für die ungenutzte Verfügung keinen Zeitpunkt, und ab der Novelle laufen zehn Jahre. -/
theorem stamm_und_zwischenzeit :
    pflicht { muster with errichtung := ⟨2022, 3, 1⟩ } ⟨2026, 5, 31⟩ = .nochNicht ∧
    pflicht { muster with errichtung := ⟨2022, 3, 1⟩ } ⟨2026, 6, 1⟩ = .offen ∧
    pflicht { muster with errichtung := ⟨2022, 3, 1⟩, praeparatBezogen := true } ⟨2026, 6, 1⟩ = .nochNicht ∧
    pflicht { muster with errichtung := ⟨2022, 3, 1⟩ } ⟨2026, 7, 30⟩ = .nochNicht ∧
    pflicht muster ⟨2026, 10, 4⟩ = .nichtAnwendbar ∧
    pflicht { muster with errichtung := ⟨2021, 12, 31⟩ } ⟨2030, 1, 1⟩ = .nichtAnwendbar := by
  decide +kernel

/-! ## § 10 Abs 4 und 5: Vernichtung auf Wunsch -/

/-- Ergebnis eines Wunsches nach Vernichtung der Abschrift. -/
inductive Loeschwunsch where
  /-- § 14 Abs 1: Die Verfügung liegt vor dem 1. Jänner 2022. -/
  | nichtAnwendbar
  /-- § 10 Abs 4: kein Wunsch der sterbewilligen Person; die Frist des Abs 3 bleibt. -/
  | keinWunsch
  /-- Weder Widerruf noch Ablauf der Jahresfrist: Abs 4 greift nicht. -/
  | nochKeinAnlass
  /-- § 10 Abs 4 Z 1: Präparat bezogen und nicht nachweislich zurückgegeben, oder Z 2: Original nicht vernichtet und noch
      wirksam. -/
  | nichtZuVernichten
  /-- Offen: Wirksamkeit nicht entschieden, oder nur Widerruf ohne vernichtetes Original (Annahme 4). -/
  | offen
  /-- Auf Wunsch zu vernichten und an das Register zu melden. -/
  | zuVernichtenUndZuMelden (widerrufsDatum : Option Datum)
  deriving DecidableEq, Repr

/-- § 10 Abs 4 mit Abs 5: Die Abschrift auf Wunsch am Tag `heute`. -/
def aufWunsch (wunsch : Bool) (v : Sterbeverfuegung) (heute : Datum)
    (praeparatBezogen zurueckgegebenNachgewiesen originalVernichtetNachgewiesen : Bool) : Loeschwunsch :=
  let wirksamOhneWiderruf := wirksamAm { v with widerruf := none } heute
  let widerrufErklaert := v.widerruf.any fun w => Datum.le w heute
  -- Ein durch eine spätere tragende Erneuerung überholter Widerruf ist kein Anlass mehr.
  let widerrufen := widerrufErklaert && wirksamAm v heute = .nein
  if Datum.lt v.errichtung StVfG.Errichtung.inkrafttretenGesetz then .nichtAnwendbar
  else if !wunsch then .keinWunsch
  else if Datum.lt heute v.errichtung then .nochKeinAnlass
  else if !widerrufen && wirksamOhneWiderruf = .ja then
    if widerrufErklaert && wirksamAm v heute = .offen then .offen else .nochKeinAnlass
  else if praeparatBezogen && !zurueckgegebenNachgewiesen then .nichtZuVernichten
  else if originalVernichtetNachgewiesen || wirksamOhneWiderruf = .nein then
    if !widerrufen && wirksamOhneWiderruf = .offen then .offen
    else .zuVernichtenUndZuMelden (if widerrufen then v.widerruf else none)
  else if widerrufen then .offen
  else if wirksamOhneWiderruf = .offen then .offen
  else .nichtZuVernichten

/-- Die Verfügung vom 5. Oktober 2026. -/
def beispielVerfuegung : Sterbeverfuegung := ⟨⟨2026, 10, 5⟩, [], none⟩

/-- § 10 Abs 4: Widerruf innerhalb des Jahres ohne vernichtetes Original lässt die Vernichtung offen; mit vernichtetem Original
    oder nach Ablauf des Jahres ist sie auf Wunsch geboten. -/
theorem widerruf_offen_ohne_original :
    let w : Sterbeverfuegung := { beispielVerfuegung with widerruf := some ⟨2027, 1, 7⟩ }
    aufWunsch true w ⟨2027, 1, 8⟩ false false false = .offen ∧
    aufWunsch true w ⟨2027, 1, 8⟩ false false true = .zuVernichtenUndZuMelden (some ⟨2027, 1, 7⟩) ∧
    aufWunsch true w ⟨2027, 10, 6⟩ false false false = .zuVernichtenUndZuMelden (some ⟨2027, 1, 7⟩) ∧
    aufWunsch false w ⟨2027, 1, 8⟩ false false true = .keinWunsch ∧
    aufWunsch true w ⟨2027, 1, 8⟩ true false true = .nichtZuVernichten ∧
    aufWunsch true w ⟨2027, 1, 8⟩ true true true = .zuVernichtenUndZuMelden (some ⟨2027, 1, 7⟩) := by
  decide +kernel

/-- Ohne Widerruf: erst nach dem letzten Tag der Wirksamkeit gibt es einen Anlass; dann ist die Abschrift ohne Nachweis über
    das Original zu vernichten. -/
theorem ablauf_grenze :
    aufWunsch true beispielVerfuegung ⟨2027, 10, 5⟩ false false false = .nochKeinAnlass ∧
    aufWunsch true beispielVerfuegung ⟨2027, 10, 6⟩ false false false = .zuVernichtenUndZuMelden none ∧
    aufWunsch true beispielVerfuegung ⟨2026, 10, 4⟩ false false true = .nochKeinAnlass ∧
    aufWunsch true ⟨⟨2021, 12, 31⟩, [], none⟩ ⟨2027, 1, 1⟩ false false true = .nichtAnwendbar := by
  decide +kernel

/-- Ein Widerruf, dem eine tragende Erneuerung folgt, gibt keinen Anlass: Die Verfügung wirkt wieder. -/
theorem ueberholter_widerruf :
    aufWunsch true ⟨⟨2026, 10, 5⟩, [⟨⟨2027, 2, 1⟩, ⟨2027, 1, 20⟩, false⟩], some ⟨2027, 1, 7⟩⟩ ⟨2027, 3, 1⟩ false false true
      = .nochKeinAnlass := by
  decide +kernel

/-! ## § 9 Abs 1: Original und Auskunft -/

/-- § 9 Abs 1: Wer fragt nach der Sterbeverfügung? -/
inductive Behoerde where
  | sicherheitsbehoerde
  | strafverfolgungsbehoerde
  | sonstige
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 2: Ist der Behörde Auskunft zu geben? `some true` nur für Sicherheits- oder Strafverfolgungsbehörden, die wegen
    eines Delikts gegen Leib und Leben zum Nachteil der sterbewilligen Person ermitteln; sonst ordnet der Satz nichts an (`none`,
    kein Verbot). -/
def auskunftPflicht (wer : Behoerde) (ermitteltWegenLeibUndLeben zumNachteilDerPerson : Bool) : Option Bool :=
  if wer ≠ .sonstige && ermitteltWegenLeibUndLeben && zumNachteilDerPerson then some true else none

/-- Beide Behördenarten, und jede Voraussetzung einzeln. -/
theorem auskunft_grenzen :
    auskunftPflicht .sicherheitsbehoerde true true = some true ∧
    auskunftPflicht .strafverfolgungsbehoerde true true = some true ∧
    auskunftPflicht .sonstige true true = none ∧
    auskunftPflicht .sicherheitsbehoerde false true = none ∧
    auskunftPflicht .strafverfolgungsbehoerde true false = none := by decide

end AustrianLawLean.StVfG.Aufbewahrung
