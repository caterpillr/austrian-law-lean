import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.UrteilVerkuendungAusfertigung
import AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil
import AustrianLawLean.StPO.BeweiswuerdigungFreispruch
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Verkündung des Wahrspruchs und des Urteils, Ausfertigung und Protokoll im Geschworenenverfahren (§§ 340 bis 343 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 340 (`NOR12036975`), § 341 (`NOR12030663`), § 342 (`NOR40059297`), § 343 (`NOR40106013`).

Das Modul rechnet, **wie der Wahrspruch mitgeteilt, das Urteil verkündet und ausgefertigt und das Verfahren protokolliert wird** (§ 340: Aufforderung des Obmanns, Eingangsformel, Verlesung der Fragen und des Wahrspruchs bei sonstiger Nichtigkeit; § 341: Verkündung des Urteils samt wesentlichen Gründen oder des Aussetzungsbeschlusses ohne Begründung, in öffentlicher Sitzung und Gegenwart, Rechtsmittelbelehrung; § 342: Ausfertigung nach § 270 samt den Namen der Geschworenen und den Fragen mit Antworten, kein Bezug auf die Niederschrift der Erwägungen; § 343: Protokoll mit Schriftführer, ohne Protokollvermerk nach § 271 Abs 1a, mit den Namen der Geschworenen und dem Eintritt von Ersatzgeschworenen). Die Nichtigkeitsfolge des § 340 Abs 2 rechnet die Brücke zu `RechtsmittelGeschworenengericht.z4Nichtigkeit345` und `RechtsmittelGeschworenengericht.zumVorteilGesperrt345`; die Verkündung und die Ausfertigung führen über `UrteilVerkuendungAusfertigung.massnahmeBeiAbwesenheit` und `UrteilVerkuendungAusfertigung.ausfertigungsbestandteile` zu §§ 269 und 270. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 340 StPO:**
  * § 340 Abs 1 Satz 1: „Nach Wiedereröffnung der Sitzung läßt der Vorsitzende den Angeklagten vorführen oder vorrufen und fordert den Obmann der Geschworenen auf, den Wahrspruch mitzuteilen.“
  * § 340 Abs 1 Satz 2: „Dieser erhebt sich und spricht: … Die Geschworenen haben nach Eid und Gewissen die an sie gestellten Fragen beantwortet, wie folgt:“
  * § 340 Abs 2: „Der Obmann verliest sodann bei sonstiger Nichtigkeit in Gegenwart aller Geschworenen die an sie gerichteten Fragen und unmittelbar nach jeder den beigefügten Wahrspruch der Geschworenen.“
* **§ 341 StPO:**
  * § 341 Abs 1: „Der Vorsitzende verkündet sodann in der öffentlichen Gerichtssitzung in Gegenwart des Anklägers, des Angeklagten (§§ 234, 269) und des Verteidigers das Urteil samt den wesentlichen Gründen oder den Beschluß auf Aussetzung der Entscheidung (§ 334), diesen ohne Begründung.“
  * § 341 Abs 2: „Anschließend belehrt der Vorsitzende den Angeklagten über die ihm zustehenden Rechtsmittel.“
* **§ 342 StPO:**
  * § 342 Satz 1: „Das Urteil ist in der im § 270 Abs. 1 bis 3 vorgeschriebenen Weise auszufertigen.“
  * § 342 Satz 2: „In der Ausfertigung sind auch die Namen der Geschworenen anzuführen, die der Ersatzgeschworenen jedoch nur dann, wenn diese vor Schluß der Verhandlung an die Stelle eines verhinderten Geschworenen getreten sind.“
  * § 342 Satz 3: „Die Ausfertigung muß auch die an die Geschworenen gestellten Fragen und ihre Beantwortung enthalten.“
  * § 342 Satz 4: „Auf die im § 331 Abs. 3 bezeichnete Niederschrift darf im Urteile kein Bezug genommen werden.“
* **§ 343 StPO:**
  * § 343 Abs 1: „Für die Führung des Protokolls über die Hauptverhandlung sowie über die Beratungen und Abstimmungen des Schwurgerichtshofs oder des Geschworenengerichtes während und am Schlusse der Hauptverhandlung gelten die Vorschriften der §§ 271, 271a, 272 und 305 Abs. 3 mit der Maßgabe, dass stets ein Schriftführer beizuziehen und ein Protokollvermerk (§ 271 Abs. 1a) nicht zulässig ist.“
  * § 343 Abs 2 Satz 1: „Das Hauptverhandlungsprotokoll muß auch die Namen der Geschworenen einschließlich der Ersatzgeschworenen enthalten.“
  * § 343 Abs 2 Satz 2: „Ist infolge Verhinderung eines Geschworenen ein Ersatzgeschworener an dessen Stelle getreten, so ist das im Hauptverhandlungsprotokoll zu beurkunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 340: 6 Treffer, alle gelesen; § 341: 4 Treffer, alle gelesen; § 342: 18 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 8 nicht gelesen); § 343: 1 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0101305** (`ECLI:AT:OGH0002:1986:RS0101305`, 10Os163/85; 1986-04-15; zu § 340): »Die bloße Bemängelung einer diesbezüglich ungenauen Protokollierung vermag eine (positive) Beschwerdebehauptung, der Obmann der Geschwornen habe der mit Nichtigkeitssanktion ausgestatteten Verfahrensvorschrift des § 340 Abs 2 StPO zuwider lediglich den Wahrspruch, nicht aber auch die an die Geschwornen gerichteten Fragen verlesen, nicht zu ersetzen.« Gerechnet in `beschwerdebehauptungZurVerlesung`.
* **OGH RS0101315** (`ECLI:AT:OGH0002:1980:RS0101315`, 10Os1/80; 1980-02-19; zu § 340): »Zu Verlesen sind nur tatsächlich im Sinne des § 330 Abs 2 StPO bejahte oder verneinte Fragen mit den sich darauf beziehenden Antworten (Wahrspruch der Geschwornen); hingegen kann die Verlesung nicht zur Beantwortung gelangter Eventualfragen und Zusatzfragen unterbleiben (Lohsing-Serini S 451).« Gerechnet in `frageIstZuVerlesen`.
* **OGH RS0121890** (`ECLI:AT:OGH0002:2007:RS0121890`, 11Os23/07b; 13Os34/16y (13Os35/16w); 11Os95/20k; 13Os48/21i; 15Os37/22p; 2022-07-27; zu § 340): »Verliest der Obmann der Geschworenen entgegen § 340 Abs 2 StPO nicht die an diese gerichteten Fragen, sondern bloß deren Bezeichnung, kann diese Formverletzung keinen dem Angeklagten nachteiligen Einfluss auf die Entscheidung üben, wenn eine Verwechslung der Fragen und Antworten auszuschließen ist.« Gerechnet in `nichtigkeitWegenVerlesung`.
* **OGH RS0101317** (`ECLI:AT:OGH0002:1989:RS0101317`, 14Os34/89; 11Os124/93; 15Os125/06f; 2007-04-23; zu § 342): »Auslassungen und sonstige Fehler, die bei der Wiedergabe der Fragen und ihrer Beantwortung in der schriftlichen Ausfertigung des Urteils unterlaufen, stehen nicht unter Nichtigkeitssanktion.« Gerechnet in `nichtigkeitWegenFehlerhafterWiedergabe`.
* **OGH RS0101321** (`ECLI:AT:OGH0002:1982:RS0101321`, 10Os187/82; 11Os124/93; 11Os54/04; 2004-07-27; zu § 342): »Unrichtige Wiedergabe einer Frage oder (und) des Wahrspruchs in der schriftlichen Urteilsausführung begründet keine Nichtigkeit; allein maßgebend ist jedenfalls der tatsächliche Wahrspruch laut StPO Form Prot 15.« Gerechnet in `massgebendeQuelle` und `nichtigkeitWegenFehlerhafterWiedergabe` (zugleich Gegenstand von `massgebendeQuelle`: allein maßgebend ist der tatsächliche Wahrspruch).
* **OGH RS0101322** (`ECLI:AT:OGH0002:1976:RS0101322`, 9Os161/75; 13Os185/80; 9Os184/84; 12Os163/93; 12Os165/98; 1999-01-21; zu § 342): »Sachverhaltsschilderung (Tatbeschreibung) ist in einem kondemnierenden Urteil des Geschwornengerichts gesetzwidrig.« Gerechnet in `sachverhaltsschilderung`.
* **OGH RS0101323** (`ECLI:AT:OGH0002:1993:RS0101323`, 11Os124/93; 13Os5/96; 13Os124/98 (13Os143/98); 13Os158/03; 14Os40/07z; 13Os141/11a (13Os160/11w); 2012-05-10; zu § 342): »Der Oberste Gerichtshof ist bei der Prüfung der von den Beschwerdeführern erhobenen Einwände gegen die Fragestellung an die Geschworenen an den dem Urteil zugrundeliegenden Wahrspruch der Geschworenen, so wie er sich aus der bei den Akten befindlichen Aufzeichnung über die den Laienrichtern gestellten Fragen und die darauf erteilten Antworten ergibt, gebunden, nicht jedoch an deren - infolge Verstoßes gegen § 342 StPO fehlerhafte - Wiedergabe in der Urteilsausfertigung.« Gerechnet in `Quelle342` und `massgebendeQuelle`.
* **OGH RS0125533** (`ECLI:AT:OGH0002:2009:RS0125533`, 13Os143/09t; 13Os128/18z; 14Os12/21b; 2021-06-01; zu § 342): »Das Rechtsmittelgericht hat stets nur aufgrund der Urteilsausfertigung (§§ 270, 342 StPO) zu entscheiden. Weicht diese vom verkündeten Urteil ab oder ist sie undeutlich (§ 281 Abs 1 Z 3 und 5 StPO), darf das Rechtsmittelgericht bei seiner Entscheidung amtswegig darauf keine Rücksicht nehmen (WK-StPO § 285f Rz 5).« Gerechnet in `Quelle342` und `massgebendeQuelle` (der Rechtssatz betrifft das Urteil; für den Wahrspruch gilt RS0101323).
* **OGH RS0133773** (`ECLI:AT:OGH0002:2021:RS0133773`, 13Os76/21g; 2021-09-29; zu § 343): »Das Protokoll über die Beratung und Abstimmung des Geschworenengerichts ist nicht Gegenstand der Nichtigkeitsbeschwerde.« Gerechnet in `protokollAlsAnfechtungsgegenstand`.

Gelesen und nicht übernommen:
* RS0100846 (OGH, zu § 331): In `AbstimmungWahrspruch.niederschriftAlsAnfechtungsgegenstand` gerechnet (zu § 331).
* RS0098359 (OGH, zu § 338): In `AussetzungUrteilSchwurgerichtshof.urteilsspruchEnthaeltTatUndUnterstellung` gerechnet (zu § 338, Urteilsspruch nach § 260).
* RS0117392 (OGH, zu § 340): Einzelfall (Verkündung des Schuldspruchs nach wenigen Sekunden unterbrochen, kein nachteiliger Einfluss); der Maßstab ist die Wertung der Erkennbarkeit des fehlenden Nachteils, die `nichtigkeitWegenVerlesung` als Eingabe nimmt.
* RS0133693 (OGH, zu § 340): Der Rechtssatz gibt nur den Zweck der Verlesung nach § 340 Abs 2 an (Kontrollfunktion der Öffentlichkeit); keine Voraussetzung oder Rechtsfolge.
* RS0133694 (OGH, zu § 340): In `FragenFestsetzung.nichtigkeitWegenUnterbliebenerUebergabe` gerechnet (zu § 310, Offenlegung der Fragen und § 340 Abs 2).
* RS0133817 (OGH, zu § 340): In `FragenFestsetzung` gerechnet (zu § 310, bildliche Äußerungen in Fragestellung, Wahrspruch und Urteil).
* RS0098856 (OGH, zu § 341): In `StPO.UrteilVerkuendungAusfertigung.voraussetzungenDesParagraph427Noetig` gerechnet (zu § 269; die Voraussetzungen des § 427 sind bei Verkündung in Abwesenheit nach §§ 269 und 341 nicht nötig).
* RS0101241 (OGH, zu § 341): Die Unanfechtbarkeit des Aussetzungsbeschlusses ist in `AussetzungUrteilSchwurgerichtshof.aussetzungsbeschlussAnfechtbar` gerechnet (RS0101247, zu § 334); die Beschwerde gegen ihn schließt dieselbe Rechnung ein.
* RS0101247 (OGH, zu § 341): In `AussetzungUrteilSchwurgerichtshof.aussetzungsbeschlussAnfechtbar` gerechnet (zu § 334).
* RS0053696 (OGH, zu § 342): Verfassungsrechtliche Aussage (keine Bedenken gegen das Fehlen einer Urteilsbegründung im technischen Sinn im Geschworenenverfahren); keine Voraussetzung oder Rechtsfolge des Verfahrensrechts.
* RS0053697 (OGH, zu § 342): Verfassungs- und konventionsrechtliche Aussage (der Katalog des § 345 Abs 1 ist verfassungs- und grundrechtskonform); keine Voraussetzung oder Rechtsfolge.
* RS0126971 (OGH, zu § 342): Aussage zur Entscheidung des EGMR Taxquet gegen Belgien und zur Befassung des Verfassungsgerichtshofs (Art 89 Abs 2 B-VG); Konventions- und Verfassungsrecht ohne Rechnung.

## Spannungen

### § 340 Abs 2: Verlesung bei sonstiger Nichtigkeit und fehlender Nachteil nach § 345 Abs 3 (RS0121890)
**Art:** Einschränkung

**Wortlaut:** § 340 Abs 2: „Der Obmann verliest sodann bei sonstiger Nichtigkeit in Gegenwart aller Geschworenen die an sie gerichteten Fragen und unmittelbar nach jeder den beigefügten Wahrspruch der Geschworenen.“ (NOR12036975)

**Rechtsprechung:** OGH RS0121890 (`ECLI:AT:OGH0002:2007:RS0121890`), zuletzt 2022-07-27: »Verliest der Obmann der Geschworenen entgegen § 340 Abs 2 StPO nicht die an diese gerichteten Fragen, sondern bloß deren Bezeichnung, kann diese Formverletzung keinen dem Angeklagten nachteiligen Einfluss auf die Entscheidung üben, wenn eine Verwechslung der Fragen und Antworten auszuschließen ist.«

**Modell:** Der Wortlaut droht Nichtigkeit an; der Rechtssatz nimmt sie zum Vorteil des Angeklagten, wenn eine Verwechslung der Fragen und Antworten auszuschließen ist. Das Modell rechnet `nichtigkeitWegenVerlesung`: Die Verletzung begründet Nichtigkeit nach Z 4; zum Vorteil des Angeklagten ist sie nach Abs 3 gesperrt, wenn unzweifelhaft erkennbar ist, dass die Formverletzung keinen nachteiligen Einfluss üben konnte (Wertung als Eingabe); zum Nachteil gilt Abs 4 (die Z 4 nur bei erkennbarem, die Anklage beeinträchtigendem Einfluss und bei Widerspruch, Begehren der Entscheidung und sofortigem Vorbehalt des Anklägers; fehlt eine Bedingung, ist die Geltendmachung ausgeschlossen).

### § 340 Abs 2: nur die tatsächlich beantworteten Fragen sind zu verlesen (RS0101315)
**Art:** Einschränkung

**Wortlaut:** § 340 Abs 2: „Der Obmann verliest sodann bei sonstiger Nichtigkeit in Gegenwart aller Geschworenen die an sie gerichteten Fragen und unmittelbar nach jeder den beigefügten Wahrspruch der Geschworenen“ (NOR12036975)

**Rechtsprechung:** OGH RS0101315 (`ECLI:AT:OGH0002:1980:RS0101315`), 1980-02-19: »Zu Verlesen sind nur tatsächlich im Sinne des § 330 Abs 2 StPO bejahte oder verneinte Fragen mit den sich darauf beziehenden Antworten (Wahrspruch der Geschwornen)«

**Modell:** Der Wortlaut nennt „die an sie gerichteten Fragen“; der Rechtssatz beschränkt die Verlesung auf beantwortete Fragen. Das Modell rechnet `frageIstZuVerlesen`: beantwortete Fragen sind zu verlesen, nicht beantwortete nicht. Die Rüge der unterbliebenen Verlesung setzt eine positive Beschwerdebehauptung voraus (RS0101305, `beschwerdebehauptungZurVerlesung`).

### Ausfertigung: fehlerhafte Wiedergabe der Fragen und Antworten begründet keine Nichtigkeit (RS0101317, RS0101321)
**Art:** Einschränkung

**Wortlaut:** § 342 Satz 3: „Die Ausfertigung muß auch die an die Geschworenen gestellten Fragen und ihre Beantwortung enthalten.“ (NOR40059297)

**Rechtsprechung:** OGH RS0101317 (`ECLI:AT:OGH0002:1989:RS0101317`), zuletzt 2007-04-23: »Auslassungen und sonstige Fehler, die bei der Wiedergabe der Fragen und ihrer Beantwortung in der schriftlichen Ausfertigung des Urteils unterlaufen, stehen nicht unter Nichtigkeitssanktion.«

**Modell:** Der Wortlaut verlangt, dass die Ausfertigung die Fragen und ihre Beantwortung enthält, und nennt keine Folge einer fehlerhaften Wiedergabe. Das Modell rechnet `nichtigkeitWegenFehlerhafterWiedergabe`: Bei fehlerhafter Wiedergabe ist die Nichtigkeit aus diesem Grund ausgeschlossen. Maßgebend ist für den Wahrspruch die Aufzeichnung, für das Urteil die Ausfertigung (`massgebendeQuelle`).

### Maßgebende Quelle für Urteil und Wahrspruch: Ausfertigung (RS0125533) gegen Aufzeichnung (RS0101323)
**Art:** Ergänzung

**Wortlaut:** § 342 Satz 1: „Das Urteil ist in der im § 270 Abs. 1 bis 3 vorgeschriebenen Weise auszufertigen.“ (NOR40059297)

**Rechtsprechung:** OGH RS0101323 (`ECLI:AT:OGH0002:1993:RS0101323`), zuletzt 2012-05-10: »an den dem Urteil zugrundeliegenden Wahrspruch der Geschworenen, so wie er sich aus der bei den Akten befindlichen Aufzeichnung über die den Laienrichtern gestellten Fragen und die darauf erteilten Antworten ergibt, gebunden, nicht jedoch an deren - infolge Verstoßes gegen § 342 StPO fehlerhafte - Wiedergabe in der Urteilsausfertigung«

**Modell:** RS0125533 stellt für das Urteil auf die Ausfertigung ab, RS0101323 für den Wahrspruch auf die bei den Akten befindliche Aufzeichnung; beide Aussagen betreffen verschiedene Gegenstände. Das Modell trennt sie über die Aufzählungstypen `Erhebungsgegenstand` und `Quelle342` (`massgebendeQuelle`): Für das Urteil ist die Ausfertigung maßgebend; auf ein vom verkündeten Urteil abweichendes Urteil darf das Rechtsmittelgericht „amtswegig“ keine Rücksicht nehmen (nur für die amtswegige Prüfung ausgeschlossen, Eingabe ‚amtswegige Prüfung‘); für den Wahrspruch ist die Aufzeichnung maßgebend; andere Paarungen sagt kein Rechtssatz.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Protokollvermerk nach § 343 Abs 1:** Der Text nennt nur den Protokollvermerk nach § 271 Abs 1a als unzulässig; ob auch der Vermerk nach § 271a Abs 3 ausgeschlossen ist, sagt der Wortlaut nicht, das Modell rechnet ihn als nicht geregelt (`protokollvermerkZulaessig`).
* **Fristen der Ausfertigung nach § 342 Satz 1:** § 342 verweist auf § 270 Abs 1 bis 3; die Frist von vier Wochen rechnet `UrteilVerkuendungAusfertigung.ausfertigungsfristEnde` (Fristberechnung nach § 84), das Modul prüft hier nur die Bestandteile (`ausfertigungVollstaendig`).
* **Namen der Ersatzgeschworenen (§ 342 Satz 2, § 343 Abs 2):** In der Ausfertigung sind sie „nur dann“ anzuführen, wenn sie vor Schluss der Verhandlung eingetreten sind (notwendige Bedingung, `nameInDerAusfertigung`); im Protokoll sind sie stets zu nennen (`nameImProtokoll`), der Eintritt ist zu beurkunden (`eintrittDesErsatzgeschworenenBeurkunden`).
* **Abwesenheit des Angeklagten bei der Verkündung (§ 341 Abs 1):** Der Text verweist auf §§ 234, 269; die Maßnahme bei Abwesenheit rechnet `UrteilVerkuendungAusfertigung.massnahmeBeiAbwesenheit` (Brücke in `verkuendungInGegenwart`).

## Befunde

* **Mitteilung des Wahrspruchs (`verlesung_340_beispiele`):** Aufforderung, Eingangsformel, Verlesung in Gegenwart aller Geschworenen mit der Antwort unmittelbar nach jeder Frage; die Nichtigkeit zum Nachteil nur bei allen Bedingungen des Abs 4 (`verlesung_zum_nachteil_wie_abs4`), zum Vorteil nur ohne erkennbar fehlenden Nachteil; nur beantwortete Fragen sind zu verlesen; die Rüge braucht eine positive Behauptung.
* **Verkündung, Ausfertigung, Protokoll (`verkuendung_ausfertigung_341_343_beispiele`, `ausfertigung_342_bruecke`):** Urteil mit Gründen, Aussetzungsbeschluss ohne; öffentliche Sitzung und Gegenwart (bei Abwesenheit des Angeklagten eine Maßnahme nach § 269); Rechtsmittelbelehrung; die Ausfertigung mit allen Bestandteilen des § 270 Abs 2, den Namen und den Fragen samt Antworten; kein Bezug auf die Niederschrift; keine Sachverhaltsschilderung; die maßgebende Quelle; Schriftführer, Protokollvermerk, Namen; das Beratungsprotokoll ist nicht Gegenstand der Nichtigkeitsbeschwerde.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Rechnung der Ausfertigung nimmt die Bestandteile des § 270 Abs 2 aus dem Modul zu § 270; die Frist des § 270 Abs 1 und der Abs 3 sind nur im Text dort erwähnt und hier nicht geprüft. Zu § 342 sind nur die ersten zehn von 18 Treffern gelesen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 55 Mutanten, 53 gültig, 53 getötet, 0 überlebt, 2 ungültig. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `sachverhaltsschilderung`, `protokollvermerkZulaessig`, `nameImProtokoll`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 340, 341, 342, 343 StPO, OGH RS0101305, RS0101315, RS0121890, RS0101317, RS0101321, RS0101322, RS0101323, RS0125533, RS0133773 | `verlesung_340_beispiele`, `verlesung_zum_nachteil_wie_abs4`, `verkuendung_ausfertigung_341_343_beispiele`, `ausfertigung_342_bruecke`

namespace AustrianLawLean.StPO.VerkuendungAusfertigungGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich Richtung)
open AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil (Vermerkart)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (Nichtigkeitsgrund345 Z4Vorschrift345 z4Nichtigkeit345 zumNachteilGesperrt345 zumVorteilGesperrt345)
open AustrianLawLean.StPO.UrteilVerkuendungAusfertigung (Abwesenheitsmassnahme Ausfertigungsbestandteil ausfertigungsbestandteile massnahmeBeiAbwesenheit)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 340: Mitteilung und Verlesung des Wahrspruchs -/

/-- § 340 Abs 1 Satz 1: Nach Wiedereröffnung der Sitzung lässt der Vorsitzende den Angeklagten vorführen oder vorrufen und fordert den Obmann der Geschworenen auf, den Wahrspruch mitzuteilen: Die Vorschrift ist
    erfüllt (`besteht`), wenn die Sitzung wiedereröffnet ist, der Angeklagte vorgeführt oder vorgerufen wurde und der Obmann zur Mitteilung aufgefordert wurde; sonst verletzt (`ausgeschlossen`).
    * @key p340/abs1/satz1 -/
def aufforderungZurMitteilung (sitzungWiedereroeffnet angeklagterVorgefuehrtOderVorgerufen obmannAufgefordert : Bool) : Ausgang :=
  if sitzungWiedereroeffnet && angeklagterVorgefuehrtOderVorgerufen && obmannAufgefordert then .besteht else .ausgeschlossen

/-- § 340 Abs 1 Satz 2: Der Obmann erhebt sich und spricht: ‚Die Geschworenen haben nach Eid und Gewissen die an sie gestellten Fragen beantwortet, wie folgt:‘. Erfüllt (`besteht`), wenn der Obmann sich erhebt und
    die Eingangsformel spricht; sonst verletzt (`ausgeschlossen`).
    * @key p340/abs1/satz2 -/
def eingangsformel (obmannErhebtSich eingangsformelGesprochen : Bool) : Ausgang :=
  if obmannErhebtSich && eingangsformelGesprochen then .besteht else .ausgeschlossen

/-- § 340 Abs 2, erster Teil: Der Obmann verliest sodann bei sonstiger Nichtigkeit in Gegenwart aller Geschworenen die an sie gerichteten Fragen und unmittelbar nach jeder den beigefügten Wahrspruch. Erfüllt
    (`besteht`), wenn die Fragen verlesen werden, in Gegenwart aller Geschworenen und der Wahrspruch unmittelbar nach jeder Frage; sonst verletzt (`ausgeschlossen`).
    * @key p340/abs2 -/
def verlesungDerFragenUndDesWahrspruchs (fragenVerlesen inGegenwartAllerGeschworenen wahrspruchUnmittelbarNachJederFrage : Bool) : Ausgang :=
  if fragenVerlesen && inGegenwartAllerGeschworenen && wahrspruchUnmittelbarNachJederFrage then .besteht else .ausgeschlossen

/-- § 340 Abs 2, zweiter Teil (‚bei sonstiger Nichtigkeit‘, Brücke zu § 345 Abs 1 Z 4, `RechtsmittelGeschworenengericht.z4Nichtigkeit345`, und zu Abs 3, `zumVorteilGesperrt345`) mit RS0121890: Die Verletzung des
    § 340 Abs 2 ist mit Nichtigkeit bedroht (Z 4). Zum Vorteil des Angeklagten kann sie nach § 345 Abs 3 nicht geltend gemacht werden, wenn unzweifelhaft erkennbar ist, dass die Formverletzung auf die Entscheidung
    keinen dem Angeklagten nachteiligen Einfluss üben konnte; nach RS0121890 ist das etwa der Fall, wenn der Obmann bloß die Bezeichnung der Fragen verliest und eine Verwechslung von Fragen und Antworten auszuschließen
    ist (diese Wertung ist Eingabe). Zum Nachteil des Angeklagten gilt Abs 3 nicht, sondern Abs 4: Die Z 4 kann nur geltend gemacht werden, wenn erkennbar ist, dass die Formverletzung einen die Anklage beeinträchtigenden
    Einfluss üben konnte, und wenn sich außerdem der Ankläger widersetzt, die Entscheidung des Schwurgerichtshofs begehrt und sich sofort die Nichtigkeitsbeschwerde vorbehalten hat (notwendige Bedingungen, außer im Fall des
    § 282 Abs 2 für den Privatbeteiligten). Die Richtung ist Eingabe; zum Nachteil rechnet `RechtsmittelGeschworenengericht.zumNachteilGesperrt345`, zum Vorteil `zumVorteilGesperrt345`; die Sperre und die Verletzung
    verbindet `Nichtigkeitsgruende.geltendmachungMoeglich`.
    * @key p340/abs2
    * Rechtsprechung zu § 340. -/
def nichtigkeitWegenVerlesung (verletzt : Wertung) (r : Richtung) (unzweifelhaftKeinNachteiligerEinfluss : Wertung)
    (fallDes282Abs2 : Bool) (einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort : Wertung) : Ausgang :=
  geltendmachungMoeglich
    (match r with
      | .zumVorteil => zumVorteilGesperrt345 .z4 unzweifelhaftKeinNachteiligerEinfluss
      | .zumNachteil => zumNachteilGesperrt345 .z4 fallDes282Abs2 einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort)
    (z4Nichtigkeit345 (some .p340) verletzt)

/-- Brücke zu § 345 Abs 4: Zum Nachteil des Angeklagten stimmt `nichtigkeitWegenVerlesung` für alle Eingaben mit der Verbindung der Sperre des Abs 4 (`zumNachteilGesperrt345` für die Z 4) und der Verletzung überein, und
    fehlt außerhalb des Falls des § 282 Abs 2 eine der notwendigen Bedingungen des Abs 4 (der Einfluss ist nicht erkennbar, der Ankläger hat sich nicht widersetzt, die Entscheidung nicht begehrt oder den Vorbehalt
    nicht sofort erklärt), ist die Geltendmachung `ausgeschlossen`, auch bei vorliegender Verletzung. -/
theorem verlesung_zum_nachteil_wie_abs4 (v u : Wertung) (f : Bool) (a b c d : Wertung) :
    nichtigkeitWegenVerlesung v .zumNachteil u f a b c d =
      geltendmachungMoeglich (zumNachteilGesperrt345 .z4 f a b c d) (z4Nichtigkeit345 (some .p340) v) ∧
    (f = false → (a = .nein ∨ b = .nein ∨ c = .nein ∨ d = .nein) → nichtigkeitWegenVerlesung v .zumNachteil u f a b c d = .ausgeschlossen) := by
  refine ⟨rfl, ?_⟩
  intro hf
  subst hf
  cases u <;> cases v <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Rechtsprechung (RS0101305) zu § 340: Die bloße Bemängelung einer ungenauen Protokollierung vermag eine positive Beschwerdebehauptung, der Obmann habe entgegen § 340 Abs 2 lediglich den Wahrspruch, nicht aber auch
    die Fragen verlesen, nicht zu ersetzen: Ohne positive Behauptung ist die Rüge nicht ausgeführt (notwendige Bedingung, `ausgeschlossen`); mit ihr sagt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * Rechtsprechung zu § 340. -/
def beschwerdebehauptungZurVerlesung (positiveBehauptungAufgestellt : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool positiveBehauptungAufgestellt)

/-- Rechtsprechung (RS0101315) zu § 340: Zu verlesen sind nur tatsächlich im Sinn des § 330 Abs 2 bejahte oder verneinte Fragen mit den darauf bezüglichen Antworten; die Verlesung nicht zur Beantwortung gelangter
    Eventualfragen und Zusatzfragen kann unterbleiben: Beantwortete Fragen sind zu verlesen (`besteht`), nicht beantwortete nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 340. -/
def frageIstZuVerlesen (beantwortet : Bool) : Ausgang :=
  if beantwortet then .besteht else .ausgeschlossen

/-! ## § 341: Verkündung -/

/-- Was der Vorsitzende nach § 341 Abs 1 verkündet. -/
inductive Verkuendungsgegenstand where
  /-- Das Urteil samt den wesentlichen Gründen. -/
  | urteil
  /-- Der Beschluss auf Aussetzung der Entscheidung (§ 334). -/
  | aussetzungsbeschluss
  deriving DecidableEq, Repr

/-- § 341 Abs 1, Gegenstand und Begründung: Der Vorsitzende verkündet das Urteil samt den wesentlichen Gründen oder den Beschluss auf Aussetzung der Entscheidung (§ 334), diesen ohne Begründung: Das Urteil wird mit
    wesentlichen Gründen verkündet (`besteht` bei Begründung, sonst `ausgeschlossen`); der Aussetzungsbeschluss ohne Begründung (`besteht` ohne Begründung, sonst `ausgeschlossen`).
    * @key p341/abs1 -/
def verkuendungMitBegruendung (g : Verkuendungsgegenstand) (mitBegruendung : Bool) : Ausgang :=
  match g with
  | .urteil => if mitBegruendung then .besteht else .ausgeschlossen
  | .aussetzungsbeschluss => if mitBegruendung then .ausgeschlossen else .besteht

/-- § 341 Abs 1, Gegenwart (Brücke zu § 269, `UrteilVerkuendungAusfertigung.massnahmeBeiAbwesenheit`): Die Verkündung erfolgt in der öffentlichen Gerichtssitzung in Gegenwart des Anklägers, des Angeklagten (§§ 234, 269)
    und des Verteidigers. Erfüllt (`besteht`), wenn die Sitzung öffentlich ist und Ankläger, Verteidiger und Angeklagter anwesend sind; ist der Angeklagte nicht anwesend, steht die Maßnahme nach § 269 offen
    (Vorführung, mündliche Eröffnung durch einen abgeordneten Richter, Zustellung in Abschrift, jeweils `besteht` nach § 269, sonst `nichtGeregelt`).
    * @key p341/abs1 -/
def verkuendungInGegenwart (oeffentlicheSitzung anklaegerAnwesend verteidigerAnwesend angeklagterAnwesend : Bool) (massnahmeBeiAbwesenheitDesAngeklagten : Abwesenheitsmassnahme) : Ausgang :=
  if !oeffentlicheSitzung || !anklaegerAnwesend || !verteidigerAnwesend then .ausgeschlossen
  else if angeklagterAnwesend then .besteht
  else massnahmeBeiAbwesenheit true massnahmeBeiAbwesenheitDesAngeklagten

/-- § 341 Abs 2: Anschließend belehrt der Vorsitzende den Angeklagten über die ihm zustehenden Rechtsmittel: Nach der Verkündung ist die Belehrung erteilt (`besteht`) oder unterblieben (`ausgeschlossen`); vor der
    Verkündung sagt der Satz nichts (`nichtGeregelt`).
    * @key p341/abs2 -/
def rechtsmittelbelehrung (urteilVerkuendet angeklagterBelehrt : Bool) : Ausgang :=
  if !urteilVerkuendet then .nichtGeregelt else if angeklagterBelehrt then .besteht else .ausgeschlossen

/-! ## § 342: Ausfertigung -/

/-- § 342 Satz 1 (Brücke zu § 270 Abs 2, `UrteilVerkuendungAusfertigung.ausfertigungsbestandteile`): Das Urteil ist in der in § 270 Abs 1 bis 3 vorgeschriebenen Weise auszufertigen: Die Ausfertigung enthält die
    Bestandteile des § 270 Abs 2 für die Art des Urteils (die Liste von `ausfertigungsbestandteile`), die Namen der Geschworenen (Satz 2) und die Fragen samt Beantwortung (Satz 3); sind alle enthalten, ist die Vorschrift
    erfüllt (`besteht`), sonst verletzt (`ausgeschlossen`). Die Frist des § 270 Abs 1 (vier Wochen) gilt mit (`UrteilVerkuendungAusfertigung.ausfertigungsfristEnde`).
    * @key p342/t1/satz1
    * @key p342/t1/satz3 -/
def ausfertigungVollstaendig (u : Urteilsart) (geldstrafeInTagessaetzen : Bool) (enthalten : List Ausfertigungsbestandteil) (namenDerGeschworenenAngefuehrt fragenUndBeantwortungEnthalten : Bool) : Ausgang :=
  if (ausfertigungsbestandteile u geldstrafeInTagessaetzen).all (fun b => enthalten.contains b) && namenDerGeschworenenAngefuehrt && fragenUndBeantwortungEnthalten then .besteht
  else .ausgeschlossen

/-- Die Art der Geschworenen, deren Name in der Ausfertigung und im Protokoll anzuführen ist (§ 342 Satz 2, § 343 Abs 2). -/
inductive Geschworenenart where
  /-- Ein Geschworener. -/
  | geschworener
  /-- Ein Ersatzgeschworener. -/
  | ersatzgeschworener
  deriving DecidableEq, Repr

/-- § 342 Satz 2: In der Ausfertigung sind auch die Namen der Geschworenen anzuführen, die der Ersatzgeschworenen jedoch nur dann, wenn diese vor Schluss der Verhandlung an die Stelle eines verhinderten
    Geschworenen getreten sind: Die Namen der Geschworenen sind anzuführen (`besteht`); die der Ersatzgeschworenen „nur dann“, wenn sie eingetreten sind (notwendige Bedingung: sonst `ausgeschlossen`). Dass die Namen
    der eingetretenen Ersatzgeschworenen anzuführen sind (`besteht`), folgt nicht aus dem „nur dann“ (das ist nur notwendig), sondern aus dem ersten Teil des Satzes: Ein vor Schluss der Verhandlung eingetretener
    Ersatzgeschworener ist an die Stelle eines Geschworenen getreten und damit ein Geschworener, dessen Name anzuführen ist (Annahme zur Gleichstellung).
    * @key p342/t1/satz2 -/
def nameInDerAusfertigung (a : Geschworenenart) (vorSchlussDerVerhandlungEingetreten : Bool) : Ausgang :=
  match a with
  | .geschworener => .besteht
  | .ersatzgeschworener => if vorSchlussDerVerhandlungEingetreten then .besteht else .ausgeschlossen

/-- § 342 Satz 4: Auf die in § 331 Abs 3 bezeichnete Niederschrift darf im Urteil kein Bezug genommen werden: Ein Bezug ist `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p342/t1/satz4 -/
def bezugAufDieNiederschrift (bezugGenommen : Bool) : Ausgang :=
  if bezugGenommen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0101322) zu § 342: Eine Sachverhaltsschilderung (Tatbeschreibung) ist in einem kondemnierenden Urteil des Geschworenengerichts gesetzwidrig: Im Schuldspruch ist sie `ausgeschlossen`; sonst sagt der
    Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 342. -/
def sachverhaltsschilderung (u : Urteilsart) : Ausgang :=
  match u with
  | .schuldspruch => .ausgeschlossen
  | .freispruch => .nichtGeregelt

/-- Die Quellen, aus denen das Rechtsmittelgericht den Inhalt von Urteil und Wahrspruch erhebt (RS0125533, RS0101323). -/
inductive Quelle342 where
  /-- Die Urteilsausfertigung (§§ 270, 342). -/
  | urteilsausfertigung
  /-- Das verkündete Urteil. -/
  | verkuendetesUrteil
  /-- Die bei den Akten befindliche Aufzeichnung der Fragen und Antworten. -/
  | aufzeichnungDerFragenUndAntworten
  /-- Die Wiedergabe der Fragen und Antworten in der Urteilsausfertigung. -/
  | wiedergabeInDerAusfertigung
  deriving DecidableEq, Repr

/-- Der Gegenstand, dessen Inhalt zu erheben ist. -/
inductive Erhebungsgegenstand where
  /-- Das Urteil selbst. -/
  | urteil
  /-- Der Wahrspruch der Geschworenen (samt Fragen). -/
  | wahrspruch
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125533, RS0101323, RS0101321) zu § 342: Das Rechtsmittelgericht hat stets nur aufgrund der Urteilsausfertigung zu entscheiden; weicht sie vom verkündeten Urteil ab, darf es amtswegig darauf
    keine Rücksicht nehmen (RS0125533). Der Oberste Gerichtshof ist an den dem Urteil zugrunde liegenden Wahrspruch gebunden, so wie er sich aus der bei den Akten befindlichen Aufzeichnung ergibt, nicht aber an dessen
    fehlerhafte Wiedergabe in der Urteilsausfertigung (RS0101323); allein maßgebend ist der tatsächliche Wahrspruch (RS0101321). Für das Urteil ist die Ausfertigung maßgebend (`besteht`); auf eine Abweichung des verkündeten Urteils darf das Rechtsmittelgericht nur „amtswegig“ keine Rücksicht nehmen
    (`ausgeschlossen`, wenn es um die amtswegige Prüfung geht, sonst sagt der Rechtssatz nichts, `nichtGeregelt`: ein Vorbringen des Beschwerdeführers rechnet er nicht); für den Wahrspruch die Aufzeichnung (`besteht`), die Wiedergabe in der Ausfertigung nicht (`ausgeschlossen`); die anderen Paarungen sagt kein Rechtssatz (`nichtGeregelt`).
    * Rechtsprechung zu § 342. -/
def massgebendeQuelle (g : Erhebungsgegenstand) (q : Quelle342) (amtswegigePruefung : Bool) : Ausgang :=
  match g, q with
  | .urteil, .urteilsausfertigung => .besteht
  | .urteil, .verkuendetesUrteil => if amtswegigePruefung then .ausgeschlossen else .nichtGeregelt
  | .wahrspruch, .aufzeichnungDerFragenUndAntworten => .besteht
  | .wahrspruch, .wiedergabeInDerAusfertigung => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0101317, RS0101321) zu § 342: Auslassungen und sonstige Fehler, die bei der Wiedergabe der Fragen und ihrer Beantwortung in der schriftlichen Ausfertigung des Urteils unterlaufen, stehen nicht
    unter Nichtigkeitssanktion: Bei fehlerhafter Wiedergabe ist die Nichtigkeit aus diesem Grund `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 342. -/
def nichtigkeitWegenFehlerhafterWiedergabe (wiedergabeFehlerhaft : Bool) : Ausgang :=
  if wiedergabeFehlerhaft then .ausgeschlossen else .nichtGeregelt

/-! ## § 343: Protokoll -/

/-- § 343 Abs 1 (Brücke zu §§ 271, 271a, `ProtokollHauptverhandlungUrteil`): Für die Führung des Protokolls über die Hauptverhandlung sowie über die Beratungen und Abstimmungen des Schwurgerichtshofs oder des
    Geschworenengerichts gelten die §§ 271, 271a, 272 und 305 Abs 3 mit der Maßgabe, dass stets ein Schriftführer beizuziehen ist: Ist einer beigezogen, ist die Maßgabe erfüllt (`besteht`), sonst verletzt
    (`ausgeschlossen`).
    * @key p343/abs1 -/
def schriftfuehrerBeigezogen (beigezogen : Bool) : Ausgang :=
  if beigezogen then .besteht else .ausgeschlossen

/-- § 343 Abs 1, zweiter Teil: Ein Protokollvermerk nach § 271 Abs 1a ist nicht zulässig: Der Vermerk nach § 271 Abs 1a ist `ausgeschlossen`; der Vermerk nach § 271a Abs 3 wird im Wortlaut nicht genannt
    (`nichtGeregelt`, siehe Spannungen).
    * @key p343/abs1 -/
def protokollvermerkZulaessig : Vermerkart → Ausgang
  | .nachParagraph271Abs1a => .ausgeschlossen
  | .nachParagraph271aAbs3 => .nichtGeregelt

/-- § 343 Abs 2 Satz 1: Das Hauptverhandlungsprotokoll muss auch die Namen der Geschworenen einschließlich der Ersatzgeschworenen enthalten: Geschworene und Ersatzgeschworene sind zu nennen (`besteht`).
    * @key p343/abs2/satz1 -/
def nameImProtokoll : Geschworenenart → Ausgang
  | .geschworener | .ersatzgeschworener => .besteht

/-- § 343 Abs 2 Satz 2: Ist infolge Verhinderung eines Geschworenen ein Ersatzgeschworener an dessen Stelle getreten, so ist das im Hauptverhandlungsprotokoll zu beurkunden: Bei einem Eintritt `besteht` die Pflicht;
    sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p343/abs2/satz2 -/
def eintrittDesErsatzgeschworenenBeurkunden (ersatzgeschworenerAnStelleEinesVerhindertenGetreten : Bool) : Ausgang :=
  hinreichend ersatzgeschworenerAnStelleEinesVerhindertenGetreten

/-- Rechtsprechung (RS0133773) zu § 343: Das Protokoll über die Beratung und Abstimmung des Geschworenengerichts ist nicht Gegenstand der Nichtigkeitsbeschwerde: Beim Beratungsprotokoll ist die Anfechtung des Protokolls
    `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 343. -/
def protokollAlsAnfechtungsgegenstand (istProtokollUeberBeratungUndAbstimmung : Bool) : Ausgang :=
  if istProtokollUeberBeratungUndAbstimmung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 340: Aufforderung, Eingangsformel, Verlesung, Nichtigkeit (zum Nachteil nur bei allen vier Bedingungen des Abs 4, zum Vorteil nur ohne die Erkennbarkeit fehlenden Nachteils), Rüge und beantwortete Fragen. -/
theorem verlesung_340_beispiele :
    aufforderungZurMitteilung true true true = .besteht ∧ aufforderungZurMitteilung true false true = .ausgeschlossen ∧
    aufforderungZurMitteilung false true true = .ausgeschlossen ∧ aufforderungZurMitteilung true true false = .ausgeschlossen ∧
    eingangsformel true true = .besteht ∧ eingangsformel true false = .ausgeschlossen ∧ eingangsformel false true = .ausgeschlossen ∧
    verlesungDerFragenUndDesWahrspruchs true true true = .besteht ∧ verlesungDerFragenUndDesWahrspruchs false true true = .ausgeschlossen ∧
    verlesungDerFragenUndDesWahrspruchs true false true = .ausgeschlossen ∧ verlesungDerFragenUndDesWahrspruchs true true false = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .ja .zumVorteil .nein false .nein .nein .nein .nein = .besteht ∧
    nichtigkeitWegenVerlesung .ja .zumVorteil .ja false .nein .nein .nein .nein = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .nein .zumVorteil .nein false .nein .nein .nein .nein = .nichtGeregelt ∧
    nichtigkeitWegenVerlesung .ja .zumVorteil .offen false .nein .nein .nein .nein = .offen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .ja false .ja .ja .ja .ja = .besteht ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .ja false .nein .ja .ja .ja = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .nein false .ja .nein .ja .ja = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .nein false .ja .ja .nein .ja = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .nein false .ja .ja .ja .nein = .ausgeschlossen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .nein false .ja .ja .ja .offen = .offen ∧
    nichtigkeitWegenVerlesung .ja .zumNachteil .nein true .nein .nein .nein .nein = .besteht ∧
    nichtigkeitWegenVerlesung .nein .zumNachteil .nein false .ja .ja .ja .ja = .nichtGeregelt ∧
    nichtigkeitWegenVerlesung .offen .zumNachteil .nein false .ja .ja .ja .ja = .offen ∧
    beschwerdebehauptungZurVerlesung true = .nichtGeregelt ∧ beschwerdebehauptungZurVerlesung false = .ausgeschlossen ∧
    frageIstZuVerlesen true = .besteht ∧ frageIstZuVerlesen false = .ausgeschlossen := by
  decide

/-- Beispiele zu §§ 341 bis 343: Verkündung, Gegenwart und Abwesenheit des Angeklagten, Belehrung, Ausfertigung (mit § 270 Abs 2), Namen, Bezug auf die Niederschrift, Sachverhaltsschilderung, maßgebende Quelle, Protokoll. -/
theorem verkuendung_ausfertigung_341_343_beispiele :
    verkuendungMitBegruendung .urteil true = .besteht ∧ verkuendungMitBegruendung .urteil false = .ausgeschlossen ∧
    verkuendungMitBegruendung .aussetzungsbeschluss false = .besteht ∧ verkuendungMitBegruendung .aussetzungsbeschluss true = .ausgeschlossen ∧
    verkuendungInGegenwart true true true true .andere = .besteht ∧ verkuendungInGegenwart false true true true .andere = .ausgeschlossen ∧
    verkuendungInGegenwart true false true true .andere = .ausgeschlossen ∧ verkuendungInGegenwart true true false true .andere = .ausgeschlossen ∧
    verkuendungInGegenwart true true true false .vorfuehren = .besteht ∧ verkuendungInGegenwart true true true false .zustellungInAbschrift = .besteht ∧
    verkuendungInGegenwart true true true false .andere = .nichtGeregelt ∧
    rechtsmittelbelehrung true true = .besteht ∧ rechtsmittelbelehrung true false = .ausgeschlossen ∧ rechtsmittelbelehrung false true = .nichtGeregelt ∧
    nameInDerAusfertigung .geschworener false = .besteht ∧ nameInDerAusfertigung .ersatzgeschworener false = .ausgeschlossen ∧
    nameInDerAusfertigung .ersatzgeschworener true = .besteht ∧
    bezugAufDieNiederschrift true = .ausgeschlossen ∧ bezugAufDieNiederschrift false = .nichtGeregelt ∧
    sachverhaltsschilderung .schuldspruch = .ausgeschlossen ∧ sachverhaltsschilderung .freispruch = .nichtGeregelt ∧
    massgebendeQuelle .urteil .urteilsausfertigung true = .besteht ∧ massgebendeQuelle .urteil .verkuendetesUrteil true = .ausgeschlossen ∧ massgebendeQuelle .urteil .verkuendetesUrteil false = .nichtGeregelt ∧
    massgebendeQuelle .wahrspruch .aufzeichnungDerFragenUndAntworten true = .besteht ∧ massgebendeQuelle .wahrspruch .wiedergabeInDerAusfertigung true = .ausgeschlossen ∧
    massgebendeQuelle .urteil .wiedergabeInDerAusfertigung true = .nichtGeregelt ∧
    nichtigkeitWegenFehlerhafterWiedergabe true = .ausgeschlossen ∧ nichtigkeitWegenFehlerhafterWiedergabe false = .nichtGeregelt ∧
    schriftfuehrerBeigezogen true = .besteht ∧ schriftfuehrerBeigezogen false = .ausgeschlossen ∧
    protokollvermerkZulaessig .nachParagraph271Abs1a = .ausgeschlossen ∧ protokollvermerkZulaessig .nachParagraph271aAbs3 = .nichtGeregelt ∧
    nameImProtokoll .geschworener = .besteht ∧ nameImProtokoll .ersatzgeschworener = .besteht ∧
    eintrittDesErsatzgeschworenenBeurkunden true = .besteht ∧ eintrittDesErsatzgeschworenenBeurkunden false = .nichtGeregelt ∧
    protokollAlsAnfechtungsgegenstand true = .ausgeschlossen ∧ protokollAlsAnfechtungsgegenstand false = .nichtGeregelt := by
  decide

/-- Brücke zu § 270 Abs 2: Die Ausfertigung eines Schuldspruchs mit allen Bestandteilen des § 270 Abs 2 samt Namen der Geschworenen und den Fragen ist vollständig; fehlt ein Bestandteil (hier die Erschwerungs- und
    Milderungsumstände), die Namen oder die Fragen, ist sie es nicht. -/
theorem ausfertigung_342_bruecke :
    ausfertigungVollstaendig .schuldspruch false (ausfertigungsbestandteile .schuldspruch false) true true = .besteht ∧
    ausfertigungVollstaendig .freispruch false (ausfertigungsbestandteile .freispruch false) true true = .besteht ∧
    ausfertigungVollstaendig .schuldspruch true (ausfertigungsbestandteile .schuldspruch true) true true = .besteht ∧
    ausfertigungVollstaendig .schuldspruch true (ausfertigungsbestandteile .schuldspruch false) true true = .ausgeschlossen ∧
    ausfertigungVollstaendig .schuldspruch false ((ausfertigungsbestandteile .schuldspruch false).filter (fun b => b != .erschwerungsUndMilderungsumstaende)) true true = .ausgeschlossen ∧
    ausfertigungVollstaendig .schuldspruch false (ausfertigungsbestandteile .schuldspruch false) false true = .ausgeschlossen ∧
    ausfertigungVollstaendig .schuldspruch false (ausfertigungsbestandteile .schuldspruch false) true false = .ausgeschlossen ∧
    ausfertigungVollstaendig .freispruch false (ausfertigungsbestandteile .schuldspruch false) true true = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.VerkuendungAusfertigungGeschworene
