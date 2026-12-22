import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.ZPO.Beweisregeln266
import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.ZPO.Beschluesse425
import AustrianLawLean.ZPO.Beschluesse427

/-!
# Bewilligungsbeschluss, Ersatz, Mutwillensstrafe und Bekanntgabe der Beschlüsse (§§ 63, 63a, 63b, 64 EO)

Das Modul erfasst den Inhalt des Beschlusses, mit dem die Exekution bewilligt wird (§ 63), den Ersatz der Vermögensnachteile bei einer Bewilligung ohne Exekutionstitel samt Bestätigung der Vollstreckbarkeit, die Festsetzung nach freier Überzeugung, die Kosten des Einspruchs, die Exekution auf Grund des Ersatzbeschlusses und die Kosten eines als Verpflichteter einbezogenen Dritten (§ 63a), die Mutwillensstrafe (§ 63b) und die Bekanntgabe der Beschlüsse durch Zustellung oder Verkündung (§ 64). Verwendet werden `Antraege50` (Zinsangaben), `Bewilligungsverfahren54b` (Einspruchsgründe), `Einstellung39` (Einstellungsgründe), `Exekutionstitel1` (Titel nach § 1 Z 1), § 273 ZPO (`ZPO.Beweisregeln266`), § 220 ZPO (`ZPO.Strafen220`) und §§ 425 bis 427 ZPO (`ZPO.Beschluesse425`, `ZPO.Beschluesse427`). Rekurs, Rekursbeschränkungen und Ausführung der Beschlüsse stehen in `Rekurs65`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 63 (`NOR40233582`), § 63a (`NOR40233573`), § 63b (`NOR40233574`), § 64 (`NOR40237081`).

Zitate:
* **§ 63 EO:**
  * § 63 Satz 1: „Der Beschluss, durch welchen die Exekution bewilligt wird, hat insbesondere zu enthalten:“
  * § 63 Z 1: „Namen, Wohnort und Beschäftigung des betreibenden Gläubigers und des Verpflichteten;“
  * § 63 Z 2: „den zu vollstreckenden Anspruch unter genauer Bezeichnung seines Inhaltes und Gegenstandes, sowie aller etwaigen Nebengebühren; bei verzinslichen Forderungen ist der Zinsfuß und der Tag anzugeben, von welchem an die Zinsen rückständig sind; bei variablen Zinsen ist ein prozentmäßiger Zinssatz nur anzugeben, soweit er feststeht;“
  * § 63 Z 3: „die Angabe der anzuwendenden Exekutionsmittel;“
  * § 63 Z 4: „bei einer Exekution in das Vermögen des Verpflichteten die Bezeichnung der zum Zwecke der Befriedigung des betreibenden Gläubigers heranzuziehenden Vermögenstheile;“
  * § 63 Z 5: „die Bezeichnung des Exekutionsgerichts.“
* **§ 63a EO:**
  * § 63a Abs 1: „Wird die Exekution bewilligt, ohne dass der betreibende Gläubiger über den im Exekutionsantrag genannten Exekutionstitel samt Bestätigung der Vollstreckbarkeit verfügt, so hat er dem Verpflichteten alle verursachten Vermögensnachteile zu ersetzen.“
  * § 63a Abs 2 Satz 1: „Das Exekutionsgericht hat auf Antrag des Verpflichteten die Höhe des Ersatzes nach freier Überzeugung (§ 273 ZPO) festzusetzen.“
  * § 63a Abs 2 Satz 2: „Die Kosten des Einspruchs sind, wenn der Verpflichtete nicht höhere Kosten nachweist, mit 20 Euro festzusetzen.“
  * § 63a Abs 2 Satz 3: „Nach Eintritt der Rechtskraft findet auf Grund dieses Beschlusses Exekution auf das Vermögen des betreibenden Gläubigers statt.“
  * § 63a Abs 3 Satz 1: „Hat der betreibende Gläubiger im Exekutionsantrag oder einem sonstigen Antrag eine neue Anschrift oder einen neuen Namen des Schuldners angegeben und steht fest, dass dadurch ein Dritter als Verpflichteter in das Exekutionsverfahren einbezogen wurde, insbesondere durch Einstellung der Exekution nach § 39 Abs. 1 Z 10, so hat der betreibende Gläubiger dem Verpflichteten die notwendigen Kosten zu ersetzen.“
  * § 63a Abs 3 Satz 2: „Diese Kosten sind, wenn nicht höhere Kosten nachgewiesen werden, mit 50 Euro festzusetzen.“
* **§ 63b EO:**
  * § 63b: „Wurde die Exekutionsbewilligung mutwillig erwirkt, so ist dem betreibenden Gläubiger überdies eine vom Gericht mit Rücksicht auf die besonderen Umstände des Einzelfalls, insbesondere auf die Höhe des zu Unrecht in Exekution gezogenen Betrags, zu bemessende Mutwillensstrafe von mindestens 100 Euro aufzuerlegen.“
* **§ 64 EO:**
  * § 64 Abs 1 Satz 1: „Außerhalb einer Tagsatzung gefasste Beschlüsse sind den Parteien und allen sonst nach Vorschrift des Gesetzes von der Beschlussfassung zu verständigenden Personen, sofern nicht im einzelnen Falle eine andere Form der Mitteilung angeordnet ist, durch Zustellung einer schriftlichen Ausfertigung bekanntzugeben.“
  * § 64 Abs 1 Satz 2: „Ein Beschluss, durch welchen ein Antrag ohne Verhandlung oder Einvernehmung des Gegners abgewiesen wird, ist letzterem nur auf Ansuchen des Antragstellers zuzustellen.“
  * § 64 Abs 2 Satz 1: „Alle während einer Tagsatzung oder bei einer Exekutionshandlung gefassten Beschlüsse sind zu verkünden.“
  * § 64 Abs 2 Satz 2: „Diese Beschlüsse sind den bei der Verkündung anwesenden Parteien und sonstigen Beteiligten in schriftlicher Ausfertigung zuzustellen, insoweit diesen Personen ein abgesondertes Rechtsmittel gegen den Beschluss oder das Recht zur sofortigen Exekutionsführung auf Grund des Beschlusses zusteht.“
  * § 64 Abs 2 Satz 3: „An Parteien und sonstige Beteiligter, welche bei der Verkündung nicht anwesend waren, ist in diesen Fällen und nebstdem in allen Fällen, in welchen die Leitung des Verfahrens es erfordert, die Zustellung einer schriftlichen Ausfertigung zu bewirken.“
  * § 64 Abs 3: „Wenn hienach die Zustellung einer schriftlichen Ausfertigung nicht zu erfolgen hat, begründet die mündliche Verkündung die Wirkung der Zustellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 63 (40 Treffer, nur die ersten zehn gelesen), § 63a (0 Treffer), § 63b (0 Treffer), § 64 (1 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 63, OGH **RS0000072** (`ECLI:AT:OGH0002:1979:RS0000072`, 3Ob88/79; 3Ob172/09d; 3Ob201/12y; 3Ob95/26f; 2026-09-29): »Die Frage, ob die Exekutionsbewilligung durch den Exekutionstitel gedeckt ist, kann nicht Gegenstand einer Impugnationsklage sein« Einordnung: Betrifft die Klage nach § 36, gerechnet in `Einwendungen35.klage36` (Grund der Deckung); hier nicht eigens modelliert.
* § 63, OGH **RS0002161** (`ECLI:AT:OGH0002:1977:RS0002161`, 3Ob63/77; 3Ob8/79; 10Ob511/88; 1Ob83/25z; 2025-06-24): »muß im Exekutionsverfahren jederzeit, daher auch nach rechtskräftiger Exekutionsbewilligung, Bedacht genommen werden« Einordnung: Betrifft eine Handlung, die der Verpflichtete ohne Mitwirkung eines Dritten nicht vornehmen kann (Bedacht auch nach rechtskräftiger Bewilligung, keine Klage nach § 35); nicht der Inhalt des Beschlusses nach § 63, nicht modelliert.
* § 63, OGH **RS0000116** (`ECLI:AT:OGH0002:1975:RS0000116`, 3Ob218/75; 3Ob241/75; 3Ob177/79; 10Ob4/22v; 2022-03-29): »so kann - solange das Exekutionsverfahren anhängig ist - nicht neuerlich eine völlig gleichartige Exekution zur Durchsetzung desselben Anspruches bewilligt werden. Dem steht die materielle Rechtskraft des ersten Exekutionsbewilligungsbeschlusses entgegen.« Einordnung: Über den Wortlaut hinaus; gerechnet in `neuerlich63` (siehe Spannungen).
* § 63, OGH **RS0002142** (`ECLI:AT:OGH0002:1958:RS0002142`, 3Ob552/57; 3Ob85/65; 3Ob86/68; 3Ob196/16v; 2016-11-23): »Ein Exekutionsbewilligungsbeschluß ist der Rechtskraft teilhaft.« Einordnung: Entspricht § 425 Abs 2 ZPO über § 78 EO (`ZPO.Beschluesse425.gerichtGebundenAnBeschluss`); Grundlage von `neuerlich63` (Satz `neuerlich63_sichten`).
* § 63, OGH **RS0129659** (`ECLI:AT:OGH0002:2014:RS0129659`, 3Ob125/14z; 2014-08-21): »Die Tragweite der Exekutionsbewilligung ist, auch wenn sie in Rechtskraft erwächst, auf die nach § 63 EO in den Exekutionsbewilligungsbeschluss aufzunehmenden Angaben beschränkt.« Einordnung: Bestätigt, dass die Angaben nach Z 1 bis 5 den Umfang der Bewilligung bestimmen (`inhalt63`); Quelle, kein eigener Rechtsprechungssatz.
* § 63, OGH **RS0032983** (`ECLI:AT:OGH0002:1994:RS0032983`, 3Ob15/94; 1Ob58/13f; 2013-05-21): »hat der Exekutionsvollzug erst dann begonnen, wenn die Ausfertigungen bei dem vom Bewilligungsgericht als Exekutionsgericht bezeichneten Gericht eingetroffen sind« Einordnung: Betrifft den Beginn des Vollzugs (§ 16 Abs 3, `Vollzug16.beginn16`) und die Bezeichnung nach Z 5; hier nicht eigens modelliert.
* § 63, OGH **RS0000622** (`ECLI:AT:OGH0002:1975:RS0000622`, 3Ob14/75; 3Ob126/79; 5Ob790/80; 3Ob16/12t; 2012-06-14): »so bindet diese Entscheidund im Falle ihrer Rechtskraft bei gleichbleibendem Sachverhalt für das weitere Verfahren sowohl das Gericht als auch die Parteien.« Einordnung: Bindung an die rechtskräftige Bewilligung wie RS0002142; in `neuerlich63_sichten` mit § 425 Abs 2 ZPO verbunden.
* § 63, OGH **RS0002032** (`ECLI:AT:OGH0002:1951:RS0002032`, 3Ob322/51; 2Ob668/51 (2Ob669/51 - 2Ob673/51); 3Ob467/56; 3Ob58/08p; 2008-06-11): »Hat der Verpflichtete den Anspruch nur gegen eine Zug um Zug zu erbringende Gegenleistung des betreibenden Gläubigers zu erfüllen, so ist dies in der Exekutionsbewilligung zum Ausdruck zu bringen.« Einordnung: Über die Aufzählung hinaus (‚insbesondere‘); gerechnet in `inhalt63` (Sicht Rechtsprechung, siehe Spannungen).
* § 63, LG Leoben **RLE0000019** (`ECLI:AT:LG00609:2005:RLE0000019`, 32R149/05i; 2005-07-11; Gericht zweiter Instanz): »Um dem Kind Verfahrenshilfe bewilligen zu können, müssen die Voraussetzungen des § 63 Abs 1 ZPO auch bei der naturalunterhaltspflichtigen Mutter vorliegen.« Einordnung: Betrifft § 63 ZPO (Verfahrenshilfe), nicht § 63 EO; nicht einschlägig.
* § 63, OGH **RS0002168** (`ECLI:AT:OGH0002:1980:RS0002168`, 3Ob177/79; 8ObA208/02z; 2002-11-07): »ergreift die Exekution auf die Bezüge aus dem Arbeits- oder Dienstverhältnis auch den fingierten Arbeitslohn, sodaß es einer neuen Exekutionsbewilligung auch dann nicht bedarf« Einordnung: Umfang der Forderungsexekution (§ 10 LPfG, §§ 290 ff); nicht einschlägig für § 63, nicht modelliert.
* § 64, OGH **RS0117667** (`ECLI:AT:OGH0002:2003:RS0117667`, 3Ob96/03v; 3Ob53/07a; 2007-06-28): »Im Exekutionsverfahren beträgt die Frist für den Rekurs gegen einen Aufhebungsbeschluss zweiter Instanz vierzehn Tage, auch wenn das Rekursverfahren zweiseitig ist« Einordnung: Betrifft die Rekursfrist (§ 521 ZPO über § 78 EO), nicht § 64; gerechnet in `Rekurs65.rekursfristEnde65`.

## Spannungen

### Zug um Zug zu erbringende Gegenleistung im Bewilligungsbeschluss
**Art:** Ergänzung

**Wortlaut:** § 63 EO: „Der Beschluss, durch welchen die Exekution bewilligt wird, hat insbesondere zu enthalten:“ (`NOR40233582`)

**Rechtsprechung:** OGH RS0002032, zuletzt 2008: »Hat der Verpflichtete den Anspruch nur gegen eine Zug um Zug zu erbringende Gegenleistung des betreibenden Gläubigers zu erfüllen, so ist dies in der Exekutionsbewilligung zum Ausdruck zu bringen.«

**Modell:** `inhalt63` rechnet nach dem Wortlaut nur die Angaben der Z 1 bis 5 (‚insbesondere‘ lässt offen, was sonst hineingehört); nach der Rechtsprechung gehört die Zug-um-Zug-Verpflichtung dazu. Fehlt sie, ist der Inhalt nach dem Wortlaut `ja`, nach der Rechtsprechung `nein`, zusammen `offen` (`inhalt63_beispiele`).

### Keine zweite gleichartige Exekution während des anhängigen Verfahrens
**Art:** Ergänzung

**Wortlaut:** § 63 EO: „Der Beschluss, durch welchen die Exekution bewilligt wird, hat insbesondere zu enthalten:“ (`NOR40233582`); § 63 Z 3 EO: „die Angabe der anzuwendenden Exekutionsmittel;“ (`NOR40233582`)

**Rechtsprechung:** OGH RS0000116, zuletzt 2022: »so kann - solange das Exekutionsverfahren anhängig ist - nicht neuerlich eine völlig gleichartige Exekution zur Durchsetzung desselben Anspruches bewilligt werden.«

**Modell:** `neuerlich63` gibt nach dem Wortlaut ‚nicht geregelt‘ (§ 63 regelt den Inhalt, nicht eine zweite Bewilligung), nach der Rechtsprechung `ausgeschlossen`, wenn die Exekution völlig gleichartig ist und das erste Verfahren anhängig; beide Sichten zusammen `offen` (`neuerlich63_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach freier Überzeugung (§ 273 ZPO)‘ (§ 63a Abs 2 Satz 1):** Ob der Klammerverweis nur die Art der Festsetzung meint oder auch die Voraussetzung des § 273 Abs 1 ZPO (der Beweis ist gar nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen), sagt der Text nicht: Lesart als Eingabe (`LesartUeberzeugung63a`, `freieUeberzeugung63a_lesarten`).
* **‚Nach Eintritt der Rechtskraft‘ (§ 63a Abs 2 Satz 3):** Ob die Exekution auf Grund des Ersatzbeschlusses erst nach der Rechtskraft stattfindet (dann eine andere Bestimmung im Sinn des § 67 Abs 1) oder der Satz nur den Fall der Rechtskraft nennt, sagt der Text nicht (kein ‚erst‘): Lesart als Eingabe (`LesartRechtskraft63a`, `exekution63a_lesarten`).
* **Höchstbetrag der Mutwillensstrafe (§ 63b):** § 63b nennt nur den Mindestbetrag. Ob über § 78 Abs 1 EO der Höchstbetrag des § 220 Abs 1 ZPO (4 000 Euro) gilt, sagt der Text nicht: Lesart als Eingabe (`LesartHoechstbetrag63b`, `strafe63b_grenze`).
* **Beschluss bei einer Exekutionshandlung (§ 64 Abs 1 und 2):** Ein bei einer Exekutionshandlung gefasster Beschluss ist ‚außerhalb einer Tagsatzung gefasst‘ (Abs 1) und zugleich ein Beschluss nach Abs 2. Ob Abs 1 auch für ihn gilt, sagt der Text nicht: `zustellung64` gibt `offen` (`zustellung64_beispiele`).
* **‚über den im Exekutionsantrag genannten Exekutionstitel … verfügt‘ (§ 63a Abs 1):** Liegt ein Titel vor, der die Exekution nicht deckt oder von den Angaben abweicht, sagt der Text nicht, ob der Gläubiger über den genannten Titel verfügt: `verfuegt63a` gibt `offen`.

## Befunde

Das Modul `Bewilligung63` bildet §§ 63, 63a, 63b und 64 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Inhalt und ‚nur‘ (`inhalt63_beispiele`, `inhalt63_gegen_54`):** Ein Beschluss, dem eine Angabe der Z 1, 3 oder 5 fehlt, erfüllt § 63 nicht; die Bezeichnung der Vermögensteile (Z 4) zählt nur bei einer Exekution in das Vermögen. Bei variablen Zinsen ist ein angegebener, aber nicht feststehender prozentmäßiger Zinssatz nach § 63 Z 2 (‚nur … soweit er feststeht‘) ein Mangel, nach § 54 Abs 2 Z 2 lit c im Antrag nicht (`Antraege50.geld54`).
* **Ersatz und Einspruch (`ersatz63a_mit_54c`, `ersatz63a_beispiele`):** Für alle Einspruchsgründe gilt: Folgt aus dem Grund die Ersatzpflicht nach § 63a Abs 1 (bei feststehendem Vermögensnachteil), dann steht dem Verpflichteten gegen eine im vereinfachten Verfahren ergangene Bewilligung der Einspruch nach § 54c zu (`Bewilligungsverfahren54b.einspruch54c`); das ist genau der fehlende Titel samt Bestätigung.
* **Pauschalen (`einspruchskosten63a_grenze`, `kostenDritter63a_grenze`):** Die Kosten des Einspruchs sind 20 Euro, die Kosten des einbezogenen Dritten 50 Euro, außer höhere Kosten sind nachgewiesen; ein nachgewiesener Betrag bis zur Pauschale ändert nichts, ein Cent darüber gilt.
* **Rechtskräftiger Ersatzbeschluss als Titel (`exekution63a_titel1`):** Für alle Lesarten findet nach der Rechtskraft die Exekution statt, und ein rechtskräftiger Beschluss eines Zivilgerichts ist Exekutionstitel nach § 1 Z 1 (`Exekutionstitel1.titel1`).
* **Mutwillensstrafe (`strafe63b_grenze`):** Bei Mutwillen ist die Strafe aufzuerlegen; 99,99 Euro sind zu wenig, ab 100 Euro ist der Betrag zulässig (die Bemessung im Rahmen ist Ermessen); über 4 000 Euro hängt die Zulässigkeit davon ab, ob der Höchstbetrag des § 220 Abs 1 ZPO gilt (`ZPO.Strafen220.mutwillensstrafeZulaessig`). Ist der Mutwille offen, ist jeder Betrag `offen`.
* **Bekanntgabe wie in der ZPO, mit drei Abweichungen (`zustellung64_wie_427`, `verkuendung64_gegen_426`, `ausfertigung64_gegen_426`, `ausfertigungAbwesende64_wie_426`):** Außerhalb einer Tagsatzung (ohne andere angeordnete Form) rechnet § 64 Abs 1 für alle Eingaben wie § 427 Abs 1 ZPO, an Abwesende wie § 426 Abs 2 ZPO. Abweichend verlangt § 64 die Verkündung auch bei einer Exekutionshandlung, die Ausfertigung an Anwesende nur bei einem abgesonderten Rechtsmittel (nicht schon bei einem Rechtsmittel mit der nächsten Entscheidung), und er kennt keinen Verzicht auf die Zustellung (OGH RS0124527 zu § 426 ZPO).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ausdrücklich verneint oder von der Rechtsprechung ausgeschlossen = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘. Ob ein Beschluss die Angaben enthält, ist Tatsache; ob der Anspruch ‚genau‘ bezeichnet ist und ob ein Zinssatz feststeht, Wertung.
* Beträge in Cent. Ein nachgewiesener Betrag ersetzt die Pauschale, wenn er sie übersteigt (‚wenn … nicht höhere Kosten nachweist‘). Ob die Kosten dem Grunde nach zustehen, rechnen `ersatz63a` und `ersatzDritter63a`.
* § 63 Satz 1 nennt keine Rechtsfolge für einen unvollständigen Beschluss; `inhalt63` sagt nur, ob die Angaben enthalten sind.

## Mutationstest

Nachlauf nach dem Review (20. Dezember 2026, `tools/mutiere.py --def strafe63b --def auferlegung63b`, `-j 1`): `strafe63b` gibt seitdem bei offenem Mutwillen für jeden Betrag `offen` und liest ‚mindestens 100 Euro‘ als Rahmen (zulässiger Betrag); die Pflicht, die Strafe aufzuerlegen, rechnet `auferlegung63b`. 10 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 3 ungültig. `auferlegung63b` hat keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Bewilligung63/fix5/`): stets `besteht`, `ZPO.Revisionszulaessigkeit502.notwendigeBedingung` und `ZPO.FristenFestsetzung.befugnis` statt `ZPO.Revisionszulaessigkeit502.folgeWenn`, alle getötet von `strafe63b_grenze`.

Lauf (`tools/mutiere.py` mit `-j 1`, voll): 109 Mutanten, 97 gültig, 87 getötet, 10 überlebt, 12 ungültig. Alle zehn Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚und‘ in `zinsen63`, `inhalt63` und `ersatz63a` (kommutativ); vertauschte Lesarten in `freieUeberzeugungBeide63a`, `exekutionBeide63a` und `strafeBeide63b` (`Zustaendigkeit5b.beide5b` ist symmetrisch); in `einspruchskosten63a` und `kostenDritter63a` `≤` statt `<` und die Grenze um eins kleiner (bei einem Nachweis genau in Höhe der Pauschale ergeben beide Fassungen denselben Betrag). Da keine neuen Sätze nötig waren, war dieser Lauf der Endstand vor dem Review.

Handmutanten für `verkuendung64` (keine gültigen Werkzeug-Mutanten) und den Satz ohne brechenden Werkzeug-Mutanten `verkuendung64_gegen_426` (Kopien unter `~/scratch/eo/tmp-Bewilligung63/`): 3 Mutanten (Exekutionshandlung oder Tagsatzung ‚nicht geregelt‘, sonst `besteht`), alle getötet, unter anderem von `verkuendung64_gegen_426`.

## Nicht modelliert

Alle Stellen der §§ 63 bis 64 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Nicht abgebildet sind die Bemessung der Mutwillensstrafe im Einzelfall (‚mit Rücksicht auf die besonderen Umstände des Einzelfalls‘: Ermessen), die Höhe der Vermögensnachteile selbst (Eingabe), die Impugnationsklage (RS0000072, `Einwendungen35`), der Beginn des Vollzugs bei verschiedenen Gerichten (RS0032983, `Vollzug16`) die Rücksicht auf eine Handlung, die von einem Dritten abhängt (RS0002161), und die Rechtssätze RLE0000019 und RS0002168, die nicht § 63 EO betreffen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63, 63a, 63b, 64 EO, OGH RS0000116, RS0002032 | `ersatz63a_mit_54c`, `inhalt63_gegen_54`, `strafe63b_grenze`, `zustellung64_wie_427`, `ausfertigung64_gegen_426`

namespace AustrianLawLean.EO.Bewilligung63

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Bewilligungsverfahren54b (Grund54c)
open AustrianLawLean.EO.Einstellung39 (Grund39)

/-! ## Inhalt des Bewilligungsbeschlusses (§ 63) -/

/-- Was der Bewilligungsbeschluss enthält (§ 63 Z 1 bis 5) und was die Rechtsprechung dazu verlangt; Tatsachen außer der genauen Bezeichnung des Anspruchs und dem Feststehen des Zinssatzes (Wertungen). -/
structure Beschluss63 where
  /-- Z 1: Namen, Wohnort und Beschäftigung des betreibenden Gläubigers und des Verpflichteten sind angegeben. -/
  parteien : Bool
  /-- Z 2: Der Anspruch ist unter genauer Bezeichnung seines Inhalts und Gegenstands angegeben (Wertung). -/
  anspruch : Wertung
  /-- Z 2: Es werden Nebengebühren vollstreckt. -/
  nebengebuehren : Bool
  /-- Z 2: Die Nebengebühren sind bezeichnet. -/
  nebengebuehrenBezeichnet : Bool
  /-- Z 2: Die Zinsen, wie der Titel sie angibt (`Bewilligung7.Zinsangabe8a`); keine verzinsliche Forderung: `none`. -/
  zinsen : Option Bewilligung7.Zinsangabe8a
  /-- Z 2: Der Zinsfuß ist angegeben. -/
  zinsfuss : Bool
  /-- Z 2: Der Tag, von dem an die Zinsen rückständig sind, ist angegeben. -/
  tagRueckstand : Bool
  /-- Z 2: Ein prozentmäßiger Zinssatz ist angegeben. -/
  zinssatzAngegeben : Bool
  /-- Z 2: Der prozentmäßige Zinssatz steht fest (Wertung). -/
  zinssatzFeststeht : Wertung
  /-- Z 3: Die anzuwendenden Exekutionsmittel sind angegeben. -/
  exekutionsmittel : Bool
  /-- Z 4: Es ist eine Exekution in das Vermögen des Verpflichteten. -/
  inDasVermoegen : Bool
  /-- Z 4: Die heranzuziehenden Vermögensteile sind bezeichnet. -/
  vermoegensteile : Bool
  /-- Z 5: Das Exekutionsgericht ist bezeichnet. -/
  exekutionsgericht : Bool
  /-- Der Verpflichtete hat nur Zug um Zug gegen eine Gegenleistung zu erfüllen (OGH RS0002032). -/
  zugUmZug : Bool
  /-- Die Zug-um-Zug-Verpflichtung ist in der Bewilligung zum Ausdruck gebracht. -/
  zugUmZugAusgedrueckt : Bool
  deriving DecidableEq, Repr

/-- **§ 63 Z 2 (Zinsen):** Bei verzinslichen Forderungen sind Zinsfuß und Tag anzugeben, von dem an die Zinsen rückständig sind. Bei variablen Zinsen (`Antraege50.variabel54`) ist ein prozentmäßiger Zinssatz ‚nur anzugeben, soweit er feststeht‘: Ist er angegeben, muss er feststehen; ist er nicht angegeben, darf er nicht feststehen (Wertung, Kleene). Ohne Zinsen `ja`.
    * @key p63/z2 -/
def zinsen63 (b : Beschluss63) : Wertung :=
  match b.zinsen with
  | none => .ja
  | some z =>
    let grund := Wertung.ofBool (b.zinsfuss && b.tagRueckstand)
    if Antraege50.variabel54 z then
      Wertung.und grund (if b.zinssatzAngegeben then b.zinssatzFeststeht else Wertung.nicht b.zinssatzFeststeht)
    else grund

/-- **§ 63 (je Sicht):** Enthält der Beschluss, was er ‚insbesondere zu enthalten‘ hat? Z 1, Z 3, Z 5 (Tatsachen), Z 4 nur bei einer Exekution in das Vermögen, Z 2 mit der genauen Bezeichnung des Anspruchs (Wertung), den Nebengebühren (nur wenn welche vollstreckt werden) und den Zinsen (`zinsen63`); Kleene-‚und‘. Nach dem **Wortlaut** nur diese Angaben (‚insbesondere‘ lässt offen, was sonst hineingehört); nach der **Rechtsprechung** auch die Zug-um-Zug-Verpflichtung (OGH RS0002032). Eine Rechtsfolge für einen unvollständigen Beschluss nennt § 63 nicht.
    * @key p63/t1/satz1
    * @key p63/z1
    * @key p63/z2
    * @key p63/z3
    * @key p63/z4
    * @key p63/z5 -/
def inhalt63 (s : Sicht5b) (b : Beschluss63) : Wertung :=
  let basis := Wertung.und
    (Wertung.ofBool (b.parteien && b.exekutionsmittel && (!b.inDasVermoegen || b.vermoegensteile) && b.exekutionsgericht &&
      (!b.nebengebuehren || b.nebengebuehrenBezeichnet)))
    (Wertung.und b.anspruch (zinsen63 b))
  match s with
  | .wortlaut => basis
  | .rechtsprechung => Wertung.und basis (Wertung.ofBool (!b.zugUmZug || b.zugUmZugAusgedrueckt))

/-- **§ 63 (beide Sichten):** gleich, dann diese Wertung; sonst `offen`.
    * @key p63/t1/satz1 -/
def inhaltBeide63 (b : Beschluss63) : Wertung :=
  if inhalt63 .wortlaut b = inhalt63 .rechtsprechung b then inhalt63 .wortlaut b else .offen

/-- **OGH RS0000116 (je Sicht):** Kann während des anhängigen Verfahrens eine völlig gleichartige Exekution (dasselbe Exekutionsmittel) zur Durchsetzung desselben Anspruchs neuerlich bewilligt werden? Der **Wortlaut** des § 63 sagt dazu nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** nicht (`ausgeschlossen`), wegen der materiellen Rechtskraft der ersten Bewilligung (RS0002142, RS0000622); eine nicht gleichartige Exekution oder ein beendetes Verfahren nennt der Rechtssatz nicht.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 63. -/
def neuerlich63 (s : Sicht5b) (gleichartig anhaengig : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if gleichartig && anhaengig then .ausgeschlossen else .nichtGeregelt

/-! ## Ersatz (§ 63a) -/

/-- **§ 63a Abs 1 (Hilfe):** Verfügt der betreibende Gläubiger über den im Antrag genannten Exekutionstitel samt Bestätigung der Vollstreckbarkeit, gemessen am Einspruchsgrund nach § 54c (`Bewilligungsverfahren54b.Grund54c`)? Fehlt der Titel samt Bestätigung: `nein`. Liegt ein Titel vor, der die Exekution nicht deckt, von den Angaben abweicht oder nachträglich geändert wurde: Der Text sagt nicht, ob er dann über den ‚genannten‘ Titel verfügt (`offen`). Ein anderer Grund lässt den Titel samt Bestätigung bestehen: `ja`.
    * @key p63a/abs1 -/
def verfuegt63a : Grund54c → Wertung
  | .titelFehlt => .nein
  | .nichtGedeckt => .offen
  | .abweichung => .offen
  | .nachtraeglicheAenderung => .offen
  | .anderer => .ja

/-- **§ 63a Abs 1:** Hat der betreibende Gläubiger dem Verpflichteten die verursachten Vermögensnachteile zu ersetzen? Wenn die Exekution bewilligt wurde (`bewilligt`), der Gläubiger nicht über den genannten Titel samt Bestätigung verfügt (`verfuegt`, etwa `verfuegt63a`) und ein von der Bewilligung verursachter Vermögensnachteil vorliegt (`nachteil`; beides Wertungen, Kleene-‚und‘): `besteht`; sonst sagt Abs 1 nichts (‚nicht geregelt‘). Ohne Bewilligung ‚nicht geregelt‘.
    * @key p63a/abs1 -/
def ersatz63a (bewilligt : Bool) (verfuegt nachteil : Wertung) : Ausgang :=
  if bewilligt then folgeWenn (Wertung.und (Wertung.nicht verfuegt) nachteil) else .nichtGeregelt

/-- **§ 63a Abs 2 Satz 1:** Hat das Exekutionsgericht die Höhe des Ersatzes festzusetzen? ‚auf Antrag des Verpflichteten‘ (`antrag`), wenn der Ersatz besteht (`ersatz`, etwa `ersatz63a`): `besteht`; ist der Ersatz offen, `offen`; ohne Antrag oder ohne Ersatz sagt Satz 1 nichts.
    * @key p63a/abs2/satz1 -/
def festsetzung63a (antrag : Bool) (ersatz : Ausgang) : Ausgang :=
  if antrag then
    match ersatz with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-- Wie weit der Klammerverweis ‚nach freier Überzeugung (§ 273 ZPO)‘ reicht (Lesart, keine Voreinstellung). -/
inductive LesartUeberzeugung63a where
  /-- Nur die Art der Festsetzung: Das Gericht setzt die Höhe stets nach freier Überzeugung fest. -/
  | nurArt
  /-- Mit der Voraussetzung des § 273 Abs 1 ZPO: Der Beweis über die Höhe ist gar nicht oder nur mit unverhältnismäßigen Schwierigkeiten zu erbringen. -/
  | mitVoraussetzung273
  deriving DecidableEq, Repr

/-- **§ 63a Abs 2 Satz 1 mit § 273 ZPO (eine Lesart):** Darf das Exekutionsgericht die Höhe nach freier Überzeugung festsetzen? Besteht der Ersatz, nach `LesartUeberzeugung63a.nurArt` stets (`besteht`); nach `LesartUeberzeugung63a.mitVoraussetzung273` über `ZPO.Beweisregeln266.betragFreiFestsetzbar` (der Ersatz steht dem Grunde nach fest, Beweis unzumutbar: Wertung). Ist der Ersatz offen, `offen`; besteht er nicht, nach der ersten Lesart ‚nicht geregelt‘, nach der zweiten wie § 273 ZPO (`ausgeschlossen`).
    * @key p63a/abs2/satz1 -/
def freieUeberzeugung63a (l : LesartUeberzeugung63a) (ersatz : Ausgang) (beweisUnzumutbar : Wertung) : Ausgang :=
  if ersatz = .offen then .offen
  else match l with
    | .nurArt => if ersatz = .besteht then .besteht else .nichtGeregelt
    | .mitVoraussetzung273 => ZPO.Beweisregeln266.betragFreiFestsetzbar (ersatz = .besteht) beweisUnzumutbar

/-- **§ 63a Abs 2 Satz 1 mit § 273 ZPO (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p63a/abs2/satz1 -/
def freieUeberzeugungBeide63a (ersatz : Ausgang) (beweisUnzumutbar : Wertung) : Ausgang :=
  beide5b (freieUeberzeugung63a .nurArt ersatz beweisUnzumutbar) (freieUeberzeugung63a .mitVoraussetzung273 ersatz beweisUnzumutbar)

/-- **§ 63a Abs 2 Satz 2:** Die Kosten des Einspruchs in Cent: 20 Euro (2 000 Cent), ‚wenn der Verpflichtete nicht höhere Kosten nachweist‘; weist er höhere nach (`nachgewiesen`), diese. Ohne Nachweis (Eingabe `none`) oder bei einem nachgewiesenen Betrag bis 20 Euro: 2 000 Cent.
    * @key p63a/abs2/satz2 -/
def einspruchskosten63a (nachgewiesen : Option Nat) : Nat :=
  match nachgewiesen with
  | some n => if 2000 < n then n else 2000
  | none => 2000

/-- Wie ‚Nach Eintritt der Rechtskraft findet … statt‘ zu lesen ist (Lesart, keine Voreinstellung). -/
inductive LesartRechtskraft63a where
  /-- Erst nach der Rechtskraft (eine andere Bestimmung im Sinn des § 67 Abs 1). -/
  | erstNachRechtskraft
  /-- Der Satz nennt nur den Fall der Rechtskraft; vorher sagt er nichts (kein ‚erst‘). -/
  | nurFallDerRechtskraft
  deriving DecidableEq, Repr

/-- **§ 63a Abs 2 Satz 3 (eine Lesart):** Findet auf Grund des Ersatzbeschlusses Exekution auf das Vermögen des betreibenden Gläubigers statt? Nach Eintritt der Rechtskraft (`rechtskraeftig`): `besteht`. Vorher nach `LesartRechtskraft63a.erstNachRechtskraft` `ausgeschlossen`, nach `LesartRechtskraft63a.nurFallDerRechtskraft` ‚nicht geregelt‘.
    * @key p63a/abs2/satz3 -/
def exekution63a (l : LesartRechtskraft63a) (rechtskraeftig : Bool) : Ausgang :=
  if rechtskraeftig then .besteht
  else match l with
    | .erstNachRechtskraft => .ausgeschlossen
    | .nurFallDerRechtskraft => .nichtGeregelt

/-- **§ 63a Abs 2 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p63a/abs2/satz3 -/
def exekutionBeide63a (rechtskraeftig : Bool) : Ausgang :=
  beide5b (exekution63a .erstNachRechtskraft rechtskraeftig) (exekution63a .nurFallDerRechtskraft rechtskraeftig)

/-- **§ 63a Abs 3 Satz 1 (Hilfe):** Steht fest, dass durch die neue Anschrift oder den neuen Namen ein Dritter als Verpflichteter einbezogen wurde? ‚insbesondere durch Einstellung der Exekution nach § 39 Abs. 1 Z 10‘: Ist die Exekution gegen ihn nach Z 10 eingestellt (`Einstellung39.Grund39.z10`), `ja`; sonst die Wertung `sonst`.
    * @key p63a/abs3/satz1 -/
def feststehend63a (einstellung : Option Grund39) (sonst : Wertung) : Wertung :=
  if einstellung = some .z10 then .ja else sonst

/-- **§ 63a Abs 3 Satz 1:** Hat der betreibende Gläubiger dem einbezogenen Dritten (als Verpflichteten) die notwendigen Kosten zu ersetzen? Wenn er im Exekutionsantrag oder einem sonstigen Antrag eine neue Anschrift oder einen neuen Namen des Schuldners angegeben hat (`neueAngabe`) und feststeht, dass dadurch ein Dritter einbezogen wurde (`feststehend63a`): `besteht`; offen bleibt offen; sonst ‚nicht geregelt‘.
    * @key p63a/abs3/satz1 -/
def ersatzDritter63a (neueAngabe : Bool) (einstellung : Option Grund39) (dritterEinbezogen : Wertung) : Ausgang :=
  if neueAngabe then folgeWenn (feststehend63a einstellung dritterEinbezogen) else .nichtGeregelt

/-- **§ 63a Abs 3 Satz 2:** Diese Kosten in Cent: 50 Euro (5 000 Cent), ‚wenn nicht höhere Kosten nachgewiesen werden‘; sonst die nachgewiesenen (`nachgewiesen`). Ohne Nachweis (Eingabe `none`) oder bei einem nachgewiesenen Betrag bis 50 Euro: 5 000 Cent.
    * @key p63a/abs3/satz2 -/
def kostenDritter63a (nachgewiesen : Option Nat) : Nat :=
  match nachgewiesen with
  | some n => if 5000 < n then n else 5000
  | none => 5000

/-! ## Mutwillensstrafe (§ 63b) -/

/-- Ob über § 78 Abs 1 EO der Höchstbetrag des § 220 Abs 1 ZPO gilt (Lesart, keine Voreinstellung). -/
inductive LesartHoechstbetrag63b where
  /-- § 63b nennt nur den Mindestbetrag; ein Höchstbetrag gilt nicht. -/
  | ohneHoechstbetrag
  /-- Der Höchstbetrag einer Mutwillensstrafe nach § 220 Abs 1 ZPO (4 000 Euro) gilt sinngemäß. -/
  | wie220ZPO
  deriving DecidableEq, Repr

/-- **§ 63b:** Ist dem betreibenden Gläubiger eine Mutwillensstrafe aufzuerlegen? ‚Wurde die Exekutionsbewilligung mutwillig erwirkt‘ (`mutwillig`, Wertung), ‚so ist … eine … Mutwillensstrafe … aufzuerlegen‘: `besteht`; offen bleibt offen; sonst sagt § 63b nichts (eine Strafe nach anderer Grundlage, etwa § 220 ZPO über § 78 EO, bleibt möglich). Die Höhe rechnet `strafe63b`.
    * @key p63b/t1 -/
def auferlegung63b (mutwillig : Wertung) : Ausgang :=
  folgeWenn mutwillig

/-- **§ 63b (eine Lesart):** Ist eine Mutwillensstrafe in Höhe von `betragCent` mit § 63b verträglich? ‚von mindestens 100 Euro‘ ist ein Mindestmaß; die Höhe ist ‚mit Rücksicht auf die besonderen Umstände des Einzelfalls‘ zu bemessen (Ermessen, nicht gerechnet). `besteht` heißt daher nur, dass der Betrag im zulässigen Rahmen liegt, nicht, dass genau er aufzuerlegen ist. Wurde die Bewilligung mutwillig erwirkt (`mutwillig`, Wertung): unter 10 000 Cent `ausgeschlossen`; ab 100 Euro nach `LesartHoechstbetrag63b.ohneHoechstbetrag` `besteht`, nach `LesartHoechstbetrag63b.wie220ZPO` bis 4 000 Euro (`ZPO.Strafen220.mutwillensstrafeZulaessig`). Nicht mutwillig: ‚nicht geregelt‘ (§ 63b gilt nicht; eine Strafe nach anderer Grundlage, auch unter 100 Euro, bleibt möglich). Offen: `offen` für jeden Betrag, weil die beiden Fälle ‚mutwillig‘ und ‚nicht mutwillig‘ nie dasselbe ergeben. Betrag null (keine Strafe): `none`.
    * @key p63b/t1 -/
def strafe63b (l : LesartHoechstbetrag63b) (mutwillig : Wertung) (betragCent : Nat) : Option Ausgang :=
  if betragCent = 0 then none
  else
    let hoehe : Ausgang :=
      if betragCent < 10000 then .ausgeschlossen
      else match l with
        | .ohneHoechstbetrag => .besteht
        | .wie220ZPO => ZPO.Strafen220.mutwillensstrafeZulaessig betragCent
    match mutwillig with
    | .nein => some .nichtGeregelt
    | .ja => some hoehe
    | .offen => some .offen

/-- **§ 63b (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. Betrag null: `none`.
    * @key p63b/t1 -/
def strafeBeide63b (mutwillig : Wertung) (betragCent : Nat) : Option Ausgang :=
  match strafe63b .ohneHoechstbetrag mutwillig betragCent, strafe63b .wie220ZPO mutwillig betragCent with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Bekanntgabe der Beschlüsse (§ 64) -/

/-- Wo der Beschluss gefasst wurde (§ 64). -/
inductive Ort64 where
  /-- Während einer Tagsatzung. -/
  | tagsatzung
  /-- Bei einer Exekutionshandlung (außerhalb einer Tagsatzung). -/
  | exekutionshandlung
  /-- Sonst außerhalb einer Tagsatzung. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 64 Abs 1 Satz 1:** Ist der Beschluss den Parteien und den sonst zu verständigenden Personen durch Zustellung einer schriftlichen Ausfertigung bekanntzugeben? Außerhalb einer Tagsatzung `besteht`, ‚sofern nicht im einzelnen Falle eine andere Form der Mitteilung angeordnet ist‘ (`andereForm`: dann ‚nicht geregelt‘). In einer Tagsatzung sagt Abs 1 nichts (es gilt Abs 2). Bei einer Exekutionshandlung (außerhalb einer Tagsatzung, aber nach Abs 2 zu verkünden) sagt der Text nicht, ob Abs 1 gilt: `offen`.
    * @key p64/abs1/satz1 -/
def zustellung64 (o : Ort64) (andereForm : Bool) : Ausgang :=
  if andereForm then .nichtGeregelt
  else match o with
    | .sonst => .besteht
    | .exekutionshandlung => .offen
    | .tagsatzung => .nichtGeregelt

/-- **§ 64 Abs 1 Satz 2:** Ist der Beschluss, durch den ein Antrag ohne Verhandlung oder Einvernehmung des Gegners abgewiesen wird, dem Gegner zuzustellen? ‚nur auf Ansuchen des Antragstellers‘: ohne Ansuchen `ausgeschlossen`; mit Ansuchen nach der Lesart zu ‚nur auf Ansuchen‘ (`ZPO.Beschluesse427.Lesart427Abs2`). Gleicher Wortlaut wie § 427 Abs 2 ZPO, gerechnet über `ZPO.Beschluesse427.zustellungAnGegnerBeiAbweisung` (dieselbe Lesart).
    * @key p64/abs1/satz2 -/
def abweisung64 (l : ZPO.Beschluesse427.Lesart427Abs2) (abgewiesenOhneEinvernehmung ansuchen : Bool) : Ausgang :=
  ZPO.Beschluesse427.zustellungAnGegnerBeiAbweisung l abgewiesenOhneEinvernehmung ansuchen

/-- **§ 64 Abs 2 Satz 1:** Ist der Beschluss zu verkünden? Während einer Tagsatzung oder bei einer Exekutionshandlung gefasst: `besteht`; sonst sagt Satz 1 nichts.
    * @key p64/abs2/satz1 -/
def verkuendung64 : Ort64 → Ausgang
  | .tagsatzung => .besteht
  | .exekutionshandlung => .besteht
  | .sonst => .nichtGeregelt

/-- **§ 64 Abs 2 Satz 2:** Ist der verkündete Beschluss einer bei der Verkündung anwesenden Partei oder einem anwesenden sonstigen Beteiligten (beide gleich) in schriftlicher Ausfertigung zuzustellen? ‚insoweit‘ ihr ein abgesondertes Rechtsmittel (`abgesondertesRechtsmittel`) oder das Recht zur sofortigen Exekutionsführung (`sofortigeExekution`) zusteht: `besteht`; sonst, bei Abwesenden und bei nicht verkündeten Beschlüssen sagt Satz 2 nichts.
    * @key p64/abs2/satz2 -/
def ausfertigungAnwesende64 (o : Ort64) (anwesend abgesondertesRechtsmittel sofortigeExekution : Bool) : Ausgang :=
  if verkuendung64 o = .besteht && anwesend && (abgesondertesRechtsmittel || sofortigeExekution) then .besteht
  else .nichtGeregelt

/-- **§ 64 Abs 2 Satz 3:** Ist einer bei der Verkündung nicht anwesenden Partei oder einem nicht anwesenden sonstigen Beteiligten eine schriftliche Ausfertigung zuzustellen? ‚in diesen Fällen‘ (abgesondertes Rechtsmittel oder sofortige Exekutionsführung) und wenn die Leitung des Verfahrens es erfordert (Wertung). Gleicher Wortlaut wie § 426 Abs 2 ZPO, gerechnet über `ZPO.Beschluesse425.ausfertigungAnAbwesende`; nur für verkündete Beschlüsse, sonst ‚nicht geregelt‘.
    * @key p64/abs2/satz3 -/
def ausfertigungAbwesende64 (o : Ort64) (anwesend rechtsmittelOderExekution : Bool) (leitungErfordert : Wertung) : Ausgang :=
  match o with
  | .sonst => .nichtGeregelt
  | _ => ZPO.Beschluesse425.ausfertigungAnAbwesende anwesend rechtsmittelOderExekution leitungErfordert

/-- **§ 64 Abs 3:** Begründet die mündliche Verkündung die Wirkung der Zustellung? ‚Wenn hienach die Zustellung einer schriftlichen Ausfertigung nicht zu erfolgen hat‘: Für einen verkündeten Beschluss ist zu prüfen, ob nach Abs 2 Satz 2 (Anwesende) oder Satz 3 (Abwesende) zuzustellen ist. Hat sie zu erfolgen, sagt Abs 3 nichts; ist das offen, `offen`; sonst `besteht`. Für nicht verkündete Beschlüsse sagt Abs 3 nichts.
    * @key p64/abs3 -/
def wirkung64 (o : Ort64) (anwesend abgesondertesRechtsmittel sofortigeExekution : Bool) (leitungErfordert : Wertung) : Ausgang :=
  if verkuendung64 o != .besteht then .nichtGeregelt
  else
    let z := if anwesend then ausfertigungAnwesende64 o anwesend abgesondertesRechtsmittel sofortigeExekution
      else ausfertigungAbwesende64 o anwesend (abgesondertesRechtsmittel || sofortigeExekution) leitungErfordert
    match z with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht

/-! ## Sätze -/

/-- Ein vollständiger Bewilligungsbeschluss für die Beispiele: Fahrnisexekution in das Vermögen, ohne Nebengebühren und Zinsen, ohne Zug-um-Zug-Verpflichtung.
    * Keine Stelle des Gesetzes; Beispiel. -/
def musterBeschluss63 : Beschluss63 :=
  { parteien := true, anspruch := .ja, nebengebuehren := false, nebengebuehrenBezeichnet := false, zinsen := none,
    zinsfuss := false, tagRueckstand := false, zinssatzAngegeben := false, zinssatzFeststeht := .offen,
    exekutionsmittel := true, inDasVermoegen := true, vermoegensteile := true, exekutionsgericht := true,
    zugUmZug := false, zugUmZugAusgedrueckt := false }

/-- **§ 63:** Vollständig: beide Sichten `ja`. Ohne Parteien (Z 1), Exekutionsmittel (Z 3), Vermögensteile bei Exekution in das Vermögen (Z 4) oder Exekutionsgericht (Z 5): `nein`; ohne Vermögensteile bei einer anderen Exekution `ja`. Anspruch nicht genau bezeichnet oder offen: `nein` bzw. `offen`; Nebengebühren vollstreckt, aber nicht bezeichnet: `nein`. Zug um Zug nicht ausgedrückt: Wortlaut `ja`, Rechtsprechung `nein`, beide `offen` (RS0002032). -/
theorem inhalt63_beispiele :
    inhalt63 .wortlaut musterBeschluss63 = .ja ∧ inhaltBeide63 musterBeschluss63 = .ja ∧
    inhalt63 .wortlaut { musterBeschluss63 with parteien := false } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with exekutionsmittel := false } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with vermoegensteile := false } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with vermoegensteile := false, inDasVermoegen := false } = .ja ∧
    inhalt63 .wortlaut { musterBeschluss63 with exekutionsgericht := false } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with anspruch := .nein } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with anspruch := .offen } = .offen ∧
    inhalt63 .wortlaut { musterBeschluss63 with nebengebuehren := true } = .nein ∧
    inhalt63 .wortlaut { musterBeschluss63 with nebengebuehren := true, nebengebuehrenBezeichnet := true } = .ja ∧
    inhalt63 .wortlaut { musterBeschluss63 with zugUmZug := true } = .ja ∧
    inhalt63 .rechtsprechung { musterBeschluss63 with zugUmZug := true } = .nein ∧
    inhaltBeide63 { musterBeschluss63 with zugUmZug := true } = .offen ∧
    inhalt63 .rechtsprechung { musterBeschluss63 with zugUmZug := true, zugUmZugAusgedrueckt := true } = .ja := by decide

/-- **§ 63 Z 2 (Zinsen):** Fester Zinssatz: Zinsfuß und Tag nötig (ohne Tag `nein`). Variable Zinsen mit Zinsfuß und Tag: Zinssatz angegeben und feststehend `ja`; angegeben, aber nicht feststehend `nein` (‚nur … soweit er feststeht‘); nicht angegeben und nicht feststehend `ja`; nicht angegeben, aber feststehend `nein`; offen `offen`. -/
theorem zinsen63_beispiele :
    zinsen63 { musterBeschluss63 with zinsen := some (.fest 400), zinsfuss := true, tagRueckstand := true } = .ja ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.fest 400), zinsfuss := true, tagRueckstand := false } = .nein ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.fest 400), zinsfuss := false, tagRueckstand := true } = .nein ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.prozentpunkteUeberBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := true, zinssatzFeststeht := .ja } = .ja ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.prozentpunkteUeberBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := true, zinssatzFeststeht := .nein } = .nein ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.erhoehterBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := false, zinssatzFeststeht := .nein } = .ja ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.erhoehterBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := false, zinssatzFeststeht := .ja } = .nein ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.prozentpunkteUeberBasis 400), zinsfuss := true, tagRueckstand := false, zinssatzAngegeben := true, zinssatzFeststeht := .ja } = .nein ∧
    zinsen63 { musterBeschluss63 with zinsen := some (.prozentpunkteUeberBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := true, zinssatzFeststeht := .offen } = .offen := by decide

/-- **§ 63 Z 2 gegen § 54 Abs 2 Z 2 lit c:** Variable Zinsen (vier Prozentpunkte über dem Basiszinssatz), ein prozentmäßiger Zinssatz ist angegeben, steht aber nicht fest: Im Antrag ist das kein Mangel (`Antraege50.geld54`: `ja`, der Antrag verlangt den Zinssatz nur ‚soweit er feststeht‘), im Bewilligungsbeschluss schon (`inhalt63`: `nein`, ‚nur anzugeben, soweit er feststeht‘). -/
theorem inhalt63_gegen_54 :
    Antraege50.geld54 { Antraege50.musterGeld54 with zinsen := some (.prozentpunkteUeberBasis 400), zinssatzAngegeben := true, zinssatzFeststeht := .nein } = some .ja ∧
    inhalt63 .wortlaut { musterBeschluss63 with zinsen := some (.prozentpunkteUeberBasis 400), zinsfuss := true, tagRueckstand := true, zinssatzAngegeben := true, zinssatzFeststeht := .nein } = .nein := by decide

/-- **OGH RS0000116 mit § 425 Abs 2 ZPO:** Die Bewilligung ist nicht bloß prozessleitend, das Gericht ist an sie gebunden (`ZPO.Beschluesse425.gerichtGebundenAnBeschluss`, RS0002142). Eine völlig gleichartige zweite Exekution während des anhängigen Verfahrens: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`, beide `offen`; nicht gleichartig oder nicht anhängig: ‚nicht geregelt‘. -/
theorem neuerlich63_sichten :
    ZPO.Beschluesse425.gerichtGebundenAnBeschluss .nein = .besteht ∧
    neuerlich63 .wortlaut true true = .nichtGeregelt ∧ neuerlich63 .rechtsprechung true true = .ausgeschlossen ∧
    beide5b (neuerlich63 .wortlaut true true) (neuerlich63 .rechtsprechung true true) = .offen ∧
    neuerlich63 .rechtsprechung false true = .nichtGeregelt ∧ neuerlich63 .rechtsprechung true false = .nichtGeregelt := by decide

/-- **§ 63a Abs 1:** Bewilligt ohne Titel samt Bestätigung, Nachteil verursacht: Ersatz `besteht`; Nachteil offen: `offen`; kein Nachteil: ‚nicht geregelt‘. Gläubiger verfügt über den Titel samt Bestätigung, oder keine Bewilligung: ‚nicht geregelt‘. Titel liegt vor, deckt aber nicht: `offen`. -/
theorem ersatz63a_beispiele :
    ersatz63a true (verfuegt63a .titelFehlt) .ja = .besteht ∧
    ersatz63a true (verfuegt63a .titelFehlt) .offen = .offen ∧
    ersatz63a true (verfuegt63a .titelFehlt) .nein = .nichtGeregelt ∧
    ersatz63a true (verfuegt63a .anderer) .ja = .nichtGeregelt ∧
    ersatz63a false (verfuegt63a .titelFehlt) .ja = .nichtGeregelt ∧
    ersatz63a true (verfuegt63a .nichtGedeckt) .ja = .offen ∧
    ersatz63a true (verfuegt63a .abweichung) .ja = .offen ∧
    ersatz63a true (verfuegt63a .nachtraeglicheAenderung) .ja = .offen := by decide

/-- **§ 63a Abs 1 mit § 54c Abs 1 (für alle Einspruchsgründe):** Folgt aus dem Grund bei feststehendem Nachteil die Ersatzpflicht, steht dem Verpflichteten gegen die im vereinfachten Verfahren ergangene Bewilligung der Einspruch zu (`Bewilligungsverfahren54b.einspruch54c`), und der Grund ist der fehlende Titel samt Bestätigung. -/
theorem ersatz63a_mit_54c (g : Grund54c) (h : ersatz63a true (verfuegt63a g) .ja = .besteht) :
    Bewilligungsverfahren54b.einspruch54c true true g = .besteht ∧ g = .titelFehlt := by
  cases g <;> simp_all [ersatz63a, verfuegt63a, folgeWenn, Wertung.und, Wertung.nicht, Bewilligungsverfahren54b.einspruch54c,
    Bewilligungsverfahren54b.grund54c]

/-- **§ 63a Abs 2 Satz 1:** Antrag und Ersatz: festzusetzen (`besteht`); Ersatz offen: `offen`; ohne Antrag oder ohne Ersatz: ‚nicht geregelt‘. -/
theorem festsetzung63a_beispiele :
    festsetzung63a true .besteht = .besteht ∧ festsetzung63a true .offen = .offen ∧
    festsetzung63a false .besteht = .nichtGeregelt ∧ festsetzung63a true .nichtGeregelt = .nichtGeregelt := by decide

/-- **§ 63a Abs 2 Satz 1, Lesarten:** Besteht der Ersatz und ist der Beweis zumutbar, darf das Gericht nach der ersten Lesart nach freier Überzeugung festsetzen (`besteht`), nach der zweiten nicht (`ausgeschlossen`); zusammen `offen`. Ist der Beweis unzumutbar, beide `besteht`; ist der Ersatz offen, `offen`. -/
theorem freieUeberzeugung63a_lesarten :
    freieUeberzeugung63a .nurArt .besteht .nein = .besteht ∧
    freieUeberzeugung63a .mitVoraussetzung273 .besteht .nein = .ausgeschlossen ∧
    freieUeberzeugungBeide63a .besteht .nein = .offen ∧
    freieUeberzeugungBeide63a .besteht .ja = .besteht ∧
    freieUeberzeugung63a .mitVoraussetzung273 .besteht .offen = .offen ∧
    freieUeberzeugungBeide63a .offen .ja = .offen ∧
    freieUeberzeugung63a .nurArt .nichtGeregelt .ja = .nichtGeregelt ∧
    freieUeberzeugung63a .mitVoraussetzung273 .nichtGeregelt .ja = .ausgeschlossen := by decide

/-- **§ 63a Abs 2 Satz 2, Grenze:** Ohne Nachweis 20 Euro; nachgewiesen 19,99 Euro oder genau 20 Euro: 20 Euro; 20,01 Euro: 20,01 Euro. -/
theorem einspruchskosten63a_grenze :
    einspruchskosten63a none = 2000 ∧ einspruchskosten63a (some 1999) = 2000 ∧
    einspruchskosten63a (some 2000) = 2000 ∧ einspruchskosten63a (some 2001) = 2001 := by decide

/-- **§ 63a Abs 3 Satz 2, Grenze:** Ohne Nachweis 50 Euro; nachgewiesen genau 50 Euro: 50 Euro; 50,01 Euro: 50,01 Euro; 49,99 Euro: 50 Euro. -/
theorem kostenDritter63a_grenze :
    kostenDritter63a none = 5000 ∧ kostenDritter63a (some 4999) = 5000 ∧
    kostenDritter63a (some 5000) = 5000 ∧ kostenDritter63a (some 5001) = 5001 := by decide

/-- **§ 63a Abs 2 Satz 3, Lesarten:** Nach der Rechtskraft beide `besteht`; vorher ‚erst nach‘ `ausgeschlossen`, ‚nur der Fall‘ ‚nicht geregelt‘, zusammen `offen`. -/
theorem exekution63a_lesarten :
    exekution63a .erstNachRechtskraft true = .besteht ∧ exekution63a .nurFallDerRechtskraft true = .besteht ∧
    exekution63a .erstNachRechtskraft false = .ausgeschlossen ∧ exekution63a .nurFallDerRechtskraft false = .nichtGeregelt ∧
    exekutionBeide63a true = .besteht ∧ exekutionBeide63a false = .offen := by decide

/-- **§ 63a Abs 2 Satz 3 mit § 1 Z 1 (für alle Lesarten und Rechtsmittelwertungen):** Nach der Rechtskraft findet die Exekution auf Grund des Ersatzbeschlusses statt, und ein Beschluss eines Zivilgerichts, gegen den der Rechtszug ausgeschlossen ist, ist nach dem Wortlaut des § 1 Exekutionstitel (`Exekutionstitel1.titel1`). -/
theorem exekution63a_titel1 (l : LesartRechtskraft63a) (hemmend : Wertung) :
    exekution63a l true = .besteht ∧ Exekutionstitel1.titel1 .wortlaut (.urteil .ja hemmend) .ja = .besteht := by
  cases l <;> cases hemmend <;> decide

/-- **§ 63a Abs 3 Satz 1:** Neue Anschrift angegeben und Einstellung nach § 39 Abs 1 Z 10: Ersatz `besteht`, auch wenn die Einbeziehung sonst offen wäre; Einstellung aus anderem Grund (Z 6): es zählt die Wertung (offen bleibt offen, nein: ‚nicht geregelt‘); keine neue Angabe: ‚nicht geregelt‘. -/
theorem ersatzDritter63a_beispiele :
    ersatzDritter63a true (some .z10) .offen = .besteht ∧
    ersatzDritter63a true (some .z6) .offen = .offen ∧
    ersatzDritter63a true none .ja = .besteht ∧
    ersatzDritter63a true (some .z6) .nein = .nichtGeregelt ∧
    ersatzDritter63a false (some .z10) .ja = .nichtGeregelt := by decide

/-- **§ 63b, Grenzen:** Mutwillig: 99,99 Euro `ausgeschlossen`, 100 Euro zulässig (`besteht`, beide Lesarten); 4 000 Euro beide `besteht`; 4 000,01 Euro ohne Höchstbetrag `besteht`, mit § 220 ZPO `ausgeschlossen`, zusammen `offen`. Nicht mutwillig: ‚nicht geregelt‘, auch unter 100 Euro; offen: `offen`, auch unter 100 Euro. Null: `none`. Die Strafe ist bei Mutwillen aufzuerlegen (`besteht`), offen `offen`, sonst ‚nicht geregelt‘. -/
theorem strafe63b_grenze :
    strafe63b .ohneHoechstbetrag .ja 9999 = some .ausgeschlossen ∧ strafe63b .wie220ZPO .ja 9999 = some .ausgeschlossen ∧
    strafe63b .ohneHoechstbetrag .ja 10000 = some .besteht ∧ strafe63b .wie220ZPO .ja 10000 = some .besteht ∧
    strafe63b .wie220ZPO .ja 400000 = some .besteht ∧ strafe63b .ohneHoechstbetrag .ja 400001 = some .besteht ∧
    strafe63b .wie220ZPO .ja 400001 = some .ausgeschlossen ∧ strafeBeide63b .ja 400001 = some .offen ∧
    strafeBeide63b .ja 10000 = some .besteht ∧ strafeBeide63b .nein 10000 = some .nichtGeregelt ∧
    strafeBeide63b .offen 10000 = some .offen ∧ strafeBeide63b .offen 9999 = some .offen ∧
    strafeBeide63b .nein 9999 = some .nichtGeregelt ∧ strafe63b .wie220ZPO .offen 400001 = some .offen ∧
    strafe63b .ohneHoechstbetrag .ja 0 = none ∧ strafeBeide63b .ja 0 = none ∧
    auferlegung63b .ja = .besteht ∧ auferlegung63b .offen = .offen ∧ auferlegung63b .nein = .nichtGeregelt := by decide

/-- **§ 64 Abs 1 Satz 1:** Außerhalb einer Tagsatzung `besteht`, mit anderer angeordneter Form ‚nicht geregelt‘; in einer Tagsatzung ‚nicht geregelt‘; bei einer Exekutionshandlung `offen` (Wortlautfrage). -/
theorem zustellung64_beispiele :
    zustellung64 .sonst false = .besteht ∧ zustellung64 .sonst true = .nichtGeregelt ∧
    zustellung64 .tagsatzung false = .nichtGeregelt ∧ zustellung64 .exekutionshandlung false = .offen ∧
    zustellung64 .exekutionshandlung true = .nichtGeregelt := by decide

/-- **§ 64 Abs 1 Satz 1 wie § 427 Abs 1 ZPO (für alle Orte außer der Exekutionshandlung):** Ohne andere angeordnete Form ist die Zustellung genau dann geboten, wenn § 427 Abs 1 ZPO die Bekanntgabe durch Zustellung verlangt (`ZPO.Beschluesse427.bekanntgabeDurchZustellung`, außerhalb einer Tagsatzung). -/
theorem zustellung64_wie_427 (o : Ort64) (h : o ≠ .exekutionshandlung) :
    zustellung64 o false = ZPO.Beschluesse427.bekanntgabeDurchZustellung (o = .sonst) := by
  cases o <;> simp_all [zustellung64, ZPO.Beschluesse427.bekanntgabeDurchZustellung]

/-- **§ 64 Abs 1 Satz 2:** Abweisung ohne Einvernehmung des Gegners: ohne Ansuchen nach beiden Lesarten `ausgeschlossen`; mit Ansuchen ‚Pflicht‘ `besteht`, ‚nur notwendige Bedingung‘ ‚nicht geregelt‘; mit Einvernehmung ‚nicht geregelt‘. -/
theorem abweisung64_lesarten :
    abweisung64 .pflichtMitAnsuchen true false = .ausgeschlossen ∧ abweisung64 .nurNotwendigeBedingung true false = .ausgeschlossen ∧
    abweisung64 .pflichtMitAnsuchen true true = .besteht ∧ abweisung64 .nurNotwendigeBedingung true true = .nichtGeregelt ∧
    abweisung64 .pflichtMitAnsuchen false true = .nichtGeregelt := by decide

/-- **§ 64 Abs 2 Satz 1 gegen § 426 Abs 1 Satz 1 ZPO:** In einer Tagsatzung sind beide gleich (`besteht`); einen bei einer Exekutionshandlung (nicht in einer Verhandlung) gefassten Beschluss verlangt § 64 zu verkünden, § 426 ZPO nicht (`ZPO.Beschluesse425.beschlussZuVerkuenden`: ‚nicht geregelt‘). -/
theorem verkuendung64_gegen_426 :
    verkuendung64 .tagsatzung = ZPO.Beschluesse425.beschlussZuVerkuenden true ∧
    verkuendung64 .exekutionshandlung = .besteht ∧ ZPO.Beschluesse425.beschlussZuVerkuenden false = .nichtGeregelt ∧
    verkuendung64 .sonst = .nichtGeregelt := by decide

/-- **§ 64 Abs 2 Satz 2 gegen § 426 Abs 1 Satz 2 ZPO:** Anwesende Partei, abgesondertes Rechtsmittel: beide `besteht`. Nur ein Rechtsmittel mit der nächsten Entscheidung (kein abgesondertes), keine sofortige Exekution: § 426 ZPO `besteht` (Rechtsmittel grundsätzlich zulässig), § 64 ‚nicht geregelt‘. Verzicht auf die Zustellung: § 426 ZPO `ausgeschlossen` (OGH RS0124527), § 64 kennt ihn nicht (`besteht`). Sofortige Exekution allein: `besteht`; nicht anwesend oder nicht verkündet: ‚nicht geregelt‘. -/
theorem ausfertigung64_gegen_426 :
    ausfertigungAnwesende64 .tagsatzung true true false = .besteht ∧
    ZPO.Beschluesse425.ausfertigungAnAnwesende true true false false = .besteht ∧
    ausfertigungAnwesende64 .tagsatzung true false false = .nichtGeregelt ∧
    ZPO.Beschluesse425.ausfertigungAnAnwesende true true false true = .ausgeschlossen ∧
    ausfertigungAnwesende64 .exekutionshandlung true false true = .besteht ∧
    ausfertigungAnwesende64 .tagsatzung false true true = .nichtGeregelt ∧
    ausfertigungAnwesende64 .sonst true true true = .nichtGeregelt := by decide

/-- **§ 64 Abs 2 Satz 3 wie § 426 Abs 2 ZPO (für alle verkündeten Beschlüsse und Eingaben):** Die Zustellung an Abwesende rechnet wie dort (`ZPO.Beschluesse425.ausfertigungAnAbwesende`); bei einem nicht verkündeten Beschluss sagt Satz 3 nichts. -/
theorem ausfertigungAbwesende64_wie_426 (o : Ort64) (h : verkuendung64 o = .besteht) (a r : Bool) (w : Wertung) :
    ausfertigungAbwesende64 o a r w = ZPO.Beschluesse425.ausfertigungAnAbwesende a r w ∧
    ausfertigungAbwesende64 .sonst a r w = .nichtGeregelt := by
  cases o <;> simp_all [ausfertigungAbwesende64, verkuendung64]

/-- **§ 64 Abs 2 Satz 3:** Abwesende Partei: abgesondertes Rechtsmittel `besteht`; sonst wenn die Leitung es erfordert `besteht`, offen `offen`, nicht ‚nicht geregelt‘. -/
theorem ausfertigungAbwesende64_beispiele :
    ausfertigungAbwesende64 .tagsatzung false true .nein = .besteht ∧
    ausfertigungAbwesende64 .exekutionshandlung false false .ja = .besteht ∧
    ausfertigungAbwesende64 .tagsatzung false false .offen = .offen ∧
    ausfertigungAbwesende64 .tagsatzung false false .nein = .nichtGeregelt ∧
    ausfertigungAbwesende64 .tagsatzung true true .ja = .nichtGeregelt := by decide

/-- **§ 64 Abs 3:** Anwesende Partei ohne abgesondertes Rechtsmittel und ohne Exekutionsrecht: die Verkündung wirkt als Zustellung (`besteht`), wie nach § 426 Abs 3 ZPO (`ZPO.Beschluesse425.wirkungenDerZustellung`). Mit abgesondertem Rechtsmittel ist zuzustellen (‚nicht geregelt‘). Abwesende Partei: Leitung erfordert die Zustellung nicht: `besteht`; offen: `offen`; erfordert sie: ‚nicht geregelt‘. Nicht verkündeter Beschluss: ‚nicht geregelt‘. -/
theorem wirkung64_beispiele :
    wirkung64 .tagsatzung true false false .nein = .besteht ∧
    ZPO.Beschluesse425.wirkungenDerZustellung false true false = .besteht ∧
    wirkung64 .tagsatzung true true false .nein = .nichtGeregelt ∧
    wirkung64 .exekutionshandlung true false true .nein = .nichtGeregelt ∧
    wirkung64 .tagsatzung false false false .nein = .besteht ∧
    wirkung64 .tagsatzung false false false .offen = .offen ∧
    wirkung64 .tagsatzung false false false .ja = .nichtGeregelt ∧
    wirkung64 .tagsatzung false true false .nein = .nichtGeregelt ∧
    wirkung64 .sonst true false false .nein = .nichtGeregelt := by decide

end AustrianLawLean.EO.Bewilligung63
