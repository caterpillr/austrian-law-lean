# Zweites Review 1. 1. 2027: Salzburger Bauproduktegesetz (§ 8 Abs 4, § 18 Abs 2, § 20)

Ablauf: erst Gesetzestext und Signaturen, eigene Antworten, dann Modell. Kein Build, keine RIS-Abfrage.
Eigene Antworten vorab: Ende an Sa, So, Feiertag, Karfreitag, 24. 12. ist bis zum nächsten Werktag `offen`, danach `nein`;
alte Taten nach § 20 Abs 7 altes Recht, außer das neue ist günstiger; ein Mindestbetrag ist nie günstiger.
Kürzel: S = `AustrianLawLean/SlbgBauprodG/Strafen.lean`, Z = `.../Zulassung.lean`, F = `AustrianLawLean/Fragen/SlbgBauprodG.lean`.

## Klasse 1

1. Z `verlaengerungAntragRechtzeitig`: `else if 5 ≤ wochentag ablauf then .offen` begrenzt den Antragstag nicht. Fällt der
   Ablauf auf Sa/So, ist jeder noch so späte Antrag `offen` (Ablauf Sa 31. 12. 2033, Antrag 1. 6. 2040). Richtig ist `nein`
   nach dem nächsten Werktag. Fix: siehe 2.
2. Z `verlaengerungAntragRechtzeitig` (und `verlaengerungZulaessig`): Ablauf an einem Feiertag oder am 24. 12. unter der Woche
   gibt `nein`, obwohl § 33 Abs 2 AVG das Ende verschöbe: Ablauf Mi 24. 12. 2031 / Antrag 29. 12.; Do 1. 1. 2032 / 2. 1.;
   Karfreitag 26. 3. 2032 / 29. 3. Kopf „Nicht modelliert“ („wie ein Werktag behandelt“) rechtfertigt kein `nein`.
   Fix für 1 und 2: `Fristende.rechtzeitigMitOderOhneVerschiebung ablauf antrag` (`Grundlagen/Fristende.lean`: `ja` bis zum
   Ablauf, `nein` nach dem verschobenen Ende, dazwischen `offen`). Dazu Doc, Kopf („Annahmen“, „Befunde“: „außer der Ablauf
   fällt auf ein Wochenende“, „Nicht modelliert“) und Grenzsätze für Feiertag und späten Antrag nachziehen. Text des Beitrags ebenso.

## Klasse 2

3. S `rahmenFuer`, Zweig `.ja`; `altes_recht_neu_guenstiger_beispiel`: liefert `⟨some 2500, 50000⟩`. Laut eigenem Doc-Kommentar
   kann das neue Recht nur am Tatbestand günstiger sein. Dann ist die Tat nach neuem Recht nicht erfasst, und es gibt gerade
   keine Mindeststrafe von 2 500 € (ist sie erfasst, ist das neue Recht nicht günstiger). Auch ein künftiges milderes Recht zur
   Zeit des Bescheides wäre nicht die Fassung 2025. Fix: `.ja` gibt einen eigenen Ausgang („neues Recht anzuwenden, Rahmen
   hier nicht bestimmt“) oder `.offen`; Beispiel und F-Antwort anpassen.
4. Z `befristungZulaessig`: Stichtag 29. 2. gibt für jedes Ende `offen` (29. 2. 2028 bis 2050), ebenso jede Verlängerung mit
   `ablauf` = 28. 2. eines Schaltjahrs. Über fünf Jahre hinaus ist unter jeder Zählweise `nein`. Fix: nur die Tage um den
   Jahrestag (28. 2./1. 3.) `offen`, davor `ja`, danach `nein`. Ebenso `verlaengerungZulaessig`: Bei offener Rechtzeitigkeit
   und zu langem neuem Ende muss `nein` herauskommen (`befristungZulaessig … = .nein` schlägt offen).
5. Prüfblatt § 1, zwei „no effect“-Zeilen sind falsch (drei nachgelesen; § 9 bis § 12d trägt):
   „§ 8a bis § 8f: keine Zahl, keine Frist“: § 8d Abs 5 hat „bis zum Ablauf von zehn Jahren nach Herstellung des letzten
   Exemplars“ und „innerhalb von zehn Tagen nach Aufforderung“. „§ 12e bis § 12i: keine Frist“: die allgemeine Risikoanalyse
   ist bis 12. Jänner 2029 erstmals durchzuführen und alle sechs Jahre zu überprüfen. Auch § 15 „Probenentschädigung ohne
   Rechenregel“ stimmt nicht (Einstandspreis, sonst „der halbe Endverkaufspreis“). Fix: Zeilen auf `not modelled` mit diesen
   Fristen, im Text des Beitrags nennen (oder § 8d Abs 5 mitmodellieren); § 12c „angemessene Frist“ in die richtige Zeile.

## Klasse 3

6. F `frage_slbg_alt_ohne_mindest`: „Nein, wenn …; ob das neue Recht günstiger ist, ist offen“ verwirrt. Für Z 5 (in beiden
   Fassungen gleich) und den Rahmen allein ist das neue Recht nicht günstiger. Neu fassen.
7. F `frage_slbg_ohne_ce_2025`: Die Milderung nennt nur „Milderungsgründe deutlich“; § 20 VStG hat auch „ein Jugendlicher“ und
   „beträchtlich“. Ergänzen.
8. S „Befunde“: „für Taten vor dem 1. 8. 2025 bleibt es ohne Mindestbetrag“ gilt nur ab 1. 8. 2021 (davor `nichtModelliert`).
9. S „Nicht modelliert“: Absehen von Strafe bzw. Ermahnung (§ 45 VStG) nennen; `untergrenzeMitMilderung … .nein` ist sonst
   als absolute Untergrenze lesbar (§ 45 hier nicht am Text geprüft).
10. Z `verlaengerungAntragRechtzeitig`: antwortet auch für einen Ablauf vor 2015, während der Kopf dafür `offen` ankündigt.

## Ohne Befund

Grenztag 31. 7./1. 8. 2025 und Beginn 1. 8. 2021; Rahmen beider Fassungen; Zitate aus § 8 Abs 4, § 18 Abs 2, § 20 Abs 7,
§ 1 Abs 2 VStG und »sogar ungünstiger war« (ECLI wie im gespeicherten Treffer) wörtlich; 31. 12. 2031 / 1. 1. 2032.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1, 2 | `verlaengerungAntragRechtzeitig` nutzt `rechtzeitigMitOderOhneVerschiebung`; Beispiele für Samstag und 24. Dezember mit beiden Seiten; Kopf, Befunde, „Nicht modelliert“ nachgezogen. |
| 3 | Neuer Ausgang `neuesRechtMassgeblich` statt Rahmen mit Mindeststrafe; Beispiel und Frage angepasst. |
| 4 | Beim 29. Februar sind nur der 28. Februar und 1. März offen; `verlaengerungZulaessig` sagt `nein` bei zu langer Dauer auch bei offener Rechtzeitigkeit (`verlaengerung_zu_lang_nein`). |
| 5 | Prüfblatt: § 8d Abs 5, §§ 12e bis 12i und § 15 als nicht modelliert mit den Fristen. |
| 6 | Antwort neu gefasst. |
| 7 | Beide Milderungsfälle des § 20 VStG genannt. |
| 8 | Befund auf Taten ab 1. 8. 2021 eingeschränkt. |
| 9 | § 45 VStG unter „Nicht modelliert“. |
| 10 | Ablauf vor 2015 ergibt `offen`. |
