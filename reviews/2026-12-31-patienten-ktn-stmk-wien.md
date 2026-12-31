# Review: Patienten- und Pflegeanwaltschaften Kärnten, Steiermark, Wien (31. 12. 2026)

Keine Rechtsauskunft. Kürzel: K = `KrntPPAG/Anwaltschaft.lean`, S = `StmkPPOG/Vertretung.lean`, W = `WrPPAG/Anwaltschaft.lean`, F = `Fragen/PatientenPflegeLaender.lean`.

## (a) Befunde (Klasse 1 falsches Ergebnis, 2 falsche Lesart/fehlende Ausnahme, 3 Wortlaut/Doku)

1. **Kl. 1, sicher.** F `frage_wr_verzicht`: Die Person „schickt die Verzichtserklärung am 10. Mai 2027 ein“, Antwort „Ab dem 11. Mai“. Text: „Ablauf des Tages des Einlangens“. Bei Postversand zählt der Eingang, nicht die Absendung. Frage auf „langt am 10. Mai ein“ ändern.
2. **Kl. 2, sicher.** K `pflegeBeschwerdeZustaendig` `.andere` = `offen`, Docstring „schweigt der Text“. § 6 Abs 1 Z 2: Beschwerden „in Angelegenheiten der Pflege, **insbesondere** …“. Er schweigt nicht: Die drei Stellen sind Beispiele; bei Pflegebedürftigkeit ohne Ausnahme müsste auch `.andere` (Pflegesache) `ja` sein. Ebenso engt `.mobilerDienst` „insbesondere solche nach § 8“ auf § 8 ein.
3. **Kl. 2, sicher.** K `pflegeanwaltAltersEnde`: Geburt 1. Jänner gibt für **jeden** Tag ab 1. 5. 2014 `offen`. Strittig ist nur das Jahr `geburt.jahr + 65`. Beispiel Geburt 1. 1. 1962: bis Ende 2026 nach beiden Lesarten `nein`, ab 2028 nach beiden `ja`; offen ist nur 2027.
4. **Kl. 2, sicher.** S `abberufungWichtigerGrund` (Docstring, Parameter): Z 1 ohne „oder ihr Fehlen nachträglich bekannt wird“, Z 2 ohne „oder ein mit ihrer/seiner Stellung unvereinbares Verhalten gezeigt hat“. Wer nur das eingibt, was die Parameter nennen, erhält `offen` statt `ja`.
5. **Kl. 2, Lesart, nicht als solche belegt.** S `sprechstundeRechtzeitig`, Befund „Der Termin wird nicht verschoben; Wochenende und Feiertag ändern nichts“. Der Text sagt dazu nichts. AGENTS 3.2 verlangt bei Rückwärtsfristen eine offene Lesart. Beispiel: Termin So 21. 3. 2027, 14 Tage davor So 7. 3.; Ankündigung Mo 8. 3. ergibt im Modell `nein`. Kein Satz belegt den Befund; gerechnet wird mit `Datum.plusTage`.
6. **Kl. 2, ziemlich sicher.** W Befund/Kopf: „die Schriftform (§ 4 Abs 2 **Satz 1**) ist Ordnungsvorschrift“. Es ist Satz 2 („Der Verzicht ist der Landesregierung schriftlich mitzuteilen …“). Dass ein nicht schriftlicher Verzicht wirkt, sagt der Text nicht; die Schriftform als Annahme oder offene Eingabe führen.
7. **Kl. 2, unsicher.** S `geltung` `.andere` = `nein` (als Lesart genannt), K `patientenZustaendig` `.andere` = `offen`. § 1 Abs 1 Stmk zählt vier Gruppen auf; „nein“ ist vertretbar, aber ein Umkehrschluss und uneinheitlich mit Kärnten.
8. **Kl. 2, ziemlich sicher (möglicher Textfehler).** S `strafbarkeit`/Befund: § 4a nennt auch „Träger Mobiler Dienste“ mit „Informationspflicht nach § 2 Abs. 4“; § 2 Abs 4 verpflichtet aber nur Rechtsträger/Betreiber von Krankenanstalten und Pflegeeinrichtungen, öffentliche Stellen und beaufsichtigte Rechtsträger. Nicht vermerkt (AGENTS 8a prüfen). Außerdem steht das Verschulden (VStG) weder als Annahme noch unter „Nicht modelliert“, F sagt „Ja“.
9. **Kl. 2, sicher.** F `frage_ktn_pflege_krankenhaus`: „Kann sich die Pflegeanwaltschaft um sie kümmern? Nein.“ § 4 Abs 2 nimmt nur die Pflege **in** der Einrichtung aus, nicht die Person (etwa für Pflege daheim).
10. **Kl. 3, sicher.** K Befund „Steht **eine der drei** Ausnahmen fest …“ (`pflegeanwalt_ausnahme_schliesst_aus`): Der Satz beweist nur `inKrankenanstalt = ja`, nicht Behinderung und Jugendwohlfahrt (die Definition rechnet richtig).
11. **Kl. 3, sicher.** K Befund „ist am 31. Dezember 2026 noch im Amt“ und F `frage_ktn_pflegeanwalt_alter`: gilt nur „nicht wegen des Alters“ (Dauer, Abberufung, Verzicht, Tod) und nicht für Geburt am 1. Jänner. Ebenso W `verzichtImAmt` `ja` (Tod, Zeitablauf).
12. **Kl. 3, sicher.** W Docstrings, Kopf, „Nicht modelliert“ (und Prüfblatt) zitieren „§ 2 Abs 1 Z 1“ bzw. „§ 2 Abs 2 bis 6“: Art. 1 § 2 hat keine Absätze, nur Z 1 bis 6.
13. **Kl. 3, sicher.** W `altePatientenanwaltschaftGiltNoch`: Docstring „sonst `nein`“, der Code gibt bei `offen` richtig `offen`. Ohne Datum gilt `ja` auch für die Zeit vor dem Gesetz.
14. **Kl. 3, sicher.** S Docstring `beispiel_abberufung`: „Disziplinarschutz“ statt „Disziplinarstrafe“.
15. **Kl. 3.** W Kopf „Einlangen beim **Amt** der Landesregierung“: § 6 nennt die Landesregierung. K „Nicht modelliert“ nennt § 6 Abs 2 bis 7 nicht (Abs 5: Einsicht nur mit Zustimmung). W: kein Satz zum Sonntag 1. 10. 2028 (`offen`).

## (b) Eigene Antworten aus dem Text und Randtage

- F Kärnten Krankenhaus: zuständig, ja. Pflege dort: Pflegeanwaltschaft nein (nur für diese Pflege). 65 im Jahr 2027: nicht am Geburtstag, Altersende mit Ablauf 2027.
- F Steiermark: 1. 3. (Mo) für 15. 3. (Mo) 2027 rechtzeitig (genau 14 Tage), 14. 3. nicht. Strafe: ja, bis 5 000 Euro, bei Verschulden. Gesundheitlicher Grund: Abberufung zulässig.
- F Wien: Einlangen 10. 5. 2027, ab 11. 5. nicht mehr im Amt. Bericht bis 30. 9.; 2026 Mi, 2027 Do, 2028 Sa.
- Geburt 1. 1. 1962: Amtsende mit Ablauf 2026 oder 2027; 2. 1. 1962: Ablauf 2027, ab 1. 1. 2028 nicht mehr.
- 30. 9. 2028 (Sa) rechtzeitig; 1. 10. (So) und 2. 10. (Mo) offen; 3. 10. verspätet. Das Modell stimmt damit überein.
- `patientenZustaendig` Arzt/Zahnarzt der Kärntner Kammern ja; `aufgabeZustaendig` Tierarzt nein, offensichtlich mutwillig nein; 5 000,00 Euro im Rahmen, 5 000,01 nicht: übereinstimmend.
- Stichtage K §§ 1, 4, 5, 6 und W §§ 1 bis 4, 6, 9 stimmen mit dem Index des Nachtabrufs; § 4a 7. 2. 2009 und Stmk Abs 4a 21. 3. 2019 stimmen mit § 6. Zitate in „…“ stimmen mit den Texten überein.

## (c) Prüfblatt

- Bestätigt: Zuordnung der Abschnitte (außer „Art. 1 § 2 Abs 2 bis 6“, Befund 12), Stichtage in Abschnitt 4 (aus Gesetzestext bzw. Index), Wochentage und alle Randtage in Abschnitt 5.
- Nicht zutreffend: „Die Sprechstunden-Frist ist eine Vorlaufzeit ohne Verschiebung (im Kopf des Moduls begründet)“: Der Kopf begründet nur die Zählung, nicht die fehlende Verschiebung. „Vor dem Modell gerechnet: keine“ steht neben der Angabe, die Wien-Wochentage seien vorher geprüft worden.
- Nicht prüfbar: RIS-Suchen ohne Rechtssatz, Volltextlektüre, Aussage zu den COVID-19-Gesetzen, nicht verglichene frühere Fassungen.

Prüfung ohne RIS-Zugriff, nur mit den Texten des Nachtabrufs.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| Klasse 1: Verzichts-Frage (Einlangen, nicht Absendung) | Frage umformuliert: Die Erklärung geht am 10. Mai bei der Landesregierung ein; Antwort 11. Mai; Satz 2 zitiert |
| Klasse 2: Kärnten Beschwerde `.andere` | Pflegeangelegenheit folgt demselben Maßstab wie § 4 Abs 2 (`insbesondere` nennt Beispiele); Beispiel angepasst |
| Klasse 2: Kärnten Geburt am 1. Jänner | Unverändert, bewusst konservativ: `offen` für alle Tage ab dem Stichtag (Lesart der Vollendung, Funktion `vollendungAmVortagStrittig`); eine Verengung auf das Jahr ist nicht gerechnet |
| Klasse 2: Stmk Abberufung, Z 1 und Z 2 | Docstring nennt den Zusatz (nachträglich bekannt; unvereinbares Verhalten) als Teil der Eingabe |
| Klasse 2: Stmk Sprechstunden-Befund (Wochenende) | Befund auf Lesart ohne Verschiebung umgestellt, offen genannt |
| Klasse 2: Wien Schriftform | § 4 Abs 2 Satz 2; Schriftform nicht als Bedingung gerechnet, Lesart offen |
| Klasse 2: Stmk `.andere` | jetzt `offen` (kein Umkehrschluss aus der Aufzählung) |
| Klasse 2: Frage Kärnten Pflege im Krankenhaus | umformuliert; nur die Pflege in der Einrichtung ist ausgenommen |
| Klasse 2: Stmk § 4a mobile Dienste | Textfehler-Verdacht im Befund und in `traeger` genannt; offen |
| Klasse 3: "Ausnahmen" im Befund, "Disziplinarschutz", "§ 2 Abs 2 bis 6", Docstring `altePatientenanwaltschaftGiltNoch`, PRUEFBLATT Kopf-Behauptung | korrigiert |
| Klasse 3: "Amt der Landesregierung", Lücken unter "Nicht modelliert" | nicht geändert |

Prüfung ohne RIS-Zugriff, nur mit den Texten des Nachtabrufs.
