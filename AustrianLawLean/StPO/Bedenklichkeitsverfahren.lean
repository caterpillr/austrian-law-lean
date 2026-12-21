import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.Grundlagen.Datum

/-!
# Bedenklichkeitsverfahren: fremde Vermögenswerte beim Beschuldigten (§§ 375 bis 379 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 375 (`NOR40093438`), § 376 (`NOR40059299`), § 377 (`NOR40267201`), § 378 (`NOR40093444`), § 379 (`NOR40267202`).

Das Modul rechnet, **wie mit Vermögenswerten umzugehen ist, die beim Beschuldigten nach allem Anschein fremd sind und deren Eigentümer er nicht nennen kann oder will**: § 375 (Beschlagnahme, Beschreibung im Edikt, Verfahren auf Grund erhobener Ansprüche nach §§ 367 bis 369), § 376 (Bekanntmachung in der Ediktsdatei, Aufforderung an den Eigentümer, sich binnen eines Jahres zu melden, gemeinsame Edikte), § 377 (Verwertung vor Ablauf der Ediktalfrist bei raschem Verderben, Wertminderung, Wertschwankung oder unverhältnismäßigen Kosten, nach der Exekutionsordnung; Erlag und Veröffentlichung), § 378 (Ausfolgung an den Beschuldigten, wenn binnen der Ediktalfrist niemand ein Recht dartut, außer bei einem Beschluss, dass die Rechtmäßigkeit seines Besitzes nicht glaubwürdig ist) und § 379 (Veräußerung nicht ausgefolgter Gegenstände, Kaufpreis an die Bundeskasse, Ansprüche gegen den Bund binnen dreißig Jahren vom Tag der dritten Einschaltung des Ediktes). Dazu die Rechtsprechung zum Eigengeld, zum angemeldeten Eigentumsanspruch, zur Verwertung und zur Klage des Beschuldigten gegen den Bund. **Fristen:** Die Meldefrist von einem Jahr rechnet `Datum.plusJahre` mit der Verschiebung nach § 84 Abs 1 Z 5 (`Fristberechnung84.fristende`); die dreißig Jahre des § 379 rechnet `Datum.plusJahre` mit einem Rahmen als Eingabe (`Fristende.Regel`). Die Anwendung der §§ 367 bis 369 rechnet `StPO.RueckstellungOpfer`, das Verwertungsverfahren der Exekutionsordnung (§§ 268, 274, 280, 326 EO) rechnet dieses Modul nicht, sondern übernimmt dessen Voraussetzungen als Eingaben. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 375 StPO:**
  * § 375 Abs 1: „Werden bei einem Beschuldigten nach allem Anschein fremde Vermögenswerte aufgefunden, deren Eigentümer er nicht angeben kann oder will, so sind sie zu beschlagnahmen (§ 115 Abs. 1 Z 2) und in einem Edikt (§ 376) so zu beschreiben, dass der Eigentümer den Vermögenswert zwar als den seinen erkennen kann, jedoch der Beweis des Eigentumsrechts der Bezeichnung wesentlicher Unterscheidungsmerkmale vorbehalten wird.“
  * § 375 Abs 2: „Für das Verfahren auf Grund von erhobenen Ansprüchen gelten die Bestimmungen der §§ 367 bis 369.“
* **§ 376 StPO:**
  * § 376 Abs 1 Satz 1: „Eine solche Beschreibung ist durch Aufnahme in die Ediktsdatei öffentlich bekannt zu machen (§ 89j Abs. 1 GOG).“
  * § 376 Abs 1 Satz 2: „In diesem Edikt ist der Eigentümer aufzufordern, sich binnen eines Jahres ab Bekanntmachung zu melden und sein Recht nachzuweisen.“
  * § 376 Abs 2: „Die Auffindung von Gegenständen, derentwegen eine unverzügliche abgesonderte Bekanntmachung nicht notwendig erscheint, kann von Zeit zu Zeit in gemeinsamen Edikten bekanntgemacht werden.“
* **§ 377 StPO:**
  * § 377 Satz 1: „Unterliegt der fremde Gegenstand oder Vermögenswert einem raschen Verderben, einer erheblichen Wertminderung oder Wertschwankung oder lässt er sich nur mit unverhältnismäßigen Kosten bis zum Ablauf der Ediktalfrist des § 376 Abs. 1 aufbewahren, so ist er vom Gericht bereits vor diesem Zeitpunkt zu verwerten.“
  * § 377 Satz 2: „Die Verwertung hat nach den Bestimmungen der Exekutionsordnung zu erfolgen.“
  * § 377 Satz 3: „Die Verwertung hat durch öffentliche Versteigerung (§ 274 EO) oder bei sinngemäßem Vorliegen der in § 280 oder § 326 EO bezeichneten Voraussetzungen auf die dort vorgesehene Weise zu erfolgen.“
  * § 377 Satz 4: „In den Fällen des § 268 EO ist auch ein Freihandverkauf zulässig.“
  * § 377 Satz 5: „Der Kaufpreis ist beim Strafgericht zu erlegen, zugleich ist eine genaue Beschreibung jedes verkauften Gegenstands oder Vermögenswerts und der erzielte Erlös auf die in § 376 beschriebene Weise zu veröffentlichen.“
* **§ 378 StPO:**
  * § 378: „Wenn binnen der Ediktalfrist niemand ein Recht auf die beschriebenen Gegenstände dartut, so sind sie, wenn sie aber der Dringlichkeit wegen verkauft wurden, so ist ihr Erlös dem Beschuldigten auf sein Verlangen auszufolgen, sofern nicht durch einen Beschluß des zur Entscheidung in erster Instanz berufenen Gerichtes ausgesprochen ist, daß die Rechtmäßigkeit des Besitzes des Beschuldigten nicht glaubwürdig sei.“
* **§ 379 StPO:**
  * § 379 Satz 1: „Gegenstände und Vermögenswerte, die dem Beschuldigten nicht ausgefolgt werden, sind auf die im § 377 angeordnete Weise zu veräußern.“
  * § 379 Satz 2: „Der Kaufpreis ist an die Bundeskasse abzugeben.“
  * § 379 Satz 3: „Dem Berechtigten steht jedoch frei, seine Ansprüche auf den Kaufpreis gegen den Bund binnen dreißig Jahren vom Tage der dritten Einschaltung des Ediktes im Zivilrechtswege geltend zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 375: 7 Treffer (alle gelesen); § 376: 2 Treffer (alle gelesen); § 377: 4 Treffer (alle gelesen); § 378: 5 Treffer (alle gelesen); § 379: 2 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0088377** (`ECLI:AT:OGH0002:1974:RS0088377`, 12Os89/74; 14Os186/10z; 2011-01-25; zu § 375): »Gegenstand des Bedenklichkeitsverfahrens kann immer nur ein dem Beschuldigten gegenüber fremdes Gut sein. Eigengeld (§ 41 Abs 2 StVG) des Beschuldigten scheidet daher schon begrifflich aus; mit Eigengeld ist gemäß § 41 Abs 3 StVG vorzugehen.« Gerechnet in `beschlagnahmeFremderWerte` und `ediktUndBeschreibung`.
* **OGH RS0101276** (`ECLI:AT:OGH0002:1922:RS0101276`, 4Os194/22; 8Ob363/64; 1965-02-02; zu § 375): »Die Einleitung des Ediktalverfahrens nach § 375 StPO hat dann zu unterbleiben, wenn jemand bereits Eigentumsansprüche an der Sache angemeldet hat und andere Ansprüche nicht in Frage stehen. Können diese Eigentumsansprüche nicht sofort genügend nachgewiesen werden, dann ist das Begehren auf Ausfolgung auf den ordentlichen Zivilrechtsweg zu verweisen.« Gerechnet in `ediktUndBeschreibung` und `begehrenAufZivilrechtswegVerwiesen` (Altersvermerk: Wortlaut der damaligen Fassung nicht verglichen).
* **OGH RS0049837** (`ECLI:AT:OGH0002:1965:RS0049837`, 8Ob363/64; 1965-02-02; zu § 375): »Zur Frage der Verpflichtung zum Schadenersatz, wenn das Strafgericht ungeachtet der hiefür gegebenen Voraussetzungen die Einleitung des Bedenklichkeitsverfahrens nach den Bestimmungen der §§ 375 ff StPO unterläßt und die beschlagnahmten Gegenstände an einen nicht berechtigten Dritten (statt an den Verurteilten) ausfolgt. Auch dann, wenn gemäß den zitierten Bestimmungen der StPO der Antrag des Verurteilten auf Ausfolgung der von ihm in Anspruch genommenen Gegenstände abgelehnt wird, bleibt diesem die Klage auf Herausgabe der Gegenstände gegen die Republik Österreich. Er hat aber im Zuge des Prozesses den Beweis der Rechtmäßigkeit seines Besitzes zu erbringen.« Gerechnet in `herausgabeklageGegenBund` und `herausgabeklageBeweisGenuegt` (zweiter Teil; Altersvermerk).
* **OGH RS0096418** (`ECLI:AT:OGH0002:1986:RS0096418`, 12Os185/85; 1986-02-20; zu § 377): »Die Durchführung eines Freihandverkaufs anstelle der vom zuständigen Richter zugeordneten Versteigerung strafgerichtlich eingezogener Gegenstände verletzt nicht bloß den allgemeinen Anspruch auf Gesetzmäßigkeit der Amtsausübung, sondern zufolge Verhinderung der den Gesetzeszweck erfüllenden Veräußerungsform ein konkretes staatliches Recht.« Gerechnet in `verletzungStaatlichenVerwertungsrechts` (erster Satz; Altersvermerk).
* **OGH RS0003700** (`ECLI:AT:OGH0002:1980:RS0003700`, 9Os163/80; 1980-12-02; zu § 377): »Die §§ 408 Abs 2, 377 StPO (272 ff EO) normieren nicht bloß abstrakte Aufsichtsrechte, sondern ein konkretes Recht des Staates auf bestmögliche Verwertung verfallener oder eingezogener Gegenstände.« Gerechnet in `staatlichesVerwertungsrecht` (Altersvermerk: Zählung der damaligen Fassung).
* **OGH RS0101209** (`ECLI:AT:OGH0002:1926:RS0101209`, 2Ob536/26; 8Ob363/64; 1965-02-02; zu § 378): »Wenn das Strafgericht gemäß § 378 StPO ausgesprochen hat, daß die Rechtmäßigkeit des Besitzes des Beschuldigten an beschlagnahmten Gegenständen nicht glaubwürdig ist, so genügt für die Klage des Beschuldigten gegen den Bundesschatz auf Herausgabe dieser Gegenstände der Beweis der Glaubwürdigkeit der Rechtmäßigkeit seines Besitzes.« Gerechnet in `herausgabeklageBeweisGenuegt` (Altersvermerk).
* **OGH RS0046048** (`ECLI:AT:OGH0002:1924:RS0046048`, 2Ob104/24; 1924-02-21; zu § 378): »Zulässigkeit des Rechtsweges für die Klage auf Feststellung des Eigentums an Gegenständen, rücksichtlich deren vom Strafgerichte das Ediktalverfahren eingeleitet und ausgesprochen wurde, daß die Rechtmäßigkeit des Besitzes des Beschuldigten nicht glaubwürdig sei.« Gerechnet in `rechtswegFeststellungsklage` (Altersvermerk).

Gelesen und nicht übernommen:
* **§ 375:** RS0101284 (OGH; Stichwort ‚Zur Frage des Bedenklichkeitsverfahrens‘ ohne Satzaussage; auch zu §§ 376 bis 379 verzeichnet), RS0096290 (OGH, 1979; Beschlüsse nach § 367 Abs 1 und § 375 von einem Senat von drei Richtern, ohne Rechtsmittel; Altersvermerk: Der Text des heutigen § 375 kennt keinen Beschluss, die Besetzung rechnen andere Module), RS0010163 (OGH, 1965; freie Würdigung des bedenklichen Charakters des Besitzers durch das Strafgericht, nicht beschränkt durch § 323 ABGB oder eine andere Rechtsvermutung; Aussage über die Beweiswürdigung, keine Rechenregel, eine Funktion hätte die Rechtsvermutung nur als Eingabe ohne Wirkung), RS0101280 (OGH, 1922; Zuständigkeit des Bezirksgerichts, das die Erhebungen gepflogen hat, nach rechtskräftiger Entscheidung des Gerichtshofs; Altersvermerk: Erhebungen durch das Bezirksgericht und der Gerichtshof gibt es in dieser Ordnung nicht mehr, der Wortlaut der damaligen Fassung ist nicht verglichen), RS0049837 (OGH, 1965; erster Teil: Stichwort zur Frage des Schadenersatzes, wenn das Strafgericht das Bedenklichkeitsverfahren unterlässt und an einen nicht Berechtigten ausfolgt, ohne Satzaussage; der zweite Teil ist gerechnet).
* **§ 377:** RS0096418 (OGH, 1986; zweiter und dritter Satz: Schädigungsvorsatz und Erlös bei der Verhinderung der Versteigerung, Merkmale eines anderen Delikts, anderer Gegenstand; der erste Satz ist gerechnet), RS0003700 (OGH, 1980; zählt § 408 Abs 2 und § 272 ff EO der damaligen Fassung, gerechnet im Satz über das konkrete Recht des Staates; Altersvermerk).
* **§ 378:** RS0101286 (OGH, 1979; ‚Diese Beschlüsse‘ im Sinn des § 378 Abs 2, den es heute nicht mehr gibt; Altersvermerk, der Wortlaut der damaligen Fassung ist nicht verglichen).

## Spannungen

### § 375 Abs 1: Pflicht zum Edikt gegen RS0101276 (angemeldeter Eigentumsanspruch)
**Art:** Einschränkung

**Wortlaut:** § 375 Abs 1: „so sind sie zu beschlagnahmen (§ 115 Abs. 1 Z 2) und in einem Edikt (§ 376) so zu beschreiben“ (NOR40093438)

**Rechtsprechung:** OGH RS0101276 (`ECLI:AT:OGH0002:1922:RS0101276`): »Die Einleitung des Ediktalverfahrens nach § 375 StPO hat dann zu unterbleiben, wenn jemand bereits Eigentumsansprüche an der Sache angemeldet hat und andere Ansprüche nicht in Frage stehen.«

**Modell:** Der Wortlaut kennt keine Ausnahme; der Rechtssatz verneint das Edikt, wenn ein Eigentumsanspruch angemeldet ist und andere Ansprüche nicht in Frage stehen. Der Rechtssatz ist alt (Altersvermerk, Wortlaut der damaligen Fassung nicht verglichen). Das Modell folgt dem Rechtssatz: In diesem Fall ist das Edikt ausgeschlossen (Sperre in ediktUndBeschreibung), das Begehren auf Ausfolgung ist auf den Zivilrechtsweg zu verweisen, wenn der Nachweis nicht sofort genügt (begehrenAufZivilrechtswegVerwiesen).

### § 378: Beweismaß der Klage gegen den Bund (RS0101209 gegen RS0049837)
**Art:** Ergänzung

**Wortlaut:** § 378: „sofern nicht durch einen Beschluß des zur Entscheidung in erster Instanz berufenen Gerichtes ausgesprochen ist, daß die Rechtmäßigkeit des Besitzes des Beschuldigten nicht glaubwürdig sei“ (NOR40093444)

**Rechtsprechung:** OGH RS0101209 (`ECLI:AT:OGH0002:1926:RS0101209`): »so genügt für die Klage des Beschuldigten gegen den Bundesschatz auf Herausgabe dieser Gegenstände der Beweis der Glaubwürdigkeit der Rechtmäßigkeit seines Besitzes.« Dagegen OGH RS0049837 (`ECLI:AT:OGH0002:1965:RS0049837`): »Er hat aber im Zuge des Prozesses den Beweis der Rechtmäßigkeit seines Besitzes zu erbringen.«

**Modell:** Beide Rechtssätze stammen aus derselben Zeit (Altersvermerk, Wortlaut der damaligen Fassung nicht verglichen; der Volltext der Entscheidungen ist nicht gelesen). RS0101209 nennt den Fall, dass das Strafgericht den Beschluss nach § 378 gefasst hat, und lässt dann den Beweis der Glaubwürdigkeit genügen; RS0049837 nennt die Ablehnung des Antrags auf Ausfolgung ganz allgemein und verlangt den Beweis der Rechtmäßigkeit. Ob RS0049837 auch den Fall des Beschlusses erfasst, sagt der Rechtssatz nicht, der Volltext ist nicht gelesen: Das Modell führt es als Lesart-Eingabe (herausgabeklageBeweisGenuegt); erfasst er ihn, widersprechen sich die Rechtssätze bei bewiesener Glaubwürdigkeit und nicht bewiesener Rechtmäßigkeit (Ergebnis offen), sonst gilt im Fall des Beschlusses allein RS0101209; bleibt die Lesart offen und gehen die Lesarten verschieden aus, ist das Ergebnis offen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Dritte Einschaltung des Ediktes‘ (§ 379 Satz 3) gegen die Ediktsdatei (§ 376 Abs 1 Satz 1):** § 376 kennt nur die Aufnahme in die Ediktsdatei, § 379 zählt noch drei Einschaltungen; wie das zusammenpasst, sagt weder der Text noch ein abgefragter Rechtssatz. Das Modell nimmt den Tag der dritten Einschaltung als Eingabe (ein gültiges Datum) und rechnet von dort dreißig Jahre.
* **‚Binnen eines Jahres ab Bekanntmachung‘ (§ 376 Abs 1 Satz 2):** § 84 sagt nicht, wie ein Jahr zu zählen ist. Das Modell rechnet es wie Datum.plusJahre (der Tag der Bekanntmachung zählt nicht; Ende am Tag mit derselben Zahl des Folgejahres, bei fehlendem Tag am letzten Tag des Monats) und verschiebt das Ende nach § 84 Abs 1 Z 5 (Lesart; meldefristEnde).
* **‚Binnen dreißig Jahren‘ (§ 379 Satz 3):** Nach welcher Regel ein Ende auf einem freien Tag verschoben wird, sagt der Text nicht; das Modell nimmt den Rahmen als Eingabe (Fristende.Regel; klagefrist379).
* **‚Nach allem Anschein fremd‘ (§ 375 Abs 1):** Wertung des Gerichts (Eingabe).
* **‚Raschem Verderben, erheblicher Wertminderung oder Wertschwankung, unverhältnismäßigen Kosten‘ (§ 377 Satz 1):** Wertungen des Gerichts (Eingaben).
* **‚Sinngemäßem Vorliegen‘ (§ 377 Satz 3):** Ob die Voraussetzungen der §§ 280 oder 326 EO sinngemäß vorliegen, ist Eingabe.

## Befunde

* **Beschlagnahme und Edikt (`beschlagnahme_beispiele`):** Bei fremden Werten, deren Eigentümer nicht genannt wird, ist zu beschlagnahmen und zu beschreiben; Eigengeld des Beschuldigten ist ausgeschlossen; ein angemeldeter Eigentumsanspruch ohne andere Ansprüche sperrt das Edikt; offen bleibt offen.
* **Meldefrist (`meldefrist_376_beispiele`):** Bekanntmachung am 17. Oktober 2026 (Samstag): rechnerisches Ende am Sonntag, dem 17. Oktober 2027, verschoben auf Montag, den 18. Oktober 2027; am 29. Februar 2028: Ende am 28. Februar 2029.
* **Verwertung (`verwertung_377_beispiele`):** Jeder der vier Anlässe löst die Verwertung vor Ablauf der Ediktalfrist aus; die Versteigerung ist zulässig, die Weise der §§ 280 oder 326 EO und der Freihandverkauf nur mit ihren Voraussetzungen.
* **Ausfolgung (`ausfolgung_378_beispiele`):** Nach Ablauf der Ediktalfrist ohne Meldung und auf Verlangen an den Beschuldigten, nicht bei einem Beschluss, dass die Rechtmäßigkeit des Besitzes nicht glaubwürdig ist; die verspätete Meldung zählt nicht.
* **Klage und Kaufpreis (`kaufpreis_beispiele`):** Nicht ausgefolgte Gegenstände werden veräußert, der Kaufpreis geht an die Bundeskasse; die dreißig Jahre ab der dritten Einschaltung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Der Kalender ist argKalender.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 63 Mutanten, 56 gültig, 52 getötet, 4 überlebt, 7 ungültig. Die 4 Überlebenden sind gleichwertig: In `beschlagnahmeFremderWerte`, `ediktUndBeschreibung` und `beschreibungEntspricht` sind Operanden von `Wertung.und` vertauscht (kommutativ), in `verwertungVorEdiktablauf` die Argumente von `Nichtigkeitsgruende.anlaesseVerbinden` (symmetrisch und assoziativ, für alle Belegungen geprüft). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: `verwertungVorEdiktablauf` (der einzige gültige Mutant ist gleichwertig). Definitionen ohne gültigen Mutanten: `gemeinsamesEdiktMoeglich`, `verwertungsweiseZulaessig`, `anspruchAufKaufpreis`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 375 bis 379 StPO, OGH RS0088377, RS0101276, RS0049837, RS0096418, RS0003700, RS0101209, RS0046048 | `beschlagnahme_beispiele`, `meldefrist_376_beispiele`, `verwertung_377_beispiele`, `ausfolgung_378_beispiele`, `kaufpreis_beispiele`

namespace AustrianLawLean.StPO.Bedenklichkeitsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender Regel Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich anlaesseVerbinden)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 375: Beschlagnahme und Beschreibung im Edikt -/

/-- § 375 Abs 1, erster Teil (mit RS0088377): Werden bei einem Beschuldigten nach allem Anschein fremde Vermögenswerte aufgefunden, deren Eigentümer er nicht angeben kann oder will, sind sie zu beschlagnahmen: Sind beide Voraussetzungen erfüllt, besteht die Pflicht; sonst sagt der Absatz nichts. Eigengeld des Beschuldigten (§ 41 Abs 2 StVG) scheidet nach dem Rechtssatz schon begrifflich aus: Die Pflicht ist dann ausgeschlossen. Offen bleibt offen.
    * @key p375/abs1 -/
def beschlagnahmeFremderWerte (nachAnscheinFremd : Wertung) (eigentuemerNichtAngegeben eigengeldDesBeschuldigten : Bool) : Ausgang :=
  geltendmachungMoeglich (if eigengeldDesBeschuldigten then .ausgeschlossen else .nichtGeregelt)
    (vonWertungHinreichend (Wertung.und nachAnscheinFremd (Wertung.ofBool eigentuemerNichtAngegeben)))

/-- § 375 Abs 1, zweiter Teil (mit RS0088377, RS0101276): Die beschlagnahmten Vermögenswerte sind in einem Edikt zu beschreiben. Dieselben Voraussetzungen wie bei der Beschlagnahme, dazu zwei Sperren: Eigengeld des Beschuldigten (RS0088377) und ein bereits angemeldeter Eigentumsanspruch, wenn andere Ansprüche nicht in Frage stehen (RS0101276: Das Ediktalverfahren hat dann zu unterbleiben). Sonst besteht die Pflicht oder der Absatz sagt nichts; offen bleibt offen.
    * @key p375/abs1
    * Rechtsprechung zu § 375. -/
def ediktUndBeschreibung (nachAnscheinFremd : Wertung) (eigentuemerNichtAngegeben eigengeldDesBeschuldigten eigentumsanspruchAngemeldet andereAnspruecheInFrage : Bool) : Ausgang :=
  geltendmachungMoeglich
    (if eigengeldDesBeschuldigten || (eigentumsanspruchAngemeldet && !andereAnspruecheInFrage) then .ausgeschlossen else .nichtGeregelt)
    (vonWertungHinreichend (Wertung.und nachAnscheinFremd (Wertung.ofBool eigentuemerNichtAngegeben)))

/-- Rechtsprechung (RS0101276) zu § 375: Können die angemeldeten Eigentumsansprüche nicht sofort genügend nachgewiesen werden, ist das Begehren auf Ausfolgung auf den ordentlichen Zivilrechtsweg zu verweisen, und zwar im Fall, dass jemand bereits einen Eigentumsanspruch angemeldet hat und andere Ansprüche nicht in Frage stehen: Sind alle drei Voraussetzungen erfüllt, besteht die Pflicht zur Verweisung; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 375. -/
def begehrenAufZivilrechtswegVerwiesen (eigentumsanspruchAngemeldet andereAnspruecheInFrage nachweisSofortGenuegend : Bool) : Ausgang :=
  hinreichend (eigentumsanspruchAngemeldet && !andereAnspruecheInFrage && !nachweisSofortGenuegend)

/-- § 375 Abs 1, Ende: Die Beschreibung im Edikt muss so sein, dass der Eigentümer den Vermögenswert als den seinen erkennen kann (erste Voraussetzung), jedoch der Beweis des Eigentumsrechts der Bezeichnung wesentlicher Unterscheidungsmerkmale vorbehalten wird (zweite Voraussetzung). Fehlt eine, ist die Beschreibung nicht zulässig (ausgeschlossen); sind beide erfüllt, sagt der Absatz nichts weiter; offen bleibt offen.
    * @key p375/abs1 -/
def beschreibungEntspricht (eigentuemerKannErkennen unterscheidungsmerkmaleVorbehalten : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und eigentuemerKannErkennen unterscheidungsmerkmaleVorbehalten)

/-- § 375 Abs 2: Für das Verfahren auf Grund erhobener Ansprüche gelten die §§ 367 bis 369: Sind Ansprüche erhoben, besteht die Geltung; sonst sagt der Absatz nichts. Die Anwendung der §§ 367 bis 369 selbst rechnet das Modul zu den §§ 367 und 368 (Rückstellung, Bedenklichkeit) und zu den §§ 369 ff (Zuspruch).
    * @key p375/abs2 -/
def anspruchsverfahrenNach367Bis369 (anspruecheErhoben : Bool) : Ausgang := hinreichend anspruecheErhoben

/-! ## § 376: Ediktsdatei und Meldefrist -/

/-- § 376 Abs 1 Satz 1: Eine solche Beschreibung ist durch Aufnahme in die Ediktsdatei öffentlich bekannt zu machen (§ 89j Abs 1 GOG): Liegt die Beschreibung nach § 375 Abs 1 vor, besteht die Pflicht; sonst sagt der Satz nichts. Die Einzelheiten der Ediktsdatei im Gerichtsorganisationsgesetz sind nicht modelliert.
    * @key p376/abs1/satz1 -/
def ediktsdateiBekanntmachung (beschreibungNachAbs1Liegt : Bool) : Ausgang := hinreichend beschreibungNachAbs1Liegt

/-- § 376 Abs 1 Satz 2: In diesem Edikt ist der Eigentümer aufzufordern, sich binnen eines Jahres ab Bekanntmachung zu melden und sein Recht nachzuweisen: Enthält das Edikt die Aufforderung zur Meldung, die Aufforderung zum Nachweis und eine Frist von zwölf Monaten, entspricht es dem Satz (besteht); sonst sagt der Satz nichts.
    * @key p376/abs1/satz2 -/
def aufforderungImEdikt (fordertZurMeldungAuf fordertZumNachweisAuf : Bool) (fristInMonaten : Nat) : Ausgang :=
  hinreichend (fordertZurMeldungAuf && fordertZumNachweisAuf && fristInMonaten == 12)

/-- Das Ende der Ediktalfrist: ein Jahr ab Bekanntmachung (§ 376 Abs 1 Satz 2, `Datum.plusJahre`: bei fehlendem Tag der letzte Tag des Monats), nach § 84 Abs 1 Z 5 verschoben (Lesart). Die Bekanntmachung ist ein Kalendertag (`Datum.gueltig`): Ein unmöglicher Tag wie der 31. Februar lässt sich nicht eingeben.
    * @key p376/abs1/satz2 -/
def meldefristEnde (k : Fristkalender) (bekanntmachung : { d : Datum // d.gueltig = true }) : Tag :=
  fristende k (bekanntmachung.val.plusJahre 1).toTag 0

/-- Eine Meldung an einem Tag ist rechtzeitig, wenn sie spätestens am Ende der Ediktalfrist erfolgt (§ 376 Abs 1 Satz 2, § 84 Abs 1 Z 5). -/
def meldungRechtzeitig (k : Fristkalender) (bekanntmachung : { d : Datum // d.gueltig = true }) (tag : Tag) : Bool :=
  decide (tag ≤ meldefristEnde k bekanntmachung)

/-- § 376 Abs 2: Die Auffindung von Gegenständen, derentwegen eine unverzügliche abgesonderte Bekanntmachung nicht notwendig erscheint, kann von Zeit zu Zeit in gemeinsamen Edikten bekanntgemacht werden (Ermächtigung): Erscheint die abgesonderte Bekanntmachung nicht notwendig (Wertung `nein`), besteht die Befugnis; sonst sagt der Absatz nichts; offen bleibt offen.
    * @key p376/abs2 -/
def gemeinsamesEdiktMoeglich (abgesonderteBekanntmachungNotwendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht abgesonderteBekanntmachungNotwendig)

/-! ## § 377: Verwertung vor Ablauf der Ediktalfrist -/

/-- § 377 Satz 1: Unterliegt der fremde Gegenstand oder Vermögenswert einem raschen Verderben, einer erheblichen Wertminderung oder Wertschwankung oder lässt er sich nur mit unverhältnismäßigen Kosten bis zum Ablauf der Ediktalfrist aufbewahren, so ist er vom Gericht bereits vor diesem Zeitpunkt zu verwerten: Jeder der vier Anlässe genügt (Wertungen); liegt einer vor, besteht die Pflicht; sonst sagt der Satz nichts; offen bleibt offen.
    * @key p377/t1/satz1 -/
def verwertungVorEdiktablauf (rascheVerderben erheblicheWertminderung erheblicheWertschwankung unverhaeltnismaessigeKosten : Wertung) : Ausgang :=
  anlaesseVerbinden (vonWertungHinreichend rascheVerderben)
    (anlaesseVerbinden (vonWertungHinreichend erheblicheWertminderung)
      (anlaesseVerbinden (vonWertungHinreichend erheblicheWertschwankung) (vonWertungHinreichend unverhaeltnismaessigeKosten)))

/-- Die Weisen der Verwertung (§ 377 Satz 3 und 4). -/
inductive Verwertungsweise377 where
  | oeffentlicheVersteigerung
  | weiseNach280Oder326Eo
  | freihandverkauf
  deriving DecidableEq, Repr

/-- § 377 Satz 2 bis 4: Die Verwertung hat nach den Bestimmungen der Exekutionsordnung zu erfolgen (Satz 2), durch öffentliche Versteigerung (§ 274 EO) oder bei sinngemäßem Vorliegen der Voraussetzungen des § 280 oder § 326 EO auf die dort vorgesehene Weise (Satz 3); in den Fällen des § 268 EO ist auch ein Freihandverkauf zulässig (Satz 4). Die öffentliche Versteigerung ist zulässig (besteht); die Weise der §§ 280 oder 326 EO und der Freihandverkauf sind es, wenn ihre Voraussetzungen vorliegen (Wertungen); sonst sagt der Satz nichts; offen bleibt offen. Die Voraussetzungen der Exekutionsordnung selbst sind Eingaben.
    * @key p377/t1/satz2
    * @key p377/t1/satz3
    * @key p377/t1/satz4 -/
def verwertungsweiseZulaessig (w : Verwertungsweise377) (voraussetzungenNach280Oder326 voraussetzungenNach268 : Wertung) : Ausgang :=
  match w with
  | .oeffentlicheVersteigerung => .besteht
  | .weiseNach280Oder326Eo => vonWertungHinreichend voraussetzungenNach280Oder326
  | .freihandverkauf => vonWertungHinreichend voraussetzungenNach268

/-- § 377 Satz 5: Der Kaufpreis ist beim Strafgericht zu erlegen; zugleich ist eine genaue Beschreibung jedes verkauften Gegenstands oder Vermögenswerts und der erzielte Erlös auf die in § 376 beschriebene Weise zu veröffentlichen: Ist verkauft worden, bestehen beide Pflichten (Erlag und Veröffentlichung); sonst sagt der Satz nichts.
    * @key p377/t1/satz5 -/
def erlagUndVeroeffentlichung (verkauft : Bool) : Ausgang := hinreichend verkauft

/-- Rechtsprechung (RS0096418) zu § 377: Die Durchführung eines Freihandverkaufs anstelle der vom zuständigen Richter zugeordneten Versteigerung strafgerichtlich eingezogener Gegenstände verletzt ein konkretes staatliches Recht: Hat der Richter die Versteigerung zugeordnet und wird ein Freihandverkauf durchgeführt, besteht die Verletzung; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 377. -/
def verletzungStaatlichenVerwertungsrechts (versteigerungZugeordnet freihandverkaufDurchgefuehrt : Bool) : Ausgang :=
  hinreichend (versteigerungZugeordnet && freihandverkaufDurchgefuehrt)

/-- Rechtsprechung (RS0003700) zu § 377: Die Bestimmungen über die Verwertung normieren nicht bloß abstrakte Aufsichtsrechte, sondern ein konkretes Recht des Staates auf bestmögliche Verwertung verfallener oder eingezogener Gegenstände: Sind die Gegenstände verfallen oder eingezogen, besteht das Recht; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 377. -/
def staatlichesVerwertungsrecht (verfallenOderEingezogen : Bool) : Ausgang := hinreichend verfallenOderEingezogen

/-! ## § 378: Ausfolgung an den Beschuldigten -/

/-- Die Ediktalfrist ist an einem Stichtag abgelaufen, wenn ihr Ende vor diesem Tag liegt (§ 376 Abs 1 Satz 2). -/
def ediktalfristAbgelaufen (k : Fristkalender) (bekanntmachung : { d : Datum // d.gueltig = true }) (heute : Tag) : Bool :=
  decide (meldefristEnde k bekanntmachung < heute)

/-- Eine Meldung auf das Edikt (§ 376 Abs 1 Satz 2): der Tag der Meldung und die Wertung des Gerichts, ob damit ein Recht dargetan ist, also ob der Eigentümer sich gemeldet und sein Recht nachgewiesen hat (Eingabe: eine Meldung allein tut ein Recht nicht dar). -/
structure Meldung378 where
  tag : Tag
  rechtDargetan : Wertung

/-- Niemand hat binnen der Ediktalfrist ein Recht dargetan (§ 378; Wertung): Eine Meldung zählt nur, wenn sie innerhalb der Frist liegt und mit ihr ein Recht dargetan ist (Meldung und Nachweis nach § 376 Abs 1 Satz 2); eine verspätete Meldung oder eine ohne Nachweis hindert nicht (`ja`), eine rechtzeitige mit dargetanem Recht ist `nein`, ein offenes Darlegen macht das Ergebnis `offen`, soweit nichts anderes feststeht. -/
def niemandTutRechtDar (k : Fristkalender) (bekanntmachung : { d : Datum // d.gueltig = true }) (meldungen : List Meldung378) : Wertung :=
  meldungen.foldr (fun m acc => Wertung.und (if meldungRechtzeitig k bekanntmachung m.tag then Wertung.nicht m.rechtDargetan else Wertung.ja) acc) Wertung.ja

/-- § 378: Wenn binnen der Ediktalfrist niemand ein Recht auf die beschriebenen Gegenstände dartut, sind sie, wenn sie aber der Dringlichkeit wegen verkauft wurden, ihr Erlös, dem Beschuldigten auf sein Verlangen auszufolgen, sofern nicht durch einen Beschluss des Gerichts erster Instanz ausgesprochen ist, dass die Rechtmäßigkeit des Besitzes nicht glaubwürdig sei. Ist die Ediktalfrist abgelaufen, hat niemand binnen ihrer ein Recht dargetan (eine rechtzeitige Meldung ohne Nachweis tut es nicht dar; Wertung je Meldung) und verlangt der Beschuldigte die Ausfolgung, besteht die Pflicht; ein solcher Beschluss schließt sie aus (Ausnahme); sonst sagt der Satz nichts; ein offenes Darlegen macht das Ergebnis `offen`.
    * @key p378/t1 -/
def ausfolgungAnBeschuldigten (k : Fristkalender) (bekanntmachung : { d : Datum // d.gueltig = true }) (heute : Tag) (meldungen : List Meldung378) (beschuldigterVerlangt beschlussNichtGlaubwuerdigErgangen : Bool) : Ausgang :=
  geltendmachungMoeglich (if beschlussNichtGlaubwuerdigErgangen then .ausgeschlossen else .nichtGeregelt)
    (vonWertungHinreichend (Wertung.und (Wertung.ofBool (ediktalfristAbgelaufen k bekanntmachung heute && beschuldigterVerlangt)) (niemandTutRechtDar k bekanntmachung meldungen)))

/-- Rechtsprechung (RS0049837, zweiter Teil) zu § 375: Auch dann, wenn der Antrag des Verurteilten auf Ausfolgung der von ihm in Anspruch genommenen Gegenstände abgelehnt wird, bleibt diesem die Klage auf Herausgabe gegen die Republik Österreich: Wird der Antrag abgelehnt, besteht die Klage; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 375. -/
def herausgabeklageGegenBund (antragAufAusfolgungAbgelehnt : Bool) : Ausgang := hinreichend antragAufAusfolgungAbgelehnt

/-- Rechtsprechung (RS0101209, RS0049837) zu § 378: Hat das Strafgericht den Beschluss gefasst, dass die Rechtmäßigkeit des Besitzes nicht glaubwürdig ist, genügt für die Klage des Beschuldigten gegen den Bund auf Herausgabe der Beweis der Glaubwürdigkeit der Rechtmäßigkeit seines Besitzes (RS0101209, hinreichend: Wertung `ja` ergibt besteht, `nein` nichts, `offen` bleibt offen). Wird der Antrag auf Ausfolgung abgelehnt, hat er im Prozess den Beweis der Rechtmäßigkeit zu erbringen (RS0049837, notwendig: Wertung `nein` schließt aus, `ja` entscheidet allein nichts); ohne den Beschluss gilt allein dieser Rechtssatz.
    Ob RS0049837 auch den Fall des Beschlusses erfasst, sagt der Rechtssatz nicht (die Volltexte sind nicht gelesen): Das ist eine Lesart (Eingabe, Wertung). Erfasst er ihn (`ja`), gelten im Fall des Beschlusses beide Rechtssätze; sie widersprechen einander, wenn die Glaubwürdigkeit bewiesen ist, die Rechtmäßigkeit aber nicht (hinreichend gegen notwendig: `offen`). Erfasst er ihn nicht (`nein`), gilt im Fall des Beschlusses allein RS0101209. Ist die Lesart `offen`, bleibt es `offen`, wenn beide Lesarten verschieden ausgehen.
    * Rechtsprechung zu §§ 375 und 378. -/
def herausgabeklageBeweisGenuegt (beschlussNichtGlaubwuerdigErgangen : Bool) (rs0049837ErfasstAuchDenFallDesBeschlusses glaubwuerdigkeitBewiesen rechtmaessigkeitBewiesen : Wertung) : Ausgang :=
  let hinreichendNachRs0101209 := vonWertungHinreichend glaubwuerdigkeitBewiesen
  let notwendigNachRs0049837 := vonWertungNotwendig rechtmaessigkeitBewiesen
  if beschlussNichtGlaubwuerdigErgangen then
    let beideRechtssaetze := if hinreichendNachRs0101209 = .nichtGeregelt then notwendigNachRs0049837 else if notwendigNachRs0049837 = .nichtGeregelt then hinreichendNachRs0101209 else .offen
    match rs0049837ErfasstAuchDenFallDesBeschlusses with
    | .ja => beideRechtssaetze
    | .nein => hinreichendNachRs0101209
    | .offen => if beideRechtssaetze = hinreichendNachRs0101209 then hinreichendNachRs0101209 else .offen
  else notwendigNachRs0049837

/-- Rechtsprechung (RS0046048) zu § 378: Für die Klage auf Feststellung des Eigentums an Gegenständen, hinsichtlich derer das Strafgericht das Ediktalverfahren eingeleitet und ausgesprochen hat, dass die Rechtmäßigkeit des Besitzes des Beschuldigten nicht glaubwürdig sei, ist der Rechtsweg zulässig: Sind beide Voraussetzungen erfüllt, besteht die Zulässigkeit; sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 378. -/
def rechtswegFeststellungsklage (ediktalverfahrenEingeleitet beschlussNichtGlaubwuerdigErgangen : Bool) : Ausgang :=
  hinreichend (ediktalverfahrenEingeleitet && beschlussNichtGlaubwuerdigErgangen)

/-! ## § 379: Veräußerung und Kaufpreis -/

/-- § 379 Satz 1 und 2: Gegenstände und Vermögenswerte, die dem Beschuldigten nicht ausgefolgt werden, sind auf die in § 377 angeordnete Weise zu veräußern (Satz 1); der Kaufpreis ist an die Bundeskasse abzugeben (Satz 2): Wird nicht an den Beschuldigten ausgefolgt, bestehen beide Pflichten; sonst sagt der Satz nichts.
    * @key p379/t1/satz1
    * @key p379/t1/satz2 -/
def veraeusserungUndKaufpreis (anBeschuldigtenAusgefolgt : Bool) : Ausgang := hinreichend (!anBeschuldigtenAusgefolgt)

/-- § 379 Satz 3: Das Ende der dreißig Jahre vom Tage der dritten Einschaltung des Ediktes: `Datum.plusJahre` (bei fehlendem Tag der letzte Tag des Monats), verschoben nach dem Rahmen, den der Aufrufer angibt (Eingabe; Annahme: die Voreinstellung des Zivilrechts, `Regel.zivilrecht`). Der Tag der dritten Einschaltung ist ein Kalendertag (`Datum.gueltig`).
    * @key p379/t1/satz3 -/
def klagefrist379 (r : Regel) (k : Fristkalender) (dritteEinschaltung : { d : Datum // d.gueltig = true }) : Ende :=
  r.ende k (dritteEinschaltung.val.plusJahre 30).toTag

/-- § 379 Satz 3: Dem Berechtigten steht frei, seine Ansprüche auf den Kaufpreis gegen den Bund binnen dreißig Jahren vom Tage der dritten Einschaltung im Zivilrechtsweg geltend zu machen: Ist er berechtigt (Wertung `ja`), besteht die Befugnis; nach dem Ende der Frist ist sie ausgeschlossen (Wertung der Rechtzeitigkeit `nein`); sonst sagt der Satz nichts; offen bleibt offen.
    * @key p379/t1/satz3 -/
def anspruchAufKaufpreis (r : Regel) (k : Fristkalender) (dritteEinschaltung : { d : Datum // d.gueltig = true }) (tag : Tag) (berechtigt : Wertung) : Ausgang :=
  geltendmachungMoeglich (vonWertungVerbot (Wertung.nicht ((klagefrist379 r k dritteEinschaltung).rechtzeitig tag))) (vonWertungHinreichend berechtigt)

/-! ## Sätze -/

/-- Eigengeld des Beschuldigten wird nie nach § 375 Abs 1 beschlagnahmt: Die Pflicht ist für jede Eingabe ausgeschlossen (RS0088377). -/
theorem eigengeld_nie_beschlagnahme (a : Wertung) (b : Bool) : beschlagnahmeFremderWerte a b true = .ausgeschlossen := by
  cases a <;> cases b <;> decide

/-- Ein angemeldeter Eigentumsanspruch ohne andere Ansprüche sperrt das Edikt, für jede Wertung und jede Eingabe (RS0101276). -/
theorem angemeldeter_anspruch_sperrt_edikt (a : Wertung) (b e : Bool) : ediktUndBeschreibung a b e true false = .ausgeschlossen := by
  cases a <;> cases b <;> cases e <;> decide

/-- Die Ausfolgung an den Beschuldigten ist bei einem Beschluss, dass die Rechtmäßigkeit des Besitzes nicht glaubwürdig ist, nie gegeben, für jede Eingabe (§ 378). -/
theorem beschluss_sperrt_ausfolgung (k : Fristkalender) (b : { d : Datum // d.gueltig = true }) (h : Tag) (m : List Meldung378) (v : Bool) :
    ausfolgungAnBeschuldigten k b h m v true = .ausgeschlossen := by
  unfold ausfolgungAnBeschuldigten
  cases hw : Wertung.und (Wertung.ofBool (ediktalfristAbgelaufen k b h && v)) (niemandTutRechtDar k b m) <;> simp [vonWertungHinreichend, geltendmachungMoeglich]

/-- Vor Ablauf der Ediktalfrist besteht die Ausfolgung nie, für jede Eingabe (§ 378: ‚binnen der Ediktalfrist‘). -/
theorem keine_ausfolgung_vor_ablauf (k : Fristkalender) (b : { d : Datum // d.gueltig = true }) (h : Tag) (hh : h ≤ meldefristEnde k b) (m : List Meldung378) (v e : Bool) :
    ausfolgungAnBeschuldigten k b h m v e ≠ .besteht := by
  have : ediktalfristAbgelaufen k b h = false := by
    simp [ediktalfristAbgelaufen]
    exact hh
  cases e <;> simp [ausfolgungAnBeschuldigten, geltendmachungMoeglich, this, Wertung.ofBool, Wertung.und, vonWertungHinreichend]

/-- Eine Meldung innerhalb der Ediktalfrist, mit der ein Recht dargetan ist, verhindert die Ausfolgung an den Beschuldigten, für jede Eingabe: Hat jemand rechtzeitig ein Recht dargetan, besteht die Pflicht nicht. Eine Meldung ohne Nachweis hindert dagegen nicht (siehe `ausfolgung_378_beispiele`). -/
theorem rechtzeitige_meldung_verhindert_ausfolgung (k : Fristkalender) (b : { d : Datum // d.gueltig = true }) (h t : Tag) (ht : meldungRechtzeitig k b t = true) (m : List Meldung378) (v e : Bool) :
    ausfolgungAnBeschuldigten k b h (⟨t, .ja⟩ :: m) v e ≠ .besteht := by
  have : niemandTutRechtDar k b (⟨t, .ja⟩ :: m) = .nein := by
    simp [niemandTutRechtDar, ht, Wertung.nicht, Wertung.und]
  unfold ausfolgungAnBeschuldigten
  rw [this]
  cases e <;> cases Wertung.ofBool (ediktalfristAbgelaufen k b h && v) <;> simp [geltendmachungMoeglich, Wertung.und, vonWertungHinreichend]

/-- Die Lesart der Beweismaße ändert nichts, wenn kein Beschluss ergangen ist: Dann gilt allein RS0049837 (notwendig), für jede Lesart. -/
theorem beweismass_ohne_beschluss_unabhaengig_von_lesart (l g r : Wertung) :
    herausgabeklageBeweisGenuegt false l g r = vonWertungNotwendig r := by
  cases l <;> simp [herausgabeklageBeweisGenuegt]

/-- Beispiele zu § 375: Beschlagnahme und Edikt bei fremden Werten, deren Eigentümer nicht genannt wird; Eigengeld ausgeschlossen; ein angemeldeter Eigentumsanspruch ohne andere Ansprüche sperrt das Edikt (und verweist auf den Zivilrechtsweg, wenn der Nachweis nicht sofort genügt); offen bleibt offen; die Beschreibung muss beide Anforderungen erfüllen; die Verweisung auf die §§ 367 bis 369. -/
theorem beschlagnahme_beispiele :
    beschlagnahmeFremderWerte .ja true false = .besteht ∧ beschlagnahmeFremderWerte .ja false false = .nichtGeregelt ∧
    beschlagnahmeFremderWerte .nein true false = .nichtGeregelt ∧ beschlagnahmeFremderWerte .offen true false = .offen ∧
    beschlagnahmeFremderWerte .ja true true = .ausgeschlossen ∧
    ediktUndBeschreibung .ja true false false false = .besteht ∧ ediktUndBeschreibung .ja true false true true = .besteht ∧
    ediktUndBeschreibung .ja true false true false = .ausgeschlossen ∧ ediktUndBeschreibung .ja true true false false = .ausgeschlossen ∧
    ediktUndBeschreibung .nein true false false false = .nichtGeregelt ∧ ediktUndBeschreibung .offen true false false false = .offen ∧
    begehrenAufZivilrechtswegVerwiesen true false false = .besteht ∧ begehrenAufZivilrechtswegVerwiesen true false true = .nichtGeregelt ∧
    begehrenAufZivilrechtswegVerwiesen true true false = .nichtGeregelt ∧ begehrenAufZivilrechtswegVerwiesen false false false = .nichtGeregelt ∧
    beschreibungEntspricht .ja .ja = .nichtGeregelt ∧ beschreibungEntspricht .ja .nein = .ausgeschlossen ∧ beschreibungEntspricht .nein .ja = .ausgeschlossen ∧
    beschreibungEntspricht .offen .ja = .offen ∧
    anspruchsverfahrenNach367Bis369 true = .besteht ∧ anspruchsverfahrenNach367Bis369 false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 376: Bekanntmachung in der Ediktsdatei; das Edikt mit Aufforderung zur Meldung und zum Nachweis binnen zwölf Monaten; gemeinsame Edikte nur, wenn die abgesonderte Bekanntmachung nicht notwendig erscheint; die Meldefrist ab Bekanntmachung am 17. Oktober 2026 (Samstag): rechnerisches Ende Sonntag, der 17. Oktober 2027, verschoben auf Montag, den 18. Oktober 2027; Bekanntmachung am 22. Dezember 2026: Mittwoch, der 22. Dezember 2027; am 29. Februar 2028: der 28. Februar 2029; die Meldung am Fristende rechtzeitig, am Tag danach nicht. -/
theorem meldefrist_376_beispiele :
    ediktsdateiBekanntmachung true = .besteht ∧ ediktsdateiBekanntmachung false = .nichtGeregelt ∧
    aufforderungImEdikt true true 12 = .besteht ∧ aufforderungImEdikt true true 6 = .nichtGeregelt ∧
    aufforderungImEdikt false true 12 = .nichtGeregelt ∧ aufforderungImEdikt true false 12 = .nichtGeregelt ∧
    gemeinsamesEdiktMoeglich .nein = .besteht ∧ gemeinsamesEdiktMoeglich .ja = .nichtGeregelt ∧ gemeinsamesEdiktMoeglich .offen = .offen ∧
    meldefristEnde (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ = tagNr 2027 10 18 ∧
    meldefristEnde (argKalender .offen) ⟨⟨2026, 12, 22⟩, by decide⟩ = tagNr 2027 12 22 ∧
    meldefristEnde (argKalender .offen) ⟨⟨2028, 2, 29⟩, by decide⟩ = tagNr 2029 2 28 ∧
    meldungRechtzeitig (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 18) = true ∧
    meldungRechtzeitig (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) = false := by
  decide +kernel

/-- Beispiele zu § 377: Jeder der vier Anlässe löst die Verwertung vor Ablauf der Ediktalfrist aus; keiner: nichts; offen bleibt offen; die Versteigerung ist zulässig, die Weise der §§ 280 oder 326 EO und der Freihandverkauf nur mit ihren Voraussetzungen; Erlag und Veröffentlichung nach dem Verkauf; die Verletzung des staatlichen Rechts bei Freihandverkauf anstelle der zugeordneten Versteigerung; das Recht des Staates an verfallenen oder eingezogenen Gegenständen. -/
theorem verwertung_377_beispiele :
    verwertungVorEdiktablauf .ja .nein .nein .nein = .besteht ∧ verwertungVorEdiktablauf .nein .ja .nein .nein = .besteht ∧
    verwertungVorEdiktablauf .nein .nein .ja .nein = .besteht ∧ verwertungVorEdiktablauf .nein .nein .nein .ja = .besteht ∧
    verwertungVorEdiktablauf .nein .nein .nein .nein = .nichtGeregelt ∧ verwertungVorEdiktablauf .offen .nein .nein .nein = .offen ∧
    verwertungVorEdiktablauf .offen .ja .nein .nein = .besteht ∧
    verwertungsweiseZulaessig .oeffentlicheVersteigerung .nein .nein = .besteht ∧
    verwertungsweiseZulaessig .weiseNach280Oder326Eo .ja .nein = .besteht ∧ verwertungsweiseZulaessig .weiseNach280Oder326Eo .nein .ja = .nichtGeregelt ∧
    verwertungsweiseZulaessig .freihandverkauf .nein .ja = .besteht ∧ verwertungsweiseZulaessig .freihandverkauf .ja .nein = .nichtGeregelt ∧
    verwertungsweiseZulaessig .freihandverkauf .nein .offen = .offen ∧
    erlagUndVeroeffentlichung true = .besteht ∧ erlagUndVeroeffentlichung false = .nichtGeregelt ∧
    verletzungStaatlichenVerwertungsrechts true true = .besteht ∧ verletzungStaatlichenVerwertungsrechts true false = .nichtGeregelt ∧
    verletzungStaatlichenVerwertungsrechts false true = .nichtGeregelt ∧
    staatlichesVerwertungsrecht true = .besteht ∧ staatlichesVerwertungsrecht false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 378: Bekanntmachung am 17. Oktober 2026, Ende der Ediktalfrist am 18. Oktober 2027. Am 19. Oktober 2027 ohne Meldung und auf Verlangen: Ausfolgung; am 18. Oktober 2027 (Fristende) noch nicht; eine Meldung am 18. Oktober 2027, mit der ein Recht dargetan ist, verhindert sie; eine Meldung am 18. Oktober 2027 ohne Nachweis (Wertung `nein`) verhindert sie nicht, bei offener Wertung ist das Ergebnis offen; eine Meldung am 19. Oktober 2027 verhindert sie nicht; ohne Verlangen nicht; bei einem Beschluss, dass die Rechtmäßigkeit nicht glaubwürdig ist, ausgeschlossen. Die Klage nach Ablehnung des Antrags; das Beweismaß: mit Beschluss genügt die Glaubwürdigkeit, wenn RS0049837 den Fall des Beschlusses nicht erfasst; erfasst er ihn, widersprechen die Rechtssätze einander bei bewiesener Glaubwürdigkeit ohne bewiesene Rechtmäßigkeit (offen); ohne Beschluss ist der Beweis der Rechtmäßigkeit notwendig; der Rechtsweg für die Feststellungsklage. -/
theorem ausfolgung_378_beispiele :
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [] true false = .besteht ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 18) [] true false = .nichtGeregelt ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [⟨tagNr 2027 10 18, .ja⟩] true false = .nichtGeregelt ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [⟨tagNr 2027 10 18, .nein⟩] true false = .besteht ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [⟨tagNr 2027 10 18, .offen⟩] true false = .offen ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [⟨tagNr 2027 10 18, .ja⟩, ⟨tagNr 2027 10 10, .offen⟩] true false = .nichtGeregelt ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 20) [⟨tagNr 2027 10 19, .ja⟩] true false = .besteht ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [] false false = .nichtGeregelt ∧
    ausfolgungAnBeschuldigten (argKalender .offen) ⟨⟨2026, 10, 17⟩, by decide⟩ (tagNr 2027 10 19) [] true true = .ausgeschlossen ∧
    herausgabeklageGegenBund true = .besteht ∧ herausgabeklageGegenBund false = .nichtGeregelt ∧
    herausgabeklageBeweisGenuegt true .nein .ja .nein = .besteht ∧ herausgabeklageBeweisGenuegt true .nein .nein .ja = .nichtGeregelt ∧
    herausgabeklageBeweisGenuegt true .nein .offen .nein = .offen ∧
    herausgabeklageBeweisGenuegt true .ja .ja .nein = .offen ∧ herausgabeklageBeweisGenuegt true .ja .ja .ja = .besteht ∧
    herausgabeklageBeweisGenuegt true .ja .nein .nein = .ausgeschlossen ∧ herausgabeklageBeweisGenuegt true .ja .nein .ja = .nichtGeregelt ∧
    herausgabeklageBeweisGenuegt true .offen .ja .nein = .offen ∧ herausgabeklageBeweisGenuegt true .offen .ja .ja = .besteht ∧
    herausgabeklageBeweisGenuegt true .offen .nein .nein = .offen ∧ herausgabeklageBeweisGenuegt true .offen .nein .ja = .nichtGeregelt ∧
    herausgabeklageBeweisGenuegt false .nein .ja .nein = .ausgeschlossen ∧ herausgabeklageBeweisGenuegt false .nein .nein .ja = .nichtGeregelt ∧
    herausgabeklageBeweisGenuegt false .nein .nein .offen = .offen ∧
    rechtswegFeststellungsklage true true = .besteht ∧ rechtswegFeststellungsklage true false = .nichtGeregelt ∧
    rechtswegFeststellungsklage false true = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu § 379: Nicht ausgefolgte Gegenstände werden veräußert; ausgefolgte nicht (der Satz sagt nichts). Die dreißig Jahre ab der dritten Einschaltung am 10. Dezember 2026: das Ende nach der Voreinstellung des Zivilrechts; ein Berechtigter kann am Fristende noch klagen, am Tag danach nicht; ein nicht Berechtigter: nichts; offen bleibt offen. -/
theorem kaufpreis_beispiele :
    veraeusserungUndKaufpreis false = .besteht ∧ veraeusserungUndKaufpreis true = .nichtGeregelt ∧
    klagefrist379 .zivilrecht (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ = .am (tagNr 2056 12 11) ∧
    anspruchAufKaufpreis .zivilrecht (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2056 12 11) .ja = .besteht ∧
    anspruchAufKaufpreis .zivilrecht (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2056 12 12) .ja = .ausgeschlossen ∧
    anspruchAufKaufpreis .zivilrecht (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2056 12 11) .nein = .nichtGeregelt ∧
    anspruchAufKaufpreis .zivilrecht (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2056 12 11) .offen = .offen := by
  decide +kernel

end AustrianLawLean.StPO.Bedenklichkeitsverfahren
