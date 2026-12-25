# Review: BBG Unterstützungsfonds, Rehabilitation, Assistenzhunde, Behindertenrat (§§ 4, 6, 7, 22, 25 bis 28, 32, 33, 39a, 50, 54, 55)

## Was geprüft wurde

* `AustrianLawLean/BBG/Unterstuetzungsfonds.lean`, `BBG/Rehabilitation.lean`, `BBG/Assistenzhunde.lean`, `BBG/Behindertenrat.lean`
  und ihre Fragen in `Fragen/Behindertengremien.lean`.
* Zuerst wurden Gesetzestext, Fragetexte und Signaturen gelesen und eigene Antworten samt Grenzfällen notiert, danach der Code.
* Frühere Fassungen: § 22 (`NOR40248418`), § 28 (`NOR40248419`), § 33 (`NOR40248422`), § 39a (`NOR40198310`), § 50
  (`NOR40263951`). Dazu §§ 154a und 301 ASVG.
* Rechtsprechung: `BBG §22` (Justiz) wiederholt: ein Rechtssatz, RS0123205, zum Bundesbahngesetz 1992; die Angabe stimmt. `BBG §39a`
  (Vwgh, vom Modul nicht abgefragt): 0 Rechtssätze.
* Aus den als ohne Wirkung eingestuften Paragraphen nachgelesen: §§ 24, 29 bis 31, 51 (Funde 14; sonst ohne Fund).
* Nicht geprüft: Build und Gate (kein Lauf); die Funde sind am Code abgelesen.

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: überzogene oder falsche Aussage. Klasse 3: kleiner. Klasse 4: Wortlaut.

| Nr | Klasse | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Fragen/Behindertengremien.lean`, `frage_therapiehund`; `Assistenzhunde.foerdervoraussetzung` | Gefragt ist, ob man **deshalb** (Prüfung als Therapiebegleithund) die Unterstützung **für Assistenzhunde** bekommt. Die Antwort ist „Offen“. Nach § 39a Abs 3 und 8 steht fest: Der Therapiebegleithund ist kein Assistenzhund, die Prüfung nach Abs 8a erfüllt die Voraussetzung nicht. Offen ist nur eine andere Förderung, nach der nicht gefragt ist. | Antwort „Nein, deshalb nicht“; über andere Förderungen sagt § 39a nichts. Die Funktion entsprechend benennen (Voraussetzung des Abs 8) und dort `nein` geben. |
| 2 | 2 | `BBG/Assistenzhunde.lean`, `foerdervoraussetzung`, Abschnitt „Geltungsbeginn“ | Der Kopf sagt: für frühere Stichtage `none`. Für den Therapiebegleithund wird der Stichtag nicht gelesen: `foerdervoraussetzung ⟨2000,1,1⟩ .therapiebegleithund muster = some .offen`. | Stichtagsprüfung vor die Fallunterscheidung; Beispiel am 18. Juli 2024. |
| 3 | 2 | `Fragen/Behindertengremien.lean`, `frage_ermessen` | Die Frage nennt die **Krankenkasse**, die Antwort „Ja“ stützt sich auf § 7 Abs 2. Dieser verweist auf Ermessen „im Sinne des § 301 Abs. 1“ ASVG, und § 301 Abs 1 regelt die Pensionsversicherungsträger. Die Krankenversicherung hat eigenes Ermessen in § 154a Abs 1 ASVG; ob es erfasst ist, ist eine Auslegungsfrage, die nirgends genannt wird. | Frage auf den Pensionsversicherungsträger umstellen, oder die Lesart nennen und offen führen. |
| 4 | 2 | `BBG/Rehabilitation.lean`, „Nicht modelliert“, `p6/t1/satz2` | „(Verweis, hier `traegerFuer`)“: Eine Deklaration `traegerFuer` gibt es nicht. Der Linkcheck der Webseite wird den Namen melden. | Auf `giltAls` und `dringlich` verweisen. |
| 5 | 3 | `BBG/Assistenzhunde.lean`, `bezeichnungZulaessig` | § 54 Abs 25 enthält für § 39a Abs 8 keine Übergangsregel. Ein vor dem 19. Juli 2024 zulässig bezeichneter Hund, dessen Halterin keine eigene Ausbildung nachweist (in `NOR40198310` nicht ausdrücklich verlangt), bekommt heute `some .nein`. Das ist eine Lesart (neue Voraussetzung wirkt auf Altbezeichnungen), die nicht genannt ist. | Lesart im Kopf nennen oder für Altbeurteilungen `offen`. |
| 6 | 3 | `BBG/Unterstuetzungsfonds.lean`, `projektmittel`, Kopf | Bis 18. Juli 2024 nannte § 33 nur die Mittel nach § 28 Abs 2 (`NOR40248422`), Abs 3 gab es nicht. `projektmittel .abs3 = .ja` hat keinen Stichtag; „Geltungsbeginn“ nennt nur §§ 22 und 28 als geändert, § 33 und `mittelAbs3Cent` fehlen. | § 33 im Kopf ergänzen (seit 19. Juli 2024, Vergleichsfassung) oder Stichtag mit `none`. |
| 7 | 3 | `Unterstuetzungsfonds.zuwendungMoeglich` | „Zuwendung möglich“ prüft § 22 Abs 2 nicht („können nur sein“): Ein behinderter Mensch ohne österreichische Staatsbürgerschaft und ohne ständigen Aufenthalt erhält `zuwendungMoeglich = .ja` bei `empfaengerZulaessig = .nein`. Eine Verknüpfung oder ausgewiesene Annahme fehlt. | Empfänger einbeziehen oder Namen und Docstring auf „Tatbestand des Abs 1 Satz 3“ beschränken. |
| 8 | 3 | `Unterstuetzungsfonds.rueckzahlungsgrund`, Kopf | § 26 Abs 1 verpflichtet den Fonds, sich die Rückzahlung **auszubedingen**; sie folgt also aus der Vereinbarung. Das Modell liest die Gründe wie eine unmittelbar wirkende Rechtsfolge, ohne das zu sagen. | Als Annahme nennen (Bedingung vereinbart) oder als Eingabe führen. |
| 9 | 3 | `Rehabilitation.kostentraeger`, `einvernehmlich` | § 7 Abs 1 Satz 2 verlangt eine **gleichartige** Maßnahme oder Leistung. Die Gleichartigkeit ist weder Eingabe noch Annahme; dass alle Einträge der Liste dieselbe Maßnahme betreffen, ergibt sich nur aus „die Maßnahme“ im Feld `anspruch`. Zwei Ansprüche auf verschiedene Maßnahmen, so eingegeben, ergeben `einvernehmlich = true`. | Als Annahme in den Kopf und in den Docstring. |
| 10 | 3 | `Behindertenrat.rueckzahlungCent`, `zinssatzBp`, Kopf | Bis 18. Juli 2024 galt ein anderer § 50 Abs 2 (`NOR40263951`): Rückzahlung auch bei Nichteinhaltung der übernommenen Verpflichtungen (Bericht, Rechnungslegung, Einsicht). Beide Funktionen sind ohne Stichtag; der Kopf nennt nur den Beginn der neuen Absätze, nicht den Unterschied für Mittel aus der ersten Jahreshälfte 2024. | Im Kopf nennen: Die Funktionen geben nur die Fassung seit 19. Juli 2024 wieder. |
| 11 | 4 | `Behindertenrat.bestaetigung_sonntag` | Der 30. Juni 2029 ist ein Samstag, kein Sonntag (so auch der eigene Docstring). Der Name steht in Befunden und Modultabelle. | In `bestaetigung_samstag` umbenennen, Modultabelle neu erzeugen. |
| 12 | 4 | `Unterstuetzungsfonds.Notlage.ereignis` | „(ein anderes schließt nicht aus, daher keine Voraussetzung)“, das Feld ist aber Teil der Konjunktion. Gemeint ist: Der Behinderungsbezug ist keine Voraussetzung, das Ereignis schon. Wer das Feld bei einem Ereignis ohne Behinderungsbezug auf `nein` setzt, erhält ein falsches Nein. | „Die Notlage ist durch ein Ereignis eingetreten; der Zusammenhang mit der Behinderung ist nur ein Beispiel.“ |
| 13 | 4 | `antrag_beim_falschen_traeger`, `therapiehund_kein_assistenzhund` | Beide sind `rfl`, nicht als entfaltend gekennzeichnet und stehen als Schlüsselsätze in der Modultabelle. | Im Docstring ausweisen und in der Modultabelle einen anderen Satz nennen. |
| 14 | 4 | `BBG/Unterstuetzungsfonds.lean`, „Nicht modelliert“; `anhoerungNoetig` | § 24 Abs 1 hat neben den Richtlinien eigene Regeln (nur Geldleistungen, nach Maßgabe der Fondsmittel), die nicht genannt sind. Der Docstring von `anhoerungNoetig` nennt den Behindertenrat, die Funktion antwortet aber ab 2023, wo bis 18. Juli 2024 eine andere Vereinigung anzuhören war (im Kopf vermerkt, im Docstring nicht). | Beides in je einem Halbsatz ergänzen. |

## Geprüft ohne Fund

Anhörungsgrenze (genau 1 817 Euro nein, ein Cent mehr ja), Terminsverlust ab zwei Raten, Empfängerkreis Z 1 und Z 2, Träger und
Merkmale des § 33, § 4 Abs 2 Satz 3 und 4, § 6 Satz 1, Gleichstellung des § 7 Abs 2 als solche, Gremium nur beim Assistenzhund,
Betrag nach § 50 Abs 1 (2024 und Vervielfachung ab 2025), Frist 30. Juni mit offenem Samstag, Rückerstattung bei Widmungswidrigkeit
und Einstellung, Zinsaufschlag von 3 Prozentpunkten, Geltungsbeginn nach § 54 Abs 25 und 26.

## Erledigung

| Nr | Was geschah |
|---|---|
| 1, 2 | `foerdervoraussetzung` prüft zuerst den Stichtag und sagt beim Therapiebegleithund `nein`; die Frage antwortet „Nein, deshalb nicht“. |
| 3 | Die Frage nennt den Pensionsversicherungsträger; anderes Ermessen ist als offen genannt. |
| 4 | Verweis auf `giltAls` und `dringlich`. |
| 5 | Lesart zur Ausbildung bei Altbeurteilungen unter „Annahmen“. |
| 6 | `projektmittel` hat einen Stichtag, `none` vor dem 19. 7. 2024; § 33 alt im Kopf. |
| 7, 12 | Umbenannt in `tatbestandAbs1`, Empfängerkreis als getrennt genannt; Docstring zu `ereignis` berichtigt. |
| 8, 9 | Als Annahmen in den Köpfen. |
| 10 | Frühere Fassung des § 50 Abs 2 unter „Geltungsbeginn“. |
| 11 | Umbenannt in `bestaetigung_samstag`. |
| 13, 14 | Entfaltende Sätze gekennzeichnet, andere in der Modultabelle; § 24 und Anhörungsstelle ergänzt. |
