import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Arbeitgeberzusammenschlüsse (§§ 415 bis 420 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 415 (`NOR40233034`), § 416 (`NOR40233035`), § 417 (`NOR40233036`), § 418 (`NOR40233037`), § 419 (`NOR40233038`), § 420 (`NOR40233039`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 415 Abs 1 Satz 1:** „wenn sich mindestens zwei Unternehmen der Land- und Forstwirtschaft ausschließlich zum Zweck der gemeinsamen Beschäftigung von Arbeitnehmerinnen und Arbeitnehmern im Sinne des § 1 zusammenschließen“
* **§ 416 Abs 1:** „mindestens zwei und höchstens fünf Unternehmen der Land- und Forstwirtschaft in Form einer Gesellschaft bürgerlichen Rechts“
* **§ 418 Abs 2:** „haftet es nur als Ausfallsbürge (§ 1356 ABGB).“

## Rechtsprechung

Volltextsuche „Arbeitgeberzusammenschluss“ in Justiz und VwGH: keine Treffer, abgerufen am 2027-01-01. VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

Das ArbVG kennt keinen Arbeitgeberzusammenschluss; im Repo gibt es kein Schwestergesetz. Die Gleichbehandlungsvorschriften, auf die § 419 verweist, rechnet `LAG.Gleichbehandlung`.

## Annahmen (Lesarten)

* Zu § 418 Abs 3: Auch die Ausfallsbürgschaft nach Abs 2 ist eine Bürgschaft; der Entfall gilt daher für beide.
* Zu § 416 Abs 8: § 415 Abs 8 Satz 2 (abweichender Kollektivvertrag) wird auf den Klein-Arbeitgeberzusammenschluss nicht sicher übertragen; ein abweichender Kollektivvertrag ergibt auch dort `offen`.

## Nicht modelliert

* `@nicht-modelliert 20011524/p415/abs9: Befugnis der Landwirtschaftskammer zur Datenübermittlung`
* `@nicht-modelliert 20011524/p416/abs3: der festgelegte Sitz ist Eingabe der übrigen Funktionen`
* `@nicht-modelliert 20011524/p416/abs7/satz2: Rechtsfolge der stattgegebenen Anfechtung`
* `@nicht-modelliert 20011524/p420/abs2: Hinweispflicht ohne eigene Rechtsfolge`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 415 bis 420 LAG (Arbeitgeberzusammenschlüsse: Gründung, Mitglieder, Kollektivvertrag, Haftung, Pflichten) | `lag_agz_mitglieder_zahl`, `lag_agz_klein_entsteht`, `lag_agz_anfechtung_rand`, `lag_agz_haftung`

namespace AustrianLawLean.LAG.Arbeitgeberzusammenschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.LAG.Betriebsuebergang (abBis)

/-! ## Begriff und Gründung (§§ 415, 416) -/

/-- § 415 Abs 1 Satz 1: Mindestens zwei Unternehmen der Land- und Forstwirtschaft, ausschließlich zur gemeinsamen Beschäftigung.
    @key 20011524/p415/abs1/satz1 -/
def lag_agz (unternehmen : Nat) (alleLandForst ausschliesslichGemeinsameBeschaeftigung : Bool) : Bool :=
  decide (2 ≤ unternehmen) && alleLandForst && ausschliesslichGemeinsameBeschaeftigung

/-- § 416 Abs 1: Klein-Arbeitgeberzusammenschluss: zwei bis fünf Unternehmen in Form einer Gesellschaft bürgerlichen Rechts.
    @key 20011524/p416/abs1 -/
def lag_kleinAgz (unternehmen : Nat) (alleLandForst gesbr gemeinsameBeschaeftigung : Bool) : Bool :=
  decide (2 ≤ unternehmen ∧ unternehmen ≤ 5) && alleLandForst && gesbr && gemeinsameBeschaeftigung

/-- Was mit dem Einsatz in einem Betrieb ist. -/
inductive Einsatzfolge where
  /-- Arbeit im Mitgliedsbetrieb ist keine Überlassung (§ 415 Abs 1 Satz 2). -/
  | keineUeberlassung
  /-- Überlassung an ein Nichtmitglied kann nicht wirksam vereinbart oder angeordnet werden (§ 417 Abs 4). -/
  | ueberlassungUnwirksam
  deriving DecidableEq, Repr

/-- § 415 Abs 1 Satz 2 und § 417 Abs 4: Einsatz im Mitglieds- oder in einem fremden Betrieb.
    @key 20011524/p415/abs1/satz2, 20011524/p417/abs4 -/
def lag_agzEinsatz (mitgliedsbetrieb : Bool) : Einsatzfolge := if mitgliedsbetrieb then .keineUeberlassung else .ueberlassungUnwirksam

/-- § 415 Abs 2 Satz 1: Gründung schriftlich und nach etwaigen weitergehenden Vorschriften der Rechtsform.
    @key 20011524/p415/abs2/satz1 -/
def lag_agzGruendungFormgerecht (schriftlich weitergehendeVorschriftenErfuellt : Bool) : Bool := schriftlich && weitergehendeVorschriftenErfuellt

/-- § 415 Abs 2 Satz 2: Bezeichnung oder Abkürzung „AGZ“ und Hinweis auf die zulässigen Tätigkeiten.
    @key 20011524/p415/abs2/satz2 -/
def lag_agzName (bezeichnung abkuerzungAgz hinweisTaetigkeiten : Bool) : Bool := (bezeichnung || abkuerzungAgz) && hinweisTaetigkeiten

/-- § 415 Abs 3: Ein- und Verkaufsgenossenschaften und Arbeitgeberzusammenschlüsse können nicht Mitglied sein; sonst sagt der Satz nichts.
    @key 20011524/p415/abs3 -/
def lag_agzMitgliedZulaessig (einVerkaufsgenossenschaft selbstZusammenschluss : Bool) : Wertung :=
  if einVerkaufsgenossenschaft || selbstZusammenschluss then nein else offen

/-- § 416 Abs 2: Im Klein-Zusammenschluss nur Unternehmer mit Pflichtversicherung nach § 2 Abs 1 Z 1 iVm § 3 Abs 2 BSVG (notwendig).
    @key 20011524/p416/abs2 -/
def lag_kleinAgzMitglied (pflichtversichertBsvg : Bool) : Wertung := if pflichtversichertBsvg then offen else nein

/-- Rechtsform. -/
inductive Rechtsform where
  | offeneGesellschaft
  | juristischePerson
  | gesbr
  | sonstige
  deriving DecidableEq, Repr

/-- § 415 Abs 4 und § 416 Abs 1: Ist die Rechtsform möglich? Klein-Zusammenschlüsse nur als Gesellschaft bürgerlichen Rechts. Andere Formen nennt Abs 4 nicht (`offen`).
    @key 20011524/p415/abs4 -/
def lag_agzRechtsform (klein : Bool) (form : Rechtsform) : Wertung :=
  if klein then ofBool (form == .gesbr)
  else if form == .offeneGesellschaft || form == .juristischePerson then ja else offen

/-- § 415 Abs 5: Nicht auf Gewinn gerichtet, und in den Gründungsunterlagen ausdrücklich festgelegt.
    @key 20011524/p415/abs5/satz1, 20011524/p415/abs5/satz2 -/
def lag_agzOhneGewinnzweck (aufGewinnGerichtet inGruendungsunterlagenFestgelegt : Bool) : Bool :=
  !aufGewinnGerichtet && inGruendungsunterlagenFestgelegt

/-! ## Meldungen an die Landwirtschaftskammer (§§ 415, 416) -/

/-- § 415 Abs 6: Sind die Angaben vollständig (Sitz, Name, Mitglieder, Kollektivvertrag, Kopie der Unterlagen, schriftlich)?
    @key 20011524/p415/abs6/z1, 20011524/p415/abs6/z2, 20011524/p415/abs6/z3 -/
def lag_agzMeldungVollstaendig (sitz name mitglieder kollektivvertrag kopie schriftlich : Bool) : Bool :=
  sitz && name && mitglieder && kollektivvertrag && kopie && schriftlich

/-- § 415 Abs 6 Satz 1: Übermittelt vor der ersten Beschäftigung? Am selben Tag `offen`.
    @key 20011524/p415/abs6/satz1 -/
def lag_agzMeldungRechtzeitig (meldung beschaeftigungsbeginn : Datum) : Wertung :=
  if Datum.lt meldung beschaeftigungsbeginn then ja else if meldung = beschaeftigungsbeginn then offen else nein

/-- § 415 Abs 7: Schriftliche Mitteilung der Änderung unverzüglich, spätestens binnen 14 Tagen nach Eintritt. Vor dem Eintritt `offen`.
    @key 20011524/p415/abs7/satz1 -/
def lag_agzAenderungRechtzeitig (eintritt mitteilung : Datum) (unverzueglich : Wertung) : Wertung :=
  unverzueglich.und (abBis eintritt (eintritt.plusTage 14) mitteilung)

/-- § 415 Abs 7: Muss etwas mitgeteilt werden? Bei Änderung der Angaben oder Auflösung. Die Auflösung hat keine eigene Frist.
    @key 20011524/p415/abs7/satz2 -/
def lag_agzMitteilungspflicht (aenderungDerAngaben aufloesung : Bool) : Bool := aenderungDerAngaben || aufloesung

/-- § 416 Abs 4: Ist der Klein-Zusammenschluss am `tag` entstanden? Ohne nachweisliche schriftliche Übermittlung nicht; am Tag der Übermittlung `offen`.
    @key 20011524/p416/abs4 -/
def lag_kleinAgzEntstanden (voraussetzungen : Bool) (uebermittlung : Option Datum) (tag : Datum) : Wertung :=
  match uebermittlung with
  | none => nein
  | some u =>
    if !voraussetzungen then nein else if Datum.lt u tag then ja else if u = tag then offen else nein

/-! ## Arbeit und Entgelt (§§ 416 Abs 5 bis 8, 417) -/

/-- § 416 Abs 5 Satz 1 und § 417 Abs 5: Enthält der Dienstschein die Hinweise? Im Klein-Zusammenschluss zusätzlich den alleinigen Vertreter.
    @key 20011524/p416/abs5/satz1, 20011524/p417/abs5 -/
def lag_agzDienstschein (klein hinweisAlleBetriebe vertreterAngegeben : Bool) : Bool := hinweisAlleBetriebe && (!klein || vertreterAngegeben)

/-- § 416 Abs 5 Satz 2: Weisungen für die Arbeit im eigenen Betrieb darf jedes Mitglied geben.
    @key 20011524/p416/abs5/satz2 -/
def lag_kleinAgzWeisung (imEigenenBetrieb : Bool) : Wertung := if imEigenenBetrieb then ja else offen

/-- § 416 Abs 6: Darf wegen des Verhaltens bei unklaren oder widersprechenden Weisungen benachteiligt werden?
    @key 20011524/p416/abs6 -/
def lag_kleinAgzBenachteiligung (weisungenUnklarOderWidersprechend wegenDesVerhaltens : Bool) : Wertung :=
  if weisungenUnklarOderWidersprechend && wegenDesVerhaltens then nein else offen

/-- § 416 Abs 7 Satz 1: Anfechtung einer Kündigung oder Entlassung wegen dieses Verhaltens binnen zwei Wochen nach Zugang. Vor dem Zugang `offen`. Andere Anfechtungsgründe (§§ 114, 354) bleiben außer Betracht.
    @key 20011524/p416/abs7/satz1 -/
def lag_kleinAgzAnfechtung (wegenVerhaltens : Bool) (zugang klage : Datum) : Wertung :=
  (ofBool wegenVerhaltens).und (abBis zugang (zugang.plusTage 14) klage)

/-- Lage des Mitgliedsbetriebs zum Sitz des Zusammenschlusses: Bezirk (§ 415), Gemeinde (§ 416). -/
inductive Lage where
  | dasselbe
  | angrenzend
  | sonst
  deriving DecidableEq, Repr

/-- § 415 Abs 8 und § 416 Abs 8: Liegt der Betrieb eines Mitglieds im zulässigen Gebiet? Regelt ein Kollektivvertrag das anders, ist es überall `offen`. Andere Verbote (§ 417 Abs 6) bleiben außer Betracht.
    @key 20011524/p415/abs8/satz1, 20011524/p415/abs8/satz2, 20011524/p416/abs8 -/
def lag_agzEinsatzort (lage : Lage) (kvAbweichend : Bool) : Wertung :=
  if kvAbweichend then offen else ofBool (lage != .sonst)

/-- § 416 Abs 9: Ausschluss der gemeinsamen Haftung nach § 1199 Abs 1 ABGB.
    @key 20011524/p416/abs9 -/
def lag_agzHaftungsausschluss (klein : Bool) : Wertung := if klein then nein else offen

/-- Welcher Kollektivvertrag gilt. -/
inductive KvWahl where
  | kv (name : String)
  /-- Mehrere gleich günstige. -/
  | gleichstand
  /-- Kein Mitglied unterliegt einem Kollektivvertrag: ortsübliches angemessenes Entgelt. -/
  | ortsueblich
  /-- Keine Mitglieder angegeben. -/
  | offen
  deriving DecidableEq, Repr

/-- § 417 Abs 1 bis 3: Je Mitglied sein Kollektivvertrag (Name, Entgelt) oder `none`. Bei Verschiedenheit der beim Entgelt günstigste; ohne jeden das ortsübliche Entgelt.
    @key 20011524/p417/abs1/satz1, 20011524/p417/abs2, 20011524/p417/abs3 -/
def lag_agzKv (mitglieder : List (Option (String × Nat))) : KvWahl :=
  let kvs := mitglieder.filterMap id
  let beste := kvs.foldl (fun m kv => max m kv.2) 0
  if mitglieder.isEmpty then .offen
  else match ((kvs.filter (fun kv => kv.2 == beste)).map Prod.fst).eraseDups with
    | [] => .ortsueblich
    | [name] => .kv name
    | _ => .gleichstand

/-- § 417 Abs 1 Satz 2: Ein niedrigeres Entgelt eines eigenen Kollektivvertrags für Zusammenschlüsse schadet nicht; bei höherem sagt der Satz nichts (`none`).
    @key 20011524/p417/abs1/satz2 -/
def lag_agzEntgelt (nachMitgliedsKv : Nat) (eigenerKv : Option Nat) : Option Nat :=
  match eigenerKv with
  | none => some nachMitgliedsKv
  | some e => if e ≤ nachMitgliedsKv then some nachMitgliedsKv else none

/-- § 417 Abs 6: Zuteilung und Beschäftigung in bestreikten oder ausgesperrten Betrieben sind verboten.
    @key 20011524/p417/abs6 -/
def lag_agzStreikVerbot (streik aussperrung : Bool) : Bool := streik || aussperrung

/-- § 417 Abs 7: Vertraglicher Ausschluss zwingender Ansprüche ist unwirksam.
    @key 20011524/p417/abs7 -/
def lag_agzAusschlussWirksam (zwingend : Bool) : Wertung := if zwingend then nein else offen

/-- § 417 Abs 8: Zu bezahlende Stunden, wenn nachweislich Bereite nicht voll beschäftigt werden: die vereinbarten. Sonst `none`.
    @key 20011524/p417/abs8 -/
def lag_agzStehzeit (nachweislichBereit : Bool) (beschaeftigt vereinbart : Nat) : Option Nat :=
  if nachweislichBereit && decide (beschaeftigt ≤ vereinbart) then some vereinbart else none

/-- § 417 Abs 9: Ausbildet der Zusammenschluss selbst, ist das unzulässig.
    @key 20011524/p417/abs9 -/
def lag_agzLehrlingsausbildung (durchZusammenschluss : Bool) : Wertung := if durchZusammenschluss then nein else offen

/-! ## Haftung der Mitglieder (§ 418) -/

/-- Art der Haftung eines Mitglieds. -/
inductive Haftung where
  /-- Für die Beschäftigung in anderen Betrieben haftet das Mitglied nicht nach § 418. Eine Haftung als Gesellschafter (§ 416 Abs 9, § 1199 ABGB, § 128 UGB) bleibt davon unberührt. -/
  | nichtNachP418
  | buerge
  | ausfallsbuerge
  /-- Erfüllung der eigenen Pflichten noch offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 418 Abs 1 und 2: Bürge für Entgelt und Beiträge der Arbeit im eigenen Betrieb; nach nachweislicher Erfüllung gegenüber dem Zusammenschluss nur Ausfallsbürge.
    @key 20011524/p418/abs1, 20011524/p418/abs2 -/
def lag_agzHaftung (eigenerBetrieb : Bool) (nachweislichErfuellt : Wertung) : Haftung :=
  if !eigenerBetrieb then .nichtNachP418
  else match nachweislichErfuellt with
    | .ja => .ausfallsbuerge
    | .nein => .buerge
    | .offen => .offen

/-- § 418 Abs 3: Verbleibende Bürgenhaftung: bei Insolvenz mit Insolvenz-Entgelt-Anspruch entfällt sie, soweit die Befriedigung dadurch gewährleistet ist (`gesichert`).
    @key 20011524/p418/abs3 -/
def lag_agzHaftungsrest (anspruch gesichert : Nat) (insolvenz iesgAnspruch : Bool) : Nat :=
  if insolvenz && iesgAnspruch then anspruch - gesichert else anspruch

/-! ## Gleichbehandlung (§ 419) -/

/-- Handlung im Zusammenhang mit der Zuteilung. -/
inductive Handlung where
  | auswahl
  | arbeitsbedingung
  | beendigungZuteilung
  | beendigungArbeitsverhaeltnis
  deriving DecidableEq, Repr

/-- § 419 Abs 1 und 2: Gilt auch das Mitglied als Arbeitgeber im Sinne der Gleichbehandlung? Für die Beendigung des Arbeitsverhältnisses selbst sagen die Absätze nichts.
    @key 20011524/p419/abs1, 20011524/p419/abs2 -/
def lag_agzMitgliedArbeitgeber : Handlung → Wertung
  | .auswahl | .arbeitsbedingung | .beendigungZuteilung => ja
  | .beendigungArbeitsverhaeltnis => offen

/-- § 419 Abs 3: Muss für angemessene Abhilfe gesorgt werden?
    @key 20011524/p419/abs3 -/
def lag_agzAbhilfe (haeltEin weiss wissenMuss : Bool) : Bool := !haeltEin && (weiss || wissenMuss)

/-- § 419 Abs 4: Kann die Beendigung oder Nichtverlängerung wie eine diskriminierende angefochten werden (§ 142 Abs 7)? Sonst sagt der Absatz nichts.
    @key 20011524/p419/abs4 -/
def lag_agzAnfechtungDiskriminierung (diskriminierungBeendeteZuteilung inZusammenhang : Bool) : Wertung :=
  if diskriminierungBeendeteZuteilung && inZusammenhang then ja else offen

/-- § 419 Abs 5: Ersatz aller Aufwendungen aus Abs 3 und 4.
    @key 20011524/p419/abs5 -/
def lag_agzRegress (aufwandAbhilfe aufwandBeendigung : Nat) : Nat := aufwandAbhilfe + aufwandBeendigung

/-- § 419 Abs 6: Zugang zu Wohlfahrtseinrichtungen während der Zuteilung, außer aus sachlichen Gründen. Außerhalb der Zuteilung `offen`.
    @key 20011524/p419/abs6/satz1, 20011524/p419/abs6/satz2 -/
def lag_agzWohlfahrt (waehrendZuteilung : Bool) (sachlicherGrund : Wertung) : Wertung :=
  if waehrendZuteilung then .nicht sachlicherGrund else offen

/-! ## Arbeitnehmerschutz und Fürsorge (§ 420) -/

/-- § 420 Abs 1 und 4: Treffen auch das Mitglied Arbeitnehmerschutz- und Fürsorgepflichten? Während der Zuteilung ja.
    @key 20011524/p420/abs1, 20011524/p420/abs4 -/
def lag_agzSchutzpflichtMitglied (waehrendZuteilung : Bool) : Wertung := if waehrendZuteilung then ja else offen

/-- § 420 Abs 3: Gilt eine Arbeitszeitbestimmung des Mitgliedsbetriebs? Nur allgemeine, für vergleichbare Beschäftigte verbindliche.
    @key 20011524/p420/abs3 -/
def lag_agzArbeitszeitRegel (waehrendZuteilung betrifftArbeitszeit allgemeinVerbindlich : Bool) : Bool :=
  waehrendZuteilung && betrifftArbeitszeit && allgemeinVerbindlich

/-- § 420 Abs 5: Muss die Zuteilung unverzüglich beendet werden?
    @key 20011524/p420/abs5 -/
def lag_agzZuteilungBeenden (haeltEinTrotzAufforderung weiss wissenMuss aufgefordert : Bool) : Bool :=
  aufgefordert && !haeltEinTrotzAufforderung && (weiss || wissenMuss)

/-! ## Sätze -/

/-- Ein Unternehmen reicht nicht; im Klein-Zusammenschluss sind fünf die Höchstzahl. -/
theorem lag_agz_mitglieder_zahl :
    lag_agz 1 true true = false ∧ lag_agz 2 true true = true ∧ lag_agz 9 true true = true ∧
    lag_kleinAgz 1 true true true = false ∧ lag_kleinAgz 2 true true true = true ∧
    lag_kleinAgz 5 true true true = true ∧ lag_kleinAgz 6 true true true = false := by decide

/-- Der Klein-Zusammenschluss entsteht erst nach der Übermittlung. -/
theorem lag_agz_klein_entsteht :
    lag_kleinAgzEntstanden true none ⟨2027, 3, 1⟩ = nein ∧
    lag_kleinAgzEntstanden true (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = nein ∧
    lag_kleinAgzEntstanden true (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = offen ∧
    lag_kleinAgzEntstanden true (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = ja ∧
    lag_kleinAgzEntstanden false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = nein := by decide +kernel

/-- Anfechtung: am 14. Tag ja, am 15. nein; vor dem Zugang keine Antwort. -/
theorem lag_agz_anfechtung_rand :
    lag_kleinAgzAnfechtung true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = offen ∧
    lag_kleinAgzAnfechtung true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = ja ∧
    lag_kleinAgzAnfechtung true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = ja ∧
    lag_kleinAgzAnfechtung true ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = nein ∧
    lag_kleinAgzAnfechtung false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = nein := by decide +kernel

/-- Änderungen: am 14. Tag rechtzeitig, am 15. nicht; ohne Unverzüglichkeit nie. Meldung vor Arbeitsbeginn. -/
theorem lag_agz_meldung_rand :
    lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ja = ja ∧ lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ ja = nein ∧
    lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ja = offen ∧ lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ nein = nein ∧
    lag_agzMeldungRechtzeitig ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = ja ∧ lag_agzMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = offen ∧
    lag_agzMeldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = nein := by decide +kernel

/-- Der günstigste Vertrag, Gleichstand, kein Vertrag; ein niedrigerer eigener Vertrag senkt nicht. -/
theorem lag_agz_kollektivvertrag :
    lag_agzKv [some ("A", 1800), some ("B", 2000), none] = .kv "B" ∧ lag_agzKv [some ("A", 2000), some ("A", 2000)] = .kv "A" ∧
    lag_agzKv [some ("A", 2000), some ("B", 2000)] = .gleichstand ∧ lag_agzKv [none, none] = .ortsueblich ∧ lag_agzKv [] = .offen ∧
    lag_agzEntgelt 2000 (some 1900) = some 2000 ∧ lag_agzEntgelt 2000 (some 2000) = some 2000 ∧
    lag_agzEntgelt 2000 (some 2100) = none ∧ lag_agzEntgelt 2000 none = some 2000 := by decide +kernel

/-- Bürge, Ausfallsbürge, keine Haftung nach § 418; mit Insolvenz-Entgelt entfällt der gesicherte Teil. -/
theorem lag_agz_haftung :
    lag_agzHaftung true nein = .buerge ∧ lag_agzHaftung true ja = .ausfallsbuerge ∧ lag_agzHaftung true offen = .offen ∧
    lag_agzHaftung false nein = .nichtNachP418 ∧
    lag_agzHaftungsrest 1000 600 true true = 400 ∧ lag_agzHaftungsrest 1000 600 true false = 1000 ∧
    lag_agzHaftungsrest 1000 600 false true = 1000 := by decide

/-- Einsatz nur im selben oder angrenzenden Gebiet, außer ein Kollektivvertrag weicht ab. -/
theorem lag_agz_einsatzort :
    lag_agzEinsatzort .dasselbe false = ja ∧ lag_agzEinsatzort .angrenzend false = ja ∧ lag_agzEinsatzort .sonst false = nein ∧
    lag_agzEinsatzort .sonst true = offen ∧ lag_agzEinsatzort .angrenzend true = offen ∧ lag_agzEinsatz true = .keineUeberlassung ∧ lag_agzEinsatz false = .ueberlassungUnwirksam := by decide

/-- Form, Name, Gewinn, Meldung, Mitgliedschaft: Jede Voraussetzung zählt. -/
theorem lag_agz_gruendung_faelle :
    lag_agzGruendungFormgerecht true true = true ∧ lag_agzGruendungFormgerecht false true = false ∧ lag_agzGruendungFormgerecht true false = false ∧
    lag_agzName true false true = true ∧ lag_agzName false true true = true ∧ lag_agzName false false true = false ∧ lag_agzName true true false = false ∧
    lag_agzOhneGewinnzweck false true = true ∧ lag_agzOhneGewinnzweck true true = false ∧ lag_agzOhneGewinnzweck false false = false ∧
    lag_agzMeldungVollstaendig true true true true true true = true ∧ lag_agzMeldungVollstaendig false true true true true true = false ∧
    lag_agzMeldungVollstaendig true false true true true true = false ∧ lag_agzMeldungVollstaendig true true false true true true = false ∧
    lag_agzMeldungVollstaendig true true true false true true = false ∧ lag_agzMeldungVollstaendig true true true true false true = false ∧
    lag_agzMeldungVollstaendig true true true true true false = false ∧
    lag_agzMitteilungspflicht true false = true ∧ lag_agzMitteilungspflicht false true = true ∧ lag_agzMitteilungspflicht false false = false ∧
    lag_agzMitgliedZulaessig true false = nein ∧ lag_agzMitgliedZulaessig false true = nein ∧ lag_agzMitgliedZulaessig false false = offen ∧
    lag_kleinAgzMitglied true = offen ∧ lag_kleinAgzMitglied false = nein ∧
    lag_agzRechtsform true .gesbr = ja ∧ lag_agzRechtsform true .offeneGesellschaft = nein ∧ lag_agzRechtsform false .offeneGesellschaft = ja ∧
    lag_agzRechtsform false .juristischePerson = ja ∧ lag_agzRechtsform false .gesbr = offen ∧ lag_agzRechtsform false .sonstige = offen := by decide

/-- Dienstschein, Weisungen, Benachteiligung, Verbote und Stehzeit. -/
theorem lag_agz_arbeit_faelle :
    lag_agzDienstschein false true false = true ∧ lag_agzDienstschein true true false = false ∧ lag_agzDienstschein true true true = true ∧
    lag_agzDienstschein false false true = false ∧
    lag_kleinAgzWeisung true = ja ∧ lag_kleinAgzWeisung false = offen ∧
    lag_kleinAgzBenachteiligung true true = nein ∧ lag_kleinAgzBenachteiligung true false = offen ∧ lag_kleinAgzBenachteiligung false true = offen ∧
    lag_agzHaftungsausschluss true = nein ∧ lag_agzHaftungsausschluss false = offen ∧
    lag_agzStreikVerbot true false = true ∧ lag_agzStreikVerbot false true = true ∧ lag_agzStreikVerbot false false = false ∧
    lag_agzAusschlussWirksam true = nein ∧ lag_agzAusschlussWirksam false = offen ∧
    lag_agzStehzeit true 10 40 = some 40 ∧ lag_agzStehzeit true 40 40 = some 40 ∧ lag_agzStehzeit true 41 40 = none ∧ lag_agzStehzeit false 10 40 = none ∧
    lag_agzLehrlingsausbildung true = nein ∧ lag_agzLehrlingsausbildung false = offen := by decide

/-- Gleichbehandlung, Regress, Arbeitnehmerschutz und Arbeitszeit. -/
theorem lag_agz_pflichten_faelle :
    lag_agzMitgliedArbeitgeber .auswahl = ja ∧ lag_agzMitgliedArbeitgeber .arbeitsbedingung = ja ∧ lag_agzMitgliedArbeitgeber .beendigungZuteilung = ja ∧
    lag_agzMitgliedArbeitgeber .beendigungArbeitsverhaeltnis = offen ∧
    lag_agzAbhilfe false true false = true ∧ lag_agzAbhilfe false false true = true ∧ lag_agzAbhilfe false false false = false ∧ lag_agzAbhilfe true true true = false ∧
    lag_agzAnfechtungDiskriminierung true true = ja ∧ lag_agzAnfechtungDiskriminierung true false = offen ∧ lag_agzAnfechtungDiskriminierung false true = offen ∧
    lag_agzRegress 100 20 = 120 ∧
    lag_agzWohlfahrt true nein = ja ∧ lag_agzWohlfahrt true ja = nein ∧ lag_agzWohlfahrt false nein = offen ∧
    lag_agzSchutzpflichtMitglied true = ja ∧ lag_agzSchutzpflichtMitglied false = offen ∧
    lag_agzArbeitszeitRegel true true true = true ∧ lag_agzArbeitszeitRegel false true true = false ∧ lag_agzArbeitszeitRegel true false true = false ∧
    lag_agzArbeitszeitRegel true true false = false ∧
    lag_agzZuteilungBeenden false true false true = true ∧ lag_agzZuteilungBeenden false false true true = true ∧ lag_agzZuteilungBeenden false false false true = false ∧
    lag_agzZuteilungBeenden true true true true = false ∧ lag_agzZuteilungBeenden false true true false = false := by decide

/-- Der vierzehnte Tag ist ein Werktag: erst am fünfzehnten ist es zu spät. -/
theorem lag_agz_vierzehn_tage :
    lag_agzAenderungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ ja = ja ∧ lag_agzAenderungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ ja = nein ∧
    lag_kleinAgzAnfechtung true ⟨2027, 6, 8⟩ ⟨2027, 6, 22⟩ = ja ∧ lag_kleinAgzAnfechtung true ⟨2027, 6, 8⟩ ⟨2027, 6, 23⟩ = nein := by decide +kernel

end AustrianLawLean.LAG.Arbeitgeberzusammenschluss
