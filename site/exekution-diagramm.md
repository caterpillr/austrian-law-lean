# Pfändung: Was darf weg, und wie viel bleibt vom Lohn?

[← Schulden](schulden-diagramme.md)

Bei einer Exekution holt sich ein Gläubiger sein Geld über das Gericht. Vom Lohn, vom Konto und aus der Wohnung darf aber nicht alles genommen werden. Die Regeln stehen in den §§ 250, 251, 290 bis 292i der Exekutionsordnung (EO), Stand 29. Dezember 2026.

## Bild 1: Lohn und Pension

<!-- SVG:exekution-lohn|Entscheidungsbaum: Was bleibt vom Lohn? -->

## Bild 2: Konto und Beihilfen

<!-- SVG:exekution-konto|Entscheidungsbaum: Geld am Konto und Beihilfen -->

## Bild 3: Sachen in der Wohnung

<!-- SVG:exekution-sachen|Entscheidungsbaum: Welche Sachen dürfen gepfändet werden? -->

## Bild 4: Was kann ich dagegen tun?

<!-- SVG:exekution-wehr|Entscheidungsbaum: Gegen die Exekution vorgehen -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Netto zählt.** Vom Lohn werden zuerst Steuern und Sozialversicherung abgezogen. Vom Rest bleibt der Grundbetrag ganz, vom Mehr ein Teil: 30 Prozent und je Unterhaltsperson weitere 10 Prozent. Ab etwa 5.220 € netto im Monat (2027: 5.400 €) ist alles darüber pfändbar.
* **Im Jänner und Februar** darf der Arbeitgeber noch mit den Zahlen des Vorjahres rechnen.
* **Unpfändbare Gelder** sind unter anderem: Ersatz echter Spesen, Pflegegeld, Beihilfen des Arbeitsmarktservice (außer für den Lebensunterhalt), Kostenersätze der Sozialversicherung, Wohnbeihilfe, Familienbeihilfe, pauschales Kinderbetreuungsgeld, Stipendien und Schülerbeihilfen. Ausnahme: Gepfändet wird genau für das, wofür das Geld gedacht ist.
* **Zusammenrechnen** bei zwei Stellen verlangt meist der Gläubiger. Es kostet Sie Geld, weil der Grundbetrag dann nur einmal gilt.
* **Mehr Kosten?** Bei hohen Wohnkosten, Krankheit, Beruf, Todesfall oder vielen Unterhaltspflichten kann das Gericht auf Antrag mehr freigeben.
* **Konto:** Stellen Sie den Antrag sofort. Die Bank darf bei Privatpersonen erst 14 Tage nach der Zustellung an sie zahlen. Danach ist das Geld oft weg. Das gilt auch für Geld, das gar nicht gepfändet werden darf.
* **Fristen:** Gegen Beschlüsse haben Sie meist 14 Tage ab Zustellung, gegen Fehler beim Vollzug 14 Tage ab Kenntnis. Klagen wegen Zahlung oder Aufschub haben keine feste Frist, sollen aber rasch kommen.
* **Zuständig für die Klage** ist meist das Gericht, das die Exekution bewilligt hat. Bei Unterhalt ist es das Unterhaltsgericht, in Arbeitssachen das Gericht des früheren Prozesses, bei Titeln vom Amt (etwa Finanzamt, Gemeinde) die Behörde. Bringen Sie alle Gründe gleichzeitig vor, sonst sind sie verloren; beim Unterhalt gilt das nicht für geänderte Verhältnisse.
* **Bezahlt oder gestundet?** Dann können Sie auch ohne Klage die Einstellung beantragen. Ist die Zahlung strittig, bleibt die Klage.
* **Verpasste Frist:** Wird eine Sache oder Forderung gepfändet, die das Gesetz ausnimmt, kann man die Einstellung auch später beantragen, solange noch nicht verkauft oder ausgezahlt ist.
* **Zu viele Schulden?** Siehe [Privatkonkurs: Welcher Weg führt zur Restschuldbefreiung?](privatkonkurs-diagramm.md)
* **Hilfe:** Anerkannte Schuldenberatungen beraten kostenlos. Beim Bezirksgericht gibt es den Amtstag.

## Nicht im Baum

Abfertigungen und andere Einmalzahlungen, Häuser und Grundstücke, Einkommen von Selbständigen und Sachleistungen neben dem Lohn.

## Was bewiesen ist

Die Beträge im ersten Bild sind die des Modells ([Existenzminimum](AustrianLawLean/EO/Existenzminimum.lean), [Unterhalt](AustrianLawLean/EO/Unterhaltsexekution.lean)). Für jede Sache im Modell der [unpfändbaren Sachen](AustrianLawLean/EO/Unpfaendbar250.lean) gilt: Sagt das Modell „unpfändbar“, führt das dritte Bild mit den passenden Antworten zu „unpfändbar“; sagt es das nicht und ist die Sache kein bescheidener Haushaltsgegenstand, sagt das Bild es auch nicht. Bei den anderen Bildern stehen nur einzelne Beispiele neben dem Modell ([Sätze zum Baum](AustrianLawLean/EO/DiagrammPfaendung.lean)). Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
