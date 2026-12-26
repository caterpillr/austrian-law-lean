import AustrianLawLean.SpaltG.Vorbereitung
import AustrianLawLean.SpaltG.Glaeubiger
import AustrianLawLean.GmbHG.Stammeinlagen61

/-!
# Spaltung zur Aufnahme und Übergangsrecht (§§ 17 und 19 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 17 (`NOR40130173`), § 19 (`NOR40248524`).

* **Zur Aufnahme** heißt: Ein Teil des Unternehmens geht nicht an eine neue Gesellschaft, sondern an eine, die es schon gibt.
* **Statt des Plans** schließen die Gesellschaften einen Vertrag beim Notar. Er muss spätestens bei der Anmeldung fertig sein.
* **Sinkt das Kapital der alten Gesellschaft,** muss sie zuerst eine ordentliche Kapitalherabsetzung durchführen.
* **Gehört die alte Gesellschaft ganz der übernehmenden,** braucht es keinen Beschluss in der alten Gesellschaft.
* **Welche Fassung gilt,** hängt bei jeder Änderung an einem anderen Tag.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **VwGH Ro 2025/07/0002** (22. April 2026): Auch bei der Abspaltung zur Aufnahme geht das Vermögen von selbst über, und zwar so, wie es der Vertrag zuordnet. Die alte Gesellschaft bleibt bestehen. Deshalb ist im Vertrag nachzusehen, bei wem ein Recht jetzt liegt. Bilanzen, auf die er verweist, gehören dazu.
* **VwGH 2011/07/0221** (22. März 2012): Die Spaltung zur Aufnahme ist »auch eine Teilverschmelzung«. Darum gilt für die übernehmende Gesellschaft das Recht der Verschmelzung (Z 5 Satz 1).
* **VwGH 2012/07/0102** (28. Mai 2015): Eine Vollmacht, die die übertragende Gesellschaft ihrem Anwalt gegeben hat, erlischt durch die Spaltung zur Aufnahme nicht.
* **OGH 1 Ob 93/16g** (21. Juni 2016) betrifft eine Spaltung zur Aufnahme; es ging um Anleihen (`SpaltG.Glaeubiger`).

Zum Verzicht, zur Unterrichtung und zur Wartezeit nach Z 5 und Z 7 fand sich keine Entscheidung.

**Materialien** (1252 BlgNR XXIV. GP, Erläuterungen zu BGBl. I Nr. 53/2011): Z 3a verlangt eine ‚aktienrechtliche Sacheinlagenprüfung‘. Bei Z 7 genügt auch ‚ein indirektes Halten der Beteiligung‘.

## Befunde

* **Verweis ohne Gesetz** (`site/fehler/spaltg-17-z-3a-verweis-ohne-gesetz.md`): § 17 Z 3a nennt die §§ 25, 26, 27, 42 und 44, sagt aber nicht, aus welchem Gesetz. Das Spaltungsgesetz hat nur 19 Paragraphen. Gemeint ist das Aktiengesetz.
* **Eine Stimme genügt gegen den Verzicht** (`SpaltG.Vorbereitung`, `spaltg_verzicht_aller`): Ist eine AG beteiligt, müssen auf Bericht und Prüfung alle Gesellschafter aller Gesellschaften verzichten, auch die der übernehmenden.

## Auslegung

* **§ 17 Z 3a:** Die Paragraphen sind solche des Aktiengesetzes, auch wenn eine GmbH aufnimmt.
* **§ 17 Z 7 Satz 2:** Die Wartezeit läuft für jede Gesellschaft nach ihrer Rechtsform. Ist eine AG und eine GmbH beteiligt, müssen beide Zeiten vorbei sein. Fällt ihr Ende auf einen freien Tag, ist `offen`, ob es sich verschiebt.
* **§ 19 Abs 1:** ‚Nach diesem Zeitpunkt‘ heißt ab dem Beginn des 20. Mai 2006. Ein Beschluss an diesem Tag folgt dem neuen Recht.
* **§ 19 Abs 4, 7 und 8:** Hier fehlt eine Übergangsregel. Das Modell nimmt den Tag, an den die geänderte Regel anknüpft (`massgeblich`).

## Zeitlicher Bereich

`eintragungNachWartezeit` rechnet für Unterlagen ab 1. August 2011, `gesellschafterUnterrichten` für Beschlüsse ab 3. Jänner 2018, weil § 221a AktG im Modell erst ab diesem Tag erfasst ist; davor kein Ergebnis. `zusaetzlicheSicherheit` rechnet für Eintragungen ab 1. August 2010; davor kein Ergebnis. `neueFassung` sagt für jeden Tag, ob schon der neue Text gilt. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p17/t1/satz1: allgemeiner Verweis auf die §§ 2 bis 16; sie stehen in den anderen Modulen zum Spaltungsgesetz.
* @nicht-modelliert p17/z2: bloßer Austausch des Wortes ‚neue Gesellschaft‘ durch ‚übernehmende Gesellschaft‘.
* @nicht-modelliert p17/z5/satz1: Verweis auf das Verschmelzungsrecht für die übernehmende Gesellschaft (`AktG.VerschmelzungEintragung223`, `GmbHG.Verschmelzung96`).
* Der Ablauf der Kapitalherabsetzung (`GmbHG.Kapitalherabsetzung54`) und der Kapitalerhöhung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 19 SpaltG (Spaltung zur Aufnahme: Vertrag beim Notar, Kapitalherabsetzung vorher, Prüfung bei Kapitalerhöhung, zusätzliche Sicherheit, Unterrichtung der eigenen Gesellschafter, kein Beschluss bei Alleinbesitz mit Wartezeit; Übergangsrecht seit 2006) | `spaltg_vertrag`, `spaltg_herabsetzung`, `spaltg_erhoehung`, `spaltg_zusaetzliche_sicherheit`, `spaltg_unterrichtung`, `spaltg_alleinbesitz`, `spaltg_wartezeit`, `spaltg_uebergang`

namespace AustrianLawLean.SpaltG.Aufnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.SpaltG.Spaltungsplan (Art)
open AustrianLawLean.SpaltG.Vorbereitung (ab2011)

/-! ## Vertrag, Kapital, Prüfung (§ 17 Z 1 bis 3a) -/

/-- **§ 17 Z 1:** Stimmen Form und Zeit des Spaltungs- und Übernahmsvertrags? Notariell beurkundet, spätestens am Tag der Anmeldung.
    * @key p17/z1 -/
def vertragFormUndZeit (notariell : Bool) (abschluss anmeldung : KalenderTag) : Bool := notariell && Datum.le abschluss.1 anmeldung.1

/-- **§ 17 Z 3:** Steht das Kapital der Eintragung entgegen? Bei jeder Aufspaltung und bei einer Abspaltung mit herabgesetztem Nennkapital darf erst nach einer ordentlichen Kapitalherabsetzung eingetragen werden. `ausgeschlossen`: Sie fehlt. `nichtGeregelt`: Daran scheitert es nicht; ob sonst alles stimmt, sagt diese Stelle nicht.
    * @key p17/z3 -/
def eintragungNachHerabsetzung (art : Art) (nennkapitalSinkt : Bool) (vorschriftenEingehalten : Wertung) : Ausgang :=
  if art == .aufspaltung || nennkapitalSinkt then notwendigeBedingung vorschriftenEingehalten else .nichtGeregelt

/-- **§ 17 Z 3a:** Muss jemand prüfen, ob das übernommene Vermögen die Kapitalerhöhung deckt? Das kann dieselbe Person sein wie bei der Spaltungsprüfung.
    * @key p17/z3a/satz1
    * @key p17/z3a/satz2 -/
def pruefungNoetig (uebernehmendeErhoehtKapital : Bool) : Ausgang := if uebernehmendeErhoehtKapital then .besteht else .nichtGeregelt

/-! ## Gläubiger, Gesellschafter, Anmeldung (§ 17 Z 4 bis 6) -/

/-- **§ 17 Z 4 mit § 226 AktG:** Kann ein Gläubiger der übertragenden Gesellschaft zusätzlich Sicherheit verlangen? Nur, wenn seine Forderung einer übernehmenden Gesellschaft zugewiesen wird. Meldung in sechs Monaten wie bei einer Verschmelzung, im Frühjahr 2020 wie bei `Glaeubiger.sicherheit`. Eintragung vor August 2010: kein Ergebnis.
    * @key p17/z4 -/
def zusaetzlicheSicherheit (k : Fristkalender) (uebernehmendeSchuldet : Bool) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag) (deckungsmasse : Bool) (gefaehrdet zahlungVerlangbar : Wertung) : Option Ausgang :=
  (Glaeubiger.sicherheitMitHemmung k eintragung veroeffentlichung meldung deckungsmasse gefaehrdet zahlungVerlangbar).map fun a => if uebernehmendeSchuldet then a else .nichtGeregelt

/-- **§ 17 Z 5 Satz 3 mit § 221a Abs 5 Satz 3 AktG:** Muss der Vorstand der übertragenden Gesellschaft ihre eigenen Gesellschafter vor dem Beschluss über eine Änderung bei Vermögen oder Ertrag unterrichten? Es zählt jede wesentliche Änderung bei irgendeiner der beteiligten Gesellschaften, nicht nur bei der eigenen, zwischen der Aufstellung des Vertrags und dem Beschluss. Beschluss vor dem 3. Jänner 2018: kein Ergebnis.
    * @key p17/z5/satz3 -/
def gesellschafterUnterrichten (aufstellung aenderung beschluss : KalenderTag) (wesentlich rechtfertigtAnderesVerhaeltnis : Wertung) : Option Ausgang :=
  AktG.HauptversammlungVerschmelzung221.unterrichtung221a aufstellung aenderung beschluss wesentlich rechtfertigtAnderesVerhaeltnis

/-- Die Anmeldungen bei der Spaltung zur Aufnahme. -/
structure Anmeldungen where
  /-- Alle Vorstandsmitglieder der übertragenden Gesellschaft melden bei ihrem Gericht an. -/
  uebertragende : Bool
  /-- Dort liegen auch die Unterlagen bei. -/
  unterlagenDort : Bool
  /-- Der Vorstand der übernehmenden Gesellschaft meldet bei ihrem Gericht an. -/
  uebernehmende : Bool
  /-- Die Anmeldung der Kapitalerhöhung ist damit verbunden. -/
  erhoehungVerbunden : Bool
  deriving DecidableEq, Repr

/-- **§ 17 Z 6:** Sind die Anmeldungen vollständig?
    * @key p17/z6/satz1
    * @key p17/z6/satz2
    * @key p17/z6/satz3 -/
def anmeldungenVollstaendig (kapitalerhoehung : Bool) (a : Anmeldungen) : Bool := a.uebertragende && a.unterlagenDort && a.uebernehmende && (!kapitalerhoehung || a.erhoehungVerbunden)

/-! ## Alleinbesitz (§ 17 Z 7) -/

/-- **§ 17 Z 7 Satz 1:** Müssen die Gesellschafter der übertragenden Gesellschaft beschließen? Nicht, wenn alle Anteile direkt oder indirekt den übernehmenden Gesellschaften gehören.
    * @key p17/z7/satz1 -/
def beschlussNoetig (alleAnteileBeiUebernehmenden : Bool) : Bool := !alleAnteileBeiUebernehmenden

/-- Wie die Unterlagen zu den Gesellschaftern kommen. -/
inductive Rechtsform where
  /-- AG: ein Monat ab der Veröffentlichung oder Bereitstellung. -/
  | ag
  /-- GmbH: 14 Tage ab der Übersendung. -/
  | gmbh
  deriving DecidableEq, Repr

/-- **§ 17 Z 7 Satz 2:** Steht die Wartezeit am Tag `tag` der Eintragung entgegen, wenn auch in der übernehmenden Gesellschaft niemand abstimmt? Sie läuft für diese Rechtsform ab dem Tag `seit`, an dem die Unterlagen veröffentlicht oder bereitgestellt und, bei der GmbH, übersendet wurden. `ausgeschlossen`: Es ist noch zu früh. `nichtGeregelt`: Die Wartezeit ist vorbei; ob sonst alles stimmt, sagt diese Stelle nicht. Unterlagen vor dem 1. August 2011 oder `tag` vor `seit`: kein Ergebnis.
    * @key p17/z7/satz2 -/
def eintragungNachWartezeit (k : Fristkalender) (r : Rechtsform) (seit tag : KalenderTag) : Option Ausgang :=
  if Datum.lt seit.1 ab2011 || Datum.lt tag.1 seit.1 then none
  else
    let ende := match r with
      | .ag => (seit.1.plusMonate 1).toTag
      | .gmbh => seit.1.toTag + 14
    some (notwendigeBedingung (Wertung.nicht ((GmbHG.Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k ende).rechtzeitig tag.1.toTag)))

/-! ## Übergangsrecht (§ 19) -/

/-- Die Änderungen des Gesetzes seit 2006. -/
inductive Aenderung where
  /-- Abs 1: Mehrheit und Barabfindung (§§ 8, 9, 11). -/
  | uebernahmerecht2006
  /-- Abs 2: Wer die Prüfer bestellt (§ 5). -/
  | pruefer2008
  /-- Abs 3: Plan, Bericht, Unterlagen (§§ 3 bis 8). -/
  | aktienrecht2009
  /-- Abs 4: keine Sicherheit für Gläubiger mit Deckungsmasse (§ 15 Abs 4). -/
  | deckungsmasse2010
  /-- Abs 5: Ediktsdatei, Erleichterungen, Klage auf Sicherheit. -/
  | gesellschaftsrecht2011
  /-- Abs 6: Der Straftatbestand des § 18 fällt weg. -/
  | straftatbestandWeg2016
  /-- Abs 7: Angebot beim Ende der Börsenotierung (§ 12 Abs 3). -/
  | boerse2018
  /-- Abs 8: Die Frist für die Sicherheit läuft ab der Eintragung (§ 15 Abs 2). -/
  | digitalisierung2022
  deriving DecidableEq, Repr

/-- Der Tag, auf den es ankommt. -/
inductive Ereignis where
  | beschluss
  | bestellungDerPruefer
  /-- Einberufung der Versammlung oder, bei der GmbH, Übersendung der Unterlagen. -/
  | einberufungOderUebersendung
  /-- Bereitstellung oder Übersendung der Unterlagen. -/
  | bereitstellung
  | anmeldung
  | eintragung
  /-- Das Verhalten, um das es geht. -/
  | tat
  deriving DecidableEq, Repr

/-- **§ 19:** Welcher Tag entscheidet? Bei den Absätzen 4, 7 und 8 nennt das Gesetz keinen (Lesart).
    * @key p19/abs1/satz1
    * @key p19/abs2
    * @key p19/abs3/satz1
    * @key p19/abs5/satz2 -/
def massgeblich : Aenderung → Ereignis
  | .uebernahmerecht2006 => .beschluss
  | .pruefer2008 => .bestellungDerPruefer
  | .aktienrecht2009 => .einberufungOderUebersendung
  | .gesellschaftsrecht2011 => .bereitstellung
  | .straftatbestandWeg2016 => .tat
  | .boerse2018 => .anmeldung
  | .deckungsmasse2010 | .digitalisierung2022 => .eintragung

/-- **§ 19:** Erster Tag des neuen Rechts.
    * @key p19/abs1/satz1
    * @key p19/abs2
    * @key p19/abs3/satz1
    * @key p19/abs4
    * @key p19/abs5/satz1
    * @key p19/abs6
    * @key p19/abs7
    * @key p19/abs8 -/
def ab : Aenderung → Datum
  | .uebernahmerecht2006 => ⟨2006, 5, 20⟩
  | .pruefer2008 => ⟨2008, 6, 1⟩
  | .aktienrecht2009 => ⟨2009, 8, 1⟩
  | .deckungsmasse2010 => ⟨2010, 8, 1⟩
  | .gesellschaftsrecht2011 => ⟨2011, 8, 1⟩
  | .straftatbestandWeg2016 => ⟨2016, 1, 1⟩
  | .boerse2018 => ⟨2018, 1, 3⟩
  | .digitalisierung2022 => ⟨2022, 12, 1⟩

/-- **§ 19:** Gilt schon der neue Text? `tag` ist der Tag des Ereignisses aus `massgeblich`.
    * @key p19/abs1/satz2
    * @key p19/abs3/satz2
    * @key p19/abs5/satz2 -/
def neueFassung (a : Aenderung) (tag : KalenderTag) : Bool := Datum.le (ab a) tag.1

/-! ## Beispiele und Sätze -/

/-- **§ 17 Z 1:** Der Vertrag muss notariell und spätestens am Tag der Anmeldung geschlossen sein. -/
theorem spaltg_vertrag :
    vertragFormUndZeit true (kt 2026 3 2) (kt 2026 3 2) = true ∧ vertragFormUndZeit true (kt 2026 3 3) (kt 2026 3 2) = false ∧ vertragFormUndZeit false (kt 2026 3 1) (kt 2026 3 2) = false := by
  decide

/-- **§ 17 Z 3:** Bei der Aufspaltung ist die Kapitalherabsetzung immer nötig, bei der Abspaltung nur, wenn das Nennkapital sinkt. -/
theorem spaltg_herabsetzung :
    eintragungNachHerabsetzung .aufspaltung false .nein = .ausgeschlossen ∧ eintragungNachHerabsetzung .abspaltung true .nein = .ausgeschlossen ∧ eintragungNachHerabsetzung .abspaltung false .nein = .nichtGeregelt ∧
    eintragungNachHerabsetzung .aufspaltung true .ja = .nichtGeregelt ∧ eintragungNachHerabsetzung .aufspaltung true .offen = .offen := by
  decide

/-- **§ 17 Z 3a und 6:** Erhöht die übernehmende Gesellschaft ihr Kapital, wird geprüft, und beide Anmeldungen gehören zusammen. -/
theorem spaltg_erhoehung :
    pruefungNoetig true = .besteht ∧ pruefungNoetig false = .nichtGeregelt ∧ anmeldungenVollstaendig true ⟨true, true, true, false⟩ = false ∧ anmeldungenVollstaendig false ⟨true, true, true, false⟩ = true ∧
    anmeldungenVollstaendig true ⟨true, true, true, true⟩ = true ∧ anmeldungenVollstaendig false ⟨false, true, true, true⟩ = false ∧ anmeldungenVollstaendig false ⟨true, false, true, true⟩ = false ∧ anmeldungenVollstaendig false ⟨true, true, false, true⟩ = false := by
  decide

/-- **§ 17 Z 4:** Eingetragen am 2. März 2026: Wer jetzt die übernehmende Gesellschaft als Schuldnerin hat, kann sich bis 2. September 2026 melden. -/
theorem spaltg_zusaetzliche_sicherheit :
    zusaetzlicheSicherheit (argKalender .offen) true (kt 2026 3 2) none (kt 2026 9 2) false .ja .nein = some .besteht ∧ zusaetzlicheSicherheit (argKalender .offen) true (kt 2026 3 2) none (kt 2026 9 3) false .ja .nein = some .ausgeschlossen ∧
    zusaetzlicheSicherheit (argKalender .offen) false (kt 2026 3 2) none (kt 2026 9 2) false .ja .nein = some .nichtGeregelt ∧ zusaetzlicheSicherheit (argKalender .offen) true (kt 2026 3 2) none (kt 2026 9 2) true .ja .nein = some .ausgeschlossen := by
  decide +kernel

/-- **§ 17 Z 5 Satz 3:** Der Vertrag ist vom 2. März 2026, der Beschluss vom 30. April. Verliert die übernehmende Gesellschaft am 1. April viel Geld, muss der Vorstand der übertragenden das seinen eigenen Gesellschaftern sagen. Früheres und Unwesentliches muss er nach dieser Stelle nicht berichten. -/
theorem spaltg_unterrichtung :
    let u := fun aenderung => gesellschafterUnterrichten (kt 2026 3 2) aenderung (kt 2026 4 30)
    u (kt 2026 4 1) .ja .nein = some .besteht ∧ u (kt 2026 4 1) .nein .ja = some .besteht ∧ u (kt 2026 4 1) .nein .nein = some .nichtGeregelt ∧ u (kt 2026 4 1) .offen .nein = some .offen ∧ u (kt 2026 3 1) .ja .nein = some .nichtGeregelt ∧
    gesellschafterUnterrichten (kt 2017 12 1) (kt 2017 12 15) (kt 2018 1 2) .ja .nein = none ∧ gesellschafterUnterrichten (kt 2017 12 1) (kt 2017 12 15) (kt 2018 1 3) .ja .nein = some .besteht := by
  decide +kernel

/-- **§ 17 Z 7 Satz 1:** Gehört die alte Gesellschaft ganz den übernehmenden, braucht es dort keinen Beschluss. -/
theorem spaltg_alleinbesitz : beschlussNoetig true = false ∧ beschlussNoetig false = true := by
  decide

/-- **§ 17 Z 7 Satz 2:** Sind die Unterlagen seit 2. März 2026 da, ist die Wartezeit bei der AG am 3. April vorbei, bei der GmbH am 17. März. Endet sie an einem freien Tag, bleibt der nächste Tag offen. -/
theorem spaltg_wartezeit :
    let w := eintragungNachWartezeit (argKalender .offen)
    w .ag (kt 2026 3 2) (kt 2026 4 2) = some .ausgeschlossen ∧ w .ag (kt 2026 3 2) (kt 2026 4 3) = some .nichtGeregelt ∧ w .gmbh (kt 2026 3 2) (kt 2026 3 16) = some .ausgeschlossen ∧ w .gmbh (kt 2026 3 2) (kt 2026 3 17) = some .nichtGeregelt ∧
    w .gmbh (kt 2026 3 7) (kt 2026 3 21) = some .ausgeschlossen ∧ w .gmbh (kt 2026 3 7) (kt 2026 3 23) = some .offen ∧ w .gmbh (kt 2026 3 7) (kt 2026 3 24) = some .nichtGeregelt ∧
    w .ag (kt 2011 7 31) (kt 2011 10 3) = none ∧ w .ag (kt 2011 8 1) (kt 2011 10 3) = some .nichtGeregelt ∧ w .ag (kt 2026 3 2) (kt 2026 3 1) = none ∧ w .ag (kt 2026 3 2) (kt 2026 3 2) = some .ausgeschlossen := by
  decide +kernel

/-- **§ 19:** Für jede Änderung gilt am Tag davor das alte und am ersten Tag das neue Recht. -/
theorem spaltg_uebergang :
    neueFassung .uebernahmerecht2006 (kt 2006 5 19) = false ∧ neueFassung .uebernahmerecht2006 (kt 2006 5 20) = true ∧ neueFassung .pruefer2008 (kt 2008 5 31) = false ∧ neueFassung .pruefer2008 (kt 2008 6 1) = true ∧
    neueFassung .aktienrecht2009 (kt 2009 7 31) = false ∧ neueFassung .aktienrecht2009 (kt 2009 8 1) = true ∧ neueFassung .deckungsmasse2010 (kt 2010 7 31) = false ∧ neueFassung .deckungsmasse2010 (kt 2010 8 1) = true ∧
    neueFassung .gesellschaftsrecht2011 (kt 2011 7 31) = false ∧ neueFassung .gesellschaftsrecht2011 (kt 2011 8 1) = true ∧ neueFassung .straftatbestandWeg2016 (kt 2015 12 31) = false ∧ neueFassung .straftatbestandWeg2016 (kt 2016 1 1) = true ∧
    neueFassung .boerse2018 (kt 2018 1 2) = false ∧ neueFassung .boerse2018 (kt 2018 1 3) = true ∧ neueFassung .digitalisierung2022 (kt 2022 11 30) = false ∧ neueFassung .digitalisierung2022 (kt 2022 12 1) = true ∧
    [Aenderung.uebernahmerecht2006, .pruefer2008, .aktienrecht2009, .deckungsmasse2010, .gesellschaftsrecht2011, .straftatbestandWeg2016, .boerse2018, .digitalisierung2022].map massgeblich =
      [.beschluss, .bestellungDerPruefer, .einberufungOderUebersendung, .eintragung, .bereitstellung, .tat, .anmeldung, .eintragung] := by
  decide

end AustrianLawLean.SpaltG.Aufnahme
