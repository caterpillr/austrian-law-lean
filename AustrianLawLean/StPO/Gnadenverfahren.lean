import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.VollstreckungVermoegensanordnung
import AustrianLawLean.Grundlagen.Datum

/-!
# Gnadenverfahren (§§ 507 bis 513 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 507 (`NOR40093600`), § 508 (`NOR12036502`), § 509 (`NOR12036503`), § 510 (`NOR12036504`), § 511 (`NOR40139146`), § 512 (`NOR12036506`), § 513 (`NOR40093601`).

Das Modul rechnet das 26. Hauptstück: **wer begnadigen kann** (§ 507 Satz 1: nur der Bundespräsident auf Vorschlag; Satz 2: Anlass des Vorschlags), **wie weit eine Begnadigung zurückreicht** (RS0119620), **wohin ein Gesuch gehört** und wer es weiterleitet (§ 508), **was der Bundesminister für Justiz ermitteln darf** (§ 509), **was ein Gnadengesuch bewirkt** und **wie lange eine Hemmung des Vollzuges wirkt** (§ 510: keine aufschiebende Wirkung des Gesuchs, Hemmung bis zur Verständigung, spätestens sechs Monate nach Einlangen der Mitteilung bei Gericht), **was nach dem Ende der Hemmung zu geschehen hat** (Abs 5 und 6), **wer wovon zu verständigen ist** (§ 510 Abs 3, § 511), **wie gnadenweise geänderte Strafen behandelt werden und wer sie vollzieht** (§ 512, RS0125116, RS0091984) und **welche Einsicht der Verurteilte hat** (§ 513, RS0125118). Die Brücke `aufforderungGeldstrafeNachHemmung` ruft `StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung` und `StPO.VollstreckungVermoegensanordnung.faelligerBetrag` auf (Abs 5 verweist auf § 409 Abs 1); das Fristende der Höchstdauer folgt `StPO.AntragEinstellung.endeMitOderOhneVerschiebung`, das auf `StPO.Fristberechnung84` aufsetzt.

Zitate:
* **§ 507 StPO:**
  * § 507 Satz 1: „Eine Begnadigung steht nur dem Bundespräsidenten auf Vorschlag der Bundesregierung oder des von ihr ermächtigten Bundesministers für Justiz zu (Art. 65 Abs. 2 lit. c, Art. 67 Abs. 1 B-VG).“
  * § 507 Satz 2: „Eine Begnadigung kann von Amts wegen oder aus Anlaß eines Gesuches vorgeschlagen werden; ein Recht darauf besteht nicht.“
* **§ 508 StPO:**
  * § 508: „Gnadengesuche sind beim Bundesminister für Justiz einzubringen; bei Gerichten oder anderen Justizbehörden einlangende Gesuche sind unverzüglich und unmittelbar an den Bundesminister für Justiz weiterzuleiten.“
* **§ 509 StPO:**
  * § 509 Satz 1: „Der Bundesminister für Justiz kann zur Klärung der Voraussetzungen für die Erstattung von Gnadenvorschlägen“
  * § 509 Z 1: „Erhebungen durchführen, die Sicherheitsbehörden und andere geeignete Stellen um Erhebungen ersuchen oder die Staatsanwaltschaften mit deren Veranlassung beauftragen;“
  * § 509 Z 2: „Gerichten, insbesondere jenen, die in erster Instanz erkannt oder die Strafe mit der Entscheidung über ein Rechtsmittel festgesetzt haben, Gelegenheit zur Stellungnahme geben sowie Stellungnahmen staatsanwaltschaftlicher und anderer Behörden einholen.“
* **§ 510 StPO:**
  * § 510 Abs 1: „Gnadengesuche haben keine aufschiebende Wirkung.“
  * § 510 Abs 2: „Der Bundespräsident kann auf Vorschlag der Bundesregierung oder des von ihr ermächtigten Bundesministers für Justiz (§ 507) zunächst eine Hemmung des Vollzuges der Strafe anordnen.“
  * § 510 Abs 3: „Eine Hemmung des Vollzuges der Strafe hat der Bundesminister für Justiz dem Verurteilten, dem Gesuchsteller und dem Gericht, das in erster Instanz erkannt hat, mitzuteilen.“
  * § 510 Abs 4 Satz 1: „Die Hemmung endet, sobald die Verständigung von der Begnadigung oder die Mitteilung, daß das Gnadengesuch erfolglos geblieben ist, bei dem Gericht einlangt, das in erster Instanz erkannt hat.“
  * § 510 Abs 4 Satz 2: „Sie endet jedoch spätestens sechs Monate nach dem Einlangen der Mitteilung nach Abs. 3 bei Gericht, sofern der Bundespräsident nicht neuerlich eine Hemmung anordnet (Abs. 2).“
  * § 510 Abs 5: „Nach Beendigung der Hemmung ist der Verurteilte, sofern eine Strafe zu vollziehen ist, aufzufordern, die Freiheitsstrafe anzutreten (§ 3 Abs. 2 Strafvollzugsgesetz) oder die Geldstrafe zu zahlen (§ 409 Abs. 1).“
  * § 510 Abs 6: „Der Verurteilte kann auch vor Beendigung der Hemmung die Freiheitsstrafe antreten oder die Geldstrafe zahlen.“
* **§ 511 StPO:**
  * § 511 Abs 1 Satz 1: „Eine vom Bundespräsidenten ausgesprochene Begnadigung ist dem Verurteilten durch den Bundesminister für Justiz mitzuteilen.“
  * § 511 Abs 1 Satz 2: „Dieser hat überdies den Gesuchsteller, das Gericht, das in erster Instanz erkannt hat, die Landespolizeidirektion Wien (§ 1 Abs. 2 Strafregistergesetz) und, wenn der Verurteilte in einer Justizanstalt angehalten wird, den Leiter dieser Anstalt zu verständigen.“
  * § 511 Abs 2: „Bleibt ein Gnadengesuch erfolglos, so hat der Bundesminister für Justiz davon den Verurteilten, den Gesuchsteller und das Gericht, das in erster Instanz erkannt hat, zu verständigen.“
* **§ 512 StPO:**
  * § 512 Abs 1: „Gnadenweise gemilderte oder umgewandelte Strafen stehen den von den Gerichten ausgesprochenen Strafen gleich.“
  * § 512 Abs 2: „Die Anordnung des Vollzuges solcher Strafen und die sonst auf Grund einer Begnadigung oder einer Hemmung des Vollzuges von Strafen zu treffenden Verfügungen kommen dem Vorsitzenden (Einzelrichter) des Gerichtes zu, das in erster Instanz erkannt hat.“
* **§ 513 StPO:**
  * § 513 Satz 1: „Bei den Erhebungen im Gnadenverfahren sind die Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1991 sinngemäß anzuwenden.“
  * § 513 Satz 2: „Dem Verurteilten ist auf Verlangen Einsicht in die Ergebnisse der Erhebungen zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 507 (1 Treffer), § 508 (0), § 509 (0), § 510 (0), § 511 (0), § 512 (2), § 513 (1). 0 Treffer heißt nur, dass unter der Norm im RIS nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

* § 507, OGH **RS0119620** (`ECLI:AT:OGH0002:2005:RS0119620`, 12Os128/04; 13Os132/05v; 11Ns22/17z; 13Os117/23i (13Os118/23m); 2024-01-24): »Auch bereits vollstreckte Strafen, also primär Vermögensstrafen, können von einer Begnadigung durch den Bundespräsidenten erfasst werden, jedoch müsste ebenso wie bei einer rückwirkenden Nachsicht etwa des Verfalls oder von Rechtsfolgen der Verurteilung die Entschließung dies - über Antrag des Bundesministers - ausdrücklich anordnen. Andernfalls vermag die Entschließung des Bundespräsidenten auf im Zeitpunkt des Gnadenerweises bereits vollzogene Strafen keine Wirkung zu entfalten.« Gerechnet in `begnadigungWirktAufVollzogene`.
* § 512 Abs 1, OGH **RS0125116** (`ECLI:AT:OGH0002:2009:RS0125116`, 15Os89/09s; 12Os16/13i (12Os17/13m, 12Os18/13h, 12Os19/13f, 12Os20/13b); 2013-07-04): »Gemäß § 512 Abs 1 StPO stehen nämlich gnadenweise gemilderte oder umgewandelte Strafen den von den Gerichten ausgesprochenen Strafen gleich, sodass die vom Bundespräsidenten ohne Bindung an materiallrechtliche Vorgaben letztlich festgesetzte Strafe so zu behandeln ist, als ob sie bereits das die ursprüngliche Strafe festsetzende Gericht so ausgesprochen hätte (Jerabek, WK-StPO § 512 Rz 1).« Gerechnet in `gnadenstrafeGleichgestellt` (die Bindung an das Strafrecht ist unerheblich, daher hat die Funktion dafür keine Eingabe).
* § 512 Abs 2, OGH **RS0091984** (`ECLI:AT:OGH0002:1995:RS0091984`, 11Os62/95 (11Os63/95); 1995-05-30): »Zwar ist gemäß § 512 Abs 2 StPO das Gericht, das in erster Instanz erkannt hat, durch den Vorsitzenden/Einzelrichter zu Überwachung der Probezeit der gnadenweise gewährten bedingten Strafnachsicht und zur Beschlußfassung über die endgültige Strafnachsicht zuständig. Voraussetzung für letztere Entscheidung ist allerdings das Unterbleiben des Widerrufs (§ 48 Abs 3 StGB). Ist es hingegen zum Widerrufsbeschluß gekommen, dann verletzt eine später dennoch erfolgte endgültige Strafnachsicht im (hier gegebenen) Fall der Entscheidung nach Rechtskraft des Widerrufsbeschlusses jedenfalls den aus dem XX.Hauptstück der StPO hervorgehenden Grundsatz der Rechtskraftwirkung gerichtlicher Entscheidungen.« Gerechnet in `endgueltigeNachsichtNachGnade` (Entscheidung) und `verfuegungZustaendig` (Zuständigkeit). Das XX. Hauptstück der StPO ist das der damaligen Fassung; der Rechtssatz zitiert damit die Rechtskraftregeln, ohne eine geltende Norm zu nennen.
* § 513, OGH **RS0125118** (`ECLI:AT:OGH0002:2009:RS0125118`, 12Os56/09s; 2009-07-16): »§ 513 erster Satz StPO normiert, dass bei den Erhebungen im Gnadenverfahren die Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1991 sinngemäß anzuwenden sind. Gemäß § 513 zweiter Satz leg cit ist dem Verurteilten auf Verlangen Einsicht in die Ergebnisse der Erhebungen zu gewähren. Dass dem Verurteilten im Gnadenverfahren darüber hinaus keine Akteneinsicht zukommt und ihm daher hinsichtlich weitergehender Aktenteile (wie etwa behördeninterne Überlegungen zur Entscheidungsfindung) - vergleichbar dem Ausschluss der Akteneinsicht in gerichtliche Beratungsprotokolle (vgl § 272 StPO) oder in Tagebücher der Staatsanwaltschaft (§ 35 StAG) - keine Einsicht zustehen soll, ergibt sich unmissverständlich aus der Gesetzesgenese, zumal in der Regierungsvorlage noch auf Akteneinsicht nach § 17 AVG abgestellt wurde, während der Justizausschuss sodann die restriktivere Fassung des § 513 StPO beschloss.« Gerechnet in `einsichtImGnadenverfahren`.

Gelesen und nicht übernommen: Zehn Rechtssätze, die das RIS unter der Norm § 411 führt (RS0037316 und neun weitere, siehe `StPO.ErloeschenGeldstrafeTod`), betreffen das Gnadenverfahren in einer früheren Gliederung der StPO und nennen Absätze und einen Wortlaut, die es in den §§ 507 bis 513 so nicht gibt; sie sind für dieses Modul nicht gelesen und nicht übernommen.

## Spannungen

### Der Rechtssatz zu § 513 schließt die Akteneinsicht nach § 17 AVG aus, obwohl § 513 Satz 1 das AVG ‚sinngemäß‘ für anwendbar erklärt
**Art:** Einschränkung

**Wortlaut:** § 513 Satz 1 „Bei den Erhebungen im Gnadenverfahren sind die Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1991 sinngemäß anzuwenden.“ (`NOR40093601`)

**Rechtsprechung:** OGH RS0125118, 2009-07-16: »Dass dem Verurteilten im Gnadenverfahren darüber hinaus keine Akteneinsicht zukommt und ihm daher hinsichtlich weitergehender Aktenteile (wie etwa behördeninterne Überlegungen zur Entscheidungsfindung) … keine Einsicht zustehen soll, ergibt sich unmissverständlich aus der Gesetzesgenese, zumal in der Regierungsvorlage noch auf Akteneinsicht nach § 17 AVG abgestellt wurde, während der Justizausschuss sodann die restriktivere Fassung des § 513 StPO beschloss.«

**Modell:** Das Modell folgt dem Rechtssatz: Einsicht gibt es in die Ergebnisse der Erhebungen auf Verlangen (Satz 2), in weitergehende Aktenteile nicht (`einsichtImGnadenverfahren`, Beispiel `einsicht_beispiele`). § 17 AVG ist im Modell nicht anzuwenden (`avgAnwendbar`, Satz `paragraph17_und_einsicht_stimmen_ueberein`); die sinngemäße Anwendung der anderen AVG-Bestimmungen hängt an einer Wertung (‚sinngemäß‘), nicht an einem festen Katalog.

## Befunde

* **Begnadigung (`begnadigung_beispiele`, `begnadigung_nur_bundespraesident`, `begnadigung_ohne_vorschlag_ausgeschlossen`):** Nur der Bundespräsident auf Vorschlag der Bundesregierung oder des von ihr ermächtigten Bundesministers für Justiz begnadigt; jeder andere Vorschlagende (auch der nicht ermächtigte Justizminister) und jedes andere Organ schließt die Befugnis aus. Das ‚nur‘ gilt für beide Bedingungen; dass es genügt, sagt der Text als Befugnis (‚steht zu‘).
* **Vorschlagsanlass (`vorschlagsanlass_beispiele`):** Von Amts wegen oder aus Anlass eines Gesuchs: beides erlaubt; ein sonstiger Anlass ist nicht geregelt (kein ‚nur‘).
* **Rückwirkung auf vollzogene Strafen (`vollzogene_beispiele`):** Ohne ausdrückliche Anordnung über Antrag des Bundesministers hat die Entschließung auf eine schon vollzogene Strafe keine Wirkung; die Anordnung ist notwendig, aber der Rechtssatz sagt nicht, dass sie genügt (RS0119620).
* **Gesuch und Hemmung (`hemmt_vollzug_gesuch`, `hemmt_vollzug_anordnung`):** Das Gesuch hemmt den Vollzug nicht; erst die Anordnung des Bundespräsidenten (Abs 2) hemmt.
* **Hemmung in der Zeit (`hemmung_beispiele`, `hemmung_endet_mit_verstaendigung`, `hemmung_hoechstens_sechs_monate`, `neuerliche_hemmung_verlaengert`):** Die Hemmung beginnt mit der Anordnung, endet mit dem Einlangen der Verständigung bei Gericht und spätestens sechs Monate nach dem Einlangen der Mitteilung bei Gericht; ob § 84 Abs 1 Z 5 das Ende verschiebt, sagt der Text nicht (beide Enden, dazwischen offen); eine neuerlich angeordnete Hemmung führt weiter.
* **Nach der Hemmung (`aufforderung_beispiele`, `vorzeitiger_antritt_beispiele`):** Ist die Hemmung beendet und eine Strafe zu vollziehen, ist der Verurteilte aufzufordern; für die Geldstrafe rechnet die Brücke den zu vollziehenden Betrag nach § 409 (`aufforderung_geldstrafe_beispiele`). Vor dem Ende der Hemmung besteht die Befugnis zum vorzeitigen Antritt oder Zahlen.
* **Verständigung (`hemmung_verstaendigung_beispiele`):** Je Anlass (Hemmung, Begnadigung, erfolgloses Gesuch) die Empfänger; Landespolizeidirektion Wien nur bei der Begnadigung, der Anstaltsleiter nur bei Anhaltung in einer Justizanstalt.
* **Gleichstellung und Zuständigkeit (`gleichstellung_beispiele`, `verfuegung_beispiele`, `endgueltige_nachsicht_beispiele`):** Gnadenweise gemilderte oder umgewandelte Strafen stehen den gerichtlichen gleich, unabhängig davon, ob die Strafe im Rahmen des Strafrechts liegt (RS0125116); zuständig ist der Vorsitzende (Einzelrichter) des Gerichts erster Instanz; nach einem Widerruf ist die endgültige Nachsicht ausgeschlossen (RS0091984).

**Annahmen:** (1) Alle Daten sind Kalendertage (`Datum.gueltig`), Tage der Rechnung sind `Tag`. (2) ‚Spätestens sechs Monate nach dem Einlangen‘ rechnet wie eine Monatsfrist: Der Tag, der durch seine Zahl dem Tag des Einlangens entspricht (sonst der letzte Tag des Monats, `Datum.plusMonate`), ist noch ein Tag der Hemmung (Lesart: ‚endet spätestens sechs Monate nach‘ meint das Ende der Frist, nicht ihren Beginn); die Verschiebung nach § 84 Abs 1 Z 5 ist offen (Wortlautfrage unten). (3) Die Hemmung beginnt am Tag der Anordnung durch den Bundespräsidenten; die Mitteilung nach Abs 3 liegt nicht vor der Anordnung (das Modell prüft das nicht). (4) Der Tag des Einlangens der Verständigung gehört nicht mehr zur Hemmung (‚sobald … einlangt‘). (5) Die Rückwirkung auf vollzogene Strafen (RS0119620) setzt eine ausgesprochene Begnadigung voraus.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Hemmung und § 84 (Abs 4 Satz 2):** Der Text nennt eine Höchstdauer ‚sechs Monate nach dem Einlangen‘; ob § 84 Abs 1 Z 5 (Samstag, Sonntag, Feiertag) ihr Ende auf den nächsten Werktag verschiebt, sagt er nicht. Das Modell führt beide Enden (`hoechstEnde`), dazwischen ist die Hemmung `offen`.
* **‚Neuerlich eine Hemmung anordnet‘ (Abs 4 Satz 2):** Ob die neue Hemmung lückenlos an das Ende der alten anschließen muss oder auch nach deren Ende noch angeordnet werden kann, sagt der Text nicht; das Modell rechnet jede Hemmung für sich (eigene Anordnung, eigene Mitteilung) und lässt sie aufeinander folgen oder überlappen (`hemmungenWirken`).
* **‚Sofern eine Strafe zu vollziehen ist‘ (Abs 5):** Für die Geldstrafe rechnet die Brücke den fälligen Betrag nach § 409; für die Freiheitsstrafe ist die Tatsache Eingabe.
* **‚Dieser hat überdies … zu verständigen‘ (§ 511 Abs 1 Satz 2):** ‚Dieser‘ meint nach dem Satzbau den Bundesminister für Justiz; die Landespolizeidirektion Wien ist die Behörde, die § 1 Abs 2 Strafregistergesetz nennt. Ob der Wortlaut mit der heutigen Behördenstruktur übereinstimmt, ist nicht geprüft (kein Rechtssatz gelesen).
* **‚Gnadenweise gemildert oder umgewandelt‘ (§ 512 Abs 1):** Andere Gnadenerweise (etwa die Nachsicht von Rechtsfolgen) nennt der Text nicht; das Modell sagt dazu ‚nicht geregelt‘ (`gnadenstrafeGleichgestellt`).

## Mutationstest

`tools/mutiere.py`, `-j 2`, Endstand 21. 12. 2026 (nach dem Review): 38 Mutanten, 34 gültig, 32 getötet, 2 überlebt, 4 ungültig. Die zwei Überlebenden sind gleichwertig: das Vertauschen der Operanden von `Wertung.oder` in `hemmungenWirken` (kommutativ) und `0 ≤` statt `0 <` in `aufforderungGeldstrafeNachHemmung` (`zahlungsaufforderung` prüft denselben Betrag noch einmal mit `0 <`). Neun Beispielsätze brechen keinen Mutanten, weil ihre Definitionen (`begnadigungBefugnis`, `vorschlagsanlass`, `weiterleitungspflicht`, `hemmtVollzug`, `vorzeitigerAntritt`, `gnadenstrafeGleichgestellt`, `verfuegungZustaendig`) vom Werkzeug keinen gültigen Mutanten bekommen (reine Aufzählungen). Dafür 20 Handmutanten aus dem ersten Paketlauf (je ein Zweig geändert, alle getötet). Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Zwei Halbsätze haben keine eigene Rechenregel und stehen deshalb bei der Definition der Stelle: ‚ein Recht darauf besteht nicht‘ (§ 507 Satz 2: kein Anspruch auf Begnadigung; er hat weder Voraussetzung noch Frist noch Ausnahme, eine Funktion mit festem Ergebnis wäre kein Modell; das Modell trifft nur die Aussage ‚Befugnis zum Vorschlag‘ in `vorschlagsanlass`) und der Verweis auf § 3 Abs 2 Strafvollzugsgesetz in § 510 Abs 5 (der Inhalt dieser Vorschrift gehört nicht zu diesem Paket; für die Freiheitsstrafe rechnet `aufforderungNachHemmung` nur die Voraussetzungen des Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 507 bis 513 StPO (Gnadenverfahren), OGH RS0119620, RS0125116, RS0091984, RS0125118 | `begnadigung_nur_bundespraesident`, `hemmung_hoechstens_sechs_monate`, `neuerliche_hemmung_verlaengert`, `gleichstellung_beispiele`

namespace AustrianLawLean.StPO.Gnadenverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.VollstreckungVermoegensanordnung (Zahlungsanspruch BedingteNachsicht faelligerBetrag zahlungsaufforderung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 507: Begnadigung -/

/-- Wer eine Begnadigung ausspricht: der Bundespräsident oder ein anderes Organ. -/
inductive Organ where
  | bundespraesident
  | anderes
  deriving DecidableEq, Repr

/-- Wer die Begnadigung vorschlägt: die Bundesregierung, der Bundesminister für Justiz (mit oder ohne Ermächtigung der Bundesregierung), jemand anderer oder niemand. -/
inductive Vorschlagender where
  | bundesregierung
  | justizminister (ermaechtigtVonDerBundesregierung : Bool)
  | andere
  | keiner
  deriving DecidableEq, Repr

/-- § 507 Satz 1: Eine Begnadigung steht ‚nur‘ dem Bundespräsidenten auf Vorschlag der Bundesregierung oder des von ihr ermächtigten Bundesministers für Justiz zu. Ein anderes Organ oder ein anderer (oder kein) Vorschlagender schließt die Befugnis aus (notwendige Bedingung, beide Teile); sind beide Bedingungen erfüllt, besteht die Befugnis (‚steht zu‘).
    @key p507/t1/satz1 -/
def begnadigungBefugnis (organ : Organ) (vorschlag : Vorschlagender) : Ausgang :=
  match organ, vorschlag with
  | .bundespraesident, .bundesregierung => .besteht
  | .bundespraesident, .justizminister true => .besteht
  | _, _ => .ausgeschlossen

/-- Beispiele zu § 507 Satz 1, beidseitig: Der Bundespräsident auf Vorschlag der Bundesregierung oder des ermächtigten Justizministers: Befugnis; der nicht ermächtigte Justizminister, ein anderer oder kein Vorschlagender: ausgeschlossen; ein anderes Organ: ausgeschlossen, auch mit Vorschlag der Bundesregierung. -/
theorem begnadigung_beispiele :
    begnadigungBefugnis .bundespraesident .bundesregierung = .besteht ∧
    begnadigungBefugnis .bundespraesident (.justizminister true) = .besteht ∧
    begnadigungBefugnis .bundespraesident (.justizminister false) = .ausgeschlossen ∧
    begnadigungBefugnis .bundespraesident .andere = .ausgeschlossen ∧
    begnadigungBefugnis .bundespraesident .keiner = .ausgeschlossen ∧
    begnadigungBefugnis .anderes .bundesregierung = .ausgeschlossen ∧
    begnadigungBefugnis .anderes (.justizminister true) = .ausgeschlossen := by
  decide

/-- Allsatz: Ein anderes Organ als der Bundespräsident begnadigt nie, welcher Vorschlag auch vorliegt (‚nur dem Bundespräsidenten‘). -/
theorem begnadigung_nur_bundespraesident (v : Vorschlagender) : begnadigungBefugnis .anderes v = .ausgeschlossen := by
  cases v <;> rfl

/-- Allsatz: Ohne Vorschlag oder mit dem Vorschlag eines Dritten begnadigt auch der Bundespräsident nicht (‚auf Vorschlag‘). -/
theorem begnadigung_ohne_vorschlag_ausgeschlossen (o : Organ) :
    begnadigungBefugnis o .keiner = .ausgeschlossen ∧ begnadigungBefugnis o .andere = .ausgeschlossen := by
  cases o <;> exact ⟨rfl, rfl⟩

/-- Der Anlass, aus dem eine Begnadigung vorgeschlagen wird. -/
inductive Anlass where
  | vonAmtsWegen
  | gesuch
  | sonstiger
  deriving DecidableEq, Repr

/-- § 507 Satz 2: Eine Begnadigung kann von Amts wegen oder aus Anlass eines Gesuchs vorgeschlagen werden (Befugnis, kein ‚nur‘): Für einen sonstigen Anlass sagt der Text nichts (`nichtGeregelt`). ‚Besteht‘ heißt hier Befugnis zum Vorschlag, nie Anspruch: Der Halbsatz ‚ein Recht darauf besteht nicht‘ hat keine eigene Rechenregel (siehe Kopf, ‚Nicht modelliert‘); aus `besteht` folgt kein Anspruch des Gesuchstellers.
    @key p507/t1/satz2 -/
def vorschlagsanlass (a : Anlass) : Ausgang :=
  match a with
  | .vonAmtsWegen => .besteht
  | .gesuch => .besteht
  | .sonstiger => .nichtGeregelt

/-- Beispiele zu § 507 Satz 2: Von Amts wegen und auf Gesuch ist der Vorschlag möglich, ein sonstiger Anlass ist nicht geregelt (nicht ausgeschlossen). -/
theorem vorschlagsanlass_beispiele :
    vorschlagsanlass .vonAmtsWegen = .besteht ∧ vorschlagsanlass .gesuch = .besteht ∧ vorschlagsanlass .sonstiger = .nichtGeregelt := by
  decide

/-- Rechtsprechung (RS0119620) zu § 507: Eine Begnadigung kann auch eine bereits vollstreckte Strafe erfassen, aber nur, wenn die Entschließung dies über Antrag des Bundesministers ausdrücklich anordnet; sonst hat sie auf eine im Zeitpunkt des Gnadenerweises bereits vollzogene Strafe keine Wirkung (ausgeschlossen). Die ausdrückliche Anordnung ist nur notwendig (‚müsste … anordnen‘): Liegt sie vor, sagt der Rechtssatz nicht, dass die Begnadigung die Strafe auch erfasst (nicht geregelt). Ist die Strafe noch nicht vollzogen oder keine Begnadigung ausgesprochen, sagt der Rechtssatz nichts (nicht geregelt).
    * Rechtsprechung zu § 507. -/
def begnadigungWirktAufVollzogene (begnadigungAusgesprochen strafeBereitsVollzogen ausdruecklichAufAntragAngeordnet : Bool) : Ausgang :=
  if !begnadigungAusgesprochen || !strafeBereitsVollzogen then .nichtGeregelt
  else if ausdruecklichAufAntragAngeordnet then .nichtGeregelt
  else .ausgeschlossen

/-- Beispiele zu RS0119620: Vollzogene Strafe ohne ausdrückliche Anordnung: keine Wirkung; mit ihr: notwendige Bedingung erfüllt, mehr sagt der Rechtssatz nicht; nicht vollzogene Strafe oder keine Begnadigung: der Rechtssatz sagt nichts. -/
theorem vollzogene_beispiele :
    begnadigungWirktAufVollzogene true true false = .ausgeschlossen ∧
    begnadigungWirktAufVollzogene true true true = .nichtGeregelt ∧
    begnadigungWirktAufVollzogene true false false = .nichtGeregelt ∧
    begnadigungWirktAufVollzogene true false true = .nichtGeregelt ∧
    begnadigungWirktAufVollzogene false true true = .nichtGeregelt := by
  decide

/-! ## § 508: Einbringung und Weiterleitung -/

/-- Eine Stelle, bei der ein Gnadengesuch einlangt: das Bundesministerium für Justiz, ein Gericht, eine andere Justizbehörde oder eine andere Stelle. -/
inductive Stelle where
  | justizministerium
  | gericht
  | andereJustizbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 508 Halbsatz 2: Bei Gerichten oder anderen Justizbehörden einlangende Gesuche sind weiterzuleiten (Pflicht, `besteht`); beim Bundesministerium selbst gibt es nichts weiterzuleiten, bei einer anderen Stelle sagt der Text nichts (`nichtGeregelt`, kein Umkehrschluss).
    @key p508/t1 -/
def weiterleitungspflicht (eingelangtBei : Stelle) : Ausgang :=
  match eingelangtBei with
  | .gericht => .besteht
  | .andereJustizbehoerde => .besteht
  | .justizministerium => .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Der Weg der Weiterleitung: unmittelbar an das Bundesministerium oder über eine Zwischenstelle. -/
inductive Weg where
  | unmittelbar
  | ueberZwischenstelle
  deriving DecidableEq, Repr

/-- § 508 Halbsatz 2: Die Weiterleitung muss ‚unverzüglich und unmittelbar‘ an das Bundesministerium geschehen: Beides ist Voraussetzung der Pflichterfüllung (Kleene-Konjunktion: ein feststehendes ‚nein‘ schlägt ‚offen‘). Der Weg ist Tatsache, ‚unverzüglich‘ Wertung.
    @key p508/t1 -/
def weiterleitungErfuellt (weg : Weg) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (weg = Weg.unmittelbar))) unverzueglich

/-- Beispiele zu § 508: Die Weiterleitung ist nur bei einem Gericht oder einer Justizbehörde Pflicht; erfüllt ist sie unmittelbar und unverzüglich, nicht über eine Zwischenstelle, auch wenn sie unverzüglich ist, und bei offener Unverzüglichkeit bleibt sie offen, außer der Weg ist schon falsch. -/
theorem weiterleitung_beispiele :
    weiterleitungspflicht .gericht = .besteht ∧ weiterleitungspflicht .andereJustizbehoerde = .besteht ∧
    weiterleitungspflicht .justizministerium = .nichtGeregelt ∧ weiterleitungspflicht .andere = .nichtGeregelt ∧
    weiterleitungErfuellt .unmittelbar .ja = .ja ∧ weiterleitungErfuellt .unmittelbar .nein = .nein ∧
    weiterleitungErfuellt .unmittelbar .offen = .offen ∧ weiterleitungErfuellt .ueberZwischenstelle .ja = .nein ∧
    weiterleitungErfuellt .ueberZwischenstelle .offen = .nein := by
  decide

/-! ## § 509: Befugnisse des Bundesministers für Justiz -/

/-- Eine Maßnahme des Bundesministers für Justiz zur Klärung der Voraussetzungen für Gnadenvorschläge. -/
inductive Massnahme where
  /-- Eigene Erhebungen durchführen (Z 1). -/
  | erhebungenDurchfuehren
  /-- Sicherheitsbehörden und andere geeignete Stellen um Erhebungen ersuchen (Z 1). -/
  | stellenUmErhebungenErsuchen
  /-- Staatsanwaltschaften mit der Veranlassung von Erhebungen beauftragen (Z 1). -/
  | staatsanwaltschaftenBeauftragen
  /-- Gerichten Gelegenheit zur Stellungnahme geben (Z 2). -/
  | gerichtenGelegenheitGeben
  /-- Stellungnahmen staatsanwaltschaftlicher und anderer Behörden einholen (Z 2). -/
  | stellungnahmenEinholen
  /-- Eine andere Maßnahme, die der Text nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 509: Der Bundesminister für Justiz kann ‚zur Klärung der Voraussetzungen für die Erstattung von Gnadenvorschlägen‘ die in Z 1 und Z 2 genannten Maßnahmen setzen (Befugnis). Dient die Maßnahme diesem Zweck und ist sie genannt, besteht die Befugnis; sonst sagt der Text nichts (`nichtGeregelt`, kein Verbot und kein ‚nur‘).
    @key p509/t1/satz1
    @key p509/z1
    @key p509/z2 -/
def bmjBefugnis (m : Massnahme) (zurKlaerungDerVoraussetzungen : Bool) : Ausgang :=
  match m with
  | .andere => .nichtGeregelt
  | _ => if zurKlaerungDerVoraussetzungen then .besteht else .nichtGeregelt

/-- Beispiele zu § 509, beidseitig: Alle fünf genannten Maßnahmen zum genannten Zweck: Befugnis; ohne diesen Zweck und eine ungenannte Maßnahme: nicht geregelt. -/
theorem bmj_beispiele :
    bmjBefugnis .erhebungenDurchfuehren true = .besteht ∧ bmjBefugnis .stellenUmErhebungenErsuchen true = .besteht ∧
    bmjBefugnis .staatsanwaltschaftenBeauftragen true = .besteht ∧ bmjBefugnis .gerichtenGelegenheitGeben true = .besteht ∧
    bmjBefugnis .stellungnahmenEinholen true = .besteht ∧ bmjBefugnis .erhebungenDurchfuehren false = .nichtGeregelt ∧
    bmjBefugnis .andere true = .nichtGeregelt := by
  decide

/-! ## § 510: Wirkung des Gesuchs und Hemmung des Vollzuges -/

/-- Was den Vollzug einer Strafe hemmen könnte: das Gnadengesuch selbst oder die Anordnung des Bundespräsidenten. -/
inductive Hemmungsgrund where
  | gnadengesuch
  | anordnungDesBundespraesidenten
  deriving DecidableEq, Repr

/-- § 510 Abs 1 und Abs 2: Das Gnadengesuch hat keine aufschiebende Wirkung (`ausgeschlossen`); der Bundespräsident kann auf Vorschlag eine Hemmung des Vollzuges anordnen, die den Vollzug hemmt (`besteht`; die Befugnis zur Anordnung selbst prüft `begnadigungBefugnis`).
    @key p510/abs1
    @key p510/abs2 -/
def hemmtVollzug (g : Hemmungsgrund) : Ausgang :=
  match g with
  | .gnadengesuch => .ausgeschlossen
  | .anordnungDesBundespraesidenten => .besteht

/-- Das Gesuch hemmt den Vollzug nicht, die Anordnung schon. -/
theorem hemmt_vollzug_gesuch : hemmtVollzug .gnadengesuch = .ausgeschlossen := rfl

/-- Die Anordnung des Bundespräsidenten hemmt den Vollzug. -/
theorem hemmt_vollzug_anordnung : hemmtVollzug .anordnungDesBundespraesidenten = .besteht := rfl

/-- Eine Hemmung des Vollzuges: der Tag der Anordnung durch den Bundespräsidenten (Abs 2), der Tag, an dem die Mitteilung nach Abs 3 bei dem Gericht einlangt, das in erster Instanz erkannt hat (Abs 4 Satz 2), und der Tag, an dem die Verständigung von der Begnadigung oder die Mitteilung vom erfolglosen Gesuch bei diesem Gericht einlangt, falls sie schon eingelangt ist (Abs 4 Satz 1). -/
structure Hemmung where
  angeordnetAm : { d : Datum // d.gueltig = true }
  mitteilungBeiGerichtAm : { d : Datum // d.gueltig = true }
  verstaendigungBeiGerichtAm : Option { d : Datum // d.gueltig = true }

/-- § 510 Abs 4 Satz 2: Das Ende der Höchstdauer der Hemmung: sechs Monate nach dem Einlangen der Mitteilung nach Abs 3 bei Gericht (`Datum.plusMonate`: Tag mit gleicher Zahl, sonst letzter Tag des Monats); ob § 84 Abs 1 Z 5 das Ende auf den nächsten Werktag verschiebt, sagt der Text nicht: beide Enden (`StPO.AntragEinstellung.endeMitOderOhneVerschiebung`).
    @key p510/abs4/satz2 -/
def hoechstEnde (k : Fristkalender) (h : Hemmung) : Ende :=
  endeMitOderOhneVerschiebung k (h.mitteilungBeiGerichtAm.val.plusMonate 6).toTag

/-- § 510 Abs 2 bis 4: Ob die Hemmung am gegebenen Tag den Vollzug hemmt: Sie beginnt mit der Anordnung (Abs 2), endet mit dem Einlangen der Verständigung bei Gericht (Abs 4 Satz 1: an diesem Tag wirkt sie nicht mehr) und spätestens sechs Monate nach dem Einlangen der Mitteilung (Abs 4 Satz 2, `hoechstEnde`: `ja` bis zum früheren Ende, `nein` nach dem späteren, dazwischen `offen`). Alle drei Bedingungen zusammen: Kleene-Konjunktion (ein feststehendes ‚nein‘ schlägt ‚offen‘).
    @key p510/abs2
    @key p510/abs4/satz1
    @key p510/abs4/satz2 -/
def hemmungWirkt (k : Fristkalender) (h : Hemmung) (tag : Tag) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (h.angeordnetAm.val.toTag ≤ tag)))
    (Wertung.und
      (match h.verstaendigungBeiGerichtAm with
        | none => Wertung.ja
        | some v => Wertung.ofBool (decide (tag < v.val.toTag)))
      ((hoechstEnde k h).rechtzeitig tag))

/-- § 510 Abs 4 Satz 2 zweiter Teil: ‚sofern der Bundespräsident nicht neuerlich eine Hemmung anordnet‘: Jede angeordnete Hemmung wirkt für sich; der Vollzug ist gehemmt, wenn eine von ihnen wirkt (Kleene-Disjunktion).
    @key p510/abs4/satz2 -/
def hemmungenWirken (k : Fristkalender) (hs : List Hemmung) (tag : Tag) : Wertung :=
  hs.foldl (fun acc h => Wertung.oder acc (hemmungWirkt k h tag)) Wertung.nein

/-- Beispielhemmung: angeordnet am 1. Februar 2026 (Sonntag), Mitteilung bei Gericht am 12. Februar 2026, noch keine Verständigung. -/
def beispielHemmung : Hemmung :=
  ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 12⟩, by decide⟩, none⟩

/-- Beispiele zur Hemmung (Kalender mit offenem Karfreitag): Vor der Anordnung gehemmt `nein`, am Tag der Anordnung `ja`; die Höchstdauer endet rechnerisch am 12. August 2026 (Mittwoch, Werktag): bis dahin `ja`, danach `nein`. -/
theorem hemmung_beispiele :
    hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 1 31) = .nein ∧
    hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 2 1) = .ja ∧
    hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 8 12) = .ja ∧
    hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 8 13) = .nein := by
  decide

/-- Beispiel mit Verschiebung: Mitteilung bei Gericht am 14. Februar 2026 ergibt den 14. August 2026 (Freitag, Werktag); am 15. Februar 2026 ergibt den 15. August 2026, einen Samstag und zugleich Feiertag (Mariä Himmelfahrt): Das rechnerische Ende ist der 15. August, das verschobene der 17. August (Montag): Am 15. August ist die Hemmung `ja`, am 16. und 17. August `offen`, am 18. August `nein`. -/
theorem hemmung_verschiebung :
    hemmungWirkt (argKalender .offen) ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 15⟩, by decide⟩, none⟩ (tagNr 2026 8 15) = .ja ∧
    hemmungWirkt (argKalender .offen) ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 15⟩, by decide⟩, none⟩ (tagNr 2026 8 16) = .offen ∧
    hemmungWirkt (argKalender .offen) ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 15⟩, by decide⟩, none⟩ (tagNr 2026 8 17) = .offen ∧
    hemmungWirkt (argKalender .offen) ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 15⟩, by decide⟩, none⟩ (tagNr 2026 8 18) = .nein := by
  decide

/-- Beispielhemmung mit Verständigung: Das Einlangen der Verständigung am 10. März 2026 beendet die Hemmung an diesem Tag, früher als die Höchstdauer. -/
def beispielHemmungVerstaendigt : Hemmung :=
  ⟨⟨⟨2026, 2, 1⟩, by decide⟩, ⟨⟨2026, 2, 12⟩, by decide⟩, some ⟨⟨2026, 3, 10⟩, by decide⟩⟩

/-- Satz (Abs 4 Satz 1): Ab dem Tag des Einlangens der Verständigung bei Gericht hemmt die Hemmung nicht mehr, wann immer das Ende der Höchstdauer liegt; am Vortag hemmt sie noch. -/
theorem hemmung_endet_mit_verstaendigung :
    hemmungWirkt (argKalender .offen) beispielHemmungVerstaendigt (tagNr 2026 3 9) = .ja ∧
    hemmungWirkt (argKalender .offen) beispielHemmungVerstaendigt (tagNr 2026 3 10) = .nein ∧
    hemmungWirkt (argKalender .offen) beispielHemmungVerstaendigt (tagNr 2026 3 11) = .nein := by
  decide

/-- Das frühere mögliche Ende der Höchstdauer liegt nie nach dem späteren (die Verschiebung nach § 84 Abs 1 Z 5 rückt nie früher: `StPO.Fristberechnung84.fristende_nie_frueher`). -/
theorem hoechstEnde_frueh_le_spaet (k : Fristkalender) (h : Hemmung) : (hoechstEnde k h).frueh ≤ (hoechstEnde k h).spaet := by
  unfold hoechstEnde endeMitOderOhneVerschiebung Ende.aus
  have h0 := AustrianLawLean.StPO.Fristberechnung84.fristende_nie_frueher k (h.mitteilungBeiGerichtAm.val.plusMonate 6).toTag 0
  split
  · simp [Ende.frueh, Ende.spaet]
  · simp [Ende.frueh, Ende.spaet]
    omega

/-- Allsatz (Abs 4 Satz 2): Nach dem späteren möglichen Ende der Höchstdauer hemmt keine Hemmung mehr, auch wenn nie eine Verständigung einlangt. -/
theorem hemmung_hoechstens_sechs_monate (k : Fristkalender) (h : Hemmung) (tag : Tag) (hnach : (hoechstEnde k h).spaet < tag) :
    hemmungWirkt k h tag = .nein := by
  unfold hemmungWirkt
  have hfs := hoechstEnde_frueh_le_spaet k h
  have hr : (hoechstEnde k h).rechtzeitig tag = .nein := by
    generalize hoechstEnde k h = e at hnach hfs ⊢
    cases e with
    | am t =>
      simp only [Ende.spaet] at hnach
      have h1 : ¬ tag ≤ t := Nat.not_le.mpr hnach
      simp [Ende.rechtzeitig, h1, Wertung.ofBool]
    | offen f s =>
      simp only [Ende.spaet, Ende.frueh] at hnach hfs
      have h1 : ¬ tag ≤ f := Nat.not_le.mpr (Nat.lt_of_le_of_lt hfs hnach)
      simp [Ende.rechtzeitig, h1, hnach]
  rw [hr]
  cases (match h.verstaendigungBeiGerichtAm with
        | none => Wertung.ja
        | some v => Wertung.ofBool (decide (tag < v.val.toTag))) <;> cases Wertung.ofBool (decide (h.angeordnetAm.val.toTag ≤ tag)) <;> rfl

/-- Satz (‚sofern nicht neuerlich eine Hemmung angeordnet wird‘): Läuft die erste Hemmung ab (Beispiel nach dem 12. August 2026), hemmt der Vollzug weiter, wenn eine zweite angeordnet wurde, die dann wirkt; ohne die zweite nicht. -/
theorem neuerliche_hemmung_verlaengert :
    hemmungenWirken (argKalender .offen) [beispielHemmung] (tagNr 2026 8 20) = .nein ∧
    hemmungenWirken (argKalender .offen)
      [beispielHemmung, ⟨⟨⟨2026, 8, 1⟩, by decide⟩, ⟨⟨2026, 8, 12⟩, by decide⟩, none⟩] (tagNr 2026 8 20) = .ja ∧
    hemmungenWirken (argKalender .offen) [] (tagNr 2026 8 20) = .nein := by
  decide

/-- Die Empfänger einer Mitteilung oder Verständigung. -/
inductive Empfaenger where
  | verurteilter
  | gesuchsteller
  | gerichtErsterInstanz
  | landespolizeidirektionWien
  | anstaltsleiter
  | andere
  deriving DecidableEq, Repr

/-- Der Anlass einer Mitteilung des Bundesministers für Justiz. -/
inductive Mitteilungsanlass where
  /-- Eine Hemmung des Vollzuges wurde angeordnet (§ 510 Abs 3). -/
  | hemmungAngeordnet
  /-- Der Bundespräsident hat eine Begnadigung ausgesprochen (§ 511 Abs 1). -/
  | begnadigungAusgesprochen
  /-- Das Gnadengesuch ist erfolglos geblieben (§ 511 Abs 2). -/
  | gesuchErfolglos
  deriving DecidableEq, Repr

/-- § 510 Abs 3, § 511 Abs 1 und 2: Wer vom Bundesminister für Justiz zu verständigen ist. Hemmung: Verurteilter, Gesuchsteller, Gericht erster Instanz. Begnadigung: der Verurteilte (Satz 1), überdies der Gesuchsteller, das Gericht erster Instanz, die Landespolizeidirektion Wien und, wenn der Verurteilte in einer Justizanstalt angehalten wird, deren Leiter (Satz 2). Erfolgloses Gesuch: Verurteilter, Gesuchsteller, Gericht erster Instanz. Andere Empfänger sagt der Text nicht (`nichtGeregelt`).
    @key p510/abs3
    @key p511/abs1/satz1
    @key p511/abs1/satz2
    @key p511/abs2 -/
def verstaendigungspflicht (anlass : Mitteilungsanlass) (e : Empfaenger) (verurteilterInJustizanstaltAngehalten : Bool) : Ausgang :=
  match anlass, e with
  | .hemmungAngeordnet, .verurteilter => .besteht
  | .hemmungAngeordnet, .gesuchsteller => .besteht
  | .hemmungAngeordnet, .gerichtErsterInstanz => .besteht
  | .begnadigungAusgesprochen, .verurteilter => .besteht
  | .begnadigungAusgesprochen, .gesuchsteller => .besteht
  | .begnadigungAusgesprochen, .gerichtErsterInstanz => .besteht
  | .begnadigungAusgesprochen, .landespolizeidirektionWien => .besteht
  | .begnadigungAusgesprochen, .anstaltsleiter => if verurteilterInJustizanstaltAngehalten then .besteht else .nichtGeregelt
  | .gesuchErfolglos, .verurteilter => .besteht
  | .gesuchErfolglos, .gesuchsteller => .besteht
  | .gesuchErfolglos, .gerichtErsterInstanz => .besteht
  | _, _ => .nichtGeregelt

/-- Beispiele zu den Verständigungen, beidseitig, je Anlass und Empfänger: Bei der Hemmung die drei Empfänger des Abs 3, nicht die Landespolizeidirektion; bei der Begnadigung Verurteilter, Gesuchsteller, Gericht, Landespolizeidirektion und der Anstaltsleiter nur bei Anhaltung in einer Justizanstalt; beim erfolglosen Gesuch Verurteilter, Gesuchsteller und Gericht, nicht der Anstaltsleiter. -/
theorem hemmung_verstaendigung_beispiele :
    verstaendigungspflicht .hemmungAngeordnet .verurteilter false = .besteht ∧
    verstaendigungspflicht .hemmungAngeordnet .gesuchsteller false = .besteht ∧
    verstaendigungspflicht .hemmungAngeordnet .gerichtErsterInstanz false = .besteht ∧
    verstaendigungspflicht .hemmungAngeordnet .landespolizeidirektionWien false = .nichtGeregelt ∧
    verstaendigungspflicht .begnadigungAusgesprochen .verurteilter false = .besteht ∧
    verstaendigungspflicht .begnadigungAusgesprochen .gesuchsteller false = .besteht ∧
    verstaendigungspflicht .begnadigungAusgesprochen .gerichtErsterInstanz false = .besteht ∧
    verstaendigungspflicht .begnadigungAusgesprochen .landespolizeidirektionWien false = .besteht ∧
    verstaendigungspflicht .begnadigungAusgesprochen .anstaltsleiter true = .besteht ∧
    verstaendigungspflicht .begnadigungAusgesprochen .anstaltsleiter false = .nichtGeregelt ∧
    verstaendigungspflicht .gesuchErfolglos .verurteilter false = .besteht ∧
    verstaendigungspflicht .gesuchErfolglos .gesuchsteller false = .besteht ∧
    verstaendigungspflicht .gesuchErfolglos .gerichtErsterInstanz false = .besteht ∧
    verstaendigungspflicht .gesuchErfolglos .landespolizeidirektionWien false = .nichtGeregelt ∧
    verstaendigungspflicht .gesuchErfolglos .anstaltsleiter true = .nichtGeregelt ∧
    verstaendigungspflicht .begnadigungAusgesprochen .andere true = .nichtGeregelt := by
  decide

/-- § 510 Abs 5: Nach Beendigung der Hemmung ist der Verurteilte, sofern eine Strafe zu vollziehen ist, aufzufordern, die Strafe anzutreten oder zu zahlen (Pflicht, `besteht`). Ist die Hemmung noch nicht beendet oder keine Strafe zu vollziehen, sagt Abs 5 nichts (`nichtGeregelt`).
    @key p510/abs5 -/
def aufforderungNachHemmung (hemmungBeendet strafeZuVollziehen : Bool) : Ausgang :=
  if hemmungBeendet && strafeZuVollziehen then .besteht else .nichtGeregelt

/-- Brücke zu § 409 Abs 1: Für die Geldstrafe verweist Abs 5 auf § 409 Abs 1: ‚Sofern eine Strafe zu vollziehen ist‘ heißt hier, dass nach § 409 ein Betrag fällig ist (`StPO.VollstreckungVermoegensanordnung.faelligerBetrag` größer als null: rechtskräftig, nicht gänzlich bedingt nachgesehen, bei Teilnachsicht der unbedingte Teil); die Aufforderung nach Abs 5 besteht dann, wenn die Hemmung beendet ist und die Zahlungsaufforderung nach § 409 Abs 1 besteht (`StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung`: der Verurteilte hat die Strafe nicht unverzüglich erlegt).
    @key p510/abs5 -/
def aufforderungGeldstrafeNachHemmung (hemmungBeendet rechtskraeftig : Bool) (betragCent : Nat) (n : BedingteNachsicht) (nichtUnverzueglichErlegt : Bool) : Ausgang :=
  match aufforderungNachHemmung hemmungBeendet (decide (0 < faelligerBetrag .geldstrafe rechtskraeftig betragCent n)) with
  | .besteht => zahlungsaufforderung .geldstrafe rechtskraeftig betragCent n nichtUnverzueglichErlegt
  | a => a

/-- Beispiele zu Abs 5, beidseitig: Hemmung beendet und Strafe zu vollziehen: Aufforderung; Hemmung nicht beendet oder nichts zu vollziehen: nichts. Geldstrafe 1000 Cent: unbedingt, gänzlich bedingt nachgesehen (nichts fällig), nicht rechtskräftig (nichts fällig), schon erlegt (keine Zahlungsaufforderung nach § 409). -/
theorem aufforderung_beispiele :
    aufforderungNachHemmung true true = .besteht ∧ aufforderungNachHemmung false true = .nichtGeregelt ∧
    aufforderungNachHemmung true false = .nichtGeregelt ∧ aufforderungNachHemmung false false = .nichtGeregelt := by
  decide

/-- Beispiele zur Brücke (§ 409 Abs 1): Unbedingte Geldstrafe nach beendeter Hemmung: Aufforderung; Hemmung noch nicht beendet, gänzlich bedingt nachgesehen, nicht rechtskräftig oder schon erlegt: keine. -/
theorem aufforderung_geldstrafe_beispiele :
    aufforderungGeldstrafeNachHemmung true true 1000 .keine true = .besteht ∧
    aufforderungGeldstrafeNachHemmung false true 1000 .keine true = .nichtGeregelt ∧
    aufforderungGeldstrafeNachHemmung true true 1000 .gaenzlich true = .nichtGeregelt ∧
    aufforderungGeldstrafeNachHemmung true false 1000 .keine true = .nichtGeregelt ∧
    aufforderungGeldstrafeNachHemmung true true 1000 .keine false = .nichtGeregelt ∧
    aufforderungGeldstrafeNachHemmung true true 1000 (.teilweise 300) true = .besteht ∧
    aufforderungGeldstrafeNachHemmung true true 1000 (.teilweise 0) true = .nichtGeregelt ∧
    aufforderungGeldstrafeNachHemmung true true 1 .keine true = .besteht ∧
    aufforderungGeldstrafeNachHemmung true true 1000 (.teilweise 1) true = .besteht := by
  decide

/-- § 510 Abs 6: Der Verurteilte kann auch vor Beendigung der Hemmung die Freiheitsstrafe antreten oder die Geldstrafe zahlen (Befugnis, kein ‚nur‘): Solange die Hemmung wirkt, besteht die Befugnis; ist die Hemmung beendet, gilt Abs 5 (die Aufforderung), Abs 6 sagt dazu nichts (`nichtGeregelt`); ob die Hemmung wirkt, ist offen oder entschieden (Wertung, etwa aus ‚hemmungWirkt‘).
    @key p510/abs6 -/
def vorzeitigerAntritt (hemmungWirkt : Wertung) : Ausgang :=
  match hemmungWirkt with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zu Abs 6: Wirkt die Hemmung, besteht die Befugnis; wirkt sie nicht (mehr), ist Abs 6 nicht anwendbar; offen bleibt offen. -/
theorem vorzeitiger_antritt_beispiele :
    vorzeitigerAntritt .ja = .besteht ∧ vorzeitigerAntritt .nein = .nichtGeregelt ∧ vorzeitigerAntritt .offen = .offen := by
  decide

/-- Brücke: Die Befugnis zum vorzeitigen Antritt folgt der Hemmung in der Zeit: Am Tag der Anordnung besteht sie, nach dem Ende der Höchstdauer nicht mehr (Beispielhemmung). -/
theorem vorzeitiger_antritt_folgt_hemmung :
    vorzeitigerAntritt (hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 2 1)) = .besteht ∧
    vorzeitigerAntritt (hemmungWirkt (argKalender .offen) beispielHemmung (tagNr 2026 8 13)) = .nichtGeregelt := by
  decide

/-! ## § 512: Gleichstellung und Zuständigkeit -/

/-- Ein Gnadenerweis: gemildert, umgewandelt oder ein anderer. -/
inductive Gnadenerweis where
  | gemildert
  | umgewandelt
  | anderer
  deriving DecidableEq, Repr

/-- § 512 Abs 1 mit RS0125116: Gnadenweise gemilderte oder umgewandelte Strafen stehen den gerichtlich ausgesprochenen gleich (`besteht`), so, als hätte sie das ursprüngliche Gericht so ausgesprochen. Ob die Strafe innerhalb der materiellrechtlichen Vorgaben (des Strafrahmens) liegt, ist unerheblich (‚ohne Bindung an materiellrechtliche Vorgaben‘); darum hat die Funktion dafür keine Eingabe. Andere Gnadenerweise nennt der Text nicht (`nichtGeregelt`).
    @key p512/abs1 -/
def gnadenstrafeGleichgestellt (e : Gnadenerweis) : Ausgang :=
  match e with
  | .gemildert => .besteht
  | .umgewandelt => .besteht
  | .anderer => .nichtGeregelt

/-- Beispiele zu Abs 1: Gemildert und umgewandelt stehen gleich; ein anderer Gnadenerweis ist nicht geregelt. -/
theorem gleichstellung_beispiele :
    gnadenstrafeGleichgestellt .gemildert = .besteht ∧ gnadenstrafeGleichgestellt .umgewandelt = .besteht ∧
    gnadenstrafeGleichgestellt .anderer = .nichtGeregelt := by
  decide

/-- Das Organ eines Gerichts, dem eine Verfügung zukommt: der Vorsitzende (Einzelrichter) oder ein anderes Organ. -/
inductive Gerichtsorgan where
  | vorsitzenderOderEinzelrichter
  | anderes
  deriving DecidableEq, Repr

/-- Das Gericht, bei dem die Verfügung liegt: das Gericht, das in erster Instanz erkannt hat, oder ein anderes. -/
inductive Gericht where
  | erkennendesGerichtErsterInstanz
  | anderes
  deriving DecidableEq, Repr

/-- § 512 Abs 2 mit RS0091984: Die Anordnung des Vollzuges gnadenweise geänderter Strafen und die sonst auf Grund einer Begnadigung oder einer Hemmung zu treffenden Verfügungen kommen dem Vorsitzenden (Einzelrichter) des Gerichts zu, das in erster Instanz erkannt hat (`besteht`); für ein anderes Gericht oder ein anderes Organ sagt der Text nichts (`nichtGeregelt`, kein ‚nur‘).
    @key p512/abs2 -/
def verfuegungZustaendig (organ : Gerichtsorgan) (gericht : Gericht) : Ausgang :=
  match organ, gericht with
  | .vorsitzenderOderEinzelrichter, .erkennendesGerichtErsterInstanz => .besteht
  | _, _ => .nichtGeregelt

/-- Beispiele zu Abs 2: Nur die Kombination Vorsitzender (Einzelrichter) und erkennendes Gericht erster Instanz ist als zuständig genannt; alle anderen sind nicht geregelt. -/
theorem verfuegung_beispiele :
    verfuegungZustaendig .vorsitzenderOderEinzelrichter .erkennendesGerichtErsterInstanz = .besteht ∧
    verfuegungZustaendig .vorsitzenderOderEinzelrichter .anderes = .nichtGeregelt ∧
    verfuegungZustaendig .anderes .erkennendesGerichtErsterInstanz = .nichtGeregelt ∧
    verfuegungZustaendig .anderes .anderes = .nichtGeregelt := by
  decide

/-- Rechtsprechung (RS0091984) zu § 512 Abs 2: Die endgültige Strafnachsicht nach einer gnadenweise gewährten bedingten Strafnachsicht setzt voraus, dass der Widerruf unterblieben ist (notwendige Bedingung, ‚Voraussetzung ist‘): Ist es zum Widerrufsbeschluss gekommen, verletzt die endgültige Nachsicht die Rechtskraft (`ausgeschlossen`); ist der Widerruf unterblieben, folgt daraus allein nichts (`nichtGeregelt`: der Rechtssatz nennt keine weiteren Voraussetzungen und sagt nicht, dass die Nachsicht dann ergehen muss).
    * Rechtsprechung zu § 512. -/
def endgueltigeNachsichtNachGnade (widerrufsbeschlussErgangen : Bool) : Ausgang :=
  if widerrufsbeschlussErgangen then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu RS0091984, beidseitig: Nach dem Widerrufsbeschluss ist die endgültige Nachsicht ausgeschlossen; ohne Widerruf bleibt es bei nicht geregelt (keine Pflicht zur Nachsicht aus dem Rechtssatz). -/
theorem endgueltige_nachsicht_beispiele :
    endgueltigeNachsichtNachGnade true = .ausgeschlossen ∧ endgueltigeNachsichtNachGnade false = .nichtGeregelt := by
  decide

/-! ## § 513: AVG und Einsicht -/

/-- Welche Aktenteile der Verurteilte einsehen will: die Ergebnisse der Erhebungen oder weitergehende Teile (etwa behördeninterne Überlegungen zur Entscheidungsfindung). -/
inductive Aktenteil where
  | ergebnisseDerErhebungen
  | weitergehend
  deriving DecidableEq, Repr

/-- § 513 Satz 2 mit RS0125118: Dem Verurteilten ist auf Verlangen Einsicht in die Ergebnisse der Erhebungen zu gewähren (`besteht`, wenn er es verlangt; sonst `nichtGeregelt`); in weitergehende Aktenteile steht ihm keine Einsicht zu (`ausgeschlossen`, Rechtssatz).
    @key p513/t1/satz2 -/
def einsichtImGnadenverfahren (teil : Aktenteil) (verlangt : Bool) : Ausgang :=
  match teil with
  | .ergebnisseDerErhebungen => if verlangt then .besteht else .nichtGeregelt
  | .weitergehend => .ausgeschlossen

/-- Beispiele zu § 513 Satz 2, beidseitig: Ergebnisse der Erhebungen auf Verlangen: Einsicht; ohne Verlangen: nicht geregelt; weitergehende Teile: nie. -/
theorem einsicht_beispiele :
    einsichtImGnadenverfahren .ergebnisseDerErhebungen true = .besteht ∧
    einsichtImGnadenverfahren .ergebnisseDerErhebungen false = .nichtGeregelt ∧
    einsichtImGnadenverfahren .weitergehend true = .ausgeschlossen ∧
    einsichtImGnadenverfahren .weitergehend false = .ausgeschlossen := by
  decide

/-- Welche Bestimmung des AVG angewendet werden soll: die Akteneinsicht nach § 17 AVG oder eine andere. -/
inductive AvgBestimmung where
  | paragraph17
  | andere
  deriving DecidableEq, Repr

/-- § 513 Satz 1 mit RS0125118: Bei den Erhebungen im Gnadenverfahren sind die Bestimmungen des AVG ‚sinngemäß‘ anzuwenden. Die Akteneinsicht nach § 17 AVG ist davon ausgenommen (RS0125118: Einsicht gibt es nur in die Ergebnisse der Erhebungen nach Satz 2, `einsichtImGnadenverfahren`): § 17 ist im Gnadenverfahren nicht anzuwenden (ausgeschlossen). Eine andere AVG-Bestimmung gilt, wenn es sich um eine Erhebung im Gnadenverfahren handelt und sie sinngemäß passt (Wertung); sonst sagt der Text nichts (nicht geregelt).
    @key p513/t1/satz1 -/
def avgAnwendbar (erhebungImGnadenverfahren : Bool) (bestimmung : AvgBestimmung) (sinngemaessPasst : Wertung) : Ausgang :=
  if erhebungImGnadenverfahren then
    (match bestimmung with
      | .paragraph17 => .ausgeschlossen
      | .andere =>
        (match sinngemaessPasst with
          | .ja => .besteht
          | .nein => .nichtGeregelt
          | .offen => .offen))
  else .nichtGeregelt

/-- Beispiele zu Satz 1: Eine Erhebung im Gnadenverfahren mit passender AVG-Bestimmung: anwendbar; unpassend: nicht geregelt; offen bleibt offen; § 17 AVG ist nicht anzuwenden; außerhalb von Erhebungen im Gnadenverfahren sagt § 513 nichts. -/
theorem avg_beispiele :
    avgAnwendbar true .andere .ja = .besteht ∧ avgAnwendbar true .andere .nein = .nichtGeregelt ∧
    avgAnwendbar true .andere .offen = .offen ∧ avgAnwendbar true .paragraph17 .ja = .ausgeschlossen ∧
    avgAnwendbar false .andere .ja = .nichtGeregelt ∧ avgAnwendbar false .paragraph17 .ja = .nichtGeregelt := by
  decide

/-- Beide Funktionen zur AVG-Akteneinsicht sagen dasselbe (RS0125118): Im Gnadenverfahren ist § 17 AVG nie anzuwenden, wie immer er passt, und in weitergehende Aktenteile gibt es nie Einsicht, mit oder ohne Verlangen. -/
theorem paragraph17_und_einsicht_stimmen_ueberein (passt : Wertung) (verlangt : Bool) :
    avgAnwendbar true .paragraph17 passt = .ausgeschlossen ∧ einsichtImGnadenverfahren .weitergehend verlangt = .ausgeschlossen :=
  ⟨rfl, rfl⟩

end AustrianLawLean.StPO.Gnadenverfahren
