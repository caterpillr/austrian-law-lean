# Strafprozess (StPO)

[← Alle Diagramme](diagramme.md)

Diese Seite zeigt Teile der formalisierten Strafprozeßordnung (`AustrianLawLean/StPO/`) in Bildern: den Gang eines Strafverfahrens, die Zuständigkeit im Hauptverfahren, die Untersuchungshaft,
die Rechtsmittel gegen Urteile und die Verweise zwischen den Hauptstücken. **Jeder Knoten ist ein Link**: Ein Klick führt zur Lean-Deklaration in der
[API-Dokumentation](docs/AustrianLawLean.html) (beim Verweisbild zur [Gesetzesseite](gesetze/stpo.html)), in der Liste unter dem Bild (zum Aufklappen) zusätzlich zum Gesetzestext im
[RIS](https://www.ris.bka.gv.at/).

Wie alles hier ist es **keine Rechtsauskunft** (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Die Diagramme zeigen, was das Modell rechnet, nicht, wie ein Gericht entscheiden würde.
Der Wortlaut der Normen steht in den Dateiköpfen der Module (RIS, geltende Fassung im Dezember 2026, CC BY 4.0).

So sind die Bilder zu lesen:

* Ein **Pfeil** ist ein Übergang; steht an ihm ‚ja‘ oder ‚nein‘, beantwortet er die Frage im Knoten davor. Ein **gestrichelter** Pfeil ist eine **Frist**.
* Die **Farbe** der Knoten: <span class="farbe besteht"></span> grün: trifft zu; <span class="farbe ausgeschlossen"></span> rot: unzulässig;
  <span class="farbe offen"></span> gelb: **offen**, eine Wertung oder eine Angabe fehlt; <span class="farbe ungeregelt"></span> grau: Ende des gezeichneten Wegs oder nicht geregelt; <span class="farbe start"></span> blau: Anfang.
* Bei den **Entscheidungsbäumen** (Zuständigkeit, Untersuchungshaft, Höchstdauer) ist für jeden Fall bewiesen: Der Weg, den die Funktion nimmt, folgt den Kanten und endet im passenden Knoten. Die **Fragetexte**
  in den Knoten sind von Hand geschrieben; dass sie die Prüfung richtig wiedergeben, ist nicht bewiesen.

## Gang eines Strafverfahrens

> **§ 190 StPO:** „Die Staatsanwaltschaft hat von der weiteren Verfolgung einer Straftat abzusehen und das Ermittlungsverfahren einzustellen, soweit und sobald sich ergibt, dass die dem Ermittlungsverfahren zu Grunde liegende Tat nicht mit gerichtlicher Strafe bedroht ist, die weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig wäre oder kein tatsächlicher Grund zu dessen weiterer Verfolgung besteht.“ (`NOR40267188`)
>
> **§ 210 Abs 1 StPO:** „Wenn auf Grund ausreichend geklärten Sachverhalts eine Verurteilung nahe liegt und kein Grund für die Einstellung des Verfahrens oder den Rücktritt von Verfolgung vorliegt, hat die Staatsanwaltschaft bei dem für das Hauptverfahren zuständigen Gericht Anklage einzubringen; beim Landesgericht als Geschworenen- oder Schöffengericht mit Anklageschrift, beim Landesgericht als Einzelrichter und beim Bezirksgericht mit Strafantrag.“ (`NOR40092952`)

Die erste Phase (Einstellung nach §§ 190 bis 192, Diversion, sonst weitere Verfolgung) folgt der Funktion `AustrianLawLean.StPO.Beendigung.ausgang`. **Alles danach ist von Hand gesetzt**; gebunden sind dort nur die
Fristen und die Form der Anklage. Die Diversion ist nur als Ergebnis gezeichnet; sie ist auch nach der Anklage möglich, das zeigt das Bild nicht.

<!-- SVG:stpo-ablauf|Diagramm des Gangs eines Strafverfahrens: Ermittlungsverfahren, Einstellung oder Diversion, Antrag auf Fortführung, Anklageschrift oder Strafantrag, Einspruch, Hauptverhandlung, Urteil, Anmeldung und Ausführung des Rechtsmittels; Fristen als gestrichelte Kanten -->

## Welches Gericht

> **§ 30 Abs 1 StPO** (Einleitung): „Dem Bezirksgericht obliegt das Hauptverfahren wegen Straftaten, die nur mit einer Geldstrafe oder mit einer Geldstrafe und einer ein Jahr nicht übersteigenden Freiheitsstrafe oder nur mit einer solchen Freiheitsstrafe bedroht sind, mit Ausnahme“ (`NOR40256408`; die Ausnahmen folgen im Gesetz)
>
> **§ 31 Abs 2 Z 1 StPO:** „Straftaten, die mit lebenslanger oder einer Freiheitsstrafe bedroht sind, deren Untergrenze mehr als fünf Jahre und deren Obergrenze mehr als zehn Jahre beträgt,“ (`NOR40279849`; Geschworenengericht)

Die Prüfung läuft vom Geschworenengericht abwärts. Wo eine Wertung offen ist (etwa ob die Amtsstellung ausgenützt wurde und damit das Höchstmaß steigt), endet der Weg im gelben Knoten.

<!-- SVG:stpo-zustaendigkeit|Entscheidungsbaum zur Zuständigkeit im Hauptverfahren nach §§ 30 und 31 StPO: gerichtlich strafbar, Geschworenengericht, Schöffengericht, Einzelrichter, sonst Bezirksgericht; offene Wertungen -->

## Untersuchungshaft

> **§ 173 Abs 1 Satz 1 StPO:** „Verhängung und Fortsetzung der Untersuchungshaft sind nur auf Antrag der Staatsanwaltschaft und nur dann zulässig, wenn der Beschuldigte einer bestimmten Straftat dringend verdächtig, vom Gericht zur Sache und zu den Voraussetzungen der Untersuchungshaft vernommen worden ist und einer der im Abs. 2 angeführten Haftgründe vorliegt.“ (`NOR40281254`)

Die Voraussetzungen folgen der Funktion `AustrianLawLean.StPO.Haft.pruefeUhaft`. Die Fragen ‚Steht fest, dass …‘ verneint der Weg auch dann, wenn die Antwort offen ist; offene Punkte werden erst am Ende gemeldet (gelb).
‚Zulässig‘ gilt für die Tatsachen, die dem Modell mitgegeben werden (etwa Fluchtgefahr).

<!-- SVG:stpo-uhaft|Entscheidungsbaum der Voraussetzungen der Untersuchungshaft nach § 173 StPO: Antrag, dringender Tatverdacht, Vernehmung, Haftgrund, Verhältnismäßigkeit, gelindere Mittel, andere Haft; Ergebnisse zulässig, unzulässig oder offen -->

### Haftfristen und Höchstdauer

> **§ 175 Abs 2 StPO:** „Die Haftfrist beträgt 1. 14 Tage ab Verhängung der Untersuchungshaft, 2. einen Monat ab erstmaliger Fortsetzung der Untersuchungshaft, 3. zwei Monate ab weiterer Fortsetzung der Untersuchungshaft.“ (`NOR40189439`)
>
> **§ 178 Abs 1 StPO** (Einleitung): „Bis zum Beginn der Hauptverhandlung darf die Untersuchungshaft folgende Fristen nicht übersteigen:“ (`NOR40164026`)

Links die Folge der Haftfristen, rechts der Baum zur Höchstdauer. Die Voraussetzungen, unter denen die Haft über sechs Monate hinaus dauern darf (§ 178 Abs 2), und die neuerliche Haft (Abs 3) stehen nicht im Bild.

<!-- SVG:stpo-haftfristen|Haftfristen nach § 175 StPO (14 Tage, ein Monat, zwei Monate, bis zur Anklage) und Höchstdauer der Untersuchungshaft nach § 178 StPO (zwei, sechs, zwölf oder 24 Monate) -->

## Rechtsmittel

> **§ 284 Abs 1 Satz 1 StPO:** „Die Nichtigkeitsbeschwerde ist binnen drei Tagen nach Verkündung des Urteiles beim Landesgericht anzumelden.“ (`NOR40267192`)
>
> **§ 463 StPO** (Auszug): „Gegen Urteile der Bezirksgerichte, die gegen einen Anwesenden ergangen sind, ist nur das Rechtsmittel der Berufung zulässig“ (`NOR40093569`)

Das Bild zeigt je Gericht die Rechtsmittel gegen Urteile, ihre Fristen und die Instanz. Die Frist der Nichtigkeitsbeschwerde zählt das Modell als vier Wochen mit Verschiebung auf den nächsten Werktag, die der
Berufung im Bild als 28 Tage ohne Verschiebung.

<!-- SVG:stpo-rechtsmittel|Rechtsmittel gegen Urteile des Bezirksgerichts, des Einzelrichters, des Schöffen- und des Geschworenengerichts mit Anmelde- und Ausführungsfrist und zuständigem Rechtsmittelgericht -->

## Verweise zwischen den Hauptstücken

Eine Kante von `a` nach `b` heißt, dass Paragraphen des Hauptstücks `a` Paragraphen des Hauptstücks `b` zitieren; an der Kante steht die Zahl der verschiedenen Paare. Es sind **Textverweise**, keine Aussage über
Rechtsfolgen. Gezeichnet ist nur, was **mindestens acht** Paare zählt; die Schlussbestimmungen (§§ 514 bis 517) zeichnet das Bild nicht als Ausgangspunkt, weil sie Paragraphen aus fast dem ganzen Gesetz
nennen. **Ein fehlender Pfeil heißt also nicht, dass es keinen Verweis gibt.** Ein Knoten je Modul wie bei der ZPO wäre bei rund 200 Modulen nicht lesbar.

Die Daten sind erzeugt: `tools/stpo_verweise.py` liest die Überschriften des Gesetzes und die sicheren Textverweise (`tools/verweisgraph.py`, aus dem Zwischenspeicher der RIS-Gesamtfassung).

<!-- SVG:stpo-verweise|Verweise zwischen den Hauptstücken der StPO ab acht zitierenden Paragraphenpaaren; Knoten sind die Hauptstücke mit Überschrift und Paragraphen -->

**Nicht gezeichnet** (kein Pfeil ab der Schwelle):

<!-- STPO_OHNE_VERWEIS -->

## Was bewiesen ist

* **Ablauf:** Für jede Lage endet die erste Phase im Knoten, der dem Ergebnis von `ausgang` entspricht, folgt den Kanten, und ‚ja‘ und ‚nein‘ stehen an der richtigen Kante
  (`AustrianLawLean.StPO.DiagrammAblauf.ablaufWeg_endet_im_ergebnis`, `AustrianLawLean.StPO.DiagrammAblauf.ablaufWeg_antworten`). Die Fristen an den Kanten sind die der Funktionen
  (`AustrianLawLean.StPO.DiagrammAblauf.einspruchsfrist_diagramm`), die Form der Anklage die von `anklageform` (`AustrianLawLean.StPO.DiagrammAblauf.form_kanten`).
* **Zuständigkeit:** Der Weg endet bei einem Gericht genau dann, wenn dieses zuständig ist (`AustrianLawLean.StPO.DiagrammZustaendigkeit.zustaendigkeitWeg_besteht`); bei ‚offen‘ ist keines festgestellt.
* **Untersuchungshaft:** Der Weg endet im Ergebnis von `pruefeUhaft` (`AustrianLawLean.StPO.DiagrammHaft.uhaftWeg_endet_im_ergebnis`); Fristen und Höchstdauer sind die der Funktionen
  (`AustrianLawLean.StPO.DiagrammHaft.haftfrist_kanten`, `AustrianLawLean.StPO.DiagrammHaft.hoechstdauerWeg_endet_im_ergebnis`).
* **Rechtsmittel:** Eine Kette ist genau dann gezeichnet, wenn die Funktion eine Anmeldefrist nennt, und endet beim Gericht der Funktion (`AustrianLawLean.StPO.DiagrammRechtsmittel.kanten_nur_mit_frist`,
  `AustrianLawLean.StPO.DiagrammRechtsmittel.instanz_kanten`).
* **Verweise:** Gezeichnet sind genau die Verweise der Daten ab der Schwelle, ohne jene aus den Schlussbestimmungen (`AustrianLawLean.StPO.DiagrammVerweise.kanten_genau_ab_schwelle`).
* **Jeder Knoten ist ein Link** (`AustrianLawLean.StPO.DiagrammAblauf.ablauf_verlinkt`, `AustrianLawLean.StPO.DiagrammVerweise.diagramm_verlinkt` und die entsprechenden Sätze der anderen Module).

## Nicht modelliert

* Die Vorbereitung und der Ablauf der Hauptverhandlung, die Zuweisung an ein anderes Gericht (§ 215 Abs 4), das Mandatsverfahren (§ 491) und die Diversion als eigener Voraussetzungsbaum (beide sind formalisiert, aber nicht gezeichnet).
* Festnahme, Haftbeschwerde, Kaution und Hausarrest; Beschwerde gegen Beschlüsse, Wiederaufnahme und Erneuerung.
* Besetzung und örtliche Zuständigkeit der Gerichte.

Weitere Diagramme stehen auf der Seite [Diagramme](diagramme.md).
