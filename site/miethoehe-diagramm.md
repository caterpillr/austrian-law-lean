# Wie hoch darf die Miete sein?

[← Mietwohnung](miete-diagramme.md)

Zahlen Sie zu viel Miete? Zuerst zählt, ob das Mietrechtsgesetz gilt und wie weit. Grundlage sind die §§ 1, 15a und 16 des Mietrechtsgesetzes und das Richtwertgesetz. Stand 29. Dezember 2026.

## Bild 1: Gilt das Gesetz?

<!-- SVG:miethoehe-geltung|Entscheidungsbaum: Gilt das Mietrechtsgesetz und in welchem Umfang? -->

## Bild 2: Wie hoch höchstens?

<!-- SVG:miethoehe-hoehe|Entscheidungsbaum: Höchstmiete einer Wohnung im Vollanwendungsbereich -->

## Bild 3: Bis wann prüfen lassen?

<!-- SVG:miethoehe-frist|Entscheidungsbaum: Frist für die Überprüfung der Miete -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Richtwerte ab 1. April 2026

Euro je Quadratmeter und Monat, ohne Zuschläge und Abstriche.

| Bundesland | Richtwert |
| --- | --- |
| Burgenland | 6,15 |
| Kärnten | 7,89 |
| Niederösterreich | 6,92 |
| Oberösterreich | 7,30 |
| Salzburg | 9,31 |
| Steiermark | 9,30 |
| Tirol | 8,22 |
| Vorarlberg | 10,35 |
| Wien | 6,74 |

Für Mietverträge, die vor April 2026 geschlossen wurden, gelten die Werte von damals.

## Was Sie wissen sollten

* **Richtwert ist nicht die Höchstmiete.** Dazu kommen Zuschläge oder Abstriche für Lage, Ausstattung und Zustand. Ein Lagezuschlag ist nur gültig, wenn er Ihnen schriftlich bis zum Abschluss des Vertrags begründet wurde. Die Höhe entscheidet im Streit die Schlichtungsstelle oder das Gericht.
* **Befristet heißt billiger.** Bei einem befristeten Vertrag ist die Höchstmiete um ein Viertel niedriger. Wird er später unbefristet, fällt der Abschlag nur weg, wenn er im Vertrag in Zahlen ausgewiesen war.
* **Zu viel bezahlt.** Der Teil über dem Höchstbetrag ist unwirksam. Zurückverlangen können Sie ihn für drei Jahre, bei befristeten Verträgen für zehn Jahre.
* **Wo.** In Städten mit Schlichtungsstelle zuerst dort, sonst beim Bezirksgericht. Mietervereine und Arbeiterkammer rechnen den Höchstbetrag für Sie aus.
* **Weiterzahlen.** Kürzen Sie die Miete nicht auf eigene Faust. Ein Rückstand kann zur Kündigung führen, siehe [Der Vermieter kündigt](kuendigung-miete-diagramm.md).

## Nicht im Baum

Geschäftsräume, Untermiete, Mietverträge vor März 1994, Erhöhungen nach einem Mieterwechsel oder für Arbeiten am Haus, Betriebskosten, das Entgelt bei gemeinnützigen Wohnungen. Zuschläge, Abstriche und der angemessene Betrag sind Ermessen.

## Was bewiesen ist

Die [Sätze zum Baum](AustrianLawLean/MRG/DiagrammMiethoehe.lean) zeigen: Bild 1 entspricht dem [Modell zum Geltungsbereich](AustrianLawLean/MRG/Anwendungsbereich.lean) für jede gemietete Wohnung. Die Frist in Bild 3 ohne Befristung entspricht dem [Modell zum Mietzins](AustrianLawLean/MRG/Mietzins.lean). Die Richtwerte der Tabelle stimmen mit dem [Modell zum Richtwert](AustrianLawLean/RichtWG/Richtwert.lean) überein. Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
