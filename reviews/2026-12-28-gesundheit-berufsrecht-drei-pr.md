# Review (PR): Berufsrecht Sanitäter und Kardiotechniker (SanG, KTG), 28. 12. 2026

Geprüft gegen die gespeicherten RIS-Texte (Fassung 28. 12. 2026). Nicht gebaut, kein RIS-Abruf. Ergebnis: Fehler der Klassen 1 und 2.

## Blinde Nachrechnung (Antworten vor der Ansicht der Modelle notiert)

| Frage | Eigene Antwort | Modell | Vergleich |
|---|---|---|---|
| Toleranz: Erlangung 20. 12. 2026, Nachweis 31. 1. 2028 | Ja (liegt in der laufenden Zweijahresfrist) | ja | gleich, andere Begründung |
| Derselbe Fall, Nachweis 1. 2. 2028 | noch rechtzeitig (Nachfrist erst nach der Periode) | nein | **Abweichung, Fund 1** |
| Notfallsanitäter 1. 1. 2027 bis 31. 12. 2028 | Ja | ja | gleich |
| Notfallsanitäter bis 31. 1. 2029 | Nein, wenn aufgeteilt; bei „in einem“ offen | nein | Fund 6 |
| Strafe ohne Berechtigung, keine Vorstrafe, keine Gefahr | Nein (3 600 Euro) | nein | gleich |
| KTG, Freiheitsstrafe genau ein Jahr | Nein (Abs 2) | nein | gleich |
| KTG, 17 Monate Ausbildung vor 1999 | Nein für die Ausbildung; Tätigkeit ungeprüft | nein | Ergebnis gleich, Daten falsch, Fund 2 |

Grenztage: Stichtag 1. 1. 2027; 30. 4. 2028 ist Sonntag, 1. 5. Feiertag (Modell offen, richtig); Ausbildung vor dem 1. 7. 2002 `none`
(richtig), Berechtigung vor 2002 bzw. vor März 2021 liefert dagegen sichere Antworten (Fund 3); 18 Monate nach dem 1. 1. 1999 (Fund 2).

## Klasse 1: falsches Ergebnis

1. **`SanG/Berufsberechtigung.toleranzRechtzeitig`, `toleranz_grenze`.** § 15 Abs 2: „kann – ohne Wirkung für den Lauf der Frist … – auch in der Zeit
   bis zum Ablauf des zwölften auf den Stichtag folgenden Kalendermonats erbracht werden“. Am ersten Stichtag gelesen, endet die „Toleranz“ elf Monate
   vor Ablauf der Zweijahresfrist; „auch“ und „Toleranz“ hätten keinen Sinn. Das Modell sagt am 1. 2. 2028 sicher `nein`, obwohl die Berechtigung
   noch läuft. Die frühere Prüfung (Punkt 1) hat das nur als Lesart vermerkt; die Funktion entscheidet sie weiterhin (AGENTS.md: offene Lesart nicht
   im Code entscheiden). **Fix:** `ja` bis `toleranzEnde (stichtag e)` (beide Lesarten), danach `offen` bis zum (verschobenen) Monatsletzten
   `monatsIndex (stichtag e) + 36` (Stichtag der nächsten Periode plus zwölf), erst dann `nein`. Grenzsatz, Beispiele, Frage 1, Kopf, `site/befunde.md`
   und PR-Text nachziehen.
2. **`KardioG/Ausbildung.anerkennbarVorInkraft`, `anerkennbar_grenze`, Beispiele, `Fragen.frage_anerkennung_kardio`.** § 35 Abs 1: „Eine **vor dem
   Inkrafttreten** dieses Bundesgesetzes im Inland zurückgelegte Ausbildung … sofern diese zumindest 18 Monate beträgt“; Inkrafttreten 1. 1. 1999.
   Die Funktion prüft das nicht: 1. 1. 1998 bis 30. 6. 1999 und bis 1. 7. 1999 ergeben `true` („anzuerkennen“). Alle Beispiele enden nach dem
   Inkrafttreten; die Frage sagt „vor dem 1. Jänner 1999 abgeschlossen“, bewiesen wird ein Ende am 31. 5. 1999. **Fix:** `Option Bool`, `none`, wenn
   `ende` nicht vor dem 1. 1. 1999 liegt (ein Teil nach dem Stichtag ist nicht geregelt); Beispiele, Satz und Frage auf 1997/1998 verlegen
   (1. 1. 1997 bis 31. 5. 1998 nein, bis 30. 6. 1998 ja).
3. **`SanG/Berufsberechtigung.toleranzRechtzeitig`, § 64 Abs 9 SanG fehlt.** „In die Fristen zur Aufrechterhaltung der Berufs- und
   Tätigkeitsberechtigungen wird der Zeitraum von 22. März 2020 bis 21. März 2021 nicht eingerechnet.“ Stichtage und Nachfristen von damals
   Berechtigten verschieben sich. Beispiel: Erlangung 15. 6. 2019 ergibt im Modell Ende 31. 7. 2020, ein Nachweis im Jänner 2021 `nein`; nach
   § 64 Abs 9 läuft die Frist länger. Weder Kopf noch „Nicht modelliert“ noch Prüfblatt nennen das (dort nur „COVID-Hemmung … bis 30. 4. 2020, nicht
   geprüft“). **Fix:** für `erlangt` vor dem 22. 3. 2021 `offen` (deckt auch die Zeit vor dem Inkrafttreten, Fund 4) und § 64 Abs 9 zitieren.

## Klasse 2: zu sicher oder fehlende Prüfung

4. **`SanG/Berufsberechtigung`, kein Geltungsbeginn.** `toleranzRechtzeitig ⟨1995, …⟩` antwortet sicher, obwohl das Gesetz erst seit 1. 7. 2002 gilt
   (§ 64 Abs 1); die anderen SanG-Module haben dafür `…Ab`. Personen nach §§ 54, 55, 57, 58 haben andere Stichtage (§ 57 Abs 2 und § 58 Abs 3 fehlen
   in „Nicht modelliert“). **Fix:** wie Fund 3; §§ 57 und 58 nennen.
5. **`PRUEFBLATT.md`, Tabelle 1 endet bei SanG § 56.** §§ 57 bis 65 wurden nicht klassifiziert, darunter § 64 (ändert Ergebnisse, Fund 3) und
   §§ 57 bis 59 (eigene Stichtage und Berechtigungen). **Fix:** Zeilen ergänzen.

## Klasse 3: kleiner

6. **`SanG/Ausbildung.imRahmen`.** § 29: „entweder in einem oder aufgeteilt innerhalb von längstens … Monaten“. Dass die Grenze auch für die
   Ausbildung „in einem“ gilt, ist eine nicht genannte Lesart. Ferner: Beginn 29. 2. 2028 (Notfallsanitäter), Ende 28. 2. 2030 ist `false`, weil
   `plusMonate` klemmt und `vortag` noch einen Tag abzieht; ebenso 31. 8. 2026 bis 28. 2. 2027. Lesart nennen oder bei Klemmung nicht abziehen.
7. **`Fragen.frage_vertrauen_kardio`.** Die Antwort nennt Eignung und Eintragung als ungeprüft, nicht die allgemeine Vertrauenswürdigkeit nach
   § 9 Abs 1 Z 2, die aus anderen Gründen fehlen kann. Ergänzen.
8. **`KardioG/Berufsberechtigung.mehrAlsEinJahr`.** Ein „ausgesprochenes Strafausmaß“ hat keinen Beginn- und Endtag; Kopf und Docstring sagen das
   widersprüchlich. Eingabe in Monaten (`> 12`) wäre ohne Lesart.
9. **Sätze.** `toleranzEnde_monatsindex`, `stichtag_monatsindex`, `stichtag_erster_des_monats`, `teilzeit_ohne_zahl`, `verordnung_hoechstens_3600`
   entfalten nur Definitionen; im Docstring so kennzeichnen, nicht als Befund führen.
10. **`site/altersgrenzen.md`.** Mindestalter 17 für die Ausbildung zum Sanitäter (§ 27 Abs 1 Z 1) fehlt. Sonst nichts Alltagsrelevantes
    (§ 19a, § 33 KTG und §§ 50, 51 SanG sind Berufspflichten).

## Klasse 4: Text

11. **`Fragen/GesundheitsberufeSanKardio`.** Jede Antwort sagt „nach dem Modell“; Frage 1 verweist auf Dateikopf und Modulnamen und ist schwer
    verständlich („damit die Toleranzfrist gilt“); Frage 3 („Und wenn sie …“) steht nicht für sich. In Alltagssprache fassen.
12. **`site/befunde.md`.** „wegen Vorsatz über einem Jahr … nur aus, wenn“ ist schief und zu weit („Der Ausschlussgrund des § 9 Abs 2 KTG liegt nur
    vor, wenn …“); die Toleranzfrist steht als sicher da (Fund 1).

## Prüfblatt, „ohne Wirkung“ nachgelesen

§ 3 SanG (Ausnahmen Berg- und Wasserrettung, Feuerwehr begrenzen auch § 53; als Eingabe vertretbar), § 27 SanG (Altersgrenze, Fund 10),
§ 52 SanG (ohne Wirkung, bestätigt).

Ohne Beanstandung: Beträge und Alternativen des § 53, Abs 3 nur für Abs 1 und 2, Höchstdauern 30/24/6, § 9 Abs 2 „und“, § 20 Teilzeit.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `toleranzRechtzeitig` dreistufig mit `toleranzEndeNachPeriode`; Satz, Beispiele, Frage, Befunde, PR-Text angepasst |
| 2 | `anerkennbarVorInkraft` ist `Option Bool`, `none` bei Ende ab 1. 1. 1999; Beispiele 1997/1998 |
| 3 | § 64 Abs 9 im Kopf wiedergegeben; bei Erlangung bis 21. 3. 2021 nach dem frühen Ende `offen`. Ohne Dokumentnummer und Stand-Eintrag (RIS-Fenster zu) |
| 4 | Erlangung vor dem 1. 7. 2002 `offen`; §§ 55 bis 59 unter „Nicht modelliert“ |
| 5 | Prüfblatt um §§ 57 bis 65 ergänzt |
| 6 | `imRahmen` ist eine `Wertung` (zahlengleicher Tag `offen`); aufgeteilte Ausbildung als Lesart genannt, Fragen sagen „in Teilen“ |
| 7 | Antwort nennt Vertrauenswürdigkeit und Eignung aus anderen Gründen |
| 8 | Eingabe ist das Strafausmaß in Monaten und Tagen |
| 9 | Sätze als ausgewiesen gekennzeichnet, aus „Befunde“ entfernt |
| 10 | Nicht ergänzt: § 27 ist nicht modelliert, die Übersichtsseite verlangt einen Satz |
| 11 | Fragen in Alltagssprache neu gefasst |
| 12 | Zeile in `site/befunde.md` neu gefasst |

## Nachtrag: Schlussdurchsicht (KI-Agent, 28. 12. 2026)

* `toleranzRechtzeitig` gab für den Monat zwischen der strengen Zählung (der Monat des Stichtags zählt mit) und der gewählten ein
  sicheres `ja`, obwohl der Modulkopf die strenge Zählung als Gegenlesart nennt. Jetzt `ja` nur bis zum strengen Ende
  (`toleranzEndeStreng`), danach `offen`; Frage und Grenzfälle angepasst.
* Befundtext zu Sanitätern gekürzt und an die offene Nachfrist angepasst; der Befund zur Obergrenze von 40 000 Euro gestrichen, weil
  er nur den Gesetzestext wiederholt.
