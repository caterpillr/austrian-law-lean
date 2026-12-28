# Abläufe

[← Alle Entscheidungsbäume](diagramme.md)

Viele Rechtsfragen sind **Abläufe**: Jemand muss bis zu einem Tag etwas tun, tut es oder tut es nicht, und daraus folgt etwas. Hier stehen drei Beispiele als Bild:
der Rücktritt vom Vertrag nach einer Nachfrist, der Rücktritt vom Haustürgeschäft und die Prüfung, ob ein Eingriff in ein Grundrecht zulässig ist.

Die Diagramme zeigen, was das Modell rechnet, nicht, wie ein Gericht entscheiden würde ([keine Rechtsauskunft](index.html#haftungsausschluss)).

So sind die Bilder zu lesen: Ein **gestrichelter** Pfeil ist eine Frist. **Grün** heißt erfüllt, **rot** verletzt, **gelb** offen; der Kasten mit dem dicken Rand zeigt, wo das
Beispiel steht. Ein Klick auf einen Kasten führt zum Modell.

## Beispiel 1: Nachfrist und Rücktritt, § 918 ABGB

> **§ 918 Abs 1 ABGB:** „Wenn ein entgeltlicher Vertrag von einem Teil entweder nicht zur gehörigen Zeit, am gehörigen Ort oder auf die bedungene Weise erfüllt wird,
> kann der andere entweder Erfüllung und Schadenersatz wegen der Verspätung begehren oder unter Festsetzung einer angemessenen Frist zur Nachholung den Rücktritt vom
> Vertrag erklären.“

Im Beispiel sollte bis 31. März 2027 geliefert werden. Am 6. April setzt die Kundin eine Nachfrist bis 20. April und droht den Rücktritt an. Am 21. April ist
noch immer nichts da: Der Rücktritt ist möglich, wenn die Nachfrist angemessen war.

<!-- SVG:abgb-verzug|Diagramm: Leistung offen, rechtzeitig erfüllt, nicht zur gehörigen Zeit erfüllt, Nachfrist läuft, in der Nachfrist nachgeholt, Nachfrist fruchtlos abgelaufen; der letzte Knoten ist markiert -->

Bewiesen ist: Wer rechtzeitig oder in der Nachfrist leistet, muss keinen Rücktritt fürchten, und wer erst danach leistet, macht den Verzug nicht ungeschehen. Dass eine Nachfrist
manchmal gar nicht nötig ist (OGH RS0018371), zeigt das Bild nicht.

## Beispiel 2: Die Rücktrittsfrist, § 3 KSchG

> **§ 3 Abs 1 KSchG:** „Dieser Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden.“ … „Ist die Ausfolgung einer solchen Urkunde
> unterblieben, so steht dem Verbraucher das Rücktrittsrecht für eine Frist von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu; wenn der
> Unternehmer die Urkundenausfolgung innerhalb von zwölf Monaten ab dem Fristbeginn nachholt, so endet die verlängerte Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der
> Verbraucher die Urkunde erhält.“
> **§ 3 Abs 4 KSchG:** „Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist abgesendet wird.“

Im Beispiel wird am 10. März 2027 an der Haustür ein Vertrag geschlossen, ohne Urkunde über das Rücktrittsrecht. Die Frist endet dann erst am 24. März 2028. Es genügt, den
Rücktritt an diesem Tag abzusenden, am 25. März ist es zu spät.

<!-- SVG:kschg-ruecktritt|Diagramm: Pflicht Rücktritt absenden mit Frist 10. 3. 2027 bis 24. 3. 2028; Endzustände rechtzeitig abgesendet und Frist versäumt, der zweite markiert -->

## Beispiel 3: Die Eingriffsprüfung bei den Grundrechten

Darf der Staat in das Privatleben, die Meinungsfreiheit oder die Versammlungsfreiheit eingreifen (Art 8, 10 und 11 EMRK)? Geprüft wird Schritt für Schritt: Ist das Grundrecht
berührt, gibt es ein Gesetz, dient es einem erlaubten Ziel, ist der Eingriff verhältnismäßig? Im Beispiel geht es um Art 8 und den Schutz der Gesundheit. Alles ist geklärt außer der
Verhältnismäßigkeit, also bleibt das Ergebnis offen.

<!-- SVG:emrk-eingriff|Diagramm der Eingriffsprüfung: Schutzbereich, Eingriff, Mangel, offene Stufe und elf Endknoten; der Weg zu offen Verhältnismäßigkeit ist markiert -->

## Das Grundmuster

So sieht eine einzelne Pflicht aus, ohne bestimmtes Gesetz: eine Zahlung im März 2027, gezahlt am 10. März.

<!-- SVG:pflicht-beispiel|Diagramm einer einzelnen Pflicht mit den Zuständen offen, erfüllt und verletzt; erfüllt ist markiert -->

Drei Regeln gelten dabei immer: Am letzten Tag der Frist ist es noch rechtzeitig, am Tag danach nicht mehr. Wer zu spät handelt, macht die Verspätung nicht ungeschehen. Und
gab es vielleicht einen Hinderungsgrund, bleibt das Ergebnis offen, bis das geklärt ist.
