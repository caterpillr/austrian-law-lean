import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.PSG.Organe
import AustrianLawLean.UGB.Geschaeftsbriefe
import AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung

/-!
# Bücher, Prüfung und Haftung in der Privatstiftung (§§ 18, 21, 29 und 32 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 18 (`NOR12037024`), § 21 (`NOR12037027`), § 29 (`NOR12037035`), § 32 (`NOR12037038`).

* **Bücher wie ein Unternehmen:** Jede Privatstiftung macht einen Jahresabschluss und einen Lagebericht. Darin steht auch, ob der Stiftungszweck erfüllt wird.
* **Aber ohne Veröffentlichung:** Auf die Vorschriften über die Offenlegung beim Firmenbuch verweist das Gesetz nicht.
* **Der Stiftungsprüfer hat drei Monate Zeit.** Sein Bericht geht an die anderen Organe, nicht an die Begünstigten.
* **Wer im Organ sitzt und schuldhaft einen Schaden anrichtet,** haftet der Privatstiftung. Nur für den Prüfer gibt es bei Fahrlässigkeit eine Obergrenze.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 18, 21, 29 und 32 (Justiz). 6 Ob 239/08b ist in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0124997** (6 Ob 239/08b): Die Privatstiftung kann einen Konzernabschluss brauchen. Ihn prüft der Stiftungsprüfer; »ein außenstehender Konzernabschlussprüfer« kann nicht bestellt werden.
* **OGH RS0120444:** Der Konzernabschluss der Privatstiftung befreit eine Tochter nur dann von einem eigenen, wenn er »tatsächlich« offengelegt wurde.
* **OGH RS0128621:** Das Gericht entscheidet auch, wie der Stiftungszweck auszulegen ist. Der Streit muss aber einen »konkreten Sachverhalt im Zuge einer bestimmten Prüfung« betreffen und für das Ergebnis wichtig sein.
* **OGH RS0134172:** Ansprüche gegen Mitglieder des Vorstands verjähren nach dem ABGB, nur die gegen den Prüfer nach § 275 Abs 5 UGB.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 18, 21, 29 und 32.

## Befunde

* **Den Jahresabschluss einer Privatstiftung findet man nicht im Firmenbuch** (`psg_rechnungslegung`): § 18 zählt die Bestimmungen des UGB auf und endet bei § 267. Die Offenlegung beginnt erst bei § 277.
* **Die Stelle, die Begünstigte aussucht, erfährt vom Prüfer nichts** (`psg_verschwiegenheit`), wenn sie kein Organ ist und nicht prüfen soll. So lesen es die Erläuterungen.
* **Der Vorstand haftet ohne Obergrenze, der Prüfer nicht** (`psg_haftungsgrenze`): Bei leichter und grober Fahrlässigkeit ist der Prüfer mit höchstens zwei bis zwölf Millionen Euro dabei, je nach Größe.
* **Fünf Jahre oder drei** (`psg_verjaehrung`): Beim Prüfer laufen bei Fahrlässigkeit fünf Jahre ab der Handlung, beim Vorstand drei Jahre ab der Kenntnis.

## Auslegung

* **§ 18** verweist auf „HGB“; gemeint ist heute das UGB (Art. X verweist auf die jeweils geltende Fassung). Paragraphen mit Buchstaben zählen mit, wenn sie zwischen Anfang und Ende einer genannten Reihe
  liegen (§ 245a), nicht aber am Ende (§ 267a) und nicht bei der einzeln genannten Bestimmung (§ 243a).
* **§ 21 Abs 2 mit § 275 UGB:** Die Größe der Privatstiftung bestimmt sich nach den Zahlen des § 221 UGB, obwohl § 18 ihn nicht nennt; sonst liefe die Grenze leer.
* **§ 29:** Mehrere Schuldige können nach allgemeinem Recht gemeinsam haften; das schließt § 29 nach den Erläuterungen nicht aus. Ob es so ist, richtet sich nach §§ 1301 und 1302 ABGB und wird hier nicht gerechnet.
* **§ 32 mit § 14 Abs 4 UGB:** Bei Mitteilungen auf einem üblichen Vordruck entfallen die Angaben „nach Abs. 1 und 2“ des § 14 UGB. Ob damit auch Zustellanschrift und Stiftungsvorstand wegfallen, die erst § 32
  verlangt, sagt das Gesetz nicht. Fehlt dort eine davon, gibt es kein Ergebnis (`none`).
* **§ 32:** Angaben über das Kapital gibt es nicht, weil die Privatstiftung kein Kapital hat (Erläuterungen).

## Zeitlicher Bereich

§§ 18, 21, 29 und 32 gelten unverändert seit 1. September 1993. Die Bestimmungen des UGB, auf die sie verweisen, sind hier in der heutigen Fassung gerechnet.
Die Sonderregel von 2020 für Bilanzen (§ 3a des Gesellschaftsrechtlichen COVID-19-Gesetzes) nennt die Privatstiftung nicht und verlängert nur das Aufstellen und Vorlegen. Die drei Monate des § 21 blieben gleich. Bei der Verjährung gegen den Prüfer zählen die Tage vom 22. März bis 30. April 2020 nicht mit (`UGB.PruefungsberichtBestaetigungsvermerkHaftung.verjaehrt`). Lief damals eine Frist gegen ein anderes Mitglied, ist das Ergebnis nach ihrem rechnerischen Ende `offen` (`liefImFruehjahr2020`).

## Nicht modelliert

* Was in den Büchern steht (§§ 189 ff UGB, siehe `UGB.Rechnungslegung`), und ob eine Verletzung schuldhaft war.
* Der Inhalt des Prüfungsberichts und des Bestätigungsvermerks (`UGB.PruefungsberichtBestaetigungsvermerkHaftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 21, 29 und 32 PSG, OGH RS0124997, RS0120444, RS0128621, RS0134172 (Rechnungslegung, Prüfung in drei Monaten, Verschwiegenheit, Streit vor Gericht, Haftung der Organe und Verjährung, Geschäftsbriefe) | `psg_rechnungslegung`, `psg_pruefungsfrist`, `psg_verschwiegenheit`, `psg_streit_mit_pruefer`, `psg_organhaftung`, `psg_haftungsgrenze`, `psg_verjaehrung`, `psg_verjaehrung_karfreitag`, `psg_verjaehrung_fruehjahr2020`, `psg_geschaeftsbriefe`

namespace AustrianLawLean.PSG.Pruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung (Recht Grenze haftungsgrenzeEuro)
open AustrianLawLean.UGB.Geschaeftsbriefe (Schriftstueck Angaben Fehlt)

/-! ## Rechnungslegung (§ 18) -/

/-- Eine Stelle im UGB. -/
structure StelleUGB where
  paragraph : Nat
  /-- Hat der Paragraph einen Buchstaben, wie § 245a? -/
  mitBuchstabe : Bool
  /-- Absatz; 0: der ganze Paragraph oder kein Absatz. -/
  absatz : Nat
  deriving DecidableEq, Repr

/-- Liegt die Stelle in der Reihe von `von` bis `bis`? Ein Buchstabe nach dem letzten Paragraphen liegt schon außerhalb. -/
def StelleUGB.inReihe (s : StelleUGB) (von bis : Nat) : Bool :=
  decide (von ≤ s.paragraph) && (decide (s.paragraph < bis) || (decide (s.paragraph = bis) && !s.mitBuchstabe))

/-- **§ 18 Satz 1:** Gilt die Bestimmung des UGB sinngemäß für die Privatstiftung?
    * @key p18/t1/satz1 -/
def giltFuerPrivatstiftung (s : StelleUGB) : Bool :=
  s.inReihe 189 216 || (s.inReihe 222 234 && !(s.paragraph = 226 && s.absatz = 2)) || s.inReihe 236 239 || s.inReihe 243 243 || s.inReihe 244 267

/-- Wer die Bücher führen könnte. -/
inductive Buchfuehrer where
  | stiftungsvorstand
  | andere
  deriving DecidableEq, Repr

/-- **§ 18 Satz 1:** Muss er die Bücher führen?
    * @key p18/t1/satz1 -/
def mussBuecherFuehren : Buchfuehrer → Ausgang
  | .stiftungsvorstand => .besteht
  | .andere => .nichtGeregelt

/-- Was im Lagebericht fehlt. -/
inductive FehltImLagebericht where
  | angabenNach243UGB
  | erfuellungDesStiftungszwecks
  deriving DecidableEq, Repr

/-- **§ 18 Satz 1 und 2:** Was fehlt im Lagebericht?
    * @key p18/t1/satz2 -/
def lageberichtMaengel (angabenNach243 aussageZumZweck : Bool) : List FehltImLagebericht :=
  (if angabenNach243 then [] else [.angabenNach243UGB]) ++ (if aussageZumZweck then [] else [.erfuellungDesStiftungszwecks])

/-- **OGH RS0120444:** Kann eine Tochtergesellschaft mit Hinweis auf den Konzernabschluss der Privatstiftung einen eigenen weglassen? Nur wenn der offengelegt wurde. -/
def befreitTochter (konzernabschlussOffengelegt : Bool) : Ausgang := notwendigeBedingung (ofBool konzernabschlussOffengelegt)

/-! ## Prüfung (§ 21) -/

/-- **§ 21 Abs 1 Satz 1:** Ist die Prüfung rechtzeitig fertig? Drei Monate ab der Vorlage.
    * @key p21/abs1/satz1 -/
def pruefungRechtzeitig (vorlage fertig : KalenderTag) : Wertung := UGB.RechnungslegungFristen.rechtzeitigBis (vorlage.1.plusMonate 3) fertig.1

/-- Was geprüft wird. -/
inductive Gegenstand where
  | buchfuehrung
  | jahresabschluss
  | lagebericht
  /-- Ob der Stiftungszweck erfüllt wurde, soweit der Lagebericht davon handelt. -/
  | erfuellungDesZwecks
  | konzernabschluss
  deriving DecidableEq, Repr

/-- **§ 21 Abs 1 mit OGH RS0124997:** Was der Stiftungsprüfer prüft. Den Konzernabschluss, wenn es einen geben muss.
    * @key p21/abs1/satz1
    * @key p21/abs1/satz2 -/
def pruefungsgegenstand (konzernabschlussPflicht : Bool) : List Gegenstand :=
  [.buchfuehrung, .jahresabschluss, .lagebericht, .erfuellungDesZwecks] ++ (if konzernabschlussPflicht then [.konzernabschluss] else [])

/-- **§ 21 Abs 1 Satz 2 mit § 272 UGB:** Was kann der Prüfer vom Vorstand verlangen? Einsicht immer, Aufklärungen und Nachweise, soweit er sie für die Prüfung braucht.
    * @key p21/abs1/satz2 -/
def auskunftsrecht (r : Recht) (fuerPruefungNotwendig : Wertung) : Option Wertung :=
  UGB.PruefungsberichtBestaetigungsvermerkHaftung.recht .gesetzlicheVertreter r false false fuerPruefungNotwendig

/-- Wer vom Prüfer etwas wissen will. -/
inductive Gegenueber where
  | anderesStiftungsorgan
  /-- In der Stiftungserklärung mit Prüfungsaufgaben betraut, ohne Organ zu sein. -/
  | mitPruefungBetraut
  /-- Stellt nur die Begünstigten fest und ist kein Organ. -/
  | stelleFuerBegunstigte
  | begunstigter
  | aussenstehender
  deriving DecidableEq, Repr

/-- **§ 21 Abs 2 Satz 1 und 2 mit § 275 UGB:** Muss der Stiftungsprüfer schweigen?
    * @key p21/abs2/satz1
    * @key p21/abs2/satz2 -/
def mussSchweigen : Gegenueber → Ausgang
  | .anderesStiftungsorgan | .mitPruefungBetraut => .ausgeschlossen
  | .stelleFuerBegunstigte | .begunstigter | .aussenstehender => .besteht

/-- **§ 21 Abs 3 Satz 2:** Ist der Prüfungsbericht dieser Person oder Stelle vorzulegen? Nur den übrigen Organen. Begünstigte können ihn nach § 30 einsehen.
    * @key p21/abs3/satz1
    * @key p21/abs3/satz2 -/
def berichtVorlegen : Gegenueber → Ausgang
  | .anderesStiftungsorgan => .besteht
  | _ => .nichtGeregelt

/-- **§ 21 Abs 4 mit OGH RS0128621:** Muss das Gericht den Streit entscheiden? Nötig sind ein Streit zwischen Prüfer und anderem Organ darüber, wie das Gesetz oder die
    Stiftungserklärung auszulegen oder anzuwenden ist, der Antrag eines Organs und ein konkreter Sachverhalt aus einer bestimmten Prüfung, der für sie wichtig ist.
    * @key p21/abs4 -/
def gerichtEntscheidet (zwischenPrueferUndOrgan antragEinesOrgans : Bool) (umAuslegungOderAnwendung konkretUndWichtigFuerPruefung : Wertung) : Ausgang :=
  folgeWenn (und (ofBool (zwischenPrueferUndOrgan && antragEinesOrgans)) (und umAuslegungOderAnwendung konkretUndWichtigFuerPruefung))

/-! ## Haftung (§ 21 Abs 2, § 29) -/

/-- Wer den Schaden verursacht hat. -/
inductive Organmitglied where
  | stiftungspruefer
  /-- Mitglied des Vorstands, des Aufsichtsrats oder eines weiteren Organs. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 29, § 21 Abs 2 Satz 2:** Haftet das Mitglied der Privatstiftung? Ja, wenn es schuldhaft seine Pflichten verletzt hat und daraus ein Schaden entstanden ist. Für den Prüfer
    folgt dasselbe aus § 275 UGB.
    * @key p29/t1
    * @key p21/abs2/satz2 -/
def haftet (pflichtverletzung schuldhaft schadenDaraus : Wertung) : Ausgang := folgeWenn (und pflichtverletzung (und schuldhaft schadenDaraus))

/-- **§ 29, § 21 Abs 2 Satz 2 mit § 275 Abs 2 UGB:** Bis zu welchem Betrag (Euro)? Nur für den Prüfer gibt es bei Fahrlässigkeit eine Grenze.
    * @key p29/t1
    * @key p21/abs2/satz2 -/
def Organmitglied.hoechstbetrag (o : Organmitglied) (groesse : UGB.Rechnungslegung.Merkmale) (nurFahrlaessig wussteVonBefangenheit : Bool) : Grenze :=
  match o with
  | .stiftungspruefer => haftungsgrenzeEuro groesse nurFahrlaessig wussteVonBefangenheit
  | .anderes => .unbeschraenkt

/-- **§ 21 Abs 2 Satz 2 mit § 275 Abs 5 UGB, OGH RS0134172:** Ist der Anspruch gegen den Prüfer verjährt? Fünf Jahre. `beginn`: bei Fahrlässigkeit der Tag der Handlung, bei
    Vorsatz der Tag der Kenntnis.
    * @key p21/abs2/satz2 -/
def verjaehrtGegenPruefer (beginn tag : KalenderTag) : Wertung := UGB.PruefungsberichtBestaetigungsvermerkHaftung.verjaehrt beginn.1 tag.1

/-- Lief die Frist im Frühjahr 2020, als die Tage vom 22. März bis 30. April nicht mitzählten? Geprüft für drei Jahre ab dem Tag, an dem Schaden, Schädiger und Ursache alle
    bekannt waren (`ABGB.VerjaehrungSchadenersatz.kenntnis`), und für dreißig Jahre ab der Handlung. Die drei Jahre
    zählen nicht, wenn die dreißig schon vorher um waren oder wenn sie wegen einer schweren Straftat nicht gelten. Der 21. März 2020 war ein Samstag: Eine Frist, die dort endete, wäre erst am Montag abgelaufen. -/
def liefImFruehjahr2020 (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : KalenderTag) : Bool :=
  let betroffen (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 21⟩ ende
  let kurz : Option Datum := if f.vorsatzstraftat || Datum.lt (f.handlung.plusJahre 30) ⟨2020, 3, 21⟩ then none else ABGB.VerjaehrungSchadenersatz.kenntnis f
  kurz.any (fun d => betroffen d (d.plusJahre 3)) ||
    (betroffen f.handlung (f.handlung.plusJahre 30) && Datum.lt (f.handlung.plusJahre 30) klage.1)

/-- **§ 29 mit § 1489 ABGB, OGH RS0134172:** Ist der Anspruch gegen ein anderes Mitglied verjährt? Drei Jahre ab Kenntnis von Schaden und Schädiger, sonst dreißig.
    * @key p29/t1 -/
def verjaehrtGegenAndere (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : KalenderTag) (hemmungBehauptet : Bool) : Wertung :=
  nicht (ABGB.VerjaehrungSchadenersatz.klageRechtzeitig (Grundlagen.Fristende.argKalender .offen) f klage.1 (hemmungBehauptet || liefImFruehjahr2020 f klage))

/-! ## Geschäftsbriefe (§ 32) -/

/-- Was auf dem Brief der Privatstiftung fehlt. -/
inductive Fehlt32 where
  /-- Eine Angabe nach § 14 UGB. -/
  | nachUGB (f : Fehlt)
  | zustellanschrift
  | stiftungsvorstand
  deriving DecidableEq, Repr

/-- **§ 32 mit § 14 UGB:** Was fehlt auf dem Geschäftsbrief, dem Bestellschein oder der Webseite einer eingetragenen Privatstiftung? `none`: Es ist offen, ob § 14 UGB gilt, oder
    ob bei einem üblichen Vordruck die Angaben aus § 32 trotzdem nötig sind und eine davon fehlt.
    * @key p32/t1 -/
def fehltAufBrief (inAbwicklung : Bool) (s : Schriftstueck) (a : Angaben) (zustellanschrift vorstand : Bool) : Option (List Fehlt32) :=
  let u := { UGB.Geschaeftsbriefe.unternehmerVon .sonstige with inLiquidation := inAbwicklung }
  match UGB.Geschaeftsbriefe.erfasst u s, UGB.Geschaeftsbriefe.ausnahme s with
  | .nein, _ => some []
  | .ja, .ja => if zustellanschrift && vorstand then some [] else none
  | .offen, _ | _, .offen => none
  | .ja, .nein => some ((UGB.Geschaeftsbriefe.fehlend u true s a).map .nachUGB ++ (if zustellanschrift then [] else [.zustellanschrift]) ++
      (if vorstand then [] else [.stiftungsvorstand]))

/-! ## Sätze und Beispiele -/

/-- **§ 18:** Buchführung, Jahresabschluss, Lagebericht und Konzernabschluss ja. Größenklassen (§ 221), § 226 Abs 2, § 235 und die Offenlegung (§ 277) nein. -/
theorem psg_rechnungslegung :
    ([⟨189, false, 0⟩, ⟨189, true, 0⟩, ⟨216, false, 0⟩, ⟨222, false, 0⟩, ⟨226, false, 1⟩, ⟨226, false, 3⟩, ⟨234, false, 0⟩, ⟨236, false, 0⟩, ⟨239, false, 0⟩, ⟨243, false, 0⟩,
      ⟨244, false, 0⟩, ⟨245, true, 0⟩, ⟨267, false, 0⟩] : List StelleUGB).all giltFuerPrivatstiftung = true ∧
    ([⟨188, false, 0⟩, ⟨217, false, 0⟩, ⟨221, false, 0⟩, ⟨226, false, 2⟩, ⟨235, false, 0⟩, ⟨240, false, 0⟩, ⟨242, false, 0⟩, ⟨243, true, 0⟩, ⟨267, true, 0⟩, ⟨268, false, 0⟩,
      ⟨277, false, 0⟩] : List StelleUGB).any giltFuerPrivatstiftung = false ∧ giltFuerPrivatstiftung ⟨227, false, 2⟩ = true ∧
    mussBuecherFuehren .stiftungsvorstand = .besteht ∧ mussBuecherFuehren .andere = .nichtGeregelt ∧ lageberichtMaengel true true = [] ∧
    lageberichtMaengel true false = [.erfuellungDesStiftungszwecks] ∧ lageberichtMaengel false true = [.angabenNach243UGB] ∧
    befreitTochter false = .ausgeschlossen ∧ befreitTochter true = .nichtGeregelt := by
  decide

/-- **§ 21 Abs 1:** Liegt der Abschluss am 2. März 2026 vor, muss die Prüfung am 2. Juni fertig sein. Endet die Frist an einem Samstag, gilt der Montag. -/
theorem psg_pruefungsfrist :
    pruefungRechtzeitig (kt 2026 3 2) (kt 2026 6 2) = .ja ∧ pruefungRechtzeitig (kt 2026 3 2) (kt 2026 6 3) = .nein ∧
    pruefungRechtzeitig (kt 2026 3 13) (kt 2026 6 15) = .ja ∧ pruefungRechtzeitig (kt 2026 3 13) (kt 2026 6 16) = .nein := by
  decide +kernel

/-- **§ 21 Abs 1, OGH RS0124997:** Der Prüfer prüft auch, was der Lagebericht zum Zweck sagt, und den Konzernabschluss, wenn es einen geben muss. -/
theorem psg_pruefungsgegenstand :
    pruefungsgegenstand false = [.buchfuehrung, .jahresabschluss, .lagebericht, .erfuellungDesZwecks] ∧ Gegenstand.konzernabschluss ∈ pruefungsgegenstand true ∧
    auskunftsrecht .einsicht .nein = some .ja ∧ auskunftsrecht .aufklaerung .nein = some .nein ∧ auskunftsrecht .aufklaerung .ja = some .ja := by
  decide

/-- **§ 21 Abs 2 und 3:** Offen reden darf der Prüfer nur mit anderen Organen und mit Personen, die selbst prüfen sollen. Den Bericht bekommen nur die Organe. -/
theorem psg_verschwiegenheit :
    mussSchweigen .anderesStiftungsorgan = .ausgeschlossen ∧ mussSchweigen .mitPruefungBetraut = .ausgeschlossen ∧ mussSchweigen .stelleFuerBegunstigte = .besteht ∧
    mussSchweigen .begunstigter = .besteht ∧ mussSchweigen .aussenstehender = .besteht ∧ berichtVorlegen .anderesStiftungsorgan = .besteht ∧
    berichtVorlegen .mitPruefungBetraut = .nichtGeregelt ∧ berichtVorlegen .begunstigter = .nichtGeregelt := by
  decide

/-- **§ 21 Abs 4:** Ein bloß theoretischer Streit kommt nicht vor Gericht, ebenso wenig einer nur über Tatsachen, einer zwischen anderen oder einer ohne Antrag eines Organs. -/
theorem psg_streit_mit_pruefer :
    gerichtEntscheidet true true .ja .ja = .besteht ∧ gerichtEntscheidet true true .ja .nein = .nichtGeregelt ∧ gerichtEntscheidet true true .ja .offen = .offen ∧
    gerichtEntscheidet true true .nein .ja = .nichtGeregelt ∧ gerichtEntscheidet true true .offen .ja = .offen ∧
    gerichtEntscheidet false true .ja .ja = .nichtGeregelt ∧ gerichtEntscheidet true false .ja .ja = .nichtGeregelt := by
  decide

/-- **§ 29:** Pflichtverletzung, Verschulden und Schaden müssen zusammenkommen. -/
theorem psg_organhaftung :
    haftet .ja .ja .ja = .besteht ∧ haftet .nein .ja .ja = .nichtGeregelt ∧ haftet .ja .nein .ja = .nichtGeregelt ∧ haftet .ja .ja .nein = .nichtGeregelt ∧
    haftet .ja .offen .ja = .offen := by
  decide

/-- **§ 21 Abs 2, § 29:** Bei Fahrlässigkeit ist die Haftung des Prüfers einer kleinen Privatstiftung mit zwei Millionen Euro begrenzt, die des Vorstands nicht. -/
theorem psg_haftungsgrenze :
    let klein : UGB.Rechnungslegung.Merkmale := { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 }
    let gross : UGB.Rechnungslegung.Merkmale := { bilanzsumme := 250000001, umsatz := 60000000, arbeitnehmer := 300 }
    Organmitglied.stiftungspruefer.hoechstbetrag klein true false = .hoechstens 2000000 ∧ Organmitglied.stiftungspruefer.hoechstbetrag gross true false = .hoechstens 12000000 ∧
    Organmitglied.stiftungspruefer.hoechstbetrag klein false false = .unbeschraenkt ∧ Organmitglied.stiftungspruefer.hoechstbetrag klein true true = .unbeschraenkt ∧
    Organmitglied.anderes.hoechstbetrag klein true false = .unbeschraenkt := by
  decide

/-- Ein Schaden vom 2. März 2021, den die Privatstiftung am 1. März 2024 entdeckt. -/
def schadenSpaetEntdeckt : ABGB.VerjaehrungSchadenersatz.Fall :=
  { handlung := ⟨2021, 3, 2⟩, schadenseintritt := ⟨2021, 3, 2⟩, schaden := { tatsaechlich := some ⟨2024, 3, 1⟩ }, schaediger := { tatsaechlich := some ⟨2024, 3, 1⟩ },
    ursache := { tatsaechlich := some ⟨2024, 3, 1⟩ }, geburt := .volljaehrig, hindernis := .keines }

/-- **OGH RS0134172:** Fahrlässiger Fehler am 2. März 2021, entdeckt am 1. März 2024. Gegen den Prüfer ist es ab 3. März 2026 zu spät, gegen den Vorstand erst ab 2. März 2027. Liegt der
    Fehler am 2. März 2020, kommen für den Prüfer die 40 Tage aus dem Frühjahr 2020 dazu: zu spät ab 12. April 2025. -/
theorem psg_verjaehrung :
    verjaehrtGegenPruefer (kt 2021 3 2) (kt 2026 3 2) = .nein ∧ verjaehrtGegenPruefer (kt 2021 3 2) (kt 2026 3 3) = .ja ∧
    verjaehrtGegenPruefer (kt 2020 3 2) (kt 2025 4 11) = .nein ∧ verjaehrtGegenPruefer (kt 2020 3 2) (kt 2025 4 12) = .ja ∧
    verjaehrtGegenAndere schadenSpaetEntdeckt (kt 2026 3 3) false = .nein ∧ verjaehrtGegenAndere schadenSpaetEntdeckt (kt 2027 3 1) false = .nein ∧
    verjaehrtGegenAndere schadenSpaetEntdeckt (kt 2027 3 2) false = .ja ∧ verjaehrtGegenAndere schadenSpaetEntdeckt (kt 2027 3 2) true = .offen := by
  decide +kernel

/-- **§ 29 mit § 1489 ABGB:** Endet die Frist gegen den Vorstand am Karfreitag 2026, ist offen, ob eine Klage am Dienstag nach Ostern noch rechtzeitig ist. -/
theorem psg_verjaehrung_karfreitag :
    let am : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2023, 4, 3⟩ }
    let f := { schadenSpaetEntdeckt with schaden := am, schaediger := am, ursache := am }
    verjaehrtGegenAndere f (kt 2026 4 3) false = .nein ∧ verjaehrtGegenAndere f (kt 2026 4 7) false = .offen ∧ verjaehrtGegenAndere f (kt 2026 4 8) false = .ja := by
  decide +kernel

/-- **§ 29 mit § 1489 ABGB, Frühjahr 2020:** Wer den Schaden am 2. März 2020 kannte, hatte mehr als drei Jahre Zeit. Wie lange genau, rechnet dieses Modul nicht: Am 3. März 2023 ist es
    `offen`. War die Frist am 20. März 2020 schon vorbei oder begann sie erst am 1. Mai 2020, ändert sich nichts. Sie begann erst, als auch der
    Schädiger bekannt war: War der Schaden seit 2018 bekannt, der Schädiger aber erst seit 2024, zählt nur 2024. -/
theorem psg_verjaehrung_fruehjahr2020 :
    let f (jahr monat tag : Nat) : ABGB.VerjaehrungSchadenersatz.Fall :=
      let am : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨jahr, monat, tag⟩ }
      { schadenSpaetEntdeckt with handlung := ⟨2010, 3, 2⟩, schadenseintritt := ⟨2010, 3, 2⟩, schaden := am, schaediger := am, ursache := am }
    verjaehrtGegenAndere (f 2020 3 2) (kt 2023 3 2) false = .nein ∧ verjaehrtGegenAndere (f 2020 3 2) (kt 2023 3 3) false = .offen ∧
    verjaehrtGegenAndere (f 2020 4 30) (kt 2023 5 3) false = .offen ∧ verjaehrtGegenAndere (f 2020 5 1) (kt 2023 5 3) false = .ja ∧
    verjaehrtGegenAndere (f 2017 3 20) (kt 2020 3 24) false = .ja ∧ verjaehrtGegenAndere (f 2017 3 21) (kt 2020 3 24) false = .offen ∧
    liefImFruehjahr2020 { f 2024 3 1 with handlung := ⟨1994, 3, 2⟩ } (kt 2024 3 4) = true ∧ liefImFruehjahr2020 { f 2024 3 1 with handlung := ⟨1994, 3, 2⟩ } (kt 2024 3 2) = false ∧
    liefImFruehjahr2020 { f 2024 3 1 with handlung := ⟨1990, 3, 21⟩ } (kt 2024 3 4) = true ∧ liefImFruehjahr2020 { f 2024 3 1 with handlung := ⟨1990, 3, 20⟩ } (kt 2024 3 4) = false ∧
    verjaehrtGegenAndere (f 2018 3 2) (kt 2021 3 3) false = .offen ∧
    verjaehrtGegenAndere { f 2018 3 2 with schaediger := { tatsaechlich := some ⟨2024, 3, 1⟩ } } (kt 2027 3 1) false = .nein ∧
    verjaehrtGegenAndere { f 2018 3 2 with schaediger := { tatsaechlich := some ⟨2024, 3, 1⟩ } } (kt 2027 3 2) false = .ja ∧
    verjaehrtGegenAndere { f 2019 1 2 with handlung := ⟨1990, 3, 20⟩, schadenseintritt := ⟨1990, 3, 20⟩ } (kt 2023 3 2) false = .ja ∧
    verjaehrtGegenAndere { f 2019 1 2 with handlung := ⟨1990, 3, 21⟩, schadenseintritt := ⟨1990, 3, 21⟩ } (kt 2023 3 2) false = .offen ∧
    verjaehrtGegenAndere { f 2017 5 2 with handlung := ⟨1991, 1, 2⟩, schadenseintritt := ⟨1991, 1, 2⟩ } (kt 2020 6 10) false = .offen ∧
    liefImFruehjahr2020 { f 2018 3 2 with vorsatzstraftat := true } (kt 2027 3 2) = false ∧
    liefImFruehjahr2020 { f 2018 3 2 with schaediger := {} } (kt 2027 3 2) = false := by
  decide +kernel

/-- **§ 32:** Zu den Angaben, die jedes eingetragene Unternehmen macht, kommen Zustellanschrift und Vorstand. In der Abwicklung muss auch das auf dem Brief stehen. Fehlt
    eine der beiden auf einem üblichen Vordruck, ist es offen. -/
theorem psg_geschaeftsbriefe :
    fehltAufBrief false UGB.Geschaeftsbriefe.brief UGB.Geschaeftsbriefe.alleAngaben true true = some [] ∧
    fehltAufBrief false UGB.Geschaeftsbriefe.brief UGB.Geschaeftsbriefe.alleAngaben false false = some [.zustellanschrift, .stiftungsvorstand] ∧
    fehltAufBrief true UGB.Geschaeftsbriefe.brief UGB.Geschaeftsbriefe.alleAngaben true true = some [.nachUGB .liquidationshinweis] ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with vordruck := .ja } UGB.Geschaeftsbriefe.alleAngaben true true = some [] ∧
    fehltAufBrief true { UGB.Geschaeftsbriefe.brief with vordruck := .ja } UGB.Geschaeftsbriefe.alleAngaben true true = some [] ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with vordruck := .ja } UGB.Geschaeftsbriefe.alleAngaben false true = none ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with vordruck := .ja } UGB.Geschaeftsbriefe.alleAngaben true false = none ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with anBestimmtenEmpfaenger := .offen } UGB.Geschaeftsbriefe.alleAngaben true true = none ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with vordruck := .offen } UGB.Geschaeftsbriefe.alleAngaben true true = none ∧
    fehltAufBrief false { UGB.Geschaeftsbriefe.brief with anBestimmtenEmpfaenger := .nein } UGB.Geschaeftsbriefe.alleAngaben false false = some [] := by
  decide

end AustrianLawLean.PSG.Pruefung
