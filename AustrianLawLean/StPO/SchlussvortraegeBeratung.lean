import AustrianLawLean.StPO.VorbereitungHauptverhandlung

/-!
# Schlussvorträge und Beratung des Schöffengerichts (§§ 255, 256, 257 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 255 (`NOR12030562`), § 256 (`NOR40093222`), § 257 (`NOR40093224`).

Das Modul rechnet, **in welcher Reihenfolge die Parteien nach dem Schluss des Beweisverfahrens sprechen** (§ 255: Ankläger, Privatbeteiligter, Antwort des Angeklagten und des Verteidigers, Schlussrede), **was der Ankläger beantragt und was nicht** (Schuld und Strafbestimmungen ja, bestimmte Strafbemessung nein), **wer getrennte Schlussvorträge verfügen kann** (§ 256) und **den Weg vom Schluss der Verhandlung in die Beratung** (§ 257: Rückzug des Schöffengerichts, Abführung des verhafteten Angeklagten, Wiedereröffnung bis zur Verkündung, Ersatzschöffe). Das Urteil selbst (§§ 258 ff) rechnen die folgenden Module.

Zitate:
* **§ 255 StPO:**
  * § 255 Abs 1 Satz 1: „Nachdem der Vorsitzende das Beweisverfahren für geschlossen erklärt hat, erhält zuerst der Ankläger das Wort, um die Ergebnisse der Beweisführung zusammenzufassen und seine Anträge sowohl wegen der Schuld des Angeklagten als auch wegen der gegen ihn anzuwendenden Strafbestimmungen zu stellen und zu begründen.“
  * § 255 Abs 1 Satz 2: „Einen bestimmten Antrag über die Bemessung der Strafe innerhalb des gesetzlichen Strafsatzes hat der Ankläger nicht zu stellen.“
  * § 255 Abs 2: „Der Privatbeteiligte erhält zunächst nach dem Staatsanwalte das Wort.“
  * § 255 Abs 3 Satz 1: „Dem Angeklagten und seinem Verteidiger steht das Recht zu, darauf zu antworten.“
  * § 255 Abs 3 Satz 2: „Findet der Staatsanwalt, der Privatankläger oder der Privatbeteiligte hierauf etwas zu erwidern, so gebührt dem Angeklagten und seinem Verteidiger jedenfalls die Schlußrede.“
* **§ 256 StPO:**
  * § 256 Abs 1: „In der Regel ist in den Schlußvorträgen über alle im Urteile zu entscheidenden Fragen ungetrennt zu verhandeln.“
  * § 256 Abs 2 Satz 1: „Doch steht es dem Vorsitzenden oder dem Schöffengericht (§ 238) frei, zu verfügen, daß die Schlußvorträge über die Schuldfrage von denen über die Strafbestimmungen, über die privatrechtlichen Ansprüche und über die Prozeßkosten zu trennen seien.“
  * § 256 Abs 2 Satz 2: „In diesen Fällen werden, nachdem das Schöffengericht über die Schuld des Angeklagten entschieden und seinen Ausspruch verkündet hat, neuerlich Schlußvorträge gehalten, die jedoch auf die noch zu entscheidenden Fragen einzuschränken sind.“
* **§ 257 StPO:**
  * § 257 Satz 1: „Nachdem der Vorsitzende die Verhandlung für geschlossen erklärt hat, zieht sich das Schöffengericht zur Urteilsfällung in das Beratungszimmer zurück.“
  * § 257 Satz 2: „Der Angeklagte wird, wenn er verhaftet ist, einstweilen aus dem Sitzungssaal abgeführt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 255: 18 Treffer, 10 gelesen; § 256: 2 Treffer, beide gelesen; § 257: 5 Treffer, alle gelesen. Nicht abgefragt: die übrigen 8 Treffer zu § 255, VwGH und VfGH.

* **OGH RS0098222** (`ECLI:AT:OGH0002:1993:RS0098222`, 14Os115/93; 1993-07-27; zu § 255): »Das Abwesenheitsverfahren und die Fällung des Abwesenheitsurteils ist bei einer wegen eines Verbrechens erhobenen Anklage nicht etwa deshalb zulässig, weil die "Anwendung eines Strafsatzes, dessen Obergrenze drei Jahre übersteigt", nicht beantragt wurde; dem Ankläger ist nämlich die Stellung eines Begehrens auf Verhängung einer bestimmten Strafe innerhalb des durch die Anklage oder durch den Strafantrag determinierten gesetzlichen Strafsatzes verwehrt (§ 255 Abs 1 letzter Satz StPO).«
  Gerechnet in `antragZuStellen`: Dem Ankläger ist die Stellung eines Begehrens auf Verhängung einer bestimmten Strafe innerhalb des Strafsatzes verwehrt (§ 255 Abs 1 letzter Satz); die Anträge zu Schuld und Strafbestimmungen bleiben.
* **OGH RS0098091** (`ECLI:AT:OGH0002:1970:RS0098091`, 12Os285/69; 10Os58/75; Ds3/85; 1986-06-02; zu § 255): »Die Ablehnung des Ersuchens des Verteidigers, dem Angeklagten selbst die Schlußrede zu bewilligen, kann nur unter den formellen Voraussetzungen des § 281 Z 4 StPO angefochten werden; lehnt daher der Vorsitzende das Ersuchen ab, muß der Verteidiger die Entscheidung des Gerichtshofes beantragen.«
  Gerechnet in `ablehnungDerSchlussredeAnfechtbar` (notwendige Bedingung, ‚nur‘: die Voraussetzungen des § 281 Z 4 mit dem Antrag auf Entscheidung des Gerichtshofes).
* **OGH RS0098227** (`ECLI:AT:OGH0002:1968:RS0098227`, 12Os84/68; 10Os58/75; 13Os167/76; 13Os44/78; 9Os139/79; 9Os169/79; 11Os65/80; Ds3/85; 1986-06-02; zu § 255): »Auch aus der gänzlichen Verweigerung des Schlußvortrages oder Schlußwortes kann der Nichtigkeitsgrund des § 281 Z 3 StPO nicht abgeleitet werden.«
  Gerechnet in `nichtigkeitWegenVerweigerungDesSchlussvortrags` (die gänzliche Verweigerung des Schlussvortrags oder Schlusswortes begründet nicht den Nichtigkeitsgrund der Z 3).
* **OGH RS0098214** (`ECLI:AT:OGH0002:1983:RS0098214`, 10Os15/83; 16Os7/92; 14Os146/93; 13Os49/96; 11Os23/24b (11Os24/24z; 11Os25/24x); 2024-03-12; zu § 255 und § 257): »Der Schluß der Verhandlung ist ein prozeßleitender, der Rechtskraft nicht fähiger Akt; die Hauptverhandlung endet weder mit den Schluß des Beweisverfahrens, noch mit dem Schluß der Verhandlung, sondern erst mit der Urteilsverkündung. Bis dahin kann - auch von Amtswegen - das Gericht die Wiedereröffnung des Beweisverfahrens beschließen.«
  Gerechnet in `wiedereroeffnungMoeglich` (Schluss der Verhandlung als prozessleitender Akt; Wiedereröffnung des Beweisverfahrens bis zur Urteilsverkündung, auch von Amts wegen).
* **OGH RS0098109** (`ECLI:AT:OGH0002:1960:RS0098109`, 8Os404/60; 1960-11-14; zu § 257): »Bis zur Urteilsverkündung können die Parteien in der Hauptverhandlung immer noch neue Anträge mit der Wirkung stellen, daß darüber vom Gericht eine Entscheidung gefällt werden muß.«
  Gerechnet in `neuerAntragMitEntscheidungspflicht` (bis zur Urteilsverkündung können neue Anträge mit der Wirkung gestellt werden, dass das Gericht entscheiden muss).
* **OGH RS0135462** (`ECLI:AT:OGH0002:2025:RS0135462`, 14Os61/23m; 2025-03-25; zu § 257): »Anders als durch § 326 erster Satz StPO wird durch § 257 StPO der zeitliche und örtliche Ablauf der Beratung des Schöffengerichts nicht vorgegeben. Dementsprechend ist zwar das Urteil unmittelbar nach der Beschlussfassung des Senats zu verkünden, weder muss jedoch die Abstimmung stets unmittelbar nach der Beratung stattfinden, noch sind Beratungspausen oder die Erstreckung der Beratung über mehrere Tage untersagt.«
  Gerechnet in `beratungsablaufZulaessig` (die Abstimmung muss nicht unmittelbar nach der Beratung stattfinden, Beratungspausen und die Erstreckung der Beratung über mehrere Tage sind nicht untersagt).
* **OGH RS0098384** (`ECLI:AT:OGH0002:1950:RS0098384`, 3Os67/50; 1950-03-22; zu § 257): »Der Ersatzschöffe hat bei den Beratungen anwesend zu sein, nur darf er an der Abstimmung nicht teilnehmen.«
  Gerechnet in `ersatzschoeffeDarf` (der Ersatzschöffe hat bei den Beratungen anwesend zu sein, darf aber an der Abstimmung nicht teilnehmen).
* **OGH RS0098901** (`ECLI:AT:OGH0002:1976:RS0098901`, 11Os135/76; 10Os94/76; 9Os82/77; 10Os64/77; 10Os155/77; 12Os63/78; 12Os150/78; 9Os142/79; 13Os129/80; 10Os38/80; 9Os81/81; 13Os80/82 (13Os157/82); 9Os74/83; 10Os132/85; 9Os196/85; 12Os3/87; 16Os53/89 (16Os54/89); 14Os23/91; 14Os23/92 (14Os24/92); 15Os140/93-12; 14Os138/95; 14Os103/96; 13Os10/97 (13Os11/97); 15Os68/98 (15Os69/98, 15Os72/98); 1998-07-02; zu § 256): »Einschränkung des Rechtsmittel-Verfahrens in analoger Anwendung des §§ 232 Abs 4 und 256 Abs 2 StPO auf die Nichtigkeitsbeschwerde des Angeklagten, wenn diesem die Ladung zum Gerichtstag nicht zugestellt werden konnte. Nach Verwerfung der Nichtigkeitsbeschwerde wurde der Akt dem Erstgericht mit dem Auftrag übermittelt, nach erfolgreicher Ausforschung des Aufenthaltsortes des angeklagten die Akten dem OLG zur Entscheidung über die Berufung gemäß § 280 StPO vorzulegen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098234** (`ECLI:AT:OGH0002:1993:RS0098234`, 15Os1/93; 1993-12-10; zu § 256): »Kein zeitlich gesonderter Vortrag von Nichtigkeitsbeschwerde und Berufung, weil § 287 Abs 3 StPO eine Trennung der Schlußvorträge nicht vorsieht und eine analoge Anwendung des § 256 Abs 2 StPO schon deshalb ausscheidet, weil das Gesetz eine getrennte Entscheidung über die Nichtigkeitsbeschwerde und über die Berufung nicht vorsieht. (Beschluß im Verhandlungsprotokoll ON 12).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0125740** (`ECLI:AT:OGH0002:2010:RS0125740`, 12Os10/10b; 2010-03-11; zu § 255): »Aus dem Verzicht auf einen Schlussvortrag durch den Staatsanwalt kann nicht eo ipso auf einen Rücktritt von der Anklage geschlossen werden. Dazu bedürfte es eines unmissverständlichen Akts, also einer ausdrücklichen oder wenigstens sinngemäßen, aber nach dem Erklärungsinhalt eindeutigen Bekundung. Bloßes Schweigen oder der Verzicht auf ein Plädoyer beinhalten allerdings keine schlüssige Erklärung im Sinn eines Verfolgungsverzichts nach § 259 Z 2 StPO.«
  Gerechnet im Modul `BeweiswuerdigungFreispruch` (Funktion `ruecktrittDurchVerhalten`, § 259 Z 2): Verzicht auf den Schlussvortrag und bloßes Schweigen sind kein Rücktritt von der Anklage.
* **OGH RS0098016** (`ECLI:AT:OGH0002:1991:RS0098016`, 15Os68/91; 14Os100/04; 12Os143/04; 13Os136/18a; 13Os26/22f; 13Os38/23x; 13Os5/24w; 13Os1/25h; 14Os61/23m; 13Os77/25k; 2025-10-15; zu § 255): »Der Vortrag der Anklage und eine allfällige Gegenäußerung (§ 244 Abs 1 und 3 StPO) müssen im Hauptverhandlungsprotokoll ebensowenig wie die Schlußvorträge der Parteien (§ 255 StPO) im einzelnen festgehalten werden, weil sie keine Beweismittel darstellen (vgl § 271 Abs 3 StPO); es genügt insoweit die Beurkundung der Einhaltung der wesentlichen Förmlichkeiten (§ 271 Abs 1 StPO).«
  Gerechnet in `BeginnHauptverhandlung.imEinzelnenImProtokoll` (die Schlussvorträge müssen im Hauptverhandlungsprotokoll nicht im Einzelnen festgehalten werden, weil sie keine Beweismittel sind).
* **OGH RS0099297** (`ECLI:AT:OGH0002:1996:RS0099297`, 13Os49/96; 1996-06-05; zu § 255): »Eine erst nach dem bloß prozeßleitend verfügten (§ 255 Abs 1 StPO) Schluß des Beweisverfahrens verlesene Zeugenaussage ist dennoch in der Hauptverhandlung vorgekommen.«
  Gerechnet in `VerlesungProtokolle.inDerHauptverhandlungVorgekommen` (die Beweisverlesung nach dem prozessleitenden Schluss des Beweisverfahrens ist dennoch in der Hauptverhandlung vorgekommen: der Schluss ändert an der Verlesungszulässigkeit nichts).
* **OGH RS0098239** (`ECLI:AT:OGH0002:1979:RS0098239`, 9Os123/78; 10Os45/80; 12Os70/82 (12Os71/82); 12Os143/82 (12Os147/82); 15Os70/07v (15Os78/07w); 2007-06-28; zu § 257): »Das richtig und vollständig verkündete Urteil kann in den im § 270 Abs 3 StPO genannten Teilen nur mehr im Rechtsmittelweg geändert werden. Eine nach Verkündung erfolgte nachträgliche Ergänzung auf Grund ergänzender Beratung ist gemäß § 281 Abs 1 Z 9 lit b StPO nichtig.«
  Gerechnet im Modul `UrteilVerkuendungAusfertigung` (Funktion `aenderungNachVerkuendung`, § 270 Abs 3).
* **OGH RS0111353** (`ECLI:AT:OGH0002:1998:RS0111353`, 11Os96/98; 13Os169/99; 2000-06-07; zu § 255): »Die Tatsache, daß dem Verteidiger und/oder dem Angeklagten gemäß § 255 Abs 3 StPO das Recht auf einen Schlußvortrag eingeräumt wurde, vermag für sich allein die nach § 365 Abs 2 StPO zwingende Vernehmung zu den privatrechtlichen Ansprüchen - ohne einer (von der Judikatur als ausreichend erachteten) ausdrücklichen Aufforderung zu einer solchen Stellungnahme - nicht zu ersetzen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0119221** (`ECLI:AT:OGH0002:2004:RS0119221`, 11Os47/04; 15Os27/16h; 13Os145/18z; 13Os126/21k; 13Os18/22d; 13Os1/23f; 14Os43/23i; 13Os100/23i; 15Os45/24t; 14Os21/25g; 14Os66/25z (14Os67/25x); 13Os51/26p; 12Os56/26s (12Os57/26p); 2026-09-15; zu § 255): »Der Schlussvortrag des Verteidigers bedarf keiner Erörterung im Urteil und kann nicht Gegenstand der Rüge aus § 281 Abs 1 Z 5 StPO sein. Der Inhalt des Schlussvortrags des Verteidigers ist weder Teil der Vernehmung des Angeklagten noch kommt ihm sonst Beweismittelcharakter zu.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0120036** (`ECLI:AT:OGH0002:2005:RS0120036`, 11Os46/05g; 2005-06-07; zu § 255): »Gegenstand einer Anklage ist (nur) ein dem Gericht gegenüber erklärter formeller Antrag des berechtigten Anklägers auf Verfolgung einer individuell bestimmten Person unter der Behauptung, diese habe eine individuell bestimmte strafbare Handlung begangen, und dem Ziel, das Gericht möge im Rahmen einer durchzuführenden Hauptverhandlung den Vorwurf überprüfen und im Fall seiner Überzeugung von dessen Richtigkeit einen Schuldspruch fällen. Ein Antrag auf Verhängung einer (bestimmten) Sanktion ist hingegen nicht vorgesehen und somit auch nicht erforderlich (vgl §255 Abs1 letzterSatz StPO). Für einen Unterbringungsantrag nach §429 Abs1 StPO gelten die Bestimmungen über die Anklageschrift sinngemäß. Demgemäß muss der Antrag (nur) einen Anklagetenor enthalten, in dem die Anlasstat mit allen im §207 Abs2 Z1 bis3 StPO angeführten Angaben und Benennungen zu individualisieren ist.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0098901 (OGH, zu § 256): Es betrifft die analoge Anwendung der §§ 232 Abs 4 und 256 Abs 2 auf das Rechtsmittelverfahren (Nichtigkeitsbeschwerde des Angeklagten, dem die Ladung zum Gerichtstag nicht zugestellt werden konnte); das Rechtsmittelverfahren ist nicht Teil dieses Pakets.
* RS0098234 (OGH, zu § 256): Es sagt, dass eine analoge Anwendung des § 256 Abs 2 auf einen getrennten Vortrag von Nichtigkeitsbeschwerde und Berufung ausscheidet (§ 287 Abs 3); das Rechtsmittelverfahren ist nicht Teil dieses Pakets.
* RS0111353 (OGH, zu § 255 Abs 3): Es betrifft die Vernehmung zu den privatrechtlichen Ansprüchen (§ 365 Abs 2, frühere Zählung) und sagt nur, dass das Recht auf den Schlussvortrag sie nicht ersetzt; eine Voraussetzung für eine Rechenregel nennt es nicht.
* RS0119221 (OGH, zu § 255): Der Schlussvortrag des Verteidigers bedarf keiner Erörterung im Urteil und ist nicht Gegenstand der Rüge nach Z 5; das ist eine Aussage zur Rechtsmittelrüge ohne Voraussetzung, die einen Ausgang erzeugen könnte.
* RS0120036 (OGH, zu § 255 Abs 1 letzter Satz): Es betrifft den Gegenstand der Anklage und den Unterbringungsantrag nach § 429 Abs 1; zum Schlussvortrag nimmt es nur Bezug auf den Satz, den RS0098222 rechnet.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Der Ankläger‘ in § 255 Abs 1 Satz 1:** Das Modell reiht den Staatsanwalt und den Privatankläger als Ankläger an die erste Stelle; ob der Subsidiarankläger ebenfalls Ankläger im Sinn des § 255 ist, sagt der Text nicht (kein Rang, ‚nicht geregelt‘).
* **Gegenrichtung der Reihenfolge in § 255 Abs 1 bis 3:** Der Text nennt die Reihenfolge nur in einer Richtung (‚zuerst‘ der Ankläger, der Privatbeteiligte ‚zunächst nach dem Staatsanwalte‘, der Angeklagte ‚darauf‘ zu antworten); dass die umgekehrte Reihenfolge ausgeschlossen ist, ist ein Umkehrschluss aus ‚zuerst‘ und ‚darauf zu antworten‘, kein Wortlaut. Vom Privatbeteiligten zum Angeklagten sagt der Text die Reihenfolge nur mittelbar (‚darauf‘ bezieht sich auf die Vorträge des Anklägers und des Privatbeteiligten). Das Modell rechnet die Gegenrichtung als `ausgeschlossen`, kennzeichnet sie aber als Lesart (siehe `sprichtVor`).
* **‚Darauf zu antworten‘ in § 255 Abs 3 Satz 1:** Das Modell liest ‚darauf‘ als die Vorträge nach Abs 1 und 2; die Reihenfolge von Angeklagtem und Verteidiger untereinander sagt der Text nicht (gleicher Rang, ‚nicht geregelt‘).
* **‚Findet … etwas zu erwidern‘ in § 255 Abs 3 Satz 2:** Das Modell nimmt die Erwiderung als Tatsache (hinreichende Bedingung für die Schlussrede); ohne Erwiderung sagt Satz 2 nichts (‚nicht geregelt‘), Satz 1 bleibt unberührt.
* **‚In der Regel‘ in § 256 Abs 1:** Das Modell liest die Regel als Grundsatz ohne Rechtsfolge bei Abweichung; ohne Verfügung nach Abs 2 besteht der Grundsatz, mit der Verfügung sagt Abs 1 nichts.

## Befunde

* **Reihenfolge und Anträge (`vortrag_beispiele_255`):** Der Ankläger spricht vor dem Privatbeteiligten, beide vor dem Angeklagten und dem Verteidiger; der Ankläger beantragt Schuld und Strafbestimmungen, nicht die Bemessung der Strafe im Strafsatz.
* **Trennung (`trennung_beispiele_256`):** Der Vorsitzende oder das Schöffengericht kann getrennte Schlussvorträge verfügen; nach dem Schuldspruch gibt es neue Schlussvorträge, die sich auf die noch offenen Fragen beschränken.
* **Beratung (`beratung_beispiele_257`):** Wiedereröffnung und neue Anträge sind bis zur Urteilsverkündung möglich; Beratungspausen und mehrtägige Beratung sind nicht untersagt; der Ersatzschöffe ist anwesend, stimmt aber nicht mit ab.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet den Ablauf, nicht die Rechtsmittel gegen ihn.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 31 Mutanten, 29 gültig, 27 getötet, 2 überlebt, 2 ungültig. Die 2 Überlebenden ändern in `vortragsrang` die Rangzahlen so, dass die Reihenfolge gleich bleibt (1 → 0 beim Ankläger, 3 → 4 beim Angeklagten); nur die Reihenfolge wird verglichen, sie sind gleichwertig. Definitionen ohne gültigen Mutanten (Aufzählungen und `match`): `antwortrecht`, `antragZuStellen`, `wiedereroeffnungMoeglich`, `neuerAntragMitEntscheidungspflicht`, `trennungVerfuegen`, `beratungsablaufZulaessig`, `ersatzschoeffeDarf`.

## Nicht modelliert

* Die Rechtsmittelfragen zu Schlussvorträgen (RS0119221, RS0098901, RS0098234) und die Beratung selbst (Abstimmung im Senat nach den §§ 40 bis 42, siehe `StPO.SenatAbstimmung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 255, 256, 257 StPO, OGH RS0098222, RS0098091, RS0098227, RS0098214, RS0098109, RS0135462, RS0098384 | `vortrag_beispiele_255`, `trennung_beispiele_256`, `beratung_beispiele_257`

namespace AustrianLawLean.StPO.SchlussvortraegeBeratung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 255: Reihenfolge der Schlussvorträge und Anträge des Anklägers -/

/-- Der Rang einer Rolle im Schlussvortrag: zuerst der Ankläger (Staatsanwalt, Privatankläger; Rang 1), zunächst nach dem Staatsanwalt der Privatbeteiligte (Rang 2), danach darf der Angeklagte und sein Verteidiger darauf antworten (Rang 3). Wer der Text nicht nennt (Subsidiarankläger, Haftungsbeteiligter, Zeuge, Opfer ohne Privatbeteiligung), hat keinen Rang (`none`, ‚nicht geregelt‘).
    * @key p255/abs1/satz1
    * @key p255/abs2
    * @key p255/abs3/satz1 -/
def vortragsrang : Rolle → Option Nat
  | .staatsanwaltschaft | .privatanklaeger => some 1
  | .privatbeteiligter => some 2
  | .angeklagter | .verteidiger => some 3
  | _ => none

/-- § 255 Abs 1 Satz 1, Abs 2 und Abs 3 Satz 1: Nachdem der Vorsitzende das Beweisverfahren für geschlossen erklärt hat, erhält zuerst der Ankläger das Wort; der Privatbeteiligte erhält zunächst nach dem Staatsanwalt das Wort; dem Angeklagten und seinem Verteidiger steht das Recht zu, darauf zu antworten. Spricht `a` vor `b` (niedrigerer Rang), besteht die Reihenfolge (`besteht`); spräche `a` nach `b`, ist sie ausgeschlossen (`ausgeschlossen`; das ist ein Umkehrschluss aus ‚zuerst‘ und ‚darauf zu antworten‘, der Text nennt nur die erste Richtung); bei gleichem Rang (Staatsanwalt und Privatankläger, Angeklagter und Verteidiger) und für Rollen ohne Rang sagt der Text nichts (`nichtGeregelt`).
    * @key p255/abs1/satz1
    * @key p255/abs2
    * @key p255/abs3/satz1 -/
def sprichtVor (a b : Rolle) : Ausgang :=
  match vortragsrang a, vortragsrang b with
  | some x, some y => if x < y then .besteht else if y < x then .ausgeschlossen else .nichtGeregelt
  | _, _ => .nichtGeregelt

/-- § 255 Abs 3 Satz 1: Dem Angeklagten und seinem Verteidiger steht das Recht zu, auf die Vorträge zu antworten (`besteht`); für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p255/abs3/satz1 -/
def antwortrecht (r : Rolle) : Ausgang :=
  match r with
  | .angeklagter | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- § 255 Abs 3 Satz 2: Findet der Staatsanwalt, der Privatankläger oder der Privatbeteiligte hierauf etwas zu erwidern, so gebührt dem Angeklagten und seinem Verteidiger jedenfalls die Schlussrede (hinreichende Bedingung: bei Erwiderung `besteht`; ohne Erwiderung sagt Satz 2 nichts, `nichtGeregelt`; für andere Rollen ebenso).
    * @key p255/abs3/satz2 -/
def schlussredeGebuehrt (r : Rolle) (erwiderungDerAnklaegerOderPrivatbeteiligten : Bool) : Ausgang :=
  match r with
  | .angeklagter | .verteidiger => if erwiderungDerAnklaegerOderPrivatbeteiligten then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Der Gegenstand eines Antrags des Anklägers im Schlussvortrag. -/
inductive Antragsgegenstand where
  /-- Die Schuld des Angeklagten. -/
  | schuld
  /-- Die gegen ihn anzuwendenden Strafbestimmungen. -/
  | strafbestimmungen
  /-- Die Bemessung der Strafe innerhalb des gesetzlichen Strafsatzes. -/
  | strafbemessungImStrafsatz
  deriving DecidableEq, Repr

/-- § 255 Abs 1 Satz 1 und 2 mit RS0098222: Der Ankläger erhält das Wort, um seine Anträge sowohl wegen der Schuld des Angeklagten als auch wegen der anzuwendenden Strafbestimmungen zu stellen und zu begründen (die Befugnis besteht, `besteht`); einen bestimmten Antrag über die Bemessung der Strafe innerhalb des gesetzlichen Strafsatzes hat er nicht zu stellen, das Begehren ist ihm verwehrt (`ausgeschlossen`, RS0098222).
    * @key p255/abs1/satz1
    * @key p255/abs1/satz2 -/
def antragZuStellen : Antragsgegenstand → Ausgang
  | .schuld | .strafbestimmungen => .besteht
  | .strafbemessungImStrafsatz => .ausgeschlossen

/-- Rechtsprechung (RS0098091) zu § 255 Abs 3: Die Ablehnung des Ersuchens des Verteidigers, dem Angeklagten selbst die Schlussrede zu bewilligen, kann nur unter den formellen Voraussetzungen des § 281 Z 4 angefochten werden: Der Verteidiger muss die Entscheidung des Gerichtshofes beantragt haben. Ohne diesen Antrag ist die Anfechtung ausgeschlossen (`ausgeschlossen`); mit ihm folgt daraus allein nichts (`nichtGeregelt`, die weiteren Voraussetzungen des § 281 Z 4 sind nicht gerechnet).
    * Rechtsprechung zu § 255. -/
def ablehnungDerSchlussredeAnfechtbar (entscheidungDesGerichtshofesBeantragt : Bool) : Ausgang :=
  if entscheidungDesGerichtshofesBeantragt then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0098227) zu § 255: Auch aus der gänzlichen Verweigerung des Schlussvortrags oder Schlusswortes kann der Nichtigkeitsgrund des § 281 Z 3 nicht abgeleitet werden: Bei Verweigerung ist dieser Grund ausgeschlossen (`ausgeschlossen`); wurde nichts verweigert, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 255. -/
def nichtigkeitWegenVerweigerungDesSchlussvortrags (schlussvortragOderSchlusswortGaenzlichVerweigert : Bool) : Ausgang :=
  if schlussvortragOderSchlusswortGaenzlichVerweigert then .ausgeschlossen else .nichtGeregelt

/-- Der Stand der Hauptverhandlung bis zum Urteil. -/
inductive Verhandlungsstand where
  /-- Das Beweisverfahren läuft noch. -/
  | beweisverfahrenOffen
  /-- Der Vorsitzende hat das Beweisverfahren für geschlossen erklärt (§ 255 Abs 1). -/
  | beweisverfahrenGeschlossen
  /-- Der Vorsitzende hat die Verhandlung für geschlossen erklärt (§ 257 Satz 1). -/
  | verhandlungGeschlossen
  /-- Das Urteil ist verkündet; die Hauptverhandlung ist beendet. -/
  | urteilVerkuendet
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098214) zu § 255 und § 257: Der Schluss der Verhandlung ist ein prozessleitender, der Rechtskraft nicht fähiger Akt; die Hauptverhandlung endet erst mit der Urteilsverkündung, bis dahin kann das Gericht, auch von Amts wegen, die Wiedereröffnung des Beweisverfahrens beschließen: Nach dem Schluss des Beweisverfahrens oder der Verhandlung besteht die Befugnis (`besteht`); solange das Beweisverfahren offen ist, gibt es nichts wiederzueröffnen, und nach der Verkündung nennt der Rechtssatz sie nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 255 und § 257. -/
def wiedereroeffnungMoeglich : Verhandlungsstand → Ausgang
  | .beweisverfahrenGeschlossen | .verhandlungGeschlossen => .besteht
  | .beweisverfahrenOffen | .urteilVerkuendet => .nichtGeregelt

/-- Rechtsprechung (RS0098109) zu § 257: Bis zur Urteilsverkündung können die Parteien in der Hauptverhandlung immer noch neue Anträge mit der Wirkung stellen, dass darüber das Gericht entscheiden muss (`besteht`); nach der Verkündung nennt der Rechtssatz es nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 257. -/
def neuerAntragMitEntscheidungspflicht : Verhandlungsstand → Ausgang
  | .urteilVerkuendet => .nichtGeregelt
  | _ => .besteht

/-- Beispiele zu § 255: Der Staatsanwalt spricht vor dem Privatbeteiligten und beide vor dem Angeklagten und dem Verteidiger; die umgekehrte Folge ist ausgeschlossen; gleicher Rang und fehlender Rang sind nicht geregelt; die Schlussrede gebührt bei Erwiderung; der Ankläger beantragt Schuld und Strafbestimmungen, nicht die Bemessung im Strafsatz. -/
theorem vortrag_beispiele_255 :
    sprichtVor .staatsanwaltschaft .privatbeteiligter = .besteht ∧ sprichtVor .privatbeteiligter .angeklagter = .besteht ∧
    sprichtVor .privatanklaeger .verteidiger = .besteht ∧ sprichtVor .angeklagter .staatsanwaltschaft = .ausgeschlossen ∧
    sprichtVor .angeklagter .privatbeteiligter = .ausgeschlossen ∧ sprichtVor .angeklagter .verteidiger = .nichtGeregelt ∧
    sprichtVor .staatsanwaltschaft .privatanklaeger = .nichtGeregelt ∧ sprichtVor .subsidiaranklaeger .angeklagter = .nichtGeregelt ∧
    sprichtVor .angeklagter .zeuge = .nichtGeregelt ∧
    antwortrecht .angeklagter = .besteht ∧ antwortrecht .verteidiger = .besteht ∧ antwortrecht .privatbeteiligter = .nichtGeregelt ∧
    schlussredeGebuehrt .angeklagter true = .besteht ∧ schlussredeGebuehrt .verteidiger true = .besteht ∧
    schlussredeGebuehrt .angeklagter false = .nichtGeregelt ∧ schlussredeGebuehrt .staatsanwaltschaft true = .nichtGeregelt ∧
    antragZuStellen .schuld = .besteht ∧ antragZuStellen .strafbestimmungen = .besteht ∧
    antragZuStellen .strafbemessungImStrafsatz = .ausgeschlossen ∧
    ablehnungDerSchlussredeAnfechtbar false = .ausgeschlossen ∧ ablehnungDerSchlussredeAnfechtbar true = .nichtGeregelt ∧
    nichtigkeitWegenVerweigerungDesSchlussvortrags true = .ausgeschlossen ∧
    nichtigkeitWegenVerweigerungDesSchlussvortrags false = .nichtGeregelt := by
  decide

/-! ## § 256: Trennung der Schlussvorträge -/

/-- § 256 Abs 1: In der Regel ist in den Schlussvorträgen über alle im Urteil zu entscheidenden Fragen ungetrennt zu verhandeln. Ohne Verfügung nach Abs 2 besteht der Grundsatz (`besteht`); mit ihr sagt Abs 1 nichts über den Fall (`nichtGeregelt`, die Regel ist keine Ausschlussnorm).
    * @key p256/abs1 -/
def ungetrenntVerhandeln (trennungVerfuegt : Bool) : Ausgang :=
  if trennungVerfuegt then .nichtGeregelt else .besteht

/-- Wer eine getrennte Verhandlung der Schlussvorträge verfügen könnte. -/
inductive Verfuegender where
  | vorsitzender
  | schoeffengericht
  /-- Ein Beteiligter oder eine andere Person als Vorsitzender und Schöffengericht. -/
  | beteiligter
  deriving DecidableEq, Repr

/-- § 256 Abs 2 Satz 1: Es steht dem Vorsitzenden oder dem Schöffengericht (§ 238) frei, zu verfügen, dass die Schlussvorträge über die Schuldfrage von denen über die Strafbestimmungen, die privatrechtlichen Ansprüche und die Prozesskosten zu trennen sind: Die Befugnis besteht für den Vorsitzenden und das Schöffengericht (`besteht`); für andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p256/abs2/satz1 -/
def trennungVerfuegen : Verfuegender → Ausgang
  | .vorsitzender | .schoeffengericht => .besteht
  | .beteiligter => .nichtGeregelt

/-- § 256 Abs 2 Satz 2: In diesen Fällen werden, nachdem das Schöffengericht über die Schuld des Angeklagten entschieden und seinen Ausspruch verkündet hat, neuerlich Schlussvorträge gehalten, die auf die noch zu entscheidenden Fragen einzuschränken sind. Nur für den Fall der Trennung und nach der Verkündung des Schuldausspruchs gilt der Satz (sonst `nichtGeregelt`); dann besteht der Gegenstand für noch zu entscheidende Fragen (`besteht`) und ist für schon entschiedene ausgeschlossen (`ausgeschlossen`).
    * @key p256/abs2/satz2 -/
def neuerlicherSchlussvortrag (trennungVerfuegt schuldAusspruchVerkuendet frageNochZuEntscheiden : Bool) : Ausgang :=
  if !(trennungVerfuegt && schuldAusspruchVerkuendet) then .nichtGeregelt
  else if frageNochZuEntscheiden then .besteht else .ausgeschlossen

/-- Beispiele zu § 256: Ohne Trennung gilt der Grundsatz, mit ihr nicht; die Trennung können der Vorsitzende und das Gericht verfügen; neue Schlussvorträge nach der Verkündung des Schuldausspruchs betreffen nur noch offene Fragen. -/
theorem trennung_beispiele_256 :
    ungetrenntVerhandeln false = .besteht ∧ ungetrenntVerhandeln true = .nichtGeregelt ∧
    trennungVerfuegen .vorsitzender = .besteht ∧ trennungVerfuegen .schoeffengericht = .besteht ∧
    trennungVerfuegen .beteiligter = .nichtGeregelt ∧
    neuerlicherSchlussvortrag true true true = .besteht ∧ neuerlicherSchlussvortrag true true false = .ausgeschlossen ∧
    neuerlicherSchlussvortrag false true true = .nichtGeregelt ∧ neuerlicherSchlussvortrag true false true = .nichtGeregelt := by
  decide

/-! ## § 257: Beratung -/

/-- § 257 Satz 1: Nachdem der Vorsitzende die Verhandlung für geschlossen erklärt hat, zieht sich das Schöffengericht zur Urteilsfällung in das Beratungszimmer zurück (`besteht`, wenn die Verhandlung für geschlossen erklärt wurde; sonst sagt der Satz nichts, `nichtGeregelt`).
    * @key p257/t1/satz1 -/
def rueckzugZurBeratung (verhandlungFuerGeschlossenErklaert : Bool) : Ausgang :=
  if verhandlungFuerGeschlossenErklaert then .besteht else .nichtGeregelt

/-- § 257 Satz 2: Der Angeklagte wird, wenn er verhaftet ist, einstweilen aus dem Sitzungssaal abgeführt (`besteht` bei Verhaftung; sonst `nichtGeregelt`).
    * @key p257/t1/satz2 -/
def abfuehrungDesAngeklagten (verhaftet : Bool) : Ausgang :=
  if verhaftet then .besteht else .nichtGeregelt

/-- Eine Ablaufform der Beratung, die RS0135462 nennt. -/
inductive Beratungsablauf where
  | abstimmungNichtUnmittelbarNachBeratung
  | beratungspause
  | beratungUeberMehrereTage
  /-- Ein anderer Ablauf. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0135462) zu § 257: § 257 gibt den zeitlichen und örtlichen Ablauf der Beratung nicht vor; die Abstimmung muss nicht stets unmittelbar nach der Beratung stattfinden, Beratungspausen und die Erstreckung der Beratung über mehrere Tage sind nicht untersagt (`besteht`: zulässig); für einen anderen Ablauf sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 257. -/
def beratungsablaufZulaessig : Beratungsablauf → Ausgang
  | .abstimmungNichtUnmittelbarNachBeratung | .beratungspause | .beratungUeberMehrereTage => .besteht
  | .sonstiger => .nichtGeregelt

/-- Eine Handlung des Ersatzschöffen bei der Beratung. -/
inductive Beratungshandlung where
  | anwesenheit
  | abstimmung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098384) zu § 257: Der Ersatzschöffe hat bei den Beratungen anwesend zu sein (`besteht`), darf aber an der Abstimmung nicht teilnehmen (`ausgeschlossen`).
    * Rechtsprechung zu § 257. -/
def ersatzschoeffeDarf : Beratungshandlung → Ausgang
  | .anwesenheit => .besteht
  | .abstimmung => .ausgeschlossen

/-- Beispiele zu § 257: Wiedereröffnung und neue Anträge sind bis zur Verkündung möglich; der Rückzug und die Abführung hängen an Schluss und Haft; Beratungspausen sind zulässig; der Ersatzschöffe ist anwesend und stimmt nicht mit. -/
theorem beratung_beispiele_257 :
    wiedereroeffnungMoeglich .beweisverfahrenGeschlossen = .besteht ∧ wiedereroeffnungMoeglich .verhandlungGeschlossen = .besteht ∧
    wiedereroeffnungMoeglich .beweisverfahrenOffen = .nichtGeregelt ∧ wiedereroeffnungMoeglich .urteilVerkuendet = .nichtGeregelt ∧
    neuerAntragMitEntscheidungspflicht .beweisverfahrenOffen = .besteht ∧ neuerAntragMitEntscheidungspflicht .verhandlungGeschlossen = .besteht ∧
    neuerAntragMitEntscheidungspflicht .urteilVerkuendet = .nichtGeregelt ∧
    rueckzugZurBeratung true = .besteht ∧ rueckzugZurBeratung false = .nichtGeregelt ∧
    abfuehrungDesAngeklagten true = .besteht ∧ abfuehrungDesAngeklagten false = .nichtGeregelt ∧
    beratungsablaufZulaessig .beratungspause = .besteht ∧ beratungsablaufZulaessig .beratungUeberMehrereTage = .besteht ∧
    beratungsablaufZulaessig .abstimmungNichtUnmittelbarNachBeratung = .besteht ∧ beratungsablaufZulaessig .sonstiger = .nichtGeregelt ∧
    ersatzschoeffeDarf .anwesenheit = .besteht ∧ ersatzschoeffeDarf .abstimmung = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.SchlussvortraegeBeratung
