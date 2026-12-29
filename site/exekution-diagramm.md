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
* **Mehr Kosten?** Bei hohen Wohnkosten, Krankheit, Beruf, Todesfall oder vielen Unterhaltspflichten kann das Gericht auf Antrag mehr freigeben.
* **Konto:** Stellen Sie den Antrag sofort. Die Bank darf bei Privatpersonen erst 14 Tage nach der Zustellung an sie zahlen. Danach ist das Geld oft weg.
* **Fristen:** Gegen Beschlüsse haben Sie meist 14 Tage ab Zustellung, gegen Fehler beim Vollzug 14 Tage ab Kenntnis. Klagen wegen Zahlung oder Aufschub haben keine feste Frist, sollen aber rasch kommen.
* **Titel vom Amt** (etwa Finanzamt, Gemeinde): Einwände gegen die Schuld selbst gehören dann zur Behörde, nicht zum Gericht.
* **Zu viele Schulden?** Siehe [Privatkonkurs: Welcher Weg führt zur Restschuldbefreiung?](privatkonkurs-diagramm.md)
* **Hilfe:** Anerkannte Schuldenberatungen beraten kostenlos. Beim Bezirksgericht gibt es den Amtstag.

## Nicht im Baum

Abfertigungen und andere Einmalzahlungen, Häuser und Grundstücke, Einkommen von Selbständigen und Sachleistungen neben dem Lohn.

## Was bewiesen ist

Die Beträge im ersten Bild sind die des Modells ([Existenzminimum](AustrianLawLean/EO/Existenzminimum.lean), [Unterhalt](AustrianLawLean/EO/Unterhaltsexekution.lean)). Die Sachen im dritten Bild stimmen mit dem Modell der [unpfändbaren Sachen](AustrianLawLean/EO/Unpfaendbar250.lean) überein. Die [Sätze zum Baum](AustrianLawLean/EO/DiagrammPfaendung.lean) vergleichen auch Fristen. Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
