import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung

/-!
# Ausübung der Strafgerichtsbarkeit gegen Soldaten (§§ 499 bis 504 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 499 (`NOR40093593`), § 500 (`NOR12030837`), § 501 (`NOR40093594`), § 502 (`NOR40093945`), § 503 (`NOR40093596`), § 504 (`NOR40093597`).

Das Modul rechnet, **wer Soldat im Sinn der StPO ist** (§ 499: Angehörige des Präsenzstandes) und **wem er untersteht** (§ 500: im Frieden den bürgerlichen Gerichten, mit den allgemeinen Vorschriften), **wann ein Strafverfahren neben einem Disziplinarverfahren geführt werden kann** (§ 501: Abs 1 Verfolgbarkeit als Dienstpflichtverstoß allein kein Hindernis; Abs 2 Verbot und Aufschub bei Vergehen nach dem Militärstrafgesetz mit Freiheitsstrafe bis sechs Monate beziehungsweise bis zwei Jahre, Dreimonatsfrist nach dem Abschluss des Disziplinarverfahrens, Ruhen der Verjährung), **wer festnehmen kann** (§ 502: militärische Kommanden und Wachen, Brücke zu `Haft.festnahmegrund`) und **wen das Gericht zu verständigen hat** (§ 503: Kommando, Disziplinarvorgesetzter, Standeskörper, Entlassung; § 504: Kommandant vor Amtshandlungen). Brücken: Die Festnahmegründe rechnen über `Haft.festnahmegrund` und `Haft.Festnahmelage`; die Dreimonatsfrist über `UnzustaendigkeitAusdehnung.dreimonatsfristEnde` und `verlustNach263Abs4`. Nicht gerechnet: die Durchführung der Festnahme nach § 172, die Benachrichtigung im Einzelnen und das Militärstrafgesetz.

Zitate:
* **§ 499 StPO:**
  * § 499: „Soldat im Sinne dieses Gesetzes ist jeder Angehörige des Präsenzstandes des Bundesheeres.“
* **§ 500 StPO:**
  * § 500 Abs 1: „Alle Soldaten unterstehen im Frieden der Strafgerichtsbarkeit der bürgerlichen Gerichte.“
  * § 500 Abs 2: „Soweit im folgenden nichts anderes bestimmt ist, sind die allgemeinen Vorschriften über das Verfahren in Strafsachen auch auf Soldaten anzuwenden.“
* **§ 501 StPO:**
  * § 501 Abs 1: „Die Durchführung eines Strafverfahrens wegen einer Tat ist nicht allein deshalb unzulässig, weil sie auch als Verstoß gegen eine besondere militärische Dienst- oder Standespflicht von den dafür zuständigen Behörden verfolgt werden kann.“
  * § 501 Abs 2 Satz 1: „Wegen eines mit nicht mehr als sechsmonatiger Freiheitsstrafe bedrohten Vergehens nach dem Militärstrafgesetz darf ein Strafverfahren nicht geführt oder ein bereits begonnenes Strafverfahren vorläufig nicht fortgesetzt werden (§ 197), sobald Staatsanwaltschaft oder Gericht von der zuständigen Behörde mitgeteilt wurde, dass wegen der Tat ein militärisches Disziplinarverfahren durchgeführt wird.“
  * § 501 Abs 2 Satz 2: „Handelt es sich um ein mit mehr als sechsmonatiger, aber nicht mehr als zweijähriger Freiheitsstrafe bedrohtes Vergehen nach dem Militärstrafgesetz, so kann die Staatsanwaltschaft oder das Gericht die Einleitung oder Fortsetzung des Verfahrens aufschieben, wenn dies im Hinblick auf ein wegen der Tat durchgeführtes militärisches Disziplinarverfahren zweckmäßig erscheint.“
  * § 501 Abs 2 Satz 3: „Nach Abschluss des Disziplinarverfahrens hat die Staatsanwaltschaft in sinngemäßer Anwendung des § 263 Abs. 4 vorzugehen.“
  * § 501 Abs 2 Satz 4: „Solange ein Verfahren nach diesem Bundesgesetz nicht eingeleitet oder fortgesetzt wird, ruht die Verjährung.“
* **§ 502 StPO:**
  * § 502 Abs 1 Satz 1: „Auch militärische Kommanden sowie jene Soldaten, die dem für die militärische Sicherheit und Ordnung im Standort oder in der Unterkunft verantwortlichen Kommandanten (Garnisonskommandanten oder Kasernkommandanten) zum Zwecke der Besorgung dieser Aufgaben unterstellt sind, und, soweit sie nicht schon zu diesem Personenkreis zählen, Wachen können die Festnahme (§ 170) des Beschuldigten vornehmen,“
  * § 502 Abs 1 Z 1: „wenn der Beschuldigte auf einer militärischen Liegenschaft auf frischer Tat betreten wird oder“
  * § 502 Abs 1 Z 2: „wenn der Beschuldigte Soldat ist, einer der in § 170 Abs. 1 Z. 2 bis 4 angeführten Umstände vorliegt und wegen Gefahr im Verzug eine vom Gericht bewilligte Anordnung der Staatsanwaltschaft nicht rechtzeitig eingeholt werden kann.“
  * § 502 Abs 2: „§§ 170 Abs. 3 und 172 gelten dem Sinne nach.“
* **§ 503 StPO:**
  * § 503 Abs 1: „Von jeder Ladung und von jeder Festnahme oder Freilassung eines Soldaten sowie von der Anordnung des Vollzuges der gegen Soldaten verhängten Freiheitsstrafen ist das unmittelbar vorgesetzte Kommando zu benachrichtigen; die Benachrichtigung von der Ladung hat zu entfallen, wenn diese durch das vorgesetzte Kommando zugestellt wird.“
  * § 503 Abs 2 Satz 1: „Die Einleitung des Strafverfahrens gegen einen Soldaten ist seinem Disziplinarvorgesetzten anzuzeigen.“
  * § 503 Abs 2 Satz 2: „Diesem sind nach rechtskräftiger Beendigung des Strafverfahrens die Akten zur Einsicht zu übersenden.“
  * § 503 Abs 3: „Die Verurteilung eines Wehrpflichtigen der Reserve ist seinem Standeskörper bekanntzugeben.“
  * § 503 Abs 4: „Die bevorstehende Entlassung eines Soldaten aus einer Strafvollzugsanstalt ist von dieser, die Entlassung aus einer Justizanstalt vom Gerichte dem nächstgelegenen militärischen Kommando anzuzeigen, damit die zur Übernahme notwendigen Verfügungen rechtzeitig getroffen werden können.“
* **§ 504 StPO:**
  * § 504: „Von Amtshandlungen der Kriminalpolizei, der Staatsanwaltschaft oder des Gerichts auf militärischen Liegenschaften ist der Kommandant vorher in Kenntnis zu setzen; auf sein Verlangen ist ein von ihm beigegebener Soldat zuzuziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 499: 1 (gelesen: 1), § 500: 0, § 501: 1 (gelesen: 1), § 502: 1 (gelesen: 1), § 503: 1 (gelesen: 1), § 504: 0. Nicht abgefragt: VwGH und VfGH.
* § 502, OGH **RS0091620** (`ECLI:AT:OGH0002:1978:RS0091620`, 12Os20/78; 9Os161/82; 10Os188/82; 13Os184/82; 9Os162/82; 9Os187/82; 12Os184/82; 13Os103/83; 11Os104/83; 11Os115/83; 12Os66/83 (12Os67/83); 9Os61/84; 1984-05-22): »Auch eine von militärischen Kommanden oder Wachen gemäß dem § 502 StPO angeordnete Verwahrungshaft stellt eine Vorhaft im Sinne des § 38 StGB dar.« Gerechnet in `alsVorhaftAnzurechnen` (die von militärischen Kommanden oder Wachen angeordnete Verwahrungshaft ist eine Vorhaft im Sinn des § 38 StGB).
* § 503, OGH **RS0132920** (`ECLI:AT:OGH0002:2019:RS0132920`, 11Os76/19i; 2019-12-10): »§ 503 StPO enthält in unterschiedlicher Bezugnahme auf den jeweiligen wehrrechtlichen Stand eines Wehrpflichtigen verschiedene, primär der Staatsanwaltschaft und dem Gericht zukommende, Verständigungspflichten im Zusammenhang mit dem (jeweiligen) Stadium des gegen einen Wehrpflichtigen geführten Strafverfahrens, die (inhaltlich) Ermächtigungen zur Übermittlung personenbezogener Daten darstellen.« Gerechnet in `ermaechtigtZurUebermittlung` (die Verständigungspflichten des § 503 sind inhaltlich Ermächtigungen zur Übermittlung personenbezogener Daten).

Gelesen und nicht übernommen:
* **§ 499:** RS0101864 (Zustellung von Schriftstücken an Wehrmachtsangehörige: Rechtssatz von 1960 zur früheren Gliederung der Streitkräfte, Aussage nicht auf den Präsenzstand des Bundesheeres übertragen).
* **§ 501:** RS0101538 (Strafaufschub über sechs Monate auf Ansuchen des militärischen Standeskörpers; zuständig der Gerichtshof zweiter Instanz nach ‚§ 401 Abs 7‘: Rechtssatz von 1963 zu früherer Fassung der Strafvollzugsvorschriften, nicht gerechnet).

## Spannungen

**Soldat und Reservist (§ 499 und § 503 Abs 3):** § 499 nennt als Soldaten nur die Angehörigen des Präsenzstandes. § 503 Abs 3 spricht von der Verurteilung eines Wehrpflichtigen der Reserve und gibt dafür eine eigene Pflicht. Das Modell führt die Reserve als eigenen Wehrstand: Sie ist kein Soldat nach § 499 (nicht geregelt), die Pflicht des Abs 3 gilt für sie.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nicht mehr als sechsmonatiger Freiheitsstrafe bedroht‘ (§ 501 Abs 2 Satz 1):** Der Text nennt die Drohung; das Modell nimmt das Höchstmaß der Freiheitsstrafe (Eingabe in Monaten).
* **‚sobald … mitgeteilt wurde‘ (§ 501 Abs 2 Satz 1):** Vor der Mitteilung sagt der Satz nichts (nicht geregelt).
* **‚sinngemäßer Anwendung des § 263 Abs 4‘ (§ 501 Abs 2 Satz 3):** Der Text nennt keinen Beginn der Dreimonatsfrist; das Modell nimmt den Tag des Abschlusses des Disziplinarverfahrens als Beginn (Annahme); die Handlungen und der Verlust des Verfolgungsrechts rechnen wie in § 263 Abs 4.
* **‚Verjährung ruht‘ (§ 501 Abs 2 Satz 4):** Der Text sagt nicht ausdrücklich, dass der Satz nur für die Fälle der Sätze 1 und 2 gilt; das Modell bezieht ihn auf die Fälle, in denen das Verfahren wegen des Disziplinarverfahrens nicht eingeleitet oder fortgesetzt wird.
* **‚können‘ (§ 502 Abs 1):** Die Festnahme durch militärische Kommanden und Wachen ist eine Befugnis, keine Pflicht (besteht bei den Voraussetzungen).
* **‚dem Sinne nach‘ (§ 502 Abs 2):** § 170 Abs 3 (Verhältnismäßigkeit) gilt dem Sinn nach: Eine Festnahme außer Verhältnis ist ausgeschlossen.

## Befunde

* **Soldat und Gerichtsbarkeit (`soldat_beispiele`):** Soldat ist, wer dem Präsenzstand angehört; im Frieden untersteht er den bürgerlichen Gerichten; im Krieg sagt der Text nichts.
* **Disziplinarverfahren (`disziplinar_beispiele`, `frist_501_beispiele`):** Die Verfolgbarkeit als Dienstpflichtverstoß macht das Strafverfahren nicht unzulässig; bei einem Vergehen nach dem Militärstrafgesetz bis sechs Monate ist es nach der Mitteilung unzulässig, bis zwei Jahre kann es aufgeschoben werden; danach läuft die Dreimonatsfrist.
* **Festnahme (`festnahme_beispiele`):** Militärische Kommanden und Wachen können bei frischer Tat auf militärischer Liegenschaft oder bei Gefahr im Verzug festnehmen, soweit nicht außer Verhältnis; die Verwahrungshaft ist Vorhaft.
* **Verständigung (`verstaendigung_beispiele`):** Das Kommando ist von Ladung, Festnahme, Freilassung und Strafvollzug zu benachrichtigen, außer von der Ladung, die es selbst zustellt; der Standeskörper des Reservisten von der Verurteilung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Der Beginn der Dreimonatsfrist ist der Tag des Abschlusses des Disziplinarverfahrens (der Text nennt keinen).

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 52 Mutanten, 49 gültig, 49 getötet, 0 überlebt, 3 ungültig. Satz ohne brechenden Mutanten im Lauf (1 von 5): `frist_501_beispiele`; er ist mit Handmutanten gebrochen. Für vier Definitionen hat das Werkzeug keinen gültigen Mutanten (`istSoldat`, `verlustNachDisziplinarverfahren`, `entlassungAnzeigen`, `ermaechtigtZurUebermittlung`): Handmutanten (10): 9 getötet, 1 gleichwertig (ein Kalender mit entschiedener Karfreitagswertung in `verlustNachDisziplinarverfahren`: die Dreimonatsfrist wertet sie nicht aus). Die Beispiele zum Rücktritt und zur Frist über Karfreitag und Ostermontag sind nach den ersten Handmutanten ergänzt. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: die Durchführung der Festnahme nach § 172 (Abs 2), das Militärstrafgesetz, die Form der Benachrichtigung und der Übersendung der Akten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 499 bis 504 StPO, OGH RS0091620, RS0132920 | `soldat_beispiele`, `disziplinar_beispiele`, `frist_501_beispiele`, `festnahme_beispiele`, `verstaendigung_beispiele`

namespace AustrianLawLean.StPO.AusuebungStrafgerichtsbarkeitSoldaten

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender Ende)
open AustrianLawLean.StPO.Haft (Festnahmelage festnahmegrund)
open AustrianLawLean.StPO.UnzustaendigkeitAusdehnung (dreimonatsfristEnde Handlung263Abs4 verlustNach263Abs4)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## §§ 499, 500: Soldat und Gerichtsbarkeit -/

/-- Der wehrrechtliche Stand einer Person. -/
inductive Wehrstand where
  /-- Angehöriger des Präsenzstandes des Bundesheeres. -/
  | angehoerigerDesPraesenzstandes
  /-- Wehrpflichtiger der Reserve. -/
  | wehrpflichtigerDerReserve
  /-- Ein anderer Stand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 499: Soldat im Sinne dieses Gesetzes ist jeder Angehörige des Präsenzstandes des Bundesheeres (besteht für ihn; für den Reservisten und andere sagt der Text nichts).
    @key p499/t1 -/
def istSoldat (w : Wehrstand) : Ausgang :=
  match w with
  | .angehoerigerDesPraesenzstandes => .besteht
  | .wehrpflichtigerDerReserve | .sonstiger => .nichtGeregelt

/-- § 500 Abs 1: Alle Soldaten unterstehen im Frieden der Strafgerichtsbarkeit der bürgerlichen Gerichte (besteht für Soldaten im Frieden; sonst sagt der Absatz nichts).
    @key p500/abs1 -/
def unterstehtBuergerlichenGerichten (w : Wehrstand) (frieden : Bool) : Ausgang :=
  if decide (istSoldat w = .besteht) && frieden then .besteht else .nichtGeregelt

/-- § 500 Abs 2: Soweit im Folgenden nichts anderes bestimmt ist, sind die allgemeinen Vorschriften über das Verfahren in Strafsachen auch auf Soldaten anzuwenden (besteht, wenn keine abweichende Bestimmung gilt; sonst sagt der Absatz nichts).
    @key p500/abs2 -/
def allgemeineVorschriftenGelten (w : Wehrstand) (abweichendeBestimmungGilt : Bool) : Ausgang :=
  if decide (istSoldat w = .besteht) && !abweichendeBestimmungGilt then .besteht else .nichtGeregelt

/-- Beispiele zu §§ 499 und 500. -/
theorem soldat_beispiele :
    istSoldat .angehoerigerDesPraesenzstandes = .besteht ∧ istSoldat .wehrpflichtigerDerReserve = .nichtGeregelt ∧
    istSoldat .sonstiger = .nichtGeregelt ∧
    unterstehtBuergerlichenGerichten .angehoerigerDesPraesenzstandes true = .besteht ∧
    unterstehtBuergerlichenGerichten .angehoerigerDesPraesenzstandes false = .nichtGeregelt ∧
    unterstehtBuergerlichenGerichten .wehrpflichtigerDerReserve true = .nichtGeregelt ∧
    allgemeineVorschriftenGelten .angehoerigerDesPraesenzstandes false = .besteht ∧
    allgemeineVorschriftenGelten .angehoerigerDesPraesenzstandes true = .nichtGeregelt ∧
    allgemeineVorschriftenGelten .sonstiger false = .nichtGeregelt := by
  decide

/-! ## § 501: Strafverfahren und Disziplinarverfahren -/

/-- Wegen welchen Umstands ein Strafverfahren unzulässig sein könnte (§ 501). -/
inductive Hindernis where
  /-- Die Tat kann auch als Verstoß gegen eine besondere militärische Dienst- oder Standespflicht verfolgt werden (Abs 1). -/
  | dienstpflichtverstossVerfolgbar
  /-- Wegen der Tat wird ein militärisches Disziplinarverfahren durchgeführt und ist mitgeteilt (Abs 2 Satz 1). -/
  | disziplinarverfahrenMitgeteilt
  deriving DecidableEq, Repr

/-- § 501 Abs 1 und Abs 2 Satz 1: Die Durchführung eines Strafverfahrens ist nicht allein deshalb unzulässig, weil die Tat auch als Dienstpflichtverstoß verfolgt werden kann (die Unzulässigkeit ist ausgeschlossen); wegen eines mit nicht mehr als sechsmonatiger Freiheitsstrafe bedrohten Vergehens nach dem Militärstrafgesetz darf ein Strafverfahren nicht geführt oder ein begonnenes vorläufig nicht fortgesetzt werden, sobald Staatsanwaltschaft oder Gericht mitgeteilt wurde, dass ein militärisches Disziplinarverfahren durchgeführt wird (die Unzulässigkeit besteht); sonst sagt der Satz nichts.
    @key p501/abs1, p501/abs2/satz1 -/
def strafverfahrenUnzulaessig (h : Hindernis) (vergehenNachMilitaerstrafgesetz : Bool) (hoechststrafeMonate : Nat) (mitteilungErhalten : Bool) : Ausgang :=
  match h with
  | .dienstpflichtverstossVerfolgbar => .ausgeschlossen
  | .disziplinarverfahrenMitgeteilt =>
    if vergehenNachMilitaerstrafgesetz && decide (hoechststrafeMonate ≤ 6) && mitteilungErhalten then .besteht else .nichtGeregelt

/-- § 501 Abs 2 Satz 2: Handelt es sich um ein mit mehr als sechsmonatiger, aber nicht mehr als zweijähriger Freiheitsstrafe bedrohtes Vergehen nach dem Militärstrafgesetz, so kann die Staatsanwaltschaft oder das Gericht die Einleitung oder Fortsetzung des Verfahrens aufschieben, wenn dies im Hinblick auf ein wegen der Tat durchgeführtes militärisches Disziplinarverfahren zweckmäßig erscheint (hinreichend: besteht; sonst nicht geregelt).
    @key p501/abs2/satz2 -/
def aufschubMoeglich (vergehenNachMilitaerstrafgesetz : Bool) (hoechststrafeMonate : Nat) (zweckmaessig : Wertung) : Ausgang :=
  if vergehenNachMilitaerstrafgesetz && decide (6 < hoechststrafeMonate) && decide (hoechststrafeMonate ≤ 24) then
    vonWertungHinreichend zweckmaessig
  else .nichtGeregelt

/-- § 501 Abs 2 Satz 3: Nach Abschluss des Disziplinarverfahrens hat die Staatsanwaltschaft in sinngemäßer Anwendung des § 263 Abs 4 vorzugehen: binnen dreier Monate ab dem Abschluss (Annahme: Beginn) von der Verfolgung zurücktreten, die Anklage einbringen oder das Ermittlungsverfahren fortführen, sonst Verlust des Verfolgungsrechts (Brücke `UnzustaendigkeitAusdehnung.verlustNach263Abs4` mit `dreimonatsfristEnde`).
    @key p501/abs2/satz3 -/
def verlustNachDisziplinarverfahren (k : Fristkalender) (abschluss : { d : Datum // d.gueltig = true }) (heute : Tag)
    (h : Handlung263Abs4) (ruecktrittNach209Abs1 : Ausgang) : Ausgang :=
  verlustNach263Abs4 (dreimonatsfristEnde k abschluss) heute h ruecktrittNach209Abs1

/-- § 501 Abs 2 Satz 4: Solange ein Verfahren nach diesem Bundesgesetz nicht eingeleitet oder fortgesetzt wird, ruht die Verjährung (besteht, wenn das Verfahren wegen des Disziplinarverfahrens nicht eingeleitet oder fortgesetzt wird).
    @key p501/abs2/satz4 -/
def verjaehrungRuht (verfahrenNichtEingeleitetOderFortgesetzt : Bool) : Ausgang :=
  if verfahrenNichtEingeleitetOderFortgesetzt then .besteht else .nichtGeregelt

/-- Beispiele zu § 501 Abs 1, 2 Satz 1, 2 und 4. -/
theorem disziplinar_beispiele :
    strafverfahrenUnzulaessig .dienstpflichtverstossVerfolgbar false 0 false = .ausgeschlossen ∧
    strafverfahrenUnzulaessig .disziplinarverfahrenMitgeteilt true 6 true = .besteht ∧
    strafverfahrenUnzulaessig .disziplinarverfahrenMitgeteilt true 7 true = .nichtGeregelt ∧
    strafverfahrenUnzulaessig .disziplinarverfahrenMitgeteilt true 6 false = .nichtGeregelt ∧
    strafverfahrenUnzulaessig .disziplinarverfahrenMitgeteilt false 6 true = .nichtGeregelt ∧
    aufschubMoeglich true 7 .ja = .besteht ∧ aufschubMoeglich true 24 .ja = .besteht ∧ aufschubMoeglich true 25 .ja = .nichtGeregelt ∧
    aufschubMoeglich true 6 .ja = .nichtGeregelt ∧ aufschubMoeglich false 12 .ja = .nichtGeregelt ∧
    aufschubMoeglich true 12 .nein = .nichtGeregelt ∧ aufschubMoeglich true 12 .offen = .offen ∧
    verjaehrungRuht true = .besteht ∧ verjaehrungRuht false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 501 Abs 2 Satz 3: Das Disziplinarverfahren wird am Samstag, 26. September 2026, abgeschlossen; die Dreimonatsfrist endet am Samstag, 26. Dezember 2026 (rechnerisch) oder, verschoben, am Montag, 28. Dezember 2026; ohne Handlung ist der Verlust davor offen, danach eingetreten, mit der Anklage nicht; der Rücktritt zählt nur, wenn seine Voraussetzungen vorliegen. Bei Abschluss am 26. Dezember 2026 endet die Frist rechnerisch am Karfreitag, 26. März 2027, verschoben (über den Ostermontag) am Dienstag, 30. März: Am Samstag, 27. März, bleibt der Verlust offen, am Mittwoch, 31. März, ist er eingetreten. -/
theorem frist_501_beispiele :
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 26) .keine .nichtGeregelt = .nichtGeregelt ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 27) .keine .nichtGeregelt = .offen ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 29) .keine .nichtGeregelt = .besteht ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 29) .anklageEinbringen .nichtGeregelt = .nichtGeregelt ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 29) .ruecktrittVonDerVerfolgung .besteht = .nichtGeregelt ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 9, 26⟩, by decide⟩ (tagNr 2026 12 29) .ruecktrittVonDerVerfolgung .nichtGeregelt = .besteht ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 12, 26⟩, by decide⟩ (tagNr 2027 3 27) .keine .nichtGeregelt = .offen ∧
    verlustNachDisziplinarverfahren (argKalender .offen) ⟨⟨2026, 12, 26⟩, by decide⟩ (tagNr 2027 3 31) .keine .nichtGeregelt = .besteht := by
  decide +kernel

/-! ## § 502: Festnahme durch militärische Stellen -/

/-- § 502 Abs 1 und 2: Auch militärische Kommanden, die dem Garnisons- oder Kasernkommandanten unterstellten Soldaten und Wachen können die Festnahme (§ 170) des Beschuldigten vornehmen, wenn er auf einer militärischen Liegenschaft auf frischer Tat betreten wird (Z 1) oder wenn er Soldat ist, einer der in § 170 Abs 1 Z 2 bis 4 angeführten Umstände vorliegt und wegen Gefahr im Verzug eine vom Gericht bewilligte Anordnung der Staatsanwaltschaft nicht rechtzeitig eingeholt werden kann (Z 2); § 170 Abs 3 gilt dem Sinne nach (außer Verhältnis ist die Festnahme ausgeschlossen). Die Gründe der Z 2 sind die Festnahmegründe des § 170 ohne die frische Tat (Brücke `Haft.festnahmegrund`); die Verhältnismäßigkeit steht in der Lage der Festnahme.
    @key p502/abs1/satz1, p502/abs1/z1, p502/abs1/z2, p502/abs2 -/
def festnahmeDurchMilitaer (l : Festnahmelage) (aufMilitaerischerLiegenschaft beschuldigterIstSoldat gefahrImVerzug anordnungRechtzeitigEinholbar : Bool) : Ausgang :=
  let z1 := l.frischeTat && aufMilitaerischerLiegenschaft
  let z2 := beschuldigterIstSoldat && festnahmegrund { l with frischeTat := false } && gefahrImVerzug && !anordnungRechtzeitigEinholbar
  match vonWertungNotwendig l.verhaeltnismaessig with
  | .ausgeschlossen => .ausgeschlossen
  | _ => vonWertungHinreichend (Wertung.und (Wertung.ofBool (z1 || z2)) l.verhaeltnismaessig)

/-- Rechtsprechung (RS0091620) zu § 502: Auch eine von militärischen Kommanden oder Wachen nach § 502 angeordnete Verwahrungshaft ist eine Vorhaft im Sinn des § 38 StGB (besteht: anzurechnen).
    * Rechtsprechung zu § 502. -/
def alsVorhaftAnzurechnen (angeordnetNach502 : Bool) : Ausgang :=
  if angeordnetNach502 then .besteht else .nichtGeregelt

/-- Beispiele zu § 502: frische Tat auf militärischer Liegenschaft; Flucht, Soldat, Gefahr im Verzug; außer Verhältnis; offenes Verhältnis; Vorhaft. -/
theorem festnahme_beispiele :
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .ja } true false false true = .besteht ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .ja } false false false true = .nichtGeregelt ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, fluchtgefahr := true, verhaeltnismaessig := .ja } false true true false = .besteht ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, fluchtgefahr := true, verhaeltnismaessig := .ja } false true true true = .nichtGeregelt ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, fluchtgefahr := true, verhaeltnismaessig := .ja } false false true false = .nichtGeregelt ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, fluchtgefahr := true, verhaeltnismaessig := .ja } false true false false = .nichtGeregelt ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .nein } true true true false = .ausgeschlossen ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, verhaeltnismaessig := .offen } true true true false = .offen ∧
    festnahmeDurchMilitaer { drohung := .freiheitsstrafeMonate 0 12, frischeTat := true, fluchtgefahr := false, verhaeltnismaessig := .ja } false true true false = .nichtGeregelt ∧
    alsVorhaftAnzurechnen true = .besteht ∧ alsVorhaftAnzurechnen false = .nichtGeregelt := by
  decide

/-! ## §§ 503 und 504: Verständigungen -/

/-- Anlässe der Benachrichtigung des unmittelbar vorgesetzten Kommandos (§ 503 Abs 1). -/
inductive Anlass503 where
  | ladung
  | festnahme
  | freilassung
  | anordnungDesVollzugs
  deriving DecidableEq, Repr

/-- § 503 Abs 1: Von jeder Ladung und von jeder Festnahme oder Freilassung eines Soldaten sowie von der Anordnung des Vollzuges der gegen Soldaten verhängten Freiheitsstrafen ist das unmittelbar vorgesetzte Kommando zu benachrichtigen; die Benachrichtigung von der Ladung hat zu entfallen, wenn diese durch das vorgesetzte Kommando zugestellt wird (besteht; bei zugestellter Ladung ausgeschlossen; für Nicht-Soldaten sagt der Satz nichts).
    @key p503/abs1 -/
def kommandoZuBenachrichtigen (a : Anlass503) (w : Wehrstand) (ladungDurchKommandoZugestellt : Bool) : Ausgang :=
  if istSoldat w = .besteht then
    match a with
    | .ladung => if ladungDurchKommandoZugestellt then .ausgeschlossen else .besteht
    | .festnahme | .freilassung | .anordnungDesVollzugs => .besteht
  else .nichtGeregelt

/-- Die Anzeigen an den Disziplinarvorgesetzten (§ 503 Abs 2). -/
inductive Anzeige503Abs2 where
  /-- Die Einleitung des Strafverfahrens (Satz 1). -/
  | einleitung
  /-- Die Übersendung der Akten nach rechtskräftiger Beendigung (Satz 2). -/
  | aktenuebersendung
  deriving DecidableEq, Repr

/-- § 503 Abs 2: Die Einleitung des Strafverfahrens gegen einen Soldaten ist seinem Disziplinarvorgesetzten anzuzeigen; diesem sind nach rechtskräftiger Beendigung des Strafverfahrens die Akten zur Einsicht zu übersenden (besteht; die Akten erst nach der rechtskräftigen Beendigung, vorher sagt der Satz nichts).
    @key p503/abs2/satz1, p503/abs2/satz2 -/
def anzeigeAnDisziplinarvorgesetzten (a : Anzeige503Abs2) (w : Wehrstand) (verfahrenRechtskraeftigBeendet : Bool) : Ausgang :=
  if istSoldat w = .besteht then
    match a with
    | .einleitung => .besteht
    | .aktenuebersendung => if verfahrenRechtskraeftigBeendet then .besteht else .nichtGeregelt
  else .nichtGeregelt

/-- § 503 Abs 3: Die Verurteilung eines Wehrpflichtigen der Reserve ist seinem Standeskörper bekanntzugeben (besteht für den Reservisten bei Verurteilung; sonst sagt der Absatz nichts).
    @key p503/abs3 -/
def standeskoerperVerstaendigen (w : Wehrstand) (verurteilt : Bool) : Ausgang :=
  if decide (w = .wehrpflichtigerDerReserve) && verurteilt then .besteht else .nichtGeregelt

/-- Die Anstalten, aus denen ein Soldat entlassen wird (§ 503 Abs 4). -/
inductive Anstalt where
  | strafvollzugsanstalt
  | justizanstalt
  deriving DecidableEq, Repr

/-- Wer die Entlassung anzeigt (§ 503 Abs 4). -/
inductive Anzeigende where
  | anstaltSelbst
  | gericht
  deriving DecidableEq, Repr

/-- § 503 Abs 4: Die bevorstehende Entlassung eines Soldaten aus einer Strafvollzugsanstalt ist von dieser, die Entlassung aus einer Justizanstalt vom Gericht dem nächstgelegenen militärischen Kommando anzuzeigen (besteht für den Genannten; für den anderen sagt der Absatz nichts).
    @key p503/abs4 -/
def entlassungAnzeigen (a : Anstalt) (wer : Anzeigende) (w : Wehrstand) : Ausgang :=
  if istSoldat w = .besteht then
    match a, wer with
    | .strafvollzugsanstalt, .anstaltSelbst => .besteht
    | .justizanstalt, .gericht => .besteht
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- Rechtsprechung (RS0132920) zu § 503: Die Verständigungspflichten sind inhaltlich Ermächtigungen zur Übermittlung personenbezogener Daten: Wo die Pflicht besteht, besteht die Ermächtigung (besteht); ist die Pflicht offen, ist es auch die Ermächtigung; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 503. -/
def ermaechtigtZurUebermittlung (pflicht : Ausgang) : Ausgang :=
  match pflicht with
  | .besteht => .besteht
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt
  | .offen => .offen

/-- Die Pflichten des § 504. -/
inductive Pflicht504 where
  /-- Den Kommandanten vorher in Kenntnis setzen. -/
  | kommandantInKenntnisSetzen
  /-- Einen vom Kommandanten beigegebenen Soldaten zuziehen. -/
  | soldatenZuziehen
  deriving DecidableEq, Repr

/-- § 504: Von Amtshandlungen der Kriminalpolizei, der Staatsanwaltschaft oder des Gerichts auf militärischen Liegenschaften ist der Kommandant vorher in Kenntnis zu setzen; auf sein Verlangen ist ein von ihm beigegebener Soldat zuzuziehen (besteht auf militärischer Liegenschaft; das Zuziehen nur auf Verlangen).
    @key p504/t1 -/
def pflichtBeiAmtshandlung (p : Pflicht504) (aufMilitaerischerLiegenschaft kommandantVerlangtEs : Bool) : Ausgang :=
  if aufMilitaerischerLiegenschaft then
    match p with
    | .kommandantInKenntnisSetzen => .besteht
    | .soldatenZuziehen => if kommandantVerlangtEs then .besteht else .nichtGeregelt
  else .nichtGeregelt

/-- Beispiele zu §§ 503 und 504. -/
theorem verstaendigung_beispiele :
    kommandoZuBenachrichtigen .ladung .angehoerigerDesPraesenzstandes false = .besteht ∧
    kommandoZuBenachrichtigen .ladung .angehoerigerDesPraesenzstandes true = .ausgeschlossen ∧
    kommandoZuBenachrichtigen .festnahme .angehoerigerDesPraesenzstandes true = .besteht ∧
    kommandoZuBenachrichtigen .freilassung .angehoerigerDesPraesenzstandes false = .besteht ∧
    kommandoZuBenachrichtigen .anordnungDesVollzugs .angehoerigerDesPraesenzstandes false = .besteht ∧
    kommandoZuBenachrichtigen .festnahme .sonstiger false = .nichtGeregelt ∧
    anzeigeAnDisziplinarvorgesetzten .einleitung .angehoerigerDesPraesenzstandes false = .besteht ∧
    anzeigeAnDisziplinarvorgesetzten .aktenuebersendung .angehoerigerDesPraesenzstandes false = .nichtGeregelt ∧
    anzeigeAnDisziplinarvorgesetzten .aktenuebersendung .angehoerigerDesPraesenzstandes true = .besteht ∧
    anzeigeAnDisziplinarvorgesetzten .einleitung .sonstiger true = .nichtGeregelt ∧
    standeskoerperVerstaendigen .wehrpflichtigerDerReserve true = .besteht ∧
    standeskoerperVerstaendigen .wehrpflichtigerDerReserve false = .nichtGeregelt ∧
    standeskoerperVerstaendigen .angehoerigerDesPraesenzstandes true = .nichtGeregelt ∧
    entlassungAnzeigen .strafvollzugsanstalt .anstaltSelbst .angehoerigerDesPraesenzstandes = .besteht ∧
    entlassungAnzeigen .justizanstalt .gericht .angehoerigerDesPraesenzstandes = .besteht ∧
    entlassungAnzeigen .justizanstalt .anstaltSelbst .angehoerigerDesPraesenzstandes = .nichtGeregelt ∧
    entlassungAnzeigen .strafvollzugsanstalt .anstaltSelbst .sonstiger = .nichtGeregelt ∧
    ermaechtigtZurUebermittlung .besteht = .besteht ∧ ermaechtigtZurUebermittlung .ausgeschlossen = .nichtGeregelt ∧
    ermaechtigtZurUebermittlung .offen = .offen ∧
    pflichtBeiAmtshandlung .kommandantInKenntnisSetzen true false = .besteht ∧
    pflichtBeiAmtshandlung .soldatenZuziehen true true = .besteht ∧ pflichtBeiAmtshandlung .soldatenZuziehen true false = .nichtGeregelt ∧
    pflichtBeiAmtshandlung .kommandantInKenntnisSetzen false true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AusuebungStrafgerichtsbarkeitSoldaten
