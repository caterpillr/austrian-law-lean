# Arbeitslosengeld: Anspruch, Dauer, Höhe?

[← Ende der Arbeit](arbeit-diagramme.md)

Wer seine Arbeit verliert, bekommt unter Bedingungen Arbeitslosengeld vom AMS. Grundlage sind die §§ 7, 12, 14, 17, 18 und 21 des Arbeitslosenversicherungsgesetzes. Stand 29. Dezember 2026.

**Beantragen Sie am ersten Tag ohne Arbeit.** Geld gibt es erst ab dem Antrag, nicht rückwirkend. Das geht über das eAMS-Konto oder persönlich bei der regionalen Geschäftsstelle. Der Antrag gilt erst, wenn das ganze Formular übermittelt ist.

## Bild 1: Habe ich Anspruch?

<!-- SVG:alg-anspruch|Entscheidungsbaum: Anspruch auf Arbeitslosengeld -->

## Bild 2: Wie lange?

<!-- SVG:alg-dauer|Entscheidungsbaum: Bezugsdauer des Arbeitslosengeldes -->

## Bild 3: Darf ich dazuverdienen?

<!-- SVG:alg-zuverdienst|Entscheidungsbaum: Zuverdienst neben dem Arbeitslosengeld -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Wie viel?

* **55 Prozent** vom täglichen Netto, das aus Ihrem Verdienst der letzten Monate errechnet wird (mit einem Sechstel Aufschlag für die Sonderzahlungen).
* **Mindestens 43,61 € am Tag** (2026), wenn die Obergrenze das zulässt. Die Obergrenze ist 60 Prozent vom Netto, mit Familienzuschlag 80 Prozent. Wer wenig verdient hat, bekommt also weniger als 43,61 €. Ab 2027 sind es 45,05 €.
* **Zusätzlich** gibt es Familienzuschläge für Angehörige, die Sie mitversorgen.

## Was Sie wissen sollten

* **Selbst gekündigt oder fristlos entlassen?** Dann kann das AMS den Bezug für einige Wochen sperren: [Sperre vom AMS](sperre-diagramm.md).
* **Kündigungsentschädigung und Urlaubsersatz** können den Beginn verschieben: Für diese Zeit ruht das Geld. Ist die Kündigungsentschädigung strittig oder wird sie nicht bezahlt, gibt es das Arbeitslosengeld als Vorschuss. Beantragen Sie sofort.
* **Krankheit, Ausbildung, Ausland** ändern vieles. Fragen Sie vorher beim AMS.
* **Bescheid prüfen.** Gegen einen Bescheid des AMS können Sie Beschwerde erheben. Die Frist steht im Bescheid.
* **Arbeiterkammer** hilft kostenlos.

## Nicht im Baum

Notstandshilfe (danach, mit Einkommensprüfung), Weiterbildungsgeld, Altersteilzeit, Bezüge aus dem Ausland.

## Was bewiesen ist

Die [Sätze zum Baum](AustrianLawLean/AlVG/DiagrammArbeitslosengeld.lean) zeigen für jedes Alter und jede Beschäftigungszeit, dass Bild 1 genau dann zum Antrag führt, wenn die Anwartschaft des [Modells](AustrianLawLean/AlVG/Arbeitslosengeld.lean) erfüllt ist, und dass Bild 2 genau die Bezugsdauer des Modells nennt. Für Bild 3 ist verglichen, wann ein geringfügiger Job nach langem Bezug ohne Grenze, für 26 Wochen oder nur nach Prüfung erlaubt ist, und wann er neben der früheren Hauptstelle weiterlaufen darf. Der Mindestbetrag 2026 steht im Modell; mit einem Kasten wird er nicht verglichen. Ob Sie arbeitslos sind und dem AMS zur Verfügung stehen, geben Sie ein. Nicht bewiesen ist, dass die Texte in den Kästen und auf dieser Seite das Gesetz richtig wiedergeben.
