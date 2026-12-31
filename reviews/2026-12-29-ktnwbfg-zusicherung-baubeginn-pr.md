# Gegenprüfung vor dem Pull Request: K-WBFG 2017 (§§ 1 Abs 2 Z 11, 2, 8, 11, 43, 44)

Geprüft gegen den zwischengespeicherten RIS-Text (Gesamtfassung, die neun Fassungsseiten zu §§ 2, 2a, 8, 11, 43, 44, § 50 und Anlage 1,
OGH 3 Ob 93/98t), zuerst Gesetz, Fragen und Signaturen, dann die Modelle. Kein Lake-Build, kein Abruf im RIS oder Web.
Klassen: 1 verdrehte Ungleichung oder falsche Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlender Fall,
4 kleine Unschärfe. Pfade relativ zu `AustrianLawLean/`.

## Funde

### Klasse 1 und 2

Keine.

### Klasse 3

1. **`KtnWBFG/Baubeginn.lean`: § 2a Abs 1 fehlt im ganzen Modul.** § 2a Abs 1 erlaubt seit 27. Juni 2024 einem Förderungsprogramm aus
   Bundesmitteln, „von den Förderungsvoraussetzungen und sonstigen Bestimmungen dieses Gesetzes“ abzuweichen, soweit erforderlich, also
   möglicherweise auch von §§ 43 und 44. `gilt` (aus `Grundsaetze.anwendbar`) erfasst das nicht. Beispiel: Förderung aus einem solchen
   Programm, das den früheren Baubeginn zulässt; `baubeginn` gibt `some .verboten`. Nur `Grundsaetze.lean` nennt § 2a (unter
   `## Annahmen` und `## Nicht modelliert`). Vorschlag: denselben Vorbehalt in den Kopf von `Baubeginn.lean` und, kurz, in den Kopf von
   `Fragen/WohnbaufoerderungKaerntenBau.lean` (Frage `frage_bauen_vor_zusicherung`). Die Bestimmung tritt nach Anlage 1 mit Ablauf des
   31. Dezember 2026 außer Kraft; zugesicherte Förderungen laufen nach § 50 Abs 16 weiter.
2. **`Fragen/WohnbaufoerderungKaerntenBau.lean`, `frage_auszahlung_ohne_grundbuch`, und `Grundsaetze.auszahlungGehindert`:
   § 11 Abs 4 fällt weg.** Die Antwort sagt ohne Einschränkung „Ausgezahlt wird erst nach der Sicherstellung im Grundbuch“. Nach § 11
   Abs 4 genügt die Treuhanderklärung „als Sicherstellung zwischenzeitig“. Ob sie die „grundbücherliche Sicherstellung“ des § 8 Abs 3
   ersetzt, ist offen. Der Docstring der Funktion sagt, sie entscheide das nicht; mit `grundbuecherlichSichergestellt = false` gibt sie
   aber immer `some true`, auch wenn eine Treuhanderklärung vorliegt. Der Wortlaut von § 8 Abs 3 trägt das Nein zum „Recht darauf“, die
   Gegenlesart sieht der Leser jedoch nicht (das frühere Review, Fund 6, ist damit nur teilweise erledigt). Vorschlag: in der Antwort
   ergänzen „Ob eine Treuhanderklärung eines Notars oder Rechtsanwalts (§ 11 Abs 4) dafür genügt, sagt das Gesetz nicht“, und im
   Docstring die Funktion als Prüfung des Wortlauts von § 8 Abs 3 bezeichnen (oder die Treuhand als Eingabe führen und dann offen lassen).
3. **`KtnWBFG/Baubeginn.lean`, `widerrufMoeglich`: Umkehrschluss.** § 44 Abs 1 sagt „kann … widerrufen werden, wenn“. Sind alle
   Bedingungen erfüllt, gibt die Funktion `some false`, unter dem Namen „Widerruf möglich“ also ein sicheres Nein. Der Absatz gibt nur
   eine Befugnis; ob ein Widerruf aus anderem Grund in Betracht kommt, sagt er nicht. Der Docstring schränkt auf Abs 1 ein, der Name
   nicht. Vorschlag: `none` („Abs 1 gibt dazu nichts“) oder ein Name wie `widerrufNachAbs1`; `ktnwbfg_widerruf_grenzen` nachziehen.
4. **`KtnWBFG/Baubeginn.lean`, `baubeginn`: Antrag vor 2023, Baubeginn ab 2023.** Bis 31. Dezember 2022 durfte bei Sanierungen nach Abs 6
   „bereits zum Zeitpunkt der Antragstellung“ begonnen werden. LGBl. 115/2022 enthält in Anlage 1 keine Übergangsregel zu § 43. Das Modell
   richtet sich allein nach dem Tag des Baubeginns: Sanierung Z 2, vollständiger Antrag im Dezember 2022, Baubeginn im Jänner 2023,
   keine Richtlinie: `some .verboten`. Der Kopf nennt die Lesart, aber kein Beispiel zeigt diesen Fall, und die Gegenlesart (die mit dem
   Antrag entstandene Befugnis bleibt) fehlt. Vorschlag: Antragsdatum als Eingabe und für diesen Fall `.offen`, oder Gegenlesart nennen
   und mit einem Beispiel zeigen.

### Klasse 4

5. **`KtnWBFG/Grundsaetze.lean`, `gehtVor`:** hat keinen Stichtag. Der Kopf sagt „`none` vor dem 1. Jänner 2018“;
   `gehtVor true true ⟨2017, 3, 1⟩ ⟨2017, 3, 2⟩` gibt `some true`. Vorschlag: im Docstring sagen, dass nur `gilt` die Zeit abdeckt, oder
   den Stichtag ergänzen.
6. **`KtnWBFG/Baubeginn.lean`, Feld `imWohnbauprogramm`:** § 50 Abs 9 Satz 2 (das am 1. Jänner 2018 geltende Wohnbauprogramm gilt als
   Programm im Sinn des § 3) ist für die Fassung bis 9. Dezember 2019 erheblich und wird nicht genannt.
7. **Prüfblatt (Arbeitsunterlage, nicht Teil des Beitrags), drei Angaben „ohne Wirkung“ nachgelesen:**
   * §§ 30 und 34 bis 41 „entfallen“: stimmt für die geltende Gesamtfassung.
   * §§ 44a und 45 „kein Ergebnis für die modellierten Stellen“: für § 45 (Datenverarbeitung) richtig. § 44a Abs 2 lässt die
     Bestimmungen für die Landesregierung bei einer Übertragung auch für den betrauten Dritten gelten; das berührt die Eingabe
     `geprueftUndEntsprechend` (§ 43 Abs 3, „von der Landesregierung geprüft“). Die Angabe ist zu weit; ein Satz am Feld genügt.
   * § 50 „Abs 2-5, 8, 12-16 betreffen andere Stellen“: Abs 5 (Vorhaben nach dem IV. Abschnitt des Gesetzes von 1997) berührt den
     Anwendungsbereich, den `anwendbar` rechnet; der Docstring der Funktion sagt richtig, dass er nicht geprüft ist. Abs 9 Satz 2 siehe
     Fund 6. Die Zeile nennt Abs 6a, 6b, 9 bis 11 nicht.
   * Außerdem steht § 2a dort als „im Kopf unter ‚Nicht modelliert‘“; das gilt nur für `Grundsaetze.lean` (Fund 1).

## Ohne Befund

* § 43: drei Fassungen, Grenzen 9./10. Dezember 2019 und 31. Dezember 2022/1. Jänner 2023; Abs 1, 2, 4, 5 gleich; Unterschiede in
  Abs 3 und 6 richtig wiedergegeben. Die drei Voraussetzungen des Abs 2 samt „sofern“ in Z 3 sind Eingaben.
* § 2: alte und geltende Fassung in Abs 2, 3, 5, 7 wortgleich, Schlussteil von Abs 3 erfasst. „dürfen nur gewährt werden“ wird nur als
  Hindernis gerechnet (`stehtEntgegen`), nie als Zusage.
* § 1 Abs 2 Z 11: 31. Dezember 2024 `none`, 1. Jänner 2025 `some false`; nicht fossil ergibt `none`, kein „ja“.
* § 11 Abs 1 bis 4 (außer Fund 2), § 44 Abs 2 (Verfügungen von Todes wegen `none`).
* OGH 3 Ob 93/98t: Geschäftszahl und Datum wie im Entscheidungstext, als Analogie gekennzeichnet; Norm-Suchen mit dem Vorbehalt zum
  Normfeld wiedergegeben.
* Alle fünf Fragen beginnen mit „Nein“ und nennen Kärnten.

Inoffiziell, keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | § 2a Abs 1 im Kopf von `Baubeginn.lean` und in den Fragen genannt |
| 2 | Antwort um § 11 Abs 4 ergänzt; Docstring: Prüfung nach dem Wortlaut von § 8 Abs 3 |
| 3 | `widerrufMoeglich` gibt bei erfüllten Bedingungen `none` |
| 4 | Gegenlesart im Kopf, Beispiel für Sanierung Z 2 mit Baubeginn 2023 |
| 5 | Docstring `gehtVor`: nur `gilt` deckt die Zeit ab |
| 6 | § 50 Abs 9 Satz 2 im Kopf genannt |
| 7 | Prüfblatt: Angaben zu § 2a und § 44a berichtigt; § 50 Abs 5 bleibt beim Hinweis im Docstring von `anwendbar` |
