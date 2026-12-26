# ArbVG, Paket 8: Nachtrag zu den älteren Modulen (26. Dezember 2026)

Ziel: Jede Stelle des ArbVG ist gerechnet oder mit Grund als nicht modelliert genannt.

## Abdeckung

Befehl: `python3 tools/stellen.py --bericht --paragraphen ArbVG 1-272`

| | Stellen ohne Nennung |
| --- | --- |
| vorher | 278 von 2137 |
| nachher | 3 von 2137 |

Die drei verbleibenden sind Schlussteile (§ 230 Abs 1 und 2, § 243 Abs 1). Sie sind über die Marken an ihrem Absatz zugeordnet; die Suche des Berichts
erkennt das Wort „Schlussteil“ nicht. `python3 tools/stellen.py --streng`: 0 Fehler, 16 Warnungen (alle BAO, schon vorher).

## Was dazukam

* Neue Module: `ArbVG.Betriebsvereinbarung97` (§§ 31, 32, 96 bis 97), `ArbVG.Kuendigungsschutz105` (§§ 105, 106), `ArbVG.Betriebsratsmandat115`
  (§§ 115, 117, 120), `ArbVG.OrganBildung40` (§§ 40, 49, 123), `ArbVG.Wahlvorbereitung55` (§§ 52, 53, 55, 61), `ArbVG.Informationsrechte91`
  (§§ 91, 92, 98, 99, 101, 108, 109).
* Marken in den älteren Modulen; ihre Köpfe nennen die Gesetzesnummer jetzt in Code-Schrift, sonst zählen Marken nicht.
* Kurze Nennungen in `SeEntsendung217`, `SeVereinbarung228`, `SeBetriebsrat232` (dort war schon gerechnet).
* Fragen: Sozialplan bei Schließung, Anfechtung einer Entlassung mit Zustimmung des Betriebsrats, Kündigungsschutz im höheren Alter.

## Geänderte Ergebnisse

| Modul | vorher | nachher | Bestimmung |
| --- | --- | --- | --- |
| `ArbVG.Betriebsvereinbarung.zustimmungsbedarf` | Akkord- und Prämienlöhne bei Heimarbeit ohne Kollektivvertrag: nicht ersetzbare Zustimmung; die Ausnahme ließ sich nicht angeben. | Neue Eingabe `heimarbeitsentgelt`; dann keine Zustimmung nach dieser Ziffer. | § 96 Abs 1 Z 4 ArbVG |
| `ArbVG.Mitwirkung.betriebsaenderung` | Außer bei der Verlegung nur mit der Wertung zum Ausmaß. | Ausmaß nur bei Z 6. | § 109 Abs 1 ArbVG |
| `ArbVG.Wahlrecht.wahlbar` | Funktionäre der Berufsvereinigung ohne Arbeitnehmereigenschaft: `nein`. | Neue Eingabe `funktionaerNachAbs4`. | § 53 Abs 4 ArbVG |

## Lesarten und Grenzen

* § 105 Abs 3b letzter Satz: Für Einstellungen bis 30. Juni 2017 gilt die Vorfassung (§ 272 Abs 31), für spätere die geltende. Ob „Dies gilt nicht“
  auch Satz 1 meint, ist unklar (`offen`, wenn die Lesarten abweichen; die weite Lesart der Zusatzbegründung des OLG Linz rechnet
  `personBeiAlterNachOlgLinz`). Kündigungen vor dem 1. Juli 2017 werden nicht gerechnet.
* § 105 Abs 4a: Er nennt nur die Klage des Arbeitnehmers beim örtlich unzuständigen Gericht; sonst `offen`, außer die Frist ist schon versäumt.
* § 106 Abs 2 Satz 2: Die Zustimmung des Betriebsrats wirkt nur gegen die Sozialwidrigkeit.
* § 120 Abs 4 Z 2: Ist die Kandidatur schon vor Bestellung des Wahlvorstands offenkundig, beginnt der Schutz mit der Bestellung.
* §§ 108 Abs 3, 55: Fristen mit §§ 32, 33 AVG (§ 169 ArbVG). Die Drei-Monats-Grenze des § 61 Abs 2 wird nicht verschoben (wie beim
  Zentralbetriebsrat); die Monatsfrist des § 31 Abs 7 ist in beiden Lesarten gerechnet.
* §§ 92 Abs 2, 108 Abs 2: Ob die erhebliche Auswirkung auch für Betriebsänderungen verlangt ist, ist offen, wenn die Lesarten abweichen.
* § 97 Abs 1 Z 16: Die Einschränkungen »nicht nur für einzelne« und »nicht unter § 96 Abs 1 Z 4« werden auf Prämien und Entgelte bezogen.
* § 53 Abs 4: Das Alter des Abs 1 Z 1 gilt auch für Funktionäre.
* Übergangsrecht: §§ 61 (Abs 30), 105 (Abs 31), 97 Abs 1 Z 27 (Abs 36, 39), 108 Abs 5 (Abs 41) des § 272 und § 170 Abs 1.
* Inhalt, den ein Verweis regelt (§ 40 Abs 4b bis 4e, § 99 Abs 5 Satz 4 und andere), ist mit Grund als nicht modelliert markiert.

## Rechtsprechung

RIS-Justiz, Normsuche (nur Rechtssätze), etwa 24 Abrufe: »ArbVG §105 Abs3b« 1 Treffer (RS0132898, gelesen; ergeht zur Fassung BGBl I 2010/101);
»ArbVG §105 Abs3a« 0; »ArbVG §105 Abs4a« 0; »ArbVG §31 Abs7« 1 (RS0129992, gelesen); »ArbVG §49 Abs3« 0; »ArbVG §97 Abs4« 0;
»ArbVG §117« 12 (zumeist Entgelt, nicht modelliert); »ArbVG §109 Abs3« 2 (nicht gelesen); »ArbVG §115 Abs4« 5 (RS0051257, RS0051253 gelesen);
»ArbVG §106« 27 Zeilen (Texte nicht gelesen). Aus ungelesenen Treffern ist nichts übernommen. Beim Nachbessern dazu:
17 Rechtssätze zu § 109, die Vorfassung des § 105, eine Entscheidungstextsuche zu § 105 Abs 3b (13 Treffer) und drei Entscheidungen des OLG Linz.

## Prüfung

* `lake build --wfail` der geänderten Module samt direkten Aufrufern: fehlerfrei. Kein Gate, kein Vollbau.
* Mutation (`-j 1`): neue Module und `zustimmungsbedarf`. Fehlende Beispiele wurden ergänzt; dabei fiel auf, dass die Enthebung der Rechnungsprüfer
  als geheime Abstimmung fehlte (vor der Veröffentlichung behoben). Übrig sind gleichwertige Mutanten: vertauschte Argumente bei „früherer Tag“ und bei
  `fristEndeTage` (Summe), und die Schwelle vier Mandate in `externeZulaessig`, die aus der Dreiviertelregel folgt. `Informationsrechte91`: 113 von 113
  gültigen Mutanten getötet.
* Nach dem Review: die Ergebnisse der erneuten Mutation stehen in der Erledigung der Review-Datei.
* `module_erzeugen.py --pruefen`, `hinweise.py --nur-fehler` (0), `kernlogik.py`, `hash_gate.py`, `check_sources.sh --ohne-tests`, `test_ris.py`,
  `test_gesetze.py`, alle `test_uebersicht_*.py`: bestanden. `zitate_gate.py` meldet ein Fehlzitat in `Grundlagen/FristendeWerktag.lean`, eine hier
  nicht geänderte Datei.

## Wortvergleich: neue Funktionen

| Funktion | Stelle | tragende Worte (Anfang der Stelle) | Was die Funktion beantwortet |
| --- | --- | --- | --- |
| `Betriebsvereinbarung97.bestimmungVerbindlich` | p31/abs1 | „Die Bestimmungen der Betriebsvereinbarung sind, soweit sie nicht die Rechtsbeziehungen zwischen den Vertragsparteien regeln, …“ | Ist eine Bestimmung der Betriebsvereinbarung am Tag `tag` unmittelbar rechtsverbindlich? |
| `Betriebsvereinbarung97.geltungFuerPerson` | p31/abs2 | „Betriebsvereinbarungen gelten für Heimarbeiter nur, wenn und insoweit diese ausdrücklich in den Geltungsbereich der …“ | Gilt die Betriebsvereinbarung für diese Person? |
| `Betriebsvereinbarung97.geltungNachUmstrukturierung` | p31/abs4, p31/abs5, p31/abs6, p31/abs7/satz1 | „Die Geltung von Betriebsvereinbarungen wird durch den Übergang des Betriebes auf einen anderen Betriebsinhaber …“ / „Die Geltung von Betriebsvereinbarungen bleibt für Betriebsteile unberührt, die rechtlich verselbständigt werden.“ | Bleibt die Betriebsvereinbarung für diese Angelegenheit bestehen? |
| `Betriebsvereinbarung97.kuendigungNachAufnahme` | p31/abs7/satz2 | „Betriebsvereinbarungen im Sinne des § 97 Abs. 1 Z 18, Z 18a oder Z …“ | Kann der Inhaber des aufnehmenden Betriebs kündigen, und wann wirkt das? Weichen die Lesarten der Monatsfrist ab, `offen`. |
| `Betriebsvereinbarung97.kuendigungWirktFuer` | p97/abs4 | „Die Kündigung von Betriebsvereinbarungen gemäß Abs. 1 Z 18a oder 18b ist nur hinsichtlich …“ | Wirkt die Kündigung für dieses Arbeitsverhältnis? |
| `Betriebsvereinbarung97.nachwirktFuer` | p32/abs3/satz2 | „Ist eine Betriebsvereinbarung durch Kündigung erloschen, so bleiben ihre Rechtswirkungen für Arbeitsverhältnisse, die unmittelbar …“ | Wirkt die gekündigte Vereinbarung für dieses Arbeitsverhältnis noch nach? |
| `Betriebsvereinbarung97.nachteiligeAbredeZulaessig` | p32/abs3/satz3 | „Eine solche Einzelvereinbarung kann zum Nachteil des Arbeitnehmers im Falle der Kündigung einer Betriebsvereinbarung …“ | Darf die nachteilige Einzelvereinbarung am Tag `abschluss` geschlossen werden? |
| `Betriebsvereinbarung97.offenNachErloeschen` | p32/abs4/satz1, p32/abs4/satz2 | „Die Beendigung der Betriebsvereinbarung ist entsprechend der Vorschrift des § 30 Abs. 1 im …“ / „Der Betriebsinhaber hat die im § 30 Abs. 3 genannten Stellen vom Erlöschen der …“ | Was ist nach dem Erlöschen noch zu tun? |
| `Betriebsvereinbarung97.zustimmungMit96` | p96a/abs3 | „Durch die Abs. 1 und 2 werden die sich aus § 96 ergebenden Zustimmungsrechte …“ | Ein Datensystem, das zugleich eine die Menschenwürde berührende Kontrolle ist, braucht die nicht ersetzbare Zustimmung nach § 96 (die Abs 1 und 2 des § 96a lassen sie unberührt). |
| `Betriebsvereinbarung97.sorteNach97` | p97/abs1, p96a/abs2/satz2 | „Im übrigen gelten §§ 32 Abs. 2 und 97 Abs. 2 sinngemäß.“ | Z 1 bis 6a und Z 24 mit einer Maßnahme des § 96a: erzwingbar, soweit weder Kollektivvertrag noch Satzung regelt; Z 24 sonst nach § 96; die übrigen fakultativ. |
| `Betriebsvereinbarung97.schlichtungsstelleEntscheidet` | p97/abs2, p109/abs3/satz3 | „Kommt in den in Abs. 1 Z 1 bis 6 und 6a bezeichneten Angelegenheiten …“ / „Kommt zwischen Betriebsinhaber und Betriebsrat über den Abschluß, die Abänderung oder Aufhebung einer solchen …“ | Nur in Angelegenheiten, für die das Gesetz sie zulässt (`zulaessigeAngelegenheit`), wenn keine Einigung zustande kommt, soweit weder Kollektivvertrag noch Satzung regelt und auf Antrag eines Streitteils. |
| `Betriebsvereinbarung97.gegenstandZulaessig97` | p97/abs3 | „In Betrieben, in denen dauernd nicht mehr als 50 Arbeitnehmer beschäftigt werden, ist die …“ | Z 4 ab 20 nach § 109 Abs 3, Z 7 ab 51; Z 16: Prämien und Entgelte nicht für einzelne und nicht unter § 96 Abs 1 Z 4, Gewinnbeteiligung ohne diese Bedingungen. |
| `Kuendigungsschutz105.beratungGeschuldet` | p105/abs2/satz1 | „Der Betriebsinhaber hat auf Verlangen des Betriebsrates mit diesem innerhalb der Frist zur Stellungnahme …“ | Ist über die Kündigung zu beraten? |
| `Kuendigungsschutz105.personBeiNachtschwerarbeit` | p105/abs3a | „Umstände gemäß Abs. 3 Z 2 lit. a, die ihre Ursache in einer langjährigen …“ | Dürfen Umstände in der Person zur Rechtfertigung herangezogen werden, soweit sie an sich tragen? |
| `Kuendigungsschutz105.personBeiAlter` | p105/abs3b/satz1 | „Umstände gemäß Abs. 3 Z 2 lit. a, die ihre Ursache in einem höheren …“ | Rechtfertigen die Umstände in der Person, wenn sie auch vom höheren Alter kommen (je nach Einstellungstag alte oder neue Ausnahme)? |
| `Kuendigungsschutz105.beruecksichtigungAlter` | p105/abs3b/satz2, p105/abs3b/satz3 | „Bei älteren Arbeitnehmern sind sowohl bei der Prüfung, ob eine Kündigung sozial ungerechtfertigt ist, …“ / „Dies gilt nicht für Arbeitnehmer, die zum Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet …“ | Wie werden lange Beschäftigung und Wiedereingliederungsschwierigkeiten gewichtet? |
| `Kuendigungsschutz105.verstaendigungVomAusspruchOffen` | p105/abs4/satz1 | „Der Betriebsinhaber hat den Betriebsrat vom Ausspruch der Kündigung zu verständigen.“ | Steht die Verständigung des Betriebsrats vom Ausspruch der Kündigung noch aus? |
| `Kuendigungsschutz105.klagsruecknahmeWirkt` | p105/abs4/satz5 | „Nimmt der Betriebsrat die Anfechtungsklage ohne Zustimmung des gekündigten Arbeitnehmers zurück, so tritt die …“ | Wirkt die Rücknahme der Klage des Betriebsrats am Tag `heute`? |
| `Kuendigungsschutz105.rechtzeitigBeiGericht` | p105/abs4a, p107/t1/satz2 | „Bringt der Arbeitnehmer die Anfechtungsklage innerhalb offener Frist bei einem örtlich unzuständigen Gericht ein, …“ / „§ 105 Abs. 4a ist anzuwenden.“ | Ist die bei diesem Gericht eingebrachte Klage rechtzeitig? |
| `Kuendigungsschutz105.entlassungPflichtOffen` | p106/abs1 | „Der Betriebsinhaber hat den Betriebsrat von jeder Entlassung eines Arbeitnehmers unverzüglich zu verständigen und …“ | Ist eine Pflicht offen oder versäumt: unverzügliche Verständigung, Beratung auf Verlangen binnen drei Arbeitstagen? |
| `Kuendigungsschutz105.entlassungAnfechtbar` | p106/abs2/satz1, p106/abs2/satz2 | „Die Entlassung kann beim Gericht angefochten werden, wenn ein Anfechtungsgrund im Sinne des § …“ / „Die Entlassung kann nicht angefochten werden, wenn ein Anfechtungsgrund im Sinne des § 105 …“ | Ist die Entlassung anfechtbar? |
| `Betriebsratsmandat115.barauslagenErsatz` | p115/abs1/satz2 | „Für erwachsene Barauslagen gebührt den Mitgliedern des Betriebsrates Ersatz aus dem Betriebsratsfonds.“ | Wieviel Ersatz gebührt aus dem Betriebsratsfonds? |
| `Betriebsratsmandat115.weisungBindend` | p115/abs2/satz1 | „Die Mitglieder des Betriebsrates sind bei Ausübung ihrer Tätigkeit an keinerlei Weisungen gebunden.“ | Bindet eine Weisung? |
| `Betriebsratsmandat115.verantwortlichGegenueber` | p115/abs2/satz2 | „Sie sind nur der Betriebs(Gruppen)versammlung verantwortlich.“ | Sind die Mitglieder dieser Stelle verantwortlich? |
| `Betriebsratsmandat115.verbotenNach115` | p115/abs3/satz1, p115/abs3/satz2 | „Die Mitglieder des Betriebsrates dürfen in der Ausübung ihrer Tätigkeit nicht beschränkt und wegen …“ / „Das Beschränkungs- und Benachteiligungsverbot gilt auch hinsichtlich der Versetzung eines Betriebsratsmitgliedes.“ | Verbietet § 115 Abs 3 die Maßnahme? |
| `Betriebsratsmandat115.verschwiegenheitNach115` | p115/abs4/satz1, p115/abs4/satz2, p55/abs1/satz2 | „Die Mitglieder und Ersatzmitglieder des Betriebsrates sind verpflichtet, über alle in Ausübung ihres Amtes …“ / „Werden im Zuge der Mitwirkung in personellen Angelegenheiten Mitgliedern des Betriebsrates persönliche Verhältnisse oder …“ | Besteht Verschwiegenheitspflicht nach § 115 Abs 4, mit der Abwägung nach RS0051257? |
| `Betriebsratsmandat115.zentralbetriebsratFreistellung` | p117/abs3/satz1 | „Sind in Betrieben eines Unternehmens, in denen eine Freistellung von Betriebsratsmitgliedern gemäß Abs. 1 …“ | Ist ein Mitglied des Zentralbetriebsrats freizustellen? |
| `Betriebsratsmandat115.konzernFreistellung` | p117/abs5/satz1 | „Sind in einem Konzern im Sinne des § 15 des Aktiengesetzes 1965 oder des …“ | Kann die Konzernvertretung eine Freistellung beschließen? |
| `Betriebsratsmandat115.uebermittlungOffen` | p117/abs5/satz2 | „Der Beschluß der Konzernvertretung und der Freistellungsantrag des Betriebsrates (Zentralbetriebsrates) sind der Konzernleitung und …“ | Wem fehlen Beschluss und Antrag noch? |
| `Betriebsratsmandat115.freistellungBleibtNachVerselbstaendigung` | p117/abs6/satz1, p117/abs6/satz2 | „Sinkt im Zuge einer rechtlichen Verselbständigung (§ 62b) die Anzahl der Arbeitnehmer unter die …“ / „Die Freistellung endet jedoch, wenn ein Betriebsratsmitglied gemäß Abs. 5 freigestellt wird.“ | Bleibt die Freistellung am Tag `heute` aufrecht, obwohl die Zahl nach der Verselbständigung zu niedrig ist? |
| `Betriebsratsmandat115.wahlschutzBeginn` | p120/abs4/satz1, p120/abs4/z2/satz1, p120/abs4/z2/satz2 | „Die §§ 120 bis 122 gelten sinngemäß für“ / „Mitglieder von Wahlvorständen und Wahlwerber vom Zeitpunkt ihrer Bestellung bzw. Bewerbung bis zum Ablauf …“ | Beginn des Schutzes: beim Wahlvorstand mit der Bestellung, beim Wahlwerber, sobald nach der Bestellung des Wahlvorstands die Absicht offenkundig wird. |
| `Betriebsratsmandat115.wahlschutzEnde` | p120/abs4/z2/satz3 | „Scheint der Wahlwerber auf keinem Wahlvorschlag auf, so endet sein Kündigungs- und Entlassungsschutz bereits …“ | Letzter Tag des Schutzes: Ende der Anfechtungsfrist der Wahl; wer auf keinem Wahlvorschlag steht, nur bis zum Ende der Einreichungsfrist. |
| `Betriebsratsmandat115.schutzNachWeiterfuehrung` | p120/abs4/z3 | „Mitglieder eines Betriebsrates, der nach Beendigung seiner Tätigkeitsdauer die Geschäfte weiterführt (§ 61 Abs. …“ | Letzter Tag des Schutzes eines Mitglieds, das die Geschäfte nach § 61 Abs 2 weiterführt: drei Monate nach Ende dieser Tätigkeit. |
| `OrganBildung40.betriebsOrgane` | p40/abs2/satz1, p40/abs2/z1, p40/abs2/z2, p40/abs2/z3, p40/abs2/z4, p40/abs2/z5, p40/abs2/z6, p40/abs3/satz1, p40/abs3/z1, p40/abs3/z2, p40/abs3/z3, p40/abs3/z4 | „Erfüllt sowohl die Gruppe der Arbeiter als auch die Gruppe der Angestellten (§ 41 …“ / „Die Betriebshauptversammlung;“ | Welche Organe sind im Betrieb zu bilden? |
| `OrganBildung40.unternehmensOrgane` | p40/abs4/satz1, p40/abs4/z1, p40/abs4/z2, p40/abs4/z3, p40/abs4/z4 | „Wenn ein Unternehmen mehrere Betriebe umfaßt, die eine wirtschaftliche Einheit bilden und vom Unternehmen …“ / „Der Wahlvorstand für die Zentralbetriebsratswahl;“ | Sind Unternehmensorgane zu bilden? |
| `OrganBildung40.jugendBetriebsOrgane` | p123/abs1/z1, p123/abs1/z2, p123/abs1/z3 | „Die Jugendversammlung;“ / „der Wahlvorstand für die Wahl des Jugendvertrauensrates;“ | Welche Jugendorgane sind im Betrieb zu bilden? |
| `OrganBildung40.jugendUnternehmensOrgane` | p123/abs2/satz1, p123/abs2/z1, p123/abs2/z2, p123/abs2/z3 | „Umfaßt ein Unternehmen mehrere Betriebe, die eine wirtschaftliche Einheit bilden und vom Unternehmen zentral …“ / „Der Wahlvorstand für die Wahl des Zentraljugendvertrauensrates;“ | Welche Jugendorgane sind auf Unternehmensebene zu bilden? |
| `OrganBildung40.beschlussfaehig` | p49/abs2/satz1, p49/abs3/satz1, p49/abs3/satz2, p49/abs3/satz3, p49/abs3/satz4 | „Zur Beschlußfassung ist die Anwesenheit von mindestens der Hälfte der stimmberechtigten Arbeitnehmer erforderlich.“ / „Ist bei Beginn der Betriebsversammlung weniger als die Hälfte der stimmberechtigten Arbeitnehmer anwesend, so …“ | Ist die Versammlung beschlussfähig? |
| `OrganBildung40.angenommen` | p49/abs2/satz2, p49/abs2/satz3, p49/abs2/satz4 | „Die Beschlüsse werden mit einfacher Mehrheit der abgegebenen Stimmen gefaßt.“ / „Beschlüsse über die Enthebung des Betriebsrates (§ 42 Abs. 1 Z 4) oder eines …“ | Ist der Beschluss angenommen? |
| `OrganBildung40.geheim` | p49/abs2/satz5 | „Abstimmungen über die Bildung eines gemeinsamen Betriebsrates im Sinne des § 40 Abs. 3 …“ | Ist geheim abzustimmen? |
| `Wahlvorbereitung55.externeZulaessig` | p53/abs4/satz1, p53/abs4/satz2, p53/abs4/satz3 | „Sind mindestens vier Betriebsratsmitglieder zu wählen, sind auch Vorstandsmitglieder und Angestellte einer zuständigen freiwilligen …“ / „Mindestens drei Viertel der Betriebsratsmitglieder müssen Arbeitnehmer des Betriebes sein.“ | Ist die Zahl `externe` von Funktionären der Berufsvereinigung im Betriebsrat zulässig? |
| `Wahlvorbereitung55.saisonbetrieb` | p53/abs6 | „Als Saisonbetriebe gelten Betriebe, die ihrer Art nach nur zu bestimmten Jahreszeiten arbeiten oder …“ | Ist es ein Saisonbetrieb? |
| `Wahlvorbereitung55.gruppeGenuegt` | p52/abs2 | „Werden getrennte Betriebsräte gewählt, ist für die Wahlberechtigung Gruppenzugehörigkeit (§ 41 Abs. 2 bis …“ | Gehört die Person bei getrennten Betriebsräten zur wählenden Gruppe? |
| `Wahlvorbereitung55.wahlDurchfuehrenBis` | p55/abs1/satz1 | „Der Wahlvorstand hat nach seiner Bestellung die Wahl unverzüglich vorzubereiten und innerhalb von vier …“ | Letzter Tag, an dem die Wahl durchzuführen ist: vier Wochen nach der Bestellung. |
| `Wahlvorbereitung55.offeneAufgaben` | p55/abs2/satz1, p55/abs2/satz2, p55/abs2/satz3 | „Der Wahlvorstand hat die Wählerliste zu verfassen und sie zur Einsicht der Wahlberechtigten im …“ / „Er hat ferner die Wahl in Form einer Wahlkundmachung auszuschreiben, über die gegen die …“ | Welche Aufgaben sind noch offen? |
| `Wahlvorbereitung55.verzeichnisseVerletzt` | p55/abs3 | „Der Betriebsinhaber hat dem Wahlvorstand die zur Durchführung der Wahl erforderlichen Verzeichnisse der Arbeitnehmer …“ | Schuldet der Betriebsinhaber dem Wahlvorstand die Verzeichnisse noch? |
| `Wahlvorbereitung55.vorschlagEingebracht` | p55/abs4/satz1 | „Die Wahlvorschläge sind schriftlich beim Wahlvorstand einzubringen.“ | Ist der Wahlvorschlag richtig eingebracht? |
| `Wahlvorbereitung55.unterschriftZurueckziehbar` | p55/abs4/satz6 | „Unterschriften unter Wahlvorschlägen können nach Überreichung nicht mehr zurückgezogen werden.“ | Kann eine Unterschrift zurückgezogen werden? |
| `Wahlvorbereitung55.auflegenOffen` | p55/abs4/satz7 | „Der Wahlvorstand hat die zugelassenen Wahlvorschläge zur Einsicht im Betrieb aufzulegen.“ | Sind zugelassene Wahlvorschläge noch im Betrieb aufzulegen? |
| `Wahlvorbereitung55.wahlvorstandZuEntheben` | p55/abs5/satz1 | „Kommt der Wahlvorstand den im Abs. 1 genannten Verpflichtungen binnen acht Wochen nicht oder …“ | Ist der Wahlvorstand zu entheben? |
| `Wahlvorbereitung55.darfNachEnthebungEinberufen` | p55/abs5/satz2 | „In diesem Fall kann jeder Arbeitnehmer des Betriebes, die zuständige freiwillige Berufsvereinigung oder gesetzliche …“ | Darf er die Versammlung nach der Enthebung einberufen? |
| `Wahlvorbereitung55.neuerWahlvorstandOffen` | p55/abs5/satz3 | „Diese hat zugleich einen neuen Wahlvorstand zu bestellen.“ | Hat die einberufene Versammlung noch einen neuen Wahlvorstand zu bestellen? |
| `Wahlvorbereitung55.wahlvorstandFreizeit` | p55/abs1/satz2 | „Für die Mitglieder des Wahlvorstandes gelten die §§ 115 und 116 sinngemäß.“ | Steht einem Mitglied des Wahlvorstands Freizeit unter Fortzahlung des Entgelts zu? |
| `Wahlvorbereitung55.taetigkeitsAblauf` | p61/abs1/satz1 | „Die Tätigkeitsdauer des Betriebsrates beträgt fünf Jahre.“ | Ende der regulären Tätigkeitsdauer: fünf oder vier Jahre, mit der Verlängerung 2020. |
| `Wahlvorbereitung55.taetigkeitsBeginn` | p61/abs1/satz2 | „Sie beginnt mit dem Tage der Konstituierung oder mit Ablauf der Tätigkeitsdauer des früheren …“ | Beginn der Tätigkeitsdauer: die Konstituierung; liegt sie vor dem Ablauf der früheren Tätigkeitsdauer, dieser Ablauf. |
| `Wahlvorbereitung55.fruehererFuehrtWeiter` | p61/abs2/satz1, p61/abs2/satz2 | „Erklärt das Gericht die Wahl eines Betriebsrates auf Grund einer Anfechtung nach § 59 …“ / „Dies gilt nicht, wenn die Tätigkeitsdauer des früheren Betriebsrates gemäß § 62 vorzeitig geendet …“ | Führt der frühere Betriebsrat an diesem Tag weiter? |
| `Wahlvorbereitung55.angefochtenerImAmt` | p61/abs2a/satz1, p61/abs2a/satz3 | „Erklärt ein erstes Urteil eines Gerichts erster Instanz die Wahl eines Betriebsrates auf Grund …“ / „Wird ein neuer Betriebsrat gewählt, so endet die Fortsetzungsbefugnis des Betriebsrates, dessen Wahl angefochten …“ | Setzt der angefochtene Betriebsrat an diesem Tag fort, je nach Ausgang der Klage? |
| `Wahlvorbereitung55.handlungGueltig` | p61/abs3 | „Die nach Beginn der Tätigkeitsdauer (Abs. 1) gesetzten Rechtshandlungen eines Betriebsrates werden in ihrer …“ | Berührt die Aufhebung der Wahl die Handlung? Für nach Beginn gesetzte nicht: Sie ist so gültig wie ohne die Aufhebung. |
| `Informationsrechte91.auskunftGeschuldet` | p91/abs1 | „Der Betriebsinhaber ist verpflichtet, dem Betriebsrat über alle Angelegenheiten, welche die wirtschaftlichen, sozialen, gesundheitlichen …“ | Besteht die Auskunftspflicht über die Angelegenheit? |
| `Informationsrechte91.offeneDatenPflichten` | p91/abs2/satz1, p91/abs2/satz2 | „Der Betriebsinhaber hat dem Betriebsrat Mitteilung zu machen, welche Arten von personenbezogenen Arbeitnehmerdaten er …“ / „Dem Betriebsrat ist auf Verlangen die Überprüfung der Grundlagen für die Verarbeitung und Übermittlung …“ | Was schuldet der Betriebsinhaber noch zu den Datenarten? |
| `Informationsrechte91.einsichtEinzeldaten` | p91/abs2/satz3 | „Sofern sich nicht aus § 89 oder anderen Rechtsvorschriften ein unbeschränktes Einsichtsrecht des Betriebsrates …“ | Darf der Betriebsrat in die Daten eines einzelnen Arbeitnehmers Einsicht nehmen? |
| `Informationsrechte91.pensionskassenBerichtSchuldig` | p91/abs3 | „Wurde eine Betriebsvereinbarung gemäß § 97 Abs. 1 Z 18a abgeschlossen, so hat der …“ | Sind Prüfbericht (oder Kurzfassung) und Rechenschaftsbericht noch zu übermitteln? |
| `Informationsrechte91.beratungsunterlagen` | p92/abs1/satz2 | „Dem Betriebsrat sind auf Verlangen die zur Beratung erforderlichen Unterlagen auszuhändigen.“ | Sind die Beratungsunterlagen auszuhändigen? |
| `Informationsrechte91.informationBeiBeratung` | p92/abs1/satz1 | „Der Betriebsinhaber ist verpflichtet, mit dem Betriebsrat mindestens vierteljährlich und auf Verlangen des Betriebsrates …“ | Ist bei einer Beratung über diese Angelegenheit zu informieren? |
| `Informationsrechte91.vertreterErsuchen` | p92/abs2/satz1 | „Betriebsrat und Betriebsinhaber sind berechtigt, an ihre zuständigen kollektivvertragsfähigen Körperschaften das Ersuchen zu richten, …“ | Dürfen Betriebsrat oder Betriebsinhaber ihre Körperschaft um einen Vertreter ersuchen? |
| `Informationsrechte91.mitteilungFuerBeiziehungOffen` | p92/abs2/satz2 | „Betriebsinhaber und Betriebsrat haben einander gegenseitig rechtzeitig Mitteilung zu machen, um dem anderen Teil …“ | Ist bei einer Beratung nach Satz 1 die Mitteilung an den anderen Teil noch offen? |
| `Informationsrechte91.personalplanungUnterrichtet` | p98/t1 | „Der Betriebsinhaber hat den Betriebsrat über den künftigen Bedarf an Arbeitnehmern und die im …“ | Ist die Unterrichtung über Personalbedarf und in Aussicht genommene personelle Maßnahmen ordnungsgemäß? |
| `Informationsrechte91.einstellungInformationFaellig` | p99/abs2 | „Sobald dem Betriebsinhaber die Zahl der aufzunehmenden Arbeitnehmer, deren geplante Verwendung und die in …“ | Ist der Betriebsrat der Gruppe über die Aufnahmen zu informieren? |
| `Informationsrechte91.fehlendeAngaben` | p99/abs4/satz2 | „Diese Mitteilung hat Angaben über die vorgesehene Verwendung und Einstufung des Arbeitnehmers, den Lohn …“ | Welche Angaben fehlen? |
| `Informationsrechte91.offenBeiUeberlassung` | p99/abs5/satz1, p99/abs5/satz2, p99/abs5/satz3 | „Der Betriebsrat ist vor der beabsichtigten Aufnahme der Beschäftigung von überlassenen Arbeitskräften zu informieren; …“ / „Von der Aufnahme einer solchen Beschäftigung ist der Betriebsrat unverzüglich in Kenntnis zu setzen.“ | Was steht bei überlassenen Arbeitskräften noch aus? |
| `Informationsrechte91.versetzungMitteilen` | p101/t1/satz1, p101/t1/satz2 | „Die dauernde Einreihung eines Arbeitnehmers auf einen anderen Arbeitsplatz ist dem Betriebsrat unverzüglich mitzuteilen; …“ / „Eine dauernde Einreihung liegt nicht vor, wenn sie für einen Zeitraum von voraussichtlich weniger …“ | Ist die Einreihung mitzuteilen (und auf Verlangen zu beraten)? |
| `Informationsrechte91.gerichtErsetztZustimmung` | p101/t1/satz3, p101/t1/satz4, p101/t1/satz5 | „Ist mit der Einreihung auf einen anderen Arbeitsplatz eine Verschlechterung der Entgelt- oder sonstigen …“ / „Erteilt der Betriebsrat die Zustimmung nicht, so kann sie durch Urteil des Gerichts ersetzt …“ | Ersetzt das Gericht die verweigerte Zustimmung? |
| `Informationsrechte91.offenWirtschaftsinfo` | p108/abs1/satz1, p108/abs1/satz3, p108/abs1/satz4 | „Der Betriebsinhaber hat den Betriebsrat über die wirtschaftliche Lage einschließlich der finanziellen Lage des …“ / „Dem Betriebsrat sind auf Verlangen die erforderlichen Unterlagen zur Verfügung zu stellen.“ | Was steht noch aus? |
| `Informationsrechte91.verlangterKonzernAufschluss` | p108/abs2 | „In Konzernen im Sinne des § 15 des Aktiengesetzes 1965 bzw. des § 115 …“ | Ist im Konzern auf Verlangen Aufschluss nach Abs 2 zu geben? |
| `Informationsrechte91.fehltAnUmstellungsinfo` | p108/abs2a/satz3, p108/abs2a/z1, p108/abs2a/z2, p108/abs2a/z3 | „Insbesondere hat die Information“ / „den Grund für diese Maßnahme;“ | Was fehlt an der Information über Übergang, Verselbständigung, Zusammenschluss oder Aufnahme? |
| `Informationsrechte91.umstellungsinfoGeeignet` | p108/abs2a/satz2 | „Die Information hat zu einem Zeitpunkt, in einer Weise und in einer inhaltlichen Ausgestaltung …“ | Ist die Information rechtzeitig und geeignet? |
| `Informationsrechte91.abschlussAbschriftBis` | p108/abs3/satz1 | „In Handelsbetrieben, Banken und Versicherungsunternehmen, in denen dauernd mindestens 30 Arbeitnehmer beschäftigt sind, in …“ | Letzter Tag für die Abschrift, wenn nach Betriebsart und Zahl zu übermitteln ist. |
| `Informationsrechte91.vorlaeufigerAufschlussSchuldig` | p108/abs3/satz2 | „Geschieht dies nicht innerhalb von sechs Monaten nach dem Ende des Geschäftsjahres, so ist …“ | Ist vorläufig Aufschluss zu geben (nur wo Satz 1 gilt)? |
| `Informationsrechte91.konzernabschlussBis` | p108/abs4 | „Ist im Konzern nach den §§ 244 ff. UGB, ein Konzernabschluß zu erstellen, so …“ | Letzter Tag für den Konzernabschluss (§ 108 Abs 4). |
| `Informationsrechte91.nachhaltigkeitOffen` | p108/abs5/satz1, p108/abs5/satz2 | „Betriebsinhaber, die zur Nachhaltigkeitsberichterstattung nach § 243b UGB oder § 267a UGB verpflichtet sind, …“ / „Die Betriebsinhaber haben eine schriftliche Stellungnahme des Betriebsrats auch dem Aufsichtsrat vorzulegen.“ | Was schuldet, wer nach § 243b oder § 267a UGB berichtspflichtig ist? |
| `Informationsrechte91.fehltBeiMeldepflichtig` | p109/abs1a/satz1, p109/abs1a/z1, p109/abs1a/z2, p109/abs1a/z3, p109/abs1a/z4, p109/abs1a/z5, p109/abs1a/s1/satz1 | „Im Falle einer geplanten Betriebsänderung nach Abs. 1 Z 1a hat die Information nach …“ / „die Gründe für die Maßnahme,“ | Was fehlt? |
| `Informationsrechte91.pflichtBeiVeranlassung` | p109/abs1a/s1/satz2 | „Die Informations- und Beratungspflicht trifft den Betriebsinhaber auch dann, wenn die geplante Maßnahme von …“ | Trifft die Informations- und Beratungspflicht den Betriebsinhaber auch, wenn ein herrschendes Unternehmen die Maßnahme veranlasst? |
| `Informationsrechte91.sachverstaendigeBeiziehbar` | p109/abs1a/s1/satz3 | „Unbeschadet des § 92 Abs. 2 kann der Betriebsrat der Beratung Sachverständige beiziehen.“ | Darf diese Person nach Abs 1a beigezogen werden? Sonst `offen`. |
| `Informationsrechte91.zusatzAbgeltung` | p109/abs3/satz4 | „Bei der Entscheidung der Schlichtungsstelle ist eine allfällige verspätete oder mangelhafte Information des Betriebsrates …“ | Sind Nachteile zusätzlich abzugelten? |

| `Kuendigungsschutz105.ausnahmeAlter` | p105/abs3b/satz3 | „Dies gilt nicht für Arbeitnehmer, die zum Zeitpunkt ihrer Einstellung …“ | Ist die Person nach dem Einstellungstag ausgenommen? |
| `Kuendigungsschutz105.entlassungRechtsunwirksam` | p106/abs2/satz3 | „§ 105 Abs. 4 bis 7 ist sinngemäß anzuwenden.“ | Frist, Motiv, Zustimmung und Entlassungsgrund zusammen. |
| `Betriebsvereinbarung.bvAusfertigungOffen` | p30/abs3 | „Nach Wirksamwerden der Betriebsvereinbarung ist vom Betriebsinhaber …“ | Sind Ausfertigungen noch zu übermitteln? |
| `Informationsrechte91.pflichtenBeiUmstellung` | p108/abs2a/satz1 | „Die Informations- und Beratungspflicht des Betriebsinhabers …“ | Information ohne, Beratung auf Verlangen. |
| `Informationsrechte91.umstellungsBeratungOffen` | p108/abs2a/satz2 | „… auf Verlangen des Betriebsrates hat der Betriebsinhaber …“ | Ist die verlangte Beratung offen? |
| `Informationsrechte91.erlaeuterungenOffen` | p108/abs3/satz3 | „Dem Betriebsrat sind die erforderlichen Erläuterungen und Aufklärungen zu geben.“ | Stehen Erläuterungen aus? |
| `Mitwirkung.mitteilungEinstellungOffen` | p99/abs4/satz1 | „Jede erfolgte Einstellung eines Arbeitnehmers ist dem Betriebsrat unverzüglich mitzuteilen.“ | Ist die Mitteilung versäumt oder offen? |
| `Mitwirkung.information109Geeignet` | p109/abs1/satz1 | „… die es dem Betriebsrat ermöglichen, die möglichen Auswirkungen der geplanten Maßnahme eingehend zu bewerten …“ | Ist die Information geeignet? |
| `Betriebsratsmandat115.freistellungAufAntrag` | p117/abs1 | „Auf Antrag des Betriebsrates …“ | Wie viele sind auf Antrag freizustellen? |
| `OrganBildung40.stimmberechtigtInVersammlung` | p49/abs1 | „… ist jeder betriebs(gruppen)zugehörige Arbeitnehmer …“ | Ist die Person stimmberechtigt? |

## Marke, vorher, jetzt

| Marke | vorher | jetzt |
| --- | --- | --- |
| p49/abs1 | `Betriebsrat.organeZuBilden` (Versammlungstag, Gruppe fehlten) | `OrganBildung40.stimmberechtigtInVersammlung` |
| p117/abs1 | `Betriebsrat.freistellungMindestens` (Antrag fehlte) | `Betriebsratsmandat115.freistellungAufAntrag` |
| p120/abs3 | `Betriebsratsschutz.brMandatsschutz` (nur Ende) | dazu `brSchutzAm` (Beginn) |
| p120/abs1/satz1 | `kuendigungWirkung120` (nur Kündigung) | dazu `entlassungWirkung120` |
| p105/abs4/satz4 | `Kuendigungsverfahren.anfechtungsfrist` | `Kuendigungsanfechtung.Kuendigung.betriebW` |
| p106/abs2/satz3 | `anfechtungsfrist` (nur Abs 4) | `Kuendigungsschutz105.entlassungRechtsunwirksam` |
| p53/abs4/satz1 | nicht an `wahlbar` (Funktionäre: `nein`) | `Wahlrecht.wahlbar` mit `funktionaerNachAbs4` |
| p99/abs4/satz1 | `Mitwirkung.pflichten99` (Konstante) | `Mitwirkung.mitteilungEinstellungOffen` |
| p109/abs1/satz1 | `pflichten109` (Eignung fehlte) | dazu `information109Geeignet` |
| p109/abs1/satz2, z1 bis z7 | `betriebsaenderung` (Ausmaß überall) | `betriebsaenderung` (Ausmaß nur Z 6) |
| p108/abs3/satz1 | `abschlussAbschriftBis` (nur Frist) | mit Betriebsart und Zahl |
| p108/abs3/satz3 | `konzernabschlussBis` (falsch) | `Informationsrechte91.erlaeuterungenOffen` |
| p108/abs2a/satz1 | `konzernAufschluss` (falsch) | `Informationsrechte91.pflichtenBeiUmstellung` |
| p92/abs1/satz1 | `informationBeiBeratung` (nur zum Teil) | dieselbe für die Information; der Rhythmus steht in `Mitwirkung.beratungSpaetestensAm` |
| p30/abs3 | nicht modelliert | `Betriebsvereinbarung.bvAusfertigungOffen` |
| p31/abs3/satz1 | `abredeBeschraenktBv` (gestrichen) | `Betriebsvereinbarung.einzelvereinbarungGilt` |

## Wortvergleich: nachträglich markierte Funktionen der älteren Module

| Funktion | Stelle | tragende Worte (Anfang der Stelle) | Was die Funktion beantwortet |
| --- | --- | --- | --- |
| `Betriebsvereinbarung.wirksamkeitsbeginn` | p30/abs2 | „Enthält die Betriebsvereinbarung keine Bestimmung über ihren Wirksamkeitsbeginn, so tritt ihre Wirkung mit dem …“ | Wirksamkeitsbeginn: der vereinbarte, sonst der Tag nach der Unterzeichnung (§ 30 Abs 2 ArbVG). |
| `Betriebsvereinbarung.bvWirkung` | p29/t1, p30/abs1 | „Betriebsvereinbarungen sind schriftliche Vereinbarungen, die vom Betriebsinhaber einerseits und dem Betriebsrat (Betriebsausschuß, Zentralbetriebsrat, Konzernvertretung) …“ / „Betriebsvereinbarungen sind vom Betriebsinhaber oder vom Betriebsrat im Betrieb aufzulegen oder an sichtbarer für …“ | unmittelbar rechtsverbindlich nur bei Schriftform, Abschluss mit dem Betriebsrat, Vorbehalt durch Gesetz oder Kollektivvertrag und Kundmachung. |
| `Betriebsvereinbarung.einzelvereinbarungGilt` | p31/abs3/satz2 | „Einzelvereinbarungen sind nur gültig, soweit sie für den Arbeitnehmer günstiger sind oder Angelegenheiten betreffen, …“ | Die Einzelvereinbarung ist „nur gültig, soweit“ sie für den Arbeitnehmer günstiger ist oder eine Angelegenheit betrifft, die die Betriebsvereinbarung nicht regelt. |
| `Betriebsvereinbarung.bvKuendigung` | p32/abs1, p32/abs2, p96/abs2/satz1 | „Betriebsvereinbarungen können, soweit sie keine Vorschriften über ihre Geltungsdauer enthalten und Abs. 2 nicht …“ / „In Angelegenheiten, in denen das Gesetz bei Nichtzustandekommen einer Einigung über den Abschluß, die …“ | erzwingbare nicht; die des § 96 jederzeit ohne Frist; fakultative mit drei Monaten zum Letzten eines Kalendermonats; jeweils nur schriftlich (`schriftlich`: die Kündigung ist schriftlich) und nur, soweit die Betriebsvereinbarung ihre Geltungsdauer nicht selbst regelt (`geltungsdauerGeregelt`: `ja` → `richtetSichNachRegelung`, `nein` → die Kündigung wirkt, `offen` → `offen`). |
| `Betriebsvereinbarung.bvNachwirkung` | p32/abs3/satz1, p96/abs2/satz2 | „Die Rechtswirkungen der Betriebsvereinbarung enden mit ihrem Erlöschen.“ / „§ 32 Abs. 3 zweiter Satz ist nicht anzuwenden.“ | nach Kündigung `bisNeueRegelung`, wenn die Geltungsdauer nicht ausdrücklich geregelt ist; bei ausdrücklicher Regelung, bei einvernehmlichem Ende, bei Wegfall des Vorbehalts und bei Betriebsvereinbarungen nach § 96 keine. |
| `Betriebsvereinbarung.zustimmungsbedarf` | p96/abs1, p96a/abs1, p96a/abs2/satz1 | „Die Zustimmung des Betriebsrates gemäß Abs. 1 kann durch Entscheidung der Schlichtungsstelle ersetzt werden.“ | § 96 Abs 1 Z 4 nimmt die Heimarbeitsentgelte aus. |
| `Kuendigungsanfechtung.sozial` | p105/abs3/z2/satz1, p105/abs3/z2/satz2, p105/abs3/z2/lita, p105/abs3/z2/litb, p105/abs3/z2/s1, p105/abs3c, p105/abs6 | „die Kündigung sozial ungerechtfertigt und der gekündigte Arbeitnehmer bereits sechs Monate im Betrieb oder …“ / „Sozial ungerechtfertigt ist eine Kündigung, die wesentliche Interessen des Arbeitnehmers beeinträchtigt, es sei denn, …“ | § 105 Abs 3 Z 2, 3c und 6: Sozialwidrig ist die Kündigung, wenn der Arbeitnehmer mindestens sechs Monate im Betrieb ist, der Betriebsrat nicht zugestimmt hat, wesentliche Interessen beeinträchtigt sind und der Betriebsinhaber weder Umstände in der Person (lit a) noch betriebliche Erfordernisse (lit b) nachweist. |
| `Kuendigungsanfechtung.motivErfolgreich` | p105/abs3/satz1, p105/abs3/z1/satz1, p105/abs3/z1/lita, p105/abs3/z1/litb, p105/abs3/z1/litc, p105/abs3/z1/litd, p105/abs3/z1/lite, p105/abs3/z1/litf, p105/abs3/z1/litg, p105/abs3/z1/lith, p105/abs3/z1/liti, p105/abs3/z1/litj, p105/abs3/z1/s1, p105/abs5/satz1, p105/abs5/satz2 | „Die Kündigung kann beim Gericht angefochten werden, wenn“ / „die Kündigung“ | § 105 Abs 3 Z 1 und Abs 5 als Wertung: Ein verpöntes Motiv führt zum Erfolg, wenn es glaubhaft gemacht ist (Parameter `motiv`) und nicht ein anderes Motiv wahrscheinlicher ist (Wertung `anderesMotivWahrscheinlicher`): ohne Motiv `nein`, mit Motiv die Verneinung von `anderesMotivWahrscheinlicher`. |
| `Kuendigungsanfechtung.ausgang` | p105/abs7 | „Gibt das Gericht der Anfechtungsklage statt, so ist die Kündigung rechtsunwirksam.“ | § 105 Abs 3 und 7: Ausgang der Anfechtungsklage. |
| `Kuendigungsverfahren.pflichtenBeiKuendigung` | p105/abs1 | „Der Betriebsinhaber hat vor jeder Kündigung eines Arbeitnehmers den Betriebsrat zu verständigen, der innerhalb …“ | Mit Betriebsrat: verständigen und eine Woche (7 Tage) warten; sonst kein Vorverfahren (RS0051100); `offen`: nicht entschieden. |
| `Kuendigungsverfahren.kuendigungAusgesprochen` | p105/abs2/satz2 | „Eine vor Ablauf dieser Frist ausgesprochene Kündigung ist rechtsunwirksam, es sei denn, dass der …“ | Besteht ein Betriebsrat: Nach der Verständigung läuft eine Woche (Fristende nach §§ 32, 33 AVG); eine Kündigung am letzten Tag der Frist oder früher ist rechtsunwirksam, außer der Betriebsrat hat schon (rechtzeitig) Stellung genommen (`stellungnahmeAbgegeben`: eine rechtzeitige und eindeutige Stellungnahme; eine verspätete oder unklare zählt nicht, RS0132155, RS0101805). |
| `Kuendigungsverfahren.anfechtungsfrist` | p105/abs4/satz2, p105/abs4/satz3, p105/abs4/satz6, p107/t1/satz1 | „Der Betriebsrat kann auf Verlangen des gekündigten Arbeitnehmers binnen einer Woche nach Verständigung vom …“ / „Kommt der Betriebsrat dem Verlangen des Arbeitnehmers nicht nach, so kann dieser innerhalb von …“ | Mit Betriebsrat: Der Betriebsrat ficht nur nach Widerspruch und nur auf Verlangen des Arbeitnehmers an (Satz 2), eine Woche nach Verständigung vom Ausspruch; ohne Verlangen hat er kein Anfechtungsrecht. |
| `Mitwirkung.beratungBeiEinstellung` | p99/abs3/satz1, p99/abs3/satz2, p99/abs3/satz3 | „Hat der Betriebsrat im Zusammenhang mit der Information nach Abs. 2 eine besondere Information …“ / „Das gleiche gilt, wenn eine Information nach Abs. 2 nicht stattgefunden hat.“ |Wann ist die besondere Beratung über die Einstellung durchzuführen? |
| `Mitwirkung.pflichten99` | p99/abs4/satz1 | „Jede erfolgte Einstellung eines Arbeitnehmers ist dem Betriebsrat unverzüglich mitzuteilen.“ | Pflichten bei einer Einstellung (§ 99 Abs 3 und 4). |
| `Mitwirkung.betriebsaenderung` | p109/abs1/satz2, p109/abs1/z1, p109/abs1/z1a, p109/abs1/z2, p109/abs1/z3, p109/abs1/z4, p109/abs1/z5, p109/abs1/z6, p109/abs1/z7 | „Als Betriebsänderungen gelten insbesondere“ / „die Einschränkung oder Stillegung des ganzen Betriebes oder von Betriebsteilen;“ | Ja außer bei bloßer Insolvenz und neuem Angebot; Z 6 nur von erheblicher Bedeutung. |
| `Mitwirkung.betriebsvereinbarung109Moeglich` | p109/abs3/satz1 | „Bringt eine Betriebsänderung im Sinne des Abs. 1 Z 1 bis 6 wesentliche Nachteile …“ | Betriebsänderung der Z 1 bis 6, wesentliche Nachteile für alle oder erhebliche Teile der Arbeitnehmerschaft und dauernd mindestens 20 Arbeitnehmer. |
| `Mitwirkung.pflichten109` | p109/abs1/satz1 | „Der Betriebsinhaber ist verpflichtet, den Betriebsrat von geplanten Betriebsänderungen zu einem Zeitpunkt, in einer …“ |Information bei geplanter Betriebsänderung, Beratung auf Verlangen. |
| `Betriebsrat.zaehltFuerBetriebsrat` | p40/abs1/satz2 | „Bei der Berechnung dieser Zahl haben Heimarbeiter und die gemäß § 53 Abs. 3 …“ | Zählt die Person für die Schwelle des § 40 Abs 1? |
| `Betriebsrat.jugendlich` | p123/abs3 | „Jugendliche Arbeitnehmer im Sinne dieses Hauptstückes sind Arbeitnehmer einschließlich Heimarbeiter, die das 18. Lebensjahr …“ | Ist die Person jugendlich im Sinn des § 123 Abs 3 (unter 18 Jahren, als Lehrling unter 21 Jahren)? |
| `Betriebsrat.zaehltFuerJugendvertretung` | p123/abs1/s1 | „Bei der Berechnung dieser Zahl ist § 40 Abs. 1 zweiter Satz sinngemäß anzuwenden.“ | Zählt die Person für die Schwelle des § 123 Abs 1 (jugendliche Arbeitnehmer; Heimarbeiter und ausgeschlossene Familienangehörige bleiben nach § 40 Abs 1 zweiter Satz sinngemäß außer Betracht)? |
| `Betriebsrat.organeZuBilden` | p40/abs1/satz1 | „In jedem Betrieb, in dem dauernd mindestens fünf stimmberechtigte (§ 49 Abs. 1) Arbeitnehmer …“ | Sind im Betrieb Organe der Arbeitnehmerschaft (Betriebsrat) zu bilden? |
| `Betriebsrat.jugendvertretungZuBilden` | p40/abs5, p123/abs1/satz1 | „Unbeschadet der Bestimmungen der Abs. 1 bis 4a sind in Betrieben, in denen dauernd …“ / „In jedem Betrieb, in dem dauernd mindestens fünf jugendliche Arbeitnehmer beschäftigt werden, sind folgende …“ | Sind Organe der Jugendvertretung zu bilden (§ 123 Abs 1: dauernd mindestens fünf jugendliche Arbeitnehmer)? |
| `Betriebsrat.mitgliederzahl` | p50/abs1/satz1, p50/abs1/satz2, p50/abs1/satz3 | „Der Betriebsrat besteht in Betrieben (Arbeitnehmergruppen) mit fünf bis neun Arbeitnehmern aus einer Person, …“ / „In Betrieben (Arbeitnehmergruppen) mit mehr als hundert Arbeitnehmern erhöht sich für je weitere hundert …“ | nach der Zahl der Arbeitnehmer (Betrieb oder Gruppe) am Stichtag; 0 heißt: weniger als fünf Arbeitnehmer, kein Betriebsrat. |
| `Betriebsrat.mitgliederzahlNachStand` | p50/abs2/satz1, p50/abs2/satz2 | „Die Zahl der Mitglieder eines Betriebsrates bestimmt sich nach der Zahl der am Tage …“ / „Eine spätere Änderung der Zahl der Arbeitnehmer ist auf die Zahl der Mitglieder des …“ | Mitgliederzahl nach dem Stichtag (§ 50 Abs 2): die spätere Zahl bleibt ohne Einfluss. |
| `Betriebsrat.freistellungMindestens` | p117/abs1 | „Auf Antrag des Betriebsrates sind in Betrieben mit mehr als 150 Arbeitnehmern ein, in …“ | mehr als 150: 1; mehr als 700: 2; mehr als 3 000: 3; für je volle weitere dreitausend ab 3 000 je ein weiteres Mitglied. |
| `Betriebsrat.freistellungGetrennt` | p117/abs2 | „In Betrieben, in denen getrennte Betriebsräte der Arbeiter und der Angestellten zu wählen sind, …“ | die Zahlen gelten je Gruppe. |
| `Betriebsratsschutz.brMandatsschutz` | p120/abs3 | „Der sich aus den §§ 120 bis 122 ergebende Schutz beginnt mit dem Zeitpunkt …“ | drei Monate nach dem Erlöschen der Mitgliedschaft, bei dauernder Einstellung des Betriebes mit Ablauf der Tätigkeitsdauer. |
| `Betriebsratsschutz.ersatzmitgliedSchutzende` | p120/abs4/z1 | „Ersatzmitglieder, die an der Mandatsausübung verhinderte Betriebsratsmitglieder durch mindestens zwei Wochen ununterbrochen vertreten haben, …“ | mindestens zwei Wochen (14 Tage) ununterbrochen vertreten; drei Monate nach Beendigung der Vertretung, wenn der Betriebsinhaber ohne unnötigen Aufschub von Beginn und Ende in Kenntnis gesetzt wurde (Wertung). |
| `Betriebsratsschutz.kuendigungWirkung120` | p120/abs1/satz1 | „Ein Mitglied des Betriebsrates darf bei sonstiger Rechtsunwirksamkeit nur nach vorheriger Zustimmung des Gerichts …“ | Ein geschütztes Mitglied darf nur nach vorheriger Zustimmung des Gerichts gekündigt werden, sonst rechtsunwirksam. |
| `Betriebsratsschutz.entlassungWirkung120` | p122/abs3/satz1, p122/abs3/satz2 | „In den Fällen des Abs. 1 Z 2 und 5 kann die Entlassung des …“ / „Weist das Gericht die Klage auf Zustimmung zur Entlassung ab, so ist sie rechtsunwirksam.“ | vorherige Zustimmung genügt; nachträgliche nur bei Z 2 und Z 5 und nur, wenn erteilt. |
| `Betriebsratsschutz.voraussetzung121` | p120/abs1/satz3, p121/t1/satz1, p121/z1, p121/z2, p121/z3 | „In den Fällen der §§ 121 Z 3 und 122 Abs. 1 Z 3 …“ / „Das Gericht darf einer Kündigung unter Bedachtnahme auf die Bestimmungen des § 120 nur …“ | Z 1, Z 2 oder Z 3; Z 3 nicht bei der Mandatsschutzklausel. |
| `Betriebsratsschutz.voraussetzung122` | p122/abs1/satz1, p122/abs1/z1, p122/abs1/z2, p122/abs1/z3, p122/abs1/z4, p122/abs1/z5, p122/abs2 | „Das Gericht darf unter Bedachtnahme auf die Bestimmungen des § 120 einer Entlassung nur …“ / „absichtlich den Betriebsinhaber über Umstände, die für den Vertragsabschluß oder den Vollzug des in …“ | ein Grund der Z 1 bis 5 (mit Mandatsschutzklausel bei Z 3 erster Satzteil, Z 4 erster Satzteil und Z 5), und die Weiterbeschäftigung ist nicht zumutbar (Abs 2). |
| `Wahlrecht.aktivWahlberechtigt` | p52/abs1 | „Wahlberechtigt sind alle Arbeitnehmer ohne Unterschied der Staatsbürgerschaft, die am Tage der Betriebsversammlung zur …“ | Arbeitnehmer mit vollendetem 16. |
| `Wahlrecht.wahlbar` | p53/abs1/satz1, p53/abs1/z1, p53/abs1/z2, p53/abs2, p53/abs3/satz1, p53/abs3/z1, p53/abs3/z2, p53/abs3/z3, p53/abs5 | „Wählbar sind alle Arbeitnehmer, die“ / „am Tag der Ausschreibung der Wahl das 18. Lebensjahr vollendet haben und“ | mindestens 18 Jahre am Tag der Ausschreibung, kein Ausschlussgrund nach Abs 3, Arbeitnehmer, und seit sechs Monaten beschäftigt oder in einem neuerrichteten oder Saisonbetrieb. |
| `Wahlrecht.unterschriftenNoetig` | p55/abs4/satz2, p55/abs4/satz3 | „Sie sind in Betrieben (Arbeitnehmergruppen) mit weniger als 101 Arbeitnehmern nur dann gültig eingebracht, …“ / „In Betrieben (Arbeitnehmergruppen) ab 101 Arbeitnehmern ist für je weitere 100 Arbeitnehmer, in Betrieben …“ | Wahlvorschläge: Zahl der nötigen Unterstützungsunterschriften (§ 55 Abs 4 ArbVG iVm § 20 Abs 2 BRWO 1974). |
| `Wahlrecht.wahlvorschlagGueltig` | p55/abs4/satz4, p55/abs4/satz5 | „Unterschriften von Wahlwerbern werden auf die erforderliche Zahl von Unterstützungsunterschriften nur bis zur Hälfte …“ / „Ist diese Hälftezahl keine ganze Zahl, so ist die nächstniedrigere ganze Zahl heranzuziehen.“ | Unterschriften anderer wahlberechtigter Arbeitnehmer plus Wahlwerber-Unterschriften, diese nur bis zur (abgerundeten) Hälfte der nötigen Zahl. |
| `Wahlrecht.endetVorzeitig` | p62/t1/satz1, p62/z1, p62/z2, p62/z3, p62/z4, p62/z5, p62/z6, p62/z7 | „Vor Ablauf des im § 61 Abs. 1 bezeichneten Zeitraumes endet die Tätigkeitsdauer des …“ / „der Betrieb dauernd eingestellt wird;“ | Beendet ein Grund des § 62 die Tätigkeitsdauer? |

## Gate

Volles Gate am 26. Dezember 2026 auf `945216c01`: alle Spalten 0, die Negativkontrollen waren nicht nötig und sind nicht gelaufen (kein Prüfcode geändert).
