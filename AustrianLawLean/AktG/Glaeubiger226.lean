import AustrianLawLean.AktG.Ueberpruefung225c
import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.AktG.Vereinfacht231
import AustrianLawLean.AktG.Verteilung212
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Gläubigerschutz, Haftung und Anfechtung nach der Verschmelzung (§§ 226 bis 230 AktG)

Gläubiger der beteiligten Gesellschaften können unter Bedingungen eine Sicherheit verlangen. Vorstand und Aufsichtsrat der untergehenden Gesellschaft haften für
Schäden aus der Verschmelzung; dieser Anspruch wird nur über einen **besonderen Vertreter** geltend gemacht, den das Gericht bestellt. Ist die Verschmelzung im
Firmenbuch eingetragen, bleibt sie bestehen.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 226 (`NOR40248483`), § 227 (`NOR40070171`), § 228 (`NOR40109387`), § 229 (`NOR40070173`), § 230 (`NOR12038749`).
Die Meldefrist des § 226 läuft seit 1. Dezember 2022 (§ 262 Abs 44) ab der Eintragung, davor ab deren Veröffentlichung (`NOR40119932`).

Zitate:
* **§ 226 AktG:**
  * § 226 Abs 1 Satz 1: „Den Gläubigern der beteiligten Gesellschaften ist, wenn sie sich binnen sechs Monaten nach der Eintragung der Verschmelzung zu diesem Zwecke melden, Sicherheit zu leisten, soweit sie nicht Befriedigung verlangen können; dieses Recht steht den Gläubigern jedoch nur zu, wenn sie glaubhaft machen, daß durch die Verschmelzung die Erfüllung ihrer Forderung gefährdet wird.“
  * § 226 Abs 1 Satz 2: „Die Gläubiger sind in der Veröffentlichung der Eintragung auf dieses Recht hinzuweisen.“
  * § 226 Abs 2: „Das Recht, Sicherheitsleistung zu verlangen, steht solchen Gläubigern nicht zu, die im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer nach gesetzlicher Vorschrift zu ihrem Schutz errichteten und behördlich überwachten Deckungsmasse haben.“
  * § 226 Abs 3: „Den Inhabern von Schuldverschreibungen und Genußrechten sind gleichwertige Rechte zu gewähren oder die Änderung der Rechte oder das Recht selbst angemessen abzugelten.“
* **§ 227 AktG:**
  * § 227 Abs 1 Satz 1: „Die Mitglieder des Vorstands und des Aufsichtsrats der übertragenden Gesellschaft sind als Gesamtschuldner zum Ersatz des Schadens verpflichtet, den diese Gesellschaft, ihre Aktionäre und ihre Gläubiger durch die Verschmelzung erleiden.“
  * § 227 Abs 1 Satz 2: „Sie können sich von der Schadenersatzpflicht durch den Gegenbeweis befreien, daß sie ihre Sorgfaltspflicht beobachtet haben; § 84 Abs. 4 erster Satz gilt nicht.“
  * § 227 Abs 2 Satz 1: „Für diese Ansprüche sowie weitere Ansprüche, die sich für und gegen die übertragende Gesellschaft nach den allgemeinen Vorschriften auf Grund der Verschmelzung ergeben, gilt die übertragende Gesellschaft als fortbestehend.“
  * § 227 Abs 2 Satz 2: „Forderungen und Schulden vereinigen sich insoweit durch die Verschmelzung nicht.“
  * § 227 Abs 3: „Die Ansprüche aus Abs. 1 verjähren in fünf Jahren seit dem Tage, an dem die Eintragung der Verschmelzung in das Firmenbuch gemäß § 10 UGB als bekanntgemacht gilt.“
* **§ 228 AktG:**
  * § 228 Abs 1 Satz 1: „Die Ansprüche gemäß § 227 Abs. 1 und 2 können nur durch einen besonderen Vertreter geltend gemacht werden.“
  * § 228 Abs 1 Satz 2: „Das Gericht des Sitzes der übertragenden Gesellschaft hat einen Vertreter auf Antrag eines Aktionärs oder eines Gläubigers dieser Gesellschaft zu bestellen.“
  * § 228 Abs 1 Satz 3: „Antragsberechtigt sind nur Aktionäre, die auch gemäß § 225c Abs. 3 Z 2 antragsberechtigt wären.“
  * § 228 Abs 1 Satz 4: „Gläubiger sind nur antragsberechtigt, wenn sie von der übernehmenden Gesellschaft keine Befriedigung oder Sicherstellung erlangen können.“
  * § 228 Abs 2 Satz 1: „Der Vertreter hat unter Hinweis auf den Zweck seiner Bestellung die Aktionäre und die Gläubiger der übertragenden Gesellschaft aufzufordern, die Ansprüche gemäß § 227 Abs. 1 und 2 innerhalb einer angemessenen Frist, die mindestens einen Monat zu betragen hat, anzumelden.“
  * § 228 Abs 2 Satz 2: „Die Aufforderung ist gemäß § 18 zu veröffentlichen.“
  * § 228 Abs 3 Satz 1: „Den Betrag, der aus der Geltendmachung der Ansprüche der übertragenden Gesellschaft erzielt wird, hat der Vertreter zur Befriedigung der Gläubiger der übertragenden Gesellschaft zu verwenden, soweit diese nicht durch die übernehmende Gesellschaft befriedigt oder sichergestellt sind.“
  * § 228 Abs 3 Satz 2: „Der Rest wird unter die Aktionäre verteilt; für die Verteilung gilt § 212 Abs. 2 und 3 sinngemäß.“
  * § 228 Abs 3 Satz 3: „Gläubiger und Aktionäre, die sich nicht fristgemäß gemeldet haben, werden bei der Verteilung nicht berücksichtigt.“
  * § 228 Abs 4 Satz 1: „Der besondere Vertreter hat Anspruch auf Ersatz der notwendigen baren Auslagen sowie auf Belohnung für seine Mühewaltung.“
  * § 228 Abs 4 Satz 2: „Diese Beträge bestimmt das Gericht.“
  * § 228 Abs 4 Satz 3: „Es bestimmt nach den gesamten Verhältnissen des einzelnen Falls, in welchem Umfang die Auslagen und die Entlohnung von beteiligten Aktionären und Gläubigern zu tragen sind.“
* **§ 229 AktG:**
  * § 229: „Ansprüche auf Schadenersatz, die sich auf Grund der Verschmelzung gegen ein Mitglied des Vorstands oder des Aufsichtsrats der übernehmenden Gesellschaft ergeben, verjähren in fünf Jahren seit dem Tag, an dem die Eintragung der Verschmelzung in das Firmenbuch gemäß § 10 UGB als bekanntgemacht gilt.“
* **§ 230 AktG:**
  * § 230 Abs 1: „Nach der Eintragung der Verschmelzung in das Firmenbuch ist eine Anfechtung des Verschmelzungsbeschlusses der übertragenden Gesellschaft gegen die übernehmende Gesellschaft zu richten.“
  * § 230 Abs 2 Satz 1: „Mängel der Verschmelzung lassen die Wirkungen der Eintragung gemäß § 225a Abs. 3 unberührt.“
  * § 230 Abs 2 Satz 2: „Das auf Anfechtung oder Feststellung der Nichtigkeit eines Verschmelzungsbeschlusses gerichtete Begehren kann ohne Vorliegen der Voraussetzungen des § 235 ZPO auf den Ersatz des Schadens, der dem Kläger aus der auf dem Beschluß beruhenden Eintragung der Verschmelzung im Firmenbuch entstanden ist, abgeändert oder auf Ersatz der Prozeßkosten eingeschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), `--gericht Justiz`: ‚AktG §226‘ 11 Treffer, ‚AktG §227‘ 1, ‚AktG §228‘ und ‚AktG §229‘ keiner, ‚AktG §230‘ 3; dazu Suchen nach ‚§ 227 AktG‘ und ‚§ 228 AktG‘ in den Entscheidungstexten
(Treffer nicht durchgesehen).

* **OGH RS0114654** (6Ob121/00p, `ECLI:AT:OGH0002:2001:RS0114654`): »Die Sicherstellung nach § 226 Abs 1 AktG ist durch Klage (im streitigen Verfahren) gegen die übernehmende Gesellschaft geltend zu machen.«
* **OGH RS0123026** (6Ob235/07p u. a., `ECLI:AT:OGH0002:2007:RS0123026`): »Ein Umgründungsvorgang muss nicht zwingend zur Verbesserung der Situation der Gläubiger führen.«
* **OGH RS0112747** (6Ob4/99b u. a., `ECLI:AT:OGH0002:1999:RS0112747`), zu den §§ 225a bis 227: »Diese Gläubigerschutzbestimmungen sind keine abschließende Regelung.« Sie greifen erst nach der Wirksamkeit und
  ersetzen nicht die Prüfung nach dem Kapitalerhaltungsgrundsatz vorher.
* **OGH RS0133049** (6Ob210/19d, `ECLI:AT:OGH0002:2019:RS0133049`), zum Bestandschutz: »Nach der Eintragung der Umwandlung (Verschmelzung) in das Firmenbuch kann selbst bei schwersten Mängeln keine Anfechtungs- oder Nichtigkeitsklage erhoben werden; vor Eintragung erhobene Anfechtungs- oder Nichtigkeitsklagen müssen in Schadenersatzklagen geändert oder auf Kosten eingeschränkt werden.«
* **OGH RS0133048** (6Ob210/19d, `ECLI:AT:OGH0002:2019:RS0133048`): »Daher können danach zwar Mängel wahrgenommen werden, aber nicht zur Rückgängigmachung einer einmal wirksam gewordenen Umwandlung (Verschmelzung) führen.«

## Spannungen

### Muss oder darf der Kläger nach der Eintragung umstellen?
**Art:** Höchstgericht

**Wortlaut:** § 230 Abs 2 Satz 2 AktG „auf den Ersatz des Schadens, der dem Kläger aus der auf dem Beschluß beruhenden Eintragung der Verschmelzung im Firmenbuch entstanden ist, abgeändert oder auf Ersatz der Prozeßkosten eingeschränkt werden“ (`NOR12038749`)

**Rechtsprechung:** OGH RS0133049 (6Ob210/19d) »müssen in Schadenersatzklagen geändert oder auf Kosten eingeschränkt werden«

**Modell:** `aenderungOhne235_230` rechnet, dass die Änderung ohne § 235 ZPO möglich ist; ob eine nicht geänderte Klage abzuweisen ist, rechnet es nicht.

### Kann nach der Eintragung noch neu geklagt werden?
**Art:** Höchstgericht

**Wortlaut:** § 230 Abs 1 AktG „Nach der Eintragung der Verschmelzung in das Firmenbuch ist eine Anfechtung des Verschmelzungsbeschlusses der übertragenden Gesellschaft gegen die übernehmende Gesellschaft zu richten.“ (`NOR12038749`)

**Rechtsprechung:** OGH RS0133049 (6Ob210/19d) »kann selbst bei schwersten Mängeln keine Anfechtungs- oder Nichtigkeitsklage erhoben werden«

**Modell:** `neueKlageNachEintragung230` führt beide Sichten: Der Wortlaut nennt den Klagegegner und schließt eine neue Klage nicht aus (nicht geregelt), die Rechtsprechung schließt sie aus.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 228 Abs 1 Satz 3 verweist auf die Antragsberechtigung nach ‚§ 225c Abs. 3 Z 2‘. Diese Z 2 gibt es seit 10. November 2011 nicht mehr (Aufhebung durch den VfGH, BGBl I 98/2011). Mögliches
  Redaktionsversehen. Wer die alten Schwellen erfüllt, ist nach den beiden naheliegenden Lesarten berechtigt (Verweis leer: keine Schwelle; Verweis starr: alte Schwellen), das Modell rechnet `besteht`; darunter `offen`.
  Eine dritte Lesart, wonach seit der Aufhebung niemand mehr antragsberechtigt wäre, hält das Modell für fernliegend und rechnet sie nicht.
* § 228 Abs 3 sagt nicht, wie die Gläubiger verteilt werden, wenn das Geld nicht für alle reicht.
* § 226 verlangt anders als § 178 Abs 1 (Kapitalherabsetzung) eine glaubhafte Gefährdung der Forderung.

## Befunde

* **Sicherheit nur bei rechtzeitiger Meldung und Gefährdung (`sicherheit_226`).**
* **Vorstand und Aufsichtsrat haften, wenn sie ihre Sorgfalt nicht beweisen; gehören alle Aktien der übernehmenden Gesellschaft, nicht gegenüber der untergehenden Gesellschaft und ihrem Aktionär (`haftung_227`).**
* **Fünf Jahre ab der Bekanntmachung der Eintragung, nicht ab Kenntnis (`verjaehrung_227`).**
* **Befund:** Die fünf Jahre Verjährung werden um die Frühjahrspause 2020 verlängert: Wer die Verschmelzung im März 2020 bekannt gemacht fand, hat bis Ende April 2025 Zeit (`verjaehrung_227`).
* **Erst die Gläubiger, dann die Aktionäre; wer sich nicht meldet, geht leer aus (`verteilung_228`).**
* **Reicht das Geld nicht einmal für die Einlagen, wird keine Nachzahlung errechnet (`verteilung_ungleiche_einlagen_228`).** Ob der Vertreter sie einfordern kann, ist offen; ausgewiesen wird nur, was jeder jedenfalls bekommt.
* **Nach der Eintragung bleibt die Verschmelzung; neu anfechten kann man nach der Rechtsprechung nicht mehr (`anfechtung_230`).**

**Annahmen:** (1) Die Fünfjahresfrist wird wie eine Frist für eine Handlung verschoben (§ 903 ABGB, Art 5 EuFrÜb). (2) Schaden und Kausalität sind festgestellt.

## Nicht modelliert

* Die Höhe des Schadens, das Verhältnis zu allgemeinen Haftungsregeln, die Entlohnung des besonderen Vertreters (Gericht), der Klagewechsel im Einzelnen (§ 235 ZPO) und die Anfechtungsgründe (§§ 195 ff).
  Die Verteilung bei Gattungen mit verschiedenen Rechten bei der Verteilung wird nicht gerechnet (`Anteile228.nichtGerechnet`; § 212 Abs 2 sagt nicht, wie).
  Bei ungleichen Einlagen rechnet `verteilung228` mit `AktG.Verteilung212.verteilung212` (§ 212 Abs 3 sinngemäß), berücksichtigt aber nur die gemeldeten Aktionäre (§ 228 Abs 3 Satz 3)
  auch beim Verlust nach Anteilen (Lesart). Ob der besondere Vertreter ausstehende Einlagen einziehen kann, sagt § 228 nicht ausdrücklich; wo nach § 212 Abs 3 Satz 2
  nachzuzahlen wäre, gibt `Anteile228.nachzahlungOffen` keine Forderung aus, sondern nur, was jeder Aktionär jedenfalls bekommt.
* @nicht-modelliert p228/abs4/satz2: Festsetzung der Beträge durch das Gericht.
* @nicht-modelliert p228/abs4/satz3: Ermessen des Gerichts, wie weit Aktionäre und Gläubiger die Auslagen und die Entlohnung tragen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 226–230 AktG, OGH RS0114654, RS0133049 | `sicherheit_226`, `haftung_227`, `verjaehrung_227`, `verteilung_228`, `anfechtung_230`

namespace AustrianLawLean.AktG.Glaeubiger226

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)
open AustrianLawLean.AktG.Ueberpruefung225c (Minderheit225c mindestbeteiligungErfuellt225c aufhebungZ2 fassung225c)
open AustrianLawLean.AktG.Vereinfacht231 (Gegenueber232 haftung232)

/-- Beginn der gelesenen Fassung des § 226 davor (Frist ab Veröffentlichung). -/
def fassung226alt : Datum := ⟨2010, 8, 1⟩
/-- Beginn der gelesenen Fassungen der §§ 227, 229 und 230. -/
def fassung227 : Datum := ⟨1996, 7, 1⟩
/-- Beginn der gelesenen Fassung des § 228. -/
def fassung228 : Datum := ⟨2009, 8, 1⟩

/-! ## § 226: Gläubigerschutz -/

/-- **§ 226 Abs 1 Satz 1 und Abs 2:** Sicherheit, wenn die Meldung binnen sechs Monaten erfolgt und die Gefährdung glaubhaft ist, ‚soweit‘ keine Befriedigung verlangt werden kann (dann `ausgeschlossen`; Rechenweg `GmbHG.Verschmelzung96.sicherheit96`, der den Verweis des § 96 Abs 2 GmbHG rechnet). Der Fristbeginn ist seit 1. Dezember 2022 die Eintragung, davor ihre Veröffentlichung (dann ist sie anzugeben). Vor dem 1. August 2010 `none`.
    * @key 10002070/p226/abs1/satz1
    * @key 10002070/p226/abs2 -/
def sicherheit226 (k : Fristkalender) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag)
    (deckungsmasse : Bool) (gefaehrdung befriedigungVerlangbar : Wertung) : Option Ausgang :=
  if Datum.lt eintragung.val fassung226alt then none
  else AustrianLawLean.GmbHG.Verschmelzung96.sicherheit96 k eintragung veroeffentlichung meldung deckungsmasse gefaehrdung befriedigungVerlangbar

/-- **§ 226 Abs 1 Satz 2:** Die Gläubiger sind in der Veröffentlichung der Eintragung auf das Recht hinzuweisen.
    * @key 10002070/p226/abs1/satz2 -/
def hinweisInVeroeffentlichung226 (tag : Datum) (enthalten : Bool) : Option Ausgang :=
  seitTag fassung226alt tag (if enthalten then .besteht else .ausgeschlossen)

/-- **§ 226 Abs 3:** Inhaber von Schuldverschreibungen und Genussrechten sind abzufinden durch gleichwertige Rechte, die angemessene Abgeltung der Änderung oder die angemessene Abgeltung des Rechts selbst; eines genügt.
    * @key 10002070/p226/abs3 -/
def sonderrechteGewahrt226 (tag : Datum) (gleichwertigeRechte aenderungAbgegolten rechtAbgegolten : Wertung) : Option Ausgang :=
  seitTag fassung226alt tag (match Wertung.oder gleichwertigeRechte (Wertung.oder aenderungAbgegolten rechtAbgegolten) with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-! ## § 227: Haftung der Organe der übertragenden Gesellschaft -/

/-- Wer in Anspruch genommen wird. -/
inductive Organ227 where
  /-- Vorstand der übertragenden Gesellschaft. -/
  | vorstand
  /-- Aufsichtsrat der übertragenden Gesellschaft. -/
  | aufsichtsrat
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis der Haftung. -/
inductive Ersatz227 where
  /-- Gesamtschuldnerisch zum Ersatz verpflichtet (Betrag in Cent). -/
  | schuldet (betragCent : Nat)
  /-- Befreit durch den Gegenbeweis. -/
  | befreit
  /-- Offen. -/
  | offen
  /-- Von § 227 Abs 1 nicht erfasst. -/
  | nichtErfasst
  /-- Keine Haftung gegenüber dieser Person, weil alle Aktien der übernehmenden Gesellschaft gehören (§ 232 Abs 1 Satz 2). -/
  | keineHaftung
  deriving DecidableEq, Repr

/-- Wer den Schaden erlitten hat. -/
inductive Geschaedigter227 where
  /-- Die übertragende Gesellschaft. -/
  | gesellschaft
  /-- Ein Aktionär. -/
  | aktionaer
  /-- Ein Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 227 Abs 1:** Die Organe schulden den Schaden der Gesellschaft, ihrer Aktionäre und Gläubiger, wenn sie nicht beweisen, ihre Sorgfaltspflicht beobachtet zu haben (Wertung). Ein Beschluss der Hauptversammlung ist keine Befreiung (§ 84 Abs 4 Satz 1 gilt nicht) und darum keine Eingabe. Gehören alle Aktien der übernehmenden Gesellschaft, haften sie nach § 232 Abs 1 Satz 2 nicht gegenüber der Gesellschaft und ihrem Aktionär (`Vereinfacht231.haftung232`). Ob § 232 gilt, hängt nach § 262 Abs 24 am Tag `bereitstellung` (Unterlagen bereitgestellt oder Verzicht wirksam); vor dem 1. August 2011 in diesem Fall `none`.
    * @key 10002070/p227/abs1/satz1
    * @key 10002070/p227/abs1/satz2 -/
def ersatz227 (tag bereitstellung : Datum) (organ : Organ227) (geschaedigt : Geschaedigter227) (alleAktien : Bool) (sorgfaltBewiesen : Wertung)
    (schadenCent : Nat) : Option Ersatz227 :=
  let grund : Ersatz227 := match organ with
    | .anderer => .nichtErfasst
    | _ => match sorgfaltBewiesen with
      | .ja => .befreit
      | .nein => .schuldet schadenCent
      | .offen => .offen
  let gegenueber : Gegenueber232 := match geschaedigt with
    | .gesellschaft => .gesellschaft
    | .aktionaer => .aktionaer
    | .glaeubiger => .andere
  if organ ≠ .anderer ∧ alleAktien ∧ gegenueber ≠ .andere then
    (haftung232 bereitstellung alleAktien gegenueber).map (fun h => if h = .ausgeschlossen then .keineHaftung else grund)
  else seitTag fassung227 tag grund

/-- **§ 227 Abs 2:** Für diese und weitere Ansprüche gilt die übertragende Gesellschaft als fortbestehend; insoweit vereinigen sich Forderungen und Schulden nicht.
    * @key 10002070/p227/abs2/satz1
    * @key 10002070/p227/abs2/satz2 -/
def vereinigung227 (tag : Datum) (anspruchNach227OderAllgemeinAusVerschmelzung : Bool) : Option Ausgang :=
  seitTag fassung227 tag (if anspruchNach227OderAllgemeinAusVerschmelzung then .ausgeschlossen else .nichtGeregelt)

/-- **§ 227 Abs 3 und § 229:** Rechtzeitig geltend gemacht? Fünf Jahre seit dem Tag, an dem die Eintragung als bekannt gemacht gilt (nicht seit der Kenntnis wie § 84 Abs 6); freie Tage nach § 903 ABGB. Die Tage vom 22. März bis 30. April 2020 zählen nicht mit (§ 2 1. COVID-19-JuBG, `Grundlagen.HemmungFruehjahr2020`; OGH 4 Ob 210/23w zur Verjährung). Danach nein, außer eine Straftat im Sinn des § 1489 Satz 2 ABGB kommt in Frage (dann offen, wie `SchaedlicherEinfluss.verjaehrungRechtzeitig101`).
    * @key 10002070/p227/abs3
    * @key 10002070/p229/t1
    * @key 20011087/p2/t1 -/
def rechtzeitig227 (k : Fristkalender) (bekanntgemacht : Datum) (geltend : Datum) (straftat1489 : Wertung) : Option Wertung :=
  seitTag fassung227 bekanntgemacht
    (match (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k bekanntgemacht (fun d => Datum.plusJahre d 5)).rechtzeitig geltend.toTag with
      | .ja => .ja
      | w => if straftat1489 = .nein then w else .offen)

/-! ## § 228: besonderer Vertreter -/

/-- **§ 228 Abs 1 Satz 1:** Die Ansprüche nach § 227 Abs 1 und 2 können ‚nur‘ durch einen besonderen Vertreter geltend gemacht werden.
    * @key 10002070/p228/abs1/satz1 -/
def geltendmachung228 (tag : Datum) (durchBesonderenVertreter : Bool) : Option Ausgang :=
  seitTag fassung228 tag (if durchBesonderenVertreter then .besteht else .ausgeschlossen)

/-- **§ 228 Abs 1 Satz 2 und 3:** Darf ein Aktionär die Bestellung beantragen (Gericht des Sitzes der übertragenden Gesellschaft)? ‚Nur‘ wer nach § 225c Abs 3 Z 2 antragsberechtigt wäre: bis 9. November 2011 mit der Mindestbeteiligung. Seit der Aufhebung der Z 2 Lesart: Wer die alten Schwellen erfüllt, ist nach beiden naheliegenden Lesarten des Verweises (leer oder starr) berechtigt; darunter `offen`.
    * @key 10002070/p228/abs1/satz2
    * @key 10002070/p228/abs1/satz3 -/
def antragAktionaer228 (antragstag : Datum) (m : Minderheit225c) : Option Ausgang :=
  seitTag fassung228 antragstag (if Datum.lt antragstag aufhebungZ2 then
      (if mindestbeteiligungErfuellt225c m then .besteht else .ausgeschlossen)
    else (if mindestbeteiligungErfuellt225c m then .besteht else .offen))

/-- **§ 228 Abs 1 Satz 2 und 4:** Ein Gläubiger ist ‚nur‘ antragsberechtigt, wenn er von der übernehmenden Gesellschaft keine Befriedigung oder Sicherstellung erlangen kann.
    * @key 10002070/p228/abs1/satz2
    * @key 10002070/p228/abs1/satz4 -/
def antragGlaeubiger228 (tag : Datum) (befriedigungOderSicherheitErlangbar : Wertung) : Option Ausgang :=
  seitTag fassung228 tag (match befriedigungOderSicherheitErlangbar with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen)

/-- **§ 228 Abs 2 Satz 1 und 2:** Ist die Aufforderung in Ordnung? Frist zur Anmeldung angemessen (Wertung), mindestens einen Monat ab der Veröffentlichung gemäß § 18.
    * @key 10002070/p228/abs2/satz1
    * @key 10002070/p228/abs2/satz2 -/
def aufforderungInOrdnung228 (veroeffentlichung : KalenderTag) (gemaess18 : Bool) (fristende : KalenderTag) (angemessen : Wertung) : Option Wertung :=
  seitTag fassung228 veroeffentlichung.val (Wertung.und
    (Wertung.ofBool (gemaess18 && decide ((Datum.plusMonate veroeffentlichung.val 1).toTag ≤ fristende.val.toTag))) angemessen)

/-- Eine Gläubigerin oder ein Gläubiger der übertragenden Gesellschaft. -/
structure Glaeubiger228 where
  /-- Forderung in Cent. -/
  forderung : Nat
  /-- Durch die übernehmende Gesellschaft befriedigt oder sichergestellt. -/
  gedeckt : Nat
  /-- Fristgemäß gemeldet. -/
  gemeldet : Bool
  deriving DecidableEq, Repr

/-- Ein Aktionär der übertragenden Gesellschaft. -/
structure Aktionaer228 where
  /-- Anteiliger Betrag am Grundkapital in Cent. -/
  anteil : Nat
  /-- Darauf geleistete Einlage in Cent (ohne Aufgeld). -/
  geleistet : Nat
  /-- Fristgemäß gemeldet. -/
  gemeldet : Bool
  deriving DecidableEq, Repr

/-- Was der Gläubiger noch zu bekommen hat, wenn er sich gemeldet hat. -/
def offeneForderung228 (g : Glaeubiger228) : Nat := if g.gemeldet then g.forderung - g.gedeckt else 0

/-- Die Anteile der Aktionäre am Rest. -/
inductive Anteile228 where
  /-- Je Aktionär in Cent. -/
  | gerechnet (cent : List Nat)
  /-- Der Rest reicht nicht für die geleisteten Einlagen, und nach § 212 Abs 3 Satz 2 müsste nachgezahlt werden. Ob der besondere Vertreter
      einziehen kann, sagt § 228 nicht: Ob und was nachzuzahlen ist, ist offen; `sicher` ist je Aktionär nur, was er jedenfalls bekommt (in Cent),
      auch wenn keine Nachzahlung eingeht. -/
  | nachzahlungOffen (sicher : List Nat)
  /-- Nicht gerechnet: Gattungen mit verschiedenen Rechten (§ 212 Abs 2 sinngemäß). -/
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- Das Ergebnis der Verteilung. -/
structure Verteilung228 where
  /-- Gesamtbetrag an die Gläubiger. -/
  anGlaeubiger : Nat
  /-- Je Gläubiger; `none`, wenn das Geld nicht für alle reicht (Reihenfolge nicht geregelt). -/
  jeGlaeubiger : Option (List Nat)
  /-- Je Aktionär; bei Gattungen mit verschiedenen Rechten nicht gerechnet. -/
  jeAktionaer : Anteile228
  deriving DecidableEq, Repr

/-- Beträge der gemeldeten Aktionäre wieder an die Stelle aller Aktionäre setzen; wer nicht gemeldet ist, bekommt null. -/
def aufAlle228 : List Aktionaer228 → List Nat → List Nat
  | [], _ => []
  | a :: rest, werte =>
    if a.gemeldet then werte.headD 0 :: aufAlle228 rest werte.tail else 0 :: aufAlle228 rest werte

/-- **§ 228 Abs 3 Satz 2 und 3 mit § 212 Abs 2 und 3:** Verteilung des Rests unter die gemeldeten Aktionäre, gerechnet mit `Verteilung212.verteilung212`. Mehr geleistet als der Anteil (bei
    einem gemeldeten Aktionär): `none`. Kein gemeldetes Grundkapital: alle bekommen null. Müsste nachgezahlt werden, ist dieser Teil offen: keine
    Forderung wird ausgegeben, je Aktionär nur der Betrag, den er ohne jede Nachzahlung jedenfalls bekommt (Ergebnis nach § 212 Abs 3 abzüglich
    der ganzen Nachzahlungssumme, nicht unter null). -/
def anteile228 (tag : Datum) (verschiedeneGattungsrechte : Bool) (rest : Nat) (aktionaere : List Aktionaer228) : Option Anteile228 :=
  let gemeldete := (aktionaere.filter (·.gemeldet)).map (fun a => (⟨a.anteil, a.geleistet, 0⟩ : AktG.Verteilung212.Aktionaer212))
  if AktG.Verteilung212.grundkapital212 gemeldete = 0 then some (.gerechnet (aktionaere.map (fun _ => 0)))
  else (AktG.Verteilung212.verteilung212 tag verschiedeneGattungsrechte rest gemeldete).map fun
    | .nichtGeregelt => .nichtGerechnet
    | .verteilt e =>
      if e.nachzahlung.all (· = 0) then .gerechnet (aufAlle228 aktionaere e.auszahlung)
      else .nachzahlungOffen (aufAlle228 aktionaere (e.auszahlung.map (· - e.nachzahlung.foldl (· + ·) 0)))

/-- **§ 228 Abs 3:** Zuerst die Gläubiger (nur gemeldete, soweit nicht durch die übernehmende Gesellschaft befriedigt oder sichergestellt), höchstens ihre Forderungen; der Rest an die gemeldeten Aktionäre
    (§ 212 Abs 2 und 3 sinngemäß, `anteile228`, abgerundet). Säumige bekommen nichts. Mehr geleistet als der Anteil: `none`.
    * @key 10002070/p228/abs3/satz1
    * @key 10002070/p228/abs3/satz2
    * @key 10002070/p228/abs3/satz3 -/
def verteilung228 (tag : Datum) (erloes : Nat) (glaeubiger : List Glaeubiger228) (aktionaere : List Aktionaer228)
    (verschiedeneGattungsrechte : Bool) : Option Verteilung228 :=
  let offen := glaeubiger.map offeneForderung228
  let summe := offen.foldl (· + ·) 0
  let anGl := min erloes summe
  (anteile228 tag verschiedeneGattungsrechte (erloes - anGl) aktionaere).bind fun an' =>
    seitTag fassung228 tag
      { anGlaeubiger := anGl,
        jeGlaeubiger := if summe ≤ erloes then some offen else none,
        jeAktionaer := an' }

/-- **§ 228 Abs 4 Satz 1:** Ersatz der ‚notwendigen‘ baren Auslagen: die Summe (Cent) der als notwendig festgestellten; dazu kommt die Belohnung, die das Gericht bestimmt (Satz 2).
    * @key 10002070/p228/abs4/satz1 -/
def auslagenErsatz228 (tag : Datum) (auslagen : List (Nat × Bool)) (belohnungCent : Nat) : Option Nat :=
  seitTag fassung228 tag ((auslagen.filter (·.2)).foldl (fun s a => s + a.1) belohnungCent)

/-! ## § 230: Anfechtung nach der Eintragung -/

/-- Gegen wen sich die Klage richtet. -/
inductive Klagegegner230 where
  /-- Die übernehmende Gesellschaft. -/
  | uebernehmende
  /-- Vor der Eintragung nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 230 Abs 1:** Nach der Eintragung ist die Anfechtung des Beschlusses der übertragenden Gesellschaft gegen die übernehmende zu richten.
    * @key 10002070/p230/abs1 -/
def klagegegner230 (tag : Datum) (eingetragen : Bool) : Option Klagegegner230 :=
  seitTag fassung227 tag (if eingetragen then .uebernehmende else .nichtGeregelt)

/-- **§ 230 Abs 2 Satz 1:** Mängel der Verschmelzung lassen die Wirkungen der Eintragung (§ 225a Abs 3) unberührt.
    * @key 10002070/p230/abs2/satz1 -/
def wirkungBleibt230 (tag : Datum) (eingetragen : Bool) : Option Ausgang :=
  seitTag fassung227 tag (if eingetragen then .besteht else .nichtGeregelt)

/-- Wohin der Kläger ändert. -/
inductive Aenderungsziel230 where
  /-- Ersatz des Schadens aus der Eintragung. -/
  | schadenersatz
  /-- Ersatz der Prozesskosten. -/
  | kosten
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 230 Abs 2 Satz 2:** Das Anfechtungs- oder Nichtigkeitsbegehren kann ohne die Voraussetzungen des § 235 ZPO auf Schadenersatz geändert oder auf die Kosten eingeschränkt werden.
    * @key 10002070/p230/abs2/satz2 -/
def aenderungOhne235_230 (tag : Datum) (eingetragen anfechtungOderNichtigkeit : Bool) (ziel : Aenderungsziel230) :
    Option Ausgang :=
  seitTag fassung227 tag (if eingetragen && anfechtungOderNichtigkeit && ziel != .anderes then .besteht else .nichtGeregelt)

/-- Wortlaut oder Rechtsprechung. -/
inductive Sicht230 where
  /-- Der Wortlaut des § 230 Abs 1. -/
  | wortlaut
  /-- OGH RS0133049 (6Ob210/19d). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 230 Abs 1 mit OGH RS0133049:** Kann nach der Eintragung noch eine neue Anfechtungs- oder Nichtigkeitsklage erhoben werden? Nach der Rechtsprechung nein, auch bei schwersten Mängeln; der Wortlaut nennt nur den Klagegegner (nicht geregelt). Vor der Eintragung sagt die Stelle nichts.
    * @key 10002070/p230/abs1 -/
def neueKlageNachEintragung230 (tag : Datum) (s : Sicht230) (eingetragen : Bool) : Option Ausgang :=
  seitTag fassung227 tag (if eingetragen && s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 226:** Eintragung 8. Juni 2026, Meldung am 9. Dezember (Feiertag 8. Dezember davor) mit Gefährdung: Sicherheit; ohne glaubhafte Gefährdung nicht; Deckungsmasse ausgeschlossen. Vor Dezember 2022 läuft die Frist ab der Veröffentlichung (Eintragung 1. Juni 2022, Veröffentlichung 1. Juli: Meldung am 2. Jänner 2023 noch rechtzeitig, ohne Veröffentlichungstag keine Antwort). -/
theorem sicherheit_226 :
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .ja .nein = some .besteht ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .nein .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 10) false .ja .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) true .ja .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 12 9) false .ja .ja = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2022 6 1) (some (kt 2022 7 1)) (kt 2023 1 2) false .ja .nein = some .besteht ∧
    sicherheit226 (argKalender .offen) (kt 2022 6 1) (some (kt 2022 7 1)) (kt 2023 1 3) false .ja .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2022 6 1) none (kt 2022 12 30) false .ja .nein = none ∧
    sicherheit226 (argKalender .offen) (kt 2010 7 31) none (kt 2010 9 1) false .ja .nein = none ∧
    hinweisInVeroeffentlichung226 ⟨2026, 12, 25⟩ true = some .besteht ∧
    hinweisInVeroeffentlichung226 ⟨2026, 12, 25⟩ false = some .ausgeschlossen := by
  decide +kernel

/-- **§ 227 Abs 1 und 2:** Wer den Sorgfaltsbeweis nicht führt, schuldet den Schaden. Gehört alles der übernehmenden Gesellschaft, entfällt die Haftung gegenüber der Gesellschaft und ihrem Aktionär, nicht gegenüber Gläubigern. Die übertragende Gesellschaft besteht für diese Ansprüche fort. -/
theorem haftung_227 :
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .vorstand .gesellschaft false .nein 500 = some (.schuldet 500) ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .aufsichtsrat .glaeubiger false .ja 500 = some .befreit ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .vorstand .aktionaer false .offen 500 = some .offen ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .anderer .gesellschaft false .nein 500 = some .nichtErfasst ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .anderer .gesellschaft true .nein 500 = some .nichtErfasst ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .vorstand .gesellschaft true .nein 500 = some .keineHaftung ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .aufsichtsrat .aktionaer true .nein 500 = some .keineHaftung ∧
    ersatz227 ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ .vorstand .glaeubiger true .nein 500 = some (.schuldet 500) ∧
    ersatz227 ⟨2011, 7, 31⟩ ⟨2011, 7, 31⟩ .vorstand .gesellschaft true .nein 500 = none ∧
    ersatz227 ⟨2012, 1, 10⟩ ⟨2011, 7, 31⟩ .vorstand .gesellschaft true .nein 500 = none ∧
    ersatz227 ⟨2011, 7, 31⟩ ⟨2011, 7, 31⟩ .vorstand .gesellschaft false .nein 500 = some (.schuldet 500) ∧
    ersatz227 ⟨1996, 6, 30⟩ ⟨1996, 6, 30⟩ .vorstand .gesellschaft false .nein 500 = none ∧
    vereinigung227 ⟨2026, 12, 25⟩ true = some .ausgeschlossen ∧
    vereinigung227 ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

/-- **§ 227 Abs 3:** Bekanntmachung 10. März 2020: Die fünf Jahre enden rechnerisch am 10. März 2025, mit den 40 Tagen des § 2 1. COVID-19-JuBG am Dienstag nach Ostern,
    22. April 2025 (der 19. ist der Karsamstag): am 11. März 2025 noch rechtzeitig, am 22. April auch, am 23. nein (mit möglicher Straftat offen). Vor 1996 keine Antwort. -/
theorem verjaehrung_227 :
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ .nein = some .ja ∧
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 3, 11⟩ .nein = some .ja ∧
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 4, 22⟩ .nein = some .ja ∧
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 4, 23⟩ .nein = some .nein ∧
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 4, 23⟩ .ja = some .offen ∧
    rechtzeitig227 (argKalender .offen) ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ .ja = some .ja ∧
    rechtzeitig227 (argKalender .offen) ⟨1996, 6, 30⟩ ⟨2001, 6, 30⟩ .nein = none := by
  decide +kernel

/-- **§ 228 Abs 1:** Nur der besondere Vertreter; Aktionäre seit 2011 ab den alten Schwellen `besteht`, darunter `offen`; Gläubiger nur ohne Deckung. -/
theorem vertreter_228 :
    geltendmachung228 ⟨2026, 12, 25⟩ true = some .besteht ∧ geltendmachung228 ⟨2026, 12, 25⟩ false = some .ausgeschlossen ∧
    antragAktionaer228 ⟨2011, 11, 9⟩ ⟨1, 100000000, false⟩ = some .ausgeschlossen ∧
    antragAktionaer228 ⟨2011, 11, 9⟩ ⟨1000000, 100000000, false⟩ = some .besteht ∧
    antragAktionaer228 ⟨2011, 11, 10⟩ ⟨1000000, 100000000, false⟩ = some .besteht ∧
    antragAktionaer228 ⟨2011, 11, 10⟩ ⟨1, 100000000, false⟩ = some .offen ∧
    antragAktionaer228 ⟨2026, 12, 25⟩ ⟨999999, 100000000, false⟩ = some .offen ∧
    antragAktionaer228 ⟨2026, 12, 25⟩ ⟨1, 100000000, true⟩ = some .besteht ∧
    antragGlaeubiger228 ⟨2026, 12, 25⟩ .ja = some .ausgeschlossen ∧
    antragGlaeubiger228 ⟨2026, 12, 25⟩ .nein = some .besteht ∧
    antragGlaeubiger228 ⟨2026, 12, 25⟩ .offen = some .offen ∧
    geltendmachung228 ⟨2009, 7, 31⟩ true = none := by decide

/-- **§ 226 Abs 3:** Eine der drei Formen genügt; fehlt jede, ist das Recht nicht gewahrt. -/
theorem sonderrechte_226 :
    sonderrechteGewahrt226 ⟨2026, 12, 25⟩ .ja .nein .nein = some .besteht ∧
    sonderrechteGewahrt226 ⟨2026, 12, 25⟩ .nein .ja .nein = some .besteht ∧
    sonderrechteGewahrt226 ⟨2026, 12, 25⟩ .nein .nein .ja = some .besteht ∧
    sonderrechteGewahrt226 ⟨2026, 12, 25⟩ .nein .nein .nein = some .ausgeschlossen ∧
    sonderrechteGewahrt226 ⟨2026, 12, 25⟩ .nein .offen .nein = some .offen ∧
    sonderrechteGewahrt226 ⟨2010, 7, 31⟩ .ja .nein .nein = none := by decide

/-- **§ 228 Abs 4 Satz 1:** Nur die notwendigen Auslagen, plus Belohnung. -/
theorem auslagen_228 :
    auslagenErsatz228 ⟨2026, 12, 25⟩ [(100, true), (50, false), (20, true)] 1000 = some 1120 ∧
    auslagenErsatz228 ⟨2009, 7, 31⟩ [(100, true)] 0 = none := by decide

/-- **§ 228 Abs 2:** Mindestens ein Monat, veröffentlicht nach § 18. -/
theorem aufforderung_228 :
    aufforderungInOrdnung228 (kt 2026 3 10) true (kt 2026 4 10) .ja = some .ja ∧
    aufforderungInOrdnung228 (kt 2026 3 10) true (kt 2026 4 9) .ja = some .nein ∧
    aufforderungInOrdnung228 (kt 2026 3 10) false (kt 2026 5 10) .ja = some .nein ∧
    aufforderungInOrdnung228 (kt 2026 3 10) true (kt 2026 5 10) .offen = some .offen := by decide +kernel

/-- **§ 228 Abs 3:** 1000 Cent Erlös, gemeldete Gläubigerin 700 (200 schon gedeckt), säumiger Gläubiger 400: 500 an die Gläubigerin, 500 an die Aktionäre nach Anteilen (3 : 1), die Säumige nichts. Reicht das Geld nicht, ist die Aufteilung unter den Gläubigern nicht geregelt. -/
theorem verteilung_228 :
    verteilung228 ⟨2026, 12, 25⟩ 1000 [⟨700, 200, true⟩, ⟨400, 0, false⟩] [⟨300, 300, true⟩, ⟨100, 100, true⟩, ⟨500, 500, false⟩] false
      = some ⟨500, some [500, 0], .gerechnet [375, 125, 0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 400 [⟨300, 0, true⟩, ⟨300, 0, true⟩] [⟨100, 100, true⟩] false = some ⟨400, none, .gerechnet [0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 1000 [] [⟨100, 100, true⟩] true = some ⟨0, some [], .nichtGerechnet⟩ ∧
    verteilung228 ⟨2009, 7, 31⟩ 1000 [] [] false = none := by decide

/-- **§ 228 Abs 3 Satz 2 mit § 212 Abs 3:** Ungleiche Einlagen (50 von 50 und 25 von 50): Bei 85 Rest bekommt jeder die Einlage zurück und die Hälfte des Überschusses, bei 25 bekommt nur A etwas, bei 15
    zahlt B nach. Wer nicht gemeldet ist, bleibt außer Betracht; eine Einlage über dem Anteil ergibt keine Antwort. -/
theorem verteilung_ungleiche_einlagen_228 :
    verteilung228 ⟨2026, 12, 25⟩ 85 [] [⟨50, 50, true⟩, ⟨50, 25, true⟩, ⟨50, 10, false⟩] false = some ⟨0, some [], .gerechnet [55, 30, 0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 25 [] [⟨50, 50, true⟩, ⟨50, 25, true⟩] false = some ⟨0, some [], .gerechnet [25, 0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 15 [] [⟨50, 25, false⟩, ⟨50, 50, true⟩, ⟨50, 25, true⟩] false = some ⟨0, some [], .nachzahlungOffen [0, 15, 0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 0 [] [⟨50, 50, true⟩, ⟨50, 25, true⟩] false = some ⟨0, some [], .nachzahlungOffen [0, 0]⟩ ∧
    verteilung228 ⟨2026, 12, 25⟩ 100 [] [⟨50, 51, true⟩] false = none ∧
    verteilung228 ⟨2026, 12, 25⟩ 100 [] [⟨50, 51, false⟩] false = some ⟨0, some [], .gerechnet [0]⟩ := by decide

/-- **§ 230:** Nach der Eintragung gegen die übernehmende Gesellschaft, Wirkungen bleiben, Änderung ohne § 235 ZPO, neue Klage nach der Rechtsprechung ausgeschlossen. -/
theorem anfechtung_230 :
    klagegegner230 ⟨2026, 12, 25⟩ true = some .uebernehmende ∧
    klagegegner230 ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    wirkungBleibt230 ⟨2026, 12, 25⟩ true = some .besteht ∧
    wirkungBleibt230 ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    aenderungOhne235_230 ⟨2026, 12, 25⟩ true true .schadenersatz = some .besteht ∧
    aenderungOhne235_230 ⟨2026, 12, 25⟩ true true .kosten = some .besteht ∧
    aenderungOhne235_230 ⟨2026, 12, 25⟩ true true .anderes = some .nichtGeregelt ∧
    aenderungOhne235_230 ⟨2026, 12, 25⟩ false true .kosten = some .nichtGeregelt ∧
    aenderungOhne235_230 ⟨2026, 12, 25⟩ true false .kosten = some .nichtGeregelt ∧
    neueKlageNachEintragung230 ⟨2026, 12, 25⟩ .rechtsprechung true = some .ausgeschlossen ∧
    neueKlageNachEintragung230 ⟨2026, 12, 25⟩ .wortlaut true = some .nichtGeregelt ∧
    neueKlageNachEintragung230 ⟨2026, 12, 25⟩ .rechtsprechung false = some .nichtGeregelt := by decide

/-- **Geltung der Fassungen:** §§ 227, 229, 230 ab 1. Juli 1996, § 228 ab 1. August 2009, § 226 ab 1. August 2010 (Frist ab der Eintragung ab 1. Dezember 2022). -/
theorem geltung_226 :
    (sicherheit226 (argKalender .offen) (kt 2010 7 31) (some (kt 2010 8 1)) (kt 2010 9 1) false .ja .nein).isNone = true ∧
    (sicherheit226 (argKalender .offen) (kt 2010 8 1) (some (kt 2010 8 1)) (kt 2010 9 1) false .ja .nein).isSome = true ∧
    (sicherheit226 (argKalender .offen) (kt 2022 11 30) none (kt 2022 12 30) false .ja .nein).isNone = true ∧
    (sicherheit226 (argKalender .offen) (kt 2022 12 1) none (kt 2022 12 30) false .ja .nein).isSome = true ∧
    (hinweisInVeroeffentlichung226 ⟨2010, 7, 31⟩ true).isNone = true ∧ (hinweisInVeroeffentlichung226 ⟨2010, 8, 1⟩ true).isSome = true ∧
    (sonderrechteGewahrt226 ⟨2010, 8, 1⟩ .ja .ja .ja).isSome = true ∧
    (ersatz227 ⟨1996, 6, 30⟩ ⟨1996, 6, 30⟩ .vorstand .gesellschaft false .ja 1).isNone = true ∧ (ersatz227 ⟨1996, 7, 1⟩ ⟨1996, 7, 1⟩ .vorstand .gesellschaft false .ja 1).isSome = true ∧
    (vereinigung227 ⟨1996, 6, 30⟩ true).isNone = true ∧ (vereinigung227 ⟨1996, 7, 1⟩ true).isSome = true ∧
    (rechtzeitig227 (argKalender .offen) ⟨1996, 7, 1⟩ ⟨2001, 7, 1⟩ .nein).isSome = true ∧
    (klagegegner230 ⟨1996, 6, 30⟩ true).isNone = true ∧ (klagegegner230 ⟨1996, 7, 1⟩ true).isSome = true ∧
    (wirkungBleibt230 ⟨1996, 6, 30⟩ true).isNone = true ∧ (wirkungBleibt230 ⟨1996, 7, 1⟩ true).isSome = true ∧
    (neueKlageNachEintragung230 ⟨1996, 6, 30⟩ .wortlaut true).isNone = true ∧ (neueKlageNachEintragung230 ⟨1996, 7, 1⟩ .wortlaut true).isSome = true ∧
    (aenderungOhne235_230 ⟨1996, 6, 30⟩ true true .kosten).isNone = true ∧
    (aenderungOhne235_230 ⟨1996, 7, 1⟩ true true .kosten).isSome = true ∧
    (geltendmachung228 ⟨2009, 8, 1⟩ true).isSome = true ∧
    (antragAktionaer228 ⟨2009, 7, 31⟩ ⟨1, 1, false⟩).isNone = true ∧ (antragAktionaer228 ⟨2009, 8, 1⟩ ⟨1, 1, false⟩).isSome = true ∧
    (antragGlaeubiger228 ⟨2009, 7, 31⟩ .nein).isNone = true ∧ (antragGlaeubiger228 ⟨2009, 8, 1⟩ .nein).isSome = true ∧
    (aufforderungInOrdnung228 (kt 2009 7 31) true (kt 2009 10 1) .ja).isNone = true ∧
    (aufforderungInOrdnung228 (kt 2009 8 1) true (kt 2009 10 1) .ja).isSome = true ∧
    (verteilung228 ⟨2009, 8, 1⟩ 1 [] [] false).isSome = true ∧
    (auslagenErsatz228 ⟨2009, 8, 1⟩ [] 0).isSome = true := by decide +kernel

/-- **§ 228 Abs 3:** Reicht das Geld genau, steht fest, wer was bekommt. -/
theorem verteilung_genau_228 :
    verteilung228 ⟨2026, 12, 25⟩ 300 [⟨300, 0, true⟩] [] false = some ⟨300, some [300], .gerechnet []⟩ := by decide

end AustrianLawLean.AktG.Glaeubiger226
