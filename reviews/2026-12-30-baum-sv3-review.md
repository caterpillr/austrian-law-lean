# Review: Entscheidungsbäume Sozialversicherung 10 bis 12 (Branch `baum-sv3`, Commit 1ad3839cf)

Unabhängiges Lesen der acht Bilder und drei Seiten gegen den Normtext. Nichts gebaut, nichts geändert. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 4 · K2: 8 · K3: 5 · K4: 8**

Kästen stehen je in `ASVG/Diagramm{Geringfuegig,Wahlarzt,Wochengeld}.lean` und `site/dot/sv-*.dot`; genannt ist die Kennung.

## K1: falsches Rechtsergebnis

1. **Wer beim Wahlarzt die e-card steckt, bekommt „Keine Erstattung“.** `sv-wahlarzt-hoehe`, `vp`: „War es eine Vertragsärztin, ein Vertragsarzt oder eine Einrichtung der Kasse (e-card)?“. § 135 Abs 3: „Bei der Inanspruchnahme ärztlicher Hilfe durch … eine Wahlärztin oder einen Wahlarzt, … oder in einer Wahl-Gruppenpraxis … hat die/der Erkrankte die … e-card vorzulegen.“ Die e-card trennt also nicht. Vorschlag: „(e-card)“ streichen; „Hat die Ärztin direkt mit Ihrer Kasse verrechnet (Kassenvertrag)?“.
2. **Kurzer Job gilt als „voll versichert“.** `sv-gering-versichert`, `ein`: „Bringt ein Job allein in einem **vollen Monat** mehr als 551,10 €?“. § 5 Abs 2: „wenn daraus im Kalendermonat kein höheres Entgelt … gebührt“. Hochgerechnet wird nur im Fall des § 5 Abs 3 Z 1 (Vereinbarung für mindestens einen Monat oder unbefristet). Ein auf zwei Wochen befristeter Ferienjob um 400 € ist geringfügig; wer „auf den vollen Monat“ rechnet, liest „voll versichert“. Vorschlag: „Bringt ein Job in diesem Kalendermonat mehr als …? (Ist er für mindestens einen Monat oder unbefristet vereinbart: was er in einem vollen Monat bringt.)“ Auch der Aufzählungspunkt der Seite („Dann ist der Job nicht geringfügig“) braucht die Bedingung im ersten Halbsatz.
3. **Schwanger, geringfügig, nicht selbstversichert: „Kein Wochengeld“, ohne den Ausweg.** `sv-wochengeld-nachher`, `gering` nein → `sechs` nein → `w32` nein → `a-keiner`: „Nach diesen Regeln kein Wochengeld (auch nicht aus der freiwilligen Selbstversicherung). Sofort beim AMS melden“. Die Selbstversicherung nach § 19a wirkt „wie eine Pflichtversicherung“ (Abs 6, auch für das Mutterschutzgesetz), beginnt am Tag nach dem Antrag (Abs 2 Z 2) und gibt 12,19/12,60 € je Tag (§ 162 Abs 3b Z 1). Wer sich vor Beginn des Mutterschutzes versichert, bekommt das nach dem Wortlaut. Der Klammersatz meint § 16 und sagt für einen Laien das Gegenteil. Außerdem läuft der Job noch, das AMS ist falsch. Vorschlag: eigene Frage „Arbeitet der geringfügige Job noch und hat der Mutterschutz noch nicht begonnen?“ → „Jetzt Selbstversicherung nach § 19a beantragen“; Klammer auf § 16 eingrenzen.
4. **Sechs-Wochen-Frist ohne Verlängerungen führt zu „Kein Wochengeld“.** `sv-wochengeld-nachher`, `sechs`: „Beginnt der Mutterschutz binnen 6 Wochen nach dem Ende …?“. § 122 Abs 2 Z 2 Satz 2: Bei Krankheit oder Wochengeld beim Ausscheiden „beginnt die Frist von sechs Wochen erst ab dem Erlöschen“; Satz 3: Verlängerung um Präsenz-/Zivildienst und um eine längere AMS-Sperre. Die Seite erwähnt nur den späteren Beginn, der Kasten nicht. Vorschlag: „(wenn Sie beim Ende krank waren: ab Ende des Krankengeldes)“.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch, Lücke

1. **Lehrling mit Nebenjob.** `v-lehre`: „Lehrlinge sind nie geringfügig beschäftigt“. Das gilt für das Lehrverhältnis. Ein Nebenjob eines Lehrlings kann geringfügig sein (Pauschalbeitrag nach § 53a Abs 3, Bild 3). Vorschlag: „Im Lehrverhältnis nie geringfügig; Nebenjob: Bild 3.“
2. **Selbstversicherung: AMS- und Kinderbetreuungsgeld fehlen in der ersten Frage.** `sonst`: „(Hauptjob, Pension, Selbständigkeit)“. Wer AMS-Geld oder Kinderbetreuungsgeld bezieht, ist krankenversichert (§ 19a Abs 1: „auch sonst weder in der Krankenversicherung noch in der Pensionsversicherung … pflichtversichert“), antwortet hier aber eher Nein. `s-sonst` legt zudem nahe, Kindererziehung zähle gar nicht; ausgenommen ist nach Satz 2 nur die **Pensions**-Teilversicherung.
3. **Geringfügig und selbstversichert wird nach Nettolohn gerechnet.** `sv-wochengeld-anspruch`, `job`: „Aus Job, freiem Dienstvertrag oder Lehre krankenversichert …?“ Wer geringfügig arbeitet und nach § 19a versichert ist, kann Ja sagen und liest `a-job` (Netto plus Zuschlag) statt fester Betrag (§ 162 Abs 3b Z 1). Vorschlag: „Aus einem Job **über der Geringfügigkeit** … pflichtversichert“.
4. **„Karenz“ ohne Art.** `karenz`: „Sind Sie dann in Karenz?“. § 163 Abs 1 meint nur die Karenz nach dem MSchG (oder vergleichbar). Bei Bildungskarenz führt der Weg zu `a-keinsonder`, obwohl § 163 gar nicht einschlägig ist und die Person anders zu beurteilen ist. Ebenso wird Weiterbildungsgeld in `a-ams` genannt, aber in der Frage `ams` („Arbeitslosengeld oder Notstandshilfe“) nicht. Vorschlag: „in Elternkarenz“; `ams` um Weiterbildungs-/Bildungsteilzeitgeld ergänzen (§ 41 Abs 1 AlVG).
5. **Adoptiv- und Pflegekind.** `kbg`: „für ein Kind, für das Sie Wochengeld hatten?“. § 162 Abs 5 Z 3 nimmt auch den Bezug nach Inpflegenahme oder Adoption vom Ausschluss aus. Diese Mutter antwortet Nein und kann bei `a-keiner` landen.
6. **Klammer in `a-sechs`/`a-32` missverständlich:** „(nicht bei neuer Versicherung außer Selbstversicherung oder im Ausland)“ liest sich als „außer im Ausland“. § 122 Abs 4 Satz 3: keine Leistung, „sobald die betreffende Person … versichert ist oder wenn sie sich ins Ausland begibt“; Satz 4: Selbstversicherung § 16 **und Pensions-Krankenversicherung** unschädlich. Vorschlag: „Nicht mehr, wenn Sie ins Ausland gehen oder neu versichert sind (Selbstversicherung und Pension schaden nicht).“
7. **Wahlarzt muss selbst übermitteln, die Seite sagt „manche“.** `f-jetzt` und Seite „Einreichen“: „Manche Ordinationen reichen für Sie ein“. § 32b Abs 2 ASVG: freiberuflich tätige Ärztinnen und Ärzte sowie Gruppenpraxen „haben“ die nachweislich bezahlten Honorarnoten „nach deren Zustimmung“ elektronisch zu übermitteln; anzuwenden auf Leistungen ab 1. Juli 2024 (§ 795 Abs 3); ausgenommen nur bei Unmöglichkeit oder unverhältnismäßigem Aufwand. Vorschlag: „Ärztinnen und Ärzte müssen die bezahlte Rechnung mit Ihrer Zustimmung an die Kasse schicken (seit 1. Juli 2024). Prüfen Sie, ob das geschehen ist.“ § 32b auch bei den Paragrafen nennen. Für Physiotherapie usw. gilt das nicht.
8. **Vertragsloser Zustand bei anderen Berufen.** `h-los`: „bei anderen ein Zuschuss nach Satzung“. § 131b Abs 1: § 131a (früherer Wahlbetrag) gilt auch für andere Vertragspartner; der Zuschuss nur dort, wo für die Berufsgruppe „noch keine Verträge … bestehen“. Die Frage `los` („derzeit überhaupt keine Verträge“) wirft beides zusammen.

## K3: fehlende Prüfung oder fehlender Inhalt

1. **Ärztliche Verschreibung und Bewilligung der Kasse** fehlen beim Wahlarzt: Verschreibung steht auf der Seite nur für Therapien, eine Vorab-Bewilligung (Medikamente, Therapien, bildgebende Untersuchungen) gar nicht (Satzung und Richtlinien, hier nicht gelesen). Auch Spital/Privatklinik (§ 150) steht nicht einmal unter „Nicht im Baum“.
2. **Fehlgeburt und Totgeburt** kommen weder in Bildern noch auf der Seite vor; mindestens unter „Nicht im Baum“ mit „Kasse fragen“.
3. **Ruhen beim Weiterarbeiten.** § 166 Abs 1 Z 3 (Erwerbstätigkeit, „in der Höhe des … Einkommens“; wichtig für freie Dienstnehmerinnen) und Z 4 (Pflegekarenzgeld) fehlen in `a-job` und auf der Seite.
4. **Selbstversicherung: Ende und Pension.** Nirgends steht, dass sie bei Nichtzahlung binnen zwei Monaten, mit Austritt oder Wegfall der Voraussetzungen endet (§ 19a Abs 3); nur die Folge „frühestens nach 3 Monaten“. Ob sie Zeiten für die Pension bringt, sagt die Seite nicht ausdrücklich.
5. **Geringfügiger Job neben AMS-Geld:** seit 2026 nur noch in Ausnahmen mit dem Bezug vereinbar (`site/meldepflichten.md` sagt das selbst). Die Seite sagt nur „Fragen Sie vorher … was ein Zuverdienst bewirkt“. Vorschlag: „Sie können das AMS-Geld verlieren.“

## K4: Text

1. `sonder`: „Ohne Karenz Anspruch, oder …?“ ist unverständlich. „Hätten Sie ohne die Karenz Anspruch auf Wochengeld, oder hatten Sie nach der letzten Geburt Wochengeld aus der Selbstversicherung?“
2. `appr`: „‚approbierter Arzt‘ ohne Berechtigung nach EU-Recht für die Allgemeinmedizin der Kassen“ kann niemand beantworten, ein „unklar“ fehlt.
3. `auch`: § 131 Abs 2 nennt auch die eigene Einrichtung und Vertragseinrichtung; die Frage nur „Vertragspartner“.
4. `h-notfall`: „Danach so bald wie möglich zu einer Vertragsstelle“ ohne die zwei Bedingungen des § 131 Abs 3 Satz 4 (nicht, wenn Sie weiter privat behandeln lassen; nur ohne Gefahr einer Verschlimmerung).
5. `d-frueh`: Arbeitsinspektion bescheinigt nicht für freie Dienstnehmerinnen (§ 162 Abs 1 Satz 3).
6. „Binnen 2 Jahren“ ohne Beginn (Titel, Kästen, Seite). § 102 Abs 1: „nach seinem Entstehen“.
7. `a-aus` nennt die Gruppen des § 138 Abs 2 lit d und e nicht („und einige weitere Gruppen“).
8. Bericht des Autors: Für „Lehrlinge nie geringfügig“ wird „§ 5 Abs 2 letzter Satz“ genannt; § 5 Abs 2 hat zwei Sätze ohne diese Regel. Tragend ist, dass § 5 Abs 1 Z 2 Lehrlinge nicht aufzählt.

## Wortvergleich (Stelle gegen Kasten)

| Funktion, Bild | Stelle | Ergebnis |
| --- | --- | --- |
| `versichertBaum` | §§ 5 Abs 1 Z 2, Abs 2, 3; 7 Z 3 lit a; 471f, 471g, 471h | Grenze „höchstens“, Zusammenrechnung, rückwirkender Beginn, Formalversicherung stimmen; K1-2, K2-1 |
| Grenze 2026/2027 | § 810 Abs 3, § 824 Abs 2a (Modul `Pflichtversicherung`, dort begründet) | 551,10 € belegt; die Paragrafen selbst nicht neu gelesen |
| `selbstBaum` | § 19a Abs 1 bis 3, 6; § 123 Abs 9, 10 | 6 Wochen, Folgetag, 3 Monate stimmen; Ausschlüsse grob richtig; K2-2, K3-4 |
| `beitragBaum` | §§ 53a Abs 1, 3; 58 Abs 8 | 14,12 = 3,87 + 9,25 + 1; 1,1 %; 15. Jänner nur mit Vereinbarung: stimmen |
| Beträge Selbstversicherung | §§ 77 Abs 2a, 141 Abs 5, 162 Abs 3b Z 1 | 83,49/87,33, 212,38/222,15, 12,19/12,60: wie Modell und Beträge-Seite |
| `hoeheBaum` | §§ 131, 131a, 131b, 135 | 80 % vom Vertragsbetrag, Abs 2, 3, 4, 5, 6 stimmen; K1-1, K2-8 |
| `fristBaum` | § 102 Abs 2 | 42 Monate ab Inanspruchnahme, Verfall, 2 Jahre ab Rechtskraft: stimmen |
| `anspruchBaum` | § 162 Abs 3b, 5; § 163; § 41 AlVG; § 166 | 80 % Erhöhung, Halbe-Bezüge-Regel stimmen; K2-3, K2-4, K2-5, K3-3 |
| `nachherBaum` | § 122 Abs 2 Z 2, 3, 4 | 26/6 Wochen, 32. Woche, 13 Wochen, 12 in 36, Auflösungsarten stimmen; K1-3, K1-4, K2-6 |
| `dauerBaum` | § 162 Abs 1, 2 | 8/12 Wochen, Zeugnis stimmen; Höchstmaß 16 Wochen (MSchG) nicht selbst gelesen |

Widersprüche zu `schwanger-arbeit-diagramm`, `sv-jobende-diagramm`, `sv-mitversicherung-diagramm`: keine außer K1-4 (Kasten knapper als „Job zu Ende“).

Blätter: Die Leitsätze vergleichen Blattwahl und einzelne Werte; die Kastentexte sind laut Autor nicht festgehalten. Alle K1 liegen in Frage- oder Kastentexten und machen keinen Satz rot.

## Werkzeuge

`vorpruefung.py`: 2 Hinweise (`beitragBaum`, `fristBaum` ohne Übersichtsseite; Begründung des Autors tragfähig). `stellen.py`: 0 Fehler. `zitate.py --offline` (drei Module): OK, 1 Dokument ohne Text im Zwischenspeicher.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate, keine SVG-Ansicht, keine Judikatursuche (OGH zum Rehabilitationsgeld nur über das Modul). Satzungen und Krankenordnungen, MSchG § 5, ob das Ende der 42 Monate am Wochenende verschoben wird, die 14/17/21 % (Satzung), Beiträge bei mehreren Jobs beim selben Dienstgeber und Sonderzahlungen bei der Grenze.
