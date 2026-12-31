# Gegenprüfung WKJHG 2013 (§§ 38, 41, 44a, 49, 53) und K-KJHG (§§ 24, 27 bis 29, 36 Abs 10, 38, 66)

Ergebnis: Die Grenztage der Lebensjahre (10, 14, 18, 25, Abstand 16 Jahre), die drei Jahre nach § 36 Abs 10, die acht Wochen an einem Werktag, die Höchstbeträge beider Länder und die Geltungsbeginne der Grundfälle stimmen mit meiner eigenen Lösung überein. Funde: 2 x Klasse 1, 4 x Klasse 2. Geprüft gegen den Volltext beider Gesetze (Abruf 28. 12. 2026); eine Rechtsprechungsabfrage wiederholt (`judikatur "KJHG Wr 2013"`, LVwG: 12 Treffer, wie im Modul; darunter Entscheidungen zu § 12, nicht gelesen). Ohne Build.

## Klasse 1

1. WKJHG/Adoption.lean, `auskunft` (Zweig `.adoptivkind`), Lesart „Vor dem 14. Geburtstag“, Fragen/PflegeverhaeltnisseWienKaernten.lean, `frage_wien_herkunft`.
   § 12 fehlt. Abs 3: „Nach Erreichung der Volljährigkeit ist ihnen auf Verlangen Auskunft über alle dem Kinder- und Jugendhilfeträger und einer beauftragten privaten Kinder- und Jugendhilfeeinrichtung bekannten Tatsachen zu erteilen, soweit nicht überwiegende, berücksichtigungswürdige, persönliche Interessen der Eltern … sowie anderer Personen gefährdet werden.“ Abs 1 und 2: Kinder und Jugendliche haben mit Einsichts- und Urteilsfähigkeit (ab 14 vermutet, also auch früher möglich) ein eigenes Auskunftsrecht über Tatsachen ihres Privat- und Familienlebens. Besondere Gründe verlangt § 12 nicht.
   Gegenbeispiel A: Die Frage (adoptiert, 20 Jahre, ohne Gründe) fragt „Muss man Ihnen Auskunft geben?“. Die Antwort „Offen, ob es wichtige Gründe braucht“ ist falsch begründet: Nach § 12 Abs 3 braucht es keine; offen ist nur die Interessenabwägung. „Mit solchen Gründen wäre die Antwort ja“ übergeht diese Abwägung.
   Gegenbeispiel B: `auskunft .adoptivkind ⟨2013, 1, 5⟩ ⟨2027, 1, 4⟩ .ja = some .nein`; ein einsichtsfähiges 13-jähriges Kind kann sich auf § 12 Abs 1 und 2 stützen.
   Ob die Herkunftsdaten nach § 49 Abs 4 auch Tatsachen im Sinn des § 12 sind, ist eine Auslegungsfrage, der Text schließt sie aber nicht aus. PRUEFBLATT ordnet „10-17“ als „keine Wirkung“ ein.
   Fix: § 12 modellieren oder das Ergebnis des Kindes dort, wo § 49 Abs 4 es nicht trägt, `.offen` lassen (nie `.nein`); Frage, Antwort, Lesart, `kind_ab_14_nie_nein` und PRUEFBLATT nachziehen; „Auskunftsrechte nach § 12“ nicht bloß als „nicht modelliert“ führen.

2. KKJHG/Einrichtungen.lean, `anzeigeRechtzeitig`, Lesart „acht Wochen vor“, Beispiele zum Beginn 12. 7. 2027.
   Die Anzeigefrist ist zurückgerechnet („acht Wochen vor … anzuzeigen“). Das Modell verschiebt das Ende mit `rechtzeitigMitOderOhneVerschiebung` auf den **nächsten** Werktag und gibt dazwischen `offen`: `anzeigeRechtzeitig ⟨2027,7,12⟩ ⟨2027,5,18⟩ = some .offen`. Am 18. 5. sind es nur 55 Tage, also keine acht Wochen. Umgekehrt gilt der 17. 5. (Pfingstmontag) als sicher rechtzeitig.
   Das Projekt kennt für diese Richtung nur das rechnerische und das **vorangehende** Datum (`Fristfunktion.rueckwaerts` bzw. `rueckwaertsBehoerde` in Grundlagen/Fristende.lean; AGENTS „Fristen: Rahmen, Beginn, Richtung“).
   Fix: `Fristfunktion.rueckwaertsBehoerde`: 14. 5. `.ja`, 15. bis 17. 5. `.offen`, 18. 5. `.nein`. Lesart, Beispiele und PRUEFBLATT Abschnitt 2 und 4 berichtigen.

## Klasse 2

3. KKJHG/Pflege.lean, `antragsFristEnde`/`antragRechtzeitig`, `frist_ueber_weihnachten`, `frage_ktn_frist`: Rahmen der Verschiebung fest verdrahtet.
   Übernahme 16. 12. 2026, achter Tag 24. 12. (Donnerstag). § 33 Abs 2 AVG nennt den 24. Dezember, Art 5 EuFrÜb nicht. Grundlagen/Fristende.lean führt VwGH 95/18/0786 an, wonach § 33 Abs 2 AVG nur für verfahrensrechtliche, für materiellrechtliche Fristen aber Art 5 EuFrÜb gilt. Welcher Art die Frist des § 29 Abs 2 ist, ist nicht belegt. Ist sie materiellrechtlich, endet sie am 24. 12. und der 28. 12. ist zu spät; die Antwort sagt ohne Vorbehalt „Ja“. Die Annahme AVG steht im Modulkopf, nicht bei der Antwort (AGENTS: Rahmen ist Parameter).
   Fix: zwischen beiden Enden `offen` (Ergebnistyp `Option Wertung`), Frage auf „Offen“ umstellen oder einen Tag ohne 24.-Dezember-Fall wählen und die Annahme nennen.

4. KKJHG/Pflege.lean, `antragRechtzeitig`: „ehestmöglich“ fehlt.
   § 29 Abs 2: „ehestmöglich, spätestens acht Tage nach der Übernahme“. Die acht Tage sind nur die äußerste Grenze. `some true` („rechtzeitig“) und `frage_ktn_frist` („Ja“) geben das als hinreichend aus; wer ohne Grund bis zum letzten Tag wartet, erfüllt „ehestmöglich“ nicht. Der Kopf nennt das Wort nur im Wortlaut.
   Fix: Eingabe `ehestmoeglich : Wertung` mit Voreinstellung `.offen`, oder Funktion in `spaetestensEingehalten` umbenennen und Antwort einschränken („Die Höchstfrist ist gewahrt; verlangt ist ehestmöglich“).

5. WKJHG/Pflege.lean, `bewilligungErforderlich`: Betreuung für einen Teil des Tages außerhalb der Tagesbetreuung gibt sicher `.ja`.
   `tagesbetreuung` meint nur die berufsmäßige Betreuung außerhalb von Kindergarten und Schule (§ 45 Abs 1). Eine Nachbarin, die ein Kind regelmäßig jeden Nachmittag unentgeltlich betreut, oder ein Internat erhalten bei `voruebergehend := .nein` „Bewilligung erforderlich“. § 44a Abs 1 spricht von „Pflege und Erziehung“ durch andere; ob Teilzeitbetreuung darunter fällt, sagt das WKJHG nicht (anders K-KJHG § 28 Z 4).
   Fix: Eingabe „nur ein Teil des Tages“ und `.offen`, oder als offene Lesart im Kopf nennen und das Merkmal in `voruebergehend`/`pflegekind` nicht stillschweigend bejahen.

6. WKJHG/Strafen.lean, `## Spannungen` zu § 53 Abs 3 Z 1: Verweis auf die „gemäß § 46 Abs. 3 erlassene Verordnung“, die Ermächtigung steht in § 46 Abs 5. Der Befund stimmt mit dem Text überein, ist aber ein mutmaßlicher Verweisfehler im geltenden Text und gehört nach AGENTS 8a nach `site/fehler/` (mit Fassungsgeschichte und Issue), nicht unter „Wortlautfragen“.
   Fix: Eintrag anlegen, soweit das Verfahren es zulässt, sonst im Kopf als mutmaßlichen Verweisfehler benennen und als offen vormerken.

## Klasse 3

7. KKJHG/Pflege.lean, `zuEntziehen`: Die Wortstellung des § 27 Abs 7 („…, jedenfalls in den Fällen gemäß Abs. 4, dies das Wohl des Pflegekindes erfordert, oder …“) lässt auch die Lesart zu, dass das Kindeswohl zum ersten Grund hinzutreten muss. Die Disjunktion ist fest verdrahtet; der Kopf nennt sie, aber kein Satz zeigt den Unterschied, und der Docstring sagt nichts. Fix: Beispiel mit beiden Lesarten, Lesart im Docstring.
8. KKJHG/Pflege.lean, `Betreuung.nichtNurVoruebergehend` und `Ausnahme.voruebergehend` sind zwei unabhängige Eingaben für dieselbe Tatsache; `.ja`/`.ja` ist widersprüchlich und ergibt still „keine Bewilligung“. Fix: eine Eingabe oder Kommentar und Beispiel.
9. KKJHG/Pflege.lean, `vorlaeufigErlaubt`: `some .nein` bei fehlender Dringlichkeit, auch wenn nach § 28 oder als naher Angehöriger gar keine Bewilligung nötig ist; „darf ohne Bewilligung übernehmen“ ist dann falsch. Fix: Docstring auf „vorläufige Übernahme nach § 29 Abs 1, nur wo § 27 eine Bewilligung verlangt“.
10. KKJHG/Pflege.lean, `bewilligungErforderlich`: Die Krisenpflegeplätze des § 30 haben eine eigene Bewilligung (Landesregierung). Die Funktion kennt sie nicht und antwortet nach § 27. Fix: unter „Nicht modelliert“ ausdrücklich als Ausnahme von der Antwort nennen.

## Klasse 4

11. WKJHG/Adoption.lean beginnt am 1. 1. 2014, WKJHG/Strafen.lean am 16. 12. 2013; § 57 Abs 1 nennt für beide den 16. 12. 2013. Strafen stützt „seit dem Inkrafttreten dieselben Höchstbeträge“ auf einen Abruf ab 1. 1. 2014. Fix: Grund nennen oder angleichen.
12. KKJHG/Strafen.lean, Lesart „Verfall“: „bei Unverhältnismäßigkeit ganz oder teilweise nicht“ kann auf den Verfall bezogen werden; § 66 Abs 5 sieht das Absehen nur für die Verfallensersatzstrafe vor. Fix: „Von der Ersatzstrafe wird … abgesehen“.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: § 12 gelesen (LWI40018339). `auskunft49` (§ 49 Abs 4 allein) und `auskunft` (mit § 12) getrennt; ab 18 ohne Gründe „ja“, soweit keine Interessen gefährdet werden; nie mehr „nein“ aus § 49 allein. Frage, Lesart, Satz `volljaehrig_ohne_gruende` angepasst; LVwG Wien zu § 12 im Kopf. |
| 2 | Behoben: `anzeigeRechtzeitig` mit `Fristfunktion.rueckwaertsBehoerde` (14. 5. ja, 17. 5. offen, 18. 5. nein). |
| 3 | Behoben: `antragsFristEnde` über `endeAvgOderArt5`; die Frage ist „Offen“. |
| 4 | Behoben: Eingabe `ehestmoeglich`. |
| 5 | Behoben: Eingabe `teilDesTages` statt `tagesbetreuung`, Ergebnis dort offen. |
| 6 | Teilweise: bleibt als Wortlautfrage in `WKJHG/Strafen.lean`. Eine Fehlerseite braucht ein Issue, das hier nicht angelegt wird; offen gemeldet. |
| 7 | Behoben: Gegenlesart im Kopf benannt, Satz `entziehung_bei_wegweisung`. |
| 8 | Behoben: eine Eingabe für „vorübergehend“ (`nichtNurVoruebergehend`) für §§ 24 und 28. |
| 9 | Behoben im Doc-Kommentar von `vorlaeufigErlaubt`. |
| 10 | Behoben: Eingabe `krisenpflegeplatz`, Ergebnis dort offen. |
| 11 | Unverändert: die Fassung des § 49 führt das RIS ab 1. 1. 2014; so steht es im Kopf, davor `none`. |
| 12 | Behoben in der Lesart zu § 66 Abs 5. |
