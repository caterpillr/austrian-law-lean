# Review: offene Punkte ZivMediatG, LiegTeilG, KatFG (23. 12. 2026)

Gegenstand: der Unterschied an `ZivMediatG/Eintragung`, `LiegTeilG/Abschreibung` und `Aufforderung`, `KatFG/Einsatzkraefte` und `Verteilung`,
zwei Fälle und Fragendateien. Geprüft gegen den RIS-Text im Zwischenspeicher (ZivMediatG §§ 9, 13, 14, 20; LiegTeilG §§ 3 bis 7, 13, 14, 20;
KatFG §§ 3, 7). Keine Rechtsauskunft.

Rechtsprechung (nur Rechtssätze): ZivMediatG § 13 (VwGH, 3 Treffer), § 14 (0); LiegTeilG §§ 13 und 14 (Justiz, je 0); KatFG 1996 § 3 (VwGH,
2 Treffer). Zu den offen gelassenen oder verneinten Punkten (§ 13 Abs 3 Satz 2 ZivMediatG, leere Liste und Lastarten nach § 13 LiegTeilG,
Zustimmung nach § 14, lit b KatFG) fand sich keine Entscheidung. VwGH Ra 2020/03/0048 (L02) sagt, dass sich die darzustellenden Voraussetzungen
der Neueintragung von jenen der Aufrechterhaltung unterscheiden; er entscheidet Satz 2 nicht.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `ZivMediatG/Eintragung.lean`, `Eingetragen.aufrechterhaltung`: Feststehend schlägt offen ist verletzt. Ist die Qualifikation nach § 9
   verneint (`person.qualifikation.fachlich = .nein`) und ist auch die Gewährleistung verneint oder offen, ergibt die Funktion `offen`,
   während `streichungNachAbs1` `ja` ergibt (mit Lean nachgerechnet). Dann ist weder die Bedingung des § 13 Abs 3 Satz 2 erfüllt noch
   stehen die beiden Bestimmungen gegeneinander: § 14 Abs 1 ordnet die Streichung an („eine Voraussetzung nach § 9 weggefallen ist oder
   nicht bestanden hat“). Die Begründung im Docstring („gehen auseinander“) trägt nur den Fall `qualifikationGewaehrleistet = .ja`.
   Behebung: `nein`, wenn `fachlich = .nein` und die Gewährleistung `.nein` ist (bei `.offen` ebenso begründbar `offen`, weil die bejahte
   Gewährleistung dann den Lesartkonflikt auslösen könnte). `aufrechterhaltung_nein_gdw` und die Sätze dazu sind anzupassen, ein Beispiel
   für diesen Fall fehlt.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `KatFG/Verteilung.lean`, `nachVersicherbarkeitCent`: Für Kulturschäden mit einer Ursache außerhalb des Versicherbarkeitssatzes (etwa
   Hochwasser auf dem Feld) gibt es keinen Satz und kein Beispiel. Streicht man `inVersicherbarkeitsSatz u` aus der Bedingung, gehen
   `nachVersicherbarkeit_grenzen` und `nachVersicherbarkeit_beispiel` weiter durch. Vorschlag:
   `nachVersicherbarkeitCent .hochwasser true 1000000 600000 = 1000000`.
2. Dieselbe Funktion: `versicherbarCent > schadenCent` ist unmöglich und ergibt still 0. Ein nicht geklärter versicherbarer Teil lässt
   sich nicht ausdrücken (`Nat` statt `Option`), obwohl die Versicherbarkeit sonst eine Wertung ist.
3. `KatFG/Einsatzkraefte.lean`, `zuschussfaehigOhneEigeneDauer`: Die Gegenlesart ist schwächer als vertretbar. Sie zahlt auch, wenn der
   Dienstnehmer nie acht Stunden eingesetzt war, was Satz 1 der lit b in jeder Lesart ausschließt. Offen ist nur, ob nach einem
   Acht-Stunden-Einsatz auch kürzere weitere Tage zählen („pro … Dienstnehmer und Tag“). Der Docstring sollte das als Annahme nennen
   (der andere Tag mit acht Stunden liegt vor), sonst zeigt `lesart_eigene_dauer_unterscheidet` eine Lesart, die niemand haben kann.
4. § 7 Abs 2i ist nur teilweise eine Eingabe: `zuschussfaehigAm` steht neben `zuschussCent`, das weiter ohne Datum rechnet. Im Kopf
   offengelegt; der Punkt aus der Liste ist damit nur zur Hälfte beantwortet.
5. `LiegTeilG/Abschreibung.lean`, `Lastart.andereDienstbarkeit`: kommt in keinem Satz und Beispiel vor. Ändert man in
   `Last.giltAlsBelastung` die Bedingung der Z 1 von `art != .sonstige` auf `art == .grunddienstbarkeit`, bricht voraussichtlich nichts
   (nicht mutationsgetestet). Vorschlag: je ein Beispiel „andere Dienstbarkeit, räumlich begrenzt: keine Belastung“ und „andere
   Dienstbarkeit, mitübertragen: Belastung“.
6. `ZivMediatG`: `ja` verlangt weiter zwei Qualifikationsangaben (`qualifikationGewaehrleistet` und `person.qualifikation.fachlich`). Das
   ist jetzt als Lesart benannt, mit dem Beispiel `.ja`/`fachlich .nein` in `streichung_ausgaenge`. Satz 2 nennt nur die „weiter“
   gewährleistete Qualifikation; L02 (oben) stützt eher die engere Prüfung. Kein Änderungszwang.

## Klasse 4: kleinere Unschärfen

1. `LiegTeilG/Abschreibung.lean`, Befunde („Fünf Prozent genau“): Der Satz über die leere Liste ist ein Befund, der nur eine Definition
   entfaltet (`ohne_trennstueck_nein`), und steht unter der falschen Überschrift. Nach „Annahmen“ verschieben.
2. `ZivMediatG/Eintragung.lean`: Der Absatz „§ 13 Abs 3 Satz 2“ steht innerhalb von `## Befunde`, ist aber eine Lesart, und
   `aufrechterhaltung_nein_gdw` entfaltet nur die `if`-Kette. Nach `## Lesarten` verschieben, den Satz als ausgewiesen kennzeichnen.
3. `KatFG/Verteilung.lean`, `lesart_orkan_unterscheidet_gdw`: Der Name sagt `_gdw`, der Satz ist eine Konjunktion aus Äquivalenz und
   Einzelfall; für die Gegenlesart wird kein Ergebnis von `anerkennung` gezeigt. Lesart 2 hat weiterhin nur den entfaltenden Satz
   `basis_null_wenn_unter_abzug`, keinen Unterschied zu einer Gegenlesart.
4. `LiegTeilG`: Die Zustimmung ist in `einspruch14Statthaft` eine `Wertung`, in `Last.zugestimmt` (§ 13 Abs 5 Z 3) ein `Bool`.
5. `abs3Alle []` ist `nein`; `abs4` allein (verwendet in `einspruchBuchberechtigterUnbegruendet`) nimmt eine leere Liste weiter an. Für
   § 20 ohne praktische Bedeutung, nur zur Kenntnis.

## Liste der offenen Punkte (#1154)

| Punkt | Stand |
| --- | --- |
| ZivMediatG: Qualifikation doppelt, zeigender Satz, Satz 2 `offen` | `offen` umgesetzt, Beispiele vorhanden; doppelt bleibt als Lesart; neuer Fehler Klasse 2 |
| KatFG/Verteilung: Lesarten ohne zeigenden Satz | Lesarten 1 und 4 beantwortet, 3 hatte Sätze, 2 nicht |
| KatFG/Einsatzkraefte und Frage: Lesarten 1 und 2, § 7 Abs 2i | Lesart 1 beantwortet; Lesart 2 mit schwacher Gegenlesart; § 7 Abs 2i teilweise |
| `einspruch14Statthaft` Bool | beantwortet |
| `raeumlichBegrenztOhneBezug` auf passende Lasten | beantwortet (Testlücke Klasse 3.5) |
| `abs3Alle []` ergibt `ja` | beantwortet |
| `hagel_versicherbar_nein_anerkennbar`: „soweit“ | beantwortet durch eigene Funktion, nicht mit `anerkennung` verbunden (Klasse 3.1, 3.2) |

Fragen: Die geänderte Antwort beginnt mit „Ja“ und passt zum Satz; die zwei zusätzlichen Teile des Satzes belegen die Datumsgrenze.
Fälle: `Grundstuecksabtrennung` mit den Lastarten ist stimmig (Hypothek `sonstige`, Wegerecht Grunddienstbarkeit). `CORRECTIONS.md`
führt die Änderungen an ZivMediatG und LiegTeilG; nach Behebung von Klasse 2 ist die ZivMediatG-Zeile nachzuziehen.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2 (`aufrechterhaltung`) | `nein`, wenn Qualifikation nach § 9 und Gewährleistung beide verneint sind; `aufrechterhaltung_nein_gdw`, Beispiel, Kopf und Korrekturenliste angepasst. |
| `nachVersicherbarkeitCent` | Beispiel für Kulturen mit Ursache außerhalb des Versicherbarkeitssatzes ergänzt. Mehr versicherbar als Schaden gibt 0; unverändert. |
| `zuschussfaehigOhneEigeneDauer` | Vorausgesetzten Acht-Stunden-Tag (Satz 1) im Docstring genannt. |
| `Lastart.andereDienstbarkeit` | Satz `andere_dienstbarkeit_nur_z1`. |
| § 7 Abs 2i, übrige Punkte der Klassen 3 und 4 | Nicht geändert; offen bleibt: `zuschussCent` ohne Datum. Deshalb verweist der Beitrag auf #1154, ohne das Issue zu schließen. |
