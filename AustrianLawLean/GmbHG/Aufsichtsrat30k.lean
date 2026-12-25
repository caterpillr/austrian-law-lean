import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Organe
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.UGB.JahresabschlussGliederung
import AustrianLawLean.UGB.KonzernabschlussPflicht
import AustrianLawLean.UGB.Konzernlagebericht

/-!
# Aufsichtsrat: Prüfung und Bericht, Vertretung, Vergütung und Haftung (§§ 30k bis 33 GmbHG)

Das Modul erfasst die Prüfung der Unterlagen und den Bericht an die Generalversammlung (§ 30k), die Vertretung der Gesellschaft gegenüber den Geschäftsführern und weitere Obliegenheiten (§ 30l), die Vergütung der Aufsichtsratsmitglieder (§ 31), den Bericht über Geschäfte nach § 25 Abs 4 (§ 32) sowie Sorgfalt, Haftung und Verjährung über § 33 mit der ungeteilten Hand neben den Geschäftsführern. Es nutzt `UGB.JahresabschlussGliederung` (§ 222 Abs 1 UGB), `UGB.KonzernabschlussPflicht` (§ 244 UGB), `UGB.Konzernlagebericht` (§ 267c UGB), `GmbHG.Gesellschafter` (Mehrheiten) und `GmbHG.Organe` (Sorgfalt nach § 25 Abs 1a) und verändert sie nicht. Die Rechnung des § 25 selbst (Sorgfalt, Ersatzpflicht, Beginn der Verjährung) steht im Modul zu §§ 25 bis 28a (`GmbHG.Haftung25`); die Frist des § 33 rechnet mit `Haftung25.verjaehrungsende25`, und `sorgfalt33_wie_sorgfalt25` zeigt, dass der Sorgfaltsmaßstab für alle Eingaben mit `Haftung25.sorgfaltsgemaess25` übereinstimmt.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 30k (`NOR40275546`), § 30l (`NOR12023029`), § 31 (`NOR12023030`), § 32 (`NOR12023031`), § 33 (`NOR12023032`).

Zitate:
* **§ 30k GmbHG:**
  * § 30k Abs 1 Satz 1: „Der Aufsichtsrat hat folgende Unterlagen zu prüfen und der Generalversammlung darüber zu berichten:“
  * § 30k Abs 1 Z 1: „die in § 222 Abs. 1 UGB genannten Unterlagen;“
  * § 30k Abs 1 Z 2: „gegebenenfalls einen Vorschlag für die Gewinnverwendung;“
  * § 30k Abs 1 Z 3: „gegebenenfalls die in § 244 Abs. 1 UGB genannten Unterlagen;“
  * § 30k Abs 1 Z 4: „gegebenenfalls den konsolidierten Bericht über Zahlungen an staatliche Stellen (§ 267c UGB);“
  * § 30k Abs 1 Z 5: „gegebenenfalls den Ertragsteuerinformationsbericht (§ 4 CBCR-VG);“
  * § 30k Abs 1 Z 6: „gegebenenfalls eine Stellungnahme der Belegschaftsvertretung gemäß § 108 Abs. 5 ArbVG.“
  * § 30k Abs 2 Satz 1: „In dem Bericht hat der Aufsichtsrat mitzuteilen, in welcher Art und in welchem Umfang er die Geschäftsführung der Gesellschaft während des Geschäftsjahrs geprüft hat, welche Stelle den Jahresabschluß und den Lagebericht sowie gegebenenfalls den gesonderten nichtfinanziellen Bericht, den Corporate Governance-Bericht und den Bericht über Zahlungen an staatliche Stellen geprüft hat und ob diese Prüfungen nach ihrem abschließenden Ergebnis zu wesentlichen Beanstandungen Anlaß gegeben haben.“
  * § 30k Abs 2 Satz 2: „(_____________ Anm. 1: Art. 4 Z 6 des Nachhaltigkeitsberichtsgesetzes – NaBeG, BGBl. I Nr. 6/2026 lautet: … In § 30k Abs. 2 wird die Wortfolge … den Jahresabschluss und den Lagebericht sowie gegebenenfalls den gesonderten nichtfinanziellen Bericht, den Corporate Governance-Bericht und den Bericht über Zahlungen an staatliche Stellen … durch die Wortfolge … die in Abs. 1 Z 1 und 3 bis 5 genannten Unterlagen … ersetzt. … .“
  * § 30k Abs 2 Satz 3: „Diese Anordnung konnte nicht eingearbeitet werden.)“
* **§ 30l GmbHG:**
  * § 30l Abs 1: „Der Aufsichtsrat ist befugt, die Gesellschaft bei der Vornahme von Rechtsgeschäften mit den Geschäftsführern zu vertreten und gegen diese durch Gesellschafterbeschluß beschlossenen Rechtsstreitigkeiten zu führen.“
  * § 30l Abs 2: „Der Aufsichtsrat hat gegen die Geschäftsführer die von den Gesellschaftern beschlossenen Rechtsstreitigkeiten zu führen, wenn die Gesellschafter nicht besondere Vertreter gewählt haben.“
  * § 30l Abs 3: „Der Aufsichtsrat kann, wenn die Verantwortlichkeit eines seiner Mitglieder in Frage kommt, ohne Gesellschafterbeschluß und selbst gegen den Beschluß der Gesellschafter die Geschäftsführer klagen.“
  * § 30l Abs 4: „Weitere Obliegenheiten können dem Aufsichtsrat durch den Gesellschaftsvertrag oder durch Gesellschafterbeschluß übertragen werden.“

* **§ 31 GmbHG:**
  * § 31 Abs 1 Satz 1: „Den Aufsichtsratsmitgliedern kann für ihre Tätigkeit eine mit ihren Aufgaben und mit der Lage der Gesellschaft in Einklang stehende Vergütung gewährt werden.“
  * § 31 Abs 1 Satz 2: „Ist die Vergütung im Gesellschaftsvertrag festgesetzt, so kann eine Änderung, durch die die Vergütung herabgesetzt wird, durch Gesellschafterbeschluß mit einfacher Stimmenmehrheit beschlossen werden.“
  * § 31 Abs 2 Satz 1: „Den Mitgliedern des ersten Aufsichtsrats kann nur durch Gesellschafterbeschluß eine Vergütung für ihre Tätigkeit bewilligt werden.“
  * § 31 Abs 2 Satz 2: „Der Beschluß kann erst gefaßt werden, sobald über die Entlastung des ersten Aufsichtsrats ein Gesellschafterbeschluß gefaßt wird.“
* **§ 32 GmbHG:**
  * § 32: „Über die gemäß § 25 Abs. 4 zwischen der Gesellschaft und Geschäftsführern geschlossenen Geschäfte hat der Aufsichtsrat jeweils der nächsten Generalversammlung zu berichten.“
* **§ 33 GmbHG:**
  * § 33 Abs 1: „Die in den § 25 und 27 hinsichtlich der Geschäftsführer getroffenen Anordnungen finden auch auf den Aufsichtsrat Anwendung.“
  * § 33 Abs 2: „Sind die Mitglieder des Aufsichtsrates zugleich mit Geschäftsführern zum Ersatze eines Schadens verpflichtet, so haften sie mit diesen zur ungeteilten Hand.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 30k (0 Treffer), § 30l (1 Treffer), § 31 (0 Treffer), § 32 (5 Treffer), § 33 (13 Treffer). Bei § 33 sind nur die ersten zehn Treffer gelesen, sonst alle. Nicht abgefragt: VwGH und VfGH. Rechtssätze zum Vorstand einer Aktiengesellschaft wendet das Modul auf den Aufsichtsrat nur als Analogie an. Rechtssätze im Wortlaut:
* § 30l, OGH **RS0059926** (`ECLI:AT:OGH0002:1986:RS0059926`, 6Ob541/86; 1986-03-20): »Die Bestellung eines Prozessvertreters für die Gesellschaft in einem Rechtsstreit, in dem die Vertretung durch die Geschäftsführer wegen Interessenwiderstreites ausgeschlossen ist, ist durch § 30l GmbHG vorgezeichnet. Diese Regelung ist auf den rechtsähnlichen Fall, dass eine aktive Prozessvertretung der Gesellschaft durch ihre zwei gesamtvertretungsbefugten, aber uneinigen Geschäftsführer ausgeschlossen wird, analog anwendbar.« Einordnung: Analoge Anwendung des § 30l auf uneinige Gesamtvertreter (siehe Spannungen); modelliert in `prozessvertretung30l`, Satz `prozessvertretung30l_wortlaut_und_rechtsprechung`.
* § 32, OGH **RS0059937** (`ECLI:AT:OGH0002:1980:RS0059937`, 6Ob529/80; 1980-02-20): »Stellen die Geltendmachung des Anfechtungsanspruches und dessen Sicherung Verfahrenshandlungen zur Verfolgung des Anspruches gegen den Geschäftsführer dar, so ist dieser wegen offenkundiger Interessenkollision von der Vertretung der Gesellschaft vom Verfahren über den Antrag auf Erlassung einer einstweiligen Verfügung ausgeschlossen.« Einordnung: Der betroffene Geschäftsführer ist von der Vertretung ausgeschlossen (zu § 30l Abs 1, siehe Spannungen); modelliert in `vertretungDurchBetroffenenGeschaeftsfuehrer30l`.
* § 32, OGH **RS0059857** (`ECLI:AT:OGH0002:1956:RS0059857`, 7Ob535/55; 1956-05-16): »Die Überwälzung der Geschäftsführerentlohnung bloß auf eine Gruppe von Gesellschaftern stellt sich als eine Verletzung des Grundsatzes der gleichmäßigen Behandlung der Gesellschafter dar. Wird gesetzwidrig eine Entlohnung zuerkannt, so schmälert diese den Reingewinn aller Gesellschafter. Wird sie gesetzwidrig oder statutenwidrig einem einzelnen Gesellschafter oder einer Gruppe von Gesellschaftern angelastet, dann verbleibt diesen der Anspruch auf den Reingewinn, der ihrem Anteil entspricht, weil sich der einzelne Gesellschafter eine rechtswidrige Belastung nicht gefallen lassen muß.« Einordnung: Betrifft die Gleichbehandlung der Gesellschafter bei der Entlohnung der Geschäftsführer, nicht den Bericht des Aufsichtsrats; nicht modelliert.
* § 32, OGH **RS0059931** (`ECLI:AT:OGH0002:1954:RS0059931`, 3Ob159/54; 1954-03-17): »Sowohl der Aufsichtsrat als auch die Gesellschafter können durch einen besonderen Vertreter einen Rechtsstreit gegen den Geschäftsführer einleiten.« Einordnung: Bestätigt, dass die Gesellschafter besondere Vertreter wählen können (§ 30l Abs 2, Quelle); ob daneben der Aufsichtsrat nach Abs 1 befugt bleibt, lässt `befugnis30l` offen. Dass auch der Aufsichtsrat einen besonderen Vertreter bestellen kann, ist nicht modelliert.
* § 32, OGH **RS0059863** (`ECLI:AT:OGH0002:1938:RS0059863`, 3Ob459/38 (3Ob460/38); 1938-09-27): »Die Bestimmungen der §§ 32 und 33 sind nur dann anzuwenden, wenn nach dem § 29 ein Aufsichtsrat bestellt werden muß. In allen anderen Fällen richtet sich der Umfang des Wirkungskreises des Aufsichtsorganes nach dem zwischen der Gesellschaft und den zur Aufsicht bestellten Personen getroffenen Übereinkommen (entgegengesetzt ACI 3036 und 3108).« Einordnung: Entscheidung von 1938 zu einer früheren Fassung; schränkt §§ 32 und 33 auf den obligatorischen Aufsichtsrat ein und steht gegen RS0116170 (siehe Spannungen); modelliert in `anwendbarNach3233` (Sicht `Sicht3233.rechtsprechung1938`), Satz `anwendbar3233_sichten`.
* § 32, OGH **RS0059769** (`ECLI:AT:OGH0002:1932:RS0059769`, 2Ob1237/31; 1932-02-18): »1.) Das Recht zur Einberufung der Generalversammlung einer Gesellschaft mit beschränkter Haftung kann den Geschäftsführern durch den Gesellschaftsvertrag nicht entzogen werden (§ 25 GmbHG). 2.) Die Beschlußfassung der Generalversammlung kann durch den Gesellschaftsvertrag dahin eingeschränkt werden, daß gewisse Beschlüsse an die vorher erteilte Zustimmung des Aufsichtsrates gebunden sind.« Einordnung: Entscheidung von 1932 zu einer früheren Fassung. Punkt 2 bestätigt, dass der Gesellschaftsvertrag dem Aufsichtsrat weitere Obliegenheiten übertragen kann (§ 30l Abs 4, Quelle für `weitereObliegenheit30l`); Punkt 1 betrifft die Geschäftsführer und ist nicht modelliert.
* § 33, OGH **RS0049458** (`ECLI:AT:OGH0002:1973:RS0049458`, 1Ob179/73; 1Ob144/01k; 6Ob58/20b; 9ObA88/24t; 6Ob58/25k; 2026-02-24): »Auch gewagte Geschäfte, die der Vorstand vorgenommen hat, sind diesem nicht immer als Verschulden anzulasten. Eine Sorgfaltsverletzung liegt daher nicht vor, wenn im Zeitpunkt der Vornahme des Geschäfts die Möglichkeit oder die naheliegende Wahrscheinlichkeit bestand, daß sich das Geschäft für die Gesellschaft als günstig erweisen werde.« Einordnung: Zum Vorstand (für den Aufsichtsrat Analogie); ein Maßstab für die Wertung `nachAbs1` in `sorgfaltsgemaess33`, nicht gesondert modelliert.
* § 33, OGH **RS0049459** (`ECLI:AT:OGH0002:1973:RS0049459`, 1Ob179/73; 1Ob144/01k; 8Ob262/02s; 3Ob287/02f; 6Ob160/15w; 6Ob69/20w; 6Ob58/20b; 6Ob218/20g; 8ObA109/20t; 9ObA88/24t; 17Ob8/25p; 6Ob58/25k; 6Ob233/24v; 2026-02-24): »Das Vorstandsmitglied ist auch bei nur leichtem Verschulden zum Ersatz des von ihm herbeigeführten Schadens verpflichtet, seine Haftung ist aber keine Erfolgshaftung.« Einordnung: Zum Vorstand; das Verschulden steckt in den Wertungen zu Verletzung und Schaden (`ersatzpflicht33`), der Grad des Verschuldens ist nicht modelliert.
* § 33, OGH **RS0049482** (`ECLI:AT:OGH0002:1973:RS0049482`, 1Ob179/73; 1Ob144/01k; 8Ob262/02s; 7Ob58/08t; 6Ob160/15w; 6Ob198/15h; 6Ob58/20b; 6Ob47/24s; 2025-03-26): »Wenn widerstreitende Interessen abzuwägen sind, hat dies das Vorstandsmitglied mit pflichtgemäßem Ermessen in eigener Verantwortung vorzunehmen. Hält es sich im Rahmen dieses Ermessens, missbraucht es also das Ermessen nicht durch einseitige Bevorzugung einer der zu berücksichtigenden Interesse, so ist die gebotene Sorgfaltspflicht gewahrt.« Einordnung: Zum Vorstand; Ermessen bei widerstreitenden Interessen, für den Aufsichtsrat in RS0116166 enger gefasst (siehe Spannungen); Maßstab der Wertung `sorgfaltsgemaess`.
* § 33, OGH **RS0116171** (`ECLI:AT:OGH0002:2002:RS0116171`, 1Ob144/01k; 8Ob262/02s; 9Ob58/11m; 6Ob142/23k; 2024-08-27): »Nach seinem Umfang ist das Aufgabengebiet sowie die zu erwartende Tätigkeit des Aufsichtsrats an sich geringer als jenes der Geschäftsführer und beschränkt sich im Wesentlichen auf die vergangenheitsbezogene und vorausschauende Überwachung der Geschäftsführung, die Wahrnehmung der Pflichten in der Krise des Unternehmens, die Veranlassung der Geschäftsführer, bei Zutreffen der Voraussetzungen die Eröffnung eines Insolvenzverfahrens zu beantragen, sowie die Prüfung des Jahresabschlusses.« Einordnung: Beschreibt das Aufgabengebiet als Maßstab der sinngemäßen Anwendung des § 25 (Quelle für die Aufgabenbezogenheit in `sorgfaltsgemaess33`); die Pflichten in der Krise sind nicht modelliert.
* § 33, OGH **RS0049302** (`ECLI:AT:OGH0002:1977:RS0049302`, 5Ob306/76; 1Ob144/01k; 8Ob262/02s; 9Ob58/11m; 6Ob142/23k; 2024-08-27): »Hauptaufgabe der Aufsichtsratsmitglieder ist es, die Geschäftsführung des Vorstandes auf ihre Rechtmäßigkeit, Zweckmäßigkeit und Wirtschaftlichkeit zu überwachen.« Einordnung: Bestätigt die Überwachung als Hauptaufgabe (§ 30j Abs 1, siehe `GmbHG.Aufsichtsrat30h`); Quelle.
* § 33, OGH **RS0116173** (`ECLI:AT:OGH0002:2002:RS0116173`, 1Ob144/01k; 6Ob58/20b; 2020-09-15): »Sorgfaltsanforderungen dürfen nicht überspannt werden, sondern es muss berücksichtigt werden, dass zwischen Aufsichtsratsmitgliedern und den "stärker geforderten" Mitgliedern der Geschäftsführung bei deren "größeren Nähe zu den gesellschaftlichen Handlungen graduelle Unterschiede im Wissensbereichund Erfahrungsbereich" bestehen. Man muss anerkennen, dass Vorbildung, Kenntnisse und Erfahrungen in der Sorgfaltsfrage verschieden sein können. Es muss jedoch bei jedem Aufsichtsratsmitglied eine das Durchschnittsniveau übersteigende, besondere "intelligenzmäßige Kapazität" vorausgesetzt werden, soll das gesetzliche Ziel einer effektiven Kontrolle nicht völlig verfehlt werden. Dafür haben Aufsichtsratsmitglieder ebenso einzustehen wie für den beim Einsatz ihrer Kenntnisse, Erfahrungen und Fähigkeiten notwendigen Fleiß.« Einordnung: Maßstab der Sorgfalt des Aufsichtsratsmitglieds; steckt in der Wertung `nachAbs1` (`sorgfaltsgemaess33`), nicht gesondert modelliert.
* § 33, OGH **RS0059474** (`ECLI:AT:OGH0002:1990:RS0059474`, 8Ob624/88; 6Ob323/97m; 1Ob144/01k; 6Ob171/15p; 6Ob198/15h; 2016-08-30): »Haben alle Gesellschafter einer schadensbegründenden Handlung gegen die Gesellschaft zugestimmt, so entfällt die Haftung der geschäftsführenden Gesellschafter.« Einordnung: Betrifft die Haftung geschäftsführender Gesellschafter (§ 25); nicht modelliert hier, gehört in das Modul zu § 25 (`GmbHG.Haftung25`).
* § 33, OGH **RS0116166** (`ECLI:AT:OGH0002:2002:RS0116166`, 1Ob144/01k; 7Ob58/08t; 2008-06-11): »Verletzungen der dem Aufsichtsratsmitglied nach sorgfältiger Abwägung vorzunehmenden Interessenwahrungspflicht können nur bei eklatanter Überschreitung des Ermessensspielraums haftbar machen.« Einordnung: Schränkt die Haftung bei der Interessenwahrung ein (siehe Spannungen); modelliert in `haftbareVerletzung33`, Satz `verletzung33_wortlaut_und_rechtsprechung`.
* § 33, OGH **RS0116168** (`ECLI:AT:OGH0002:2002:RS0116168`, 1Ob144/01k; 2002-02-26): »Jedes Aufsichtsratsmitglied muss über das Wissen und die Erfahrung verfügen, die zur kompetenten Bewältigung der dem Aufsichtsrat übertragenen Aufgaben erforderlich ist.« Einordnung: Maßstab der Sorgfalt (wie RS0116173); in der Wertung `nachAbs1`, nicht gesondert modelliert.
* § 33, OGH **RS0116172** (`ECLI:AT:OGH0002:2002:RS0116172`, 1Ob144/01k; 2002-02-26): »Die Geschäftsführung bleibt stets den Geschäftsführern vorbehalten, und es kommt dem Aufsichtsrat im Regelfallihnen gegenüber auch kein Weisungsrecht zu. Bei der Übertragung der Sorgfaltspflichten der Geschäftsführer auf die Mitglieder des Aufsichtsrats ist daher auf deren Aufgabenstellung Bedacht zu nehmen.« Einordnung: Der erste Satz schränkt § 30l Abs 4 ein (siehe Spannungen; `weitereObliegenheit30l`), der zweite ist Maßstab für § 33 Abs 1 (`sorgfaltsgemaess33`). Zum Weisungsrecht siehe `GmbHG.Aufsichtsrat30h`.

## Spannungen

### Prozessvertretung auch bei uneinigen Gesamtvertretern
**Art:** Analogie

**Wortlaut:** § 30l Abs 1 GmbHG: „Der Aufsichtsrat ist befugt, die Gesellschaft bei der Vornahme von Rechtsgeschäften mit den Geschäftsführern zu vertreten und gegen diese durch Gesellschafterbeschluß beschlossenen Rechtsstreitigkeiten zu führen.“ (`NOR12023029`)

**Rechtsprechung:** OGH RS0059926, Entscheidung von 1986: »Diese Regelung ist auf den rechtsähnlichen Fall, dass eine aktive Prozessvertretung der Gesellschaft durch ihre zwei gesamtvertretungsbefugten, aber uneinigen Geschäftsführer ausgeschlossen wird, analog anwendbar.«

**Modell:** `prozessvertretung30l` gibt für uneinige Gesamtvertreter nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht`; `prozessvertretung30l_wortlaut_und_rechtsprechung`.

### Betroffener Geschäftsführer von der Vertretung ausgeschlossen
**Art:** Ergänzung

**Wortlaut:** § 30l Abs 1 GmbHG: „Der Aufsichtsrat ist befugt, die Gesellschaft bei der Vornahme von Rechtsgeschäften mit den Geschäftsführern zu vertreten und gegen diese durch Gesellschafterbeschluß beschlossenen Rechtsstreitigkeiten zu führen.“ (`NOR12023029`)

**Rechtsprechung:** OGH RS0059937, Entscheidung von 1980: »Stellen die Geltendmachung des Anfechtungsanspruches und dessen Sicherung Verfahrenshandlungen zur Verfolgung des Anspruches gegen den Geschäftsführer dar, so ist dieser wegen offenkundiger Interessenkollision von der Vertretung der Gesellschaft vom Verfahren über den Antrag auf Erlassung einer einstweiligen Verfügung ausgeschlossen.«

**Modell:** Der Wortlaut gibt dem Aufsichtsrat eine Befugnis und sagt über den Geschäftsführer nichts (`vertretungDurchBetroffenenGeschaeftsfuehrer30l` ohne Rechtsprechung ‚nicht geregelt‘); nach dem Rechtssatz `ausgeschlossen`; `prozessvertretung30l_wortlaut_und_rechtsprechung`.

### §§ 32 und 33 beim fakultativen Aufsichtsrat
**Art:** Gerichte

**Wortlaut:** § 33 Abs 1 GmbHG: „Die in den § 25 und 27 hinsichtlich der Geschäftsführer getroffenen Anordnungen finden auch auf den Aufsichtsrat Anwendung.“ (`NOR12023032`)

**Rechtsprechung:** OGH RS0059863, Entscheidung von 1938: »Die Bestimmungen der §§ 32 und 33 sind nur dann anzuwenden, wenn nach dem § 29 ein Aufsichtsrat bestellt werden muß.« Dagegen OGH RS0116170, Entscheidung von 2002: »Der fakultative und der obligatorische Aufsichtsrat ist von Gesetz wegen insoweit gleichgestellt, als die einmal bestellten Mitglieder eines fakultativen Aufsichtsrats im gleichen Umfang Pflichten und Rechte haben und von der Haftung betroffen sind wie die Mitglieder eines obligatorisch zu bestellenden Aufsichtsrats.«

**Modell:** `anwendbarNach3233` rechnet drei Sichten (Wortlaut und 2002 `besteht`, 1938 `ausgeschlossen` beim fakultativen Aufsichtsrat), `anwendbar3233` gibt bei Abweichung `offen` und entscheidet nicht, welche Entscheidung gilt; `anwendbar3233_sichten`. Die beiden Rechtssätze stehen in Spannung; RS0116170 ist unter § 30i eingeordnet und nennt RS0059863 nicht.

### Geschäftsführung kann dem Aufsichtsrat nicht übertragen werden
**Art:** Einschränkung

**Wortlaut:** § 30l Abs 4 GmbHG: „Weitere Obliegenheiten können dem Aufsichtsrat durch den Gesellschaftsvertrag oder durch Gesellschafterbeschluß übertragen werden.“ (`NOR12023029`)

**Rechtsprechung:** OGH RS0116172, Entscheidung von 2002: »Die Geschäftsführung bleibt stets den Geschäftsführern vorbehalten, und es kommt dem Aufsichtsrat im Regelfallihnen gegenüber auch kein Weisungsrecht zu.«

**Modell:** `weitereObliegenheit30l` gibt nach dem Wortlaut für jede Obliegenheit `besteht`, nach der Rechtsprechung für Geschäftsführung (Wertung) `ausgeschlossen`; `obliegenheit30l_wortlaut_und_rechtsprechung`.

### Haftung für die Interessenwahrung nur bei eklatanter Überschreitung
**Art:** Einschränkung

**Wortlaut:** § 33 Abs 1 GmbHG: „Die in den § 25 und 27 hinsichtlich der Geschäftsführer getroffenen Anordnungen finden auch auf den Aufsichtsrat Anwendung.“ (`NOR12023032`)

**Rechtsprechung:** OGH RS0116166, Entscheidungen von 2002 bis 2008: »Verletzungen der dem Aufsichtsratsmitglied nach sorgfältiger Abwägung vorzunehmenden Interessenwahrungspflicht können nur bei eklatanter Überschreitung des Ermessensspielraums haftbar machen.«

**Modell:** `haftbareVerletzung33` gibt nach dem Wortlaut jede Verletzung als haftbar, nach der Rechtsprechung bei der Interessenwahrung nur zusammen mit der Wertung der eklatanten Überschreitung; `verletzung33_wortlaut_und_rechtsprechung`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Fassung des § 30k Abs 2:** Laut RIS-Vermerk ordnet Art. 4 Z 6 NaBeG (BGBl. I Nr. 6/2026) an, die Aufzählung der Berichte durch ‚die in Abs. 1 Z 1 und 3 bis 5 genannten Unterlagen‘ zu ersetzen; die Anordnung ‚konnte nicht eingearbeitet werden‘. Die zu ersetzende Wortfolge lautet in der Anordnung ‚Jahresabschluss‘, im Text ‚Jahresabschluß‘; ob die Ersetzung trotzdem gilt, sagt der Text nicht. `berichtVollstaendig30k` rechnet beide Fassungen und gibt bei Abweichung `offen` (`bericht30k_fassungen`, `bericht30k_konzern`).
* **‚gegebenenfalls‘ (§ 30k Abs 1 Z 2 bis 6):** Ob nur vorliegende oder auch aufzustellende Unterlagen gemeint sind; `zuPruefen30k` rechnet mit den vorliegenden, `zuPruefenNachUGB30k` nimmt für Z 3 und 4 die Aufstellungspflicht nach den UGB-Modulen hinzu (`pruefen30k_nach_ugb`).
* **Besondere Vertreter und Abs 1 (§ 30l):** Ob der Aufsichtsrat nach Abs 1 befugt bleibt, wenn die Gesellschafter für den beschlossenen Rechtsstreit besondere Vertreter gewählt haben, sagt der Text nicht (`befugnis30l`: `offen`, außer Abs 3 trägt die Befugnis).
* **‚in Einklang‘ (§ 31 Abs 1 Satz 1):** Für eine Vergütung, die nicht im Einklang steht, nennt der Satz keine Folge (`verguetung31`: ‚nicht geregelt‘).
* **Erhöhung der Vergütung (§ 31 Abs 1 Satz 2):** Der Satz regelt nur die Herabsetzung; für die Erhöhung einer im Vertrag festgesetzten Vergütung gilt die Änderung des Gesellschaftsvertrags (`herabsetzung31`: ‚nicht geregelt‘).
* **Beschluss am Tag der Entlastung (§ 31 Abs 2 Satz 2):** ‚sobald‘ lässt den Beschluss am selben Tag nach der Entlastung zu; die Reihenfolge ist eine Wertung (`zeitpunktErlaubt31`).
* **‚nächste Generalversammlung‘ (§ 32):** Ob eine Versammlung am Tag des Geschäfts schon ‚die nächste‘ ist, sagt der Text nicht (`berichtRechtzeitig32`, `bericht32_naechste`).
* **§ 27 und § 25 Abs 4 ‚sinngemäß‘ (§ 33 Abs 1):** Wer Stellvertreter eines Aufsichtsratsmitglieds im Sinn des § 27 ist und ob § 25 Abs 4 (Geschäfte ohne Zustimmung des Aufsichtsrats) auf Aufsichtsratsmitglieder passt, die für eigene Verträge schon § 30j Abs 5 Z 10 unterliegen, sagt der Text nicht (Wertungen in `anwendbar33` und `haftungAusGeschaeft33`).

## Befunde

Das Modul `Aufsichtsrat30k` bildet §§ 30k bis 33 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Prüfung (`pruefen30k_beispiele`, `jahresabschluss_immer30k`, `pruefen30k_nach_ugb`):** Der Jahresabschluss mit Anhang ist für jede Lage zu prüfen; entfällt der Lagebericht nach § 222 Abs 1 UGB, fällt er aus der Liste. Eine inländische GmbH mit Recht nach § 244 Abs 2 UGB hat die Konzernunterlagen zu prüfen, auch wenn sie nicht vorliegen.
* **Bericht (`bericht30k_fassungen`, `bericht30k_konzern`):** Für eine Gesellschaft ohne Konzern- und Sonderberichte verlangen beide Fassungen des Abs 2 dasselbe. Mit Konzernunterlagen verlangt nur die Fassung nach dem NaBeG ihre prüfende Stelle, mit einem nichtfinanziellen Bericht nur der geltende Text; dann `offen`.
* **Vertretung (`befugnis30l_beispiele`, `pflicht30l_beispiele`, `pflicht_gibt_befugnis30l`, `prozessvertretung30l_wortlaut_und_rechtsprechung`, `obliegenheit30l_wortlaut_und_rechtsprechung`):** Wo der Aufsichtsrat den Rechtsstreit nach Abs 2 führen muss, ist er nach Abs 1 auch befugt, für jede Wertung; gegen einen Beschluss der Gesellschafter nur nach Abs 3.
* **Vergütung (`zeitpunkt31_grenzen`, `verguetung31_beispiele`, `herabsetzung31_grenze`, `herabsetzung31_leichter_als_vertragsaenderung`):** Dem ersten Aufsichtsrat nur durch Beschluss nach der Entlastung (am Vortag `ausgeschlossen`, am Folgetag nach der Wertung des Einklangs). Die Herabsetzung braucht nur die einfache Mehrheit (6 zu 5 ja, 5 zu 5 nein); 6 zu 4 reicht dafür, nicht für drei Viertel nach § 50 Abs 1, und jede Dreiviertelmehrheit reicht auch für die Herabsetzung.
* **Anwendbarkeit und Bericht nach § 32 (`anwendbar3233_sichten`, `berichtspflicht32_beispiele`, `bericht32_naechste`):** Beim fakultativen Aufsichtsrat bleibt die Anwendbarkeit offen; der Bericht in der ersten Versammlung nach dem Geschäft ist rechtzeitig, in einer späteren nicht.
* **Sorgfalt (`sorgfalt33_wie_sorgfalt25`, `sorgfalt33_abgleich_organe`, `sorgfalt33_ohne_wohl_wie_organe`, `sorgfalt33_hafen`):** Für alle Eingaben derselbe Maßstab wie `Haftung25.sorgfaltsgemaess25`. Abgleich mit `GmbHG.Organe`: Mit denselben drei Tatsachen stimmen `sorgfaltsgemaess33` und `Organe.sorgfalt` für alle Eingaben überein. Darf das Mitglied nicht annehmen, zum Wohle der Gesellschaft zu handeln, gibt keines den Hafen; `Organe.sorgfalt` kannte dieses Merkmal bis zum Review von Paket 2 nicht. Der sichere Hafen macht ein Ergebnis nie schlechter.
* **Haftung (`verletzung33_wortlaut_und_rechtsprechung`, `ersatz33_beispiele`, `geschaeft33_beispiele`, `ungeteilteHand33_beispiele`, `restschuld33_beispiele`, `zahler_gleich33`):** Ersatzpflicht nur mit Anwendbarkeit, haftbarer Verletzung und Schaden; zur ungeteilten Hand ist es für den Rest gleich, wer zahlt.
* **Verjährung (`verjaehrung33_werktag`, `verjaehrung33_freie_tage`, `verjaehrung33_karfreitag`):** Beginn 10. 3. 2021: Klage am 10. 3. 2026 rechtzeitig, am 11. 3. nicht, wenn eine Vorsatzstraftat nach § 1489 Satz 2 ABGB ausscheidet, sonst `offen`. Ende am Christtag 2026 rückt auf Montag, 28. 12.; ein Ende am Samstag, 28. 11. 2026 auf Montag, 30. 11.; ein Ende am Karfreitag 2023 ist bis Dienstag nach Ostern offen.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung.
* Die fünf Jahre der Verjährung (§ 25 Abs 6 über § 33 Abs 1) laufen ab einem eingegebenen Beginn (`Datum.plusJahre`; der 29. Februar wird zum 28. Februar); das Ende rechnet `Haftung25.verjaehrungsende25` (Sonntag und Feiertag verschieben, der Samstag ist zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb `offen`). Für Jahre außerhalb 2026 und 2027 rechnet `argKalender` (Karfreitag offen).
* Die einfache Stimmenmehrheit des § 31 Abs 1 Satz 2 ist die Mehrheit der abgegebenen Stimmen (`Gesellschafter.Mehrheit.einfach`).
* Die Tage der Generalversammlungen sind Eingaben; der Bericht wird an einem dieser Tage erstattet.
* Ob ein Merkmal vorliegt (Einklang, Verantwortlichkeit eines Mitglieds, Geschäftsführung, sachfremde Interessen, angemessene Information, Wohl der Gesellschaft, Sorgfalt nach Abs 1, eklatante Überschreitung, Schaden, derselbe Schaden, Stellvertreter nach § 27, sinngemäße Anwendung des § 25 Abs 4), ist je Merkmal eine Wertung ohne Voreinstellung.
* Beträge stehen in Cent.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `tag30k`, `kleineLage30k`, `konzernLage30k` und `berichtJaLa30k`, Verzeichnis `~/scratch/mut/gmbhg/Aufsichtsrat30k`): 145 Mutanten, 123 gültig, 112 getötet, 11 überlebt, 22 ungültig (Fehler in einer Definition).

* **Danach getötet (2):** Die vertauschten Angaben zum Corporate Governance- und Zahlungsbericht in `zuPruefen30k` tötet der ergänzte Satz `pruefen30k_cg_und_zahlung`, `Datum.le` statt `Datum.lt` in `klageRechtzeitig33` die ergänzte Zeile von `verjaehrung33_werktag` (Klage am Tag des Beginns); beide als Handmutanten an der ergänzten Datei geprüft.
* **Überlebende, gleichwertig (9):** Vertauschte Argumente von `Wertung.oder` in `zuPruefenNachUGB30k` (zweimal) und von `Wertung.und` in `sorgfaltsgemaess33`, `haftbareVerletzung33`, `ersatzpflicht33` und `ungeteilteHand33` (kommutativ, `Grundlagen.Wertung`); vertauschte Argumente von `beide33` in `anwendbar33` (Satz `beide33_symmetrisch`); in `anwendbar3233` ein anderer Bezugspunkt des Vergleichs und der Vergleich mit dem Wortlaut statt mit 2002 (gleichwertig, weil alle drei gleich sein müssen und Wortlaut und 2002 für jede Art gleich rechnen, Satz `wortlaut_wie_2002_3233`).
* **Sätze ohne brechenden Mutanten (4 von 35, Werkzeuglauf im Review):** `jahresabschluss_immer30k` und `zahler_gleich33` sind Allsätze; die Mutanten der Definitionen töten die Beispielsätze. `wortlaut_wie_2002_3233` und `beide33_symmetrisch` sind die Gleichwertigkeitsbeweise für die überlebenden Vertauschungen in `anwendbarNach3233` und `anwendbar33` (oben); kein Mutant kann sie brechen, ohne gleichwertig zu sein.
* **Definition ohne Killer:** `anwendbar33`; ihr einziger gültiger Mutant ist die gleichwertige Vertauschung oben.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `anwendbarNach3233` und `verjaehrungsende33`; Handmutanten (Sicht 1938 gibt `besteht`; im ersten Stand `Regel.abgb903` statt `Regel.zivilrecht`, nach der Umstellung auf `Haftung25.verjaehrungsende25` im Nachlauf geprüft) töten `anwendbar3233_sichten` und `anwendbar33_beispiele` bzw. `verjaehrung33_freie_tage` und `verjaehrung33_karfreitag`.
* **Nachlauf nach der Zusammenführung (19. Dezember 2026, `-j 2`, `--def verjaehrungsende33 --def sorgfaltsgemaess33 --def klageRechtzeitig33`, Verzeichnis `~/scratch/mut/gmbhg/p2final`):** 12 Mutanten, 8 gültig, 7 getötet, 1 überlebt (die gleichwertige Vertauschung in `sorgfaltsgemaess33`), 4 ungültig. `verjaehrungsende33` hat keinen gültigen Werkzeug-Mutanten; fünf Handmutanten (fester Rahmen `abgb903`, `art5` oder `keine`, Beginn ein Jahr später, fester Kalender `kalender2026`), alle getötet durch `verjaehrung33_freie_tage` und `verjaehrung33_karfreitag` (`decide`).
* **Nachlauf nach dem Review (19. Dezember 2026, `-j 2`, `--def klageRechtzeitig33`, Verzeichnis `~/scratch/mut/gmbhg/p2review`):** `klageRechtzeitig33` reicht jetzt an `Haftung25.klageRechtzeitig25` weiter; 1 Mutant, getötet. Der Zählteil `.length = 9` in `pruefen30k_beispiele` ist entfernt (Review, Befund 10).

## Nicht modelliert

Nicht abgebildet sind die Rechnung des § 25 selbst (Sorgfaltsmaßstab, Ersatzpflicht, Beginn der Verjährung, Verzicht und Vergleich; sie steht im Modul zu §§ 25 bis 28a; die Frist des § 33 rechnet mit `Haftung25.verjaehrungsende25`), der Ausgleich unter den Gesamtschuldnern, die Pflichten in der Krise (RS0116171), die Haftungsbefreiung durch Zustimmung aller Gesellschafter (RS0059474), die Gleichbehandlung bei der Entlohnung der Geschäftsführer (RS0059857), das Einberufungsrecht der Geschäftsführer (RS0059769 Punkt 1), die Bestellung eines besonderen Vertreters durch den Aufsichtsrat (RS0059931), Inhalt und Maßstab der Prüfung nach § 30k Abs 1 sowie die Pflicht zum Ertragsteuerinformationsbericht (§ 4 CBCR-VG) und zur Stellungnahme der Belegschaftsvertretung (§ 108 Abs 5 ArbVG), die das Projekt nicht modelliert; beide stehen als vorliegend oder nicht in `Lage30k`.

Alle Stellen der §§ 30k bis 33 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30k, 30l, 31, 32, 33 GmbHG, OGH RS0059926, RS0059937, RS0059863, RS0116170, RS0116172, RS0116166 | `bericht30k_fassungen`, `pruefen30k_nach_ugb`, `pflicht_gibt_befugnis30l`, `herabsetzung31_leichter_als_vertragsaenderung`, `anwendbar3233_sichten`, `bericht32_naechste`, `sorgfalt33_ohne_wohl_wie_organe`, `verjaehrung33_freie_tage`, `zahler_gleich33`

namespace AustrianLawLean.GmbHG.Aufsichtsrat30k

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026 argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)

/-! ## Prüfung und Bericht des Aufsichtsrats (§ 30k) -/

/-- Welche der Unterlagen vorliegen oder aufzustellen sind (‚gegebenenfalls‘ in § 30k Abs 1 Z 2 bis 6 heißt: wenn es sie gibt). Für Z 1 die Angaben, die `UGB.JahresabschlussGliederung.aufzustellendeUnterlagen` (§ 222 Abs 1 UGB) braucht. -/
structure Lage30k where
  lageberichtEntfaellt : Bool
  corporateGovernanceBerichtPflicht : Bool
  zahlungsberichtPflicht : Bool
  gewinnverwendungsvorschlag : Bool
  konzernunterlagen : Bool
  konsolidierterZahlungsbericht : Bool
  ertragsteuerinformationsbericht : Bool
  stellungnahmeDerBelegschaftsvertretung : Bool
  /-- Ein gesonderter nichtfinanzieller Bericht liegt vor (nur für Abs 2 in der geltenden Fassung). -/
  nichtfinanziellerBericht : Bool
  deriving DecidableEq, Repr

/-- Eine Unterlage, die der Aufsichtsrat zu prüfen hat (§ 30k Abs 1). -/
inductive Unterlage30k where
  /-- Z 1: eine der in § 222 Abs 1 UGB genannten Unterlagen. -/
  | nachParagraph222 (u : UGB.JahresabschlussGliederung.Unterlage)
  /-- Z 2: der Vorschlag für die Gewinnverwendung. -/
  | gewinnverwendung
  /-- Z 3: die in § 244 Abs 1 UGB genannten Unterlagen (Konzernabschluss und Konzernlagebericht). -/
  | konzernunterlagen
  /-- Z 4: der konsolidierte Bericht über Zahlungen an staatliche Stellen (§ 267c UGB). -/
  | konsolidierterZahlungsbericht
  /-- Z 5: der Ertragsteuerinformationsbericht (§ 4 CBCR-VG). -/
  | ertragsteuerinformationsbericht
  /-- Z 6: die Stellungnahme der Belegschaftsvertretung (§ 108 Abs 5 ArbVG). -/
  | stellungnahmeDerBelegschaftsvertretung
  deriving DecidableEq, Repr

/-- **§ 30k Abs 1:** Die Unterlagen, die der Aufsichtsrat ‚zu prüfen und der Generalversammlung darüber zu berichten‘ hat: Z 1 über § 222 Abs 1 UGB (Jahresabschluss mit Anhang, Lagebericht außer er entfällt, gegebenenfalls Corporate Governance-Bericht und Bericht über Zahlungen an staatliche Stellen; `UGB.JahresabschlussGliederung.aufzustellendeUnterlagen`), Z 2 bis 6, wenn es sie gibt.
    * @key p30k/abs1/satz1
    * @key p30k/abs1/z1
    * @key p30k/abs1/z2
    * @key p30k/abs1/z3
    * @key p30k/abs1/z4
    * @key p30k/abs1/z5
    * @key p30k/abs1/z6 -/
def zuPruefen30k (l : Lage30k) : List Unterlage30k :=
  (UGB.JahresabschlussGliederung.aufzustellendeUnterlagen l.lageberichtEntfaellt l.corporateGovernanceBerichtPflicht l.zahlungsberichtPflicht).map .nachParagraph222 ++
  (if l.gewinnverwendungsvorschlag then [.gewinnverwendung] else []) ++
  (if l.konzernunterlagen then [.konzernunterlagen] else []) ++
  (if l.konsolidierterZahlungsbericht then [.konsolidierterZahlungsbericht] else []) ++
  (if l.ertragsteuerinformationsbericht then [.ertragsteuerinformationsbericht] else []) ++
  (if l.stellungnahmeDerBelegschaftsvertretung then [.stellungnahmeDerBelegschaftsvertretung] else [])

/-- **§ 30k Abs 1:** Die Unterlagen, die zu prüfen wären, aber nicht geprüft sind (leer: Abs 1 ist erfüllt).
    * @key p30k/abs1/satz1 -/
def ungeprueft30k (l : Lage30k) (geprueft : List Unterlage30k) : List Unterlage30k :=
  (zuPruefen30k l).filter (fun u => !geprueft.contains u)

/-- Eine `UGB.JahresabschlussGliederung.Regelungslage` als Wertung, ob die Pflicht besteht: `besteht` gibt `ja`, `offen` gibt `offen`, sonst `nein`. -/
def pflichtBesteht30k : UGB.JahresabschlussGliederung.Regelungslage → Wertung
  | .besteht => .ja
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nein

/-- **§ 30k Abs 1 Z 3 und 4 mit § 244 Abs 1 und § 267c UGB:** Ist die Unterlage zu prüfen, wenn ‚gegebenenfalls‘ auch die Pflicht zur Aufstellung erfasst? Liegt sie vor (`Lage30k`), `ja`; sonst nach der Pflicht aus den UGB-Modulen: für die Konzernunterlagen das Ergebnis von `UGB.KonzernabschlussPflicht.pflichtWortlaut` oder `UGB.KonzernabschlussPflicht.pflichtMitRechtsprechung` (`pflicht244`), für den konsolidierten Zahlungsbericht das von `UGB.Konzernlagebericht.zahlungsberichtPflicht` (`pflicht267c`). Für die übrigen Unterlagen wie `zuPruefen30k`.
    * @key p30k/abs1/z3
    * @key p30k/abs1/z4 -/
def zuPruefenNachUGB30k (l : Lage30k) (pflicht244 : UGB.JahresabschlussGliederung.Regelungslage) (pflicht267c : Wertung) : Unterlage30k → Wertung
  | .konzernunterlagen => Wertung.oder (Wertung.ofBool l.konzernunterlagen) (pflichtBesteht30k pflicht244)
  | .konsolidierterZahlungsbericht => Wertung.oder (Wertung.ofBool l.konsolidierterZahlungsbericht) pflicht267c
  | u => Wertung.ofBool ((zuPruefen30k l).contains u)

/-- Ein Gegenstand, dessen prüfende Stelle der Bericht nennen muss (§ 30k Abs 2 Satz 1). -/
inductive Pruefgegenstand30k where
  | jahresabschluss
  | lagebericht
  | nichtfinanziellerBericht
  | corporateGovernanceBericht
  | zahlungsbericht
  | konzernunterlagen
  | konsolidierterZahlungsbericht
  | ertragsteuerinformationsbericht
  deriving DecidableEq, Repr

/-- Welche Fassung des § 30k Abs 2 gerechnet wird: der geltende Text im RIS oder die Fassung, die Art. 4 Z 6 NaBeG (BGBl. I Nr. 6/2026) anordnet und die laut RIS-Vermerk ‚nicht eingearbeitet werden‘ konnte. -/
inductive Fassung30k where
  | geltenderText
  | nachNaBeG
  deriving DecidableEq, Repr

/-- Die Gegenstände einer Unterlage der Z 1, 3 bis 5 für die Fassung nach dem NaBeG. -/
def gegenstaende30k : Unterlage30k → List Pruefgegenstand30k
  | .nachParagraph222 .jahresabschlussMitAnhang => [.jahresabschluss]
  | .nachParagraph222 .lagebericht => [.lagebericht]
  | .nachParagraph222 .corporateGovernanceBericht => [.corporateGovernanceBericht]
  | .nachParagraph222 .zahlungsbericht => [.zahlungsbericht]
  | .konzernunterlagen => [.konzernunterlagen]
  | .konsolidierterZahlungsbericht => [.konsolidierterZahlungsbericht]
  | .ertragsteuerinformationsbericht => [.ertragsteuerinformationsbericht]
  | .gewinnverwendung | .stellungnahmeDerBelegschaftsvertretung => []

/-- **§ 30k Abs 2 Satz 1 bis 3:** Die Gegenstände, für die der Bericht angeben muss, ‚welche Stelle‘ sie geprüft hat.
    * Geltender Text (Satz 1): den Jahresabschluss und den Lagebericht sowie gegebenenfalls den gesonderten nichtfinanziellen Bericht, den Corporate Governance-Bericht und den Bericht über Zahlungen an staatliche Stellen.
    * Nach Art. 4 Z 6 NaBeG (Satz 2 und 3, Vermerk des RIS): ‚die in Abs. 1 Z 1 und 3 bis 5 genannten Unterlagen‘ (über `zuPruefen30k`).
    * @key p30k/abs2/satz1
    * @key p30k/abs2/satz2
    * @key p30k/abs2/satz3 -/
def zuNennendeStellen30k (f : Fassung30k) (l : Lage30k) : List Pruefgegenstand30k :=
  match f with
  | .geltenderText =>
    [.jahresabschluss, .lagebericht] ++ (if l.nichtfinanziellerBericht then [.nichtfinanziellerBericht] else []) ++
    (if l.corporateGovernanceBerichtPflicht then [.corporateGovernanceBericht] else []) ++
    (if l.zahlungsberichtPflicht then [.zahlungsbericht] else [])
  | .nachNaBeG => ((zuPruefen30k l).map gegenstaende30k).flatten

/-- Was der Bericht nach § 30k Abs 2 Satz 1 enthält. -/
structure Bericht30k where
  /-- Art und Umfang, in denen der Aufsichtsrat die Geschäftsführung während des Geschäftsjahrs geprüft hat. -/
  artUndUmfang : Bool
  /-- Die Gegenstände, deren prüfende Stelle genannt ist. -/
  genannteStellen : List Pruefgegenstand30k
  /-- Ob die Prüfungen nach ihrem abschließenden Ergebnis zu wesentlichen Beanstandungen Anlass gegeben haben. -/
  ergebnis : Bool
  deriving DecidableEq, Repr

/-- **§ 30k Abs 2 Satz 1:** Ist der Bericht nach der Fassung `f` vollständig (Art und Umfang, alle zu nennenden Stellen, das Ergebnis)?
    * @key p30k/abs2/satz1 -/
def berichtVollstaendigNach30k (f : Fassung30k) (l : Lage30k) (b : Bericht30k) : Bool :=
  b.artUndUmfang && b.ergebnis && (zuNennendeStellen30k f l).all (fun g => b.genannteStellen.contains g)

/-- **§ 30k Abs 2 (offene Fassung):** Ob die angeordnete Änderung des NaBeG gilt, sagt der RIS-Text nicht (‚Diese Anordnung konnte nicht eingearbeitet werden.‘): `ja`, wenn der Bericht nach beiden Fassungen vollständig ist, `nein`, wenn nach keiner, sonst `offen`.
    * @key p30k/abs2/satz2
    * @key p30k/abs2/satz3 -/
def berichtVollstaendig30k (l : Lage30k) (b : Bericht30k) : Wertung :=
  let a := berichtVollstaendigNach30k .geltenderText l b
  let n := berichtVollstaendigNach30k .nachNaBeG l b
  if a && n then .ja else if !a && !n then .nein else .offen

/-! ## Vertretung gegenüber den Geschäftsführern, weitere Obliegenheiten (§ 30l) -/

/-- Was der Aufsichtsrat für die Gesellschaft tun will. -/
inductive Akt30l where
  /-- Ein Rechtsgeschäft mit einem Geschäftsführer vornehmen (Abs 1). -/
  | rechtsgeschaeftMitGeschaeftsfuehrer
  /-- Einen Rechtsstreit gegen Geschäftsführer führen (Abs 1 bis 3). -/
  | rechtsstreitGegenGeschaeftsfuehrer
  /-- Etwas anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- Was die Gesellschafter zum Rechtsstreit beschlossen haben. -/
inductive Beschluss30l where
  | klageBeschlossen
  | klageAbgelehnt
  | keiner
  deriving DecidableEq, Repr

/-- **§ 30l Abs 1 und 3 (Befugnis):**
    * Abs 1: Rechtsgeschäfte mit den Geschäftsführern: `besteht`. Von den Gesellschaftern beschlossene Rechtsstreitigkeiten gegen sie: `besteht`; haben die Gesellschafter dafür besondere Vertreter gewählt, ist das Verhältnis zu Abs 2 offen (`offen`, Wortlautfrage), außer Abs 3 trägt die Befugnis.
    * Abs 3: Kommt die Verantwortlichkeit eines Aufsichtsratsmitglieds in Frage (Wertung), kann der Aufsichtsrat ‚ohne Gesellschafterbeschluß und selbst gegen den Beschluß der Gesellschafter‘ klagen (`folgeWenn`); sonst sagt der Absatz ohne Beschluss nichts.
    * @key p30l/abs1
    * @key p30l/abs3 -/
def befugnis30l (a : Akt30l) (b : Beschluss30l) (besondereVertreterGewaehlt : Bool) (verantwortlichkeitEinesMitglieds : Wertung) : Ausgang :=
  let abs3 := folgeWenn verantwortlichkeitEinesMitglieds
  match a with
  | .rechtsgeschaeftMitGeschaeftsfuehrer => .besteht
  | .anderer => .nichtGeregelt
  | .rechtsstreitGegenGeschaeftsfuehrer =>
    match b with
    | .klageBeschlossen => if !besondereVertreterGewaehlt || abs3 = .besteht then .besteht else .offen
    | .klageAbgelehnt | .keiner => abs3

/-- **§ 30l Abs 2 (Pflicht):** Der Aufsichtsrat ‚hat‘ die von den Gesellschaftern beschlossenen Rechtsstreitigkeiten gegen die Geschäftsführer zu führen, ‚wenn die Gesellschafter nicht besondere Vertreter gewählt haben‘: `besteht`; mit besonderen Vertretern oder ohne Beschluss sagt der Absatz nichts.
    * @key p30l/abs2 -/
def pflicht30l (b : Beschluss30l) (besondereVertreterGewaehlt : Bool) : Ausgang :=
  if b = .klageBeschlossen && !besondereVertreterGewaehlt then .besteht else .nichtGeregelt

/-- Die Lage, in der die Gesellschaft im Prozess vertreten werden soll. -/
inductive Prozesslage30l where
  /-- Rechtsstreit gegen einen Geschäftsführer (Interessenwiderstreit). -/
  | gegenGeschaeftsfuehrer
  /-- Zwei gesamtvertretungsbefugte, aber uneinige Geschäftsführer schließen die aktive Prozessvertretung aus. -/
  | uneinigeGesamtvertreter
  /-- Eine andere Lage. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 30l Abs 1 mit OGH RS0059926:** Ist eine Prozessvertretung der Gesellschaft nach dem Muster des § 30l eröffnet? Gegen Geschäftsführer `besteht` (Abs 1). Bei uneinigen Gesamtvertretern schweigt der Wortlaut (‚nicht geregelt‘); nach RS0059926 ist die Regelung »auf den rechtsähnlichen Fall, dass eine aktive Prozessvertretung der Gesellschaft durch ihre zwei gesamtvertretungsbefugten, aber uneinigen Geschäftsführer ausgeschlossen wird, analog anwendbar«: `besteht` (Analogie).
    * @key p30l/abs1 -/
def prozessvertretung30l (nachRechtsprechung : Bool) : Prozesslage30l → Ausgang
  | .gegenGeschaeftsfuehrer => .besteht
  | .uneinigeGesamtvertreter => if nachRechtsprechung then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- **§ 30l Abs 1 mit OGH RS0059937:** Darf der Geschäftsführer selbst die Gesellschaft in einem Verfahren zur Verfolgung eines Anspruchs gegen ihn vertreten? Der Wortlaut sagt nur, dass der Aufsichtsrat befugt ist (‚nicht geregelt‘ für den Geschäftsführer); nach RS0059937 ist er »wegen offenkundiger Interessenkollision von der Vertretung der Gesellschaft« ausgeschlossen: `ausgeschlossen`.
    * @key p30l/abs1 -/
def vertretungDurchBetroffenenGeschaeftsfuehrer30l (nachRechtsprechung verfahrenGegenIhn : Bool) : Ausgang :=
  if verfahrenGegenIhn && nachRechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- Woher eine weitere Obliegenheit stammt (§ 30l Abs 4). -/
inductive Quelle30l where
  | gesellschaftsvertrag
  | gesellschafterbeschluss
  | andere
  deriving DecidableEq, Repr

/-- **§ 30l Abs 4 mit OGH RS0116172:** Kann die Obliegenheit dem Aufsichtsrat übertragen werden? Durch Gesellschaftsvertrag oder Gesellschafterbeschluss `besteht` (‚können … übertragen werden‘), aus anderer Quelle sagt der Absatz nichts. Nach RS0116172 »bleibt« die Geschäftsführung »stets den Geschäftsführern vorbehalten«: Ist die Obliegenheit Geschäftsführung (Wertung), `ausgeschlossen`.
    * @key p30l/abs4 -/
def weitereObliegenheit30l (q : Quelle30l) (nachRechtsprechung : Bool) (istGeschaeftsfuehrung : Wertung) : Ausgang :=
  match q with
  | .andere => .nichtGeregelt
  | .gesellschaftsvertrag | .gesellschafterbeschluss =>
    if !nachRechtsprechung then .besteht
    else match istGeschaeftsfuehrung with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen

/-! ## Vergütung (§ 31) -/

/-- Wodurch die Vergütung gewährt wird. -/
inductive Weg31 where
  | gesellschaftsvertrag
  | gesellschafterbeschluss
  | anderer
  deriving DecidableEq, Repr

/-- **§ 31 Abs 2 Satz 2:** Darf der Beschluss am Tag `beschluss` gefasst werden? ‚erst …, sobald über die Entlastung des ersten Aufsichtsrats ein Gesellschafterbeschluß gefaßt wird‘: ohne Entlastungsbeschluss oder vor ihm `nein`; an einem späteren Tag `ja`; am selben Tag nach der Wertung, ob der Beschluss nach dem Entlastungsbeschluss gefasst wird.
    * @key p31/abs2/satz2 -/
def zeitpunktErlaubt31 (entlastung : Option Datum) (beschluss : Datum) (nachDerEntlastungAmSelbenTag : Wertung) : Wertung :=
  match entlastung with
  | none => .nein
  | some e => if Datum.lt beschluss e then .nein else if Datum.lt e beschluss then .ja else nachDerEntlastungAmSelbenTag

/-- **§ 31 Abs 1 Satz 1 und Abs 2:** Kann den Aufsichtsratsmitgliedern die Vergütung so gewährt werden?
    * Abs 1 Satz 1: eine ‚mit ihren Aufgaben und mit der Lage der Gesellschaft in Einklang stehende Vergütung‘ (Wertung, `folgeWenn`), durch Gesellschaftsvertrag (Satz 2 setzt das voraus) oder Gesellschafterbeschluss; auf anderem Weg sagt der Absatz nichts. Steht feststehend fest, dass sie nicht in Einklang steht, gibt Satz 1 die Befugnis nicht (‚nicht geregelt‘, kein Umkehrschluss zum Verbot).
    * Abs 2 Satz 1: Dem ersten Aufsichtsrat ‚nur durch Gesellschafterbeschluß‘: auf anderem Weg `ausgeschlossen`.
    * Abs 2 Satz 2: Der Beschluss nicht vor der Entlastung (`zeitpunktErlaubt31`); steht fest, dass er zu früh ist, `ausgeschlossen`; offen bleibt offen, außer Satz 1 gibt schon nichts.
    * @key p31/abs1/satz1
    * @key p31/abs2/satz1
    * @key p31/abs2/satz2 -/
def verguetung31 (ersterAufsichtsrat : Bool) (weg : Weg31) (inEinklang : Wertung) (entlastung : Option Datum) (beschluss : Datum)
    (nachDerEntlastungAmSelbenTag : Wertung) : Ausgang :=
  let satz1 := folgeWenn inEinklang
  if !ersterAufsichtsrat then
    match weg with
    | .anderer => .nichtGeregelt
    | .gesellschaftsvertrag | .gesellschafterbeschluss => satz1
  else
    match weg with
    | .gesellschaftsvertrag | .anderer => .ausgeschlossen
    | .gesellschafterbeschluss =>
      match zeitpunktErlaubt31 entlastung beschluss nachDerEntlastungAmSelbenTag with
      | .nein => .ausgeschlossen
      | .ja => satz1
      | .offen => if satz1 = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 31 Abs 1 Satz 2:** Ist die im Gesellschaftsvertrag festgesetzte Vergütung durch Gesellschafterbeschluss herabgesetzt? ‚mit einfacher Stimmenmehrheit‘ (der abgegebenen Stimmen, `Gesellschafter.angenommen` mit `Gesellschafter.Mehrheit.einfach`): angenommen `besteht`, sonst `ausgeschlossen`. Eine Erhöhung oder eine nicht im Vertrag festgesetzte Vergütung regelt der Satz nicht (für die Änderung des Vertrags gilt dann § 50 Abs 1, Satz `herabsetzung31_leichter_als_vertragsaenderung`).
    * @key p31/abs1/satz2 -/
def herabsetzung31 (imVertragFestgesetzt herabsetzung : Bool) (ja nein : Nat) : Ausgang :=
  if imVertragFestgesetzt && herabsetzung then
    (if Gesellschafter.angenommen .einfach ja nein then .besteht else .ausgeschlossen)
  else .nichtGeregelt

/-! ## Bericht über Geschäfte nach § 25 Abs 4 (§ 32) -/

/-- Ob der Aufsichtsrat nach § 29 bestellt werden muss oder nur im Gesellschaftsvertrag vorgesehen ist (§ 29 Abs 6). -/
inductive Art3233 where
  | obligatorisch
  | fakultativ
  deriving DecidableEq, Repr

/-- Wie §§ 32 und 33 auf den fakultativen Aufsichtsrat angewandt werden: nach dem Wortlaut (‚der Aufsichtsrat‘ ohne Unterscheidung), nach OGH RS0059863 (1938) oder nach OGH RS0116170 (2002). -/
inductive Sicht3233 where
  | wortlaut
  | rechtsprechung1938
  | rechtsprechung2002
  deriving DecidableEq, Repr

/-- **§§ 32 und 33 Abs 1, eine Sicht:** Gelten die Paragraphen für diesen Aufsichtsrat? Für den obligatorischen `besteht`. Für den fakultativen: nach dem Wortlaut `besteht`; nach RS0059863 »nur dann anzuwenden, wenn nach dem § 29 ein Aufsichtsrat bestellt werden muß« (`ausgeschlossen`); nach RS0116170 haben die Mitglieder eines fakultativen Aufsichtsrats »im gleichen Umfang Pflichten und Rechte« und sind »von der Haftung betroffen« (`besteht`).
    * @key p32/t1
    * @key p33/abs1 -/
def anwendbarNach3233 (s : Sicht3233) (a : Art3233) : Ausgang :=
  match a, s with
  | .obligatorisch, _ => .besteht
  | .fakultativ, .rechtsprechung1938 => .ausgeschlossen
  | .fakultativ, _ => .besteht

/-- **§§ 32 und 33 Abs 1, offene Sicht:** Gehen die Sichten auseinander (nur beim fakultativen Aufsichtsrat), `offen`; sonst ihr gemeinsames Ergebnis. Die neuere Entscheidung (2002) widerspricht der älteren (1938), ohne sie zu nennen; das Modell entscheidet nicht, welche gilt (siehe Spannungen).
    * @key p32/t1
    * @key p33/abs1 -/
def anwendbar3233 (a : Art3233) : Ausgang :=
  let w := anwendbarNach3233 .wortlaut a
  if w = anwendbarNach3233 .rechtsprechung1938 a && w = anwendbarNach3233 .rechtsprechung2002 a then w else .offen

/-- **§ 32 (Pflicht):** Über die nach § 25 Abs 4 zwischen der Gesellschaft und Geschäftsführern geschlossenen Geschäfte (Eingabe; die Voraussetzungen des § 25 Abs 4 rechnet das Modul zu § 25) hat der Aufsichtsrat der nächsten Generalversammlung zu berichten: nach der Anwendbarkeit (`anwendbar3233`), wenn ein solches Geschäft vorliegt; sonst sagt der Paragraph nichts.
    * @key p32/t1 -/
def berichtspflicht32 (a : Art3233) (geschaeftNachParagraph25Abs4 : Bool) : Ausgang :=
  if geschaeftNachParagraph25Abs4 then anwendbar3233 a else .nichtGeregelt

/-- **§ 32 (Zeitpunkt):** Ist der Bericht in der Generalversammlung am Tag `bericht` der ‚nächsten‘ erstattet? `gvs`: die Tage der Generalversammlungen. Ob eine Generalversammlung am Tag des Geschäfts schon ‚die nächste‘ ist, sagt der Text nicht. Bericht in der ersten Versammlung ab dem Tag des Geschäfts: `ja`; in der ersten danach, wenn es am Tag des Geschäfts eine gab: `offen`; später: `nein`. Ein Bericht an einem Tag ohne Versammlung oder vor dem Geschäft ist eine unmögliche Eingabe: `none`.
    * @key p32/t1 -/
def berichtRechtzeitig32 (geschaeft bericht : Datum) (gvs : List Datum) : Option Wertung :=
  if !gvs.contains bericht || Datum.lt bericht geschaeft then none
  else
    let abTag := (gvs.filter (fun g => Datum.le geschaeft g)).map Datum.toTag
    let danach := (gvs.filter (fun g => Datum.lt geschaeft g)).map Datum.toTag
    match abTag.min?, danach.min? with
    | some n2, n1 =>
      if bericht.toTag = n2 then some .ja
      else if n1 = some bericht.toTag then some .offen
      else some .nein
    | none, _ => none

/-! ## Sorgfalt und Haftung der Aufsichtsratsmitglieder (§ 33) -/

/-- Auf wen § 33 Abs 1 die Anordnungen der §§ 25 und 27 erstreckt. -/
inductive Person33 where
  /-- Ein Mitglied des Aufsichtsrats. -/
  | mitglied (a : Art3233)
  /-- Ein Stellvertreter eines Aufsichtsratsmitglieds; `imSinnDesParagraph27`: ob er Stellvertreter im Sinn des § 27 ist, auf den die Vorschriften erstreckt werden (Wertung). -/
  | stellvertreter (a : Art3233) (imSinnDesParagraph27 : Wertung)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Beide Ausgänge zusammen, wenn beide nötig sind: feststehend ausgeschlossen schlägt alles; fehlt feststehend eine Grundlage (‚nicht geregelt‘), folgt nichts, auch wenn die andere offen ist; beide `besteht` gibt `besteht`; sonst `offen`. -/
def beide33 (a b : Ausgang) : Ausgang :=
  if a = .ausgeschlossen || b = .ausgeschlossen then .ausgeschlossen
  else if a = .nichtGeregelt || b = .nichtGeregelt then .nichtGeregelt
  else if a = .besteht && b = .besteht then .besteht
  else .offen

/-- **§ 33 Abs 1 (Personenkreis):** Gelten die Anordnungen des § 25 für die Person? Für Mitglieder nach `anwendbar3233`; für Stellvertreter über § 27 (‚Die für die Geschäftsführer gegebenen Vorschriften gelten auch für die Stellvertreter der Geschäftsführer.‘, sinngemäß auf den Aufsichtsrat erstreckt) nach der Wertung, ob er Stellvertreter in diesem Sinn ist; für andere Personen sagt der Absatz nichts.
    * @key p33/abs1 -/
def anwendbar33 : Person33 → Ausgang
  | .mitglied a => anwendbar3233 a
  | .stellvertreter a w => beide33 (anwendbar3233 a) (folgeWenn w)
  | .andere => .nichtGeregelt

/-- **§ 33 Abs 1 mit § 25 Abs 1 und 1a:** Hat das Aufsichtsratsmitglied sorgfaltsgemäß gehandelt? Bei einer unternehmerischen Entscheidung (etwa der Zustimmung nach § 30j Abs 5) handelt es ‚jedenfalls‘ sorgfaltsgemäß, wenn es sich nicht von sachfremden Interessen leiten lässt und auf Grundlage angemessener Information annehmen darf, zum Wohle der Gesellschaft zu handeln (`Wertung.oder` des sicheren Hafens mit der Wertung nach Abs 1: der Hafen gibt nur `ja`, nie `nein`). Sonst die Wertung nach § 25 Abs 1, gemessen an der Aufgabenstellung des Aufsichtsrats (OGH RS0116172: »Bei der Übertragung der Sorgfaltspflichten der Geschäftsführer auf die Mitglieder des Aufsichtsrats ist daher auf deren Aufgabenstellung Bedacht zu nehmen.«). Stimmt für alle Eingaben mit `Haftung25.sorgfaltsgemaess25` überein (`sorgfalt33_wie_sorgfalt25`).
    * @key p33/abs1 -/
def sorgfaltsgemaess33 (unternehmerischeEntscheidung : Bool) (sachfremdeInteressen angemesseneInformation annehmenDarfZumWohl nachAbs1 : Wertung) : Wertung :=
  if unternehmerischeEntscheidung then
    Wertung.oder (Wertung.und (Wertung.nicht sachfremdeInteressen) (Wertung.und angemesseneInformation annehmenDarfZumWohl)) nachAbs1
  else nachAbs1

/-- Welche Pflicht verletzt sein soll. -/
inductive Pflicht33 where
  /-- Die nach sorgfältiger Abwägung vorzunehmende Interessenwahrungspflicht (RS0116166). -/
  | interessenwahrung
  /-- Eine andere Obliegenheit. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 33 Abs 1 mit § 25 Abs 2 und OGH RS0116166:** Liegt eine Verletzung vor, die haftbar machen kann? Nach dem Wortlaut jede Verletzung der Obliegenheiten (nicht sorgfaltsgemäß). Nach RS0116166 können Verletzungen der Interessenwahrungspflicht »nur bei eklatanter Überschreitung des Ermessensspielraums haftbar machen«: zusätzlich die Wertung der eklatanten Überschreitung (`Wertung.und`).
    * @key p33/abs1 -/
def haftbareVerletzung33 (nachRechtsprechung : Bool) (p : Pflicht33) (sorgfaltsgemaess eklatanteUeberschreitung : Wertung) : Wertung :=
  let verletzt := Wertung.nicht sorgfaltsgemaess
  match p with
  | .interessenwahrung => if nachRechtsprechung then Wertung.und verletzt eklatanteUeberschreitung else verletzt
  | .andere => verletzt

/-- **§ 33 Abs 1 mit § 25 Abs 2:** Ist das Aufsichtsratsmitglied der Gesellschaft zum Ersatz verpflichtet? Nur wenn § 25 auf es anzuwenden ist (`anwendbar33`), eine haftbare Verletzung vorliegt und der Schaden daraus entstanden ist (Wertungen); fehlt die Verletzung oder der Schaden, sagt § 25 Abs 2 nichts (‚nicht geregelt‘).
    * @key p33/abs1 -/
def ersatzpflicht33 (p : Person33) (haftbareVerletzung schadenDarausEntstanden : Wertung) : Ausgang :=
  beide33 (anwendbar33 p) (folgeWenn (Wertung.und haftbareVerletzung schadenDarausEntstanden))

/-- **§ 33 Abs 1 mit § 25 Abs 4, sinngemäß:** Haftet ein Aufsichtsratsmitglied für den Schaden aus einem Rechtsgeschäft, das es mit der Gesellschaft abgeschlossen hat, ohne vorher die Zustimmung des Aufsichtsrats erwirkt zu haben? Ob § 25 Abs 4 über § 33 Abs 1 auf Aufsichtsratsmitglieder passt (der Absatz spricht vom Geschäftsführer und von der Zustimmung des Aufsichtsrats), ist eine Wertung; dazu der Schaden. Mit vorheriger Zustimmung oder ohne Geschäft sagt der Absatz nichts.
    * @key p33/abs1 -/
def haftungAusGeschaeft33 (sinngemaessAnwendbar : Wertung) (geschaeftMitDerGesellschaft vorherZugestimmt : Bool) (schaden : Wertung) : Ausgang :=
  if !geschaeftMitDerGesellschaft || vorherZugestimmt then .nichtGeregelt
  else folgeWenn (Wertung.und sinngemaessAnwendbar schaden)

/-- **§ 33 Abs 1 mit § 25 Abs 6:** Das Ende der fünf Jahre wie für die Geschäftsführer, gerechnet mit `Haftung25.verjaehrungsende25`: Ein Ende am Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 Satz 3 ABGB, OGH RS0017550); ob auch ein Samstag, ist offen zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb (`offen` zwischen den Rahmen). Der Beginn ist wie dort der Tag der Kenntnis (OGH RS0121358 zu § 25 Abs 6).
    * @key p33/abs1 -/
def verjaehrungsende33 (k : Fristkalender) (beginn : Datum) : Ende :=
  Haftung25.verjaehrungsende25 k beginn

/-- **§ 33 Abs 1 mit § 25 Abs 6:** Ist die Klage am Tag `klage` vor der Verjährung erhoben? Gerechnet wie für die Geschäftsführer mit `Haftung25.klageRechtzeitig25`, also nach fünf Jahren `offen`, solange eine vorsätzliche
    Straftat nach § 1489 Satz 2 ABGB nicht sicher ausscheidet: eine Klage vor dem Beginn ist eine unmögliche Eingabe (`none`), dieselbe Linie wie in §§ 24 Abs 4, 26 und 30f.
    * @key p33/abs1 -/
def klageRechtzeitig33 (k : Fristkalender) (beginn klage : Datum) (straftat1489 : Wertung) : Option Wertung :=
  Haftung25.klageRechtzeitig25 k beginn klage straftat1489

/-- **§ 33 Abs 2:** Haften Aufsichtsratsmitglieder und Geschäftsführer zur ungeteilten Hand? ‚Sind die Mitglieder des Aufsichtsrates zugleich mit Geschäftsführern zum Ersatze eines Schadens verpflichtet‘: beide ersatzpflichtig (`besteht`) und für denselben Schaden (Wertung): `besteht`; ist eine Pflicht offen, `offen`; sonst sagt der Absatz nichts.
    * @key p33/abs2 -/
def ungeteilteHand33 (aufsichtsrat geschaeftsfuehrer : Ausgang) (derselbeSchaden : Wertung) : Ausgang :=
  let ja : Ausgang → Wertung := fun a => match a with
    | .besteht => .ja
    | .offen => .offen
    | .ausgeschlossen | .nichtGeregelt => .nein
  folgeWenn (Wertung.und (ja aufsichtsrat) (Wertung.und (ja geschaeftsfuehrer) derselbeSchaden))

/-- Wer zahlt. -/
inductive Zahler33 where
  | aufsichtsratsmitglied
  | geschaeftsfuehrer
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2 (Rechnung):** Der Rest, den die Gesellschaft nach Zahlungen noch von jedem der Gesamtschuldner fordern kann: Schaden minus alle Zahlungen, gleich wer gezahlt hat (zur ungeteilten Hand). Mehr gezahlt als der Schaden ist eine unmögliche Eingabe: `none`. Der Ausgleich unter den Schuldnern ist nicht modelliert.
    * @key p33/abs2 -/
def restschuld33 (schaden : Nat) (zahlungen : List (Zahler33 × Nat)) : Option Nat :=
  let s := (zahlungen.map (·.2)).sum
  if schaden < s then none else some (schaden - s)

/-! ## Sätze -/

/-- Beispieldatum. -/
def tag30k (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- Beispiellage: Lagebericht, kein Corporate Governance- und kein Zahlungsbericht, ein Gewinnverwendungsvorschlag, keine Konzernunterlagen, kein Ertragsteuerinformationsbericht, keine Stellungnahme, kein nichtfinanzieller Bericht. -/
def kleineLage30k : Lage30k :=
  { lageberichtEntfaellt := false, corporateGovernanceBerichtPflicht := false, zahlungsberichtPflicht := false, gewinnverwendungsvorschlag := true,
    konzernunterlagen := false, konsolidierterZahlungsbericht := false, ertragsteuerinformationsbericht := false,
    stellungnahmeDerBelegschaftsvertretung := false, nichtfinanziellerBericht := false }

/-- Beispiellage eines Konzerns mit allen Unterlagen. -/
def konzernLage30k : Lage30k :=
  { lageberichtEntfaellt := false, corporateGovernanceBerichtPflicht := true, zahlungsberichtPflicht := true, gewinnverwendungsvorschlag := true,
    konzernunterlagen := true, konsolidierterZahlungsbericht := true, ertragsteuerinformationsbericht := true,
    stellungnahmeDerBelegschaftsvertretung := true, nichtfinanziellerBericht := true }

/-- § 30k Abs 1: Die kleine Gesellschaft prüft Jahresabschluss, Lagebericht und Gewinnverwendungsvorschlag; entfällt der Lagebericht, fehlt er auch in der Liste; der Konzern prüft neun Unterlagen. Fehlt die Prüfung des Lageberichts, nennt `ungeprueft30k` genau ihn. -/
theorem pruefen30k_beispiele :
    zuPruefen30k kleineLage30k = [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .gewinnverwendung] ∧
    zuPruefen30k { kleineLage30k with lageberichtEntfaellt := true } = [.nachParagraph222 .jahresabschlussMitAnhang, .gewinnverwendung] ∧
    zuPruefen30k { kleineLage30k with stellungnahmeDerBelegschaftsvertretung := true } =
      [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .gewinnverwendung, .stellungnahmeDerBelegschaftsvertretung] ∧
    zuPruefen30k { kleineLage30k with konzernunterlagen := true, ertragsteuerinformationsbericht := true } =
      [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .gewinnverwendung, .konzernunterlagen, .ertragsteuerinformationsbericht] ∧
    zuPruefen30k { kleineLage30k with konsolidierterZahlungsbericht := true, corporateGovernanceBerichtPflicht := true, zahlungsberichtPflicht := true } =
      [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .nachParagraph222 .corporateGovernanceBericht,
       .nachParagraph222 .zahlungsbericht, .gewinnverwendung, .konsolidierterZahlungsbericht] ∧
    ungeprueft30k kleineLage30k [.nachParagraph222 .jahresabschlussMitAnhang, .gewinnverwendung] = [.nachParagraph222 .lagebericht] ∧
    ungeprueft30k kleineLage30k (zuPruefen30k kleineLage30k) = [] := by decide

/-- § 30k Abs 1 Z 1: Ist nur ein Corporate Governance-Bericht aufzustellen, ist er zu prüfen, ein Bericht über Zahlungen an staatliche Stellen nicht (und umgekehrt). -/
theorem pruefen30k_cg_und_zahlung :
    zuPruefen30k { kleineLage30k with corporateGovernanceBerichtPflicht := true } =
      [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .nachParagraph222 .corporateGovernanceBericht, .gewinnverwendung] ∧
    zuPruefen30k { kleineLage30k with zahlungsberichtPflicht := true } =
      [.nachParagraph222 .jahresabschlussMitAnhang, .nachParagraph222 .lagebericht, .nachParagraph222 .zahlungsbericht, .gewinnverwendung] := by decide

/-- § 30k Abs 1 Z 1: Jahresabschluss mit Anhang ist für jede Lage zu prüfen (aus § 222 Abs 1 UGB). -/
theorem jahresabschluss_immer30k (l : Lage30k) : (zuPruefen30k l).contains (.nachParagraph222 .jahresabschlussMitAnhang) = true := by
  simp [zuPruefen30k, UGB.JahresabschlussGliederung.aufzustellendeUnterlagen]

/-- § 30k Abs 1 Z 3 und 4 mit den UGB-Modulen: Eine inländische GmbH, der bei einem Tochterunternehmen ein Recht nach § 244 Abs 2 zusteht, muss den Konzernabschluss aufstellen; dann sind die Konzernunterlagen zu prüfen, auch wenn sie (noch) nicht vorliegen. Ein großes Mutterunternehmen der Rohstoffbranche ohne Befreiung muss den konsolidierten Zahlungsbericht aufstellen; ist die Gleichwertigkeit eines offengelegten Drittlandsberichts offen, ist es auch die Prüfung. Ohne Pflicht und ohne Unterlage `nein`. -/
theorem pruefen30k_nach_ugb :
    zuPruefenNachUGB30k kleineLage30k (UGB.KonzernabschlussPflicht.pflichtWortlaut .gmbh true .nein .ja) .nein .konzernunterlagen = .ja ∧
    zuPruefenNachUGB30k kleineLage30k (UGB.KonzernabschlussPflicht.pflichtWortlaut .gmbh true .nein .nein) .nein .konzernunterlagen = .nein ∧
    zuPruefenNachUGB30k kleineLage30k (UGB.KonzernabschlussPflicht.pflichtWortlaut .gmbh true .offen .nein) .nein .konzernunterlagen = .offen ∧
    zuPruefenNachUGB30k { kleineLage30k with konzernunterlagen := true } .nichtGeregelt .nein .konzernunterlagen = .ja ∧
    zuPruefenNachUGB30k kleineLage30k .nichtGeregelt
      (UGB.Konzernlagebericht.zahlungsberichtPflicht .gross true true false false false .nein) .konsolidierterZahlungsbericht = .ja ∧
    zuPruefenNachUGB30k kleineLage30k .nichtGeregelt
      (UGB.Konzernlagebericht.zahlungsberichtPflicht .gross true true false false true .offen) .konsolidierterZahlungsbericht = .offen ∧
    zuPruefenNachUGB30k { kleineLage30k with konsolidierterZahlungsbericht := true } .nichtGeregelt .nein .konsolidierterZahlungsbericht = .ja ∧
    zuPruefenNachUGB30k kleineLage30k .besteht .ja .gewinnverwendung = .ja ∧
    zuPruefenNachUGB30k kleineLage30k .besteht .ja .ertragsteuerinformationsbericht = .nein := by decide

/-- Ein Bericht, der Art und Umfang und Ergebnis nennt und die Stellen für Jahresabschluss und Lagebericht. -/
def berichtJaLa30k : Bericht30k := { artUndUmfang := true, genannteStellen := [.jahresabschluss, .lagebericht], ergebnis := true }

/-- § 30k Abs 2: Für die kleine Gesellschaft verlangen beide Fassungen dasselbe (`ja`). Hat sie Konzernunterlagen, verlangt nur die Fassung nach dem NaBeG die prüfende Stelle dafür (`offen`); mit einem nichtfinanziellen Bericht nur der geltende Text (`offen`). Fehlen Art und Umfang, `nein`. -/
theorem bericht30k_fassungen :
    berichtVollstaendig30k kleineLage30k berichtJaLa30k = .ja ∧
    berichtVollstaendigNach30k .geltenderText { kleineLage30k with konzernunterlagen := true } berichtJaLa30k = true ∧
    berichtVollstaendigNach30k .nachNaBeG { kleineLage30k with konzernunterlagen := true } berichtJaLa30k = false ∧
    berichtVollstaendig30k { kleineLage30k with konzernunterlagen := true } berichtJaLa30k = .offen ∧
    berichtVollstaendig30k { kleineLage30k with nichtfinanziellerBericht := true } berichtJaLa30k = .offen ∧
    berichtVollstaendig30k kleineLage30k { berichtJaLa30k with artUndUmfang := false } = .nein ∧
    berichtVollstaendig30k kleineLage30k { berichtJaLa30k with ergebnis := false } = .nein ∧
    berichtVollstaendig30k kleineLage30k { berichtJaLa30k with genannteStellen := [.jahresabschluss] } = .nein ∧
    zuNennendeStellen30k .nachNaBeG { kleineLage30k with lageberichtEntfaellt := true } = [.jahresabschluss] ∧
    zuNennendeStellen30k .geltenderText { kleineLage30k with lageberichtEntfaellt := true } = [.jahresabschluss, .lagebericht] := by decide

/-- § 30k Abs 2, Konzern: Die Fassung nach dem NaBeG verlangt zusätzlich die Stellen für Konzernunterlagen, konsolidierten Zahlungsbericht und Ertragsteuerinformationsbericht, nicht aber für den nichtfinanziellen Bericht. -/
theorem bericht30k_konzern :
    zuNennendeStellen30k .geltenderText konzernLage30k =
      [.jahresabschluss, .lagebericht, .nichtfinanziellerBericht, .corporateGovernanceBericht, .zahlungsbericht] ∧
    zuNennendeStellen30k .nachNaBeG konzernLage30k =
      [.jahresabschluss, .lagebericht, .corporateGovernanceBericht, .zahlungsbericht, .konzernunterlagen, .konsolidierterZahlungsbericht,
       .ertragsteuerinformationsbericht] := by decide

/-- § 30l Abs 1 bis 3: Rechtsgeschäft mit Geschäftsführer `besteht`; beschlossene Klage `besteht`, mit besonderen Vertretern `offen`, außer ein Aufsichtsratsmitglied ist verantwortlich; ohne Beschluss und gegen ihn nur nach Abs 3; anderes nicht geregelt. -/
theorem befugnis30l_beispiele :
    befugnis30l .rechtsgeschaeftMitGeschaeftsfuehrer .keiner true .nein = .besteht ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageBeschlossen false .nein = .besteht ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageBeschlossen true .nein = .offen ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageBeschlossen true .offen = .offen ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageBeschlossen true .ja = .besteht ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .keiner false .ja = .besteht ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageAbgelehnt false .ja = .besteht ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageAbgelehnt false .nein = .nichtGeregelt ∧
    befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .keiner false .offen = .offen ∧
    befugnis30l .anderer .klageBeschlossen false .ja = .nichtGeregelt := by decide

/-- § 30l Abs 2: Pflicht nur bei beschlossener Klage ohne besondere Vertreter. -/
theorem pflicht30l_beispiele :
    pflicht30l .klageBeschlossen false = .besteht ∧ pflicht30l .klageBeschlossen true = .nichtGeregelt ∧
    pflicht30l .keiner false = .nichtGeregelt ∧ pflicht30l .klageAbgelehnt false = .nichtGeregelt := by decide

/-- § 30l Abs 2 und 1: Wo der Aufsichtsrat die Klage führen muss, ist er auch befugt (für jede Wertung der Verantwortlichkeit). -/
theorem pflicht_gibt_befugnis30l (b : Beschluss30l) (v : Bool) (w : Wertung) :
    pflicht30l b v = .besteht → befugnis30l .rechtsstreitGegenGeschaeftsfuehrer b v w = .besteht := by
  cases b <;> cases v <;> cases w <;> decide

/-- § 30l Abs 1 mit RS0059926 und RS0059937: Uneinige Gesamtvertreter nach dem Wortlaut nicht geregelt, nach der Rechtsprechung analog `besteht`; der betroffene Geschäftsführer nach der Rechtsprechung ausgeschlossen. -/
theorem prozessvertretung30l_wortlaut_und_rechtsprechung :
    prozessvertretung30l false .uneinigeGesamtvertreter = .nichtGeregelt ∧
    prozessvertretung30l true .uneinigeGesamtvertreter = .besteht ∧
    prozessvertretung30l false .gegenGeschaeftsfuehrer = .besteht ∧
    prozessvertretung30l true .andere = .nichtGeregelt ∧
    vertretungDurchBetroffenenGeschaeftsfuehrer30l false true = .nichtGeregelt ∧
    vertretungDurchBetroffenenGeschaeftsfuehrer30l true true = .ausgeschlossen ∧
    vertretungDurchBetroffenenGeschaeftsfuehrer30l true false = .nichtGeregelt := by decide

/-- § 30l Abs 4 mit RS0116172: Nach dem Wortlaut jede Obliegenheit übertragbar; nach der Rechtsprechung nicht die Geschäftsführung. Aus anderer Quelle nicht geregelt. -/
theorem obliegenheit30l_wortlaut_und_rechtsprechung :
    weitereObliegenheit30l .gesellschaftsvertrag false .ja = .besteht ∧
    weitereObliegenheit30l .gesellschaftsvertrag true .ja = .ausgeschlossen ∧
    weitereObliegenheit30l .gesellschafterbeschluss true .nein = .besteht ∧
    weitereObliegenheit30l .gesellschafterbeschluss true .offen = .offen ∧
    weitereObliegenheit30l .andere false .nein = .nichtGeregelt ∧
    weitereObliegenheit30l .andere true .ja = .nichtGeregelt := by decide

/-- § 31 Abs 2 Satz 2: Entlastung am 10. 6. 2027: Beschluss am 9. 6. `nein`, am 11. 6. `ja`, am selben Tag nach der Wertung der Reihenfolge; ohne Entlastung `nein`. -/
theorem zeitpunkt31_grenzen :
    zeitpunktErlaubt31 (some (tag30k 2027 6 10)) (tag30k 2027 6 9) .ja = .nein ∧
    zeitpunktErlaubt31 (some (tag30k 2027 6 10)) (tag30k 2027 6 11) .nein = .ja ∧
    zeitpunktErlaubt31 (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .ja = .ja ∧
    zeitpunktErlaubt31 (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .nein = .nein ∧
    zeitpunktErlaubt31 (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .offen = .offen ∧
    zeitpunktErlaubt31 none (tag30k 2027 6 11) .ja = .nein := by decide

/-- § 31: Späterer Aufsichtsrat: durch Vertrag oder Beschluss, wenn in Einklang; erster Aufsichtsrat nur durch Beschluss nach der Entlastung. -/
theorem verguetung31_beispiele :
    verguetung31 false .gesellschaftsvertrag .ja none (tag30k 2027 1 1) .ja = .besteht ∧
    verguetung31 false .gesellschafterbeschluss .offen none (tag30k 2027 1 1) .ja = .offen ∧
    verguetung31 false .gesellschafterbeschluss .nein none (tag30k 2027 1 1) .ja = .nichtGeregelt ∧
    verguetung31 false .anderer .ja none (tag30k 2027 1 1) .ja = .nichtGeregelt ∧
    verguetung31 true .gesellschaftsvertrag .ja (some (tag30k 2027 6 10)) (tag30k 2027 6 11) .ja = .ausgeschlossen ∧
    verguetung31 true .anderer .ja (some (tag30k 2027 6 10)) (tag30k 2027 6 11) .ja = .ausgeschlossen ∧
    verguetung31 true .gesellschafterbeschluss .ja (some (tag30k 2027 6 10)) (tag30k 2027 6 11) .nein = .besteht ∧
    verguetung31 true .gesellschafterbeschluss .ja (some (tag30k 2027 6 10)) (tag30k 2027 6 9) .ja = .ausgeschlossen ∧
    verguetung31 true .gesellschafterbeschluss .ja none (tag30k 2027 6 9) .ja = .ausgeschlossen ∧
    verguetung31 true .gesellschafterbeschluss .ja (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .offen = .offen ∧
    verguetung31 true .gesellschafterbeschluss .nein (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .offen = .nichtGeregelt ∧
    verguetung31 true .gesellschafterbeschluss .offen (some (tag30k 2027 6 10)) (tag30k 2027 6 10) .offen = .offen := by decide

/-- § 31 Abs 1 Satz 2: Herabsetzung mit einfacher Mehrheit der abgegebenen Stimmen: 6 zu 5 angenommen, 5 zu 5 nicht; eine Erhöhung regelt der Satz nicht. -/
theorem herabsetzung31_grenze :
    herabsetzung31 true true 6 5 = .besteht ∧ herabsetzung31 true true 5 5 = .ausgeschlossen ∧
    herabsetzung31 true false 6 0 = .nichtGeregelt ∧ herabsetzung31 false true 6 0 = .nichtGeregelt := by decide

/-- § 31 Abs 1 Satz 2 gegen § 50 Abs 1: 6 zu 4 reicht für die Herabsetzung, für eine Vertragsänderung mit drei Vierteln (`Gesellschafter.Mehrheit.dreiViertel`) nicht. Jede Mehrheit für eine Vertragsänderung reicht auch für die Herabsetzung. -/
theorem herabsetzung31_leichter_als_vertragsaenderung :
    herabsetzung31 true true 6 4 = .besteht ∧ Gesellschafter.angenommen .dreiViertel 6 4 = false ∧
    ∀ ja nein : Nat, Gesellschafter.angenommen .dreiViertel ja nein = true → herabsetzung31 true true ja nein = .besteht := by
  refine ⟨by decide, by decide, ?_⟩
  intro ja nein h
  simp [Gesellschafter.angenommen] at h
  have : nein < ja := by omega
  simp [herabsetzung31, Gesellschafter.angenommen, this]

/-- §§ 32 und 33: Obligatorischer Aufsichtsrat in jeder Sicht `besteht`; der fakultative nach 1938 ausgeschlossen, nach 2002 und Wortlaut `besteht`, zusammen `offen`. -/
theorem anwendbar3233_sichten :
    anwendbar3233 .obligatorisch = .besteht ∧ anwendbar3233 .fakultativ = .offen ∧
    anwendbarNach3233 .wortlaut .fakultativ = .besteht ∧ anwendbarNach3233 .rechtsprechung1938 .fakultativ = .ausgeschlossen ∧
    anwendbarNach3233 .rechtsprechung2002 .fakultativ = .besteht ∧ anwendbarNach3233 .rechtsprechung1938 .obligatorisch = .besteht := by decide

/-- §§ 32 und 33: Der Wortlaut und die Entscheidung von 2002 rechnen für jede Art des Aufsichtsrats gleich; auseinander geht nur die Entscheidung von 1938. -/
theorem wortlaut_wie_2002_3233 (a : Art3233) : anwendbarNach3233 .wortlaut a = anwendbarNach3233 .rechtsprechung2002 a := by
  cases a <;> rfl

/-- § 32: Berichtspflicht nur mit Geschäft nach § 25 Abs 4. -/
theorem berichtspflicht32_beispiele :
    berichtspflicht32 .obligatorisch true = .besteht ∧ berichtspflicht32 .fakultativ true = .offen ∧
    berichtspflicht32 .obligatorisch false = .nichtGeregelt := by decide

/-- § 32 (Zeitpunkt): Geschäft am 3. 3. 2027, Generalversammlungen am 10. 5. und 20. 11. 2027: im Mai `ja`, im November `nein`. Gibt es am 3. 3. eine Versammlung, ist sie `ja` und die im Mai `offen`. Bericht an einem Tag ohne Versammlung oder vor dem Geschäft: `none`. -/
theorem bericht32_naechste :
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 5 10) [tag30k 2027 5 10, tag30k 2027 11 20] = some .ja ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 11 20) [tag30k 2027 5 10, tag30k 2027 11 20] = some .nein ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 3 3) [tag30k 2027 3 3, tag30k 2027 5 10, tag30k 2027 11 20] = some .ja ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 5 10) [tag30k 2027 3 3, tag30k 2027 5 10, tag30k 2027 11 20] = some .offen ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 11 20) [tag30k 2027 3 3, tag30k 2027 5 10, tag30k 2027 11 20] = some .nein ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 5 11) [tag30k 2027 5 10] = none ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 1 10) [tag30k 2027 1 10, tag30k 2027 5 10] = none ∧
    berichtRechtzeitig32 (tag30k 2027 3 3) (tag30k 2027 3 4) [tag30k 2027 3 4] = some .ja := by decide

/-- § 33 Abs 1: Mitglied des obligatorischen Aufsichtsrats `besteht`, des fakultativen `offen`; Stellvertreter zusätzlich nach der Wertung zu § 27; andere nicht geregelt. -/
theorem anwendbar33_beispiele :
    anwendbar33 (.mitglied .obligatorisch) = .besteht ∧ anwendbar33 (.mitglied .fakultativ) = .offen ∧
    anwendbar33 (.stellvertreter .obligatorisch .ja) = .besteht ∧ anwendbar33 (.stellvertreter .obligatorisch .nein) = .nichtGeregelt ∧
    anwendbar33 (.stellvertreter .obligatorisch .offen) = .offen ∧ anwendbar33 (.stellvertreter .fakultativ .ja) = .offen ∧
    anwendbar33 (.stellvertreter .fakultativ .nein) = .nichtGeregelt ∧ anwendbar33 .andere = .nichtGeregelt := by decide

/-- § 33 Abs 1 mit § 25 Abs 1a, Abgleich mit `Organe.sorgfalt`: Mit denselben drei Tatsachen und offener Wertung nach Abs 1 stimmt das Modul für alle Eingaben mit `Organe.sorgfalt` überein: jedenfalls sorgfaltsgemäß ergibt `ja`, sonst `offen`. -/
theorem sorgfalt33_abgleich_organe (s i w : Bool) :
    sorgfaltsgemaess33 true (Wertung.ofBool s) (Wertung.ofBool i) (Wertung.ofBool w) .offen =
      (match Organe.sorgfalt (.unternehmerischeEntscheidung s i w) with
       | .jedenfallsSorgfaltsgemaess => .ja
       | _ => .offen) := by
  cases s <;> cases i <;> cases w <;> decide

/-- § 33 Abs 1 mit § 25 Abs 1 und 1a, Abgleich mit dem Modul zu § 25: Der Sorgfaltsmaßstab für Aufsichtsratsmitglieder ist für alle Eingaben derselbe wie `Haftung25.sorgfaltsgemaess25` für Geschäftsführer. -/
theorem sorgfalt33_wie_sorgfalt25 (u : Bool) (a b c n : Wertung) :
    sorgfaltsgemaess33 u a b c n = Haftung25.sorgfaltsgemaess25 u a b c n := by
  cases u <;> cases a <;> cases b <;> cases c <;> cases n <;> decide

/-- § 33 Abs 1 mit § 25 Abs 1a, drittes Merkmal: Darf das Mitglied nicht annehmen, zum Wohle der Gesellschaft zu handeln, gibt der Hafen nichts (`offen` nach Abs 1); ebenso `Organe.sorgfalt` seit der Angleichung im Review zu Paket 2. -/
theorem sorgfalt33_ohne_wohl_wie_organe :
    sorgfaltsgemaess33 true .nein .ja .nein .offen = .offen ∧
    Organe.sorgfalt (.unternehmerischeEntscheidung false true false) = .offenNachAbs1 := by decide

/-- § 33 Abs 1 mit § 25 Abs 1a: Der Hafen macht ein Ergebnis nie schlechter: Ist die Wertung nach Abs 1 `ja`, bleibt sie `ja`; ohne unternehmerische Entscheidung zählt nur Abs 1. -/
theorem sorgfalt33_hafen (a b c n : Wertung) :
    sorgfaltsgemaess33 true a b c .ja = .ja ∧ sorgfaltsgemaess33 false a b c n = n := by
  cases a <;> cases b <;> cases c <;> cases n <;> decide

/-- § 33 Abs 1 mit RS0116166: Bei der Interessenwahrung haftet nach der Rechtsprechung nur die eklatante Überschreitung; nach dem Wortlaut jede Verletzung. Bei anderen Pflichten kein Unterschied. -/
theorem verletzung33_wortlaut_und_rechtsprechung :
    haftbareVerletzung33 false .interessenwahrung .nein .nein = .ja ∧
    haftbareVerletzung33 true .interessenwahrung .nein .nein = .nein ∧
    haftbareVerletzung33 true .interessenwahrung .nein .ja = .ja ∧
    haftbareVerletzung33 true .interessenwahrung .ja .ja = .nein ∧
    haftbareVerletzung33 true .andere .nein .nein = .ja ∧
    haftbareVerletzung33 true .interessenwahrung .offen .ja = .offen := by decide

/-- § 33 Abs 1 mit § 25 Abs 2: Ersatzpflicht nur mit Anwendbarkeit, Verletzung und Schaden. -/
theorem ersatz33_beispiele :
    ersatzpflicht33 (.mitglied .obligatorisch) .ja .ja = .besteht ∧
    ersatzpflicht33 (.mitglied .fakultativ) .ja .ja = .offen ∧
    ersatzpflicht33 (.mitglied .obligatorisch) .nein .ja = .nichtGeregelt ∧
    ersatzpflicht33 (.mitglied .obligatorisch) .ja .offen = .offen ∧
    ersatzpflicht33 .andere .ja .ja = .nichtGeregelt ∧
    ersatzpflicht33 (.mitglied .fakultativ) .nein .nein = .nichtGeregelt := by decide

/-- `beide33`: ausgeschlossen schlägt alles, ‚nicht geregelt‘ schlägt offen. -/
theorem beide33_beispiele :
    beide33 .ausgeschlossen .offen = .ausgeschlossen ∧ beide33 .offen .ausgeschlossen = .ausgeschlossen ∧
    beide33 .nichtGeregelt .offen = .nichtGeregelt ∧ beide33 .offen .nichtGeregelt = .nichtGeregelt ∧
    beide33 .ausgeschlossen .nichtGeregelt = .ausgeschlossen ∧ beide33 .offen .offen = .offen ∧ beide33 .besteht .nichtGeregelt = .nichtGeregelt ∧
    beide33 .besteht .besteht = .besteht ∧ beide33 .besteht .offen = .offen := by decide

/-- `beide33` hängt nicht von der Reihenfolge ab. -/
theorem beide33_symmetrisch (a b : Ausgang) : beide33 a b = beide33 b a := by
  cases a <;> cases b <;> decide

/-- § 33 Abs 1 mit § 25 Abs 4: Geschäft ohne vorherige Zustimmung und Schaden nach der Wertung der sinngemäßen Anwendung; mit Zustimmung nicht geregelt. -/
theorem geschaeft33_beispiele :
    haftungAusGeschaeft33 .ja true false .ja = .besteht ∧ haftungAusGeschaeft33 .offen true false .ja = .offen ∧
    haftungAusGeschaeft33 .ja true true .ja = .nichtGeregelt ∧ haftungAusGeschaeft33 .ja false false .ja = .nichtGeregelt ∧
    haftungAusGeschaeft33 .nein true false .ja = .nichtGeregelt := by decide

/-- § 33 Abs 1 mit § 25 Abs 6, Werktag: Beginn 10. 3. 2021, Ende Dienstag 10. 3. 2026; Klage am 10. 3. `ja`, am 11. 3. `nein` ohne, `offen` mit möglicher Vorsatzstraftat; eine Klage am Tag des Beginns ist rechtzeitig, eine davor unmöglich. -/
theorem verjaehrung33_werktag :
    verjaehrungsende33 kalender2026 (tag30k 2021 3 10) = .am (tagNr 2026 3 10) ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 3 10) (tag30k 2026 3 10) .nein = some .ja ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 3 10) (tag30k 2026 3 11) .nein = some .nein ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 3 10) (tag30k 2026 3 11) .ja = some .offen ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 3 10) (tag30k 2021 3 9) .nein = none ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 3 10) (tag30k 2021 3 10) .nein = some .ja := by decide

/-- § 33 Abs 1 mit § 25 Abs 6, freie Tage: Beginn 25. 12. 2021, rechnerisches Ende Christtag (Freitag) 25. 12. 2026, Stefanitag (Samstag), Sonntag: Ende in beiden Rahmen Montag 28. 12. Beginn 28. 11. 2021: rechnerisches Ende Samstag 28. 11. 2026; nach § 903 Satz 3 ABGB bleibt es der Samstag, nach Art 5 EuFrÜb Montag 30. 11.: Klage am 28. 11. rechtzeitig, am 30. 11. `offen`, am 1. 12. nicht mehr. -/
theorem verjaehrung33_freie_tage :
    verjaehrungsende33 kalender2026 (tag30k 2021 12 25) = .am (tagNr 2026 12 28) ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 12 25) (tag30k 2026 12 28) .nein = some .ja ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 12 25) (tag30k 2026 12 29) .nein = some .nein ∧
    verjaehrungsende33 kalender2026 (tag30k 2021 11 28) = .offen (tagNr 2026 11 28) (tagNr 2026 11 30) ∧
    Haftung25.fuenfJahreAbNach25 .abgb903 kalender2026 (tag30k 2021 11 28) = .am (tagNr 2026 11 28) ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 11 28) (tag30k 2026 11 28) .nein = some .ja ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 11 28) (tag30k 2026 11 30) .nein = some .offen ∧
    klageRechtzeitig33 kalender2026 (tag30k 2021 11 28) (tag30k 2026 12 1) .nein = some .nein := by decide

/-- § 33 Abs 1 mit § 25 Abs 6, Karfreitag (`argKalender`, Karfreitag offen): Beginn 2. 4. 2021, Ende Donnerstag 2. 4. 2026 (Ostern 2026 ist der 5. 4.); Beginn 3. 4. 2021, Ende Karfreitag 3. 4. 2026: ob er frei ist, ist offen, darum offen zwischen Freitag und Dienstag 7. 4. (Samstag, Sonntag, Ostermontag). Beginn 6. 4. 2018: Die Frist lief im Frühjahr 2020, die 40 Tage nach § 2 1. COVID-19-JuBG sind nicht eingerechnet, Ende 16. 5. 2023. -/
theorem verjaehrung33_karfreitag :
    verjaehrungsende33 argKalender (tag30k 2021 4 2) = .am (tagNr 2026 4 2) ∧
    verjaehrungsende33 argKalender (tag30k 2021 4 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    klageRechtzeitig33 argKalender (tag30k 2021 4 3) (tag30k 2026 4 3) .nein = some .ja ∧
    klageRechtzeitig33 argKalender (tag30k 2021 4 3) (tag30k 2026 4 7) .nein = some .offen ∧
    klageRechtzeitig33 argKalender (tag30k 2021 4 3) (tag30k 2026 4 8) .nein = some .nein ∧
    klageRechtzeitig33 argKalender (tag30k 2021 4 3) (tag30k 2026 4 8) .ja = some .offen ∧
    verjaehrungsende33 argKalender (tag30k 2018 4 6) = .am (tagNr 2023 5 16) := by decide +kernel

/-- § 33 Abs 2: Beide ersatzpflichtig für denselben Schaden: `besteht`; eine Pflicht offen: `offen`; ein Teil nicht ersatzpflichtig: nicht geregelt. -/
theorem ungeteilteHand33_beispiele :
    ungeteilteHand33 .besteht .besteht .ja = .besteht ∧ ungeteilteHand33 .offen .besteht .ja = .offen ∧
    ungeteilteHand33 .besteht .nichtGeregelt .ja = .nichtGeregelt ∧ ungeteilteHand33 .besteht .besteht .nein = .nichtGeregelt ∧
    ungeteilteHand33 .ausgeschlossen .besteht .ja = .nichtGeregelt ∧ ungeteilteHand33 .besteht .besteht .offen = .offen := by decide

/-- § 33 Abs 2 (Rechnung): Schaden 100 000, Zahlung 30 000 durch das Aufsichtsratsmitglied und 50 000 durch den Geschäftsführer: Rest 20 000; mehr gezahlt als geschuldet: `none`. -/
theorem restschuld33_beispiele :
    restschuld33 100000 [(.aufsichtsratsmitglied, 30000), (.geschaeftsfuehrer, 50000)] = some 20000 ∧
    restschuld33 100000 [(.geschaeftsfuehrer, 100000)] = some 0 ∧
    restschuld33 100000 [(.geschaeftsfuehrer, 100001)] = none := by decide

/-- § 33 Abs 2: Wer zahlt, ist für den Rest gleich (zur ungeteilten Hand). -/
theorem zahler_gleich33 (schaden betrag : Nat) (rest : List (Zahler33 × Nat)) :
    restschuld33 schaden ((.aufsichtsratsmitglied, betrag) :: rest) = restschuld33 schaden ((.geschaeftsfuehrer, betrag) :: rest) := by
  simp [restschuld33]

end AustrianLawLean.GmbHG.Aufsichtsrat30k
