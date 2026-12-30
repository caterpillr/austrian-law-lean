# Muss ich Bücher führen und bilanzieren?

[← Verein, Unternehmen, Veranstaltung](unternehmen-diagramme.md)

Ob Sie doppelt Buch führen und eine Bilanz aufstellen müssen, hängt von der Rechtsform und vom Umsatz ab (§§ 189 und 221 UGB, für Vereine §§ 21 und 22 Vereinsgesetz, Stand 30. Dezember 2026). Ab Geschäftsjahren, die am oder nach dem 1. Jänner 2027 beginnen, gelten höhere Umsatzgrenzen. Das zweite und das dritte Bild rechnen das Geschäftsjahr 2027.

<!-- SVG:buecher-rechtsform|Entscheidungsbaum: Bücher führen, nach der Rechtsform -->

<!-- SVG:buecher-umsatz|Entscheidungsbaum: Umsatzgrenze für die Bilanzpflicht 2027 -->

<!-- SVG:buecher-umsatz-frueher|Entscheidungsbaum: Umsätze der früheren Jahre für die Bilanzpflicht 2027 -->

<!-- SVG:buecher-groesse|Entscheidungsbaum: Größenklasse der Kapitalgesellschaft -->

<!-- SVG:buecher-verein|Entscheidungsbaum: Rechnungslegung im Verein -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Die Grenzen nach Jahr:** Für Geschäftsjahre, die vor 2027 beginnen, zählen mehr als 700.000 Euro in zwei Jahren hintereinander, oder einmalig mindestens 1.000.000 Euro. Ab 2027 sind es mehr als 1.000.000 Euro in zwei Jahren, oder einmalig mindestens 1.500.000 Euro. Die neuen Werte zählen dann auch für die früheren Jahre der Beobachtung.
* **Nicht sofort:** Zwei Jahre über der Grenze lösen die Pflicht erst im übernächsten Jahr aus. Ein sehr starkes Jahr löst sie schon im folgenden Jahr aus. Zwei Jahre hintereinander darunter lassen sie wieder wegfallen.
* **Nach dem UGB nicht heißt nicht „gar nicht“:** Für die Steuer müssen Sie Einnahmen und Ausgaben aufzeichnen. Gewerbebetriebe führen ein Wareneingangsbuch. Land- und forstwirtschaftliche Betriebe können ab 2027 ab 1 Million Euro Umsatz in zwei Jahren steuerlich Bücher führen müssen. Die Grenze davor war 700.000 Euro.
* **Umsatzerlöse** sind, was der Verkauf von Produkten und die Dienstleistungen bringen, nach Nachlässen und ohne Umsatzsteuer (§ 189a Z 5 UGB). Gezählt wird je einheitlichem Betrieb.
* **Ins Firmenbuch:** Wer als Einzelunternehmer bilanzieren muss, muss sich eintragen lassen. Eine Gesellschaft bürgerlichen Rechts über der Grenze muss sich als OG oder KG eintragen lassen (§ 8 UGB).
* **Freie Berufe** sind nach dem UGB ausgenommen, auch als gewöhnliche OG oder KG. Ausnahme davon: Eine freiberufliche Personengesellschaft, bei der kein Mensch unbeschränkt haftet (etwa eine GmbH & Co KG), bilanziert. Eine GmbH bilanziert immer, gleich in welchem Beruf.
* **Größenklassen:** Zwei von drei Merkmalen an zwei Stichtagen hintereinander zählen; die neue Klasse gilt ab dem folgenden Geschäftsjahr. Bei Neugründung und Umgründung zählt schon der erste Stichtag, bei Aufgabe eines Betriebs oder Teilbetriebs unter Umständen auch. Die Klasse bestimmt, was veröffentlicht und geprüft werden muss.
* **Vereine:** Prüft ein öffentlicher Fördergeber einen Teil gleichwertig, zählt dieser Teil bei den Grenzen nicht mit und wird nicht vom Abschlussprüfer geprüft. Für diesen Teil gelten aber die Rechnungsregeln, die seiner eigenen Größe entsprechen (§ 22 Abs 3 Vereinsgesetz). Die Abschlüsse sind binnen 5 Monaten aufzustellen.

## Nicht im Baum

Banken, Versicherungen und andere Unternehmen mit eigenen Rechnungsregeln. Die Regeln für Genossenschaften und Privatstiftungen im Einzelnen. Die Aufgabe eines Teilbetriebs, die die Pflicht früher beenden kann. Bei Aktiengesellschaften, die Mutterunternehmen sind, die Größenmerkmale auf Konzernbasis (§ 221 Abs 4a UGB). Geschäftsjahre nach 2027. Abweichende Geschäftsjahre: Die Umsatzfragen rechnen mit dem Kalenderjahr.

## Was bewiesen ist

Sagen das zweite und dritte Bild „Ja“ oder „nach dem UGB nein“, sagt das [Modell](AustrianLawLean/UGB/Rechnungslegung.lean) für das Geschäftsjahr 2027 dasselbe, für alle Umsätze. Die Fragen zur Übernahme sind davon ausgenommen, und ‚nach dem UGB nein‘ setzt voraus, dass das Geschäftsjahr 2027 beginnt. Sagt es ‚ab 2028 ja‘, sagt das Modell auch das. Das vierte Bild gibt, wenn beide Stichtage dieselbe Klasse ergeben, für alle Zahlen die Klasse des Modells, und ‚unklar‘ führt nie in eine Klasse. Das fünfte Bild stimmt ohne eine frühere Pflicht mit den Modellen zum [Vereinsgesetz](AustrianLawLean/VerG/Rechnungslegung.lean) überein. Die Fragen nach der Rechtsform sind von Hand gesetzt. Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben. Der Aufbau steht im [Baum](AustrianLawLean/UGB/DiagrammBuecher.lean).
