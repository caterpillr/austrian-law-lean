# Review: K-DRG 1994 – Erholungsurlaub und Freistellungen der Kärntner Landesbeamten (§§ 69 bis 82)

Geprüft: `KtnDRG/Erholungsurlaub.lean`, `KtnDRG/Freistellungen.lean`, `Fragen/KtnDienstrechtUrlaub.lean` gegen den Gesetzestext (Fassung 31. 12. 2026) und die früheren Fassungen. Zuerst Fragen und Signaturen selbst beantwortet, dann die Rümpfe verglichen. Fünf Fragen stimmen mit meiner Lösung überein, bei der Frühkarenz-Frage der zweite Halbsatz nicht (Fund 3). Rechtsprechung: zwei Abfragen wiederholt (VwGH Rechtssätze K-DRG § 74, LVwG § 79c: je 0 Treffer). Prüfblatt stichprobenweise: §§ 147 und 147a betreffen nur Bezüge (bestätigt), § 1 passt; § 1a (Sprachliche Gleichbehandlung) fehlt dort, siehe Fund 3. Nicht geprüft: Gate, Build.

## Klasse 1 (falsches Ergebnis)

1. `Erholungsurlaub.verbrauchGrenzeEingehalten`: § 72 Abs 1 befreit frühere Vertragsbedienstete nur „im ersten Kalenderjahr des öffentlich-rechtlichen Dienstverhältnisses“ von § 73 Abs 2. Das Modell befreit sie immer, auch in den Monaten der ersten zwölf, die ins zweite Kalenderjahr fallen, und im Jahr des Ausscheidens. Beispiel: Ernennung 1. 7. 2027, Verbrauch 2028 bei `verbrauchGrenzeEingehalten 224 6 224 true` = `true`, richtig `false`. Vorschlag: Eingabe `erstesKalenderjahrNachVertragsdienst`, Doc-Kommentar und Satz `verbrauch_grenze` anpassen.
2. `Freistellungen.karenzEnde`: § 79a Abs 2 Satz 1 („§ 79 Abs. 1c Z 1 gilt nicht für Karenzurlaube gemäß Abs. 1 Z 1“) fehlt, obwohl `pflegekarenzDauer` den Schlüssel `@key 20000360/p79a/abs2/satz1` trägt. Beispiel: Pflege eines behinderten Kindes, `karenzEnde ⟨2027,1,1⟩ ⟨1975,6,1⟩ ⟨2030,5,10⟩ false .nein` = 31. 5. 2030, richtig 31. 12. 2039. `ausgenommen = true` hilft nicht, denn Z 2 (64. Lebensjahr) gilt weiter. Vorschlag: eigene Eingabe `pflegeBehindertesKind`, Schlüssel dorthin verlegen.
3. `Freistellungen.fruehHoechstTage .mitPartnerin` vor dem 1. 12. 2025 = `none`, dazu der Befund „Beamtinnen, die mit der Mutter eines Kindes in Partnerschaft leben, haben die Frühkarenz erst seit 1. Dezember 2025“ und die Antwort in `frage_ktn_fruehkarenz_partnerin` („noch nicht geregelt“). § 79c Abs 1 erfasst in allen gelesenen Fassungen „Einem Beamten“, der „mit der Mutter in einer Ehe, eingetragenen Partnerschaft oder Lebensgemeinschaft“ lebt; nach § 1a betreffen die Ausdrücke „alle Geschlechter gleichermaßen“. Die Partnerin der Mutter war also nach Abs 1 erfasst (bis Ende des Beschäftigungsverbots; bis 28. 2. 2021 vier Wochen, dann 31 Tage). Neu ist nur der Zeitraum nach Abs 2a. Vorschlag: für die Partnerin der Mutter wie `.partnerDerMutter` rechnen (mindestens `offen`), Befund, Kopf, Frage und Satz berichtigen.
4. `Freistellungen.anspruchAngehoerige`: § 79a Abs 1 Z 2 verlangt außer der Pflegestufe, dass sich der Beamte der Pflege „unter gänzlicher Beanspruchung seiner Arbeitskraft in häuslicher Umgebung widmet“, Z 2 und 3 außerdem eine in § 79b Abs 1 genannte Person. Nichts davon ist Eingabe oder Annahme: Stufe 3 bei Heimpflege einer fremden Person ergibt `some true`. Vorschlag: Eingaben ergänzen (oder umbenennen in `pflegegeldstufeGenuegt` und die Voraussetzungen als nicht modelliert nennen).

## Klasse 2 (irreführend oder zu weit)

5. `karenzEnde` wählt die Fassung nach dem Beginn des Urlaubs: `karenzEnde ⟨2023,1,1⟩ … .ja` = 29. 2. 2036, obwohl Z 1 seit der Novelle für diese Karenzurlaube nicht mehr gilt. Eine Übergangsregel, nach der laufende Urlaube beim alten Recht bleiben, habe ich nicht gefunden. Vorschlag: bei `beginn` vor 2024, `.ja` und Zehnjahresgrenze nach dem Inkrafttreten höchstens `offen` (oder das neue Ergebnis). Außerdem nennt die Inkrafttretensbestimmung für „Art. I Z 17 (betreffend § 79 Abs. 1c K-DRG 1994 …)“ den 1. Dezember 2023, das RIS führt die neue Fassung ab 1. 1. 2024; der Kopf sollte das nennen.
6. Rückwärtsfristen: `meldungRechtzeitig` und `monateVorher` (damit `antragPflegeKindRechtzeitig`, `sabbaticalAntrag`) sagen bei einem Tag Verspätung `nein`, auch wenn der letzte Tag ein Sonntag ist. Beispiel: Antritt 28. 3. 2027, Meldung Montag 1. 3. 2027 (28 Tage davor ist Sonntag, der 28. 2.): `some false`. AGENTS 3.2 verlangt hier `offen`.
7. Fehlende Voraussetzungen ohne Eingabe und ohne Eintrag unter „Nicht modelliert“: `fruehZulaessig` sagt „zulässig“ ohne Partnerschaft, gemeinsamen Haushalt, Alter des angenommenen Kindes und Zeitraum (Abs 1 bis 3); `zweiteWoche` hat keine Eingabe, dass die Person ein Kind im Sinn des Abs 2a lit b ist (`haushalt = true` genügt); `pflegeGrundLitA` setzt Erkrankung oder Unfall, notwendige Pflege und Nachweis voraus. Vorschlag: Eingaben oder ausgewiesene Annahmen, `fruehZulaessig` etwa in `fruehAusmassZulaessig` umbenennen.
8. Übergangsbestimmung zu § 82 fehlt: Für Beamte, die durch Erklärung nach § 15b ausscheiden und vor dem 31. März 1966 geboren sind, beträgt die Rahmenzeit ein Jahr, die Freistellung sechs Monate, die Wartezeit sechs Monate (Antrag teils einen Monat vorher). `rahmenzeit … 1` = `some false`. Vorschlag: im Kopf und im Doc-Kommentar als nicht modelliert nennen.

## Klasse 3 (klein)

9. Schlüssel decken mehr, als modelliert ist: `p79/abs1a` (Satz 2, Beendigung bei Aufnahme einer Tätigkeit, fehlt), `p79b/abs8` (Satz 3, Verlangen der Landesregierung, fehlt), `p79b/abs1` (Personenkreis ist keine Eingabe).
10. Der erste Befund in `Erholungsurlaub` und der Befund in `uebergabe`/`site/beitraege/befunde` sagen „bekommt alle vier Tage zurück“ ohne die Bedingungen (kein Vorsatz oder grobe Fahrlässigkeit, Meldung und Nachweis, keine ursächliche Erwerbstätigkeit). Ergänzen.
11. `Erholungsurlaub`, Kopf: Landeslehrer sind nach § 1 Abs 4 ausgenommen (gilt auch für `Freistellungen`).
12. Doc-Kommentar von `verfallEnde` nennt „Krankheit“; § 56 Abs 2 erster Satz nennt auch Unfall und Gebrechen.
13. „Lesarten“ in `Freistellungen` erklärt das `offen` am 12. Geburtstag nur für Abs 2a, nicht für `begleitungAlter` (Abs 1 lit c) und nicht die gleiche Wahl bei `kindUnterZwei` und `anspruchKind`.

## Ohne Befund

Wortlaut der Stufen in § 70 und § 77, Grenze 30. September, Aufrundung nach § 70 Abs 4, Verfall nach § 74 (31. 12. des Folgejahres, ein Jahr mehr, Karenz, Abs 2), drei und vier Krankheitstage, § 77 an 39/40, 49/50, 59/60, Höchstdauern in § 79a Abs 2 und § 79b, Stichtag 28. 12. 2022 in § 80, § 82 Abs 1, 3 und 6.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `verbrauchGrenzeEingehalten` nimmt `erstesKalenderjahr`; die Ausnahme gilt nur dort. Satz `verbrauch_grenze` angepasst. |
| 2 | `karenzEnde` nimmt `pflegeBehindertesKind` (nur Altersgrenze); Schlüssel § 79a Abs 2 Satz 1 dorthin; Beispiel. |
| 3 | Vor dem 1. Dezember 2025 für die Partnerin der Mutter keine Aussage (`none`), Kopf, Befund und Frage sagen „offen“. |
| 4 | `anspruchAngehoerige` nimmt `angehoeriger` und `ganzZuhause`. |
| 5 | Urlaube mit Beginn vor 2024 und Arbeit im öffentlichen Interesse: `offen`, wenn die zehn Jahre ab 1. Dezember 2023 enden; Kopf nennt beide Daten. |
| 6 | `spaetestensBis`: nach dem letzten Tag bis zum nächsten Werktag `offen` (`meldungRechtzeitig`, `monateVorher`); Beispiele. |
| 7 | `zweiteWoche` nimmt `kind`; `pflegeGrundLitA` heißt `pflegeKreisLitA`, `fruehZulaessig` heißt `fruehAusmassEingehalten`; was nicht geprüft wird, steht im Docstring. |
| 8 | §-82-Funktionen nehmen `ruhestandsUebergang` und geben dann keine Antwort; im Kopf genannt. |
| 9 | Schlüssel für § 79 Abs 1a, § 79b Abs 1 und Abs 8 auf die modellierten Sätze begrenzt, Rest unter „Nicht modelliert“. |
| 10 | Befunde nennen die Bedingungen. |
| 11 | Beide Köpfe nennen die Ausnahme der Landeslehrer (§ 1 Abs 4). |
| 12 | Docstring `verfallEnde` nennt Unfall und Gebrechen. |
| 13 | Lesart zu den Geburtstagen ergänzt. |
