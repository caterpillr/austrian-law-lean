# Auto aus dem Ausland: Was muss ich tun, fällt NoVA an?

[← Steuern](steuern-diagramme.md)

Wer ein Auto aus dem Ausland holt oder mit einem ausländischen Kennzeichen hier wohnt, muss Fristen und Abgaben beachten. Die vier Bäume gelten für Private und folgen §§ 28a bis 31a, 37, 79 und 82 des Kraftfahrgesetzes, §§ 1 bis 3, 7 und 11 des Normverbrauchsabgabegesetzes und dem Binnenmarktanhang des Umsatzsteuergesetzes, Stand 30. Dezember 2026 und ab 1. Jänner 2027.

## Bild 1: Darf ich mit dem ausländischen Kennzeichen fahren?

<!-- SVG:autoimport|Entscheidungsbaum: ein Monat oder ein Jahr mit ausländischem Kennzeichen -->

## Bild 2: Papiere und Reihenfolge

<!-- SVG:autoimport-papiere|Entscheidungsbaum: Zoll, COC-Bescheinigung, Genehmigung und Zulassung -->

## Bild 3: Fällt NoVA an?

<!-- SVG:autoimport-nova|Entscheidungsbaum: Normverbrauchsabgabe und ihre Befreiungen -->

## Bild 4: Umsatzsteuer bei Neufahrzeugen

<!-- SVG:autoimport-ust|Entscheidungsbaum: österreichische Umsatzsteuer beim neuen Fahrzeug aus der EU -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Wie hoch die NoVA ist**, hängt vor allem vom CO2-Wert ab. Bei gebrauchten Fahrzeugen aus der EU gilt das Recht der Erstzulassung dort, mit dem Wertverlust.
* **Reihenfolge.** Erst die Genehmigung und die Daten in der Datenbank, dann Versicherung und Zulassung, dann binnen eines Monats die NoVA.
* **Erst zahlen, dann Geld zurück.** Taxi, Fahrschule und andere gewerbliche Zwecke zahlen die NoVA und beantragen die Vergütung.
* **Wieder ins Ausland.** Wird ein Auto nach höchstens 48 Monaten ins Ausland gebracht, kann ein Teil der NoVA auf Antrag zurückgezahlt werden (fünf Jahre Zeit).
* **Übersiedlung mit neuem Auto.** Österreichische Umsatzsteuer fällt nur an, wenn das Auto beim Kauf aus dem anderen EU-Staat hierher kommt. Wer es dort zugelassen und benutzt hat und später umzieht, zahlt keine. War der Umzug beim Kauf schon geplant, ist das offen.
* **Zulassungssperre.** Die Finanzverwaltung kann die Zulassung sperren, bis die Abgaben geklärt sind.
* **Was sich 2027 ändert.** Die Befreiungen für Private bleiben gleich. Neu geregelt sind die Einsatzfahrzeuge von Feuerwehren und Behörden.

## Nicht im Baum

Unternehmer und Händler, Feuerwehr, Diplomaten, ukrainische Kennzeichen, Zoll im Einzelnen, die Höhe der NoVA, motorbezogene Versicherungssteuer, historische Fahrzeuge, Kurzkennzeichen.

## Was bewiesen ist

Für einen noch nicht hier zugelassenen Pkw (0 oder 133 g CO2, mit oder ohne Behindertenbescheinigung) erscheint ‚NoVA fällt an‘ in Bild 3 genau dann, wenn das [Modell](AustrianLawLean/NoVAG/Abgabe.lean) steuerpflichtig rechnet. Der Kasten ‚höchstens ein Jahr‘ erscheint mit Wohnsitz in Österreich nur, wenn der Auslandsstandort nachgewiesen ist. ‚Keine NoVA‘ und ‚keine Erwerbsteuer‘ brauchen die genannten Antworten ([Sätze zum Baum](AustrianLawLean/KFG/DiagrammAutoimport.lean)). Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
