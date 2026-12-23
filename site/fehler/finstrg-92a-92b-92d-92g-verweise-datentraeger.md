---
titel: FinStrG §§ 92a, 92b, 92d und 92g verweisen in den Regeln zum Handy viermal auf die falsche Stelle
bestimmung: § 92a Abs 2 Z 1, § 92b Abs 5, § 92d Abs 1 und § 92g Finanzstrafgesetz (FinStrG)
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/FinStrG/Datentraeger.lean
kurz: Die neuen Regeln zur Beschlagnahme von Datenträgern nennen an vier Stellen einen Absatz oder Paragraphen, in dem nicht steht, was gemeint ist.
---

## Wortlaut

Die §§ 92a bis 92h FinStrG regeln seit 1. Jänner 2026 die Beschlagnahme von Datenträgern und Daten im verwaltungsbehördlichen Finanzstrafverfahren.

* **§ 92a Abs 2 Z 1** (`NOR40273583`) beschränkt die Aufbereitung auf den Umfang, der „der Anordnung des Vorsitzenden des Spruchsenates nach § 92b Abs. 2“ entspricht.
* **§ 92b Abs 5** (`NOR40273584`) spricht vom „Verlust des Datenträgers und der darauf oder an anderen Speicherorten (Abs. 1 Z 2) gespeicherten Daten“.
* **§ 92d Abs 1** (`NOR40273586`) nennt „Das Ergebnis der Datenaufbereitung (§ 92 Abs 2 Z 4)“.
* **§ 92g** (`NOR40273589`) sagt zu Originalsicherung und Arbeitskopie, auf sie dürfe „außer im Fall des § 92b Abs. 5 nicht zugegriffen werden“.

## Was ungereimt ist

* **§ 92a Abs 2 Z 1:** Die Anordnung steht in § 92b Abs 3. Abs 2 beschreibt nur den Gegenstand der Beschlagnahme. § 92a Abs 2 Z 4 verweist für dieselbe Anordnung auf Abs 3.
* **§ 92b Abs 5:** Abs 1 hat keine Ziffern. Die anderen Speicherorte nennt Abs 2 Z 2.
* **§ 92d Abs 1:** § 92 (`NOR12043122`) hat keine Absätze und betrifft die Einsicht in Geschäftsbücher. Das Ergebnis der Datenaufbereitung erklärt § 92a Abs 2 Z 4; so verweist auch § 92e Abs 1.
* **§ 92g:** § 92b Abs 5 betrifft die Beschlagnahme ohne Anordnung bei Gefahr im Verzug. Den neuerlichen Zugriff auf „die Originalsicherung oder Arbeitskopie“ regelt § 92b Abs 6. Nimmt man § 92g beim Wort, verbietet er genau den Zugriff, den Abs 6 zulässt.

Bei den ersten drei Stellen ist das richtige Ziel aus dem Zusammenhang zu erkennen, und am Ergebnis ändert der Verweis nichts. Bei § 92g hängt davon ab, ob nach einer neuerlichen Anordnung auf die Sicherung zugegriffen werden darf.

## Fassungsgeschichte

* **Stammfassung:** BGBl. I Nr. 98/2025, in Kraft seit 1. Jänner 2026. Alle vier Verweise stehen seither unverändert im Gesetz; ältere Fassungen dieser Paragraphen gibt es nicht.
* **Vorbild:** § 115k StPO (`NOR40267216`) hat denselben Satz wie § 92g, nimmt aber den „Fall des § 115f Abs. 5“ aus. § 115f Abs 5 StPO regelt die neuerliche Anordnung. Im FinStrG steht sie einen Absatz weiter hinten, in § 92b Abs 6.
* **Übergang:** § 265 Abs 10 lit b FinStrG (`NOR40279952`) hält keine andere Fassung der Verweisziele in Geltung.

## Aussage der Materialien

Die Erläuterungen zur Regierungsvorlage 310 BlgNR XXVIII. GP sprechen die Verweise nicht an. Zu § 92b Abs 6 sagen sie, er solle regeln, ‚unter welchen Umständen ein neuerlicher Zugriff auf die Originalsicherung oder Arbeitskopie zulässig ist‘. Dass der Verweis in § 92g bei der Übernahme aus der StPO nicht angepasst wurde, ist ein Schluss aus dem Vergleich der Texte, keine Aussage der Materialien.

Rechtsprechung: keine gefunden (RIS am 23. Dezember 2026, Norm §§ 92a bis 92h FinStrG: VwGH und Justiz ohne Treffer; Volltext »FinStrG UND „§ 92b“« beim VwGH und VfGH ohne Treffer). Das Bundesfinanzgericht ist nicht durchsucht.

## Was das Modell tut

`zugriffErlaubt` in `FinStrG.Datentraeger` liest bei § 92g den neuerlichen Zugriff nach § 92b Abs 6 mit; `zugriffErlaubtWortlaut` nimmt den Verweis beim Wort. `datentraeger_zugriff_lesarten` zeigt, wo sie sich trennen. Die drei anderen Stellen liest das Modell nach dem Zusammenhang.
