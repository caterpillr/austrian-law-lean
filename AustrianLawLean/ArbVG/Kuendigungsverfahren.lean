import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Kuendigungsanfechtung

/-!
# Kündigung mit und ohne Betriebsrat: Verständigung, Wochenfrist, Anfechtungsfrist, Entlassung (§§ 105, 106, 107 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer 10008329: § 105 (`NOR40245727`, ab 1. Juli 2022),
§ 106 (`NOR12097081`), § 107 (`NOR40123098`), § 169 (`NOR12112274`), § 170 (`NOR40222272`); AVG § 32 (`NOR12063019`), § 33 (`NOR40254631`). Dieses Modul ergänzt `ArbVG.Kuendigungsanfechtung` (Sozialwidrigkeit und Motiv, Tage ab Zugang) um die
Frage, ob es einen Betriebsrat gibt, welche Pflichten die Kündigung auslöst, und rechnet die Fristen mit Kalenderdaten.

Zitate:
* **§ 105 Abs 1 ArbVG:** „Der Betriebsinhaber hat vor jeder Kündigung eines Arbeitnehmers den Betriebsrat zu verständigen, der innerhalb einer Woche
  hierzu Stellung nehmen kann.“
* **§ 105 Abs 2 Satz 2 ArbVG:** „Eine vor Ablauf dieser Frist ausgesprochene Kündigung ist rechtsunwirksam, es sei denn, dass der Betriebsrat eine
  Stellungnahme bereits abgegeben hat.“
* **§ 105 Abs 4 ArbVG** (Auszug): „Der Betriebsrat kann auf Verlangen des gekündigten Arbeitnehmers binnen einer Woche nach Verständigung vom Ausspruch
  der Kündigung diese beim Gericht anfechten, wenn er der Kündigungsabsicht ausdrücklich widersprochen hat. Kommt der Betriebsrat dem Verlangen des
  Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den Betriebsrat geltenden Frist die Kündigung selbst beim
  Gericht anfechten. Hat der Betriebsrat innerhalb der Frist des Abs. 1 keine Stellungnahme abgegeben, so kann der Arbeitnehmer innerhalb von zwei Wochen
  nach Zugang der Kündigung diese beim Gericht selbst anfechten […]“
* **§ 106 Abs 1 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat von jeder Entlassung eines Arbeitnehmers unverzüglich zu verständigen und innerhalb von
  drei Arbeitstagen nach erfolgter Verständigung auf Verlangen des Betriebsrates mit diesem die Entlassung zu beraten.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“ (Wortlaut der AVG-Bestimmungen: siehe `AVG.Fristen`.)
* **§ 170 Abs 2 ArbVG:** „Der Fortlauf einer am 16. März 2020 laufenden oder nach diesem Tag zu laufen beginnenden Frist nach §§ 105 Abs. 4 oder 107 wird
  bis 30. April 2020 gehemmt.“
* **§ 107 ArbVG:** „In Betrieben, in denen Betriebsräte zu errichten sind, solche aber nicht bestehen, kann der betroffene Arbeitnehmer binnen zwei Wochen
  nach Zugang der Kündigung oder der Entlassung diese beim Gericht anfechten. § 105 Abs. 4a ist anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 40, 105 und 107 ArbVG (Justiz). Es gibt keinen gefundenen Rechtssatz, der ausdrücklich sagt, dass eine Kündigung
ganz ohne Verständigung rechtsunwirksam ist (siehe Annahmen).

* **OGH RS0052030** (ECLI:AT:OGH0002:1994:RS0052030): »In die Anfechtungsfrist der §§ 105 Abs 4 und 107 ArbVG sind gemäß § 169
  ArbVG in Verbindung mit § 33 Abs 3 AVG die Tage des Postenlaufes nicht einzurechnen.«
* **OGH RS0051100** (ECLI:AT:OGH0002:1986:RS0051100): »Die Pflicht, Belegschaftsorgane zu bilden, trifft nicht den Betriebsinhaber, sondern die Arbeiterschaft
  des Unternehmens. Die Rechte der Arbeitnehmer sind, wenn ein Betriebsrat nicht besteht, durch § 107 ArbVG geschützt. Ein betriebsverfassungsrechtliches
  Vorverfahren im Sinne des § 105 ArbVG findet in derartigen Fällen nicht statt.« Im Modell: `pflichtenBeiKuendigung`, `brLage`.
* **OGH RS0132155** (ECLI:AT:OGH0002:2018:RS0132155): »Bei der Wochenfrist des § 105 Abs 1 ArbVG handelt es sich um eine nicht verlängerbare Höchstfrist. Eine
  verspätet zugegangene Stellungnahme des Betriebsrats ist daher unwirksam.« Im Modell zählt nur eine rechtzeitig abgegebene Stellungnahme
  (`kuendigungAusgesprochen`, Parameter `stellungnahmeAbgegeben`).
* **OGH RS0051587** (ECLI:AT:OGH0002:1983:RS0051587, zuletzt 1992-09-16): »In der am selben Tag erfolgen Übergabe einer Gleichschrift des Kündigungsschreibens an
  den Betriebsratsobmann kann nicht die Verständigung von der beabsichtigten Kündigung, sondern nur die Verständigung von der bereits erfolgten Kündigung
  erblickt werden.« Eine solche Übergabe ist daher im Modell keine Verständigung (`Verstaendigung.keine`).
* **OGH RS0051609** (ECLI:AT:OGH0002:1992:RS0051609, zuletzt 2025-12-18): Die Verständigung nach § 105 Abs 1 könne »stets nur eine Absichtserklärung sein«.
  **RS0051605** (ECLI:AT:OGH0002:1990:RS0051605): Auch eine Verständigung, die nur eine bedingte Kündigungsabsicht zum Gegenstand hat, sei wirksam. **RS0051581**
  (ECLI:AT:OGH0002:1990:RS0051581): Sie sei an keine Form gebunden, müsse aber »eindeutig, bestimmt und verständlich« sein. **RS0051615**
  (ECLI:AT:OGH0002:1990:RS0051615): Die Verständigung von einer erst bei Eintritt verschiedener Umstände geplanten Kündigung sei „nicht konkret genug“. Ob eine
  Verständigung diese Anforderungen erfüllt, ist eine Wertung des Aufrufers: Nur dann ist sie `Verstaendigung.am`; ist das zweifelhaft, `Verstaendigung.zweifelhaft` (Ausgang `offen`).
* **OGH RS0133000** (ECLI:AT:OGH0002:2020:RS0133000): »Das Recht auf Kündigungsanfechtung geht auch dann nicht auf den Arbeitnehmer über, wenn sich herausstellt, dass der Betriebsrat einem
  (tatsächlich nicht gestellten) Verlangen auf Anfechtung der Kündigung jedenfalls nicht entsprochen hätte.« Im Modell: Nach Widerspruch des Betriebsrats ficht der Arbeitnehmer nur an, wenn er den
  Betriebsrat zur Anfechtung verlangt hat (`anfechtungsfrist`, Parameter `verlangtVonBetriebsrat`).
* **OGH RS0101805** (ECLI:AT:OGH0002:1996:RS0101805, zuletzt 2018-06-28): Die Stellungnahme des Betriebsrats sei eine Willenserklärung, die „klar und eindeutig“ zum Ausdruck bringen müsse, ob der Kündigung widersprochen oder zugestimmt wird; nur Stellungnahmen ohne eindeutigen Erklärungsinhalt seien »dem Stillschweigen gleichzusetzen«. Im Modell zählt eine solche
  Äußerung als nicht abgegeben (`stellungnahmeAbgegeben := false`).
* **OGH RS0111403** (ECLI:AT:OGH0002:1998:RS0111403, zuletzt 1999-10-21): Als „Arbeitstag“ sei jeder Tag anzusehen, an dem die betriebliche Tätigkeit im ganzen Umfang oder teilweise fortgeführt wird, »ohne Rücksicht darauf, ob es sich um einen Werktag, Samstag, Sonntag oder Feiertag handelt«. Der Rechtssatz betrifft § 105 Abs 1 ArbVG und § 63 Abs 1 BRGO; dass sein Begriff „Arbeitstag“ auch für die Frist von drei Arbeitstagen in § 106 Abs 1 gilt, ist eine **Lesart**
  (Analogie, ein Rechtssatz zu § 106 wurde nicht gelesen). Im Modell ist der Betriebskalender ein Parameter (`dritterArbeitstag`).

## Befunde

* **Pflichten bei Kündigung (`pflichtenBeiKuendigung_faelle`):** Besteht ein Betriebsrat, ist er vor jeder Kündigung zu verständigen und eine Woche zu warten. Besteht keiner,
  obwohl einer zu errichten wäre, gibt es kein Vorverfahren, dafür § 107. Ob einer zu errichten ist, folgt aus `Betriebsrat.organeZuBilden` (`brLage_aus_belegschaft`).
* **Kündigung zu früh (`kuendigungAusgesprochen_grenzen`):** Verständigung am 2. 3. 2026: Eine Kündigung bis einschließlich 9. 3. ist rechtsunwirksam, ab dem 10. 3. nicht
  wegen des Vorverfahrens; hat der Betriebsrat schon Stellung genommen, auch früher.
* **Anfechtungsfristen (`anfechtungsfrist_ohne_widerspruch`, `anfechtungsfrist_nach_widerspruch`, `anfechtungsfrist_ohne_betriebsrat`):** zwei Wochen ab Zugang, wenn der Betriebsrat nicht widersprochen
  hat; nach Widerspruch der Betriebsrat eine Woche ab Verständigung, aber nur auf Verlangen des Arbeitnehmers (§ 105 Abs 4 Satz 2), der Arbeitnehmer danach zwei weitere Wochen, aber nur, wenn er den
  Betriebsrat zur Anfechtung verlangt hat und der Betriebsrat dem nicht nachkommt (Satz 3, RS0133000; ob der Betriebsrat dem Verlangen nachkommt, ist hier nicht geprüft: das Modell nennt nur das Fristende des
  Arbeitnehmers); ohne Betriebsrat, aber mit Errichtungspflicht, zwei Wochen ab Zugang (§ 107).
* **Rechtzeitigkeit (`rechtzeitigAm_grenzen`, `anfechtungsfrist_verschiebung`):** Am letzten Tag der Frist rechtzeitig, am Tag danach nicht mehr. Fällt das Ende auf einen freien Tag, rückt es nach § 33 Abs 2 AVG auf den nächsten anderen Tag: Zugang am 23. 12. 2026, zwei Wochen enden rechnerisch am Feiertag 6. 1. 2027 und damit am 7. 1. 2027.
* **Bei der Post reicht das Aufgeben (`anfechtung_aufgabe_zaehlt`):** Wer die Klage am letzten Tag zur Post gibt, ist rechtzeitig.
* **Entlassung (`beratungsfrist_entlassung`):** Beratung binnen drei Arbeitstagen nach der Verständigung, Betriebskalender als Parameter.

**Annahmen:** Zeitpunkte sind Kalendertage (`Grundlagen.Datum`). Fristen werden nach § 169 ArbVG mit §§ 32 und 33 AVG berechnet (`AVG.Fristen`): Der Tag des Ereignisses zählt nicht mit; eine Frist von einer oder
zwei Wochen endet mit Ablauf des benennungsgleichen Tages; fällt das Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder den 24. Dezember, ist der nächste andere Tag der letzte Tag der Frist (§ 33 Abs 2 AVG).
Welche Tage frei sind, gibt der Aufrufer als `Kalender` an (Beispiel: `AVG.Fristen.kalender2026`). Der Postlauf zählt nicht (§ 33 Abs 3 AVG, RS0052030):
Wird die Klage zur Post gegeben, ist der Tag der Aufgabe maßgeblich, sonst der Tag des Einlangens bei Gericht
(`anfechtungRechtzeitig`; `rechtzeitigAm` bekommt den maßgeblichen Tag). **Lesart:** Wurde der Betriebsrat vor der Kündigung überhaupt nicht verständigt (`Verstaendigung.keine`), ist die Kündigung nach dem Modell rechtsunwirksam
(`unwirksamOhneVerstaendigung`); ist zweifelhaft, ob eine Äußerung als Verständigung genügt (`Verstaendigung.zweifelhaft`), bleibt der Ausgang `offen`. Der Wortlaut des § 105 Abs 2 Satz 2 spricht nur von einer Kündigung „vor Ablauf dieser Frist“; die Frist beginnt mit der Verständigung, ohne sie läuft sie nicht ab. Ein Rechtssatz,
der das ausdrücklich sagt, wurde nicht gefunden (RIS-Abfrage zu § 105 Abs 1 und 2 am 10. 12. 2026 mit allen Rechtssätzen durchgesehen). Die Wirkung `ohneMangelDesVorverfahrens` heißt nur, dass die Kündigung nicht wegen des Vorverfahrens unwirksam ist; andere Gründe (Sozialwidrigkeit, Motiv,
Kündigungsschutzgesetze) bleiben offen (siehe `ArbVG.Kuendigungsanfechtung`).

* **Hemmung im Frühjahr 2020 (§ 170 Abs 2):** Die Anfechtungsfristen der §§ 105 Abs 4 und 107, die am 16. März 2020 liefen oder danach begannen, liefen bis
  30. April 2020 nicht weiter; die Tage bis dahin werden hinten angehängt (`coronaFristEnde`). Endet eine Frist vor dem 16. März rechnerisch und verschiebt sie
  § 33 Abs 2 AVG auf einen Tag ab dem 16. März, gibt das Modell keine Antwort. Die Wochenfrist des § 105 Abs 1 ist nicht gehemmt.

## Nicht modelliert

* Kündigungsfristen und -termine selbst (nicht im ArbVG), Inhalt der Stellungnahme (RS0101805) und der Verständigung (RS0051581, RS0051605, RS0051615), Anfechtungsgründe und ihr Erfolg
  (`ArbVG.Kuendigungsanfechtung`), Entlassungsanfechtung nach § 106 Abs 2 im Einzelnen, Wirkung der Klage bei unzuständigem Gericht (§ 105 Abs 4a), Kündigung von Betriebsratsmitgliedern
  (`ArbVG.Betriebsratsschutz`), Kündigung während des Verfahrens, Arbeitnehmer ohne Betriebsrat in Betrieben unter fünf Arbeitnehmern (andere Rechtsgrundlagen),
  die Pflicht zur Beratung auf Verlangen des Betriebsrats innerhalb der Frist (§ 105 Abs 2 Satz 1), die Pflicht, den Betriebsrat vom Ausspruch der Kündigung zu verständigen (§ 105 Abs 4 Satz 1; im Modell
  ist nur der Tag dieser Verständigung ein Eingabewert der Frist), die Klagsrücknahme des Betriebsrats (Abs 4 Satz 5) und der Vergleich sozialer Gesichtspunkte (Abs 3c, Abs 4 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 106, 107, 169 ArbVG | `kuendigungAusgesprochen_grenzen`, `anfechtungsfrist_nach_widerspruch`, `anfechtungsfrist_verschiebung`, `rechtzeitigAm_grenzen`, `beratungsfrist_entlassung`

namespace AustrianLawLean.ArbVG.Kuendigungsverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Kuendigungsanfechtung (BrStellung Anfechtender)
open AustrianLawLean.ArbVG.Betriebsrat (BrPerson gewoehnlicherArbeitnehmer BrGruppe)

/-- Lage des Betriebs für die Kündigung. -/
inductive BrLage where
  /-- Es besteht ein Betriebsrat (§ 105). -/
  | betriebsratBesteht
  /-- Es besteht keiner, aber es sind Organe der Arbeitnehmerschaft zu bilden (§ 107). -/
  | keinBetriebsratAberZuErrichten
  /-- Es besteht keiner und es ist keiner zu errichten (weniger als fünf Arbeitnehmer): weder § 105 noch § 107. -/
  | keineErrichtungspflicht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Lage des Betriebs:** `besteht` sagt, ob ein Betriebsrat besteht; `zuBilden` ist das Ergebnis von `Betriebsrat.organeZuBilden` (§ 40 Abs 1). -/
def brLage (besteht : Bool) (zuBilden : Wertung) : BrLage :=
  if besteht then .betriebsratBesteht
  else match zuBilden with
    | ja => .keinBetriebsratAberZuErrichten
    | nein => .keineErrichtungspflicht
    | offen => .offen

/-- Pflichten des Betriebsinhabers bei einer Kündigung: Verständigung des Betriebsrats und Wartefrist in Tagen. -/
structure PflichtenKuendigung where
  verstaendigung : Wertung
  wartefristTage : Option Nat
  deriving DecidableEq, Repr

/-- **Welche Pflichten hat der Betriebsinhaber bei einer Kündigung (§ 105 Abs 1 und 2 ArbVG)?** Mit Betriebsrat: verständigen und eine Woche (7 Tage) warten; sonst kein Vorverfahren
(RS0051100); `offen`: nicht entschieden. -/
def pflichtenBeiKuendigung : BrLage → PflichtenKuendigung
  | .betriebsratBesteht => { verstaendigung := ja, wartefristTage := some 7 }
  | .keinBetriebsratAberZuErrichten => { verstaendigung := nein, wartefristTage := none }
  | .keineErrichtungspflicht => { verstaendigung := nein, wartefristTage := none }
  | .offen => { verstaendigung := offen, wartefristTage := none }

/-- **Verständigung des Betriebsrats vor der Kündigung (§ 105 Abs 1).** `am d`: eine genügende Verständigung (eindeutig, bestimmt, verständlich, RS0051581, RS0051615) am Tag `d`; `keine`: keine
Verständigung vor der Kündigung (auch eine Gleichschrift erst mit der Kündigung, RS0051587); `zweifelhaft`: ob eine Äußerung als Verständigung genügt, ist nicht entschieden. -/
inductive Verstaendigung where
  | keine
  | am (tag : Datum)
  | zweifelhaft
  deriving DecidableEq, Repr

/-- Ergebnis zur Frage, ob die Kündigung vor Ablauf der Wochenfrist ausgesprochen wurde. -/
inductive AusspruchErgebnis where
  /-- Die Kündigung ist nicht wegen des Vorverfahrens unwirksam (andere Gründe bleiben offen). -/
  | ohneMangelDesVorverfahrens
  /-- Vor Ablauf der Wochenfrist ausgesprochen und keine Stellungnahme: rechtsunwirksam (§ 105 Abs 2 Satz 2). -/
  | unwirksamVorAblaufDerFrist
  /-- Ohne Verständigung ausgesprochen: nach dem Modell rechtsunwirksam (Lesart, siehe Annahmen). -/
  | unwirksamOhneVerstaendigung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ende der Wochenfrist nach § 169 ArbVG mit §§ 32, 33 AVG (Kalender `k`): eine Woche ab dem Tag `beginn`, danach § 33 Abs 2 AVG. -/
def wochenfristEnde (k : AVG.Fristen.Kalender) (beginn : Datum) : Datum := Datum.ofTag (AVG.Fristen.fristEndeWochen k beginn.toTag 1)

/-- **Wurde die Kündigung wirksam ausgesprochen (§ 105 Abs 2 Satz 2 ArbVG)?** Besteht ein Betriebsrat: Nach der Verständigung läuft eine Woche (Fristende nach §§ 32, 33 AVG); eine Kündigung am letzten Tag der Frist oder
früher ist rechtsunwirksam, außer der Betriebsrat hat schon (rechtzeitig) Stellung genommen (`stellungnahmeAbgegeben`: eine rechtzeitige und eindeutige Stellungnahme; eine verspätete oder unklare zählt nicht,
RS0132155, RS0101805). Ohne Verständigung `unwirksamOhneVerstaendigung` (Lesart); ist die Verständigung zweifelhaft, `offen`. Ohne Betriebsrat entfällt das Vorverfahren. -/
def kuendigungAusgesprochen (k : AVG.Fristen.Kalender) (lage : BrLage) (verstaendigt : Verstaendigung) (stellungnahmeAbgegeben : Bool) (tag : Datum) :
    AusspruchErgebnis :=
  match lage with
  | .betriebsratBesteht =>
      match verstaendigt with
      | .keine => .unwirksamOhneVerstaendigung
      | .zweifelhaft => .offen
      | .am v => if stellungnahmeAbgegeben || (wochenfristEnde k v).lt tag then .ohneMangelDesVorverfahrens else .unwirksamVorAblaufDerFrist
  | .keinBetriebsratAberZuErrichten => .ohneMangelDesVorverfahrens
  | .keineErrichtungspflicht => .ohneMangelDesVorverfahrens
  | .offen => .offen

/-- **Ende einer Anfechtungsfrist von `wochen` Wochen ab `beginn` mit der Hemmung des § 170 Abs 2:** Bis zum 30. April 2020 läuft die Frist nicht weiter, wenn sie
    am 16. März 2020 lief oder danach begann; der Tag des Ereignisses zählt nicht mit, danach gilt § 33 Abs 2 AVG. Fällt nur die Verschiebung nach § 33 Abs 2 in
    die Zeit der Hemmung, gibt es keine Antwort (`none`). -/
def coronaFristEnde (k : AVG.Fristen.Kalender) (beginn : Datum) (wochen : Nat) : Option Datum :=
  let a := beginn.toTag
  let e := a + 7 * wochen
  let h0 := (⟨2020, 3, 16⟩ : Datum).toTag
  let h1 := (⟨2020, 4, 30⟩ : Datum).toTag
  if e < h0 then
    let v := AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung e
    if v < h0 then some (Datum.ofTag v) else none
  else if h1 ≤ a then some (Datum.ofTag (AVG.Fristen.fristEndeWochen k a wochen))
  else some (Datum.ofTag (AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (e + (h1 - max a (h0 - 1)))))

/-- Ergebnis der Berechnung des Fristendes der Anfechtung. -/
inductive AnfechtungsFrist where
  /-- Die Frist endet mit Ablauf dieses Tages (nach §§ 32, 33 AVG, § 169 ArbVG). -/
  | bis (ende : Datum)
  /-- Dieser Anfechtende hat nach dem ArbVG kein Anfechtungsrecht. -/
  | keinAnfechtungsrecht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Fristende einer Anfechtungsfrist mit der Hemmung des § 170 Abs 2 als Ergebnis. -/
def anfechtungsfristAb (k : AVG.Fristen.Kalender) (beginn : Datum) (wochen : Nat) : AnfechtungsFrist :=
  match coronaFristEnde k beginn wochen with
  | some d => .bis d
  | none => .offen

/-- **Außerhalb der Hemmung des § 170 Abs 2 ArbVG:** Beginnt die Frist nicht vor dem 30. April 2020, rechnet `coronaFristEnde` wie §§ 32, 33 AVG. -/
theorem coronaFristEnde_nach_hemmung (k : AVG.Fristen.Kalender) (b : Datum) (w : Nat) (hb : (⟨2020, 4, 30⟩ : Datum).toTag ≤ b.toTag) :
    coronaFristEnde k b w = some (Datum.ofTag (AVG.Fristen.fristEndeWochen k b.toTag w)) := by
  have h01 : (⟨2020, 3, 16⟩ : Datum).toTag < (⟨2020, 4, 30⟩ : Datum).toTag := by decide
  unfold coronaFristEnde
  simp only []
  rw [ite_eq_right (by omega), ite_eq_left hb]

/-- Die Anfechtungsfrist ab einem Tag außerhalb der Hemmung. -/
theorem anfechtungsfristAb_nach_hemmung (k : AVG.Fristen.Kalender) (b : Datum) (w : Nat) (hb : (⟨2020, 4, 30⟩ : Datum).toTag ≤ b.toTag) :
    anfechtungsfristAb k b w = .bis (Datum.ofTag (AVG.Fristen.fristEndeWochen k b.toTag w)) := by
  simp [anfechtungsfristAb, coronaFristEnde_nach_hemmung k b w hb]

/-- **Fristende der Anfechtung einer Kündigung (§§ 105 Abs 4, 107 ArbVG).** Mit Betriebsrat: Der Betriebsrat ficht nur nach Widerspruch und nur auf Verlangen des Arbeitnehmers an (Satz 2), eine Woche nach
Verständigung vom Ausspruch; ohne Verlangen hat er kein Anfechtungsrecht. Der Arbeitnehmer ficht nach Widerspruch zwei Wochen nach Ablauf der Betriebsratsfrist selbst an, aber nur, wenn er den Betriebsrat zur
Anfechtung verlangt hat (Satz 3, RS0133000); ohne Widerspruch zwei Wochen nach Zugang. Ohne Betriebsrat mit Errichtungspflicht: Arbeitnehmer zwei Wochen nach Zugang. `verlangtVonBetriebsrat`: Der Arbeitnehmer
hat verlangt, dass der Betriebsrat anficht. Ob der Betriebsrat dem Verlangen nachkommt (dann ficht der Betriebsrat an, nicht der Arbeitnehmer), ist nicht modelliert. Die Hemmung im Frühjahr 2020
(§ 170 Abs 2) ist eingerechnet (`coronaFristEnde`). -/
def anfechtungsfrist (k : AVG.Fristen.Kalender) (lage : BrLage) (wer : Anfechtender) (br : BrStellung) (verlangtVonBetriebsrat : Bool)
    (verstaendigungVomAusspruch zugang : Datum) : AnfechtungsFrist :=
  match lage with
  | .betriebsratBesteht =>
      match wer, br with
      | .betriebsrat, .widerspruch =>
          if verlangtVonBetriebsrat then anfechtungsfristAb k verstaendigungVomAusspruch 1
          else .keinAnfechtungsrecht
      | .betriebsrat, _ => .keinAnfechtungsrecht
      | .arbeitnehmer, .widerspruch =>
          if verlangtVonBetriebsrat then
            match coronaFristEnde k verstaendigungVomAusspruch 1 with
            | some brEnde => anfechtungsfristAb k brEnde 2
            | none => .offen
          else .keinAnfechtungsrecht
      | .arbeitnehmer, _ => anfechtungsfristAb k zugang 2
  | .keinBetriebsratAberZuErrichten =>
      match wer with
      | .arbeitnehmer => anfechtungsfristAb k zugang 2
      | .betriebsrat => .keinAnfechtungsrecht
  | .keineErrichtungspflicht => .keinAnfechtungsrecht
  | .offen => .offen

/-- Rechtzeitigkeit der Anfechtung. -/
inductive Rechtzeitigkeit where
  /-- Am oder vor dem Fristende. -/
  | innerhalbDerFrist
  /-- Nach dem Fristende. -/
  | nachFristende
  /-- Kein Anfechtungsrecht nach dem ArbVG. -/
  | keinAnfechtungsrecht
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Ist die Kündigungsanfechtung rechtzeitig?** -/
def rechtzeitigAm (f : AnfechtungsFrist) (tag : Datum) : Rechtzeitigkeit :=
  match f with
  | .bis ende => if tag.le ende then .innerhalbDerFrist else .nachFristende
  | .keinAnfechtungsrecht => .keinAnfechtungsrecht
  | .offen => .offen

/-- **Rechtzeitig mit Postlauf (§ 169 ArbVG mit § 33 Abs 3 AVG, RS0052030):** `aufgabe`: Tag der Übergabe an die Post, falls so
eingebracht; dann zählt er, sonst der Tag des Einlangens bei Gericht. -/
def anfechtungRechtzeitig (f : AnfechtungsFrist) (eingelangt : Datum) (aufgabe : Option Datum) : Rechtzeitigkeit :=
  rechtzeitigAm f (aufgabe.getD eingelangt)

/-- Der nächste Arbeitstag nach `d` im Betriebskalender `istArbeitstag` (RS0111403; Suche höchstens `fuel` Tage, danach der Folgetag). -/
def naechsterArbeitstag (istArbeitstag : Datum → Bool) (d : Datum) : Nat → Datum
  | 0 => d.folgetag
  | k + 1 => if istArbeitstag d.folgetag then d.folgetag else naechsterArbeitstag istArbeitstag d.folgetag k

/-- **Ende der Beratungsfrist bei einer Entlassung (§ 106 Abs 1 ArbVG):** der dritte Arbeitstag nach dem Tag der Verständigung (der Tag der Verständigung zählt nicht mit). -/
def dritterArbeitstag (istArbeitstag : Datum → Bool) (verstaendigt : Datum) : Datum :=
  naechsterArbeitstag istArbeitstag (naechsterArbeitstag istArbeitstag (naechsterArbeitstag istArbeitstag verstaendigt 366) 366) 366

/-- Betriebskalender Montag bis Freitag (Beispiel). -/
def montagBisFreitag (d : Datum) : Bool := d.wochentag < 5

/-- Betriebskalender Montag bis Freitag ohne den 8. Dezember 2026 (Beispiel). -/
def montagBisFreitagOhneAchtenDezember (d : Datum) : Bool := d.wochentag < 5 && d != ⟨2026, 12, 8⟩

/-- **Satz (Pflichten bei Kündigung, § 105 Abs 1 und 2, RS0051100):** Mit Betriebsrat: verständigen und sieben Tage warten; ohne Betriebsrat kein Vorverfahren (mit oder ohne Errichtungspflicht);
`offen` bleibt offen. -/
theorem pflichtenBeiKuendigung_faelle :
    pflichtenBeiKuendigung .betriebsratBesteht = { verstaendigung := ja, wartefristTage := some 7 } ∧
    pflichtenBeiKuendigung .keinBetriebsratAberZuErrichten = { verstaendigung := nein, wartefristTage := none } ∧
    pflichtenBeiKuendigung .keineErrichtungspflicht = { verstaendigung := nein, wartefristTage := none } ∧
    pflichtenBeiKuendigung .offen = { verstaendigung := offen, wartefristTage := none } := by
  decide

/-- **Satz (Lage aus der Belegschaft, §§ 40, 105, 107):** Mit Betriebsrat: § 105. Ohne Betriebsrat mit fünf gewöhnlichen Arbeitnehmern: § 107; mit vier: weder noch; ist offen, ob die Organe zu bilden
sind, ist die Lage offen. -/
theorem brLage_aus_belegschaft :
    brLage true (AustrianLawLean.ArbVG.Betriebsrat.organeZuBilden (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter))) = .betriebsratBesteht ∧
    brLage false (AustrianLawLean.ArbVG.Betriebsrat.organeZuBilden (List.replicate 5 (gewoehnlicherArbeitnehmer .arbeiter))) =
      .keinBetriebsratAberZuErrichten ∧
    brLage false (AustrianLawLean.ArbVG.Betriebsrat.organeZuBilden (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter))) = .keineErrichtungspflicht ∧
    brLage false offen = .offen := by
  decide

/-- **Satz (Kündigung zu früh, Grenzen beidseitig, § 105 Abs 2 Satz 2):** Verständigung am 2. 3. 2026: am 9. 3. noch rechtsunwirksam, am 10. 3. nicht; mit schon abgegebener Stellungnahme auch am 4. 3.;
ohne Verständigung rechtsunwirksam (Lesart); bei zweifelhafter Verständigung offen; ohne Betriebsrat entfällt das Vorverfahren. Über den Jahreswechsel: Verständigung am 28. 12. 2026, Kündigung am 4. 1. 2027 noch zu früh, am 5. 1. nicht. -/
theorem kuendigungAusgesprochen_grenzen :
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 9⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 10⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) true ⟨2026, 3, 4⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht .keine false ⟨2026, 3, 20⟩ = .unwirksamOhneVerstaendigung ∧
    kuendigungAusgesprochen kalender2026 .keinBetriebsratAberZuErrichten .keine false ⟨2026, 3, 20⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 28⟩) false ⟨2027, 1, 4⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 28⟩) false ⟨2027, 1, 5⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .offen .keine false ⟨2026, 3, 20⟩ = .offen ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht .zweifelhaft false ⟨2026, 3, 20⟩ = .offen := by
  decide

/-- **Satz (ohne Widerspruch, § 105 Abs 4):** Der Arbeitnehmer ficht binnen zwei Wochen nach Zugang an: Zugang am 2. 3. 2026, letzter Tag der 16. 3.; der Betriebsrat hat ohne Widerspruch kein Recht. -/
theorem anfechtungsfrist_ohne_widerspruch :
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .zustimmung false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .zustimmung false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht := by
  decide +kernel

/-- **Satz (nach Widerspruch, § 105 Abs 4, RS0133000):** Zugang und Verständigung vom Ausspruch am 2. 3. 2026: Auf Verlangen des Arbeitnehmers ficht der Betriebsrat bis 9. 3. an, der Arbeitnehmer bis 23. 3.;
ohne Verlangen hat weder der Betriebsrat noch der Arbeitnehmer ein Recht. -/
theorem anfechtungsfrist_nach_widerspruch :
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 9⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .widerspruch false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 23⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht := by
  decide +kernel

/-- **Satz (ohne Betriebsrat, § 107):** Mit Errichtungspflicht: zwei Wochen nach Zugang (Zugang am 28. 12. 2026: bis 11. 1. 2027); ohne Errichtungspflicht oder offen: kein Recht bzw. offen. -/
theorem anfechtungsfrist_ohne_betriebsrat :
    anfechtungsfrist kalender2026 .keinBetriebsratAberZuErrichten .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ = .bis ⟨2027, 1, 11⟩ ∧
    anfechtungsfrist kalender2026 .keinBetriebsratAberZuErrichten .betriebsrat .keineStellungnahme false ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .keineErrichtungspflicht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .offen .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ = .offen := by
  decide +kernel

/-- **Satz (Rechtzeitigkeit, Grenzen beidseitig):** Fristende 16. 3. 2026: am 16. 3. innerhalb, am 17. 3. nach dem Fristende; `keinAnfechtungsrecht` und `offen` bleiben erhalten. -/
theorem rechtzeitigAm_grenzen :
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = .nachFristende ∧
    rechtzeitigAm .keinAnfechtungsrecht ⟨2026, 3, 16⟩ = .keinAnfechtungsrecht ∧ rechtzeitigAm .offen ⟨2026, 3, 16⟩ = .offen := by
  decide

/-- Freie Tage 2020 für die Beispiele (Feiertage, Karfreitag); nicht gegen das Feiertagsruhegesetz geprüft. -/
def beispielKalender2020 : AVG.Fristen.Kalender where
  keineFeiertage := [AVG.Fristen.tagNr 2020 4 10]
  freieTage := [AVG.Fristen.tagNr 2020 4 10, AVG.Fristen.tagNr 2020 4 13, AVG.Fristen.tagNr 2020 5 1, AVG.Fristen.tagNr 2020 5 21, AVG.Fristen.tagNr 2020 6 1,
    AVG.Fristen.tagNr 2020 6 11]

/-- **Satz (Hemmung im Frühjahr 2020, § 170 Abs 2), Grenzen:** Frist vor dem 16. März abgelaufen: ungehemmt; verschiebt nur § 33 Abs 2 AVG sie auf den 16. März
(Beginn 7. 3., rechnerisch Samstag, 14. 3.): keine Antwort; rechnerisches Ende am 16. 3.: gehemmt bis 4. 5. (der 1. Mai ist Staatsfeiertag); Beginn am 15. 3.: 7. 5.; am 1. 3. vier Wochen und am 1. 4.
zwei Wochen: 14. 5.; ab dem 30. April ungehemmt. Nach Widerspruch ab 16. 3.: Betriebsrat bis 7. 5., Arbeitnehmer bis 22. 5. 2020 (der 21. 5. ist Christi Himmelfahrt;
Kalender `beispielKalender2020`). -/
theorem coronaFristEnde_grenzen :
    coronaFristEnde beispielKalender2020 ⟨2020, 3, 2⟩ 1 = some ⟨2020, 3, 9⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 2, 29⟩ 1 = some ⟨2020, 3, 9⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 3, 7⟩ 1 = none ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 3, 9⟩ 1 = some ⟨2020, 5, 4⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 3, 15⟩ 1 = some ⟨2020, 5, 7⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 3, 1⟩ 4 = some ⟨2020, 5, 14⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 4, 1⟩ 2 = some ⟨2020, 5, 14⟩ ∧
    coronaFristEnde beispielKalender2020 ⟨2020, 4, 30⟩ 2 = some ⟨2020, 5, 14⟩ ∧
    anfechtungsfrist beispielKalender2020 .betriebsratBesteht .betriebsrat .widerspruch true ⟨2020, 3, 16⟩ ⟨2020, 3, 16⟩ = .bis ⟨2020, 5, 7⟩ ∧
    anfechtungsfrist beispielKalender2020 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2020, 3, 16⟩ ⟨2020, 3, 16⟩ = .bis ⟨2020, 5, 22⟩ := by
  decide +kernel

/-- **Satz (Postlauf, § 33 Abs 3 AVG):** Fristende 16. 3. 2026: aufgegeben am 16. 3., eingelangt am 20. 3.: rechtzeitig; aufgegeben am
17. 3.: nicht; ohne Aufgabe zählt das Einlangen. -/
theorem anfechtung_aufgabe_zaehlt :
    anfechtungRechtzeitig (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ (some ⟨2026, 3, 16⟩) = .innerhalbDerFrist ∧
    anfechtungRechtzeitig (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ (some ⟨2026, 3, 17⟩) = .nachFristende ∧
    anfechtungRechtzeitig (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ none = .nachFristende := by
  decide

/-- **Satz (Verschiebung nach § 33 Abs 2 AVG, § 169 ArbVG):** Zugang am Mittwoch, 23. 12. 2026: Zwei Wochen enden rechnerisch am 6. 1. 2027 (Heilige Drei Könige), die Frist daher am 7. 1.; Zugang am Freitag, 18. 12. 2026:
rechnerisch Neujahr 2027 (Freitag), dann Samstag und Sonntag: Ende am Montag, 4. 1. 2027. Wochenfrist des Betriebsrats nach Verständigung am Samstag, 5. 12. 2026: rechnerisch Samstag, 12. 12., Ende am Montag, 14. 12.; die Kündigung am 14. 12.
ist deshalb noch zu früh, am 15. 12. nicht. -/
theorem anfechtungsfrist_verschiebung :
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 23⟩ ⟨2026, 12, 23⟩ = .bis ⟨2027, 1, 7⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 18⟩ ⟨2026, 12, 18⟩ = .bis ⟨2027, 1, 4⟩ ∧
    wochenfristEnde kalender2026 ⟨2026, 12, 5⟩ = ⟨2026, 12, 14⟩ ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 14⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 15⟩ = .ohneMangelDesVorverfahrens := by
  decide +kernel

/-- **Satz (Übereinstimmung mit `Kuendigungsanfechtung`):** Das Fristende in Kalendertagen entspricht den Tagen ab Zugang dort: zwei Wochen ab Zugang sind Tag 14 (`letzterTagOhneBetriebsrat`), nach Widerspruch
Tag 21 ab der Verständigung. -/
theorem uebereinstimmung_mit_tagen :
    (Datum.plusTage ⟨2026, 3, 2⟩ 14).toTag - (⟨2026, 3, 2⟩ : Datum).toTag = AustrianLawLean.ArbVG.Kuendigungsanfechtung.letzterTagOhneBetriebsrat ∧
    (Datum.plusTage ⟨2026, 3, 2⟩ (7 + 14)).toTag - (⟨2026, 3, 2⟩ : Datum).toTag = 21 := by
  decide

/-- **Satz (Entlassung, drei Arbeitstage, § 106 Abs 1):** Verständigung am Freitag, 4. 12. 2026: Montag bis Freitag: Ende am Mittwoch, 9. 12.; Verständigung am Mittwoch, 2. 12.: Ende am Montag, 7. 12.; ist der
8. Dezember im Betrieb kein Arbeitstag, endet die Frist am Donnerstag, 10. 12. (RS0111403: der Betriebskalender entscheidet). -/
theorem beratungsfrist_entlassung :
    dritterArbeitstag montagBisFreitag ⟨2026, 12, 4⟩ = ⟨2026, 12, 9⟩ ∧
    dritterArbeitstag montagBisFreitag ⟨2026, 12, 2⟩ = ⟨2026, 12, 7⟩ ∧
    dritterArbeitstag montagBisFreitagOhneAchtenDezember ⟨2026, 12, 4⟩ = ⟨2026, 12, 10⟩ := by
  decide

end AustrianLawLean.ArbVG.Kuendigungsverfahren
