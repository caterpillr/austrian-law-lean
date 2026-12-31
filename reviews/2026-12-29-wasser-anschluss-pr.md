# Review (PR): Wasseranschluss NÖ (20000582), OÖ (20000819), Vorarlberg (20000623)

Geprüft gegen die RIS-Texte im Zwischenspeicher (29. 12. 2026). Kein Lean-Build, keine RIS- oder Webabfrage.
Klasse 1: falsches Rechtsergebnis. 2: irreführend oder fehlende Bedingung. 3: klein. 4: Wortlaut.
Schritt 1: Die eigenen Antworten und Grenztage entstanden aus Normtext und Fragen. Beim Auslesen der Fragendatei
standen die Antworten aber schon mit in der Ausgabe, der Schritt war also nicht ganz unabhängig.

## Funde

1. **Klasse 1**, `site/befunde.md`, Eintrag „Grenze 50 m, zwei Gesetze, gleiche Richtung“: „In Niederösterreich wie in
   Oberösterreich liegt ein Haus jenseits von 50 m grundsätzlich außerhalb des Anschlusszwangs“. § 2 Abs 1 Z 3 NÖ WLAG
   misst ab der **Grenze der Liegenschaft**, nur Oberösterreich ab dem Gebäude (Messpunkt). Gegenbeispiel: Haus 60 m,
   Grundgrenze 30 m vom Hauptrohr, in NÖ besteht der Zwang. Das zweite Review führt den Fund als erledigt, der Text
   enthält die Unterscheidung nicht. Vorschlag: „In Niederösterreich zählt die Grundstücksgrenze, in Oberösterreich das
   Gebäude: erst mehr als 50 m befreien …“.
2. **Klasse 2**, `OoeWVG/Ausnahmen.lean`, `erloeschen`: Der Zweig `vollMonateSeitRechtskraft = 120 → none` steht vor der
   Prüfung des Befunds. `erloeschen 120 none` und `erloeschen 120 (some 70)` sind „offen“, obwohl die Ausnahme nach § 7
   Abs 2 schon mit fünf Jahren und sechs Monaten erloschen ist (`erloeschen 119 none = some true`). Offen ist bei 120
   nur, wenn der Befund rechtzeitig kam. Dazu ein Satz am Übergang.
3. **Klasse 2**, `VbgWVG/Anschluss.lean`, Feld `eigeneAnlageUnbedenklich`: § 4 Abs 2 lit c befreit nur die
   Weiterbenutzung einer **bestehenden** eigenen Anlage. Feld-Doc („einer eigenen Anlage“) lässt das weg. Wer erst einen
   Brunnen bauen will, setzt `some true` und erhält `keinZwang`. Doc (und Frage) um „bestehend“ ergänzen.
4. **Klasse 2**, `OoeWVG/Anschluss.lean`, `anschlusspflicht`, Feld `eisenbahn`: § 6 Abs 1 Z 1 befreit
   „Betriebswasserleitungen öffentlicher Eisenbahnen“, das Modell befreit das ganze Objekt (auch ein Wohnhaus der
   Bahn). Derselbe Punkt wurde für Vorarlberg behoben (`eisenbahn_nicht_fuer_wohnhaus`), hier nicht. Annahme nennen
   („das Objekt ist selbst die Betriebswasserleitung“) oder nach Bedarf trennen.
5. **Klasse 3**, `NOeWLAG/WCSpuelung.lean`, `uebergangGenehmigt`: (a) Meldung nach dem 7. 12. 2018 (Rest des Jahres)
   ist nach beiden Lesarten verspätet, Ergebnis `none`, weil nur das Jahr eingeht. (b) Verbandsgebiet nach § 13 Abs 2:
   Lesart A endet Ende 1967, 1968 bis 1971 ist also nach beiden Lesarten `some false`, Ergebnis `none`. Beides liegt auf
   der vorsichtigen Seite; im Kopf nennen. (c) „bestand beim Inkrafttreten“ meint je Lesart 1969 oder 2016, eine Eingabe.
6. **Klasse 3**, `OoeWVG/Ausnahmen.lean`, `erloeschen`, Lesarten: Die zehn Jahre werden ab Rechtskraft gezählt. § 7
   Abs 1 nennt keinen Beginn; als Lesart ausweisen.
7. **Klasse 3**, `site/fristen.md`, Zeile Oö. Ausnahme: „Der Antrag ist verspätet“ ohne den Vorbehalt, dass ohne
   Hinweis im Bescheid keine Frist abläuft (§ 5 Abs 5 letzter Satz).
8. **Klasse 3**, Übersichtsseiten: `site/meldepflichten.md` bzw. `fristen.md` fehlen Oö. § 6 Abs 4 (Wegfall der
   Ausnahmegründe unverzüglich melden, strafbar), § 7 Abs 2 (Befund nach fünf Jahren, sonst erlischt die Ausnahme),
   NÖ § 2 Abs 4 (Befund alle fünf Jahre) und § 4 Abs 1 (Anzeige eines neuen Brunnens).
9. **Klasse 3**, Sätze, die nur eine Definition entfalten, sind nicht ausgewiesen und stehen teils in der Modultabelle:
   `hoechststrafe_gruppen`, `ersatzstrafe_wochen`, `z8_entfaellt_bei_sachbeschaedigung`, `grenze_100m`,
   `kein_recht_neben_zwang`, `frage_vbg_strafe` (Konstante).
10. **Klasse 4**, `NOeWLAG/Anschlusszwang.lean`, Docstring `anschlusszwangAm`: „vor der geltenden Fassung … offen, weil
    frühere Fassungen nicht geprüft sind“. Die Funktion rechnet ab 1. 1. 2015, also auch mit der früheren, verglichenen
    Fassung. Gemeint ist „vor dem 1. Jänner 2015“.
11. **Klasse 4**, `NOeWLAG/WCSpuelung.lean`, Wortlaut § 13 Abs 4: Die Auslassung „[…]“ verschluckt die Bedingung „und
    entsprechend § 2a Abs. 1 Z 1 bis 3“. Ausschreiben.

## Ohne Fund

Die frühere dritte Korrekturrunde hält sonst: §§ 1, 2, 12 NÖ, frühere Fassungen (`LNO40004210`, `…211`, `…221`)
stimmen wie im Kopf beschrieben; `hoechstbetragAm` (Z 10 und 11 erst ab 7. 12. 2016) und die Grenzen 2016/2018/2019 bei
§ 13 Abs 4; `erloeschen` bei 59, 60, 65, 66, 67 Monaten.

## Abdeckung

- NÖ: § 1 Abs 1, § 2 Abs 1 (Z 1 bis 6, 50 m), § 2a Abs 1 und 3, § 12 Abs 1 bis 4, § 13 Abs 1 bis 4; § 4 Abs 1 und 2
  nur als Verweisziel. §§ 3, 5 bis 11 nicht gelesen.
- OÖ: § 3, § 5, § 6, § 7, § 13, § 14; Fristende 28. Tag mit § 33 AVG (aus Kenntnis, nicht nachgelesen).
- Vorarlberg: §§ 2, 3, 4 (beide Fassungen), 10, 11 (drei Fassungen), 13 bis 15. §§ 5 bis 9 nicht gelesen.
- Fragen: alle zehn. Rechtsprechungszitate, Trefferzahlen, `stand/` und Dokumentnummern nicht geprüft.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Befundzeile unterscheidet Grundstücksgrenze (NÖ) und Gebäude (OÖ). |
| 2 | `erloeschen`: bei 120 Monaten bleibt ein Erlöschen nach Abs 2 `some true`; Beispiel am Übergang. |
| 3 | Feld-Doc und Frage verlangen eine bestehende Anlage. |
| 4 | Feld `eisenbahn` und Lesart: das Objekt selbst ist die Betriebswasserleitung. |
| 5 | Die drei vorsichtigen `none`-Fälle stehen in den Lesarten. |
| 6 | Beginn der zehn Jahre ab Rechtskraft als Lesart ausgewiesen. |
| 7 | Zeile in `site/fristen.md` nennt den Vorbehalt (ohne Hinweis läuft keine Frist). |
| 8 | Nicht ergänzt: höchstens sechs Übersichtszeilen je Beitrag. |
| 9 | Entfaltungssätze als „Ausgewiesen“ gekennzeichnet; Modultabellen nennen andere Sätze (neu: `nur_z3_niedrigste_stufe`). |
| 10 | Docstring `anschlusszwangAm` nennt den 1. Jänner 2015. |
| 11 | Zitat § 13 Abs 4 ausgeschrieben. |
