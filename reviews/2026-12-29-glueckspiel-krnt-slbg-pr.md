# Review: Kärnten Glücksspielautomaten und Salzburg Wettunternehmer (29. Dezember 2026)

Geprüft: `KrntSpAG/Spielautomaten`, `KrntSpAG/Spielerschutz`, `SlbgWettUG/Wettunternehmer`, `SlbgWettUG/Strafen` und `Fragen/GlueckspielLaender` (alle unter `AustrianLawLean/`) gegen den RIS-Gesamttext vom 29. Dezember 2026, ohne neue RIS-Abfragen und ohne Lean-Build. Die Beträge der § 8 und § 34 Abs 2 S.WuG und die Grenzen der § 15 und § 10 K-SGAG stimmen; die Gesetzeszitate, auch zu § 19 S.WuG, stehen in den Quellen.

## Klasse 1: falsches Ergebnis

**1.1 § 12 Abs 9 K-SGAG macht aus einer Grenze der Erteilung einen Versagungsgrund.** `GlueckspielAntrag.standortOk`, `hindertNichtErteilung`, `krnt_bewilligung_laenger_als_standort_nein`, zweiter Befund.
Der Text: „Die Behörde darf die Bewilligung … höchstens für die Dauer der Standortbewilligung erteilen.“ Das begrenzt die Dauer des Bescheids. Ein Antrag auf 13 Monate bei 12 Monaten Standortbewilligung kann für 12 Monate bewilligt werden. Zu den Anforderungen an den Antrag (§ 12 Abs 3, über Abs 4 lit a) gehört nur die Grenze der Ausspielbewilligung (lit c), nicht die der Standortbewilligung. Das Modell sagt `nein`.
Vorschlag: Abs 9 als Höchstdauer der erteilten Bewilligung modellieren (Eingabe oder Ergebnis `min`), nicht als Teil von `hindertNichtErteilung`; Satz und Befund ändern.

**1.2 § 19 Abs 1 Satz 2 S.WuG: offene Lesart fest verdrahtet.** `schliessungPflicht`, `frage_salzburg_oeffnungszeit`.
„so gelten die zulässigen Betriebszeiten für den Gastgewerbebetrieb auch für die Wettannahmestelle“ kann die Sperrzeit ergänzen oder für Wettannahmestellen im Gastgewerbe ersetzen (dann wäre um 05:30 Uhr oder um 01:00 Uhr eine Öffnung möglich, wenn das Gastgewerbe offen haben darf). Das Modell gibt `.ja`, die Antwort der Frage sagt ohne Vorbehalt „Das gilt auch, wenn sie in einem Gastgewerbebetrieb liegen“. Der Modulkopf nennt die Lesart, aber kein Satz zeigt den Unterschied.
Vorschlag: bei Gastgewerbe `.offen` (oder die Lesart als Eingabe), Frage entsprechend.

## Klasse 2: irreführende Aussage

**2.1 Ausnahme Großereignis fehlt in Antwort und Befund.** `frage_salzburg_oeffnungszeit` („Nein“) und der Befund „muss um 05:59 Uhr geschlossen sein“ nennen § 19 Abs 2 nicht. Bei einem Großereignis darf um halb sechs geöffnet sein, wie `grossereignisOeffnung` selbst zeigt.

**2.2 Widerspruch zu § 19 Abs 2 Satz 2.** `Wettunternehmer`, „Nicht modelliert“: Satz 2 sei nicht modelliert. Er ist die Eingabe `gastgewerbeZeitErlaubt` (so auch unter „Lesarten“).

**2.3 Rechtsprechung Ra 2024/02/0240 (L04) falsch wiedergegeben.**
`Wettunternehmer`: die Übertretungen „werden verschieden bestraft“. Der Rechtssatz sagt nur, dass verschiedene Verhaltensweisen bestraft werden; `Strafen` sagt selbst, beide liegen im Rahmen der Z 1.
`Strafen`: „Z 12 (Wettkundenkarte oder biometrisches Verfahren)“. Der Rechtssatz meint Z 12 iVm § 20 Abs 2 Z 1; die geltende Z 12 ist die Überwachungspflicht nach § 18 (so auch zwei Absätze darüber). Die Verbindung mit § 20 und die Abweichung nennen.

**2.4 Abstand: Befund ohne § 10 Abs 6 K-SGAG.** „Ein Automatensalon mit 12 Glücksspielautomaten 80 Meter von einer Schule ist nicht zulässig.“ Abs 5 wirkt auf die Erteilung; spätere, nicht selbst verschuldete Änderungen der Abstände bleiben während der Standortbewilligung unberücksichtigt (Abs 6). Eine nachträglich eröffnete Schule macht den Salon nicht unzulässig. Befund auf die Erteilung beschränken.

**2.5 „Nicht modelliert“ in `Spielautomaten`:** § 12 Abs 5 bis 8 und 10 steckten in `antragVollstaendig`. Das Feld umfasst nach seinem Docstring nur Abs 3 lit a, b, d, e, f und Abs 4 lit a; Abs 5 bis 8 sind Pflichten nach der Erteilung (Abs 8: Außerkrafttreten) und gar nicht erfasst.

**2.6 `Spielerschutz`, Kopf:** die Fassung des § 15 vor dem 10. Dezember 2024 „hatte andere Grenzen“, zugleich „nicht Wortlaut-geprüft“; sie liegt nicht im Zwischenspeicher. Streichen.

## Klasse 3: kleinere Unschärfen

**3.1** `grossereignisOeffnung` nimmt ganze Stunden. Zeitzonen mit halben Stunden (Indien im Sommer: 3,5 Stunden, also „mehr als 3 Stunden“) führen bei Eingabe 3 zu `nein`. Differenz in Minuten führen.

**3.2** `sperreFrueheste`: „nach Ablauf von sechs Monaten“ ab 1. Juli 2024 gibt schon am 1. Jänner 2025 `.ja`. Nach der Monatsrechnung (§ 902 Abs 2 ABGB) läuft die Frist erst mit Ende dieses Tages ab. Die Gegenlesart steht im Kopf; ein Beispiel dazu fehlt, vorzugsweise `.offen` am 1. Jänner.

**3.3** `sperreAufhebbar`: Nach dem Docstring darf eine noch laufende Zwei-Monats-Frist (§ 21 Abs 8) nicht als `nein` eingegeben werden. Dann ist die Zustimmung aber sicher noch nicht erteilt, die Aufhebung also noch nicht zulässig.

**3.4** § 8 Abs 2 K-SGAG: Der Befund „Weiterbetrieb nach dem Ende einer Ausspielbewilligung“ ist weiter als Satz 1 (Verzicht, Zurücklegung, Wegfall). Den Ablauf bei offenen Anträgen regelt Satz 3 (ebenfalls längstens ein Jahr); er ist weder modelliert noch als nicht modelliert genannt.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1.1 § 12 Abs 9 | Höchstdauer statt Versagungsgrund: `erteiltHoechstMonate`, Satz `krnt_standort_kuerzt_dauer`. |
| 1.2 § 19 Abs 1 Satz 2 | im Gastgewerbebetrieb zu jeder Zeit `offen`; Frage und Befund angepasst. |
| 2.1 Ausnahme § 19 Abs 2 (auch Aussagenprüfung 14) | in Antwort und Befund genannt. |
| 2.2 „Nicht modelliert“ (Aussagenprüfung 15) | Zeile gestrichen. |
| 2.3 Ra 2024/02/0240 | Wiedergabe an den Rechtssatz angeglichen. |
| 2.4 § 10 Abs 5 und 6 | Befund auf die Erteilung beschränkt. |
| 2.5 § 12 Abs 5 bis 8 und 10 | als nicht modelliert geführt. |
| 2.6 frühere Fassung § 15 | Behauptung gestrichen. |
| 3.1 Zeitzonen | Eingabe in Minuten. |
| 3.2 sechs Monate Sperre | am Tag selbst `offen`, Satz angepasst. |
| 3.3 Docstring Zustimmung | laufende Frist genannt. |
| 3.4 § 8 Abs 2 | Befund auf Satz 1 beschränkt, Satz 3 als nicht modelliert. |
| Aussagenprüfung 16 Docstring Kreditrahmen | berichtigt. |
