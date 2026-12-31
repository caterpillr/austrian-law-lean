# Jahreswechsel Stmk, Oö, Tirol, Wien (Semantische Gegenprüfung, zweite Runde)

**Vorgehen:** Zuerst Kundmachungen, alte Fassung der §§ 24, 30b GVBG und § 43 Oö. Tourismusgesetz (`LOO40024543`) gelesen und die
Grenzfälle selbst beantwortet, dann Diff und Module verglichen. Nichts gebaut, keine neue RIS-Abfrage.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine gefunden.

## Klasse 2: direkte sachliche Widersprüche

Keine gefunden.

## Klasse 3: überzogene Behauptungen, übersehene Ausnahmen

**3.1 Oö. Tourismus: Anhebungsbeschluss nach § 43 Abs 5 schiebt die neuen Beträge auf.**
§ 43 Abs 4 letzter Satz: „Im Fall eines Beschlusses nach Abs. 5 kommt eine allfällige spätere Anhebung der Höchstbemessungsgrundlage
bzw. der Mindestbeiträge erst mit dem Ende der Laufzeit des Beschlusses zur Anwendung“. Außerdem kann der Beschluss die
Mindestbeiträge bis auf das Dreifache heben. `Fragen/Tourismusabgaben.lean`, `frage_ooe_mindestbeitrag_2027` antwortet ohne
diese Voraussetzung „Nein, … 75,50 Euro“: Besteht im Tourismusverband ein noch laufender Beschluss, der nur die Prozentsätze
anhebt, bleibt der Mindestbeitrag 2027 bei 69 Euro (und die Höchstbemessungsgrundlage bei 4,28 Mio). Auch `ooeBeitragJahr`, der
Kopf von `TourismusAbg/Tourismusbeitrag.lean` (Annahme 5, Befund ‚Ab dem Beitragsjahr 2027‘, `## Nicht modelliert`) und
`site/steuern.json` nennen nur die Anhebung der Sätze, nicht den Aufschub.
Vorschlag: In der Frage ‚in Ihrem Tourismusverband gilt kein Anhebungsbeschluss nach § 43 Abs 5‘ ergänzen; dieselbe Annahme im
Docstring von `ooeBeitragJahr` und unter `## Nicht modelliert` (mit dem Aufschub nach Abs 4 letzter Satz).

## Klasse 4: kleinere Unschärfen

**4.1** `StmkGVBG/Entgeltfortzahlung.lean`, `endeAbs9`: Der Grund der Verhinderung ist keine Eingabe. Die alte Fassung erfasste nur
Unfall und Krankheit; bei einer Verhinderung aus Gründen des Abs 6, die vor dem 31. 12. 2026 beginnt und danach ein Jahr erreicht,
vergleicht die Funktion trotzdem beide Fassungen (mit `gekuendigt = true` ein bestimmtes Ende). Vorschlag: Docstring ergänzen
‚Übergangsfälle nur für Unfall und Krankheit‘.

**4.2** `StmkGVBG/Freistellung.lean`, Docstring von `stmk_betreuung_alter_grenze`: ‚Ein 17-jähriges Kind trägt die Betreuung stets‘;
der Satz prüft 17 nur am 1. 1. 2027. Vorschlag: ‚am 1. Jänner 2027‘ statt ‚stets‘.

**4.3** `site/beitraege/altersgrenzen/StmkGVBG.md`: Inhalt stimmt mit § 30b Abs 2 neu überein. Der RIS-Link `LST40030908` zeigt aber
den Text bis 30. 12. 2026 (‚Z 1 und 2‘). Vorschlag: zusätzlich LGBl. Nr. 126/2026 verlinken.

**4.4** Das Prüfblatt sagt zu Art 3 Z 3 (§ 43 Abs 24, 25) ‚§ 41e rückwirkend vermerkt‘; in den Modulen steht dazu nichts.
Vorschlag: Zeile im Prüfblatt berichtigen (§ 41e ist hier nicht modelliert).

## Geprüft ohne Fund

* § 24 Abs 9 und § 30b Abs 2: Zitate gegen LGBl. Nr. 126/2026; Randtage 30./31. 12. 2026 (Jahresablauf und Beginn), Fristen der
  vier Fragen, Zusammenrechnung; vor der Änderung bleibt die alte Antwort.
* Oö: Mindestbeiträge und 4.680.000 Euro gegen LGBl. Nr. 100/2026; 2026 rechnet unverändert; Ortstaxe LGBl. Nr. 119/2026.
* Tirol: § 14 Abs 5, Art 10; Bericht über 2025 weiter 30. 6. 2026.
* ‚Ohne Wirkung‘ nachgelesen: Tirol Art 6 (Nationalpark, §§ 3 Abs 3, 7 bis 9 unberührt), Tirol Art 1 (TROG §§ 104 bis 114),
  Wien LGBl. Nr. 41/2026 und 59/2026.

## Erledigung

* 3.1 behoben: die Frage und der Docstring von `ooeBeitragJahr` setzen voraus, dass kein Beschluss nach § 43 Abs 5 läuft.
* 4.1 und 4.2 behoben (Docstrings). 4.3 offen: der Link zeigt die bisherige konsolidierte Fassung, eine neue gibt es noch nicht. 4.4 betrifft nur eine Arbeitsnotiz.
