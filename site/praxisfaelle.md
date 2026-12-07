# Praxisfälle

Lean ist selbst ein großer Test: Ein Beweis, der durchgeht, gilt. Er sagt aber nur, dass das Modell in sich stimmt, nicht,
dass es mit der Wirklichkeit übereinstimmt. Ein **Praxisfall** prüft das gegen die Welt. Er nimmt einen **entschiedenen Fall**
mit bekanntem Ergebnis, setzt den Sachverhalt, wie das Gericht ihn festgestellt hat, und die Wertungen, wie das Gericht sie
getroffen hat, in die Funktionen des Modells ein und vergleicht das Ergebnis des Modells mit dem Spruch oder der tragenden
Aussage der Entscheidung. Stimmt beides überein, ist das ein Satz, den Lean prüft (`..._wie_entschieden`), meist mit einem
Gegenstück, in dem eine Tatsache anders ist und das Ergebnis kippt, damit der Test nicht leer ist.

## Wann ein Fall ein Praxisfall wird

Nicht jede Entscheidung taugt als Test. Zufällig gewählte Beispiele können sich widersprechen; die dürfen nichts beweisen.
Darum gelten diese Regeln, alle zusammen:

1. **Nur bindende Quellen.** Entscheidungen von OGH, VwGH, VfGH (und gegebenenfalls EuGH) aus dem
   [RIS](https://www.ris.bka.gv.at), oder Zahlen aus einer Kundmachung im Bundesgesetzblatt. Erlässe, Richtlinien,
   Informationsseiten und Materialien sind Auslegungsquellen ohne Rang (siehe `Grundlagen.Auslegungsquellen`) und nie die
   Grundlage eines Praxisfalls; ein amtliches Rechenbeispiel, das nur in einer Richtlinie steht, ist kein Praxisfall.
2. **Nur gefestigte Rechtsprechung.** Die Entscheidung wendet einen Rechtssatz an, hinter dem mehrere Entscheidungen
   stehen. Keine Einzelentscheidung gegen die Linie, keine Entscheidung, zu der das RIS eine gegenteilige zeigt.
   Wo das nur zum Teil erfüllt ist (der Rechtssatz hat bisher nur diese Entscheidung, oder die Linie ist neu), steht das
   im Dateikopf des Falls mit der Stütze, die das RIS dazu zeigt; der Fall ist dann ein Test mit Vorbehalt.
3. **Der Fall hängt nur an Modelliertem.** Sachverhalt und Wertungen lassen sich vollständig in vorhandene Funktionen
   einsetzen. Was das Gericht festgestellt oder gewertet hat, wird als Parameter eingesetzt und mit Fundstelle benannt
   (Randzahl), nicht vom Modell entschieden.
4. **Kein Anpassen.** Geht ein Fall nicht auf, wird er nicht passend gemacht. Dann ist entweder das Modell falsch (es wird
   korrigiert, der Fall zeigt, was falsch war) oder es liegt eine [Spannung](spannungen.html) vor. Ein Fall mit dem Ergebnis
   „Modell weicht ab“ bleibt dokumentiert, ohne falschen Satz.
5. **Keine Namen von Privatpersonen,** auch keine erfundenen: Beteiligte heißen nach ihrer Rolle (Mieterin, Vermieter,
   Dienstgeber, beklagte GmbH) oder Person A, Person B.

## Wie ein Praxisfall aufgebaut ist

Jede Datei unter `AustrianLawLean/Praxisfaelle/` hat denselben Kopf: **Entscheidung** (Gericht, Geschäftszahl, Datum, ECLI,
RIS-Dokumentnummer, angewandter Rechtssatz mit RS-Nummer und die tragende Stelle als wörtliches Zitat aus dem RIS-Volltext),
**Sachverhalt** (so festgestellt, nur was eingesetzt wird), **Wertungen des Gerichts**, **Ergebnis** (Spruch gegen Modell),
**Verwendete Module** und **Nicht nachgerechnet** (was die Entscheidung sonst noch sagt). Darunter steht der Lean-Code: der
eingesetzte Sachverhalt als Definition und die Sätze, die das Ergebnis des Modells mit dem des Gerichts vergleichen.

Die Praxisfälle gelten **im Modell**, keine Rechtsauskunft. Was ein Praxisfall aufdeckt (ein Modellfehler, eine Spannung),
steht bei dem Fall und in den [Befunden](befunde.html).

<!-- PRAXISFAELLE -->
