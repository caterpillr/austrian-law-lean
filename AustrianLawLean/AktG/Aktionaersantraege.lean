import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.AktG.Grundzuege

/-!
# Aktiengesellschaft: Anträge der Aktionäre zur Hauptversammlung (§§ 109 und 110 AktG)

Aktionäre mit zusammen 5 % können Punkte auf die Tagesordnung setzen lassen (§ 109), Aktionäre mit 1 % einer börsenotierten Gesellschaft zu jedem Punkt
**Beschlussvorschläge** ins Netz stellen lassen (§ 110). Das Modul prüft Anteil, Haltedauer, Form und Fristen und die Gründe, aus denen die Gesellschaft
ablehnen darf. **Textform** ist eine lesbare Erklärung ohne Unterschrift (etwa E-Mail, § 13 Abs 2).

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 109 (`NOR40130143`), § 110 (`NOR40277160`). § 109 gilt seit 1. August 2011, § 110 seit 30. Juni 2026; davor `none`. § 110 Abs 2 gilt nach § 262 Abs 48 für Hauptversammlungen nach dem 31. Dezember 2026: `beilage110` nimmt den Tag der Versammlung.

Zitate:
* **§ 109 AktG:**
  * § 109 Abs 1 Satz 1: „Aktionäre, deren Anteile zusammen fünf vom Hundert des Grundkapitals erreichen, können schriftlich verlangen, dass Punkte auf die Tagesordnung der nächsten Hauptversammlung gesetzt und bekannt gemacht werden.“
  * § 109 Abs 1 Satz 2: „Jedem Tagesordnungspunkt muss ein Beschlussvorschlag samt Begründung beiliegen.“
  * § 109 Abs 1 Satz 3: „Die Satzung kann dieses Recht an eine weniger strenge Form oder an den Besitz eines geringeren Anteils am Grundkapital knüpfen.“
  * § 109 Abs 1 Satz 4: „Die Antragsteller müssen seit mindestens drei Monaten vor Antragstellung Inhaber der Aktien sein.“
  * § 109 Abs 2 Satz 1: „Ein Verlangen gemäß Abs. 1 ist beachtlich, wenn es der Gesellschaft spätestens am 21. Tag vor einer ordentlichen Hauptversammlung (§ 104), ansonsten spätestens am 19. Tag vor der Hauptversammlung zugeht.“
  * § 109 Abs 2 Satz 2: „Wenn ein solches Verlangen nicht so rechtzeitig bei der Gesellschaft einlangt, dass es in die ursprüngliche Tagesordnung aufgenommen werden kann, genügt es, wenn die ergänzte Tagesordnung spätestens am 14. Tag vor der Hauptversammlung in derselben Weise bekannt gemacht wird wie die ursprüngliche Tagesordnung.“
  * § 109 Abs 2 Satz 3: „Eine börsenotierte Gesellschaft hat die Bekanntmachung gemäß § 107 Abs. 3 jedoch spätestens am zweiten Werktag nach dem im ersten Satz bezeichneten Fristende vorzunehmen und die ergänzte Tagesordnung samt Begründung ab diesem Tag auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich zu machen.“
  * § 109 Abs 2 Satz 4: „Im Übrigen gilt § 108 Abs. 3 bis 5 sinngemäß.“
* **§ 110 AktG:**
  * § 110 Abs 1 Satz 1: „In einer börsenotierten Gesellschaft können Aktionäre, deren Anteile zusammen eins vom Hundert des Grundkapitals erreichen, der Gesellschaft zu jedem Punkt der Tagesordnung in Textform Vorschläge zur Beschlussfassung übermitteln und verlangen, dass diese Vorschläge zusammen mit den Namen der betreffenden Aktionäre, der anzuschließenden Begründung und einer allfälligen Stellungnahme des Vorstands oder des Aufsichtsrats auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zugänglich gemacht werden.“
  * § 110 Abs 1 Satz 2: „Die Satzung kann dieses Recht an den Besitz eines geringeren Anteils am Grundkapital knüpfen.“
  * § 110 Abs 1 Satz 3: „Das Verlangen ist beachtlich, wenn es der Gesellschaft spätestens am siebenten Werktag vor der Hauptversammlung zugeht.“
  * § 110 Abs 1 Satz 4: „Die Gesellschaft muss dem Verlangen spätestens am zweiten Werktag nach Zugang entsprechen, sofern nicht ein Fall des Abs. 4 vorliegt.“
  * § 110 Abs 1 Satz 5: „§ 108 Abs. 4 letzter Satz gilt sinngemäß.“
  * § 110 Abs 2 Satz 1: „Bei einem Vorschlag zur Wahl eines Aufsichtsratsmitglieds tritt an die Stelle der Begründung die Erklärung der vorgeschlagenen Person gemäß § 87 Abs. 2.“
  * § 110 Abs 2 Satz 2: „In Gesellschaften, auf die § 86 Abs. 6a oder 7 anzuwenden ist, hat die Gesellschaft zusätzlich anzugeben, wie viele der Sitze im Aufsichtsrat mindestens jeweils von Frauen und Männern besetzt sein müssen, um das Mindestanteilsgebot gemäß § 86 Abs. 6a oder 7 zu erfüllen und ob ein Widerspruch gemäß § 86 Abs. 9 erhoben wurde.“
  * § 110 Abs 3 Satz 1: „Die Gesellschaft muss für die Übermittlung von Beschlussvorschlägen von Aktionären zumindest einen elektronischen Kommunikationsweg eröffnen, für den nur solche formalen Anforderungen vorgesehen werden dürfen, die für die Identifizierbarkeit der Aktionäre und die Feststellung des Inhalts des Beschlussvorschlags notwendig und angemessen sind.“
  * § 110 Abs 3 Satz 2: „Sofern die Satzung keinen anderen solchen Kommunikationsweg vorsieht, ist jedenfalls die Übermittlung von Beschlussvorschlägen per Telefax zulässig.“
  * § 110 Abs 4 Satz 1: „Ein Beschlussvorschlag muss nicht auf der Internetseite zugänglich gemacht werden, wenn“
  * § 110 Abs 4 Z 1: „er keine Begründung enthält oder die Erklärung nach § 87 Abs. 2 fehlt,“
  * § 110 Abs 4 Z 2: „er zu einem gesetz- oder satzungswidrigen Beschluss der Hauptversammlung führen würde,“
  * § 110 Abs 4 Z 3: „ein auf denselben Sachverhalt gestützter gleichsinniger Vorschlag bereits gemäß Abs. 1 zugänglich gemacht wurde,“
  * § 110 Abs 4 Z 4: „er den objektiven Tatbestand der üblen Nachrede (§ 111 StGB) oder der Beleidigung (§ 115 StGB) erfüllt oder sich der Vorstand durch das Zugänglichmachen strafbar machen würde, oder“
  * § 110 Abs 4 Z 5: „die Aktionäre zu erkennen geben, dass sie an der Hauptversammlung nicht teilnehmen und sich nicht vertreten lassen werden.“
  * § 110 Abs 4 Schlussteil Satz 1: „Die Begründung muss nicht zugänglich gemacht werden, wenn sie insgesamt mehr als 5 000 Schriftzeichen umfasst oder soweit sie einen Tatbestand im Sinn der Z 4 erfüllt.“
  * § 110 Abs 4 Schlussteil Satz 2: „Übermitteln mehrere Aktionäre Beschlussvorschläge zu demselben Punkt der Tagesordnung, so kann der Vorstand die Vorschläge und ihre Begründungen zusammenfassen.“
  * § 110 Abs 5 Satz 1: „Die Satzung einer nicht börsenotierten Gesellschaft kann bestimmen, dass Beschlussvorschläge von Aktionären vor der Hauptversammlung bekannt gemacht werden.“
  * § 110 Abs 5 Satz 2: „Soweit keine abweichenden Bestimmungen getroffen werden, gelten dafür die Abs. 1 bis 4 sinngemäß.“
  * § 110 Abs 6: „Die Gesellschaft haftet nicht für Schäden, die allein aus der Tatsache der Bekanntmachung von Beschlussvorschlägen von Aktionären entstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §109‘ keine Treffer, ‚AktG §110‘ zwei:

* **OGH RS0118806** (5Ob262/02v) und **RS0049364** (6Ob245/60), Normenzeile § 110: betreffen § 110 der früheren Zählung (Legitimationsübertragung,
  Depotstimmrecht). Nicht für den heutigen § 110 verwendet.

Zum heutigen § 109 und § 110 wurde nichts gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `antragsrecht109`: § 109 Abs 1 verlangt drei Monate vor Antragstellung; anders als § 105 Abs 3 (Einberufungsverlangen) verlangt er kein Halten bis zur Entscheidung.
* `ergaenzteTagesordnungEnde109`: Ist die Zugangsfrist selbst offen, liegen zwischen beiden Lesarten nur Sonn- und Feiertage. ‚Der zweite Werktag nach dem im ersten Satz
  bezeichneten Fristende‘ ist darum in beiden derselbe Tag (`ergaenzung_feiertag109`).
* `vorschlagBeachtlich110`: § 110 Abs 1 spricht von Aktionären mit 1 % und verlangt keine Haltedauer; der Zeitpunkt des Anteilsbesitzes ist nicht genannt.

## Befunde

* **Tagesordnung: 5 % und drei Monate (`antragsrecht_wie_grundzuege109`, `schwelle_beispiele109`).** Die Satzung kann die Schwelle nur senken.
* **Rechtzeitig nur bis 21 bzw. 19 Tage vorher (`zugang_grenze109`).** Jeder Punkt braucht Vorschlag und Begründung.
* **Beschlussvorschläge: 1 % und sieben Werktage (`vorschlag_grenze110`).**
* **Die Gesellschaft darf nur aus genannten Gründen ablehnen (`gruende_beispiele110`):** Eine zu lange Begründung entfällt, der Vorschlag bleibt.

**Annahmen:** (1) Der Anteil und die Haltedauer sind festgestellt. (2) Ob ein Vorschlag rechtswidrig oder ehrverletzend ist, ist eine Wertung als Eingabe (§§ 111, 115 StGB, `StGB/Ehre`).

## Nicht modelliert

* Die Berechtigungsnachweise (§ 10a), Form und Inhalt der Bekanntmachung und frühere Fassungen der §§ 109 und 110.
* @nicht-modelliert p110/abs3/satz1: Maßstab, dass nur notwendige und angemessene Formerfordernisse zulässig sind; ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109–110 AktG | `schwelle_beispiele109`, `zugang_grenze109`, `ergaenzung_beispiele109`, `vorschlag_grenze110`, `gruende_beispiele110`

namespace AustrianLawLean.AktG.Aktionaersantraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag fassungHV2009 versammlungen2027 tagVorVersammlung werktagVor werktagNach)

/-- Beginn der gelesenen Fassung des § 109. -/
def fassung109 : Datum := ⟨2011, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 110. -/
def fassung110 : Datum := ⟨2026, 6, 30⟩

/-! ## Punkte auf die Tagesordnung (§ 109) -/

/-- Die Schwelle in Promille: das Gesetz, oder ein geringerer Anteil nach der Satzung (eine höhere Satzungszahl wirkt nicht). -/
def schwellePromille (gesetzPromille : Nat) (satzungPromille : Option Nat) : Nat :=
  match satzungPromille with
  | some s => min s gesetzPromille
  | none => gesetzPromille

/-- **§ 109 Abs 1:** Haben die Antragsteller genug Anteile (Gesetz 5 %, Satzung weniger) und seit mindestens drei Monaten? Für die gesetzliche Schwelle dieselbe
    Antwort wie `Grundzuege.einberufungVerlangen`.
    * @key p109/abs1/satz1
    * @key p109/abs1/satz3
    * @key p109/abs1/satz4 -/
def antragsrecht109 (anteil grundkapital besitzMonate : Nat) (satzungPromille : Option Nat) : Bool :=
  decide (0 < grundkapital) && decide (grundkapital * schwellePromille 50 satzungPromille ≤ 1000 * anteil) && decide (3 ≤ besitzMonate)

/-- **§ 109 Abs 1 und 2:** Ist das Verlangen beachtlich? Form (schriftlich oder die weniger strenge Satzungsform), Beschlussvorschlag samt Begründung je Punkt,
    Anteil und Haltedauer, und Zugang spätestens am 21. (ordentliche Versammlung) oder 19. Tag davor.
    * @key p109/abs1/satz1
    * @key p109/abs1/satz2
    * @key p109/abs2/satz1 -/
def verlangenBeachtlich109 (k : Fristkalender) (tag : Datum) (anteil grundkapital besitzMonate : Nat) (satzungPromille : Option Nat)
    (formErfuellt jederPunktMitVorschlagUndBegruendung : Bool) (zugang hv : Nat) (ordentlich : Bool) : Option Wertung :=
  seitTag fassung109 tag (
    if !(antragsrecht109 anteil grundkapital besitzMonate satzungPromille && formErfuellt && jederPunktMitVorschlagUndBegruendung) then .nein
    else (tagVorVersammlung k (if ordentlich then 21 else 19) hv).rechtzeitig zugang)

/-- **§ 109 Abs 2 Satz 2 und 3:** Bis wann muss die ergänzte Tagesordnung bekannt gemacht sein? Börsennotiert: am zweiten Werktag nach dem Ende der
    Zugangsfrist (mit Begründung auch im Netz ab diesem Tag); sonst am 14. Tag vor der Versammlung.
    * @key p109/abs2/satz2
    * @key p109/abs2/satz3 -/
def ergaenzteTagesordnungEnde109 (k : Fristkalender) (tag : Datum) (hv : Nat) (boersenotiert ordentlich : Bool) : Option Ende :=
  seitTag fassung109 tag (
    if boersenotiert then
      let e := tagVorVersammlung k (if ordentlich then 21 else 19) hv
      Ende.aus (werktagNach 2 e.frueh) (werktagNach 2 e.spaet)
    else tagVorVersammlung k 14 hv)

/-- Was für die ergänzte Tagesordnung sinngemäß nach § 108 Abs 3 bis 5 gilt. -/
structure Ergaenzung109 where
  /-- Abs 3: Unterlagen zur Einsicht oder im Netz. -/
  auflegen : List AustrianLawLean.AktG.EinberufungFristen.Unterlage108
  /-- Abs 4: zusätzlich auf der Internetseite der börsennotierten Gesellschaft. -/
  netz : List AustrianLawLean.AktG.EinberufungFristen.Unterlage108
  /-- Abs 5: Abschrift auf Verlangen (nicht börsennotiert). -/
  abschrift : Ausgang
  deriving DecidableEq, Repr

/-- **§ 109 Abs 2 Satz 4:** Für die ergänzte Tagesordnung gilt im Übrigen § 108 Abs 3 bis 5 sinngemäß: die Unterlagen (Abs 3), bei Börsenotierung die
    Internetseite (Abs 4) und sonst die Abschrift auf Verlangen (Abs 5). Die Fassung des § 108 gilt seit 30. Juni 2026; davor `none`.
    * @key p109/abs2/satz4 -/
def unterlagenErgaenzung109 (tag : Datum) (boersenotiert ordentlich vertragZurZustimmung verlangt imNetzZugaenglich : Bool) : Option Ergaenzung109 :=
  (AustrianLawLean.AktG.EinberufungFristen.internetUnterlagen108Abs4 tag boersenotiert ordentlich vertragZurZustimmung).bind fun netz =>
    (AustrianLawLean.AktG.EinberufungFristen.abschriftPflicht108 tag boersenotiert verlangt imNetzZugaenglich).map fun abschrift =>
      ⟨AustrianLawLean.AktG.EinberufungFristen.unterlagen108Abs3 ordentlich vertragZurZustimmung, netz, abschrift⟩

/-! ## Beschlussvorschläge (§ 110) -/

/-- **§ 110 Abs 1 Satz 1 bis 3, Abs 5:** Ist der Vorschlag zu einem Tagesordnungspunkt beachtlich? Börsennotiert (sonst nur bei Satzungsbestimmung, Abs 5), 1 %
    (Satzung weniger), Textform, Zugang spätestens am siebenten Werktag vor der Versammlung. Bei der nicht börsennotierten Gesellschaft gelten die Abs 1 bis 4
    nur, ‚soweit keine abweichenden Bestimmungen getroffen werden‘: Trifft die Satzung eine, entscheidet ihr Inhalt; `abweichung` ist dann das Ergebnis nach der
    Satzung (`none`: keine abweichende Bestimmung). Bei Börsennotierung bleibt `abweichung` ohne Wirkung.
    * @key p110/abs1/satz1
    * @key p110/abs1/satz2
    * @key p110/abs1/satz3
    * @key p110/abs5/satz1
    * @key p110/abs5/satz2 -/
def vorschlagBeachtlich110 (tag : Datum) (boersenotiert satzungSiehtBekanntmachungVor : Bool) (abweichung : Option Wertung) (anteil grundkapital : Nat)
    (satzungPromille : Option Nat) (textform : Bool) (zugang hv : Nat) : Option Wertung :=
  seitTag fassung110 tag (
    let regel := Wertung.ofBool (decide (0 < grundkapital) && decide (grundkapital * schwellePromille 10 satzungPromille ≤ 1000 * anteil) && textform
      && decide (zugang ≤ werktagVor 7 hv))
    if boersenotiert then regel
    else if !satzungSiehtBekanntmachungVor then .nein
    else abweichung.getD regel)

/-- **§ 110 Abs 1 Satz 4 und 5:** Spätester Tag des Zugänglichmachens (zweiter Werktag nach Zugang) und Ende des Zeitraums, in dem er im Netz bleibt (ein Monat
    nach der Versammlung, § 108 Abs 4).
    * @key p110/abs1/satz4
    * @key p110/abs1/satz5 -/
def zugaenglichZeitraum110 (tag : Datum) (zugang : Nat) (versammlung : Datum) : Option (Nat × Datum) :=
  seitTag fassung110 tag (werktagNach 2 zugang, Datum.plusMonate versammlung 1)

/-- Was ein Vorschlag nach § 110 Abs 1 und 2 begleiten muss. -/
inductive Beilage110 where
  | begruendung
  | erklaerungDerVorgeschlagenen
  /-- Von der Gesellschaft: Mindestsitze von Frauen und Männern und ein Widerspruch nach § 86 Abs 9. -/
  | mindestsitzeUndWiderspruch
  deriving DecidableEq, Repr

/-- **§ 110 Abs 2:** Bei der Wahl eines Aufsichtsratsmitglieds tritt die Erklärung nach § 87 Abs 2 an die Stelle der Begründung; in Gesellschaften mit
    Mindestanteilsgebot gibt die Gesellschaft zusätzlich Mindestsitze und Widerspruch an. `versammlung` ist der Tag der Hauptversammlung: Abs 2 gilt für
    Versammlungen nach dem 31. Dezember 2026 (§ 262 Abs 48), davor `none`.
    * @key p110/abs2/satz1
    * @key p110/abs2/satz2 -/
def beilage110 (versammlung : Datum) (wahlAufsichtsrat mindestanteilsgebot : Bool) : Option (List Beilage110) :=
  seitTag versammlungen2027 versammlung (
    if wahlAufsichtsrat then
      [.erklaerungDerVorgeschlagenen] ++ (if mindestanteilsgebot then [.mindestsitzeUndWiderspruch] else [])
    else [.begruendung])

/-- **§ 110 Abs 3 Satz 2:** Ist die Übermittlung per Telefax jedenfalls zulässig? Wenn die Satzung keinen anderen elektronischen Weg vorsieht.
    * @key p110/abs3/satz2 -/
def telefaxZulaessig110 (tag : Datum) (satzungSiehtAnderenWegVor : Bool) : Option Ausgang :=
  seitTag fassung110 tag (if satzungSiehtAnderenWegVor then .nichtGeregelt else .besteht)

/-- **§ 110 Abs 4 Z 1 bis 5:** Muss ein Vorschlag nicht zugänglich gemacht werden? Ein Grund genügt: fehlende Begründung oder Erklärung (Z 1), Gesetz- oder
    Satzungswidrigkeit (Z 2), bereits zugänglich gemachter gleichsinniger Vorschlag (Z 3), üble Nachrede, Beleidigung oder Strafbarkeit des Vorstands (Z 4),
    erkennbares Fernbleiben (Z 5).
    * @key p110/abs4/satz1
    * @key p110/abs4/z1
    * @key p110/abs4/z2
    * @key p110/abs4/z3
    * @key p110/abs4/z4
    * @key p110/abs4/z5 -/
def nichtZugaenglichZuMachen110 (tag : Datum) (begruendungOderErklaerungFehlt : Bool)
    (rechtswidrigerBeschluss gleichsinnigBereitsZugaenglich ehrverletzendOderStrafbar nimmtNichtTeil : Wertung) : Option Wertung :=
  seitTag fassung110 tag (
    Wertung.oder (if begruendungOderErklaerungFehlt then .ja else .nein)
      (Wertung.oder rechtswidrigerBeschluss (Wertung.oder gleichsinnigBereitsZugaenglich (Wertung.oder ehrverletzendOderStrafbar nimmtNichtTeil))))

/-- **§ 110 Abs 4 Schlussteil Satz 1:** Muss die **Begründung** nicht zugänglich gemacht werden? Bei mehr als 5 000 Schriftzeichen insgesamt ja; sonst, soweit
    sie einen Tatbestand der Z 4 erfüllt (dann nur dieser Teil). Der Vorschlag selbst bleibt davon unberührt.
    * @key p110/abs4/s1/satz1 -/
def begruendungNichtZugaenglich110 (tag : Datum) (schriftzeichen : Nat) (begruendungErfuelltZ4 : Wertung) : Option Wertung :=
  seitTag fassung110 tag (if 5000 < schriftzeichen then .ja else begruendungErfuelltZ4)

/-- **§ 110 Abs 4 Schlussteil Satz 2:** Darf der Vorstand mehrere Vorschläge zum selben Punkt zusammenfassen?
    * @key p110/abs4/s1/satz2 -/
def zusammenfassenErlaubt110 (tag : Datum) (mehrereZumSelbenPunkt : Bool) : Option Ausgang :=
  seitTag fassung110 tag (if mehrereZumSelbenPunkt then .besteht else .nichtGeregelt)

/-- **§ 110 Abs 6:** Haftet die Gesellschaft für Schäden, die allein aus der Tatsache der Bekanntmachung entstehen? Nein.
    * @key p110/abs6 -/
def haftungFuerBekanntmachung110 (tag : Datum) (schadenAlleinAusBekanntmachung : Bool) : Option Ausgang :=
  seitTag fassung110 tag (if schadenAlleinAusBekanntmachung then .ausgeschlossen else .nichtGeregelt)

/-! ## Sätze -/

/-- **Dieselbe Antwort wie die Grundzüge:** ohne Satzungsschwelle ist `antragsrecht109` die Prüfung `Grundzuege.einberufungVerlangen` (5 % und drei Monate). -/
theorem antragsrecht_wie_grundzuege109 (a g m : Nat) :
    antragsrecht109 a g m none = AustrianLawLean.AktG.Grundzuege.einberufungVerlangen a g m := by
  have h : (decide (g * 50 ≤ 1000 * a) : Bool) = decide (g ≤ 20 * a) := decide_eq_decide.mpr (by omega)
  unfold antragsrecht109 AustrianLawLean.AktG.Grundzuege.einberufungVerlangen AustrianLawLean.AktG.Grundzuege.fuenfVomHundert
  rw [show schwellePromille 50 none = 50 from rfl, h]

/-- **Schwelle an der Grenze:** genau 5 % und drei Monate genügen; ein Cent weniger oder zwei Monate nicht; die Satzung kann senken, nicht erhöhen. -/
theorem schwelle_beispiele109 :
    antragsrecht109 50000 1000000 3 none = true ∧ antragsrecht109 49999 1000000 3 none = false ∧ antragsrecht109 50000 1000000 2 none = false ∧
    antragsrecht109 10000 1000000 3 (some 10) = true ∧ antragsrecht109 9999 1000000 3 (some 10) = false ∧
    antragsrecht109 50000 1000000 3 (some 100) = true ∧ antragsrecht109 0 0 3 none = false := by decide

/-- **Zugang** (ordentliche Versammlung am 24. Juni 2027: 21. Tag ist der 3. Juni; außerordentliche: 19. Tag ist der 5. Juni). -/
theorem zugang_grenze109 :
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 3⟩) (Datum.toTag ⟨2027, 6, 24⟩) true
      = some .ja ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 4⟩) (Datum.toTag ⟨2027, 6, 24⟩) true
      = some .nein ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 4⟩) (Datum.toTag ⟨2027, 6, 24⟩) false
      = some .ja ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none false true 0 (Datum.toTag ⟨2027, 6, 24⟩) true = some .nein ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true false 0 (Datum.toTag ⟨2027, 6, 24⟩) true = some .nein ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 1 1000000 3 none true true 0 (Datum.toTag ⟨2027, 6, 24⟩) true = some .nein ∧
    verlangenBeachtlich109 (argKalender .offen) ⟨2011, 7, 31⟩ 50000 1000000 3 none true true 0 9671 true = none := by decide

/-- **Ergänzte Tagesordnung:** börsennotiert am zweiten Werktag nach dem 3. Juni 2027 (Montag, 7. Juni), sonst am 14. Tag davor (10. Juni). -/
theorem ergaenzung_beispiele109 :
    ergaenzteTagesordnungEnde109 (argKalender .offen) fassung109 (Datum.toTag ⟨2027, 6, 24⟩) true true = some (.am (Datum.toTag ⟨2027, 6, 7⟩)) ∧
    ergaenzteTagesordnungEnde109 (argKalender .offen) fassung109 (Datum.toTag ⟨2027, 6, 24⟩) false true = some (.am (Datum.toTag ⟨2027, 6, 10⟩)) ∧
    ergaenzteTagesordnungEnde109 (argKalender .offen) ⟨2011, 7, 31⟩ 9671 false true = none ∧
    unterlagenErgaenzung109 ⟨2026, 6, 30⟩ true true false false false
      = some ⟨[.beschlussvorschlaege, .unterlagen96UndBericht, .sonstigeBerichte],
          [.einberufung, .beschlussvorschlaege, .unterlagen96UndBericht, .sonstigeBerichte, .vollmachtsformulare, .verguetungspolitikUndBericht],
          .nichtGeregelt⟩ ∧
    unterlagenErgaenzung109 ⟨2026, 6, 30⟩ false false true true false
      = some ⟨[.beschlussvorschlaege, .vertragsentwurf, .sonstigeBerichte], [], .besteht⟩ ∧
    unterlagenErgaenzung109 ⟨2026, 6, 30⟩ false false false true true = some ⟨[.beschlussvorschlaege, .sonstigeBerichte], [], .ausgeschlossen⟩ ∧
    unterlagenErgaenzung109 ⟨2026, 6, 29⟩ true true false false false = none := by decide

/-- **Zugangsfrist auf einem Feiertag:** Versammlung am 17. Juni 2027, der 21. Tag davor ist Fronleichnam (27. Mai): die ergänzte Tagesordnung ist in beiden
    Lesarten am Montag, 31. Mai, fällig. -/
theorem ergaenzung_feiertag109 :
    ergaenzteTagesordnungEnde109 (argKalender .offen) fassung109 (Datum.toTag ⟨2027, 6, 17⟩) true true = some (.am (Datum.toTag ⟨2027, 5, 31⟩)) := by decide

/-- **Beschlussvorschlag** (Versammlung Montag, 14. Juni 2027: siebenter Werktag davor ist Donnerstag, 3. Juni): 1 % genügt, an diesem Tag ja, am nächsten
    nein; nicht börsennotiert nur bei Satzungsbestimmung, und eine abweichende Bestimmung der Satzung entscheidet. -/
theorem vorschlag_grenze110 :
    vorschlagBeachtlich110 fassung110 true false none 10000 1000000 none true (Datum.toTag ⟨2027, 6, 3⟩) (Datum.toTag ⟨2027, 6, 14⟩) = some .ja ∧
    vorschlagBeachtlich110 fassung110 true false none 10000 1000000 none true (Datum.toTag ⟨2027, 6, 4⟩) (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 true false none 9999 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 true false none 5000 1000000 (some 5) true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .ja ∧
    vorschlagBeachtlich110 fassung110 false false none 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 false true none 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .ja ∧
    vorschlagBeachtlich110 fassung110 false true (some .offen) 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .offen ∧
    vorschlagBeachtlich110 fassung110 false true (some .nein) 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 false false (some .ja) 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 true false (some .nein) 10000 1000000 none true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .ja ∧
    vorschlagBeachtlich110 fassung110 true false none 10000 1000000 none false 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .nein ∧
    vorschlagBeachtlich110 fassung110 true false none 0 0 none true 0 100 = some .nein ∧
    vorschlagBeachtlich110 ⟨2026, 6, 29⟩ true false none 10000 1000000 none true 0 9661 = none := by decide

/-- **Gründe und Begründung:** ein Grund genügt; alle geprüft und keiner: nein; über 5 000 Zeichen nur die Begründung. -/
theorem gruende_beispiele110 :
    nichtZugaenglichZuMachen110 fassung110 false .nein .nein .nein .nein = some .nein ∧
    nichtZugaenglichZuMachen110 fassung110 true .nein .nein .nein .nein = some .ja ∧
    nichtZugaenglichZuMachen110 fassung110 false .ja .nein .nein .nein = some .ja ∧
    nichtZugaenglichZuMachen110 fassung110 false .nein .ja .nein .nein = some .ja ∧
    nichtZugaenglichZuMachen110 fassung110 false .nein .nein .ja .nein = some .ja ∧
    nichtZugaenglichZuMachen110 fassung110 false .nein .nein .nein .ja = some .ja ∧
    nichtZugaenglichZuMachen110 fassung110 false .offen .nein .nein .nein = some .offen ∧
    nichtZugaenglichZuMachen110 ⟨2026, 6, 29⟩ true .nein .nein .nein .nein = none ∧
    begruendungNichtZugaenglich110 fassung110 5000 .nein = some .nein ∧ begruendungNichtZugaenglich110 fassung110 5001 .nein = some .ja ∧
    begruendungNichtZugaenglich110 fassung110 100 .offen = some .offen ∧ begruendungNichtZugaenglich110 ⟨2026, 6, 29⟩ 6000 .nein = none := by decide

/-- **Weitere Regeln** (§ 110 Abs 1 Satz 4 und 5, Abs 2, 3, 6): Zugang am Freitag, 4. Juni 2027, gibt Dienstag, 8. Juni, und ein Monat nach der Versammlung. -/
theorem weitere_beispiele110 :
    zugaenglichZeitraum110 fassung110 (Datum.toTag ⟨2027, 6, 4⟩) ⟨2027, 6, 14⟩ = some (Datum.toTag ⟨2027, 6, 8⟩, ⟨2027, 7, 14⟩) ∧
    zugaenglichZeitraum110 ⟨2026, 6, 29⟩ 0 ⟨2027, 6, 14⟩ = none ∧
    beilage110 versammlungen2027 true true = some [.erklaerungDerVorgeschlagenen, .mindestsitzeUndWiderspruch] ∧
    beilage110 versammlungen2027 true false = some [.erklaerungDerVorgeschlagenen] ∧ beilage110 versammlungen2027 false true = some [.begruendung] ∧
    beilage110 ⟨2026, 12, 31⟩ true true = none ∧ telefaxZulaessig110 fassung110 false = some .besteht ∧
    telefaxZulaessig110 fassung110 true = some .nichtGeregelt ∧ zusammenfassenErlaubt110 fassung110 true = some .besteht ∧
    zusammenfassenErlaubt110 fassung110 false = some .nichtGeregelt ∧ haftungFuerBekanntmachung110 fassung110 true = some .ausgeschlossen ∧
    haftungFuerBekanntmachung110 fassung110 false = some .nichtGeregelt := by decide

/-- **Erste Tage der Fassungen und Vortage.** -/
theorem fassungen109 :
    (ergaenzteTagesordnungEnde109 (argKalender .offen) ⟨2011, 8, 1⟩ 9671 false true).isSome = true ∧
    beilage110 ⟨2027, 1, 1⟩ false false = some [.begruendung] ∧ telefaxZulaessig110 ⟨2026, 6, 29⟩ false = none ∧ zusammenfassenErlaubt110 ⟨2026, 6, 29⟩ true = none ∧
    haftungFuerBekanntmachung110 ⟨2026, 6, 29⟩ true = none := by decide

/-- **Außerordentliche Versammlung am Montag, 28. Juni 2027:** 19. Tag davor ist der 9. Juni; ergänzte Tagesordnung börsennotiert am 11. Juni.
    Kleinstes Grundkapital. -/
theorem ausserordentlich_grenze109 :
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 9⟩) (Datum.toTag ⟨2027, 6, 28⟩) false
      = some .ja ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 10⟩) (Datum.toTag ⟨2027, 6, 28⟩) false
      = some .nein ∧
    ergaenzteTagesordnungEnde109 (argKalender .offen) fassung109 (Datum.toTag ⟨2027, 6, 28⟩) true false = some (.am (Datum.toTag ⟨2027, 6, 11⟩)) ∧
    vorschlagBeachtlich110 fassung110 true false none 1 1 none true 0 100 = some .ja := by decide

/-- **Erster Tag der Fassung von § 110:** 30. Juni 2026. -/
theorem erster_tag110 : telefaxZulaessig110 ⟨2026, 6, 30⟩ false = some .besteht := by decide

end AustrianLawLean.AktG.Aktionaersantraege
