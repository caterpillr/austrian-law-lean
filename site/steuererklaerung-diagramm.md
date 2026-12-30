# Muss ich eine Steuererklärung machen, oder lohnt sich der Antrag?

[← Steuern](steuern-diagramme.md)

Wer selbstständig ist, mehrere Einkünfte hat oder zu Unrecht Vorteile über den Lohn bekommen hat, muss oft eine Erklärung abgeben. Alle anderen können freiwillig die Arbeitnehmerveranlagung beantragen. Die fünf Bäume folgen §§ 39 bis 42 des Einkommensteuergesetzes und § 134 der Bundesabgabenordnung, Stand 30. Dezember 2026 und ab 1. Jänner 2027. Zuerst steht der Betrag für 2026, in Klammern der für 2027.

## Bild 1: Aufforderung, Wohnsitz, Bilanz

<!-- SVG:steuererklaerung|Entscheidungsbaum: Aufforderung, Wohnsitz und Bilanzierung nach § 42 EStG -->

## Bild 2: Kapital, Grundstück, Einkommen

<!-- SVG:steuererklaerung-weitere|Entscheidungsbaum: weitere Fälle der Erklärungspflicht nach § 42 EStG -->

## Bild 3: Mit Lohn oder Pension

<!-- SVG:steuererklaerung-lohn|Entscheidungsbaum: Pflichtveranlagung bei Lohn und Pension nach § 41 EStG -->

## Bild 4: Freiwillig: bis wann?

<!-- SVG:steuererklaerung-antrag|Entscheidungsbaum: Frist für den Antrag auf Veranlagung -->

## Bild 5: Der Bescheid ist schon da

<!-- SVG:steuererklaerung-bescheid|Entscheidungsbaum: antragslose Veranlagung und Zurückziehen eines Antrags -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Pflichtveranlagung heißt nicht immer selbst abgeben.** In den Fällen aus Bild 3 veranlagt Sie das Finanzamt von sich aus. Selbst abgeben müssen Sie in diesen Fällen erst über der Einkommensschwelle oder wenn es Sie auffordert. Bei Kapital ohne Kapitalertragsteuer, einem nicht abgegoltenen Grundstücksverkauf oder einer Bilanz gilt keine Einkommensschwelle (Bild 1 und 2).
* **Frühere Jahre.** Die Beträge in den Bildern gelten für 2026 und 2027. Für frühere Jahre gelten andere, niedrigere Beträge.
* **Ohne Antrag passiert manchmal trotzdem etwas.** Haben Sie nur Lohn oder Pension, veranlagt das Finanzamt nach Ende Juni von selbst, wenn mindestens 5 Euro zurückkommen. Die Erklärungspflicht bleibt davon unberührt.
* **Fristen.** Elektronisch gilt Ende Juni, auf Papier Ende April. Auf begründeten Antrag kann das Finanzamt verlängern.
* **Was sich 2027 ändert.** Die Telearbeitspauschale fällt aus der Liste, ein Aktivitätsfreibetrag kommt dazu. Die Grenzbeträge steigen.
* **Ob sich ein Antrag lohnt**, hängt von Ihren Zahlen ab. Typisch sind Jobwechsel, nur ein Teil des Jahres gearbeitet, Werbungskosten, Familienbonus, Pendeln oder ein kleines Einkommen.

## Nicht im Baum

Gesellschaften und deren Feststellungserklärungen, Umsatzsteuer und andere Abgaben, Vorauszahlungen, Grenzgänger mit Option zur unbeschränkten Steuerpflicht, der Antrag beschränkt Steuerpflichtiger, die Höhe einer Gutschrift oder Nachzahlung. Ein befreiter Grundstücksverkauf löst keine Pflicht aus, siehe [Immobilienertragsteuer](immobilienertragsteuer-diagramm.md). Beschwerde im Einzelnen: [Bescheid vom Finanzamt](finanzamt-diagramm.md).

## Was bewiesen ist

Für beliebige Tatbestände des § 41 (außer Kapital und Grundstück, die das zweite Bild fragt) sagt das dritte Bild ‚freiwillig‘ genau dann, wenn das [Modell](AustrianLawLean/EStG/Veranlagung.lean) keine Pflichtveranlagung kennt, und ‚selbst abgeben‘ genau dann, wenn auch nach dem Modell die Erklärungspflicht besteht. Ohne Lohn gilt dasselbe für ‚keine Erklärung‘. Eine unklare Antwort führt nie zu ‚keine Erklärung‘ oder ‚freiwillig‘ ([Sätze zum Baum](AustrianLawLean/EStG/DiagrammSteuererklaerung.lean)). Nicht bewiesen ist, dass die Texte in den Kästen das Gesetz richtig wiedergeben.
