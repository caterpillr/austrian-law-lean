import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Straßengesetz 1999: Privatstraße mit Öffentlichkeitscharakter, Landesstraßenplanungsgebiet, Duldungspflichten (§§ 6, 7, 14)

Keine Rechtsauskunft. Siehe README.

Bundesstraßen sind nach § 1 vom Gesetz ausgenommen; das Modell sagt für sie nichts.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791, Abruf des Gesamttextes am 26. Dezember 2026. Dokumentnummern:
§ 6 `LNO40014565` (seit 9. 6. 2015), § 7 `LNO40082843` (seit 1. 1. 2026; Vorfassung `LNO40007532`, Abs 1 gleichlautend), § 14
`LNO40007544` (seit 1. 1. 2015). § 26 Abs 3 (`LNO40007556`, Übergang): „Privatstraßen mit Merkmalen der Öffentlichkeit nach § 2 NÖ
Landesstraßengesetz, LGBl. 8500–3, gelten als Privatstraßen mit Öffentlichkeitscharakter nach § 7 dieses Gesetzes.“ Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Niederösterreich.

Zitate:
* **§ 6 Abs 4 Sätze 1 bis 3:** „Im Landesstraßenplanungsgebiet dürfen Neu- oder Zubauten von Gebäuden nicht vorgenommen und Anlagen jeder Art weder errichtet noch geändert werden“; „Das Land hat Ausnahmen zuzustimmen, wenn diese den geplanten Straßenbau weder erheblich erschweren noch wesentlich verteuern oder wenn sie zum Schutz des Lebens und der Gesundheit von Personen notwendig sind.“; „Wird die Zustimmung nicht binnen sechs Wochen nach Einlangen des Ersuchens erteilt, entscheidet auf Antrag die Behörde über die Ausnahmebewilligung.“
* **§ 6 Abs 6:** „Die Verordnung nach Abs. 1 tritt mit dem Eintritt der Rechtskraft der Bewilligung nach § 12, jedoch spätestens fünf Jahre nach ihrer Erlassung, außer Kraft“
* **§ 7 Abs 1:** „Eine Privatstraße gilt als Gemeindestraße“, wenn sie „mindestens dreißig Jahre lang“, „unabhängig von der ausdrücklichen Zustimmung des Eigentümers“, „von einem nicht bestimmbaren Personenkreis benützt wurde“ und „für diese Straße ein Verkehrsbedürfnis besteht.“
* **§ 14 Abs 2 Z 1:** Der Grundeigentümer hat zu dulden, dass „sein Grundstück während Straßenbauarbeiten, winterdienstlicher Maßnahmen und Erhaltungsmaßnahmen vorübergehend in Anspruch genommen wird“, „soferne“ es „nicht bewirtschaftet, sonst genützt oder verbaut ist“ und dies „wegen der geringen Straßengrundbreite“ erforderlich ist.
* **§ 14 Abs 4 Satz 2:** „Einen nicht behebbaren Schaden hat der Straßenerhalter zu vergüten“.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (VwGH, LVwG und Justiz; Norm „LStG NÖ 1999 §6“, „§7“, „§14“; Justiz ohne Treffer).
* **§ 7:** VwGH 31. 3. 2005, 2004/05/0164, ECLI:AT:VWGH:2005:2004050164.X04: »Die im § 7 Abs. 1 NÖ Straßengesetz 1999 normierte 30-Jahresfrist ist gegenwartsbezogen«; nach demselben Rechtssatz führen Widersetzungshandlungen zur Unterbrechung der erforderlichen Frist. Das Modell zählt deshalb nur die Zeit seit der letzten Widersetzung und verlangt die Benützung am Stichtag. VwGH 30. 4. 2025, Ra 2023/06/0183 und 12. 11. 2012, 2011/06/0145 betreffen Rechte Dritter im Feststellungsverfahren (nicht modelliert).
* **§ 6:** zwei Rechtssätze (VwGH 16. 9. 2009, 2007/05/0013) zur Widmungsverordnung nach der Vorfassung, keiner zum Planungsgebiet.
* **§ 7, weitere:** VwGH 14. 10. 2003, 2003/05/0037, ECLI:AT:VWGH:2003:2003050037.X01: Gemeingebrauch kann auch durch »eine langjährige Übung« begründet werden (zu §§ 6, 7 und 20 Abs 2).
* **§ 7, LVwG Niederösterreich** (abgefragt am 26. 12. 2026, Norm ‚LStG NÖ 1999 §7‘, die 14 Rechtssätze gelesen; die Entscheidungstexte nicht):
  * LVwG 26. 9. 2025, ECLI:AT:LVWGNI:2025:LVwG.AV.335.001.2025: »Es müssen deshalb für jede Art des Verkehrs kumulativ die Voraussetzungen des § 7 Abs 1 NÖ StrG erfüllt sein.« Die Eingabe `Benuetzung` gilt daher für eine Art des Verkehrs.
  * LVwG 4. 5. 2023, ECLI:AT:LVWGNI:2023:LVwG.AV.1289.001.2023: »bedarf es hinsichtlich des praktizierten Gemeingebrauchs einer Nutzung durch einen nicht bestimmbaren Personenkreis«.
  * LVwG 9. 2. 2024, ECLI:AT:LVWGNI:2024:LVwG.AV.2496.001.2023: Ein dienstbarkeitsgesichertes Fahrtrecht der Anrainer ändert nichts am Verkehrsbedürfnis: »ändert nichts daran, dass eine Straße der Befriedigung eines Verkehrsbedürfnisses im Sinne des § 7 Abs 1 NÖ StraßenG dient«.
* **§ 14:** VwGH 31. 3. 2008, 2006/05/0275 (Oberflächenwässer als Duldungspflicht des Nachbarn), 12. 10. 2004, 2004/05/0152 (Vorarbeiten nach Abs 1 schon vor dem Bewilligungsverfahren).

## Geltungsbeginn

Vor dem 9. 6. 2015 (§ 6) und vor dem 1. 1. 2015 (§ 7) sagen `inKraft`, `darfGebautWerden`, `behoerdeAnrufbar` und
`istGemeindestrasse` `none`. Die Funktionen zu § 14 und `pruefe` haben kein Datum und beschreiben die Fassung seit 1. 1. 2015.

## Lesarten

* **30 Jahre (§ 7):** Ob der erste Tag der Benützung mitzählt, sagt das Gesetz nicht: Der Tag vor dem 30. Jahrestag ist `offen`, ab dem Jahrestag `ja`.
  Die Frist beginnt nach einer Widersetzung am folgenden Tag neu; nach vollendeten 30 Jahren ist die Wirkung einer Widersetzung `offen`.
  Eine Widersetzung am Vortag des 30. Jahrestags setzt die Frist ebenfalls neu und ergibt `nein`, obwohl dieser Tag ohne Widersetzung `offen`
  wäre (**Lesart**; Gegenlesart: auch dann `offen`).
* **Unterbrechung der Benützung:** Eine Lücke in der Benützung ohne Widersetzung kennt die Eingabe nicht. Wer meint, sie unterbreche die
  Frist, setzt als `seit` den Beginn nach der Lücke (**Lesart**; das Gesetz sagt „lang … benützt“).
* **Altes Öffentlichkeitsmerkmal (§ 26 Abs 3):** Das Modell verlangt dafür weder das Verkehrsbedürfnis neu noch zählt es Widersetzungen.
* **Fünf Jahre (§ 6 Abs 6):** Die Verordnung gilt noch am fünften Jahrestag der Erlassung (§ 903 ABGB); ab dem Tag danach nicht mehr.
  Gegenlesart: Außerkrafttreten schon am Jahrestag. Am Tag der Rechtskraft der Bewilligung gilt sie nicht mehr.
* **Sechs Wochen (§ 6 Abs 4):** Erst nach Ablauf kann die Behörde angerufen werden; fällt das Ende auf einen freien Tag, ist der
  Zeitraum bis zum verschobenen Ende (Regel des Aufrufers) `offen`. Schweigen gilt **nicht** als Zustimmung (anders als § 13b Abs 2).

## Nicht modelliert

* § 6 Abs 2, 3 und 5 (Auflage, Kundmachung, Beseitigung auf Antrag), § 6 Abs 4 Satz 4 (Parteistellung des Landes) und die Entscheidung der Behörde.
* Was ein altes Öffentlichkeitsmerkmal nach § 2 des früheren Gesetzes verlangt (Eingabe `altesMerkmal`).
* § 7 Abs 2 bis 4 (Feststellungsverfahren, Bescheidinhalt), Kostentragung der Gemeinde (Abs 1 Satz 2).
* § 14 Abs 3 (Entscheidung im Streitfall), Höhe der Entschädigung (Abs 4 Satz 3 und 4, mit § 11 Abs 4 und 5 sinngemäß, darunter
  die gerichtliche Frist von drei Monaten).
-/

-- Modultabelle: §§ 6, 7, 14 NÖ StraßenG 1999 (Privatstraße als Gemeindestraße, Planungsgebiet, Duldungspflichten) | `dreissig_jahre_grenze`, `schutz_genuegt`

namespace AustrianLawLean.NOeStrG.Anrainer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-! ## § 7 Abs 1: Privatstraße mit Öffentlichkeitscharakter -/

/-- Inkrafttreten der ältesten modellierten Fassung von § 7. -/
def geltung7 : Datum := ⟨2015, 1, 1⟩

/-- Benützung einer Privatstraße, wie sie der Aufrufer kennt (alles Tatsachen außer dem Verkehrsbedürfnis). -/
structure Benuetzung where
  /-- Beginn der Benützung. -/
  seit : Datum
  /-- Tage der Widersetzungshandlungen des Eigentümers (VwGH 2004/05/0164: sie unterbrechen die Frist). -/
  widersetzungen : List Datum
  /-- Wird die Straße am Stichtag (noch) benützt? -/
  benuetztAmStichtag : Bool
  /-- Von einem nicht bestimmbaren Personenkreis benützt? -/
  unbestimmterKreis : Bool
  /-- Hat der Eigentümer ausdrücklich zugestimmt? Nach § 7 Abs 1 unerheblich (`noe_zustimmung_unerheblich`). -/
  ausdruecklichZugestimmt : Bool
  /-- Besteht für die Straße ein Verkehrsbedürfnis (§ 4 Z 10; unbestimmter Begriff)? -/
  verkehrsbeduerfnis : Wertung
  /-- Hatte die Privatstraße schon bei Inkrafttreten des Gesetzes Merkmale der Öffentlichkeit nach § 2 des NÖ Landesstraßengesetzes
      (LGBl. 8500-3)? Dann gilt sie nach § 26 Abs 3 als Privatstraße mit Öffentlichkeitscharakter nach § 7. -/
  altesMerkmal : Bool

/-- „mindestens dreißig Jahre lang“ bis zum Stichtag: ab dem 30. Jahrestag `ja`, am Vortag `offen` (Zählung des ersten Tags), davor `nein`. -/
def dreissigJahre (beginn stichtag : Datum) : Wertung :=
  if Datum.le (beginn.plusJahre 30) stichtag then ja
  else if stichtag.folgetag = beginn.plusJahre 30 then offen
  else nein

/-- Sortiert die Tage aufsteigend. -/
def nachDatum (l : List Datum) : List Datum :=
  l.foldr (fun d s => s.takeWhile (Datum.lt · d) ++ d :: s.dropWhile (Datum.lt · d)) []

/-- Beginn der laufenden 30 Jahre: jede Widersetzung (aufsteigend) vor Ablauf setzt ihn auf den Folgetag. `none`: eine
    Widersetzung traf schon vollendete 30 Jahre. -/
def fristbeginn (seit : Datum) : List Datum → Option Datum
  | [] => some seit
  | d :: rest => if Datum.le (seit.plusJahre 30) d then none else fristbeginn d.folgetag rest

/-- § 7 Abs 1: Gilt die Privatstraße am Stichtag als Gemeindestraße? `none`: Stichtag vor der modellierten Fassung. Eine Widersetzung nach dem
    Stichtag zählt nicht. Eine Widersetzung nach schon vollendeten 30 Jahren gibt `offen`: VwGH 2004/05/0164 nennt die Frist
    gegenwartsbezogen, entscheidet diesen Fall aber nicht ausdrücklich. -/
def istGemeindestrasse (b : Benuetzung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag geltung7 then none
  else if b.altesMerkmal then some (if b.benuetztAmStichtag then ja else offen)
  else if !(b.benuetztAmStichtag && b.unbestimmterKreis) then some nein
  else match fristbeginn b.seit
      (nachDatum (b.widersetzungen.filter fun d => Datum.le b.seit d && Datum.le d stichtag)) with
    | none => some (und offen b.verkehrsbeduerfnis)
    | some beginn => some (und (dreissigJahre beginn stichtag) b.verkehrsbeduerfnis)

/-- § 7 Abs 1: Die ausdrückliche Zustimmung des Eigentümers ist unerheblich. -/
theorem noe_zustimmung_unerheblich (b : Benuetzung) (s : Datum) :
    istGemeindestrasse { b with ausdruecklichZugestimmt := true } s
      = istGemeindestrasse { b with ausdruecklichZugestimmt := false } s := rfl

/-- Ohne Benützung am Stichtag (Frist gegenwartsbezogen, VwGH 2004/05/0164) ist eine Straße ohne altes Öffentlichkeitsmerkmal keine
    Gemeindestraße nach § 7 Abs 1. -/
theorem ohne_benuetzung_nein (b : Benuetzung) (s : Datum) (hg : Datum.lt s geltung7 = false) (ha : b.altesMerkmal = false)
    (h : b.benuetztAmStichtag = false) :
    istGemeindestrasse b s = some nein := by
  simp [istGemeindestrasse, hg, ha, h]

/-- Musterbenützung: seit 10. 5. 1996, unbestimmter Kreis, Bedürfnis bejaht. -/
def musterBenuetzung : Benuetzung :=
  { seit := ⟨1996, 5, 10⟩, widersetzungen := [], benuetztAmStichtag := true, unbestimmterKreis := true,
    ausdruecklichZugestimmt := false, verkehrsbeduerfnis := ja, altesMerkmal := false }

/-- Grenze der 30 Jahre: zwei Tage vor dem Jahrestag `nein`, am Vortag `offen`, am Jahrestag `ja`. -/
theorem dreissig_jahre_grenze :
    istGemeindestrasse musterBenuetzung ⟨2026, 5, 8⟩ = some nein
      ∧ istGemeindestrasse musterBenuetzung ⟨2026, 5, 9⟩ = some offen
      ∧ istGemeindestrasse musterBenuetzung ⟨2026, 5, 10⟩ = some ja := by decide +kernel

/-- Eine Widersetzung drei Jahre vor dem Stichtag lässt die Frist neu beginnen (VwGH 2004/05/0164). -/
theorem widersetzung_unterbricht :
    istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2023, 6, 1⟩] } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel

/-- Eine Widersetzung nach vollen 30 Jahren ist `offen`, eine nach dem Stichtag zählt nicht. -/
example : istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2027, 1, 1⟩] } ⟨2028, 1, 1⟩ = some offen
    ∧ istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2027, 1, 1⟩] } ⟨2026, 6, 1⟩ = some ja := by decide +kernel

/-- Eine Widersetzung vor Beginn der Benützung ändert nichts. -/
example : istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2027, 1, 1⟩, ⟨2010, 1, 1⟩] } ⟨2026, 6, 1⟩ = some nein
    ∧ istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2027, 1, 1⟩, ⟨2010, 1, 1⟩] } ⟨2028, 1, 1⟩ = some nein := by
  decide +kernel

example : istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨1990, 1, 1⟩] } ⟨2026, 5, 10⟩ = some ja := by
  decide +kernel

/-- § 26 Abs 3: Ein altes Öffentlichkeitsmerkmal braucht keine neuen 30 Jahre; wird die Straße nicht mehr benützt, ist das `offen`. -/
example : istGemeindestrasse { musterBenuetzung with altesMerkmal := true, seit := ⟨2020, 1, 1⟩ } ⟨2026, 1, 1⟩ = some ja
    ∧ istGemeindestrasse { musterBenuetzung with altesMerkmal := true, benuetztAmStichtag := false } ⟨2026, 1, 1⟩ = some offen := by
  decide +kernel

/-- Vor dem 1. 1. 2015 sagt das Modell nichts. -/
example : istGemeindestrasse musterBenuetzung ⟨2014, 12, 31⟩ = none := by decide +kernel

/-! ## § 6: Landesstraßenplanungsgebiet -/

/-- Inkrafttreten der modellierten Fassung von § 6. -/
def geltung6 : Datum := ⟨2015, 6, 9⟩

/-- Verordnung nach § 6 Abs 1. -/
structure Verordnung where
  /-- Tag der Erlassung (Beginn der fünf Jahre, § 6 Abs 6). -/
  erlassen : Datum
  /-- Tag der Kundmachung: ab ihm gilt die Verordnung. -/
  kundgemacht : Datum
  /-- Tag, an dem die Bewilligung nach § 12 rechtskräftig wurde, falls schon. -/
  bewilligungRechtskraft : Option Datum

/-- § 6 Abs 6: Gilt die Verordnung am Tag `s`? Ab Kundmachung, bis einschließlich zum fünften Jahrestag der Erlassung, nicht mehr ab Rechtskraft
    der Bewilligung. `none`: vor der modellierten Fassung. -/
def inKraft (v : Verordnung) (s : Datum) : Option Bool :=
  if Datum.lt s geltung6 then none
  else some (Datum.le v.kundgemacht s && Datum.le s (v.erlassen.plusJahre 5)
    && (match v.bewilligungRechtskraft with
        | none => true
        | some b => Datum.lt s b))

/-- Vorhaben im Planungsgebiet nach § 6 Abs 4. -/
structure Vorhaben where
  /-- Neu- oder Zubau eines Gebäudes, oder Errichtung oder Änderung einer Anlage jeder Art? -/
  erfasst : Bool
  /-- War es Gegenstand eines schon vor der Kundmachung nach Abs 2 anhängigen Verfahrens? -/
  vorherAnhaengig : Bool
  /-- Ist es eine gemeinsame Maßnahme oder Anlage nach dem Flurverfassungs-Landesgesetz 1975? -/
  flurverfassung : Bool
  /-- Wird der geplante Straßenbau erheblich erschwert? -/
  erheblichErschwert : Wertung
  /-- Wird der geplante Straßenbau wesentlich verteuert? -/
  wesentlichVerteuert : Wertung
  /-- Ist es zum Schutz des Lebens und der Gesundheit von Personen notwendig? -/
  schutzNotwendig : Wertung

/-- Ergebnis für ein Vorhaben. `nichtVerboten`: das Verbot erfasst es nicht; `zustimmungZuErteilen`: verboten, aber das Land muss zustimmen;
    `keinePflicht`: verboten, ohne Zustimmungspflicht (die Behörde entscheidet auf Antrag erst nach den sechs Wochen); `offen`. -/
inductive Ergebnis where
  | nichtVerboten
  | zustimmungZuErteilen
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 4 Satz 2: Zustimmungspflicht: weder erschwert noch verteuert, oder zum Schutz notwendig. -/
def pflichtZustimmung (v : Vorhaben) : Wertung :=
  oder (und (nicht v.erheblichErschwert) (nicht v.wesentlichVerteuert)) v.schutzNotwendig

/-- Prüfung eines Vorhabens während des Geltens der Verordnung. -/
def pruefe (v : Vorhaben) : Ergebnis :=
  if !v.erfasst || v.vorherAnhaengig || v.flurverfassung then .nichtVerboten
  else match pflichtZustimmung v with
    | ja => .zustimmungZuErteilen
    | nein => .keinePflicht
    | offen => .offen

/-- § 6 Abs 4 Satz 2: Ist das Vorhaben zum Schutz von Leben und Gesundheit notwendig, ist zuzustimmen, auch wenn es den Straßenbau
    erschwert und verteuert. -/
theorem schutz_genuegt (v : Vorhaben) (he : v.erfasst = true) (ha : v.vorherAnhaengig = false) (hf : v.flurverfassung = false)
    (hs : v.schutzNotwendig = ja) : pruefe v = .zustimmungZuErteilen := by
  have h : pflichtZustimmung v = ja := by
    unfold pflichtZustimmung
    rw [hs]
    cases v.erheblichErschwert <;> cases v.wesentlichVerteuert <;> rfl
  simp [pruefe, he, ha, hf, h]

/-- Beide Hinderungsgründe zählen: Ein nur wesentlich verteuerndes Vorhaben ohne Schutzzweck hat keine Zustimmungspflicht. -/
theorem verteuerung_allein_hindert (v : Vorhaben) (he : v.erfasst = true) (ha : v.vorherAnhaengig = false)
    (hf : v.flurverfassung = false) (hs : v.schutzNotwendig = nein) (hv : v.wesentlichVerteuert = ja) :
    pruefe v = .keinePflicht := by
  have h : pflichtZustimmung v = nein := by
    unfold pflichtZustimmung
    rw [hs, hv]
    cases v.erheblichErschwert <;> rfl
  simp [pruefe, he, ha, hf, h]

/-- Die sechs Wochen des § 6 Abs 4 Satz 3 in Tagen. -/
def fristTage : Nat := 42

/-- Ende der sechs Wochen nach dem Einlangen (frühestens rechnerisch, spätestens verschoben nach der Regel `r`). -/
def fristEnde (r : Regel) (k : Fristkalender) (einlangen : Datum) : Ende :=
  Ende.aus (einlangen.toTag + fristTage) (r.ende k (einlangen.toTag + fristTage)).spaet

/-- § 6 Abs 4 Satz 3: Kann am Stichtag die Behörde angerufen werden? Nur wenn keine Zustimmung erteilt ist und die sechs Wochen
    abgelaufen sind. `none`: Ersuchen oder Stichtag vor dem 9. 6. 2015. -/
def behoerdeAnrufbar (r : Regel) (k : Fristkalender) (einlangen stichtag : Datum) (zustimmungErteilt : Bool) : Option Wertung :=
  if Datum.lt einlangen geltung6 || Datum.lt stichtag geltung6 then none
  else some (if zustimmungErteilt then nein
    else if stichtag.toTag ≤ (fristEnde r k einlangen).frueh then nein
    else if (fristEnde r k einlangen).spaet < stichtag.toTag then ja
    else offen)

/-- Musterverordnung: erlassen am 1. 3. 2022, kundgemacht am 15. 3. 2022. -/
def musterVerordnung : Verordnung := { erlassen := ⟨2022, 3, 1⟩, kundgemacht := ⟨2022, 3, 15⟩, bewilligungRechtskraft := none }

/-- Muster: ein Gartenhaus (Neubau), das weder erschwert noch verteuert. -/
def musterVorhaben : Vorhaben :=
  { erfasst := true, vorherAnhaengig := false, flurverfassung := false, erheblichErschwert := nein,
    wesentlichVerteuert := nein, schutzNotwendig := nein }

/-- § 6 Abs 4 und 6: Darf im Planungsgebiet am Stichtag nach § 6 gebaut werden? `ja`, wenn die Verordnung nicht (mehr) gilt, das Vorhaben
    nicht erfasst ist oder Zustimmung bzw. Ausnahmebewilligung vorliegt; sonst `nein`, auch wenn zuzustimmen wäre oder das Land schweigt.
    `none`: vor dem 9. 6. 2015. Andere Vorschriften (etwa die Bauordnung) prüft das Modell nicht. -/
def darfGebautWerden (v : Verordnung) (w : Vorhaben) (zustimmungOderBewilligung : Bool) (s : Datum) : Option Wertung :=
  match inKraft v s with
  | none => none
  | some false => some ja
  | some true => some (ofBool (decide (pruefe w = .nichtVerboten) || zustimmungOderBewilligung))

/-- *Ausgewiesen* (entfaltet die Definition): Ohne Zustimmung oder Bewilligung darf im geltenden Planungsgebiet nicht gebaut werden, auch wenn die Zustimmung zu erteilen wäre
    (anders als die Fiktion in § 13b Abs 2 kennt § 6 keine Zustimmung durch Schweigen). -/
theorem schweigen_gibt_keine_zustimmung (v : Verordnung) (w : Vorhaben) (s : Datum) (hv : inKraft v s = some true)
    (hw : pruefe w ≠ .nichtVerboten) : darfGebautWerden v w false s = some nein := by
  simp [darfGebautWerden, hv, hw, ofBool]

/-- Ein Beispiel: zuzustimmen wäre, aber ohne Zustimmung `nein`; nach fünf Jahren `ja`. -/
example : darfGebautWerden musterVerordnung musterVorhaben false ⟨2026, 1, 1⟩ = some nein
    ∧ darfGebautWerden musterVerordnung musterVorhaben true ⟨2026, 1, 1⟩ = some ja
    ∧ darfGebautWerden musterVerordnung musterVorhaben false ⟨2027, 3, 2⟩ = some ja := by decide +kernel

/-- Am letzten Tag der sechs Wochen ist die Behörde noch nicht anrufbar, am Tag danach schon. -/
example :
    behoerdeAnrufbar Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 17⟩ false = some nein
      ∧ behoerdeAnrufbar Regel.zivilrecht AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 18⟩ false = some ja := by
  decide +kernel

/-- Grenzen: vor der Kundmachung nicht in Kraft, am fünften Jahrestag noch, am Tag danach nicht mehr. -/
theorem planungsgebiet_grenzen :
    inKraft musterVerordnung ⟨2022, 3, 14⟩ = some false ∧ inKraft musterVerordnung ⟨2022, 3, 15⟩ = some true
      ∧ inKraft musterVerordnung ⟨2027, 3, 1⟩ = some true ∧ inKraft musterVerordnung ⟨2027, 3, 2⟩ = some false := by
  decide +kernel

/-- Mit Rechtskraft der Bewilligung endet die Verordnung an diesem Tag. -/
example :
    inKraft { musterVerordnung with bewilligungRechtskraft := some ⟨2024, 6, 1⟩ } ⟨2024, 5, 31⟩ = some true
      ∧ inKraft { musterVerordnung with bewilligungRechtskraft := some ⟨2024, 6, 1⟩ } ⟨2024, 6, 1⟩ = some false
      ∧ inKraft musterVerordnung ⟨2015, 6, 8⟩ = none := by decide +kernel

example : pruefe musterVorhaben = .zustimmungZuErteilen
    ∧ pruefe { musterVorhaben with wesentlichVerteuert := ja } = .keinePflicht
    ∧ pruefe { musterVorhaben with erheblichErschwert := offen } = .offen
    ∧ pruefe { musterVorhaben with vorherAnhaengig := true, wesentlichVerteuert := ja } = .nichtVerboten
    ∧ pruefe { musterVorhaben with flurverfassung := true, wesentlichVerteuert := ja } = .nichtVerboten
    ∧ pruefe { musterVorhaben with erfasst := false, wesentlichVerteuert := ja } = .nichtVerboten := by decide

/-! ## § 14: Duldungspflichten der Grundeigentümer -/

/-- Die Fälle des § 14 Abs 1 und 2. -/
inductive Duldungsfall where
  /-- Abs 1: vorübergehende Benützung für Baupläne, Vermessungen, Bodenuntersuchungen. -/
  | vorarbeiten (nurSoMoeglich : Wertung)
  /-- Abs 2 Z 1: vorübergehende Inanspruchnahme bei Bau, Winterdienst, Erhaltung. -/
  | inanspruchnahme (bewirtschaftet genutzt verbaut : Bool) (wegenGeringerBreiteErforderlich : Wertung)
  /-- Abs 2 Z 2: Schneezäune und andere Vorkehrungen gegen Verwehungen, Lawinen, Steinschlag. -/
  | schutzvorkehrung (dientDemZweck : Bool)
  /-- Abs 2 Z 3: Oberflächenwässer der Straße fließen flächenmäßig auf das Grundstück ab. -/
  | wasser (flaechenmaessig : Bool)
  deriving DecidableEq, Repr

/-- Muss geduldet werden? `nein` heißt nur: nicht nach § 14 Abs 1 oder 2 (andere Titel bleiben). -/
def duldungspflicht : Duldungsfall → Wertung
  | .vorarbeiten w => w
  | .inanspruchnahme b g v w => if b || g || v then nein else w
  | .schutzvorkehrung z => ofBool z
  | .wasser f => ofBool f

/-- § 14 Abs 2 Z 1: Ein bewirtschaftetes, genutztes oder verbautes Grundstück muss nicht zur Inanspruchnahme überlassen werden. -/
theorem genutztes_grundstueck_nicht (g v b : Bool) (w : Wertung) (h : (b || g || v) = true) :
    duldungspflicht (.inanspruchnahme b g v w) = nein := by
  simp only [duldungspflicht, h, ite_true]

/-- Folge eines nicht behebbaren Schadens. -/
inductive Verguetung where
  /-- Der Straßenerhalter hat zu vergüten (§ 14 Abs 4 Satz 2). -/
  | vergueten
  /-- Kein nicht behebbarer Schaden: Der bisherige Zustand ist herzustellen (Satz 1), eine Vergütung nennt Satz 2 nicht. -/
  | wiederherstellen
  /-- § 14 Abs 4 nennt den Fall nicht (Abs 2 Z 3). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14 Abs 4 Sätze 1 und 2: gilt für Arbeiten und Maßnahmen nach Abs 1 und Abs 2 Z 1 und 2. -/
def schadensfolge : Duldungsfall → (nichtBehebbar : Bool) → Verguetung
  | .wasser _, _ => .nichtGeregelt
  | _, true => .vergueten
  | _, false => .wiederherstellen

/-- *Ausgewiesen* (entfaltet die Definition); **Lesart:** Satz 2 wird nur auf die in Abs 4 genannten Arbeiten und Vorkehrungen
    bezogen. § 14 Abs 4 nennt den Wasserabfluss (Abs 2 Z 3) nicht: Das Gesetz sagt dort nichts zur Vergütung, auch nicht bei bleibendem Schaden. -/
theorem wasser_nicht_vergolten (f n : Bool) : schadensfolge (.wasser f) n = .nichtGeregelt := by
  cases n <;> rfl

/-- In allen anderen Fällen wird ein bleibender Schaden vergütet. -/
theorem sonst_verguetet (d : Duldungsfall) (h : ∀ f, d ≠ .wasser f) : schadensfolge d true = .vergueten := by
  cases d with
  | wasser f => exact absurd rfl (h f)
  | _ => rfl

example : duldungspflicht (.vorarbeiten offen) = offen
    ∧ duldungspflicht (.inanspruchnahme false false false ja) = ja
    ∧ duldungspflicht (.inanspruchnahme false false true ja) = nein
    ∧ duldungspflicht (.schutzvorkehrung true) = ja
    ∧ duldungspflicht (.wasser false) = nein := by decide

example : schadensfolge (.schutzvorkehrung true) true = .vergueten
    ∧ schadensfolge (.vorarbeiten ja) false = .wiederherstellen := by decide

end AustrianLawLean.NOeStrG.Anrainer
