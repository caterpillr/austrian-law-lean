# Review vor dem PR: Agrargemeinschaften Steiermark und Tirol (`StmkAgrG`, `TirBGV`, `Fragen/AgrargemeinschaftStmkTir`)

## Ergebnis
9 Befunde: keiner der Klasse 1, 3 der Klasse 2, 3 der Klasse 3, 3 der Klasse 4. Zwei Befunde des ersten Reviews sind nicht oder nur teilweise erledigt (2a, 3a).
Fristen, Drittelgrenze, Zwanzigfaches und Umfang nach § 1 ergaben beim Nachrechnen ohne Build keine Abweichung.

## Befunde

### Klasse 2
- **2a** `StmkAgrG/Teilung.lean`, Lesart „Keine Zahl der Eigentümer als `nein`“, Rechtsprechung und `@nicht-modelliert …/p2/abs2`.
  § 2 Abs 2: „nur solche, die von mindestens drei …“. VwGH 98/07/0074 lässt statt drei Eigentümern von Stammsitzliegenschaften auch drei walzende Anteilsberechtigte genügen; die Dreizahl bleibt.
  Der Kopf folgert daraus, keine Zahl führe zu `nein` („drei Eigentümer oder andere Bedingungen“). Beispiel: Zwei Nutzer insgesamt sind nach dem Wortlaut sicher nicht genug.
  Schon im ersten Review gemeldet, in „Erledigung“ nicht behandelt. Vorschlag: „mindestens drei (Eigentümer oder persönlich Anteilsberechtigte); nicht gebaut“.
- **2b** `TirBGV/Jahresrechnung.lean`, `vorlageGemaess`, Befunde, `frage_agr_tirol_veroeffentlichung`.
  § 9 Abs 1 Satz 2: „ausschließlich digital über diese Portalanwendung“. Der Eingang `digitalVorgelegt` lässt den Weg offen: Jahresrechnung mit den Portal-Sachkonten als PDF per E-Mail ergibt `vorlageGemaess true true = .ja`.
  Vorschlag: Eingang `ueberPortalVorgelegt`; Befund und Antwort um „über die Portalanwendung“ ergänzen.
- **2c** `StmkAgrG/Fristen.lean`, `umlageRechtzeitigAm`. Docstring und Abschnitt „Geltungsbeginn“: vor dem 1. Jänner 2014 `offen` (ältere Fassung nicht gelesen).
  Der Zweig `erklaert` steht davor: `umlageRechtzeitigAm ⟨2013,6,1⟩ ⟨2013,6,2⟩ true = .nein`. Vorschlag: Stichtag zuerst prüfen.

### Klasse 3
- **3a** `frage_agr_stmk_teilung_gefaehrdet`: „Ein rein privates Interesse reicht nicht (LVwG Steiermark 53.27-390/2025).“ Der Rechtssatz betrifft die Singularteilung.
  Das erste Review nannte genau diese Frage; eingeschränkt wurde nur der Modulkopf. Außerdem verschweigt die Antwort „ohne Hindernis offen“ den Satz aus VwGH 97/07/0075: „dann ist die Teilung zu bewilligen“.
- **3b** `TirBGV/Zahlungen.lean`, `formGemaess` (`@key p6/abs2`, `p7/abs1`): Zwei Merkmale des Textes sind weder Eingang noch als nicht gebaut ausgewiesen.
  § 7 Abs 1 Satz 2: Beim Stempel ist „Nichtzutreffendes … zu streichen“. § 6 Abs 2: Bestätigung „auf der zugrunde liegenden Verrechnungsunterlage“.
  Ein Stempel mit allen drei ungestrichenen Varianten und eine Bestätigung auf einem Beiblatt ergeben mit `klausel := true`, `bestaetigungVorAnordnung := true` die Antwort `.ja`.
- **3c** `StmkAgrG/Bewertung.lean`, Lesart „Verminderungen“ und „Nicht modelliert“: „ist eine Tatsache und hier Eingabe“. `gegenleistungswert` hat keinen solchen Eingang.
  Auch „der Jahresbetrag ist der nach dem Rechtstitel“ und der Name `rechtstitelJahresbetrag` passen nicht zur Lesart, dass er auch ohne Rechtstitel festgestellt wird.
  `@key p21/t1` beansprucht den ganzen Paragraphen samt den nicht gebauten Sätzen 2 und 3.

### Klasse 4
- **4a** Verdrehte oder unklare Beispieltexte: `Zahlungen.lean` „Eine Zahlungsanordnung mit zweiter Bestätigung allein reicht nicht“ (gemeint: ohne zweite Bestätigung);
  `Teilung.lean` „Gefährdung und Abträglichkeit nicht gegeben, aber offen“.
- **4b** `frage_agr_stmk_ausgleichung`: auf „Bis wann …?“ beginnt die Antwort mit „Ja, am 14. Mai 2027 …“ und nennt das rechnerische Fristende erst danach.
- **4c** `Zahlungen.lean`: `geltungsbeginn` wird nirgends verwendet. Befund „nur dann `nein`, wenn eine der drei Bedingungen `nein` ist“: beim Dauerauftrag zählt lit c nicht.

## Geprüft
- VwGH 97/07/0075, 98/07/0074, 2004/06/0119, 2009/07/0036, 2015/07/0076, 2009/07/0015 am RIS nachgelesen (sie liegen zum Teil nicht in der gespeicherten Fallsammlung); Ra 2026/07/0039, LVwG 53.27-390/2025 und Ra 2019/07/0072 in der Fallsammlung.
- Nachbarvorschriften: Die Treffer zur Steiermark (Schifffahrt, Beschleunigungsgebiete) passen nicht. Tirol: „Gebarungsprüfung, Kostenersatz“ (20000574) nicht gelesen und im Kopf nicht genannt.

## Nicht geprüft
Kein Build, keine Gates; Fassungsdaten und Dokumentnummern; TFLG 1996, StZLG 1982, Anlage 1.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 2a (Dreizahl) | Lesart, Rechtsprechung und Hinweis berichtigt. |
| 2b (Portalanwendung) | Dritte Eingabe `ueberPortal` in `vorlageGemaess` und `vorlageAm`. |
| 2c (Reihenfolge bei `erklaert`) | Datum wird zuerst geprüft; Beispiel ergänzt. |
| 3a (privates Interesse) | Antwort auf das Ausscheiden einzelner Mitglieder beschränkt, ohne Geschäftszahl. Die Bewilligung ohne Hindernis bleibt `offen` (Begründung im Modulkopf). |
| 3b (Streichung, Verrechnungsunterlage) | Unter Nicht modelliert genannt. |
| 3c (Verminderungen) | Eingabe umbenannt, Lesart berichtigt, `@key` auf Satz 1 beschränkt, Sätze 2 und 3 als nicht modelliert. |
| 4a bis 4c | Docstrings berichtigt, Fragen als Ja/Nein-Fragen, ungenutzte Definition entfernt, Befund ergänzt, Verordnung 20000574 genannt. |

## Nachtrag aus der Schlussprüfung

- Zu 3a: Stehen beide Teilungshindernisse als nicht gegeben fest, ist das Ergebnis jetzt `ja` statt `offen`. VwGH 97/07/0075
  (ECLI:AT:VWGH:2001:1997070075.X03) sagt das ausdrücklich: »Kommt aber keines der in dieser Vorschrift genannten Teilungshindernisse im Verfahren hervor, dann ist die Teilung zu bewilligen.«
  Satz `stmk_teilung_zulaessig_gdw` ersetzt `stmk_teilung_nie_ja`; Frage und Befund sind angepasst.
- `umlageRechtzeitigAm`: Ein Tag vor der Rechtskraft ergibt `offen` statt `ja`.
- Frage zur Gegenleistung: Bewertet wird das Recht auf die jährliche Abgabe, nicht ein Ertrag aus dem Anteilsrecht. Die Tiroler Fragen nennen
  jetzt das Gemeindegut, für das allein die Verordnung gilt.
- LVwG 53.27-390/2025 und VwGH 97/07/0075 passen zusammen: Das private Interesse ersetzt die Bedingungen des § 11 Abs 3 nicht (Frage und Lesart so gefasst).
- Modultabelle für die fünf Module ergänzt, ECLI der Rechtsprechung nachgetragen.
