# Review: Strafbestimmungen Bauprodukte Wien (Art. 1 § 24) und Vorarlberg (§ 36), 2026-12-30

Nur gelesen (kein RIS, kein lake). Die eigenen Antworten aus dem Gesetzestext standen vor dem Öffnen der Module fest.
Übereinstimmend: Wiener Rahmen (Z 12 mit Mindestbetrag), Dauerdelikt- und Verfallmengen beider Länder, Höchststrafen
(o, q, t: 14.000; a, u, y: 50.000), Grenztage 12./13. 7. 2022 und 24./25. 2. 2025. `mindest := none` wird nirgends als 0 gelesen.

## Klasse 1 (falsches Ergebnis oder falsche Lesart)

1. `WrBauprodG/Strafen.lean` `ergebnis`, `VbgBauprodG/Strafen.lean` `ergebnis`. Gesetz (Vbg lit y): „den in Entscheidungen, ausgenommen Entscheidungen nach § 33, getroffenen Anordnungen der Marktüberwachungsbehörde nicht nachkommt.“
   Modell: `gerichtlich` und (Vbg) lit y mit `entscheidungNach33` werden vor dem Datum geprüft. `ergebnis ⟨2020,1,1⟩ 'y' false true = .nichtNachDieserNorm`, obwohl die alte Fassung nicht gelesen ist (auch die Buchstaben können andere gewesen sein). Kopf und Docstrings sagen, Taten davor ergäben `nichtGeregelt`. Abhilfe: Datum zuerst prüfen.
2. `Fragen/Bauprodukte.lean` `frage_wien_bescheid_mindest`. Gesetz: „mit einer Geldstrafe von mindestens 2.500 Euro und höchstens 50.000 Euro zu bestrafen.“
   Modell: auf „Muss ich mindestens 2.500 Euro zahlen?“ ein glattes „Ja“. Der Rahmen stimmt, die persönliche Folge nicht sicher: VStG § 20 (außerordentliche Milderung, Jugendliche) erlaubt ein Unterschreiten bis zur Hälfte; §§ 21/45 VStG sind ebenfalls nicht geprüft (aus Vorwissen, VStG hier nicht gelesen). Frage auf den gesetzlichen Strafrahmen umstellen.

## Klasse 2 (falsche Behauptung in Docstring oder Satzname)

3. `VbgBauprodG/Strafen.lean` `dauerdelikt`, `vlbg_verfall_nur_dauerdelikt`. Gesetz: „Übertretungen nach Abs. 1 sind, soweit der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte.“
   Modell: `true` für jeden Buchstaben; der Docstring nennt das Anhalten „(Eingabe, nicht hier gerechnet)“, eine solche Eingabe gibt es nicht. Der Satz behauptet unbedingt „ist … ein Dauerdelikt“.
4. `VbgBauprodG/Strafen.lean` Kopf, `Ergebnis.nichtNachDieserNorm`, `ergebnis`. Gesetz (§ 33 Abs 2): „so ist darüber mit Bescheid des Österreichischen Instituts für Bautechnik zu entscheiden.“
   Modell: „Die Ausnahme meint also die Kostenbescheide“, als Tatsache („also“), gestützt nur auf Abs 1 Satz 3. § 33 kennt auch den Entschädigungsbescheid (Abs 2) und die Kostenvorschreibung an die einschreitende Person (Abs 3); lit y sagt „Entscheidungen nach § 33“. Eingabe so benennen, die Verengung streichen. Der Punkt unter „Nicht modelliert“ ist zudem unverständlich; `beispiel_y_33` sagt „keine Strafe nach dieser Norm“, gezeigt ist nur lit y.
5. `verfall_nur_dauerdelikt` (Wien, Befunde und Docstring), `vlbg_verfall_nur_dauerdelikt`. Gesetz (Wien Abs 6): „können für verfallen erklärt werden, wenn …“.
   Modell: „Verfall (Abs 6) setzt ein Dauerdelikt voraus“. Das Gesetz stellt diese Voraussetzung nicht auf; es ist nur eine Teilmengenbeziehung der beiden Ziffernlisten.
6. `WrBauprodG/Strafen.lean` `hoechst_50000`, Befunde. Der Docstring behauptet auch den Mindestbetrag ab Z 5, der Satz beweist nur die Höchststrafe (Mindestbetrag: `mindest_ab_z5`). Der Befund „Z 1 bis 4 haben keinen Mindestbetrag, Z 5 bis 26 …“ verweist auf `grenze_z4_z5`, das nur Z 4 und 5 zeigt.
7. `VbgBauprodG/Strafen.lean` Kopf, Annahmen: „(`mindest` fehlt in `Strafrahmen`)“. Dieses Modul hat keine Struktur `Strafrahmen`.

## Klasse 3 (fehlende Lesart oder fehlender Punkt unter „Nicht modelliert“)

8. `WrBauprodG/Strafen.lean` Kopf, `verfallMoeglich`. Gesetz: „wenn der Wirtschaftsakteur oder die Wirtschaftsakteurin nicht sicherstellt, dass diese Bauprodukte nicht auf dem Markt bereitgestellt werden.“ Die Bedingung fehlt im Modul ganz (auch in Vbg unter „Nicht modelliert“ nicht genannt).
9. `WrBauprodG/Strafen.lean` „Nicht modelliert“. Es fehlt: `ergebnis` setzt voraus, dass der Tatbestand der Ziffer erfüllt ist (auch Vbg). Bei Z 22 ist der Schlussteil („ohne dass es den in der Baustoffliste ÖE kundgemachten Leistungsanforderungen oder Verwendungsbestimmungen entspricht und es das CE-Kennzeichen trägt“) weder wiedergegeben noch die Lesart genannt, ob schon das Fehlen eines der beiden genügt; der Satz dazu ist schwer verständlich. Abs 4 (Etikett, Verpackung, Begleitunterlagen) und Abs 5 fehlen.

## Klasse 4 (nur Wortlaut)

10. `Fragen/Bauprodukte.lean`: `frage_wien_ce_kennzeichnung` und `frage_vorarlberg_nutzer_unterrichten` beginnen nicht mit Ja, Nein oder „Das ist offen“; in `frage_wien_bescheid_mindest` und `frage_vorarlberg_verfall` nennt die Antwort das Land nicht ausdrücklich (nur die Frage).
11. `frage_vorarlberg_nutzer_unterrichten`: „über die Verpflichtungen nach § 21 unterrichtet“ ist schief. Lit t: „die Nutzer und Nutzerinnen entgegen den Verpflichtungen nach § 21 nicht unterrichtet“; § 21 trifft Hersteller energieverbrauchsrelevanter Bauprodukte (Unterrichtung über Rolle und ökologisches Profil).
12. Beide Module verweisen auf eine „PR.md“, die nicht im Repo liegt, und haben keinen Abschnitt `## Rechtsprechung`. „das einzige Dauerdelikt-Ausnahme“ ist grammatisch falsch.

## Prüfblatt (`PRUEFBLATT.md`, Tabelle 1)

- Wien Art. 1 § 25, „keine Wirkung im Modell“: richtig (AVG, Zwangsmaßnahmen, Zuständigkeit, Sachverständige; nichts für Rahmen oder Verfall).
- Vorarlberg § 33: steht **nicht** als „keine Wirkung“, sondern als „Wirkung“; das ist richtig, die Begründung (nur Abs 1 Satz 3) aber zu eng (Fund 4).
- Vorarlberg § 37 Abs 3, „keine Wirkung auf die Fassung“: richtig (AVG sinngemäß nur bis 31. 12. 2013). Die Zeile übergeht Abs 2 (EWR-Bezug der §§ 17 und 22), das die Fassung ebenfalls nicht ändert.

**Urteil:** Zahlen, Mengen und Stichtage stimmen; vor dem Commit Fund 1 bis 4 beheben.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Datum vor Ausnahme lit y) | Behoben: in `VbgBauprodG/Strafen.lean` `ergebnis` prüft der Zeitpunkt vor der Ausnahme nach § 33. |
| 2 (Frage Mindestbetrag) | Behoben: Antwort auf den gesetzlichen Rahmen umgestellt, Einzelfall ausdrücklich offen gelassen. |
| 3 (Dauerdelikt Vlbg) | Behoben: Docstring sagt, dass die Dauer nicht gerechnet wird; Satz als Mengenbeziehung benannt. |
| 4 (§ 33 als Kostenbescheide) | Behoben: die Verengung auf Kostenbescheide gestrichen; Eingabe `entscheidungNach33` ist die Tatfrage. |
| 5 (Verfall setzt Dauerdelikt voraus) | Behoben: als Mengenbeziehung beschrieben, nicht als Voraussetzung. |
| 6 (Docstring Mindestbetrag bei `hoechst_50000`) | Behoben: Docstring nennt nur die Höchststrafe; Mindestbetrag bei `mindest_ab_z5`. |
| 7 (`Strafrahmen` in Vlbg-Kopf) | Behoben: Verweis auf eine nicht vorhandene Struktur gestrichen. |
| 8 (Bedingung Verfall Wien) | In „Nicht modelliert“ genannt, Wortlaut zitiert. |
| 9 (Schlussteil Z 22, Abs 4/5) | In „Nicht modelliert“ genannt, Lesart offen. |
| 10 (Fragen ohne Ja/Nein, Land) | Behoben: alle Antworten beginnen mit Ja und nennen das Land. |
| 11 (Wortlaut lit t) | Behoben: Frage an den Wortlaut von lit t angeglichen. |
| 12 (PR.md, Rechtsprechungsabschnitt, Grammatik) | Behoben: Verweise entfernt, Abschnitt `## Rechtsprechung` ergänzt, Satz korrigiert. |
| Prüfblatt Zeile § 33 und § 37 | Behoben. |

Offen bleibt die Rechtsprechung zu beiden Normen (Reader). Das Gate meldet außerdem zwei neue Normen ohne Hash (HASH-PENDING).
