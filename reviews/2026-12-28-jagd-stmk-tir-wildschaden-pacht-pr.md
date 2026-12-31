# Gegenprüfung: Jagdgesetz Steiermark (1986) und Tiroler Jagdgesetz 2004, Wildschaden, Verfahren, Pachtpflichten

Datum: 28. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

Vorgehen: Zuerst eigene Antworten und Grenztage aus Gesetzestext, öffentlichen Fragen und Signaturen, dann Vergleich mit dem Modell.
Rechtssätze nur gegen gespeicherte Texte geprüft. Keine RIS-Abfrage, kein Lake-Bau.

## Ergebnis

Kein Fund der Klasse 1. Die Grenztage stimmen (Schreckschuss-Fenster, 42 Tage, sieben Werktage, acht Wochen bis 26. Juni 2026,
drei und vier Wochen, Ernteverständigung, Monatsfrist). Die geprüften Zitate aus Rechtssätzen (RS0063099, Ra 2018/10/0023,
Ra 2021/03/0305, 0179/78, 2011/03/0177, 92/03/0266, Ra 2017/03/0104) passen. Vom Prüfblatt nachgelesen: §§ 82h bis 82j Stmk und
§ 63 Abs 2 Stmk sind für die modellierten Teile ohne Wirkung; §§ 65 und 67 Stmk ebenfalls ohne Rechnung, wobei § 65 eine eigene
Zuordnungsregel ist und nicht bloß eine Beschreibung.

## Funde

### 1. (Klasse 2) Aufwandersatz: Stichtag im Code anders als die genannte Lesart
`AustrianLawLean/StmkJagdG/Pachtbindung.lean`, `aufwandersatzPflicht`.
Der Kopf sagt: „§ 23 Abs 2 gilt für die Bestellung ab 6. Februar 2024“. Der Code gibt `none`, wenn die **Aufforderung** davor liegt.
Gegenbeispiel: Aufforderung 15. Jänner 2024, keine Namhaftmachung, Bestellung von Amts wegen am 1. März 2024. Nach der Lesart des
Kopfs gilt Abs 2, das Modell gibt `none`.
Vorschlag: Lesart auf die Aufforderung umschreiben (mit Gegenlesart), oder den Bestellungstag als Eingabe führen und den Fall
dazwischen offen lassen. Ein Beispiel für diesen Fall ergänzen.

### 2. (Klasse 3) Fütterungsanlagen: `ja` auch für die Auflassung, die ein Rechtssatz enger fasst
`AustrianLawLean/TirJagdG/Verhuetung.lean`, `massnahmeZulaessig` (`.fuetterung`).
`.fuetterung` umfasst Errichtung, Änderung, Verlegung und Auflassung. VwGH 2003/03/0184 (zum Jagdgesetz 1983, wortgleicher
Abs 4 Satz 2) folgert, dass die Auflassung nur zulässig ist, wenn die Schäden auf die ungünstige Lage zurückgehen. Das Modell gibt
bei Waldgefährdung, Erforderlichkeit und Verhältnismäßigkeit `ja`, ohne nach der Lage zu fragen. Der Rechtssatz fehlt im Kopf.
Vorschlag: Art der Maßnahme an der Anlage als Eingabe; Auflassung ohne ungünstige Lage nach dem Rechtssatz getrennt führen
(`offen`), unter `## Rechtsprechung` oder `## Spannungen` nennen.

### 3. (Klasse 3) `fuetterungPflicht` sagt `ja`, ohne die Voraussetzungen des Abs 2 zu kennen
Dieselbe Datei. `fuetterungPflicht am true = some .ja`, auch wenn keine waldgefährdenden Schäden vorliegen. Der Doc-Kommentar
verweist auf `massnahmeZulaessig`, die Funktion liefert trotzdem eine feststehende Pflicht.
Vorschlag: Waldgefährdung (und Erforderlichkeit, Verhältnismäßigkeit nach Abs 4 Satz 1) als Eingaben aufnehmen.

### 4. (Klasse 3) Wildabschussvertrag: `some true` aus nur zwei Voraussetzungen
`AustrianLawLean/TirJagdG/Pachtbindung.lean`, `uebertragungZulaessig` (`.abschuss`).
Nicht geprüft ist, ob der Vertrag insgesamt eine unzulässige Unterverpachtung darstellt (§ 20a Abs 2 lit b, § 19 Abs 2) oder
sonst jagdrechtlichen Vorschriften widerspricht (lit a). Der Name „Zulaessig“ verspricht mehr.
Vorschlag: `Option Wertung` mit Eingabe `unterverpachtung`, oder umbenennen (`abschussUebertragbar`) und die Grenze im
Doc-Kommentar nennen.

### 5. (Klasse 3) `vertreiben`: Voraussetzungen des § 62 Abs 2 Satz 1 fehlen
`AustrianLawLean/StmkJagdG/Vorkehrungen.lean`, `vertreiben`.
Der Satz erlaubt das Fernhalten „von seinen Grundstücken“, „zur Vermeidung von Wildschäden“, selbst oder durch bestimmte
Personen. `vertreiben _ false false false = some true` prüft nichts davon (anders als `schreckschuss` mit `berechtigt`).
Vorschlag: `berechtigt` (eigenes Grundstück oder bestimmte Person) und den Zweck als Eingaben, oder als Annahme im Doc-Kommentar.

### 6. (Klasse 3) Befunde versprechen mehr als die genannten Sätze
* `StmkJagdG/Pachtbindung.lean`, `## Befunde` „Versagung beendet die Pacht, bis dahin haftet …“, Beleg
  `haftung_bis_zur_genehmigung`: Der Satz sagt nichts über Versagung, Erlöschen oder Schwebezustand, nur über
  `ausgeschiedenHaftet`. Vorschlag: Satz über `auswechslung` (versagt → `pachtErlischt`) ergänzen und mitnennen.
* `TirJagdG/Verhuetung.lean`, „Wildzaun nie ohne vier Jahre“: `zaun_nie_ohne_unzulaenglichkeit` handelt nur von `monate = none`;
  bei `some 1` sagt das Modell `ja`. Vier Jahre sind keine Wartezeit. Vorschlag: Titel „Wildzaun nie ohne erwiesene
  Unzulänglichkeit“.
* Ebenda, „Eine Verordnung nach § 52a schließt nur Abs 2 aus“ (`verordnung_sperrt_nur_abs2`): bewiesen ist nur `nein` für Abs 2
  bei Methode `.ja`; „nur“ und Abs 1 kommen im Satz nicht vor. Vorschlag: zweite Konjunktion über `entnahmeAkut` und
  allgemeines `w`, oder umbenennen.

### 7. (Klasse 4) Prosa und Modell
* `Schadensverfahren.lean`, `kosten`: „Eine abweichende Einigung geht vor“ kommt in der Funktion nicht vor (auch die Antwort in
  `Fragen/JagdPachtWildschaden.lean` nennt sie). Vorschlag: Eingabe aufnehmen oder auf `kostenfestsetzung` verweisen.
* `mitteilungErfuellt`: `some true` auch bei beliebig später Mitteilung; „unverzüglich“ ist nicht berücksichtigt. Vorschlag:
  als Wertung aufnehmen oder `…Verstaendigt` nennen.
* `einstweiligeVerfuegungZulaessig` (gibt die Eingabe zurück) und `duldungEntfernung` (Konstante) sind Identität bzw.
  Konstante mit Stichtag; im Doc-Kommentar ausweisen.
* Kopf von `Schadensverfahren.lean` nennt § 67 im Titel; § 67 ist nicht modelliert.
* Docstring zum Beispiel der Ernteverständigung: „Samstag, 22. August: offen“ liest sich, als wäre der 22. offen; er ergibt
  `ja`, offen ist der 23.
* `Fragen/…`, Wolf-Antwort: Neben „gegenwärtig gefährdet“ fehlt „oder unmittelbar bedroht“.
* `Fragen/…`, Schreckschuss-Antwort: Das „Nein“ gilt nur für die Befugnis nach § 62; besser „Nicht nach § 62“.

### 8. (Klasse 4) Entfaltende Sätze in der Modultabelle
`vereitelung_nur_bewiesen`, `wald_nur_wiederbewaldung`, `neuer_verwalter_nur_mit_voraussetzungen`,
`haftung_bis_zur_genehmigung` entfalten nur die Definition, sind nicht als solche ausgewiesen und stehen als Schlüsselsätze in
der Modultabelle. Vorschlag: im Docstring „(ausgewiesen: entfaltet die Definition)“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `aufwandersatzPflicht` hat jetzt den Bestellungstag als Eingabe und gibt `Option Wertung`: Bestellung vor dem 6. Februar 2024 `none`, nur die Aufforderung davor `offen`; Beispiele ergänzt. |
| 2 | Eigene Maßnahme `.auflassung` mit der Wertung zur ungünstigen Lage; ohne sie `offen`. VwGH 2003/03/0184 im Kopf als Rechtssatz zum Gesetz 1983. |
| 3 | `fuetterungPflicht` verlangt Waldgefährdung (oder gefährdetes Sanierungsziel), Erforderlichkeit und Verhältnismäßigkeit. |
| 4 | `uebertragungZulaessig` gibt `Option Wertung`; Unterverpachtung schließt aus, sonstige Widersprüche lassen `offen`. |
| 5 | `vertreiben` verlangt Berechtigung und den Zweck der Schadensvermeidung. |
| 6 | Satz `versagung_beendet` ergänzt; Befundtitel zum Wildzaun geändert; `verordnung_sperrt_nur_abs2` heißt jetzt `verordnung_sperrt_abs2`, der Befund behauptet kein „nur“ mehr. |
| 7 | `kosten` kennt die einvernehmliche Regelung; `mitteilungErfuellt` hat „unverzüglich“ als Wertung; Identität und Konstante ausgewiesen; § 67 aus dem Titel; Docstring zur Ernte und beide Antworten berichtigt. |
| 8 | Entfaltende Sätze im Docstring ausgewiesen und in den Modultabellen-Zeilen der Köpfe durch andere ersetzt (Vorkehrungen, Pachtbindung). |

Zusätzlich sind alle Sätze der modellierten Paragraphen zugeordnet (`tools/stellen.py --streng`: 0 Fehler).
