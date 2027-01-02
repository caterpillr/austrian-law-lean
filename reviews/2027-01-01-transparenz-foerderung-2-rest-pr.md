# Zweitreview: Bgld FTG und Tir AN-FöG § 12 Abs 4 (Module und Fragen)

Geprüft gegen die Gesetzestexte (Stand 2. Januar 2027), ohne Build und ohne RIS-Abfrage. Eigene Antworten zu den sechs Fragen
vorab aus dem Text: stimmen im Ergebnis mit dem Modell überein (17.3.2026 verspätet; Bgld-Löschung bis 4.6.2036 ja, sofern keine
Verpflichtung entgegensteht; Erklärung bis 1.3.2027 ja; 27.8.2026 offen; Tir 2.6.2033 ja; Altfall 2014 offen).
Grenztage und Wochentage stimmen. Keine leeren oder unerfüllbaren Sätze gefunden.

Klasse 1: 0. Klasse 2: 3. Klasse 3: 5.

## Klasse 2

1. **Fragen/FoerdertransparenzRest.lean:23-24** (`frage_bgld_mitteilung_vierzehn_tage`).
   Text, § 10 Abs 1: „unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen“.
   Antwort: „Die Mitteilung ist spätestens innerhalb von 14 Tagen fällig … Auch wenn die Meldung unzumutbar wäre, gilt diese Grenze.“
   Das „unverzüglich“ geht verloren (14 Tage lesen sich als freie Frist), und unzumutbar ist nicht die Meldung, sondern die unverzügliche Meldung.
   Kleinste Korrektur: „Nein. Zu melden ist unverzüglich; nur wenn das unzumutbar ist, bleiben höchstens 14 Tage, also bis 16. März 2026.“
2. **BgldFTG/Fristen.lean:163** (`loeschungNachAbwicklungBgld`) und **TirAFG/Fristen.lean:70** (`loeschungFoerderverfahren`).
   Text: Bgld § 12 Abs 8 „spätestens zehn Jahre“; Tir § 12 Abs 4 „längstens sieben Jahre“. Bgld begrenzt daneben früher: § 12 Abs 2 Z 5
   („Speicherdauer auf das erforderliche Ausmaß beschränkt“), Abs 3 („soweit und solange“).
   Modell: vor dem Jahrestag `.nein`, ohne zu sagen, dass das nur heißt „Höchstfrist nicht abgelaufen“; eine frühere Löschpflicht
   (auch Art. 17 DSGVO) ist damit nicht verneint. Das gemeinsame Modul sagt das nur bei `hoechstfristUeberschritten`.
   Kleinste Korrektur: in beide Docstrings „`nein` heißt nur: die Höchstfrist ist nicht abgelaufen; eine frühere Löschung kann geboten sein“;
   bei Bgld unter ‚Nicht modelliert‘ Abs 2 Z 5 und Abs 3 als frühere Grenzen nennen (dort steht bisher „keine Frist“).
3. **BgldFTG/Fristen.lean:163, 197** (Abwicklung vor Inkrafttreten).
   Text: § 12 Abs 8 erfasst Daten, „die gemäß Abs. 1 bis 3 verarbeitet werden“; in Kraft seit 28. August 2025, keine Übergangsregel für Altfälle.
   Modell: Abwicklung beendet 1. Juni 2016 ergibt am 2. Juni 2026 `.ja`. Ob vor dem Gesetz verarbeitete Daten erfasst sind, sagt der Text nicht;
   die Annahmen nennen die Lesart nicht, und das Tiroler Modul antwortet im entsprechenden Fall `offen`.
   Kleinste Korrektur: für `beendet` vor dem 28. August 2025 `.offen` (Beispiele auf ein späteres Ende umstellen), oder die Lesart
   ausdrücklich unter ‚Annahmen‘ nennen.

## Klasse 3

4. **BgldFTG/Fristen.lean:67**: „§ 12 Abs 8 Satz 2 (selektive frühere Löschung)“. Abs 8 hat nur einen Satz. Korrektur: „§ 12 Abs 8, Halbsatz zur selektiven Löschung“.
5. **TirAFG/Fristen.lean:108**: „(Abs 1 und 2 des § 14); … nicht gelesen“. § 14 hat keine Absätze (Einleitung mit lit a bis d) und steht im
   gelesenen Text. Korrektur: „§ 14: Auftrag zu Richtlinien; keine Frist.“
6. **BgldFTG/Fristen.lean:51**: „auch eine unzumutbare Verzögerung des unverzüglichen Meldens“. Korrektur: „auch wenn das unverzügliche Melden unzumutbar ist“.
7. **Fragen:38-40** und Docstring von `vollstaendigkeitBgld` (BgldFTG:153): § 9 Abs 3 verlangt, fehlende Angebote „anzuführen und zu begründen“;
   „begründen“ fehlt. Korrektur: ergänzen.
8. **BgldFTG/Fristen.lean:103-112**: `spaetestensAbBgld` und `spaetFrist` sagen dasselbe, `spaetestensAbBgld` wird nicht verwendet.
   Korrektur: eine streichen (Schlüssel `@key 20001529/p14/abs2` bleibt an `zeitlichePflichtBgld`).

## Erledigung

1. Behoben in der Antwort der Frage.
2. Behoben in beiden Docstrings; § 12 Abs 2 Z 5 und Abs 3 unter „Nicht modelliert“.
3. Behoben: Abwicklungen vor dem Inkrafttreten sind `offen`.
4., 5., 6., 7., 8. Behoben.
