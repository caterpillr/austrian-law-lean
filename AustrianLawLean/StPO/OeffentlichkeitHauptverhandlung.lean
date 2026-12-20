import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Öffentlichkeit der Hauptverhandlung vor dem Schöffengericht (§§ 228, 229, 230, 230a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 228 (`NOR40092958`), § 229 (`NOR40092959`), § 230 (`NOR40173773`), § 230a (`NOR12030535`).

Das Modul rechnet, **wann die Hauptverhandlung öffentlich ist und wann die Öffentlichkeit ausgeschlossen ist** (§ 228 Abs 1 und die Rechtssätze zur faktischen Beschränkung und zur Nichtigkeit), **wer teilnehmen darf** (Abs 2: Waffen; Abs 3: Unmündige), **welche Aufnahmen unzulässig sind** (Abs 4, auch zum Live-Ticker), **wann die Öffentlichkeit ausgeschlossen werden darf, wer entscheidet und wie** (§ 229), **wer sich nach einem Ausschluss entfernen muss und wer bleiben darf** (§ 230) und **was nach dem Ausschluss veröffentlicht werden darf** (§ 230a). Brücken führen zu `StPO.VorbereitungHauptverhandlung` (Rolle, Beteiligte), `StPO.ZeugenvernehmungDurchfuehrung` (§ 160: Vertrauensperson; § 162: Identitätsschutz) und `StPO.SachlicheZustaendigkeit` (Schöffengericht).

Zitate:
* **§ 228 StPO:**
  * § 228 Abs 1: „Die Hauptverhandlung ist öffentlich bei sonstiger Nichtigkeit.“
  * § 228 Abs 2 Satz 1: „An einer Hauptverhandlung dürfen nur unbewaffnete Personen als Beteiligte oder Zuhörer teilnehmen.“
  * § 228 Abs 2 Satz 2: „Doch darf Personen, die wegen ihres öffentlichen Dienstes zum Tragen einer Waffe verpflichtet sind oder denen nach den §§ 2 und 8 des Gerichtsorganisationsgesetzes die Mitnahme einer Waffe gestattet worden ist, die Anwesenheit deswegen nicht verweigert werden.“
  * § 228 Abs 3: „Unmündige können als Zuhörer von der Hauptverhandlung ausgeschlossen werden, sofern durch ihre Anwesenheit eine Gefährdung ihrer persönlichen Entwicklung zu besorgen wäre.“
  * § 228 Abs 4: „Fernseh- und Hörfunkaufnahmen und -übertragungen sowie Film- und Fotoaufnahmen von Verhandlungen der Gerichte sind unzulässig.“
* **§ 229 StPO:**
  * § 229 Abs 1 Satz 1: „Die Öffentlichkeit einer Hauptverhandlung darf von Amts wegen oder auf Antrag eines Beteiligten des Verfahrens oder eines Opfers ausgeschlossen werden:“
  * § 229 Abs 1 Z 1: „wegen Gefährdung der öffentlichen Ordnung oder der nationalen Sicherheit;“
  * § 229 Abs 1 Z 2: „vor Erörterung des persönlichen Lebens- oder Geheimnisbereiches eines Angeklagten, Opfers, Zeugen oder Dritten;“
  * § 229 Abs 1 Z 3: „zum Schutz der Identität eines Zeugen oder eines Dritten aus den in § 162 angeführten Gründen.“
  * § 229 Abs 2 Satz 1: „Über einen Ausschluss gemäß Abs. 1 entscheidet das Schöffengericht in jeder Lage des Verfahrens mit Beschluss.“
  * § 229 Abs 2 Satz 2: „Der Ausschluss kann das gesamte Verfahren oder einen Teil dessen umfassen, insoweit dies bei Überwiegen der schutzwürdigen Interessen (Abs. 1) geboten ist.“
  * § 229 Abs 3: „Ein Beschluss gemäß Abs. 2 ist samt Gründen in öffentlicher Sitzung zu verkünden; gegen ihn steht ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel nicht zu.“
  * § 229 Abs 4: „Die Verkündung des Urteils (§§ 259, 260) hat stets in öffentlicher Sitzung zu erfolgen.“
* **§ 230 StPO:**
  * § 230 Abs 1: „Nach der öffentlichen Verkündung dieses Beschlusses müssen sich alle Zuhörer entfernen.“
  * § 230 Abs 2 Satz 1: „Richter und Staatsanwälte des Dienststandes, Richteramtsanwärter und Rechtspraktikanten sowie die in § 48 Abs. 1 Z 5 genannten Personen dürfen niemals ausgeschlossen werden.“
  * § 230 Abs 2 Satz 2: „Angeklagte, Opfer, Privatbeteiligte oder Privatankläger können verlangen, dass drei Personen ihres Vertrauens der Zutritt gestattet werde.“
  * § 230 Abs 2 Satz 3: „§ 160 Abs. 2 und 3 ist sinngemäß anzuwenden.“
* **§ 230a StPO:**
  * § 230a Satz 1: „Soweit die Öffentlichkeit einer Verhandlung ausgeschlossen worden ist, ist es untersagt, Mitteilungen daraus zu veröffentlichen.“
  * § 230a Satz 2: „Auch kann das Gericht den anwesenden Personen die Geheimhaltung der Tatsachen zur Pflicht machen, die durch die Verhandlung zu ihrer Kenntnis gelangen.“
  * § 230a Satz 3: „Dieser Beschluß ist im Verhandlungsprotokoll zu beurkunden.“
  * § 230a Satz 4: „(BGBl. Nr. 423/1974, Art. I Z. 70)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 228: 41 Treffer, 10 gelesen; § 229: 26 Treffer, 10 gelesen; § 230: 1 Treffer, gelesen; § 230a: 1 Treffer, gelesen. Nicht abgefragt: die übrigen 31 Treffer zu § 228 und 16 zu § 229 sowie VwGH und VfGH.

* **OGH RS0098132** (`ECLI:AT:OGH0002:1985:RS0098132`, 12Os55/85; 2025-09-24; zu § 228): »Eine Nichtigkeit nach sich ziehende Verletzung des § 228 StPO liegt nur dann vor, wenn die Öffentlichkeit der Hauptverhandlung sachlich ungerechtfertigt ausgeschlossen wird. Die Missachtung der Formvorschriften des § 229 StPO ist nicht mit Nichtigkeit bedroht.«
  Gerechnet in `nichtigkeitDurchVerstoss`.
* **OGH RS0117048** (`ECLI:AT:OGH0002:2002:RS0117048`, 15Os61/02; 2026-10-20; zu § 228): »Ein nichtigkeitsbegründender Ausschluss der Öffentlichkeit kann - selbst ohne formellen Ausschluss der Öffentlichkeit gemäß § 229 Abs 1 StPO - auch durch faktische Hinderung Interessierter, an der Hauptverhandlung teilzunehmen, verwirklicht werden.«
  Gerechnet in `oeffentlichkeitAusgeschlossen` (faktische Hinderung).
* **OGH RS0098120** (`ECLI:AT:OGH0002:1990:RS0098120`, 11Os28/90; 2021-10-22; zu § 228): »Ein Ausschluss der Öffentlichkeit - womit die allgemeine Volksöffentlichkeit gemeint ist (EvBl 1978/49 = ÖJZ-LSK 1977/383 bis 387 = RZ 1977/138) - liegt nur dann vor, wenn die angeordnete generelle Maßnahme des Gerichtes so weit geht, dass die Kontrollfunktion der Allgemeinheit gegenüber der Gerichtsbarkeit wesentlich eingeschränkt wird. Einschränkungen durch Raumverhältnisse und Einzelmaßnahmen der Prozeßleistung, durch die individuell bestimmte Personen von der Anwesenheit bei der Hauptverhandlung ausgeschlossen werden (EvBl 1978/49; 11 Os 184/85; Mayerhofer/Rieder, StPO 2.Auflage Entscheidung 1 und 4 zu § 228) beschränken die Öffentlichkeit der Hauptverhandlung nicht.«
  Gerechnet in `oeffentlichkeitAusgeschlossen` (generelle Maßnahme, Einzelmaßnahme).
* **OGH RS0128996** (`ECLI:AT:OGH0002:2013:RS0128996`, 15Os84/13m; 2024-04-23; zu § 228): »Öffentlichkeit der Hauptverhandlung bedeutet, dass es jedermann, freilich im Rahmen der technischen Möglichkeiten, erlaubt ist, einer Verhandlung beizuwohnen. In diesem Sinn fordert der Begriff der Öffentlichkeit aber nicht, dass der Zutritt zur Hauptverhandlung schlechthin allen interessierten Personen nach ihrem Belieben und ohne Begrenzung möglich ist. Es sind stets die Beschränkungen des Zutritts gestattet, welche die Raumverhältnisse und die Handhabung der Ordnung erfordern, wenn sie nur nicht soweit gehen, dass sie einem tatsächlichen Ausschluss der Öffentlichkeit gleichkommen. Es ist nicht erforderlich, allen potentiellen Zuhörern während der gesamten Dauer der Hauptverhandlung ein uneingeschränktes Betreten (und Verlassen) des Verhandlungssaals zu ermöglichen, vielmehr kann dies - schon zwecks Aufrechterhaltung der Ordnung im Gerichtssaal (§ 233 Abs 1 StPO) - auf die Zeitpunkte des Aufrufs der Hauptverhandlung, der Aufrufe von Zeugen und Sachverständigen sowie von Unterbrechungen der Hauptverhandlung beschränkt werden.«
  Gerechnet in `oeffentlichkeitAusgeschlossen` (Raumverhältnisse und Ordnung).
* **OGH RS0098167** (`ECLI:AT:OGH0002:1977:RS0098167`, 9Os156/77; 2023-03-22; zu § 228): »Keine Verletzung des § 228 StPO, wenn nach Sperre des Gerichtsgebäudes weiterverhandelt wird und der Zutritt an Interessierte nicht ausgeschlossen ist, sondern (durch Herausläuten der Justizwache) möglich gewesen wäre.«
  Gerechnet in `oeffentlichkeitAusgeschlossen` (Zutritt war möglich).
* **OGH RS0121979** (`ECLI:AT:OGH0002:2007:RS0121979`, 11Os81/06f; 2023-03-22; zu § 228): »Der Grundsatz der Öffentlichkeit bedeutet nicht, dass dem Publikum Beteiligung an der Beweisaufnahme zuerkannt wird. Das Gericht ist weder verhalten, Schriftstücke den die Öffentlichkeit repräsentierenden Anwesenden zur Einsicht vorzulegen oder sie auch nur wortwörtlich zu verlesen, wenn sich die Parteien mit einem Kurzreferat des Inhaltes durch den Vorsitzenden begnügen, noch hat es dafür Sorge zu tragen, dass das Publikum etwa die Aussagen der Vernommenen akustisch einwandfrei wahrnehmen oder deren Mienenspiel beobachten kann.«
  Gerechnet in `pflichtGegenueberPublikum`.
* **OGH RS0134326** (`ECLI:AT:OGH0002:2023:RS0134326`, 13Os1/23f; 2023-03-22; zu § 228): »Da § 228 Abs 1 StPO per se weder die Anklage noch den Angeklagten schützt, sondern primär dazu dient, die Kontrollfunktion der Öffentlichkeit (§ 12 Abs 1 StPO, Art 6 Abs 1 MRK) sicherzustellen, ist auch Relativität diesbezüglicher Nichtigkeit aus dem Blickwinkel dieses Schutzzwecks zu betrachten. Davon ausgehend vermag eine Urkundenvorlage während eines Zeitraums des Ausschlusses der Öffentlichkeit keinen nachteiligen Einfluss iSd § 281 Abs 3 erster Satz StPO zu entfalten, weil der Grundsatz der Öffentlichkeit es nicht verlangt, dem Publikum die Einsicht in vorgelegte Urkunden zu ermöglichen (RIS-Justiz RS0121979).«
  Gerechnet in `nachteiligerEinflussDesAusschlusses`.
* **OGH RS0133515** (`ECLI:AT:OGH0002:2021:RS0133515`, 14Os6/21w; 2021-02-18; zu § 228): »Mit dem bloßen Hinweis auf die gesetzgeberischen Maßnahmen zur Verhinderung der Verbreitung von COVID 19, die zum Zeitpunkt der Hauptverhandlung in Strafsachen gar keine relevanten Beschränkungen für die Durchführung der Hauptverhandlung vorsahen (§ 9 1. COVID‑19‑JuBG idF BGBl I 2020/24), ohne Vorbingen zu einer Verletzung der Pflicht des Vorsitzenden des Schöffengerichts zur Beachtung des § 228 Abs 1 StPO durch fehlerhafte Anwendung von ihm zu beachtender Vorschriften oder zu einem faktischen Ausschluss der Öffentlichkeit, wird Nichtigkeit aus Z 3 nicht geltend gemacht.«
  Gerechnet in `nichtigkeitZ3Dargetan`.
* **OGH RS0112528** (`ECLI:AT:OGH0002:1999:RS0112528`, 13Os93/99 (13Os94/99); 2020-06-17; zu § 228): »Es steht nur ein Verstoß gegen den Grundsatz der Öffentlichkeit (§ 228 Abs 1 StPO), nicht jedoch die Unterlassung des Ausschlusses einer unmündigen Person als Zuhörer von der Hauptverhandlung (§ 228 Abs 3 StPO) unter Nichtigkeitssanktion.«
  Gerechnet in `nichtigkeitDurchVerstoss` (Abs 3).
* **OGH RS0135464** (`ECLI:AT:OGH0002:2025:RS0135464`, 14Os61/23m; 2025-03-25; zu § 228 Abs 4): »Das Verfassen von “Live-Tickern“ in der Hauptverhandlung ist nach § 228 Abs 4 StPO und § 22 MedienG nicht verboten. Deren Untersagung ist zwar im Einzelfall zur Vermeidung einer Verfahrensbeeinträchtigung im Rahmen der Sitzungspolizei möglich, sie ist jedoch stets unter dem Aspekt des (verfassungsrechtlich garantierten) Rechts der Öffentlichkeit auf Information (Art 10 MRK) zu prüfen und nach sorgfältiger Interessenabwägung nur in Ausnahmefällen (jedenfalls nicht für die Urteilsverkündung) zulässig.«
  Gerechnet in `aufnahmeUnzulaessig` und `untersagungLiveTicker`.
* **OGH RS0053667** (`ECLI:AT:OGH0002:1993:RS0053667`, 15Os44/93; 2026-05-19; zu § 229): »Das Verfahren vor den Strafgerichten ist - wie es auch dem Verfassungsgebot des Art 90 Abs 1 B-VG und des Art 6 Abs 1 MRK entspricht - grundsätzlich öffentlich. Ein Ausschluss der Öffentlichkeit kommt demnach nur dann in Frage, wenn eine der Voraussetzungen des § 229 StPO unzweifelhaft gegeben ist. Die durch keinerlei konkretes Vorbringen untermauerte hypothetische Möglichkeit, einem Zeugen könnten wegen seiner Aussage Repressalien drohen, vermag den Ausschluss der Öffentlichkeit weder nach Abs 1 noch nach Abs 2 des § 229 StPO zu rechtfertigen.«
  Gerechnet in `z3Grund` (Z 3, hypothetische Möglichkeit von Repressalien) und in `ausschlussZulaessig` (der Ausschluss kommt nur bei einem Grund des § 229 in Frage).
* **OGH RS0132032** (`ECLI:AT:OGH0002:2018:RS0132032`, 15Os46/18f; 2026-05-19; zu § 229): »Die Erörterung der beim Opfer aufgetretenen psychischen Folgen der Tat stellt einen Grund für den Ausschluss der Öffentlichkeit der Hauptverhandlung dar.«
  Gerechnet in `z2Grund`.
* **OGH RS0098334** (`ECLI:AT:OGH0002:1956:RS0098334`, 5Os1128/54 (5Os1129/54); 2021-09-15; zu § 229): »Das Interesse der Parteien am Ausschluß der Öffentlichkeit hat hinter dem der Allgemeinheit an der öffentlichen Durchführung von Strafverhandlungen grundsätzlich, soweit nicht das Gesetz ausdrücklich Ausnahme hievon bestimmt, zurückzutreten.«
  Gerechnet in `parteiinteresseAllein`.

Gelesen und nicht übernommen:
* RS0098875 (OGH, zu § 228 und § 229): Es betrifft die Gefahr einer Beeinträchtigung zwischenstaatlicher Beziehungen als Ausschlussgrund und den maßgeblichen Zeitpunkt der Beurteilung; der Grund steht im geltenden § 229 Abs 1 nicht wörtlich (Z 1 nennt die öffentliche Ordnung und die nationale Sicherheit); ob der Rechtssatz darauf übertragbar ist, sagt er nicht (Rechtssatz zur Fassung vor der StPO-Reform).
* RS0098868 (OGH, zu § 229): Es betrifft einen Ausschluss „aus Gründen der Sittlichkeit“ (Erörterung abwegiger Sexualpraktiken); dieser Grund steht im geltenden § 229 Abs 1 nicht wörtlich (die Z 2 nennt den persönlichen Lebens- oder Geheimnisbereich); Rechtssatz zu einer früheren Fassung.
* RS0125707 (OGH, zu § 229): Es betrifft die prozessleitende Natur der Verfügung nach § 238 Abs 1 und den Begriff des Beschlusses nach § 35 Abs 2; es sagt zu § 229 nichts.
* RS0087062 (OGH, zu § 229): Es betrifft den jugendlichen Angeklagten (§ 42 Abs 1 JGG), den unterlassenen Ausschluss der Öffentlichkeit und den nachteiligen Einfluss nach § 281 Abs 3 im Einzelfall; es gehört zum JGG und enthält keine Rechenregel zu § 229.
* RS0098877 (OGH, zu § 230): Es besteht aus einem Stichwort („Anwesenheit des Vaters einer minderjährigen Privatbeteiligten“) ohne Rechtssatz und stammt aus dem Jahr 1952.
* RS0098880 (OGH, zu § 230a): Es verweist auf § 309 StG (Strafgesetz, außer Kraft) und stammt aus dem Jahr 1952; es sagt zu § 230a nichts, das sich rechnen ließe.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Bei sonstiger Nichtigkeit‘ in § 228 Abs 1 und RS0098132:** Der Text knüpft die Nichtigkeit an die Verletzung der Öffentlichkeit; der Rechtssatz verlangt, dass die Öffentlichkeit sachlich ungerechtfertigt ausgeschlossen wurde; ein gerechtfertigter Ausschluss nach § 229 verletzt die Öffentlichkeit nicht. Das Modell liest das als Konkretisierung, nicht als Gegensatz (`nichtigkeitDurchVerstoss`).
* **‚Das Schöffengericht‘ in § 229 Abs 2 Satz 1:** § 229 nennt das Schöffengericht; für andere Gerichte (Geschworenengericht, Einzelrichter, Bezirksgericht) sagt der Text nichts (`entscheidungUeberAusschluss`: nicht geregelt).
* **‚Beteiligter‘ und ‚Opfer‘ in § 229 Abs 1 Satz 1:** Beteiligte sind die in § 220 genannten Personen (Brücke `StPO.VorbereitungHauptverhandlung.beteiligterDesHauptverfahrens`); das Opfer ist nur dann Beteiligter, wenn es Privatbeteiligter ist, und ist hier ausdrücklich genannt.
* **‚Insoweit … geboten‘ in § 229 Abs 2 Satz 2:** Der Text nennt die Begrenzung, aber keine Folge für den Fall, dass das Überwiegen fehlt; das Modell rechnet das Überwiegen als hinreichende Bedingung des Umfangs (`umfangGeboten`) und leitet daraus nicht aus, dass jeder weitergehende Ausschluss verboten sei.
* **‚Sinngemäß‘ in § 230 Abs 2 Satz 3:** § 160 Abs 2 und 3 regeln die Vertrauensperson des Zeugen; wie sie sinngemäß für Angeklagte, Opfer, Privatbeteiligte und Privatankläger gelten, sagt § 230 nicht. Das Modell überträgt den Ausschlussgrund des § 160 Abs 2 Satz 3 und die Beiziehung nach Abs 3 (`vertrauenspersonZutritt`, `vertrauenspersonJedenfalls`) und führt das Ergebnis der Brücke als Eingabe.
* **‚Drei Personen‘ in § 230 Abs 2 Satz 2:** Das Zahlwort nennt eine Obergrenze, keinen Pflichtwert (Lesart: der Angeklagte oder das Opfer kann auch eine oder zwei Personen verlangen); ob ein Verlangen von mehr als drei Personen auf drei gekürzt wird oder nichts bewirkt, sagt der Text nicht (`vertrauenspersonZutritt`: nicht geregelt).
* **‚Auch kann das Gericht den anwesenden Personen‘ in § 230a Satz 2:** Der Text nennt für die Geheimhaltungspflicht keine ausdrückliche Voraussetzung; Satz 1 steht davor („Soweit die Öffentlichkeit einer Verhandlung ausgeschlossen worden ist“). Das Modell rechnet Satz 2 ohne weitere Bedingung als Ermächtigung gegenüber den anwesenden Personen (`geheimhaltungAuferlegbar`), ohne den Ausschluss zur Voraussetzung zu machen.
* **‚Unzweifelhaft‘ in RS0053667:** Der Rechtssatz verlangt, dass ein Grund des § 229 unzweifelhaft gegeben ist; die Wertung, ob ein Grund vorliegt, ist Eingabe, und das Modell unterscheidet nicht nach dem Grad der Gewissheit (`offen` ist offen).

## Befunde

* **Öffentlichkeit (`hv_oeffentlichkeit_beispiele`, `hv_oeffentlichkeit_rechtsprechung_beispiele`):** Ein Ausschluss liegt bei einer generellen Maßnahme vor, die die Kontrollfunktion wesentlich einschränkt, oder bei faktischer Hinderung; Raumverhältnisse und Maßnahmen gegen einzelne Personen beschränken die Öffentlichkeit nicht; nichtig ist nur der sachlich ungerechtfertigte Ausschluss.
* **Teilnahme und Aufnahmen (`hv_teilnahme_beispiele`):** Bewaffnete dürfen nicht teilnehmen, außer sie sind dienstlich zum Tragen verpflichtet oder dazu gestattet; Unmündige können bei Gefährdung der Entwicklung ausgeschlossen werden; Fernseh-, Hörfunk-, Film- und Fotoaufnahmen sind unzulässig, der Live-Ticker nicht.
* **Ausschluss (`hv_ausschluss_beispiele`, `hv_ausschluss_beschluss_beispiele`):** Von Amts wegen oder auf Antrag eines Beteiligten oder Opfers aus den drei Gründen; das Schöffengericht beschließt, der Beschluss ist öffentlich zu verkünden; kein selbständiges Rechtsmittel; das Urteil wird stets öffentlich verkündet.
* **Entfernung und Vertrauenspersonen (`hv_entfernung_beispiele`, `hv_vertrauensperson_bruecke`):** Nach dem Ausschluss müssen sich Zuhörer entfernen; Richter, Staatsanwälte, Verteidiger und andere dürfen nie ausgeschlossen werden; bis zu drei Vertrauenspersonen.
* **Geheimhaltung (`hv_geheimhaltung_beispiele`):** Veröffentlichungsverbot im ausgeschlossenen Teil, Geheimhaltungspflicht der Anwesenden, Beurkundung im Protokoll.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 51 Mutanten, 47 gültig, 45 getötet, 2 überlebt, 4 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.oder` (gleichwertig; `nichtigkeitZ3Dargetan`, `ausschlussZulaessig`). Der Satz `hv_oeffentlichkeit_beispiele` prüft nur Definitionen, für die das Werkzeug keinen gültigen Mutanten bildet (`oeffentlichkeitAusgeschlossen`, `nichtigkeitDurchVerstoss`: `match` über Aufzählungen und Wertungen); er ist deshalb von Hand gegengeprüft: fünf Mutanten (`vonWertungNotwendig` durch `vonWertungAusloesend`, `vonWertungAusloesend` durch `vonWertungNotwendig` oder `vonWertungHinreichend`, `vonWertungHinreichend` durch `vonWertungAusloesend` bei der faktischen Hinderung, `zutrittWarMoeglich` auf `nichtGeregelt`) brechen alle den Satz. Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

* @nicht-modelliert p230a/t1/satz4: Fundstellenhinweis auf die Novelle (BGBl. Nr. 423/1974, Art. I Z. 70) ohne Rechtsinhalt.

Nicht gerechnet: die Sitzungspolizei im Einzelnen (§ 233), der Beschluss auf Ausschluss im Wortlaut und die Beurteilung des Mediengesetzes (§ 22 MedienG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 228, 229, 230, 230a StPO, OGH RS0098132, RS0117048, RS0098120, RS0128996, RS0098167, RS0121979, RS0134326, RS0133515, RS0112528, RS0135464, RS0053667, RS0132032, RS0098334 | `hv_oeffentlichkeit_beispiele`, `hv_oeffentlichkeit_rechtsprechung_beispiele`, `hv_teilnahme_beispiele`, `hv_ausschluss_beispiele`, `hv_ausschluss_beschluss_beispiele`, `hv_entfernung_beispiele`, `hv_vertrauensperson_bruecke`, `hv_geheimhaltung_beispiele`

namespace AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle beteiligterDesHauptverfahrens)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 228 Abs 1: Öffentlichkeit und Nichtigkeit -/

/-- Eine Beschränkung des Zutritts zur Hauptverhandlung. -/
inductive Beschraenkung where
  /-- Eine generelle Maßnahme des Gerichts (RS0098120). -/
  | generelleMassnahme
  /-- Eine Beschränkung wegen der Raumverhältnisse oder zur Aufrechterhaltung der Ordnung (RS0128996). -/
  | raumverhaeltnisseOderOrdnung
  /-- Eine Einzelmaßnahme der Prozessleitung, durch die individuell bestimmte Personen von der Anwesenheit ausgeschlossen werden (RS0098120). -/
  | einzelmassnahmeGegenBestimmtePersonen
  /-- Die faktische Hinderung Interessierter, an der Hauptverhandlung teilzunehmen (RS0117048). -/
  | faktischeHinderung
  /-- Der Zutritt war nach einer Sperre des Gerichtsgebäudes für Interessierte möglich, etwa durch die Justizwache (RS0098167). -/
  | zutrittWarMoeglich
  deriving DecidableEq, Repr

/-- Rechtsprechung zu § 228 Abs 1: Ob die Öffentlichkeit ausgeschlossen ist (`besteht`). Ein Ausschluss der Öffentlichkeit liegt »nur dann vor«, wenn die angeordnete generelle Maßnahme des Gerichtes so weit geht, dass die Kontrollfunktion der Allgemeinheit wesentlich eingeschränkt wird (RS0098120; notwendige Bedingung: die Wertung der Eingabe wirkung ist `nein`: `ausgeschlossen`; `ja` allein entscheidet nichts: `nichtGeregelt`; hinreichend ist nur die faktische Hinderung); Beschränkungen wegen der Raumverhältnisse und der Ordnung sind gestattet, solange sie nicht so weit gehen, dass sie einem tatsächlichen Ausschluss gleichkommen (RS0128996; dort ist das Gleichkommen die Definition des Ausschlusses, daher `besteht` bei `ja`, `ausgeschlossen` bei `nein`); Einzelmaßnahmen gegen individuell bestimmte Personen beschränken die Öffentlichkeit nicht (RS0098120, `ausgeschlossen`); ein nichtigkeitsbegründender Ausschluss kann auch durch faktische Hinderung verwirklicht werden (RS0117048, hinreichend: bei faktischer Hinderung `besteht`, sonst nicht geregelt); war der Zutritt möglich, liegt keine Verletzung vor (RS0098167, `ausgeschlossen`).
    * @key p228/abs1 -/
def oeffentlichkeitAusgeschlossen (b : Beschraenkung) (wirkung : Wertung) : Ausgang :=
  match b with
  | .generelleMassnahme => vonWertungNotwendig wirkung
  | .raumverhaeltnisseOderOrdnung => vonWertungAusloesend wirkung
  | .einzelmassnahmeGegenBestimmtePersonen | .zutrittWarMoeglich => .ausgeschlossen
  | .faktischeHinderung => vonWertungHinreichend wirkung

/-- Was gegen § 228 und § 229 verstoßen kann. -/
inductive Verstoss where
  /-- Der sachlich ungerechtfertigte Ausschluss der Öffentlichkeit (Abs 1). -/
  | ausschlussDerOeffentlichkeit
  /-- Die Missachtung der Formvorschriften des § 229. -/
  | formvorschriftDes229
  /-- Die Unterlassung des Ausschlusses einer unmündigen Person als Zuhörer (Abs 3). -/
  | unmuendigerNichtAusgeschlossen
  deriving DecidableEq, Repr

/-- § 228 Abs 1 („bei sonstiger Nichtigkeit“) mit RS0098132 und RS0112528: Ein Verstoß gegen den Grundsatz der Öffentlichkeit zieht die Nichtigkeit nach sich, wenn die Öffentlichkeit sachlich ungerechtfertigt ausgeschlossen wird (`besteht`, sonst `ausgeschlossen`); die Missachtung der Formvorschriften des § 229 ist nicht mit Nichtigkeit bedroht (`ausgeschlossen`), ebenso nicht die Unterlassung des Ausschlusses einer unmündigen Person (`ausgeschlossen`).
    * @key p228/abs1 -/
def nichtigkeitDurchVerstoss (v : Verstoss) (ausschlussSachlichUngerechtfertigt : Wertung) : Ausgang :=
  match v with
  | .ausschlussDerOeffentlichkeit => vonWertungAusloesend ausschlussSachlichUngerechtfertigt
  | .formvorschriftDes229 | .unmuendigerNichtAusgeschlossen => .ausgeschlossen

/-- Ein Vorgang, dessen Einfluss auf die Entscheidung zu beurteilen ist, wenn die Öffentlichkeit ausgeschlossen war. -/
inductive Vorgang where
  /-- Die Vorlage von Urkunden während des Ausschlusses der Öffentlichkeit. -/
  | urkundenvorlage
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0134326): § 228 Abs 1 schützt weder die Anklage noch den Angeklagten, sondern dient der Kontrollfunktion der Öffentlichkeit; die Relativität der Nichtigkeit ist aus dem Blickwinkel dieses Schutzzwecks zu betrachten: Eine Urkundenvorlage während eines Zeitraums des Ausschlusses der Öffentlichkeit kann keinen nachteiligen Einfluss im Sinn des § 281 Abs 3 erster Satz entfalten (`ausgeschlossen`), weil der Grundsatz der Öffentlichkeit nicht verlangt, dem Publikum die Einsicht in vorgelegte Urkunden zu ermöglichen; für andere Vorgänge sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 228. -/
def nachteiligerEinflussDesAusschlusses : Vorgang → Ausgang
  | .urkundenvorlage => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- Was das Publikum von der Hauptverhandlung verlangen könnte. -/
inductive Anspruch where
  /-- Die Vorlage von Schriftstücken zur Einsicht. -/
  | einsichtInSchriftstuecke
  /-- Die wortwörtliche Verlesung von Schriftstücken. -/
  | wortwoertlicheVerlesung
  /-- Die akustisch einwandfreie Wahrnehmung der Aussagen. -/
  | akustischeWahrnehmbarkeit
  /-- Die Beobachtung des Mienenspiels der Vernommenen. -/
  | beobachtungDesMienenspiels
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0121979): Der Grundsatz der Öffentlichkeit bedeutet nicht, dass dem Publikum Beteiligung an der Beweisaufnahme zuerkannt wird: Das Gericht ist weder verhalten, Schriftstücke den Anwesenden zur Einsicht vorzulegen oder wortwörtlich zu verlesen, wenn sich die Parteien mit einem Kurzreferat durch den Vorsitzenden begnügen, noch dafür zu sorgen, dass das Publikum die Aussagen akustisch einwandfrei wahrnehmen oder das Mienenspiel beobachten kann (jeweils `ausgeschlossen`); begnügen sich die Parteien bei der Verlesung nicht mit dem Kurzreferat, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 228. -/
def pflichtGegenueberPublikum (a : Anspruch) (parteienBegnuegenSichMitKurzreferat : Bool) : Ausgang :=
  match a with
  | .wortwoertlicheVerlesung => if parteienBegnuegenSichMitKurzreferat then .ausgeschlossen else .nichtGeregelt
  | _ => .ausgeschlossen

/-- Rechtsprechung (RS0133515): Mit dem bloßen Hinweis auf gesetzgeberische Maßnahmen zur Verhinderung der Verbreitung von COVID-19, die zum Zeitpunkt der Hauptverhandlung keine relevanten Beschränkungen vorsahen, ohne Vorbringen zu einer Verletzung der Pflicht des Vorsitzenden des Schöffengerichts zur Beachtung des § 228 Abs 1 durch fehlerhafte Anwendung der zu beachtenden Vorschriften oder zu einem faktischen Ausschluss der Öffentlichkeit, wird die Nichtigkeit aus Z 3 nicht geltend gemacht: Dargetan ist sie (`ja`), wenn zu einer der beiden Verletzungen vorgebracht ist; sonst `nein`.
    * Rechtsprechung zu § 228. -/
def nichtigkeitZ3Dargetan (vorbringenZurPflichtverletzung vorbringenZumFaktischenAusschluss : Wertung) : Wertung :=
  Wertung.oder vorbringenZurPflichtverletzung vorbringenZumFaktischenAusschluss

/-! ## § 228 Abs 2 bis 4: Teilnahme und Aufnahmen -/

/-- § 228 Abs 2: An einer Hauptverhandlung dürfen nur unbewaffnete Personen als Beteiligte oder Zuhörer teilnehmen (Satz 1); doch darf Personen, die wegen ihres öffentlichen Dienstes zum Tragen einer Waffe verpflichtet sind oder denen nach den §§ 2 und 8 des Gerichtsorganisationsgesetzes die Mitnahme einer Waffe gestattet worden ist, die Anwesenheit deswegen nicht verweigert werden (Satz 2). Die Verweigerung der Anwesenheit wegen der Waffe ist bei bewaffneten Personen zulässig (`besteht`), außer sie sind dienstlich zum Tragen verpflichtet oder zur Mitnahme gestattet (`ausgeschlossen`); bei unbewaffneten Personen gibt es keinen Grund (`nichtGeregelt`).
    * @key p228/abs2/satz1
    * @key p228/abs2/satz2 -/
def verweigerungWegenWaffe (bewaffnet pflichtDurchOeffentlichenDienst gestattetNachGOG : Bool) : Ausgang :=
  if bewaffnet then (if pflichtDurchOeffentlichenDienst || gestattetNachGOG then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- § 228 Abs 3: Unmündige können als Zuhörer von der Hauptverhandlung ausgeschlossen werden, sofern durch ihre Anwesenheit eine Gefährdung ihrer persönlichen Entwicklung zu besorgen wäre (Ermächtigung: hinreichend; für Mündige sagt Abs 3 nichts).
    * @key p228/abs3 -/
def unmuendigerZuhoererAusschliessbar (unmuendig : Bool) (gefaehrdungDerEntwicklungZuBesorgen : Wertung) : Ausgang :=
  if unmuendig then vonWertungHinreichend gefaehrdungDerEntwicklungZuBesorgen else .nichtGeregelt

/-- Die Aufnahmen und Übertragungen, die § 228 Abs 4 anspricht. -/
inductive Aufnahme where
  | fernsehaufnahmeOderUebertragung
  | hoerfunkaufnahmeOderUebertragung
  | filmaufnahme
  | fotoaufnahme
  /-- Das Verfassen eines „Live-Tickers“ in der Hauptverhandlung (RS0135464). -/
  | liveTicker
  deriving DecidableEq, Repr

/-- § 228 Abs 4: Fernseh- und Hörfunkaufnahmen und -übertragungen sowie Film- und Fotoaufnahmen von Verhandlungen der Gerichte sind unzulässig (`besteht`); das Verfassen von „Live-Tickern“ ist nach § 228 Abs 4 und § 22 MedienG nicht verboten (RS0135464, `ausgeschlossen`).
    * @key p228/abs4 -/
def aufnahmeUnzulaessig : Aufnahme → Ausgang
  | .fernsehaufnahmeOderUebertragung | .hoerfunkaufnahmeOderUebertragung | .filmaufnahme | .fotoaufnahme => .besteht
  | .liveTicker => .ausgeschlossen

/-- Rechtsprechung (RS0135464): Die Untersagung von „Live-Tickern“ ist im Einzelfall zur Vermeidung einer Verfahrensbeeinträchtigung im Rahmen der Sitzungspolizei möglich, aber stets unter dem Aspekt des Rechts der Öffentlichkeit auf Information (Art 10 MRK) zu prüfen und nach sorgfältiger Interessenabwägung nur in Ausnahmefällen, jedenfalls nicht für die Urteilsverkündung, zulässig (Urteilsverkündung: `ausgeschlossen`; sonst nur im Ausnahmefall: notwendige, nicht hinreichende Bedingung, `nichtGeregelt`, ohne Ausnahmefall `ausgeschlossen`).
    * Rechtsprechung zu § 228. -/
def untersagungLiveTicker (urteilsverkuendung : Bool) (ausnahmefallNachInteressenabwaegung : Wertung) : Ausgang :=
  if urteilsverkuendung then .ausgeschlossen else vonWertungNotwendig ausnahmefallNachInteressenabwaegung

/-! ## § 229: Ausschluss der Öffentlichkeit -/

/-- Von wem der Ausschluss ausgeht. -/
inductive Veranlassung where
  | vonAmtsWegen
  /-- Auf Antrag der Person in der angegebenen Rolle. -/
  | aufAntrag (r : Rolle)
  deriving DecidableEq, Repr

/-- § 229 Abs 1 Z 2 mit RS0132032: Vor Erörterung des persönlichen Lebens- oder Geheimnisbereiches eines Angeklagten, Opfers, Zeugen oder Dritten; die Erörterung der beim Opfer aufgetretenen psychischen Folgen der Tat stellt einen Grund dar (`ja`), sonst gilt die Wertung der Eingabe.
    * @key p229/abs1/z2 -/
def z2Grund (persoenlicherLebensOderGeheimnisbereichWirdEroertert : Wertung) (psychischeFolgenBeimOpferWerdenErortert : Bool) : Wertung :=
  if psychischeFolgenBeimOpferWerdenErortert then .ja else persoenlicherLebensOderGeheimnisbereichWirdEroertert

/-- § 229 Abs 1 Z 3 (Brücke zu `StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar`, § 162) mit RS0053667: Zum Schutz der Identität eines Zeugen oder Dritten aus den in § 162 angeführten Gründen: Der Grund liegt vor (`ja`), wenn die Identität aus den Gründen des § 162 zu schützen ist (die Anonymität gestattbar wäre, `besteht`); die durch kein konkretes Vorbringen untermauerte hypothetische Möglichkeit, einem Zeugen könnten wegen seiner Aussage Repressalien drohen, genügt nicht (`nein`).
    * @key p229/abs1/z3 -/
def z3Grund (anonymitaet : Ausgang) (nurHypothetischeMoeglichkeitOhneVorbringen : Bool) : Wertung :=
  if nurHypothetischeMoeglichkeitOhneVorbringen then .nein
  else
    match anonymitaet with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein

/-- § 229 Abs 1 Satz 1 mit Z 1 bis 3 und RS0053667: Die Öffentlichkeit einer Hauptverhandlung darf von Amts wegen oder auf Antrag eines Beteiligten des Verfahrens (Brücke zu `StPO.VorbereitungHauptverhandlung.beteiligterDesHauptverfahrens`) oder eines Opfers ausgeschlossen werden, wegen Gefährdung der öffentlichen Ordnung oder der nationalen Sicherheit (Z 1), vor Erörterung des persönlichen Lebens- oder Geheimnisbereiches (Z 2) oder zum Schutz der Identität (Z 3) (Ermächtigung: hinreichend, wenn einer der Gründe vorliegt; ein Antrag anderer Personen ist nicht geregelt). Ein Ausschluss kommt nach RS0053667 »nur dann in Frage«, wenn eine der Voraussetzungen des § 229 gegeben ist (notwendige Bedingung): liegt keiner der drei Gründe vor (alle `nein`), ist der Ausschluss `ausgeschlossen`, auch bei einem Antrag anderer Personen; ist einer gegeben, `besteht` er (so § 229 Abs 1 Satz 1: „darf … ausgeschlossen werden“); bei offenen Gründen `offen`.
    * @key p229/abs1/satz1
    * @key p229/abs1/z1
    * @key p229/abs1/z2
    * @key p229/abs1/z3 -/
def ausschlussZulaessig (v : Veranlassung) (z1 z2 z3 : Wertung) : Ausgang :=
  let grund := vonWertungAusloesend (Wertung.oder (Wertung.oder z1 z2) z3)
  match v with
  | .vonAmtsWegen => grund
  | .aufAntrag r =>
    if beteiligterDesHauptverfahrens r = .besteht || r = .opfer then grund
    else
      match grund with
      | .ausgeschlossen => .ausgeschlossen
      | .offen => .offen
      | _ => .nichtGeregelt

/-- Rechtsprechung (RS0098334): Das Interesse der Parteien am Ausschluss hat hinter dem Interesse der Allgemeinheit an der öffentlichen Durchführung von Strafverhandlungen grundsätzlich zurückzutreten, soweit nicht das Gesetz ausdrücklich eine Ausnahme bestimmt: Das Parteiinteresse allein rechtfertigt den Ausschluss nicht (`ausgeschlossen`), außer das Gesetz bestimmt eine Ausnahme (dann sagt der Rechtssatz nichts, `nichtGeregelt`).
    * Rechtsprechung zu § 229. -/
def parteiinteresseAllein (gesetzlicheAusnahme : Bool) : Ausgang := if gesetzlicheAusnahme then .nichtGeregelt else .ausgeschlossen

/-- § 229 Abs 2 Satz 1: Über einen Ausschluss gemäß Abs 1 entscheidet das Schöffengericht in jeder Lage des Verfahrens mit Beschluss (`besteht` für das Schöffengericht; für andere Gerichte sagt der Text nichts).
    * @key p229/abs2/satz1 -/
def entscheidungUeberAusschluss (g : Hauptverfahrensgericht) : Ausgang :=
  match g with
  | .schoeffengericht => .besteht
  | _ => .nichtGeregelt

/-- § 229 Abs 2 Satz 2: Der Ausschluss kann das gesamte Verfahren oder einen Teil dessen umfassen, insoweit dies bei Überwiegen der schutzwürdigen Interessen (Abs 1) geboten ist (Ermächtigung: hinreichend, wenn die Interessen für den Umfang überwiegen).
    * @key p229/abs2/satz2 -/
def umfangGeboten (schutzwuerdigeInteressenUeberwiegenImUmfang : Wertung) : Ausgang := vonWertungHinreichend schutzwuerdigeInteressenUeberwiegenImUmfang

/-- Ein Teil der Hauptverhandlung. -/
inductive Teil where
  | verhandlungOhneUrteilsverkuendung
  | urteilsverkuendung
  deriving DecidableEq, Repr

/-- § 229 Abs 4: Die Verkündung des Urteils (§§ 259, 260) hat stets in öffentlicher Sitzung zu erfolgen: Ein Ausschluss der Öffentlichkeit ist dafür nicht zulässig (`ausgeschlossen`); für die übrige Verhandlung gilt das Ergebnis nach Abs 1.
    * @key p229/abs4 -/
def ausschlussFuerTeil (t : Teil) (nachAbs1 : Ausgang) : Ausgang :=
  match t with
  | .urteilsverkuendung => .ausgeschlossen
  | .verhandlungOhneUrteilsverkuendung => nachAbs1

/-- Wie ein Beschluss auf Ausschluss angefochten werden könnte. -/
inductive Anfechtung where
  | selbstaendigHemmend
  | zusammenMitDemUrteil
  deriving DecidableEq, Repr

/-- § 229 Abs 3, erster Teil: Ein Beschluss gemäß Abs 2 ist samt Gründen in öffentlicher Sitzung zu verkünden (Pflicht, `besteht`, wenn ein Ausschluss beschlossen ist; sonst `nichtGeregelt`).
    * @key p229/abs3 -/
def beschlussZuVerkuenden (ausschlussBeschlossen : Bool) : Ausgang := if ausschlussBeschlossen then .besteht else .nichtGeregelt

/-- § 229 Abs 3, zweiter Teil: Gegen den Beschluss steht ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel nicht zu (`ausgeschlossen`); die Anfechtung gemeinsam mit dem Urteil sagt Abs 3 nicht (`nichtGeregelt`).
    * @key p229/abs3 -/
def rechtsmittelGegenAusschluss : Anfechtung → Ausgang
  | .selbstaendigHemmend => .ausgeschlossen
  | .zusammenMitDemUrteil => .nichtGeregelt

/-! ## § 230: Entfernung der Zuhörer -/

/-- Wer sich nach dem Ausschluss der Öffentlichkeit im Verhandlungssaal befindet. -/
inductive Teilnehmer where
  | richterDesDienststandes
  | staatsanwaltDesDienststandes
  | richteramtsanwaerter
  | rechtspraktikant
  | verteidiger
  /-- Eine Person des Vertrauens eines Angeklagten, Opfers, Privatbeteiligten oder Privatanklägers. -/
  | vertrauensperson
  | sonstigerZuhoerer
  deriving DecidableEq, Repr

/-- § 230 Abs 2 Satz 1: Richter und Staatsanwälte des Dienststandes, Richteramtsanwärter und Rechtspraktikanten sowie die in § 48 Abs 1 Z 5 genannten Personen (Verteidiger) dürfen niemals ausgeschlossen werden (`ausgeschlossen`); für andere sagt Satz 1 nichts.
    * @key p230/abs2/satz1 -/
def niemalsAuszuschliessen : Teilnehmer → Ausgang
  | .richterDesDienststandes | .staatsanwaltDesDienststandes | .richteramtsanwaerter | .rechtspraktikant | .verteidiger => .ausgeschlossen
  | .vertrauensperson | .sonstigerZuhoerer => .nichtGeregelt

/-- § 230 Abs 2 Satz 2 und 3 (Brücke zu `StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson`, § 160 Abs 2 sinngemäß): Angeklagte, Opfer, Privatbeteiligte oder Privatankläger können verlangen, dass drei Personen ihres Vertrauens der Zutritt gestattet werde. Das Zahlwort ist eine Obergrenze, kein fester Wert (Lesart: höchstens drei Personen): Das Recht besteht (`besteht`), wenn die Person in einer dieser Rollen eine bis drei Personen verlangt und kein Ausschlussgrund nach § 160 Abs 2 Satz 3 vorliegt; für mehr als drei Personen, für keine Person und für andere Rollen sagt der Text nichts (`nichtGeregelt`); liegt ein Ausschlussgrund vor, sagt der Text ebenfalls nichts (`nichtGeregelt`); ist er offen, bleibt es `offen`.
    * @key p230/abs2/satz2
    * @key p230/abs2/satz3 -/
def vertrauenspersonZutritt (r : Rolle) (verlangtePersonen : Nat) (ausschlussgrundNach160 : Ausgang) : Ausgang :=
  if (r = .angeklagter || r = .opfer || r = .privatbeteiligter || r = .privatanklaeger) && 1 ≤ verlangtePersonen && verlangtePersonen ≤ 3 then
    match ausschlussgrundNach160 with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht
  else .nichtGeregelt

/-- § 230 Abs 2 Satz 3 mit § 160 Abs 3 (Brücke zu `StPO.ZeugenvernehmungDurchfuehrung.vertrauenspersonBeizuziehen`): Sinngemäß ist einer Person, die psychisch krank oder in ihrer Entscheidungsfähigkeit beschränkt ist oder das vierzehnte Lebensjahr noch nicht zurückgelegt hat, jedenfalls eine Person ihres Vertrauens beizuziehen: Für Angeklagte, Opfer, Privatbeteiligte und Privatankläger folgt `besteht`, `offen` oder `nichtGeregelt` aus der Brücke; für andere Rollen sagt der Text nichts.
    * @key p230/abs2/satz3 -/
def vertrauenspersonJedenfalls (r : Rolle) (nach160Abs3 : Ausgang) : Ausgang :=
  if r = .angeklagter || r = .opfer || r = .privatbeteiligter || r = .privatanklaeger then
    match nach160Abs3 with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-- § 230 Abs 1 mit Abs 2 Satz 1: Nach der öffentlichen Verkündung des Ausschlussbeschlusses müssen sich alle Zuhörer entfernen (`besteht` für sonstige Zuhörer); davon sind die Personen nach Abs 2 Satz 1 (immer) und die zugelassenen Vertrauenspersonen (Satz 2) ausgenommen (`ausgeschlossen`); ohne verkündeten Beschluss sagt Abs 1 nichts.
    * @key p230/abs1 -/
def muessenSichEntfernen (t : Teilnehmer) (beschlussVerkuendet : Bool) (vertrauenspersonZugelassen : Ausgang) : Ausgang :=
  if !beschlussVerkuendet then .nichtGeregelt
  else
    match t with
    | .sonstigerZuhoerer => .besteht
    | .vertrauensperson =>
      match vertrauenspersonZugelassen with
      | .besteht => .ausgeschlossen
      | .offen => .offen
      | _ => .besteht
    | _ => .ausgeschlossen

/-! ## § 230a: Veröffentlichung und Geheimhaltung -/

/-- § 230a Satz 1: Soweit die Öffentlichkeit einer Verhandlung ausgeschlossen worden ist, ist es untersagt, Mitteilungen daraus zu veröffentlichen (Verbot, `besteht`, soweit sie ausgeschlossen war; sonst sagt der Satz nichts).
    * @key p230a/t1/satz1 -/
def veroeffentlichungUntersagt (soweitOeffentlichkeitAusgeschlossen : Wertung) : Ausgang := vonWertungHinreichend soweitOeffentlichkeitAusgeschlossen

/-- § 230a Satz 2: Auch kann das Gericht den anwesenden Personen die Geheimhaltung der Tatsachen zur Pflicht machen, die durch die Verhandlung zu ihrer Kenntnis gelangen (Ermächtigung, `besteht` gegenüber anwesenden Personen; sonst `nichtGeregelt`).
    * @key p230a/t1/satz2 -/
def geheimhaltungAuferlegbar (anwesend : Bool) : Ausgang := if anwesend then .besteht else .nichtGeregelt

/-- § 230a Satz 3: Dieser Beschluss (der Geheimhaltung) ist im Verhandlungsprotokoll zu beurkunden (Pflicht, `besteht`, wenn die Geheimhaltung beschlossen wurde; sonst `nichtGeregelt`).
    * @key p230a/t1/satz3 -/
def beschlussZuBeurkunden (geheimhaltungBeschlossen : Bool) : Ausgang := if geheimhaltungBeschlossen then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 228 Abs 1 (Ausschluss, Nichtigkeit, Rechtssätze zur Öffentlichkeit). -/
theorem hv_oeffentlichkeit_beispiele :
    oeffentlichkeitAusgeschlossen .generelleMassnahme .ja = .nichtGeregelt ∧ oeffentlichkeitAusgeschlossen .generelleMassnahme .nein = .ausgeschlossen ∧
    oeffentlichkeitAusgeschlossen .generelleMassnahme .offen = .offen ∧
    oeffentlichkeitAusgeschlossen .raumverhaeltnisseOderOrdnung .nein = .ausgeschlossen ∧
    oeffentlichkeitAusgeschlossen .raumverhaeltnisseOderOrdnung .ja = .besteht ∧
    oeffentlichkeitAusgeschlossen .einzelmassnahmeGegenBestimmtePersonen .ja = .ausgeschlossen ∧
    oeffentlichkeitAusgeschlossen .faktischeHinderung .ja = .besteht ∧ oeffentlichkeitAusgeschlossen .faktischeHinderung .nein = .nichtGeregelt ∧
    oeffentlichkeitAusgeschlossen .zutrittWarMoeglich .ja = .ausgeschlossen ∧
    nichtigkeitDurchVerstoss .ausschlussDerOeffentlichkeit .ja = .besteht ∧ nichtigkeitDurchVerstoss .ausschlussDerOeffentlichkeit .nein = .ausgeschlossen ∧
    nichtigkeitDurchVerstoss .ausschlussDerOeffentlichkeit .offen = .offen ∧
    nichtigkeitDurchVerstoss .formvorschriftDes229 .ja = .ausgeschlossen ∧ nichtigkeitDurchVerstoss .unmuendigerNichtAusgeschlossen .ja = .ausgeschlossen := by
  decide

/-- Beispiele zu den weiteren Rechtssätzen zu § 228 (RS0134326, RS0121979, RS0133515). -/
theorem hv_oeffentlichkeit_rechtsprechung_beispiele :
    nachteiligerEinflussDesAusschlusses .urkundenvorlage = .ausgeschlossen ∧ nachteiligerEinflussDesAusschlusses .sonstiger = .nichtGeregelt ∧
    pflichtGegenueberPublikum .einsichtInSchriftstuecke false = .ausgeschlossen ∧
    pflichtGegenueberPublikum .wortwoertlicheVerlesung true = .ausgeschlossen ∧ pflichtGegenueberPublikum .wortwoertlicheVerlesung false = .nichtGeregelt ∧
    pflichtGegenueberPublikum .akustischeWahrnehmbarkeit false = .ausgeschlossen ∧ pflichtGegenueberPublikum .beobachtungDesMienenspiels true = .ausgeschlossen ∧
    nichtigkeitZ3Dargetan .nein .nein = .nein ∧ nichtigkeitZ3Dargetan .ja .nein = .ja ∧ nichtigkeitZ3Dargetan .nein .ja = .ja ∧
    nichtigkeitZ3Dargetan .nein .offen = .offen := by
  decide

/-- Beispiele zu § 228 Abs 2 bis 4 (Waffen, Unmündige, Aufnahmen, Live-Ticker). -/
theorem hv_teilnahme_beispiele :
    verweigerungWegenWaffe true false false = .besteht ∧ verweigerungWegenWaffe true true false = .ausgeschlossen ∧
    verweigerungWegenWaffe true false true = .ausgeschlossen ∧ verweigerungWegenWaffe false false false = .nichtGeregelt ∧
    unmuendigerZuhoererAusschliessbar true .ja = .besteht ∧ unmuendigerZuhoererAusschliessbar true .nein = .nichtGeregelt ∧
    unmuendigerZuhoererAusschliessbar true .offen = .offen ∧ unmuendigerZuhoererAusschliessbar false .ja = .nichtGeregelt ∧
    aufnahmeUnzulaessig .fernsehaufnahmeOderUebertragung = .besteht ∧ aufnahmeUnzulaessig .hoerfunkaufnahmeOderUebertragung = .besteht ∧
    aufnahmeUnzulaessig .filmaufnahme = .besteht ∧ aufnahmeUnzulaessig .fotoaufnahme = .besteht ∧ aufnahmeUnzulaessig .liveTicker = .ausgeschlossen ∧
    untersagungLiveTicker true .ja = .ausgeschlossen ∧ untersagungLiveTicker false .ja = .nichtGeregelt ∧
    untersagungLiveTicker false .nein = .ausgeschlossen ∧ untersagungLiveTicker false .offen = .offen := by
  decide

/-- Beispiele zum Ausschluss (§ 229 Abs 1, 2 und 4; Brücke zu `StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar`, § 162). -/
theorem hv_ausschluss_beispiele :
    ausschlussZulaessig .vonAmtsWegen .ja .nein .nein = .besteht ∧ ausschlussZulaessig .vonAmtsWegen .nein .nein .nein = .ausgeschlossen ∧ ausschlussZulaessig (.aufAntrag .zeuge) .nein .nein .nein = .ausgeschlossen ∧
    ausschlussZulaessig (.aufAntrag .zeuge) .nein .nein .offen = .offen ∧ ausschlussZulaessig (.aufAntrag .angeklagter) .nein .nein .nein = .ausgeschlossen ∧
    ausschlussZulaessig .vonAmtsWegen .nein .nein .offen = .offen ∧
    ausschlussZulaessig (.aufAntrag .angeklagter) .nein .ja .nein = .besteht ∧ ausschlussZulaessig (.aufAntrag .opfer) .nein .nein .ja = .besteht ∧
    ausschlussZulaessig (.aufAntrag .zeuge) .ja .ja .ja = .nichtGeregelt ∧
    z2Grund .nein true = .ja ∧ z2Grund .nein false = .nein ∧ z2Grund .ja false = .ja ∧
    z3Grund (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar .ja) false = .ja ∧
    z3Grund (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar .ja) true = .nein ∧
    z3Grund (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar .nein) false = .nein ∧
    z3Grund (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.anonymitaetGestattbar .offen) false = .offen ∧
    parteiinteresseAllein false = .ausgeschlossen ∧ parteiinteresseAllein true = .nichtGeregelt ∧
    entscheidungUeberAusschluss .schoeffengericht = .besteht ∧ entscheidungUeberAusschluss .geschworenengericht = .nichtGeregelt ∧
    umfangGeboten .ja = .besteht ∧ umfangGeboten .nein = .nichtGeregelt ∧ umfangGeboten .offen = .offen ∧
    ausschlussFuerTeil .urteilsverkuendung .besteht = .ausgeschlossen ∧
    ausschlussFuerTeil .verhandlungOhneUrteilsverkuendung .besteht = .besteht ∧
    ausschlussFuerTeil .verhandlungOhneUrteilsverkuendung .nichtGeregelt = .nichtGeregelt := by
  decide

/-- Beispiele zum Beschluss (§ 229 Abs 3). -/
theorem hv_ausschluss_beschluss_beispiele :
    beschlussZuVerkuenden true = .besteht ∧ beschlussZuVerkuenden false = .nichtGeregelt ∧
    rechtsmittelGegenAusschluss .selbstaendigHemmend = .ausgeschlossen ∧ rechtsmittelGegenAusschluss .zusammenMitDemUrteil = .nichtGeregelt := by
  decide

/-- Beispiele zu § 230 Abs 1 und Abs 2 Satz 1. -/
theorem hv_entfernung_beispiele :
    niemalsAuszuschliessen .richterDesDienststandes = .ausgeschlossen ∧ niemalsAuszuschliessen .staatsanwaltDesDienststandes = .ausgeschlossen ∧
    niemalsAuszuschliessen .richteramtsanwaerter = .ausgeschlossen ∧ niemalsAuszuschliessen .rechtspraktikant = .ausgeschlossen ∧
    niemalsAuszuschliessen .verteidiger = .ausgeschlossen ∧ niemalsAuszuschliessen .sonstigerZuhoerer = .nichtGeregelt ∧
    muessenSichEntfernen .sonstigerZuhoerer true .nichtGeregelt = .besteht ∧ muessenSichEntfernen .sonstigerZuhoerer false .nichtGeregelt = .nichtGeregelt ∧
    muessenSichEntfernen .verteidiger true .nichtGeregelt = .ausgeschlossen ∧ muessenSichEntfernen .richterDesDienststandes true .nichtGeregelt = .ausgeschlossen ∧
    muessenSichEntfernen .vertrauensperson true .besteht = .ausgeschlossen ∧ muessenSichEntfernen .vertrauensperson true .nichtGeregelt = .besteht ∧
    muessenSichEntfernen .vertrauensperson true .offen = .offen := by
  decide

/-- Brücken zu `StPO.ZeugenvernehmungDurchfuehrung` (§ 160 Abs 2 und 3, sinngemäß): Zutritt von drei Personen des Vertrauens, mit dem Ausschlussgrund des § 160 Abs 2 Satz 3 und der Beiziehung nach Abs 3 (unter 14 Jahren). -/
theorem hv_vertrauensperson_bruecke :
    vertrauenspersonZutritt .angeklagter 3 (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson .nein .nein .nein .nein) = .besteht ∧
    vertrauenspersonZutritt .opfer 3 (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson .ja .nein .nein .nein) = .nichtGeregelt ∧
    vertrauenspersonZutritt .privatbeteiligter 3 (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson .offen .nein .nein .nein) = .offen ∧
    vertrauenspersonZutritt .privatanklaeger 2 .nichtGeregelt = .besteht ∧ vertrauenspersonZutritt .angeklagter 1 .nichtGeregelt = .besteht ∧
    vertrauenspersonZutritt .angeklagter 4 .nichtGeregelt = .nichtGeregelt ∧ vertrauenspersonZutritt .angeklagter 0 .nichtGeregelt = .nichtGeregelt ∧
    vertrauenspersonZutritt .opfer 2 .besteht = .nichtGeregelt ∧ vertrauenspersonZutritt .zeuge 3 .nichtGeregelt = .nichtGeregelt ∧
    vertrauenspersonJedenfalls .opfer (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vertrauenspersonBeizuziehen .nein 13) = .besteht ∧
    vertrauenspersonJedenfalls .opfer (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vertrauenspersonBeizuziehen .nein 14) = .nichtGeregelt ∧
    vertrauenspersonJedenfalls .angeklagter (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vertrauenspersonBeizuziehen .offen 20) = .offen ∧
    vertrauenspersonJedenfalls .zeuge (AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung.vertrauenspersonBeizuziehen .ja 20) = .nichtGeregelt ∧
    vertrauenspersonJedenfalls .privatbeteiligter .besteht = .besteht ∧ vertrauenspersonJedenfalls .privatanklaeger .besteht = .besteht := by
  decide

/-- Beispiele zu § 230a. -/
theorem hv_geheimhaltung_beispiele :
    veroeffentlichungUntersagt .ja = .besteht ∧ veroeffentlichungUntersagt .nein = .nichtGeregelt ∧ veroeffentlichungUntersagt .offen = .offen ∧
    veroeffentlichungUntersagt (match oeffentlichkeitAusgeschlossen .faktischeHinderung .ja with | .besteht => Wertung.ja | .offen => Wertung.offen | _ => Wertung.nein) = .besteht ∧
    geheimhaltungAuferlegbar true = .besteht ∧ geheimhaltungAuferlegbar false = .nichtGeregelt ∧
    beschlussZuBeurkunden true = .besteht ∧ beschlussZuBeurkunden false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung
