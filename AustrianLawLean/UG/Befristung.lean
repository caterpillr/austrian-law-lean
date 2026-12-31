import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Befristete Arbeitsverträge an der Universität (§ 109 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 109 (`NOR40282512`), § 96 (`NOR40232381`).

Zitate:
* **§ 109 UG:**
  * § 109 Abs 1 Satz 1: „Arbeitsverhältnisse können auf unbestimmte oder bestimmte Zeit abgeschlossen werden.“
  * § 109 Abs 1 Satz 2: „Arbeitsverhältnisse auf bestimmte Zeit sind bei sonstiger Rechtsunwirksamkeit des Arbeitsvertrags einmalig bis zu einer Dauer von höchstens sechs Jahren zu befristen, sofern in diesem Bundesgesetz nicht anderes bestimmt ist.“
  * § 109 Abs 2: „Eine zweimalige Verlängerung bzw. ein zweimaliger neuerlicher Abschluss befristeter Arbeitsverhältnisse von Personen, die dem wissenschaftlichen und künstlerischen Universitätspersonal gemäß § 94 Abs. 2 angehören, ist bis zu einer Gesamtdauer von acht Jahren unter Berücksichtigung von Abs. 1 zulässig.“
  * § 109 Abs 3: „Unbeschadet der zulässigen Gesamtdauer gemäß Abs. 1 und 2 finden Arbeitsverhältnisse, die überwiegend zur Durchführung von Drittmittelprojekten oder Forschungsprojekten abgeschlossen werden, bei der Feststellung der höchstzulässigen Anzahl von befristeten Arbeitsverhältnissen keine Berücksichtigung.“
  * § 109 Abs 4: „Wechselt eine Arbeitnehmerin oder ein Arbeitnehmer in eine Verwendung gemäß § 94 Abs. 2 Z 1, ist eine einmalige neuerliche Befristung bis zu einer Dauer von sechs Jahren zulässig.“
  * § 109 Abs 5: „Bei Ersatzkräften ist eine mehrmalige Verlängerung oder ein mehrfacher neuerlicher Abschluss von Arbeitsverhältnissen bis zur Gesamtdauer von sechs Jahren zulässig.“
  * § 109 Abs 6: „Bei ausschließlich in der Lehre verwendetem Personal ist eine mehrmalige Verlängerung oder ein mehrfacher neuerlicher Abschluss von Arbeitsverhältnissen innerhalb von acht Studienjahren zulässig.“
  * § 109 Abs 7 Satz 1: „Arbeitsverhältnisse, die auch den Abschluss eines Doktoratsstudiums zum Inhalt haben, bleiben bis zum Ausmaß von bis zu vier Jahren für die höchstzulässige Gesamtdauer und die höchstzulässige Anzahl der Arbeitsverhältnisse unberücksichtigt.“
  * § 109 Abs 7 Satz 2: „Ebenso unberücksichtigt bleiben Arbeitsverhältnisse als studentische Mitarbeiterin oder als studentischer Mitarbeiter.“
  * § 109 Abs 8: „Unberücksichtigt bleiben Zeiten gemäß § 20 Abs. 3 Z 1 des gemäß § 108 Abs. 3 abgeschlossenen Kollektivvertrages für die ArbeitnehmerInnen der Universitäten (KV) in der am 1. Mai 2021 geltenden Fassung einschließlich Zeiten geringfügiger Beschäftigung neben einer Karenz gemäß § 15e Abs. 1 des Mutterschutzgesetzes 1979 – MSchG, BGBl. Nr. 221/1979, in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2025, oder gemäß § 7b Abs. 1 des Väter-Karenzgesetzes – VKG, BGBl. Nr. 656/1989, in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2025.“
  * § 109 Abs 9: „Bei der Feststellung der höchstzulässigen Gesamtdauer der Arbeitsverhältnisse gemäß Abs. 1, 2, 5 und 6 sind alle Arbeitsverhältnisse zur Universität zu berücksichtigen, unabhängig davon, ob die Arbeitsverhältnisse unmittelbar aufeinanderfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 109 in der Fassung BGBl. I Nr. 93/2021 gilt für Arbeitsverhältnisse, die ab dem 1. Oktober 2021 abgeschlossen werden (§ 143 Abs 83); Abs 8 in der heutigen Fassung seit 29. Dezember 2026 (BGBl. I Nr. 133/2026, § 143 Abs 110). Für ältere Abschlüsse gilt die alte Fassung. Wird ein vor dem 1. Oktober 2021 begründetes Verhältnis ohne Änderung der Verwendung verlängert (§ 143 Abs 84), bleibt für die erste unmittelbar anschließende Verlängerung die alte Fassung; jede weitere fällt nach OLG Graz 6Ra25/26g (nach Pfeil) unter das neue Recht. Die alte Fassung ist nicht gerechnet (`offen`). Zu § 143 Abs 83 Satz 2 und Abs 85 siehe die Annahmen.

## Rechtsprechung

Gelesen am 31. Dezember 2026:

* OGH **RS0127501** (`ECLI:AT:OGH0002:2011:RS0127501`; 9ObA76/11h, 8ObA21/22d): Folge einer unzulässigen Kettenbefristung ist ein Vertrag auf unbestimmte Zeit (Fassung bis 30. September 2021).
* OGH 24. 10. 2022, 8ObA21/22d (`ECLI:AT:OGH0002:2022:008OBA00021.22D.1024.000`): Die alte Regel, nach der Teilzeit länger befristet werden durfte, ist eng auszulegen. RS0134173: »§ 109 Abs 2 UG 2002 ist eng an den konkreten sachlichen Erfordernissen orientiert auszulegen.« Alte Fassung.
* EuGH 3. 10. 2019, C-274/18, Schuch-Ghannadan (CELEX 62018CJ0274, Spruch gelesen): Eine längere Höchstdauer befristeter Verträge für Teilzeit braucht objektive Gründe. Alte Fassung; die heutige unterscheidet nicht nach Teilzeit.
* OGH 24. 3. 2021, 9ObA45/20p: Auch unzulässige Mehrfachbefristungen sind ohne Aufschub geltend zu machen, eine feste Frist gibt es nicht.
* OLG Graz 22. 9. 2026, 6Ra25/26g (`ECLI:AT:OLG0639:2026:0060RA00025.26G.0922.000`), zweite Instanz, im Volltext: Nur eine unmittelbar anschließende Verlängerung ohne Verwendungsänderung bleibt im alten Recht (Punkte 2.4, 2.5, nach Pfeil); § 109 Abs 9 zählt alle Arbeitsverhältnisse zusammen, auch solche als allgemeines Personal; die Sechsjahresgrenze für Ersatzkräfte war eingehalten, das Verhältnis wurde dennoch unbefristet, weil die Person nicht mehr als Ersatzkraft eingesetzt war. Ob alte Verträge für die Zahl zählen, war nur Vorbringen der beklagten Partei und wurde nicht entschieden.
* OGH 18. 3. 2026, 9ObA65/25m: Zurückweisung, allgemeine Grundsätze zur Kettenbefristung (Betriebsübergang), nicht zum UG.
* OGH 24. 4. 2024, 9ObA101/23b: Kündigung eines befristeten Drittmittelvertrags nach dem Kollektivvertrag, nicht zu § 109.
* VwGH 28. 1. 2013, 2010/12/0168 (Rechtssatz): Universitätsprofessorinnen und -professoren können nach dem Übertritt in den Ruhestand befristet bis zu sechs Jahren angestellt werden (§ 98 Abs 1 iVm § 109 Abs 1). Alte Fassung.

VfGH zu `UniversitätsG 2002 §109`: kein Rechtssatz (Norm-Suche, 0 Treffer). Justiz zu `UG 2002 §109`: nur RS0134173.

## Spannungen

### „Rechtsunwirksamkeit des Arbeitsvertrags“ und unbefristetes Arbeitsverhältnis
**Art:** Gerichte

**Wortlaut:** „Arbeitsverhältnisse auf bestimmte Zeit sind bei sonstiger Rechtsunwirksamkeit des Arbeitsvertrags […] zu befristen“.

**Rechtsprechung:** OGH RS0127501 und OLG Graz 6Ra25/26g: Unwirksam ist nur die Befristung, das Arbeitsverhältnis besteht auf unbestimmte Zeit.

**Modell:** `unbefristetDurchsetzbar` folgt der Rechtsprechung und verlangt außerdem das Geltendmachen ohne Aufschub.

### Alte Verträge und die Höchstzahl
**Art:** Wortlaut

**Wortlaut:** § 143 Abs 83 Satz 2 nennt Zeiten vor dem 1. Oktober 2021 nur bei der Feststellung der höchstzulässigen Gesamtdauer nach § 109 Abs 9; zur Anzahl schweigt die Übergangsregel.

**Modell:** Hängt das Ergebnis davon ab, ob Verträge vor dem 1. Oktober 2021 für die Zahl zählen: `offen`.

### Ersatzkraft- und Lehrverträge und die Höchstzahl
**Art:** Wortlaut

**Wortlaut:** Abs 3, 7, 8 und § 96 Abs 2 nehmen Verträge ausdrücklich aus der Zahl, Abs 5 und 6 nicht; sie erlauben aber eine „mehrmalige“ Verlängerung ohne Zahl.

**Modell:** Hängt das Ergebnis davon ab, ob frühere Verträge als Ersatzkraft oder nur in der Lehre zählen: `offen`.

### Doktoratsverträge über vier Jahre
**Art:** Wortlaut

**Wortlaut:** „bleiben bis zum Ausmaß von bis zu vier Jahren für die höchstzulässige Gesamtdauer und die höchstzulässige Anzahl […] unberücksichtigt“ (Abs 7 Satz 1).

**Modell:** Sind mehr als 48 Monate Doktoratsverträge vorhanden und hängt das Ergebnis davon ab, ob dann alle oder nur der Überhang zur Zahl zählen: `offen`.

### Ersatzkraft oder reine Lehre neben Abs 2
**Art:** Wortlaut

**Wortlaut:** Abs 5 und 6 erlauben mehr Verträge; sie verbieten nicht ausdrücklich, was Abs 2 dem wissenschaftlichen Personal erlaubt (drei Verträge, acht Jahre).

**Modell:** Hält der Vertrag Abs 2 ein, überschreitet aber die Grenze nach Abs 5 oder 6: `offen`. Für allgemeines Personal als Ersatzkraft bleibt es bei sechs Jahren (OLG Graz 6Ra25/26g, 2.5).

## Befunde

* **Drittmittel zählen für die Dauer, nicht für die Zahl (`uni_befristung_drittmittel`).**
* **Teilzeit zählt heute gleich:** Die Rechnung kennt kein Beschäftigungsausmaß.
* **Für die Zahl der alten Verträge schweigt die Übergangsregel (`uni_befristung_zahl_offen`).**

## Annahmen

* Dauern in vollen Monaten; angebrochene Monate sind nicht abgebildet.
* „Zwei Verlängerungen“ sind drei befristete Verträge. Die Höchstdauer je Vertrag ist sechs Jahre (Abs 1).
* Vor dem 1. Oktober 2021: Zeiten zählen bei der Gesamtdauer mit (§ 143 Abs 83 Satz 2); für neue reine Lehrverträge bleiben sie außer Betracht, für neue Drittmittelverträge alte Drittmittelzeiten bis vier Jahre (§ 143 Abs 85). Die dort auch genannten vier Jahre Doktoratszeit mit „untrennbarem Zusammenhang“ sind über das Merkmal Doktorat erfasst, nicht eigens.
* Ein neuer Vertrag, der selbst nicht zählt (studentisch, Zeit nach Abs 8, Doktorat innerhalb von 48 Monaten), scheitert nicht an Zahl und Gesamtdauer; über sechs Jahre ist er `offen` (Abs 1 Satz 2).
* Ein Ausbildungsverhältnis nach § 96 Abs 1 läuft „für die Dauer ihrer Ausbildung“ und wird nicht an § 109 gemessen (`offen`).
* Ausschließlich in der Lehre Verwendete sind für den Vergleich mit Abs 2 dem wissenschaftlichen Personal zugerechnet.
* Kollektivvertrag § 20 Abs 3 Z 1 ist nicht im RIS; ob eine Zeit darunter fällt, ist Eingabe.
* Bei reiner Lehre ist die Zahl der Studienjahre Eingabe, über die alle anzurechnenden Arbeitsverhältnisse reichen (Abs 9); „innerhalb von acht Studienjahren“ wird nicht aus Daten gerechnet. Liegen mehr als 96 anzurechnende Monate in höchstens acht Studienjahren, ist das Ergebnis `offen`.

## Nicht modelliert

* Alle Stellen sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 109 UG: Höchstdauer und Zahl befristeter Verträge, Ausnahmen, Folge; OGH RS0127501 | `uni_befristung_wissenschaftlich`, `uni_befristung_allgemein`, `uni_befristung_drittmittel`, `uni_befristung_zahl_offen`, `uni_befristung_lehre`, `uni_befristung_nicht_gezaehlt`, `uni_befristung_stichtag`

set_option autoImplicit false

namespace AustrianLawLean.UG.Befristung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 143 Abs 83: § 109 in der heutigen Fassung gilt für Arbeitsverhältnisse, die ab dem 1. Oktober 2021 abgeschlossen werden. -/
def abschlussAb : Datum := ⟨2021, 10, 1⟩

/-- Ab diesem Tag bleiben nach § 109 Abs 8 auch Zeiten geringfügiger Beschäftigung neben einer Karenz außer Betracht
    (BGBl. I Nr. 133/2026). -/
def karenzZeitenAb : Datum := ⟨2026, 12, 29⟩

/-- Art eines früheren oder neuen Arbeitsverhältnisses zur selben Universität. -/
structure Zeit where
  /-- Dauer in vollen Monaten. -/
  monate : Nat
  /-- § 109 Abs 7 Satz 2: als studentische Mitarbeiterin oder studentischer Mitarbeiter. -/
  studentisch : Bool
  /-- § 109 Abs 7 Satz 1: das Arbeitsverhältnis hat auch den Abschluss eines Doktorats zum Inhalt. -/
  doktorat : Bool
  /-- § 109 Abs 8: Zeit nach § 20 Abs 3 Z 1 des Kollektivvertrags (Stand 1. Mai 2021). -/
  kvZeit : Bool
  /-- § 109 Abs 8: geringfügige Beschäftigung neben einer Karenz nach § 15e Abs 1 MSchG oder § 7b Abs 1 VKG. -/
  geringfuegigNebenKarenz : Bool
  /-- § 96 Abs 2: Ausbildungsverhältnis als Ärztin oder Arzt in Ausbildung. -/
  arztAusbildung : Bool
  /-- § 109 Abs 3: überwiegend zur Durchführung von Drittmittel- oder Forschungsprojekten abgeschlossen. -/
  drittmittel : Bool
  /-- Die Zeit liegt vor dem 1. Oktober 2021. -/
  vorOktober2021 : Bool
  /-- § 109 Abs 5: als Ersatzkraft. -/
  ersatzkraft : Bool
  /-- § 109 Abs 6: ausschließlich in der Lehre. -/
  nurLehre : Bool
  deriving DecidableEq, Repr

/-- Ein gewöhnliches befristetes Arbeitsverhältnis ab Oktober 2021. -/
def zeit (m : Nat) : Zeit := ⟨m, false, false, false, false, false, false, false, false, false⟩

/-- Für wen die neue Befristung gilt. -/
inductive Verwendung where
  /-- Wissenschaftliches oder künstlerisches Universitätspersonal (§ 94 Abs 2), nicht ausschließlich in der Lehre; auch
      Professorinnen und Professoren, die nicht gerade in diese Verwendung wechseln. -/
  | wissenschaftlich
  /-- Jedes andere Personal, etwa das allgemeine Universitätspersonal. -/
  | allgemein
  /-- Ersatzkraft, die tatsächlich eine bestimmte abwesende Person vertritt (§ 109 Abs 5); `wissenschaftlich`: gehört
      sie dem wissenschaftlichen oder künstlerischen Personal an? -/
  | ersatzkraft (wissenschaftlich : Bool)
  /-- Ausschließlich in der Lehre verwendet (§ 109 Abs 6). -/
  | nurLehre
  /-- Wechsel in eine Verwendung als Universitätsprofessorin oder -professor (§ 109 Abs 4, § 94 Abs 2 Z 1);
      `schonGenutzt`: Die einmalige Befristung nach Abs 4 gab es schon. -/
  | wechselZurProfessur (schonGenutzt : Bool)
  deriving DecidableEq, Repr

/-- § 109 Abs 7, 8, § 96 Abs 2: Zeiten, die weder für die Dauer noch für die Zahl zählen. Ausnahme Doktorat: nur bis vier
    Jahre, siehe `zaehlendeMonate`. -/
def nieZaehlend (abschluss : Datum) (z : Zeit) : Bool :=
  z.studentisch || z.kvZeit || z.arztAusbildung || (karenzZeitenAb.le abschluss && z.geringfuegigNebenKarenz)

/-- § 109 Abs 9 mit § 143 Abs 83 und 85: Summe der Monate aller früheren Arbeitsverhältnisse, die für die Höchstdauer
    zählen, ohne Rücksicht auf Unterbrechungen. `neuNurLehre`/`neuDrittmittel`: Art des neuen Vertrags, für die
    Übergangsregel.
    * @key 20002128/p109/abs7/satz1
    * @key 20002128/p109/abs7/satz2
    * @key 20002128/p109/abs8
    * @key 20002128/p109/abs9
    * @key 20002128/p96/abs2 -/
def zaehlendeMonate (abschluss : Datum) (neuNurLehre neuDrittmittel : Bool) (frueher : List Zeit) : Nat :=
  let l := frueher.filter fun z => !nieZaehlend abschluss z
  let l := if neuNurLehre then l.filter (fun z => !z.vorOktober2021) else l
  let summe := fun (p : Zeit → Bool) => ((l.filter p).map (·.monate)).foldl (· + ·) 0
  let alle := summe fun _ => true
  let dok := min 48 (summe fun z => z.doktorat)
  let altDrittmittel := if neuDrittmittel then min 48 (summe fun z => !z.doktorat && z.drittmittel && z.vorOktober2021) else 0
  alle - dok - altDrittmittel

/-- Monate aller Doktoratsverträge, die nicht schon aus anderem Grund außer Betracht bleiben. -/
def doktoratsMonate (abschluss : Datum) (l : List Zeit) : Nat :=
  ((l.filter fun z => !nieZaehlend abschluss z && z.doktorat).map (·.monate)).foldl (· + ·) 0

/-- § 109 Abs 2, 3 und 7: Zahl der früheren befristeten Arbeitsverhältnisse, die für die Höchstzahl zählen: ohne
    Drittmittelverträge und ohne die nie zählenden. Zwei Lesarten: `eng = false` zählt auch Verträge vor Oktober 2021,
    als Ersatzkraft und nur in der Lehre sowie, bei mehr als 48 Doktoratsmonaten, alle Doktoratsverträge; `eng = true`
    zählt davon keine.
    * @key 20002128/p109/abs3 -/
def zaehlendeVertraege (abschluss : Datum) (eng : Bool) (frueher : List Zeit) : Nat :=
  let l := frueher.filter fun z => !nieZaehlend abschluss z && !z.drittmittel
  (l.filter fun z =>
    if z.doktorat then !eng && decide (48 < doktoratsMonate abschluss frueher)
    else !eng || (!z.vorOktober2021 && !z.ersatzkraft && !z.nurLehre)).length

/-- Ist mit `grenze` früheren Verträgen die Höchstzahl erreicht? `offen`, wo das von der Lesart abhängt. -/
def zahlZulaessig (abschluss : Datum) (grenze : Nat) (frueher : List Zeit) : Wertung :=
  if zaehlendeVertraege abschluss false frueher < grenze then .ja
  else if zaehlendeVertraege abschluss true frueher < grenze then .offen
  else .nein

/-- § 109: Die Höchstdauer aller Arbeitsverhältnisse zusammen, in Monaten.
    * @key 20002128/p109/abs2
    * @key 20002128/p109/abs5 -/
def gesamtGrenze : Verwendung → Nat
  | .wissenschaftlich | .wechselZurProfessur _ | .nurLehre => 96
  | .allgemein | .ersatzkraft _ => 72

/-- Ein neuer Vertrag, der selbst weder für die Dauer noch für die Zahl zählt (Abs 7 und 8). -/
def neuUnberuecksichtigt (abschluss : Datum) (neu : Zeit) (frueher : List Zeit) : Bool :=
  nieZaehlend abschluss neu || (neu.doktorat && decide (doktoratsMonate abschluss (frueher ++ [neu]) ≤ 48))

/-- Der neue Doktoratsvertrag liegt nur zum Teil über den vier Jahren. -/
def teilweiseUeberVierJahre (abschluss : Datum) (neu : Zeit) (frueher : List Zeit) : Bool :=
  neu.doktorat && decide (doktoratsMonate abschluss frueher < 48) && decide (48 < doktoratsMonate abschluss (frueher ++ [neu]))

/-- Dauer und Zahl nach der Regel der Verwendung `v` allein, für einen Vertrag, der selbst zählt.
    * @key 20002128/p109/abs1/satz2
    * @key 20002128/p109/abs2
    * @key 20002128/p109/abs5
    * @key 20002128/p109/abs6 -/
def regelPruefung (abschluss : Datum) (v : Verwendung) (neu : Zeit) (frueher : List Zeit) (studienjahre : Nat) : Wertung :=
  let lehre := v == .nurLehre
  let dauer := zaehlendeMonate abschluss lehre neu.drittmittel (frueher ++ [neu])
  let gesamt : Wertung :=
    if lehre then (if 8 < studienjahre then .nein else if dauer ≤ 96 then .ja else .offen)
    else ofBool (decide (dauer ≤ gesamtGrenze v))
  let zahl : Wertung :=
    if neu.drittmittel then .ja else match v with
    | .wissenschaftlich | .wechselZurProfessur _ => zahlZulaessig abschluss 3 frueher
    | .allgemein => zahlZulaessig abschluss 1 frueher
    | .ersatzkraft _ | .nurLehre => .ja
  let zahl := if teilweiseUeberVierJahre abschluss neu frueher && zahl == .nein then .offen else zahl
  if neu.monate ≤ 72 then und gesamt zahl
  -- bei reiner Lehre nennt Abs 6 nur die acht Studienjahre: ein einzelner längerer Vertrag ist offen
  else if lehre && gesamt != .nein then .offen else .nein

/-- § 109: Darf dieser neue befristete Vertrag so abgeschlossen werden (Dauer und Zahl nach § 109)? `neu` ist der neue
    Vertrag, `studienjahre` die Zahl der Studienjahre, über die alle anzurechnenden Arbeitsverhältnisse dann reichen
    (nur für `.nurLehre`), `verlaengerungAlt`: Ist der Vertrag eine Verlängerung ohne Änderung der Verwendung eines vor
    dem 1. Oktober 2021 begründeten Verhältnisses, die wievielte unmittelbar anschließende seit Oktober 2021 (sonst 0)?
    Die sachliche Rechtfertigung nach allgemeinem Arbeitsrecht und Unionsrecht rechnet die Funktion nicht. Verträge vor
    dem 1. Oktober 2021 und die erste solche Verlängerung ergeben `offen`, ebenso ein Ausbildungsverhältnis nach § 96.
    * @key 20002128/p109/abs1/satz1
    * @key 20002128/p109/abs1/satz2
    * @key 20002128/p109/abs4
    * @key 20002128/p109/abs7/satz1
    * @key 20002128/p109/abs9 -/
def befristungImRahmen (abschluss : Datum) (v : Verwendung) (neu : Zeit) (frueher : List Zeit) (studienjahre : Nat)
    (verlaengerungAlt : Nat) : Wertung :=
  if !abschlussAb.le abschluss || verlaengerungAlt == 1 then .offen
  else if neu.arztAusbildung then .offen
  else if neuUnberuecksichtigt abschluss neu frueher then (if neu.monate ≤ 72 then .ja else .offen)
  else
    let e := regelPruefung abschluss v neu frueher studienjahre
    let abs2 := regelPruefung abschluss .wissenschaftlich neu frueher studienjahre
    match v with
    | .wechselZurProfessur schonGenutzt => if !schonGenutzt && decide (neu.monate ≤ 72) then .ja else abs2
    | .ersatzkraft true | .nurLehre => if e == .nein && abs2 != .nein then .offen else e
    | _ => e

/-- § 109 Abs 4: Wer in eine Verwendung als Universitätsprofessorin oder Universitätsprofessor (§ 94 Abs 2 Z 1) wechselt,
    darf einmalig noch bis zu sechs Jahre befristet werden. `schonGenutzt`: Diese Befristung gab es schon.
    * @key 20002128/p109/abs4 -/
def befristungBeiWechselZurProfessur (abschluss : Datum) (wechsel schonGenutzt : Bool) (monate : Nat) : Wertung :=
  if !abschlussAb.le abschluss then .offen
  else if !wechsel then .offen
  else if 72 < monate then .nein
  else if schonGenutzt then .offen
  else .ja

/-- Folge eines Vertrags, der die Grenzen des § 109 nicht einhält: Der Arbeitsvertrag gilt als auf unbestimmte Zeit
    geschlossen (Lesart nach OGH RS0127501 und OLG Graz 6 Ra 25/26g; der Wortlaut nennt „Rechtsunwirksamkeit“).
    `ohneAufschub`: Die Person macht das aufrechte Verhältnis ohne Aufschub geltend (OGH 9 ObA 45/20p; keine feste
    Frist). `ja` nur, wenn die Grenzen verletzt sind und rechtzeitig geltend gemacht wurde. Sind die Grenzen
    eingehalten, bleibt es `offen`: Die sachliche Rechtfertigung, etwa der tatsächliche Einsatz als Ersatzkraft, ist
    nicht gerechnet (OLG Graz 6 Ra 25/26g). -/
def unbefristetDurchsetzbar (imRahmen : Wertung) (ohneAufschub : Wertung) : Wertung :=
  und (if imRahmen == .nein then .ja else .offen) ohneAufschub

/-- **Wissenschaftliches Personal:** ein erster Vertrag bis sechs Jahre, dann noch zwei Verlängerungen, zusammen höchstens
    acht Jahre. -/
theorem uni_befristung_wissenschaftlich :
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 72) [] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 73) [] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 72, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 13) [zeit 72, zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12, zeit 12] 0 0 = .nein := by decide

/-- **Allgemeines Personal:** nur eine Befristung bis sechs Jahre. -/
theorem uni_befristung_allgemein :
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 72) [] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 73) [] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 12 with drittmittel := true } [zeit 60] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 13 with drittmittel := true } [zeit 60] 0 0 = .nein := by decide

/-- **Drittmittel** zählen nicht für die Zahl, aber für die Dauer. -/
theorem uni_befristung_drittmittel :
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 12 with drittmittel := true } [zeit 12, zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [{ zeit 12 with drittmittel := true }, zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 72 with drittmittel := true } [{ zeit 25 with drittmittel := true }] 0 0 = .nein := by decide

/-- **Zahl offen:** Verträge vor Oktober 2021, als Ersatzkraft oder nur in der Lehre; neue Verträge ab Oktober 2021
    zählen jedenfalls. -/
theorem uni_befristung_zahl_offen :
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [{ zeit 12 with vorOktober2021 := true }] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12)
      [{ zeit 12 with vorOktober2021 := true }, { zeit 12 with vorOktober2021 := true }, { zeit 12 with vorOktober2021 := true }] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 6)
      [{ zeit 6 with ersatzkraft := true }, { zeit 6 with nurLehre := true }, { zeit 6 with ersatzkraft := true }] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 6) [{ zeit 6 with ersatzkraft := true }] 0 0 = .offen ∧
    zaehlendeVertraege ⟨2027, 1, 1⟩ false [{ zeit 6 with nurLehre := true }, { zeit 6 with vorOktober2021 := true }, zeit 6] = 3 ∧
    zaehlendeVertraege ⟨2027, 1, 1⟩ true [{ zeit 6 with nurLehre := true }, { zeit 6 with vorOktober2021 := true }, zeit 6] = 1 ∧
    zaehlendeVertraege ⟨2027, 1, 1⟩ false [{ zeit 6 with drittmittel := true }] = 0 := by decide

/-- **Doktorat über vier Jahre:** dann hängt die Zahl an der Lesart. -/
theorem uni_befristung_doktorat_zahl :
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 6) [{ zeit 49 with doktorat := true }] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 6) [{ zeit 48 with doktorat := true }] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 12 with doktorat := true } [{ zeit 40 with doktorat := true }, zeit 6] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 12 with doktorat := true } [{ zeit 48 with doktorat := true }, zeit 6] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 4 with doktorat := true } [zeit 6, { zeit 45 with doktorat := true }] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 3 with doktorat := true } [zeit 6, { zeit 45 with doktorat := true }] 0 0 = .ja ∧
    teilweiseUeberVierJahre ⟨2027, 1, 1⟩ { zeit 1 with doktorat := true } [{ zeit 48 with doktorat := true }] = false ∧
    teilweiseUeberVierJahre ⟨2027, 1, 1⟩ { zeit 1 with doktorat := true } [{ zeit 47 with doktorat := true }] = false ∧
    teilweiseUeberVierJahre ⟨2027, 1, 1⟩ { zeit 2 with doktorat := true } [{ zeit 47 with doktorat := true }] = true := by decide

/-- **Der neue Vertrag zählt selbst nicht:** dann keine Grenze für Zahl und Gesamtdauer; über sechs Jahre offen. Ein
    Ausbildungsverhältnis nach § 96 wird nicht an § 109 gemessen. -/
theorem uni_befristung_neu_unberuecksichtigt :
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 12 with studentisch := true } [zeit 12, zeit 12, zeit 12, zeit 72] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 12 with kvZeit := true } [zeit 72] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 48 with doktorat := true } [zeit 72] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 72 with studentisch := true } [] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein { zeit 73 with studentisch := true } [] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 84 with arztAusbildung := true } [] 0 0 = .offen := by decide

/-- **Ersatzkräfte** dürfen öfter verlängert werden, zusammen höchstens sechs Jahre; beim wissenschaftlichen Personal
    bleibt offen, ob darüber hinaus Abs 2 trägt. -/
theorem uni_befristung_ersatzkraft :
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft false) (zeit 12) [zeit 12, zeit 12, zeit 12, zeit 12, zeit 12] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft false) (zeit 13) [zeit 12, zeit 12, zeit 12, zeit 12, zeit 12] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft true) (zeit 24) [zeit 72] 0 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft true) (zeit 25) [zeit 72] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft false) (zeit 24) [zeit 72] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.ersatzkraft true) (zeit 73) [] 0 0 = .nein := by decide

/-- **Reine Lehre:** mehrmals, innerhalb von acht Studienjahren, alle Arbeitsverhältnisse gerechnet; Zeiten vor Oktober
    2021 zählen beim Neuabschluss nicht. -/
theorem uni_befristung_lehre :
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 12) [zeit 12, zeit 12, zeit 12] 8 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 12) [zeit 12, zeit 12, zeit 12] 9 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 12) [{ zeit 12 with nurLehre := true }] 9 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 12) [zeit 84] 8 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 12) [zeit 85] 8 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 73) [] 1 0 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .nurLehre (zeit 73) [] 9 0 = .nein ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ true false [{ zeit 24 with vorOktober2021 := true }, zeit 12] = 12 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 24 with vorOktober2021 := true }, zeit 12] = 36 := by decide

/-- **Nicht mitgezählt:** Doktoratsverträge bis vier Jahre, studentische Mitarbeit, Zeiten nach § 109 Abs 8 und
    Facharztausbildung. -/
theorem uni_befristung_nicht_gezaehlt :
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 48 with doktorat := true }, { zeit 12 with studentisch := true }] = 0 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 49 with doktorat := true }] = 1 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 12 with kvZeit := true }, { zeit 12 with arztAusbildung := true }] = 0 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 12 with geringfuegigNebenKarenz := true }] = 0 ∧
    zaehlendeMonate ⟨2026, 12, 28⟩ false false [{ zeit 12 with geringfuegigNebenKarenz := true }] = 12 ∧
    zaehlendeMonate ⟨2026, 12, 29⟩ false false [{ zeit 12 with geringfuegigNebenKarenz := true }] = 0 ∧
    zaehlendeVertraege ⟨2027, 1, 1⟩ false [{ zeit 48 with doktorat := true }, { zeit 12 with studentisch := true }] = 0 ∧
    zaehlendeVertraege ⟨2027, 1, 1⟩ false [{ zeit 49 with doktorat := true }] = 1 := by decide

/-- **Alte Drittmittelzeiten** (§ 143 Abs 85) zählen bis vier Jahre nicht, wenn der neue Vertrag wieder ein
    Drittmittelvertrag ist. -/
theorem uni_befristung_alte_drittmittelzeiten :
    zaehlendeMonate ⟨2027, 1, 1⟩ false true [{ zeit 60 with drittmittel := true, vorOktober2021 := true }] = 12 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false false [{ zeit 60 with drittmittel := true, vorOktober2021 := true }] = 60 ∧
    zaehlendeMonate ⟨2027, 1, 1⟩ false true [{ zeit 40 with drittmittel := true, vorOktober2021 := true }, zeit 10] = 10 := by decide

/-- **Stichtag und Verlängerung:** vor dem 1. Oktober 2021 und bei der ersten Verlängerung eines alten Verhältnisses
    ohne Änderung der Verwendung offen; die zweite misst das neue Recht. -/
theorem uni_befristung_stichtag :
    befristungImRahmen ⟨2021, 9, 30⟩ .allgemein (zeit 12) [] 0 0 = .offen ∧
    befristungImRahmen ⟨2021, 10, 1⟩ .allgemein (zeit 12) [] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [] 0 1 = .offen ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [] 0 2 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .allgemein (zeit 12) [zeit 72] 0 2 = .nein := by decide

/-- **Wechsel zur Professur:** einmal noch bis sechs Jahre; ohne diese Erlaubnis gelten Abs 1 und 2. -/
theorem uni_befristung_wechsel_professur :
    befristungImRahmen ⟨2027, 1, 1⟩ (.wechselZurProfessur false) (zeit 72) [zeit 72, zeit 24] 0 0 = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.wechselZurProfessur false) (zeit 73) [] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.wechselZurProfessur true) (zeit 12) [zeit 72, zeit 24] 0 0 = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ (.wechselZurProfessur true) (zeit 12) [zeit 12] 0 0 = .ja ∧
    befristungBeiWechselZurProfessur ⟨2027, 1, 1⟩ true false 72 = .ja ∧
    befristungBeiWechselZurProfessur ⟨2027, 1, 1⟩ true false 73 = .nein ∧
    befristungBeiWechselZurProfessur ⟨2027, 1, 1⟩ true true 12 = .offen ∧
    befristungBeiWechselZurProfessur ⟨2027, 1, 1⟩ false false 12 = .offen ∧
    befristungBeiWechselZurProfessur ⟨2021, 9, 30⟩ true false 12 = .offen ∧
    befristungBeiWechselZurProfessur ⟨2022, 1, 1⟩ true false 12 = .ja := by decide

/-- **Zu lange befristet:** durchsetzbar ist das unbefristete Verhältnis nur, wenn man es ohne Aufschub geltend macht;
    sind Dauer und Zahl eingehalten, bleibt die sachliche Rechtfertigung offen. -/
theorem uni_befristung_folge :
    unbefristetDurchsetzbar .nein .ja = .ja ∧ unbefristetDurchsetzbar .nein .nein = .nein ∧
    unbefristetDurchsetzbar .ja .ja = .offen ∧ unbefristetDurchsetzbar .ja .nein = .nein ∧
    unbefristetDurchsetzbar .offen .ja = .offen ∧ unbefristetDurchsetzbar .nein .offen = .offen := by decide

end AustrianLawLean.UG.Befristung
