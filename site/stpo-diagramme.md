# Strafprozess (StPO)

[← Alle Entscheidungsbäume](diagramme.md)

Ein Strafverfahren in Bildern: von den Ermittlungen bis zum Rechtsmittel, dazu das zuständige Gericht und die Untersuchungshaft. Geltende Fassung im
Dezember 2026. Die Diagramme zeigen, was das Modell rechnet, nicht, wie ein Gericht entscheiden würde
([keine Rechtsauskunft](index.html#haftungsausschluss)).

So sind die Bilder zu lesen:

* Die **Farbe** am Ende eines Wegs zeigt das Ergebnis: <span class="farbe besteht"></span> grün: trifft zu; <span class="farbe ausgeschlossen"></span> rot: ausgeschlossen;
  <span class="farbe offen"></span> gelb: offen, hier muss jemand werten; <span class="farbe ungeregelt"></span> grau: hier nicht geregelt oder nicht weiter gezeichnet; <span class="farbe start"></span> blau: Anfang.
* Ein **gestrichelter** Pfeil ist eine **Frist**.
* Ein Klick auf einen Kasten führt zum Modell. Die Liste unter jedem Bild enthält auch die Links zum Gesetzestext.

## Gang eines Strafverfahrens

> **§ 190 StPO:** „Die Staatsanwaltschaft hat von der weiteren Verfolgung einer Straftat abzusehen und das Ermittlungsverfahren einzustellen, soweit und sobald sich ergibt, dass die dem Ermittlungsverfahren zu Grunde liegende Tat nicht mit gerichtlicher Strafe bedroht ist, die weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig wäre oder kein tatsächlicher Grund zu dessen weiterer Verfolgung besteht.“
>
> **§ 213 Abs 4 Satz 1 StPO:** „Verzichtet der Angeklagte auf einen Einspruch oder erhebt er einen solchen nicht fristgerecht, so hat das Gericht, sofern es keine Bedenken gegen seine Zuständigkeit hat, mit Beschluss festzustellen, dass die Anklageschrift rechtswirksam sei, und ohne Verzug die Hauptverhandlung anzuordnen.“
>
> **§ 210 Abs 1 StPO:** „Wenn auf Grund ausreichend geklärten Sachverhalts eine Verurteilung nahe liegt und kein Grund für die Einstellung des Verfahrens oder den Rücktritt von Verfolgung vorliegt, hat die Staatsanwaltschaft bei dem für das Hauptverfahren zuständigen Gericht Anklage einzubringen; beim Landesgericht als Geschworenen- oder Schöffengericht mit Anklageschrift, beim Landesgericht als Einzelrichter und beim Bezirksgericht mit Strafantrag.“

Am Ende der Ermittlungen steht die Einstellung, eine Diversion oder die Anklage. Eine Diversion ist auch noch nach der Anklage möglich, das zeigt das
Bild nicht. Ob eine Tat geringfügig ist (§ 191) oder eine Diversion angebracht (§ 198), müssen Staatsanwaltschaft oder Gericht beurteilen.

Wann die Fristen beginnen:

* **Antrag auf Fortführung (§ 195 Abs 2):** vierzehn Tage nach Verständigung von der Einstellung; hat das Opfer fristgerecht eine Begründung verlangt, nach deren Zustellung; wurde es nicht verständigt, drei Monate ab der Einstellung.
* **Anmeldung eines Rechtsmittels (§ 284 Abs 1, § 466 Abs 1, 2):** drei Tage nach Verkündung; war der Angeklagte nicht anwesend, nach der Verständigung vom Urteil.
* **Ausführung (§ 285 Abs 1, § 294 Abs 2, § 467 Abs 1):** vier Wochen nach der Anmeldung, bei späterer Zustellung der Urteilsabschrift nach dieser.

Ein Fristende am Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten Werktag (§ 84 Abs 1 Z 5).

Beim Strafantrag prüft das Gericht vor der Hauptverhandlung (§ 485 Abs 1, beim Bezirksgericht §§ 450, 451): Unzuständigkeit, Zurückweisung, Einstellung, sonst Hauptverhandlung. Auf Antrag kann es statt dessen eine
Strafverfügung erlassen (§ 491); ein zulässiger Einspruch dagegen führt zur Hauptverhandlung.

<!-- SVG:stpo-ablauf|Diagramm des Gangs eines Strafverfahrens: Ermittlungsverfahren, Einstellung oder Diversion, Antrag auf Fortführung, Anklageschrift oder Strafantrag, Einspruch, Hauptverhandlung, Urteil, Anmeldung und Ausführung des Rechtsmittels; Fristen als gestrichelte Kanten -->

## Welches Gericht

> **§ 30 Abs 1 StPO** (Einleitung): „Dem Bezirksgericht obliegt das Hauptverfahren wegen Straftaten, die nur mit einer Geldstrafe oder mit einer Geldstrafe und einer ein Jahr nicht übersteigenden Freiheitsstrafe oder nur mit einer solchen Freiheitsstrafe bedroht sind, mit Ausnahme“ (die Ausnahmen folgen im Gesetz)
>
> **§ 31 Abs 2 Z 1 StPO:** „Straftaten, die mit lebenslanger oder einer Freiheitsstrafe bedroht sind, deren Untergrenze mehr als fünf Jahre und deren Obergrenze mehr als zehn Jahre beträgt,“ (Geschworenengericht)

Die Prüfung beginnt beim Geschworenengericht und geht abwärts bis zum Bezirksgericht. Sonderregeln, etwa in Jugendstrafsachen, zeigt das Bild nicht.

<!-- SVG:stpo-zustaendigkeit|Entscheidungsbaum zur Zuständigkeit im Hauptverfahren nach §§ 30 und 31 StPO: gerichtlich strafbar, Geschworenengericht, Schöffengericht, Einzelrichter, sonst Bezirksgericht; offene Wertungen -->

## Untersuchungshaft

> **§ 173 Abs 1 Satz 1 StPO:** „Verhängung und Fortsetzung der Untersuchungshaft sind nur auf Antrag der Staatsanwaltschaft und nur dann zulässig, wenn der Beschuldigte einer bestimmten Straftat dringend verdächtig, vom Gericht zur Sache und zu den Voraussetzungen der Untersuchungshaft vernommen worden ist und einer der im Abs. 2 angeführten Haftgründe vorliegt.“

Ob etwa Fluchtgefahr besteht, muss feststehen, das prüft das Modell nicht. Fehlt eine Angabe, endet der Weg gelb.

<!-- SVG:stpo-uhaft|Entscheidungsbaum der Voraussetzungen der Untersuchungshaft nach § 173 StPO: Antrag, dringender Tatverdacht, Vernehmung, Haftgrund, Verhältnismäßigkeit, gelindere Mittel, andere Haft; Ergebnisse zulässig, unzulässig oder offen -->

### Haftfristen und Höchstdauer

> **§ 175 Abs 2 StPO:** „Die Haftfrist beträgt 1. 14 Tage ab Verhängung der Untersuchungshaft, 2. einen Monat ab erstmaliger Fortsetzung der Untersuchungshaft, 3. zwei Monate ab weiterer Fortsetzung der Untersuchungshaft.“
>
> **§ 178 Abs 1 StPO** (Einleitung): „Bis zum Beginn der Hauptverhandlung darf die Untersuchungshaft folgende Fristen nicht übersteigen:“

Links die Haftfristen, rechts die Höchstdauer. Vor Ablauf der Haftfrist gibt es eine Haftverhandlung oder der Beschuldigte wird enthaftet (§ 175 Abs 1). Über sechs Monate darf die Haft nur dauern, wenn
dies wegen besonderer Schwierigkeiten oder besonderen Umfangs der Ermittlungen im Hinblick auf das Gewicht des Haftgrundes unvermeidbar ist (§ 178 Abs 2).

<!-- SVG:stpo-haftfristen|Haftfristen nach § 175 StPO (14 Tage, ein Monat, zwei Monate, bis zur Anklage) und Höchstdauer der Untersuchungshaft nach § 178 StPO (zwei, sechs, zwölf oder 24 Monate) -->

## Rechtsmittel

> **§ 284 Abs 1 Satz 1 StPO:** „Die Nichtigkeitsbeschwerde ist binnen drei Tagen nach Verkündung des Urteiles beim Landesgericht anzumelden.“
>
> **§ 463 StPO** (Auszug): „Gegen Urteile der Bezirksgerichte, die gegen einen Anwesenden ergangen sind, ist nur das Rechtsmittel der Berufung zulässig“
>
> **§ 285 Abs 1 Satz 1 StPO** (Auszug): „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der Anmeldung der Nichtigkeitsbeschwerde“

Das Bild zeigt je Gericht die Rechtsmittel gegen Urteile, ihre Fristen und die Instanz. Für die Ausführung hat man jeweils vier Wochen.

Eine Nichtigkeitsbeschwerde gibt es nur gegen Urteile des Schöffen- und des Geschworenengerichts. **Bei Urteilen des Bezirksgerichts und des Einzelrichters werden Nichtigkeitsgründe mit der Berufung geltend gemacht**
(§ 464 Z 1, § 489 Abs 1). Umgekehrt kann gegen den Schuldspruch des Schöffen- oder Geschworenengerichts nicht berufen werden: Die Berufung geht dort nur gegen Strafe und privatrechtliche Ansprüche (§ 283 Abs 1, § 346).
Wird neben der Berufung über eine Nichtigkeitsbeschwerde entschieden, entscheidet der Oberste Gerichtshof auch über die Berufung, außer er geht nach § 285i vor (§ 296 Abs 1); dann entscheidet das Oberlandesgericht.

<!-- SVG:stpo-rechtsmittel|Rechtsmittel gegen Urteile des Bezirksgerichts, des Einzelrichters, des Schöffen- und des Geschworenengerichts mit Anmelde- und Ausführungsfrist und zuständigem Rechtsmittelgericht -->

## Verweise zwischen den Hauptstücken

Ein Pfeil von A nach B heißt: Paragraphen aus Hauptstück A nennen Paragraphen aus Hauptstück B; die Zahl sagt, wie viele. Gezeichnet sind nur Verbindungen
ab acht Verweisen, **ein fehlender Pfeil heißt also nicht, dass es keinen Verweis gibt**.

<!-- SVG:stpo-verweise|Verweise zwischen den Hauptstücken der StPO ab acht zitierenden Paragraphenpaaren; Knoten sind die Hauptstücke mit Überschrift und Paragraphen -->

**Nicht gezeichnet**, weil es zu wenige Verweise gibt:

<!-- STPO_OHNE_VERWEIS -->

## Was bewiesen ist

Für Zuständigkeit, Untersuchungshaft und Rechtsmittel ist für jeden denkbaren Fall bewiesen, dass das Bild dasselbe Ergebnis zeigt wie das Modell. Beim Gang des
Verfahrens gilt das für den ersten Teil (Einstellung, Diversion oder weitere Verfolgung) und für die Fristen, der Rest ist von Hand gezeichnet. Nicht bewiesen ist,
dass die Texte in den Kästen das Gesetz richtig wiedergeben.

## Was fehlt

* der Ablauf der Hauptverhandlung und Einzelheiten zu Strafverfügung und Diversion
* der Einspruch gegen Urteile in Abwesenheit (§ 427 Abs 3)
* Festnahme, Haftbeschwerde, Kaution und Hausarrest
* Beschwerden gegen Beschlüsse, Wiederaufnahme und Erneuerung

Weitere Diagramme stehen auf der Seite [Diagramme](diagramme.md).
