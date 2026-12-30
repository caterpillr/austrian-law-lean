# Zweitreview: Vbg Landes-Volksabstimmungsgesetz (20000076), Gemeindeebene und Volksbefragung, 30. 12. 2026

**Geprüft:** `VbgVolksabstG/Gemeinde.lean`, `VbgVolksabstG/Befragung.lean`, die Änderungen in `VbgVolksabstG/Abstimmung.lean` und
`Fragen/VolksrechteVbg.lean`, dazu die Erledigungen aus `reviews/2026-12-30-vbg-volksrechte-gemeinde.md`. Zuerst Wortlaut, Fragen und
Signaturen, dann das Modell. Keine RIS-Abfragen; frühere Fassungen nicht im Wortlaut verglichen. Befunde: Klasse 1: 0, Klasse 2: 1,
Klasse 3: 3, Klasse 4: 3.

## Klasse 2

**1. Die Nachreichung ist nur halb erledigt** (`Gemeinde.lean:213-219`, `Befragung.lean:105-110` und `156-160`; § 62 Abs 2, § 75 Abs 2,
§ 85 Abs 2). Die Frist `vorlageRechtzeitig` (zehn Wochen) wird auch dann verlangt, wenn es um die Nachreichung geht. Nach dem Wortlaut
läuft diese „innerhalb eines Monats nach der Verständigung“ und kann nach Ablauf der zehn Wochen enden. Beginn 8. 3. 2027:

* `durchfuehrungFestzustellen 2000 374 ⟨2027,3,8⟩ ⟨2027,6,1⟩ true` ergibt `nein`, obwohl die Nachreichung läuft; der Docstring sagt `offen`.
* `durchfuehrungFestzustellen 2000 375 ⟨2027,3,8⟩ ⟨2027,6,1⟩ false` ergibt `nein`, auch wenn die 375 Erklärungen erst durch eine
  rechtzeitige Nachreichung am 1. 6. erreicht wurden. Eine Eingabe dafür gibt es nicht.
* Ebenso `befragungDurchzufuehren 4999 ⟨2027,3,1⟩ ⟨2027,6,1⟩ true` und `befragungGemeindeDurchzufuehren 2000 374 ⟨2027,3,8⟩ ⟨2027,6,1⟩ true`.

Vorschlag: Die Eingaben trennen (Vorlagetag der ersten Vorlage, an ihm die Zehn-Wochen-Frist prüfen; Verständigungs- und
Nachreichungstag mit `nachreichungRechtzeitig`). Mindestens: bei `nachreichungMoeglich` immer `offen` und im Docstring sagen, dass
`vorlage` die erste Vorlage ist und eine erfolgte Nachreichung nicht abgebildet wird. Beispiel mit Datum nach der Frist ergänzen.

## Klasse 3

**2. § 86 Abs 1 lit b, Halbsatz** (`Befragung.lean:180-182`): Für den Beschluss der Gemeindevertretung gilt § 84 Abs 1 erster bis
dritter Satz sinngemäß (Inhalt, eine Angelegenheit des eigenen Wirkungsbereichs, Frageform nach § 70 Abs 2 und 3).
`befragungAnzuordnen ⟨false,true,false,0,0,false⟩` ergibt `true` ohne diese Voraussetzung, und „Nicht modelliert“ nennt sie nicht.
Vorschlag: als Annahme im Doc-Kommentar von `vertretungBeschlossen` und unter „Nicht modelliert“ nennen.

**3. Frist des § 79 Abs 3 Satz 2** (`Befragung.lean`, „Nicht modelliert“): Die Landesregierung hat den Gemeinden die Broschüren mindestens
drei Wochen vor dem Abstimmungstag zuzusenden. Das ist eine rechenbare Frist; genannt ist nur die Zweiwochenfrist des § 87 Abs 3.

**4. Verweis in § 25 Abs 2** (`Gemeinde.lean:105-106`): Der Text knüpft die Rückerstattung an die Entscheidung „gemäß § 28 Abs. 2“, dass
ein Volksbegehren vorliegt. Entschieden wird das nach § 28 Abs 6; Abs 2 regelt ungültige Eintragungen. Das Modell übernimmt den Verweis
ohne Hinweis. Vorschlag: nach Prüfung der Fassungsgeschichte als mutmaßlichen Verweisfehler festhalten (AGENTS 8a).

## Klasse 4

**5.** `Gemeinde.lean:283-291`: Bei außerordentlichen Verhältnissen ist auch ein Tag **vor** der Kenntnis `offen`:
`abstimmungstagGemeinde ⟨2027,1,3⟩ ⟨2026,12,27⟩ .nein .ja`. § 64 Abs 5 verlängert nur nach hinten.

**6.** `Befragung.lean:191-197`: `vbgBefr_nach_ablehnung` entfaltet nur Definitionen, ist im Docstring nicht als Entfaltung
ausgewiesen und steht im Befund als Beleg.

**7.** `Gemeinde.lean:311-317`: Der Zweig vor 2000 (`offen`) steht nur im Docstring von `broschuereRechtzeitig`, nicht bei
`absageAntragRechtzeitig`.

## Erledigungen des ersten Reviews

Funde 1 (mehr als zehn Anträge), 2 (Wochenfristen: 70. bzw. 56. Tag `offen`), 3 (freier Tag am Ende der sechs Monate), 5 (Einlangen in
acht Wochen, Wortlautfrage zu § 74), 6, 7, 8, 9, 11 sind umgesetzt. Fund 4 nur für den Fall innerhalb der zehn Wochen (oben, Nr. 1).
Fund 10: Modultabellen berichtigt, Ausweisung bei einem Satz fehlt (Nr. 6). Fund 12: Beispiel da, Zweig nur halb dokumentiert (Nr. 7).

## In Ordnung

Staffel des § 61 Abs 1 (1 500 → 300, 1 501 → 301, 2 000 → 375, 3 000 → 525, 10 000 → 1 225), Kautionen 360 und 720 Euro samt halben
Schwellen (§ 85 führt zu 360), Wochen-, Monats- und Rückwärtsfristen, 25 %, weniger als 20 Bürger, Pauschale samt VIII. Hauptstück und
Zehn-Prozent-Grenze, Fassungsgrenzen (vorsichtig gewählt), die Antworten in den Fragen.
Nochmals gelesen, als ohne Rechnung eingestuft: §§ 27 und 69 (zu Recht nicht gerechnet) und § 79 (enthält die Frist aus Nr. 3).

## Erledigung

| Nr | Was getan wurde |
|---|---|
| 1 | Solange die Nachreichung möglich ist und die Zahl fehlt, ist das Ergebnis `offen`, auch nach den zehn Wochen; der Doc-Kommentar sagt, dass `vorlage` die erste Vorlage ist und `vorgelegt` rechtzeitig Nachgereichtes mitzählt. Beispiele ergänzt. |
| 2 | Voraussetzung des § 84 Abs 1 als Annahme im Doc-Kommentar und unter „Nicht modelliert“. |
| 3 | § 79 Abs 3 Satz 2 unter „Nicht modelliert“. |
| 4 | Der Verweis auf § 28 Abs 2 ist im Doc-Kommentar als wörtlich übernommen bezeichnet; ob er ein Fehler ist, wurde an der Fassungsgeschichte nicht geprüft. |
| 5 | Ein Tag vor der Kenntnis ist auch bei außerordentlichen Verhältnissen `nein`. |
| 6 | Satz als ausgewiesene Entfaltung bezeichnet, Befund angepasst. |
| 7 | Zweig vor 2000 auch bei `absageAntragRechtzeitig` genannt. |

Dazu: `@key` und `@nicht-modelliert` in beiden neuen Modulen ergänzt.

Nachtrag aus der Schlussdurchsicht: § 76 Abs 4 kann auch so gelesen werden, dass die Zulässigkeitserklärungen in die sechs Monate fallen
müssen. `zehnGemeinden` nimmt das jetzt als Eingabe und gibt sonst `offen` statt `ja`.
