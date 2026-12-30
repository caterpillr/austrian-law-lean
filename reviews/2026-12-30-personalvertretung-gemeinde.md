# Review: Gemeinde-Personalvertretungsgesetz 1994 (Steiermark), Wahl und Fragen

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-personalvertretung-gemeinde-stmk-tirol-pr.md`.

Geprüft: `StmkGPVG/Wahl.lean` (W), `Fragen/PersonalvertretungGemeinde.lean` (F), PRUEFBLATT.md, ABGLEICH.md gegen den lokalen Gesetzestext. Kein Lean-Lauf; die Gegenbeispiele sind am Code nachgerechnet.

## Funde

- W `passivesWahlrecht` · Klasse 1 · § 23 Abs 3: „Wählbar sind die wahlberechtigten Bediensteten“. Die Wahlberechtigung wird nicht verlangt; `ausgeschlossen` fasst laut Doc-Kommentar nur Abs 4. Wer nach Abs 2 Z 1 ausgeschlossen ist, aber unter Abs 4 nicht fällt (`.nein`), erhält `.ja`.
- W `ausschreibungSpaetestens`, Kopf „Geltungsbeginn“ und „Nicht modelliert“; PRUEFBLATT Tabelle 2 · Klasse 1 · § 26 Abs 3: „in diesem Fall ist die Wahl längstens sieben Wochen nach Wegfall der im ersten Satz genannten Maßnahmen auszuschreiben“. Der Kopf sagt, für solche Wahlen sei ‚jede Frist `offen`‘. Tatsächlich ist nur ein Wahltag vor dem 8. 4. 2020 `offen`: Wahltag 20. 9. 2020, Ausschreibung 1. 9. 2020 ergibt `.nein`. Abs 3 ist auch nicht auf 2020 beschränkt („Maßnahmen nach dem Epidemiegesetz 1950“); eine Eingabe dafür fehlt.
- W `aktivesWahlrecht` (Doc) · Klasse 2 · § 23 Abs 2 Z 1: „wobei der Nichtbesitz der österreichischen Staatsbürgerschaft, ein außerhalb der Gemeinde gelegener Wohnsitz und das Alter unerheblich sind“. Die Beschreibung der Eingabe lässt das weg; wer sie nach dem Doc setzt, schließt z. B. ausländische Bedienstete zu Unrecht aus.
- W Kopf „Geltungsbeginn“, `fassungSeit1994` · Klasse 2 · Behauptet wird, § 9, § 23 und § 31 gäben vor dem 18. 6. 1994 `none` bzw. `offen`. Keine Funktion dazu prüft ein Datum, `fassungSeit1994` wird nirgends verwendet; `dienstzeitEinMonat ⟨1990,1,1⟩ ⟨1991,1,1⟩` ist `.ja`.
- W `mandate`, `istWahlzahl`, Kopf ‚Lesart Wahlzahl‘ · Klasse 2 · § 31 Abs 1 Z 3: „Die Wahlzahl ist auf zwei Dezimalen zu berechnen.“ Die Funktionen rechnen exakt und antworten fest, statt die offene Rundung zu zeigen. Stimmen 200 und 50, drei Sitze: exakt 200/3, `mandate` = 3 für die erste Gruppe; kaufmännisch gerundet 66,67 ergibt 2 (ein Sitz bliebe unbesetzt). Der Kopf nennt nur ‚ob … ändert, ist offen‘, obwohl sie je nach Rundung ändern kann.
- W Kopf, `ausschreibungSpaetestens`, `wahlvorschlagSpaetestens`; PRUEFBLATT (frühere Fassungen), ABGLEICH · Klasse 2 · § 54: „treten § 26 Abs. 3 und 4 und § 53a Abs. 2“ (8. 4. 2020) und „§ 28 Abs. 2 bis 4“ (11. 8. 2016). Die Novellen haben die gerechneten Sätze (§ 26 Abs 1 und 2, § 28 Abs 1) nach § 54 nicht geändert. Die Darstellung, diese gälten erst seit 2020 bzw. 2016, ist so nicht belegt; das `offen` davor ist vorsichtig, die Begründung aber zu berichtigen.
- W Befunde, erster Punkt; Doc `anzahlPersonalvertreter` · Klasse 2 · § 9 Abs 1: „Mindestens drei Personalvertreter bilden einen Dienststellenausschuß.“ und „so übt dieser die Funktion des Dienststellenpersonalvertreters aus“. ‚Ein Dienststellenausschuss mit 5 bis 15 Bediensteten hat nur einen Personalvertreter‘ ist falsch: Dort gibt es keinen Ausschuss.
- W `passiv_ausschluss_fest` (Doc) · Klasse 2 · § 23 Abs 4: „Wählbar sind nicht:“. ‚Ein Ausschluss ist eine notwendige Bedingung der Verneinung‘ ist falsch: Er ist hinreichend; auch Alter oder Dienstzeit verneinen ohne Ausschluss.
- W Kopf ‚Rechtsprechung‘ gegen PRUEFBLATT Tabelle 3 · Klasse 2 · Der Kopf sagt, die Treffer beträfen ‚Mitwirkung und Wahlanfechtung‘; das Prüfblatt nennt § 38, § 40 Abs 1 und 4 und eine Dienstbeschreibungsregel. § 40 betrifft die „Geheimhaltungs- und Verschwiegenheitspflicht“. Eines von beiden ist falsch (Entscheidungen hier nicht gelesen).
- F `frage_stmk_sechs_personalvertreter` · Klasse 2 · § 9 Abs 1: „Zur Vertretung der Bediensteten, die eine Dienststellenversammlung bilden“. Gezählt wird je Dienststellenversammlung, nicht je Gemeinde. Bei einer Gemeinde mit 120 Bediensteten in mehreren Dienststellen ist das ‚Ja‘ falsch.
- F `frage_stmk_ausschreibung_zu_spaet` (Doc) · Klasse 2 · § 26 Abs 1: „spätestens sieben Wochen vor dem Wahltag“. ‚Also bis Sonntag, 18. April‘ stellt den Sonntag als rechtzeitig dar; das Modell gibt dort `.offen` (`ausschreibung_sonntag`). Die Lesart fehlt in der Antwort.
- F `frage_stmk_wahlrecht_stichtag` (Doc) · Klasse 3 · § 23 Abs 2: „Vom Wahlrecht sind Bedienstete ausgeschlossen“. Die Antwort beginnt mit unbedingtem ‚Ja‘; geprüft ist nur die Dienstzeit. Besser: ‚Die Dienstzeit reicht‘.
- W `neunzehn_grenze` (Doc) · Klasse 3 · § 23 Abs 3: „und seit mindestens sechs Monaten Bedienstete der Gemeinde sind“. ‚Ist man wählbar‘ sagt mehr als der Satz, der nur das Alter prüft.
- W Kopf ‚Lesart Unterschriften‘, Doc `unterschriftenReichen` · Klasse 3 · § 28 Abs 1: „von doppelt so vielen wahlberechtigten Bediensteten unterfertigt“. Eine Eingabe zur Wahlberechtigung gibt es nicht, nur die Zahl; der Doc sollte sagen, dass nur Unterschriften Wahlberechtigter zu zählen sind. Schriftform und zuständiger Wahlausschuss fehlen unter ‚Nicht modelliert‘.
- PRUEFBLATT, Kopf · Klasse 3 · Verweist wegen Tirol auf eine PR.md, die neben den Prüfblättern nicht liegt. (Kein Gesetzeswortlaut betroffen.)

## Geprüft ohne Befund

- § 9 Staffel: 120 → 6, 1200 → 16, 1201 → 17, Grenzen 4/5, 15/16, 50/51, 100/101, 200/201.
- § 23 Zeiträume: Beginn 1. 3. 2027 zum Stichtag 18. 4. 2027 `.ja`; Beginn 31. 1. 2027: 27. 2. `.nein`, 28. 2. `.offen`, 1. 3. `.ja`; Geburtstag als Vollendung (als Lesart genannt).
- § 26: Stichtag zum 6. 6. 2027 ist der 18. 4. 2027; Fr und Sa `.ja`, So `.offen`, Mo `.nein`; die Sonntagslesart ist im Kopf und in den Befunden gekennzeichnet.
- § 28 Abs 1: 21 Tage, doppelte Zahl der Unterschriften, Wahlwerber zählen mit.
- § 31: n-größte Teilzahl mit Vielfachheit; 600/300/100 bei drei Sitzen: Wahlzahl 300, Mandate 2/1/0; 400/200/200: vier Mandate, Los als nicht modelliert genannt; `mandate_mono`.
- Die Zitate in „…“ im Kopf von W stehen so im Text; die Paragraphenangaben der Funktionen stimmen.

## Zahl der Funde

Klasse 1: 2 · Klasse 2: 9 · Klasse 3: 4

## Erledigung

| Fund | Erledigung |
| --- | --- |
| passivesWahlrecht (Klasse 1) | Wahlberechtigung als Parameter ergänzt (`wahlberechtigt`), Test für ausgeschlossene Wahlberechtigung hinzugefügt |
| ausschreibungSpaetestens, COVID § 26 Abs 3 (Klasse 1) | Eingabe `massnahmen`: `ja` oder `offen` ergibt `offen`; Kopf nennt, dass Abs 3 selbst nicht gerechnet ist |
| aktivesWahlrecht, Doc Z 1 (Klasse 2) | Doc ergänzt: Staatsbürgerschaft, Wohnsitz und Alter sind keine Ausschlussgründe |
| fassungSeit1994 (Klasse 2) | Konstante entfernt; Kopf sagt, dass vor 1994 nichts geprüft ist |
| Rundung der Wahlzahl (Klasse 2) | Kopf nennt, dass gerundet eine andere Zuteilung ergeben kann; Funktionen rechnen exakt |
| § 54, Fassungsdaten (Klasse 2) | Kopf: ob sich die gerechneten Sätze geändert haben, ist nicht geprüft; deshalb offen |
| anzahlPersonalvertreter, Befund (Klasse 2) | Befund umformuliert: bei 5 bis 15 Bediensteten wählt die Dienststellenversammlung einen Personalvertreter, kein Ausschuss |
| passiv_ausschluss_fest, Doc (Klasse 2) | Doc umgeschrieben: ein Ausschluss ist hinreichend für `nein`, nicht notwendig |
| Rechtsprechung im Kopf (Klasse 2) | Kopf nennt § 38, § 40 und die Dienstbeschreibungsregel als Inhalt der fünf Treffer |
| Frage Dienststelle (Klasse 2) | Frage nennt die Dienststelle; Antwort sagt, dass die Zahl je Dienststellenversammlung gilt |
| Frage Ausschreibung Sonntag (Klasse 2) | Antwort nennt den Sonntag als offen, nicht als rechtzeitig |
| Frage Wahlrecht (Klasse 3) | Antwort: „Ja, die Dienstzeit reicht“, Ausschluss nach § 23 Abs 2 nicht geprüft |
| neunzehn_grenze, Doc (Klasse 3) | Doc: nur das Alter, nicht Wählbarkeit |
| Unterschriften, Doc (Klasse 3) | Doc: nur Unterschriften Wahlberechtigter zählen; Schriftform und Wahlausschuss nicht modelliert |
| Verweis auf PR.md im Prüfblatt (Klasse 3) | Kein Fehler im Lean-Code; Prüfblatt wird im Paket nicht mehr auf PR.md verwiesen (Tirol nicht enthalten) |

Der Fund zu § 23 Abs 3 (Wahlberechtigung) wird mit dem Parameter umgesetzt. Die Rundung und das Los bleiben offen und stehen im PR-Text.
