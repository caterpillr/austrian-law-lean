import AustrianLawLean.StPO.AbstimmungWahrspruch
import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.FragenFestsetzung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Verbesserung des Wahrspruchs der Geschworenen (§§ 332, 333 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 332 (`NOR12036968`), § 333 (`NOR12036969`).

Das Modul rechnet, **wie der Wahrspruch dem Schwurgerichtshof übergeben, verlesen und gegebenenfalls zur Verbesserung zurückgegeben wird** (§ 332 Abs 1 bis 3: Beratungszimmer, Übergabe der unterschriebenen Aufzeichnung und der Niederschrift, Unterzeichnung und Verlesung, kein Abgehen von der Meinung in der Regel; Abs 4: der Verbesserungsauftrag bei behaupteten Missverständnissen und bei den vier Mängeln des Wahrspruchs; Abs 5: Wiedereröffnung der Verhandlung und Verfahren nach § 310 Abs 3 und 4; Abs 6: Anschluss des Protokolls, des ursprünglichen Wahrspruchs und der Niederschrift; § 333: die Eröffnung des Vorsitzenden, wozu die Geschworenen berechtigt sind, und die zwei Ausfertigungen). Die Nichtigkeitsfolgen rechnen die Brücken zu `RechtsmittelGeschworenengericht.z9Nichtigkeit345` und `RechtsmittelGeschworenengericht.z10Grund345`; die Wiedereröffnung führt über `FragenFestsetzung.neufassungBeiStattgabe` und `FragenFestsetzung.ausfertigungenFuerGeschworene` zu § 310 Abs 3 und 4. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 332 StPO:**
  * § 332 Abs 1: „Der Schwurgerichtshof begibt sich darauf mit dem Schriftführer, dem Ankläger und dem Verteidiger in das Beratungszimmer der Geschworenen.“
  * § 332 Abs 2 Satz 1: „Der Obmann der Geschworenen übergibt eine von ihm unterschriebene Aufzeichnung des Wahrspruches und der im § 331 Abs. 3 bezeichneten Niederschrift dem Vorsitzenden.“
  * § 332 Abs 2 Satz 2: „Dieser unterzeichnet sie, läßt sie vom Schriftführer vorlesen und von ihm mitfertigen.“
  * § 332 Abs 3: „Nach der Verlesung kann in der Regel kein Geschworener von seiner Meinung abgehen.“
  * § 332 Abs 4: „Wird jedoch von einem oder mehreren Geschworenen behauptet, daß bei der Abstimmung ein Mißverständnis unterlaufen sei, oder kommt der Schwurgerichtshof nach Anhörung des Anklägers und des Verteidigers zu der Überzeugung, daß der Wahrspruch der Geschworenen undeutlich, unvollständig oder in sich widersprechend ist oder mit dem Inhalte der im § 331 Abs. 3 bezeichneten Niederschrift in Widerspruch steht, so trägt er den Geschworenen die Verbesserung des Wahrspruches auf.“
  * § 332 Abs 5: „Hält in einem solchen Falle der Schwurgerichtshof eine Änderung oder Ergänzung der Fragen für wünschenswert oder wird eine solche vom Ankläger oder vom Verteidiger beantragt, so ist die Verhandlung wieder zu eröffnen und nach Vorschrift des § 310 Abs. 3 und 4 zu verfahren.“
  * § 332 Abs 6: „Das über die Beratung des Schwurgerichtshofes (Abs. 4 und 5) aufgenommene Protokoll und der ursprüngliche Wahrspruch und die im § 331 Abs. 3 bezeichnete Niederschrift sind dem Hauptverhandlungsprotokoll anzuschließen.“
* **§ 333 StPO:**
  * § 333 Satz 1: „Hält der Schwurgerichtshof eine Verbesserung des Wahrspruches für erforderlich oder ist in diesem Fall auch die Fragestellung geändert oder ergänzt worden, so eröffnet der Vorsitzende den Geschworenen, daß sie nur zur Änderung der beanstandeten Antworten (§ 332 Abs. 4) und zur Beantwortung der neu oder in geänderter Fassung vorgelegten Fragen (§ 332 Abs. 5) berechtigt sind.“
  * § 333 Satz 2: „Die neuen oder geänderten Fragen sind dem Obmanne der Geschworenen in zwei Ausfertigungen zu übergeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 332: 23 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 13 nicht gelesen); § 333: 0 Treffer. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100762** (`ECLI:AT:OGH0002:1972:RS0100762`, 13Os81/72; 11Os36/15a (11Os70/15a); 2015-08-11; zu § 332): »1) Nötigenfalls hat der Vorsitzende für die Einhaltung der Vorschrift des § 331 Abs 3 StPO durch den Obmann der Geschwornen zu sorgen, und diesem die (ergänzende) Angabe der (etwa fehlenden) Erwägungen in der bezüglichen Niederschrift aufzutragen, von denen die Mehrheit der Geschwornen bei der Beantwortung der einzelnen Fragen ausging. 2) Die Bejahung des Schuldausschließungsgrundes nach § 2 lit b StG im Wahrspruch einerseits und die hiefür andererseits in der Niederschrift nach § 331 Abs 3 StPO angegebene Erwägung, "die Angeklagte sei (schon) durch ihre Vernehmung und durch die (bereits erlittene) Untersuchungshaft bestraft", begründet einen echten Widerspruch im Sinne des letzten Falles des § 332 Abs 4 StPO, der die Einleitung des Moniturverfahrens rechtfertigt.« Gerechnet in `ergaenzungDerErwaegungenAufzutragen` (nur der erste Teil; der zweite Teil zum Schuldausschließungsgrund nach § 2 lit b StG der früheren Fassung ist nicht übernommen, er enthält keine Regel zur heutigen Rechtslage).
* **OGH RS0101159** (`ECLI:AT:OGH0002:1993:RS0101159`, 15Os10/93; 14Os186/95; 11Os106/06g; 15Os124/12t; 2012-11-21; zu § 332): »Der Widerspruch muß sich aus der Vergleichung der Antworten der Geschworenen insgesamt auf die einzelnen Fragen ergeben, darf aber nicht aus der Vergleichung der Zahl der Stimmen hergeleitet werden, die diesen Antworten zugrunde liegen.« Gerechnet in `widerspruchAusDemVergleichDerAntworten`.
* **OGH RS0101190** (`ECLI:AT:OGH0002:1980:RS0101190`, 10Os43/80; 15Os159/04; 12Os119/07b; 11Os103/11y; 15Os23/24g; 11Os120/25v; 2026-01-13; zu § 332): »Die Geltendmachung des Nichtigkeitsgrundes nach § 345 Abs 1 Z 10 StPO setzt die Behauptung eines Missverständnisses bei der Abstimmung durch zumindest einen Geschwornen voraus, widrigenfalls eine angebliche Mangelhaftigkeit des Wahrspruches ausschließlich nach § 345 Abs 1 Z 9 StPO gerügt werden kann.« Gerechnet in `z10VoraussetzungenNachRechtsprechung`.
* **OGH RS0101195** (`ECLI:AT:OGH0002:1971:RS0101195`, 12Os16/71; 12Os128/72; 13Os84/73; 13Os115/73; 12Os8/76; 13Os31/77; 12Os65/78; 13Os106/83; 11Os105/89; 14Os94/93; 12Os73/97; 13Os67/91; 13Os80/13h; 12Os112/14h; 13Os34/16y (13Os35/16w); 13Os16/16a; 12Os109/17x; 13Os14/23t; 15Os75/24d; 2024-09-04; zu § 332): »Ein Mangel des Wahrspruchs im Sinne des Nichtigkeitsgrundes des § 345 Abs 1 Z 9 StPO liegt nur dann vor, wenn der Wahrspruch zufolge seiner Undeutlichkeit, seiner Unvollständigkeit oder seines inneren Widerspruchs überhaupt kein verläßliches Bild von der Meinung der Geschwornen abgibt und damit als Basis für ein Urteil unbrauchbar ist.« Gerechnet in `z9WegenUnterbliebenerVerbesserung`.
* **OGH RS0101212** (`ECLI:AT:OGH0002:1974:RS0101212`, 13Os144/74; 10Os43/80; 12Os26/81; 9Os201/82; 13Os101/84; 13Os187/86; 15Os163/87; 11Os26/94; 13Os169/99; 11Os79/03; 11Os120/25v; 2026-01-13; zu § 332): »Steht der Inhalt der Niederschrift der Geschworenen in einem gewissen Widerspruch zum Wahrspruch, ist der Schwurgerichtshof verpflichtet, den Geschworenen eine Verbesserung des Wahrspruches aufzutragen. Die Unterlassung eines solchen Verbesserungsauftrages steht aber nur bei Behauptung eines Mißverständnisses (§ 345 Abs 1 Z 10 StPO) oder bei Undeutlichkeit, Unvollständigkeit und innerem Widerspruch des Wahrspruchs (§ 345 Abs 1 Z 9 StPO), nicht aber bei einem Widerspruch zwischen Wahrspruch und Niederschrift unter Nichtigkeitssanktion.« Gerechnet in `RuegeGrund` und `nichtigkeitWegenUnterlassenemAuftrag`.
* **OGH RS0116945** (`ECLI:AT:OGH0002:2002:RS0116945`, 11Os127/02; 12Os60/12h; 11Os36/15a (11Os70/15a); 11Os12/16y; 15Os18/17m (15Os19/17h); 2017-04-05; zu § 332): »Das Moniturverfahren zählt nicht zur Hauptverhandlung. Es bedeutet daher keinen nichtigkeitsbegründenden Ausschluss der Öffentlichkeit, wenn die Verkündung der Entscheidung des Schwurgerichtshofes über einen im Moniturverfahren gestellten und nicht auf eine Änderung oder Ergänzung der Fragen an die Geschworenen (§ 332 Abs 5 StPO) abzielenden Antrag der Verteidigung im Beratungszimmer erfolgt.« Gerechnet in `oeffentlichkeitsausschlussImMoniturverfahren`.
* **OGH RS0121340** (`ECLI:AT:OGH0002:2006:RS0121340`, 13Os62/06a; 13Os85/18a; 11Os82/24d; 2024-09-24; zu § 332): »Wird trotz undeutlicher oder widersprüchlicher Feststellungen oder fehlender Antworten zu entscheidenden Tatsachen den Geschworenen die Verbesserung des (solcherart mangelhaften) Wahrspruches nicht nach § 332 Abs 4 StPO aufgetragen, oder blieb der Auftrag ohne Erfolg, liegt Nichtigkeit aus Z 9 vor. Eine Änderung des Wahrspruchs durch den Obmann ohne Beratung mit den übrigen Geschworenen und Abstimmung ist unbeachtlich.« Gerechnet in `z9WegenUnterbliebenerVerbesserung` und `aenderungDurchDenObmannWirksam`.
* **OGH RS0131377** (`ECLI:AT:OGH0002:2017:RS0131377`, 15Os18/17m (15Os19/17h); 2017-04-05; zu § 332): »Weil das Moniturverfahren nicht zur Hauptverhandlung zählt, ist der Verlauf desselben nicht Gegenstand des nach § 271 Abs 1 StPO über die Hauptverhandlung aufzunehmenden Protokolls, für das (allein) gemäß § 271 Abs 7 StPO eine beschlussförmige und mit Beschwerde bekämpfbare Berichtigung vorgesehen ist, sondern des über das Moniturverfahren gesondert aufzunehmenden Protokolls nach § 332 Abs 6 StPO.« Gerechnet in `berichtigungNachParagraph271Abs7`.
* **OGH RS0131379** (`ECLI:AT:OGH0002:2017:RS0131379`, 15Os18/17m (15Os19/17h); 2017-04-05; zu § 332): »Ein Widerspruch iSd § 345 Abs 1 Z 10 StPO muss einer ausdrücklichen und unmissverständlichen Verwahrung gegen die Durchführung eines Moniturverfahrens entsprechen.« Gerechnet in `z10VoraussetzungenNachRechtsprechung`.

Gelesen und nicht übernommen:
* RS0118017 (OGH, zu § 331): In `StPO.AbstimmungWahrspruch.niederschriftAlsAnfechtungsgegenstand` gerechnet (zu § 331); hier nur als Verweis geführt.

## Spannungen

### Widerspruch im Wahrspruch: aus dem Vergleich der Antworten, nicht der Stimmenzahlen (RS0101159)
**Art:** Einschränkung

**Wortlaut:** § 332 Abs 4: „der Wahrspruch der Geschworenen undeutlich, unvollständig oder in sich widersprechend ist“ (NOR12036968)

**Rechtsprechung:** OGH RS0101159 (`ECLI:AT:OGH0002:1993:RS0101159`), zuletzt 2012-11-21: »Der Widerspruch muß sich aus der Vergleichung der Antworten der Geschworenen insgesamt auf die einzelnen Fragen ergeben, darf aber nicht aus der Vergleichung der Zahl der Stimmen hergeleitet werden, die diesen Antworten zugrunde liegen.«

**Modell:** Der Wortlaut nennt den inneren Widerspruch ohne Eingrenzung. Das Modell rechnet `widerspruchAusDemVergleichDerAntworten` mit der Herleitung als Eingabe: Aus der Stimmenzahl hergeleitet liegt er nicht vor (Verbot); aus dem Vergleich der Antworten hergeleitet muss der Vergleich einen Widerspruch ergeben („muss sich ergeben“: notwendige Bedingung, kein Fall von ‚besteht‘).

### Unterlassener Verbesserungsauftrag bei Widerspruch zur Niederschrift: keine Nichtigkeit (RS0101212)
**Art:** Einschränkung

**Wortlaut:** § 332 Abs 4: „oder mit dem Inhalte der im § 331 Abs. 3 bezeichneten Niederschrift in Widerspruch steht, so trägt er den Geschworenen die Verbesserung des Wahrspruches auf“ (NOR12036968)

**Rechtsprechung:** OGH RS0101212 (`ECLI:AT:OGH0002:1974:RS0101212`), zuletzt 2026-01-13: »Die Unterlassung eines solchen Verbesserungsauftrages steht aber nur bei Behauptung eines Mißverständnisses (§ 345 Abs 1 Z 10 StPO) oder bei Undeutlichkeit, Unvollständigkeit und innerem Widerspruch des Wahrspruchs (§ 345 Abs 1 Z 9 StPO), nicht aber bei einem Widerspruch zwischen Wahrspruch und Niederschrift unter Nichtigkeitssanktion.«

**Modell:** Der Wortlaut verpflichtet zum Auftrag auch beim Widerspruch zur Niederschrift, sagt aber nicht, dass die Unterlassung nur in den beiden anderen Fällen Nichtigkeit begründet. Das Modell rechnet `nichtigkeitWegenUnterlassenemAuftrag`: Beim Widerspruch zur Niederschrift allein ist die Nichtigkeit ausgeschlossen; bei der Behauptung eines Missverständnisses und beim Mangel des Wahrspruchs sagt der Rechtssatz nichts weiter. Die Rechnung der Z 9 folgt aus `z9WegenUnterbliebenerVerbesserung` (RS0121340).

### Z 10: Behauptung durch zumindest einen Geschworenen und ausdrückliche Verwahrung (RS0101190, RS0131379)
**Art:** Einschränkung

**Wortlaut:** § 345 Abs 1 Z 10: „wenn der Schwurgerichtshof den Geschworenen die Verbesserung des Wahrspruches gegen den Widerspruch des Beschwerdeführers mit Unrecht aufgetragen“ (NOR40267196)

**Rechtsprechung:** OGH RS0131379 (`ECLI:AT:OGH0002:2017:RS0131379`), 2017-04-05: »Ein Widerspruch iSd § 345 Abs 1 Z 10 StPO muss einer ausdrücklichen und unmissverständlichen Verwahrung gegen die Durchführung eines Moniturverfahrens entsprechen.«

**Modell:** Der Wortlaut nennt „den Widerspruch des Beschwerdeführers“ und das behauptete Missverständnis nicht näher. Das Modell rechnet `z10VoraussetzungenNachRechtsprechung`: Der erste Fall (gegen den Widerspruch aufgetragen) geht in die Rechnung nur ein, wenn die Verwahrung ausdrücklich und unmissverständlich war; der zweite (Missverständnis) nur, wenn zumindest ein Geschworener es behauptet hat (sonst nur Z 9). Die Wirkung rechnet `RechtsmittelGeschworenengericht.z10Grund345`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Zwei Ausfertigungen“ in § 333 Satz 2 und „mindestens zwei“ in § 310 Abs 4:** Der Wortlaut des § 333 nennt genau zwei Ausfertigungen; § 310 Abs 4, auf den § 332 Abs 5 verweist, verlangt mindestens zwei. Das Modell rechnet für § 333 genau zwei (`ausfertigungenAnDenObmann`): weniger als zwei sind eine Verletzung, mehr als zwei sagt der Wortlaut nicht; für § 332 Abs 5 gilt die Rechnung des § 310 Abs 4 (`ausfertigungenNachParagraph332Abs5`).
* **„In der Regel“ in § 332 Abs 3:** Die Ausnahmen regelt Abs 4; das Modell rechnet das Abgehen nach der Verlesung nur dann als ausgeschlossen, wenn kein Ausnahmefall nach Abs 4 vorliegt und keine weitere Ausnahme von der Regel anzunehmen ist (`abgehenVonDerMeinung` mit der Wertung ‚weitere Ausnahme von der Regel‘ als Eingabe, `offen` bleibt `offen`); „in der Regel“ lässt weitere Ausnahmen zu, der Text nennt keine.
* **Überzeugung des Schwurgerichtshofs in Abs 4:** Dass der Wahrspruch undeutlich, unvollständig oder widersprüchlich ist, ist eine Wertung des Gerichts nach Anhörung beider Seiten; die Wertung ist Eingabe (`verbesserungAufzutragen`).

## Befunde

* **Übergabe und Verlesung (`verbesserung_332_333_beispiele`):** Das Beratungszimmer mit allen vier Beteiligten, die Übergabe der unterschriebenen Stücke, Unterzeichnung und Verlesung, kein Abgehen von der Meinung nach der Verlesung außer im Ausnahmefall.
* **Verbesserungsauftrag und Nichtigkeit (`verbesserung_332_333_beispiele`):** Der Auftrag bei behauptetem Missverständnis oder bei einem der vier Mängel nach Anhörung; kein Widerspruch aus bloßen Stimmenzahlen; Z 9 bei unterbliebener oder erfolgloser Verbesserung; Z 10 nur mit Verwahrung oder behauptetem Missverständnis; beim Widerspruch zur Niederschrift allein keine Nichtigkeit; Änderung durch den Obmann ohne Beratung unbeachtlich.
* **Wiedereröffnung und Protokoll (`verbesserung_332_333_beispiele`):** Wiedereröffnung bei Verbesserungsauftrag und einem der beiden Anlässe, Neufassung und Ausfertigungen nach § 310 Abs 3 und 4, Anschluss der drei Stücke an das Hauptverhandlungsprotokoll; das Moniturverfahren zählt nicht zur Hauptverhandlung (keine Öffentlichkeitsrüge bei Verkündung im Beratungszimmer, keine Protokollberichtigung nach § 271 Abs 7).
* **Eröffnung des Vorsitzenden (`verbesserung_332_333_beispiele`):** Die Geschworenen dürfen nur beanstandete Antworten ändern und neue oder geänderte Fragen beantworten; zwei Ausfertigungen an den Obmann.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Rechnung zu § 332 Abs 5 und zu § 333 Satz 2 nimmt die Pflichten des § 310 Abs 3 und 4 über die Brücken wörtlich mit.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 74 Mutanten, 74 gültig, 73 getötet, 1 überlebt, 0 ungültig. Der eine Überlebende vertauscht in `verbesserungAufzutragen` nur Operanden von `Wertung.oder` (kommutativ, gleichwertig). Sätze ohne brechenden Mutanten: `widerspruch_herleitung_unabhaengig` (∀-Satz über `widerspruchAusDemVergleichDerAntworten`; die Definition ist durch `abgehen_widerspruch_332_beispiele` gebunden und hat keinen gültigen Mutanten). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `widerspruchAusDemVergleichDerAntworten`, `nichtigkeitWegenUnterlassenemAuftrag`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 332, 333 StPO, OGH RS0100762, RS0101159, RS0101190, RS0101195, RS0101212, RS0116945, RS0121340, RS0131377, RS0131379 | `verbesserung_332_333_beispiele`, `abgehen_widerspruch_332_beispiele`, `widerspruch_herleitung_unabhaengig`

namespace AustrianLawLean.StPO.VerbesserungWahrspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.FragenFestsetzung (neufassungBeiStattgabe ausfertigungenFuerGeschworene)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (z9Nichtigkeit345 z10Grund345)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 332 Abs 1 bis 3: Beratungszimmer, Übergabe, Verlesung -/

/-- § 332 Abs 1: Der Schwurgerichtshof begibt sich darauf mit dem Schriftführer, dem Ankläger und dem Verteidiger in das Beratungszimmer der Geschworenen. Die Vorschrift ist erfüllt (`besteht`), wenn alle vier
    Beteiligten (Schwurgerichtshof, Schriftführer, Ankläger, Verteidiger) sich hineinbegeben; sonst verletzt (`ausgeschlossen`).
    * @key p332/abs1 -/
def begebenInsBeratungszimmer (schwurgerichtshof schriftfuehrer anklaeger verteidiger : Bool) : Ausgang :=
  if schwurgerichtshof && schriftfuehrer && anklaeger && verteidiger then .besteht else .ausgeschlossen

/-- § 332 Abs 2 Satz 1: Der Obmann der Geschworenen übergibt eine von ihm unterschriebene Aufzeichnung des Wahrspruchs und der in § 331 Abs 3 bezeichneten Niederschrift dem Vorsitzenden. Erfüllt (`besteht`), wenn
    Aufzeichnung und Niederschrift vom Obmann unterschrieben dem Vorsitzenden übergeben werden; sonst verletzt (`ausgeschlossen`).
    * @key p332/abs2/satz1 -/
def uebergabeAnDenVorsitzenden (aufzeichnungVomObmannUnterschrieben niederschriftVomObmannUnterschrieben anDenVorsitzenden : Bool) : Ausgang :=
  if aufzeichnungVomObmannUnterschrieben && niederschriftVomObmannUnterschrieben && anDenVorsitzenden then .besteht else .ausgeschlossen

/-- § 332 Abs 2 Satz 2: Der Vorsitzende unterzeichnet sie, lässt sie vom Schriftführer vorlesen und von ihm mitfertigen. Erfüllt (`besteht`), wenn der Vorsitzende unterzeichnet, der Schriftführer vorliest und mitfertigt;
    sonst verletzt (`ausgeschlossen`).
    * @key p332/abs2/satz2 -/
def unterzeichnungUndVerlesung (vorsitzenderUnterzeichnet schriftfuehrerLiest schriftfuehrerFertigtMit : Bool) : Ausgang :=
  if vorsitzenderUnterzeichnet && schriftfuehrerLiest && schriftfuehrerFertigtMit then .besteht else .ausgeschlossen

/-- § 332 Abs 3: Nach der Verlesung kann „in der Regel“ kein Geschworener von seiner Meinung abgehen. Vor der Verlesung und im Ausnahmefall des Abs 4 sagt der Satz nichts (`nichtGeregelt`). Nach der Verlesung ohne
    Ausnahmefall nach Abs 4 ist das Abgehen `ausgeschlossen`, wenn es keine weitere Ausnahme von der Regel gibt: Ob der Fall eine weitere Ausnahme ist, lässt „in der Regel“ offen und ist die Wertung
    ‚weitere Ausnahme von der Regel‘ (Eingabe; `ja` sagt nichts, `nein` ist `ausgeschlossen`, `offen` bleibt `offen`).
    * @key p332/abs3 -/
def abgehenVonDerMeinung (verlesungErfolgt ausnahmefallNachAbs4 : Bool) (weitereAusnahmeVonDerRegel : Wertung) : Ausgang :=
  if verlesungErfolgt && !ausnahmefallNachAbs4 then vonWertungVerbot (Wertung.nicht weitereAusnahmeVonDerRegel) else .nichtGeregelt

/-! ## § 332 Abs 4: Der Verbesserungsauftrag -/

/-- § 332 Abs 4: Wird von einem oder mehreren Geschworenen behauptet, dass bei der Abstimmung ein Missverständnis unterlaufen sei, oder kommt der Schwurgerichtshof nach Anhörung des Anklägers und des Verteidigers
    zu der Überzeugung, dass der Wahrspruch undeutlich, unvollständig oder in sich widersprechend ist oder mit dem Inhalt der Niederschrift nach § 331 Abs 3 in Widerspruch steht, so trägt er den Geschworenen die
    Verbesserung auf. Der Auftrag ist zu erteilen (`besteht`), wenn die Behauptung eines Missverständnisses vorliegt oder wenn nach Anhörung beider Seiten der Schwurgerichtshof einen der vier Mängel annimmt (jeder
    Fall für sich hinreichend, verneint sagt der Satz nichts, `nichtGeregelt`; offen bleibt `offen`). Die Überzeugung des Gerichts von den Mängeln ist als Wertung eingegeben.
    * @key p332/abs4 -/
def verbesserungAufzutragen (missverstaendnisBehauptet anklaegerUndVerteidigerAngehoert : Bool)
    (undeutlich unvollstaendig widersprechend widerspruchZurNiederschrift : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (Wertung.ofBool missverstaendnisBehauptet)
      (Wertung.und (Wertung.ofBool anklaegerUndVerteidigerAngehoert)
        (Wertung.oder (Wertung.oder undeutlich unvollstaendig) (Wertung.oder widersprechend widerspruchZurNiederschrift))))

/-- Woraus der Widerspruch des Wahrspruchs (§ 332 Abs 4) hergeleitet wird. -/
inductive HerleitungDesWiderspruchs where
  /-- Aus der Vergleichung der Antworten der Geschworenen insgesamt auf die einzelnen Fragen. -/
  | ausVergleichDerAntworten
  /-- Aus der Vergleichung der Zahl der Stimmen, die den Antworten zugrunde liegen. -/
  | ausStimmenzahlen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101159) zu § 332: Der Widerspruch muss sich aus der Vergleichung der Antworten der Geschworenen insgesamt auf die einzelnen Fragen ergeben, darf aber nicht aus der Vergleichung der Zahl der
    Stimmen hergeleitet werden, die diesen Antworten zugrunde liegen. „Muss sich ergeben“ ist eine notwendige Bedingung: Wird der Widerspruch aus dem Vergleich der Antworten hergeleitet, ergibt aber der Vergleich
    keinen Widerspruch (`nein`), ist er `ausgeschlossen`; ergibt er einen (`ja`), sagt der Rechtssatz nichts (`nichtGeregelt`; dass der Widerspruch dann vorliegt, steht im Wortlaut des Abs 4), offen bleibt `offen`.
    Wird der Widerspruch aus der Stimmenzahl hergeleitet, ist er `ausgeschlossen` (Verbot, unabhängig vom Vergleich).
    * Rechtsprechung zu § 332. -/
def widerspruchAusDemVergleichDerAntworten (h : HerleitungDesWiderspruchs) (vergleichErgibtWiderspruch : Wertung) : Ausgang :=
  match h with
  | .ausStimmenzahlen => .ausgeschlossen
  | .ausVergleichDerAntworten => vonWertungNotwendig vergleichErgibtWiderspruch

/-- Hergeleitet aus der Stimmenzahl ist der Widerspruch für jede Wertung zum Vergleich ausgeschlossen (das Verbot des Rechtssatzes hängt nicht vom Vergleich ab); wird er aus dem Vergleich hergeleitet, hängt das
    Ergebnis nur von der Wertung zum Vergleich ab (notwendige Bedingung). -/
theorem widerspruch_herleitung_unabhaengig (w : Wertung) :
    widerspruchAusDemVergleichDerAntworten .ausStimmenzahlen w = .ausgeschlossen ∧
    widerspruchAusDemVergleichDerAntworten .ausVergleichDerAntworten w = vonWertungNotwendig w := by
  cases w <;> decide

/-- Rechtsprechung (RS0100762, erster Teil) zu § 332: Nötigenfalls hat der Vorsitzende für die Einhaltung des § 331 Abs 3 durch den Obmann zu sorgen und diesem die ergänzende Angabe der etwa fehlenden Erwägungen in
    der Niederschrift aufzutragen: Fehlen Erwägungen, ist der Auftrag zu erteilen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def ergaenzungDerErwaegungenAufzutragen (erwaegungenFehlen : Bool) : Ausgang :=
  hinreichend erwaegungenFehlen

/-- Rechtsprechung (RS0101190, RS0131379) zu § 332 (Brücke zu § 345 Abs 1 Z 10, `RechtsmittelGeschworenengericht.z10Grund345`): Die Geltendmachung des Nichtigkeitsgrundes der Z 10 setzt die Behauptung eines
    Missverständnisses bei der Abstimmung durch zumindest einen Geschworenen voraus (sonst nur Z 9; RS0101190); ein Widerspruch im Sinn der Z 10 muss einer ausdrücklichen und unmissverständlichen Verwahrung gegen
    die Durchführung des Moniturverfahrens entsprechen (RS0131379; notwendige Bedingungen). Ohne die jeweils notwendige Voraussetzung geht der betreffende Fall der Z 10 nicht in die Rechnung ein; im Übrigen gilt
    `z10Grund345`.
    * Rechtsprechung zu § 332. -/
def z10VoraussetzungenNachRechtsprechung (verwahrungAusdruecklichUndUnmissverstaendlich missverstaendnisDurchMindestensEinenGeschworenenBehauptet : Bool)
    (aufgetragenGegenWiderspruchMitUnrecht nichtAufgetragenTrotzMissverstaendnisMitUnrecht : Wertung) : Ausgang :=
  z10Grund345 (if verwahrungAusdruecklichUndUnmissverstaendlich then aufgetragenGegenWiderspruchMitUnrecht else .nein)
    (if missverstaendnisDurchMindestensEinenGeschworenenBehauptet then nichtAufgetragenTrotzMissverstaendnisMitUnrecht else .nein)

/-- Mögliche Gründe, aus denen die Unterlassung eines Verbesserungsauftrags gerügt wird (RS0101212). -/
inductive RuegeGrund where
  | missverstaendnisBehauptet
  | mangelDesWahrspruchs
  | widerspruchZurNiederschrift
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101212) zu § 332: Steht der Inhalt der Niederschrift in einem gewissen Widerspruch zum Wahrspruch, ist der Schwurgerichtshof verpflichtet, den Geschworenen die Verbesserung aufzutragen. Die
    Unterlassung steht aber nur bei Behauptung eines Missverständnisses (Z 10) oder bei Undeutlichkeit, Unvollständigkeit und innerem Widerspruch des Wahrspruchs (Z 9), nicht aber bei einem Widerspruch zwischen
    Wahrspruch und Niederschrift unter Nichtigkeitssanktion („nur“ = notwendige Bedingung): Beim Widerspruch zur Niederschrift allein ist die Nichtigkeit `ausgeschlossen`; bei den beiden anderen Gründen sagt der
    Rechtssatz nichts weiter (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def nichtigkeitWegenUnterlassenemAuftrag : RuegeGrund → Ausgang
  | .missverstaendnisBehauptet | .mangelDesWahrspruchs => .nichtGeregelt
  | .widerspruchZurNiederschrift => .ausgeschlossen

/-- Rechtsprechung (RS0121340) zu § 332 (Brücke zu § 345 Abs 1 Z 9, `RechtsmittelGeschworenengericht.z9Nichtigkeit345`): Wird trotz undeutlicher oder widersprüchlicher Feststellungen oder fehlender Antworten zu
    entscheidenden Tatsachen den Geschworenen die Verbesserung nicht aufgetragen oder blieb der Auftrag ohne Erfolg, liegt Nichtigkeit aus Z 9 vor. Ohne Auftrag oder bei erfolglosem Auftrag gilt die Rechnung der
    Z 9 (mit ihren Voraussetzungen nach RS0101195); war die Verbesserung erfolgreich, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def z9WegenUnterbliebenerVerbesserung (verbesserungErfolgreich : Bool) (undeutlich unvollstaendig widersprechend verlaesslichesBildFehlt : Wertung) : Ausgang :=
  if verbesserungErfolgreich then .nichtGeregelt else z9Nichtigkeit345 undeutlich unvollstaendig widersprechend verlaesslichesBildFehlt

/-- Rechtsprechung (RS0121340, zweiter Satz) zu § 332: Eine Änderung des Wahrspruchs durch den Obmann ohne Beratung mit den übrigen Geschworenen und Abstimmung ist unbeachtlich: Ohne Beratung und Abstimmung
    ist die Änderung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def aenderungDurchDenObmannWirksam (mitBeratungUndAbstimmung : Bool) : Ausgang :=
  if mitBeratungUndAbstimmung then .nichtGeregelt else .ausgeschlossen

/-! ## § 332 Abs 5 und 6: Änderung der Fragen, Protokoll -/

/-- § 332 Abs 5 Satz, erster Teil: Hält in einem solchen Fall (nach Abs 4 ist die Verbesserung aufgetragen) der Schwurgerichtshof eine Änderung oder Ergänzung der Fragen für wünschenswert oder wird eine solche vom
    Ankläger oder vom Verteidiger beantragt, so ist die Verhandlung wieder zu eröffnen: Die Pflicht besteht (`besteht`), wenn ein Verbesserungsauftrag vorliegt und einer der beiden Anlässe gegeben ist; sonst
    sagt der Satz nichts (`nichtGeregelt`).
    * @key p332/abs5 -/
def verhandlungWiedereroeffnenNachAbs5 (verbesserungAufgetragen schwurgerichtshofHaeltAenderungFuerWuenschenswert vonAnklaegerOderVerteidigerBeantragt : Bool) : Ausgang :=
  hinreichend (verbesserungAufgetragen && (schwurgerichtshofHaeltAenderungFuerWuenschenswert || vonAnklaegerOderVerteidigerBeantragt))

/-- § 332 Abs 5, zweiter Teil (Brücke zu § 310 Abs 3, `FragenFestsetzung.neufassungBeiStattgabe`): Es ist nach Vorschrift des § 310 Abs 3 zu verfahren: Bei der Wiedereröffnung gilt für die Neufassung die
    Rechnung des § 310 Abs 3; ohne Wiedereröffnung sagt der Satz nichts (`nichtGeregelt`).
    * @key p332/abs5 -/
def neufassungNachParagraph332Abs5 (verhandlungWiedereroeffnet antragStattgegeben : Bool) : Ausgang :=
  if verhandlungWiedereroeffnet then neufassungBeiStattgabe antragStattgegeben else .nichtGeregelt

/-- § 332 Abs 5, dritter Teil (Brücke zu § 310 Abs 4, `FragenFestsetzung.ausfertigungenFuerGeschworene`): Es ist nach Vorschrift des § 310 Abs 4 zu verfahren: Bei der Wiedereröffnung gilt die Rechnung des
    § 310 Abs 4 (mindestens zwei Ausfertigungen); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p332/abs5 -/
def ausfertigungenNachParagraph332Abs5 (verhandlungWiedereroeffnet : Bool) (anzahl : Nat) : Ausgang :=
  if verhandlungWiedereroeffnet then ausfertigungenFuerGeschworene anzahl else .nichtGeregelt

/-- § 332 Abs 6: Das über die Beratung des Schwurgerichtshofs (Abs 4 und 5) aufgenommene Protokoll und der ursprüngliche Wahrspruch und die in § 331 Abs 3 bezeichnete Niederschrift sind dem
    Hauptverhandlungsprotokoll anzuschließen: Sind alle drei angeschlossen, ist die Vorschrift erfüllt (`besteht`), sonst verletzt (`ausgeschlossen`).
    * @key p332/abs6 -/
def anschlussAnDasHauptverhandlungsprotokoll (protokollDerBeratung urspruenglicherWahrspruch niederschrift : Bool) : Ausgang :=
  if protokollDerBeratung && urspruenglicherWahrspruch && niederschrift then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0116945) zu § 332: Das Moniturverfahren zählt nicht zur Hauptverhandlung. Es bedeutet daher keinen nichtigkeitsbegründenden Ausschluss der Öffentlichkeit, wenn die Verkündung der
    Entscheidung des Schwurgerichtshofs über einen im Moniturverfahren gestellten Antrag der Verteidigung, der nicht auf eine Änderung oder Ergänzung der Fragen (Abs 5) abzielt, im Beratungszimmer erfolgt: Unter
    diesen beiden Voraussetzungen ist die Nichtigkeit wegen Ausschlusses der Öffentlichkeit `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def oeffentlichkeitsausschlussImMoniturverfahren (imBeratungszimmerVerkuendet antragZieltAufFragenaenderung : Bool) : Ausgang :=
  if imBeratungszimmerVerkuendet && !antragZieltAufFragenaenderung then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0131377) zu § 332: Weil das Moniturverfahren nicht zur Hauptverhandlung zählt, ist sein Verlauf nicht Gegenstand des nach § 271 Abs 1 aufzunehmenden Protokolls, für das allein nach § 271 Abs 7
    eine beschlussförmige und mit Beschwerde bekämpfbare Berichtigung vorgesehen ist, sondern des gesondert aufzunehmenden Protokolls nach § 332 Abs 6: Betrifft die Berichtigung den Verlauf des Moniturverfahrens, ist
    die Berichtigung nach § 271 Abs 7 `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 332. -/
def berichtigungNachParagraph271Abs7 (betrifftVerlaufDesMoniturverfahrens : Bool) : Ausgang :=
  if betrifftVerlaufDesMoniturverfahrens then .ausgeschlossen else .nichtGeregelt

/-! ## § 333: Eröffnung an die Geschworenen -/

/-- Was die Geschworenen nach der Eröffnung des Vorsitzenden (§ 333 Satz 1) tun dürfen. -/
inductive Gegenstand333 where
  | beanstandeteAntwortAendern
  | neueOderGeaenderteFrageBeantworten
  | andereAntwortAendern
  deriving DecidableEq, Repr

/-- § 333 Satz 1, erster Teil: Hält der Schwurgerichtshof eine Verbesserung des Wahrspruchs für erforderlich oder ist in diesem Fall auch die Fragestellung geändert oder ergänzt worden, so eröffnet der Vorsitzende
    den Geschworenen die Beschränkung: Die Pflicht zur Eröffnung besteht (`besteht`), wenn eine Verbesserung für erforderlich gehalten oder die Fragestellung geändert oder ergänzt worden ist; sonst sagt der Satz
    nichts (`nichtGeregelt`).
    * @key p333/t1/satz1 -/
def eroeffnungDurchDenVorsitzenden (verbesserungErforderlich fragestellungGeaendertOderErgaenzt : Bool) : Ausgang :=
  hinreichend (verbesserungErforderlich || fragestellungGeaendertOderErgaenzt)

/-- § 333 Satz 1, zweiter Teil: Die Geschworenen sind nur zur Änderung der beanstandeten Antworten (§ 332 Abs 4) und zur Beantwortung der neu oder in geänderter Fassung vorgelegten Fragen (§ 332 Abs 5)
    berechtigt: Die beanstandeten Antworten zu ändern ist erlaubt (`besteht`), die neu oder geändert vorgelegten Fragen zu beantworten ebenso (nur, soweit die Fragen tatsächlich neu oder geändert sind: sonst
    `nichtGeregelt`); jede andere Änderung ist `ausgeschlossen` („nur“).
    * @key p333/t1/satz1 -/
def geschworenenBerechtigtZu (g : Gegenstand333) (fragenNeuOderGeaendert : Bool) : Ausgang :=
  match g with
  | .beanstandeteAntwortAendern => .besteht
  | .neueOderGeaenderteFrageBeantworten => if fragenNeuOderGeaendert then .besteht else .nichtGeregelt
  | .andereAntwortAendern => .ausgeschlossen

/-- § 333 Satz 2: Die neuen oder geänderten Fragen sind dem Obmann der Geschworenen in zwei Ausfertigungen zu übergeben: Bei zwei Ausfertigungen ist die Vorschrift erfüllt (`besteht`), bei weniger verletzt
    (`ausgeschlossen`); mehr als zwei sagt der Wortlaut nicht (`nichtGeregelt`, siehe Spannungen).
    * @key p333/t1/satz2 -/
def ausfertigungenAnDenObmann (anzahl : Nat) : Ausgang :=
  if anzahl < 2 then .ausgeschlossen else if anzahl = 2 then .besteht else .nichtGeregelt

/-- Beispiele zu §§ 332 und 333: Beratungszimmer, Übergabe, Verlesung, Meinungsänderung nach der Verlesung; Verbesserungsauftrag (Missverständnis; Mangel nach Anhörung; ohne Anhörung nichts); die Rechtsprechung zu
    Widerspruch, Z 9 und Z 10 und Öffentlichkeit; Wiedereröffnung samt Brücken zu § 310 Abs 3 und 4; Anschluss an das Protokoll; die Eröffnung nach § 333. -/
theorem verbesserung_332_333_beispiele :
    begebenInsBeratungszimmer true true true true = .besteht ∧ begebenInsBeratungszimmer true true false true = .ausgeschlossen ∧
    begebenInsBeratungszimmer false true true true = .ausgeschlossen ∧
    uebergabeAnDenVorsitzenden true true true = .besteht ∧ uebergabeAnDenVorsitzenden true false true = .ausgeschlossen ∧
    unterzeichnungUndVerlesung true true true = .besteht ∧ unterzeichnungUndVerlesung true false true = .ausgeschlossen ∧
    verbesserungAufzutragen true false .nein .nein .nein .nein = .besteht ∧
    verbesserungAufzutragen false true .ja .nein .nein .nein = .besteht ∧ verbesserungAufzutragen false true .nein .nein .nein .ja = .besteht ∧
    verbesserungAufzutragen false false .ja .ja .ja .ja = .nichtGeregelt ∧ verbesserungAufzutragen false true .nein .nein .nein .nein = .nichtGeregelt ∧
    verbesserungAufzutragen false true .offen .nein .nein .nein = .offen ∧
    ergaenzungDerErwaegungenAufzutragen true = .besteht ∧ ergaenzungDerErwaegungenAufzutragen false = .nichtGeregelt ∧
    z10VoraussetzungenNachRechtsprechung true false .ja .nein = .besteht ∧ z10VoraussetzungenNachRechtsprechung false false .ja .nein = .nichtGeregelt ∧
    z10VoraussetzungenNachRechtsprechung false true .nein .ja = .besteht ∧ z10VoraussetzungenNachRechtsprechung false false .nein .ja = .nichtGeregelt ∧
    nichtigkeitWegenUnterlassenemAuftrag .widerspruchZurNiederschrift = .ausgeschlossen ∧ nichtigkeitWegenUnterlassenemAuftrag .missverstaendnisBehauptet = .nichtGeregelt ∧
    nichtigkeitWegenUnterlassenemAuftrag .mangelDesWahrspruchs = .nichtGeregelt ∧
    z9WegenUnterbliebenerVerbesserung false .ja .nein .nein .ja = .besteht ∧ z9WegenUnterbliebenerVerbesserung true .ja .nein .nein .ja = .nichtGeregelt ∧
    z9WegenUnterbliebenerVerbesserung false .ja .nein .nein .nein = .ausgeschlossen ∧
    aenderungDurchDenObmannWirksam false = .ausgeschlossen ∧ aenderungDurchDenObmannWirksam true = .nichtGeregelt ∧
    verhandlungWiedereroeffnenNachAbs5 true true false = .besteht ∧ verhandlungWiedereroeffnenNachAbs5 true false true = .besteht ∧
    verhandlungWiedereroeffnenNachAbs5 false true true = .nichtGeregelt ∧ verhandlungWiedereroeffnenNachAbs5 true false false = .nichtGeregelt ∧
    neufassungNachParagraph332Abs5 true true = .besteht ∧ neufassungNachParagraph332Abs5 true false = .nichtGeregelt ∧
    neufassungNachParagraph332Abs5 false true = .nichtGeregelt ∧
    ausfertigungenNachParagraph332Abs5 true 2 = .besteht ∧ ausfertigungenNachParagraph332Abs5 true 1 = .ausgeschlossen ∧
    ausfertigungenNachParagraph332Abs5 false 1 = .nichtGeregelt ∧
    anschlussAnDasHauptverhandlungsprotokoll true true true = .besteht ∧ anschlussAnDasHauptverhandlungsprotokoll true true false = .ausgeschlossen ∧
    oeffentlichkeitsausschlussImMoniturverfahren true false = .ausgeschlossen ∧ oeffentlichkeitsausschlussImMoniturverfahren true true = .nichtGeregelt ∧
    oeffentlichkeitsausschlussImMoniturverfahren false false = .nichtGeregelt ∧
    berichtigungNachParagraph271Abs7 true = .ausgeschlossen ∧ berichtigungNachParagraph271Abs7 false = .nichtGeregelt ∧
    eroeffnungDurchDenVorsitzenden true false = .besteht ∧ eroeffnungDurchDenVorsitzenden false true = .besteht ∧ eroeffnungDurchDenVorsitzenden false false = .nichtGeregelt ∧
    geschworenenBerechtigtZu .beanstandeteAntwortAendern false = .besteht ∧ geschworenenBerechtigtZu .neueOderGeaenderteFrageBeantworten true = .besteht ∧
    geschworenenBerechtigtZu .neueOderGeaenderteFrageBeantworten false = .nichtGeregelt ∧ geschworenenBerechtigtZu .andereAntwortAendern true = .ausgeschlossen ∧
    ausfertigungenAnDenObmann 2 = .besteht ∧ ausfertigungenAnDenObmann 1 = .ausgeschlossen ∧ ausfertigungenAnDenObmann 3 = .nichtGeregelt := by
  decide

/-- Beispiele zu § 332 Abs 3 und zur Rechtsprechung RS0101159: Das Abgehen von der Meinung ist nach der Verlesung ohne Ausnahmefall des Abs 4 und ohne weitere Ausnahme von der Regel ausgeschlossen, bei einer weiteren Ausnahme sagt der Satz nichts, bei offener Wertung bleibt es offen; vor der Verlesung und im Ausnahmefall des Abs 4 sagt der Satz nichts. Der Widerspruch aus der Stimmenzahl ist ausgeschlossen, der aus dem Vergleich der Antworten verlangt, dass der Vergleich einen Widerspruch ergibt (notwendige Bedingung). -/
theorem abgehen_widerspruch_332_beispiele :
    abgehenVonDerMeinung true false .nein = .ausgeschlossen ∧ abgehenVonDerMeinung true false .ja = .nichtGeregelt ∧ abgehenVonDerMeinung true false .offen = .offen ∧
    abgehenVonDerMeinung true true .nein = .nichtGeregelt ∧ abgehenVonDerMeinung false false .nein = .nichtGeregelt ∧
    widerspruchAusDemVergleichDerAntworten .ausVergleichDerAntworten .ja = .nichtGeregelt ∧ widerspruchAusDemVergleichDerAntworten .ausStimmenzahlen .ja = .ausgeschlossen ∧
    widerspruchAusDemVergleichDerAntworten .ausVergleichDerAntworten .nein = .ausgeschlossen ∧ widerspruchAusDemVergleichDerAntworten .ausStimmenzahlen .nein = .ausgeschlossen ∧
    widerspruchAusDemVergleichDerAntworten .ausVergleichDerAntworten .offen = .offen ∧ widerspruchAusDemVergleichDerAntworten .ausStimmenzahlen .offen = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.VerbesserungWahrspruch
