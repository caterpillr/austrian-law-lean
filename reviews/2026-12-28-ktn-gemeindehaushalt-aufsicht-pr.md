# Review: Kärnten, Gemeindehaushalt und Gemeindeaufsicht, vor dem PR (`KtnGHG/`, `KtnAGO/`, `Fragen/KtnGemeindehaushalt.lean`)

Unabhängige Gegenprüfung: Antworten und Grenztage aus dem Gesetzestext, Vergleich mit dem Modell. Gebaut wurde nicht; die Ergebnisse sind
an den Definitionen nachgerechnet. Keine Rechtsauskunft.

**Ergebnis:** Die Grenzen beim Kontokorrentrahmen (45, 33, 50 und ab 2027 wieder 33 Prozent), die inneren Darlehen, die Investitionsschwellen,
§ 104 K-AGO und die nachgesehenen Grenztage stimmen. Die Rechtssätze zu § 100 (VwGH, vier Treffer, Abfrage wiederholt) entsprechen dem Kopf.
Ein Ergebnis ist falsch (Punkt 1), eine Antwort in den Fragen gilt nicht für die Frage, wie sie gestellt ist (Punkt 2).

## Falsches Ergebnis (Klasse 1)

1. **`KtnGHG/Voranschlag.lean`, `nachtragRechtzeitig`:** Geprüft wird das Jahr des Inkrafttretens, nicht das des Beschlusses.
   `nachtragRechtzeitig .gemeinde 2027 ⟨2026, 11, 15⟩ ⟨2027, 1, 1⟩` ergibt `some .ja`. § 8 Abs 2 K-GHG: Nachtragsvoranschläge „dürfen nur für
   das laufende Finanzjahr beschlossen werden“. Ein 2026 beschlossener Nachtrag für 2027 ist keiner für das laufende Jahr. Abhilfe:
   `beschluss.jahr = finanzjahr` verlangen, mit Beispiel.
2. **`Fragen.KtnGemeindehaushalt.unzustaendig_nach_drei_jahren`:** Die Frage sagt „im Jänner 2024 zugestellt“ und „im Februar 2027“. Bei
   Zustellung am 31. Jänner 2024 fällt das Ende der drei Jahre auf Sonntag, den 31. Jänner 2027; am 1. Februar 2027 gibt `bescheidAufhebbar`
   selbst `offen`. Die Antwort „Nein“ gilt also nicht für jeden Fall der Frage (§ 100 Abs 2 K-AGO: „Nach Ablauf von drei Jahren“). Abhilfe:
   „am 10. Jänner 2024 zugestellt“ in die Frage.

## Zu fest oder Bedingung fehlt (Klasse 2)

3. **`Voranschlag.anteilRichtig`:** `anteilRichtig true 2000000 3 66667` ergibt `some .nein`, obwohl der Betrag nur um ein Drittel Cent vom
   genauen Anteil abweicht (20 000 Euro, drei Personen). Nur das Abrunden ist `offen`. § 11 Abs 2 sagt „zu gleichen Teilen“ und regelt keine
   Rundung; der Befund im Kopf sagt, Abweichungen unter einem Cent seien `offen`. Abhilfe: symmetrisch wie `istProzent`
   (`anteil * 10 * anzahl < v + 10 * anzahl` und `v < anteil * 10 * anzahl + 10 * anzahl`), mit Beispiel.
4. **`Voranschlag.verfuegungsmittelRichtig` (und `verstaerkungsmittelRichtig`), Fall 2019 über dem Prozentsatz:**
   `verfuegungsmittelRichtig .gemeinde 2027 100000000 1200000 1200001` ergibt `some .nein`. Art. V Abs 3 verlangt ab 2022 „mindestens“ den
   Betrag von 2019. Geht diese Übergangsregel dem § 11 Abs 1 vor, genügt auch ein höherer Betrag. Die Lesart im Kopf kennt nur „Betrag von
   2019“ und „Prozentsatz“. Abhilfe: bei § 11 jeden Betrag ab dem von 2019 als `offen` (nur darunter und ungleich dem Prozentsatz `nein`) und
   die Lesart nennen. Bei § 14 Abs 2 die dritte Lesart wenigstens nennen; dort spricht „darf nicht überschreiten“ gegen höhere Beträge.
5. **`Voranschlag.rechtzeitigBeschlossen`:** Ein Beschluss am 15. Dezember 2026 mit Inkrafttreten am 2. Jänner 2027 ist `nein`. § 6 Abs 1
   verlangt, „so rechtzeitig zu beschließen, dass er mit Beginn des Finanzjahres wirksam werden kann“. Ob eine verspätete Kundmachung den
   Beschluss verspätet macht, sagt der Satz nicht. Abhilfe: Beschluss ab dem 1. Jänner `nein`; Beschluss davor und Inkrafttreten danach `offen`.
6. **`KtnAGO/Aufsicht.lean`, `massnahmenRechtzeitig`:** § 102 Abs 3 sagt „innerhalb von drei Monaten“, ohne den Beginn zu nennen (Übermittlung
   nach Abs 2 oder Vorlage an den Gemeinderat). Das Modell rechnet ab der Übermittlung und sagt danach `nein`, ohne die Lesart zu nennen.
   Abhilfe: Lesart im Kopf nennen.
7. **`Kasse.ueberschussVereinnahmen`:** `aufgeklaert` hat keinen Zeitpunkt. Ein erst 2028 aufgeklärter Überschuss aus 2027 ergibt `false`,
   obwohl § 41 Abs 2 auf „bis zum Ablauf des Finanzjahres“ abstellt. Abhilfe: Parameter `bisJahresendeAufgeklaert`.

## Fehlende Prüfung (Klasse 3)

8. **`Genehmigung.foerderdarlehen_frei`:** Befund und Modultabelle sagen „Förderdarlehen und der Kontokorrentrahmen brauchen keine
   Genehmigung“. Der Satz setzt `foerderdarlehen = true` und deckt den Kontokorrentrahmen allein (§ 104 Abs 2 lit b) nicht. Abhilfe: zweiter
   Satz `∀ l f, genehmigungNoetig (.darlehen l f true) … = some false`.

## Text (Klasse 4)

9. **`Fragen/KtnGemeindehaushalt.lean`, Ortsangabe:** Keine Antwort nennt Kärnten; die Fragen zu Nachtrag, Vorhaben, Bürgschaft,
   Förderdarlehen, Grundstücksbeleg, Aufsichtsbeschwerde (beide), Bescheid und Auflösung auch nicht. Abhilfe: „in Kärnten“ in Frage oder
   Antwort.
10. **`Fragen.provisorium_zehntel`:** „Ausgaben des Vorjahres“ statt der „im Voranschlag des Vorjahres beschlossenen Mittelverwendungen“
    (§ 10 Abs 2), und „; Für“ mit großem F.
11. **`Aufsicht.Notwendigkeit.oeffentlicheVerpflichtung`:** § 101 Abs 3 lit a nennt neben Säumnisbeschwerde und Fristsetzungsantrag auch
    „§ 73 Abs. 2 AVG“. Abhilfe: im Doc-Kommentar ergänzen.
12. **`KtnAGO/Genehmigung.lean`, Kopf:** Es fehlt, dass die K-AGO nicht für Klagenfurt und Villach gilt; `genehmigungNoetig`, `zuVersagen` und
    `vorhabenZuVersagen` haben keinen Träger.
13. **`## Nicht modelliert` der K-GHG-Module:** Nicht genannt sind §§ 4, 22 bis 28 (darunter die Sperre nach § 24, die Ausgaben zusätzlich
    sperren kann), 47 bis 50, § 51 Abs 3 und § 52 Abs 1 bis 5. Bei § 7 fehlt Abs 3 (Verpflichtungen nur mit Deckung im Voranschlag oder mit
    Zustimmung), den „Bindung an den Zweck“ nicht erfasst.

## Nachgeprüft ohne Befund

Grenztage: Nachtrag 1./2. Dezember 2027; Rechnungsabschluss 30. April 2027 und 2028 (Sonntag, 1. Mai: `offen` bis 2. Mai); Art. VII Abs 5
(31. Dezember 2026 und 1. Jänner 2027); Art. V Abs 4 und Art. III der Novelle LGBl. Nr. 66/2020; § 15 am 17./18. November 2023; § 51
(Jahrestag `offen`, Investitionsbeleg ab 1. Jänner 2038). Die Novelle LGBl. Nr. 95/2024 ändert laut Gesamtfassung Art. VII Abs 5 nicht sichtbar.
Von den als wirkungslos vermerkten Abschnitten nachgelesen: §§ 3 und 4 (ohne Folge), § 7 und § 24 (siehe Punkt 13).

## Erledigung

| Punkt | Erledigung |
|---|---|
| 1 | Nachtrag verlangt jetzt Beschluss und Inkrafttreten im Finanzjahr; Beispiel 2026/2027. |
| 2 | Frage nennt die Zustellung am 10. Jänner 2024. |
| 3 | `anteilRichtig` symmetrisch wie `istProzent`; Beispiel 66667. |
| 4 | § 11: ab dem Betrag 2019 `offen`, Lesart genannt; dritte Lesart zu § 14 Abs 2 genannt. |
| 5 | Beschluss davor, Inkrafttreten danach: `offen`; Beschluss ab 1. Jänner: `nein`. |
| 6 | Lesart (Beginn mit der Übermittlung) unter „Lesarten“. |
| 7 | Parameter heißt `bisJahresendeAufgeklaert`, Docstring angepasst. |
| 8 | Zweiter Satz `kontokorrent_frei`. |
| 9 | Alle Fragen nennen Kärnten. |
| 10 | Wortlaut der Frage an § 10 Abs 2 angeglichen, Zeichensetzung berichtigt. |
| 11 | § 73 Abs 2 AVG im Docstring. |
| 12 | Abschnitt „Anwendungsbereich“ im Kopf. |
| 13 | Fehlende Paragraphen in `## Nicht modelliert` ergänzt. |

Die Änderungen nach diesem Review wurden gebaut und mit den Zitat- und Hinweisprüfungen geprüft, nicht noch einmal unabhängig gegengelesen.

## Nachtrag: Schlussprüfung (28. 12. 2026)

**Falsches Ergebnis (Klasse 1), von beiden Reviews nicht gefunden:** `kontokorrentProzent` gab ab dem 1. Jänner 2027 33 Prozent (Art. VII
Abs 5 der Novelle LGBl. Nr. 78/2023). Die Novelle LGBl. Nr. 72/2026, kundgemacht am 19. November 2026, hebt diese Übergangsbestimmung in
Art. XIV Abs 1 auf. Die Grenze bleibt bei 50 Prozent, wie es auch die RIS-Gesamtfassung zum 2. Jänner 2027 zeigt. Die Aussagen oben und im
ersten Review zu 33 Prozent ab 2027 sind damit überholt.

Erledigt: `kontokorrentProzent`, Satz `kontokorrent_ab_2024` statt `kontokorrent_2027_sinkt`, die Frage `ueberziehung_2027` (jetzt „Ja“),
der Befund auf der Webseite. Dieselbe Novelle fasst § 99 Abs 1 K-AGO neu; keine Funktion hängt daran, der Kopf von `KtnAGO/Aufsicht` nennt
es. Für die Steiermark und das Burgenland ergab die Suche in den Landesgesetzblättern (Titel, neueste Treffer) keine spätere Änderung der
hier verwendeten Gesetze.
