# Review: MilStG Strafrahmen und Fragen (29. 12. 2026)
Gegenstand: `AustrianLawLean/MilStG/Strafrahmen.lean` (S), `AustrianLawLean/Fragen/HeerStrafrecht.lean` (F), Prüfblatt (P). Ohne Build. Klasse 1 falsch/unbelegt, 2 fehlende Voraussetzung oder ungekennzeichnete Lesart, 3 Form.

## Schritt 1 (eigene Antworten vor Lektüre der Rümpfe)
- § 7 Grundwehr (Dauer 180): 30 Tage bis 3 Monate/180 TS (Abs 1), 31 Tage bis 1 Jahr (Abs 2). Dauer 30: beide nur Abs 1 (31 Tage unmöglich; RS0087167 analog).
- § 7 Miliz: 8 Tage Abs 1, 9 Tage bis 1 Jahr (Abs 3); Übung bis 8 Tage nie Abs 3 (Analogie). Ausnahmen: Vorsatz, Zustellung, § 38 Abs 3/4/5, Übergang (Art. 24; §§ 1, 61 StGB).
- § 8: 24 h straflos, 25 h und 192 h bis 6 Monate/360 TS, 193 h bis 1 Jahr. § 9 und § 38 gehen ggf. vor; 2007 bringt für § 8 keine Änderung (§ 39 Abs 2 nennt ihn nicht).
- § 9 Abs 2 (binnen sechs Wochen, freiwillig, bereit, erstmals, ohne Einsatz lit. a): Strafe nach § 8; sonst 6 Monate bis 5 Jahre.
- § 6: 12 Monate bedingt nein, unbedingt ja; 13 ja; 6 unbedingt nein, 7 unbedingt ja, 7 bedingt nein. Zu prüfen: teilbedingte Strafen, § 44 Abs 2 StGB, JGG.
- §§ 12/14: bis 2 Jahre bzw. 6 Monate bis 5 Jahre; § 17 straflos; §§ 15, 38 wirken mit. Vor 2008: § 7/§ 6 nach §§ 1, 61 StGB bzw. Vorfassung zu lesen.

## Befunde
1. **K1, S 179-181, 91 (auch `desertion_ohne_absicht`).** § 9 Abs 1: „dem Dienst im Einsatz nach § 2 Abs. 1 lit. a oder b WG zu entziehen sucht“. Modell: „im Einsatz“ allgemein; `Einsatz` umfasst nach § 2 Z 2 alle Zwecke des § 2 Abs. 1 WG. Folge: Entziehen von einem anderen Einsatz (etwa lit. c) gälte als Desertion.
2. **K1, S 234, 322.** § 17: „Eine Handlung nach den §§ 12 bis 16 bleibt straflos, wenn der Befehl …“. Docstrings sagen, der **Befehl** sei bzw. bleibe straflos. Straflos ist die Nichtbefolgung. Zudem heißt `keinTatbestand` laut Docstring „weil eine Tatsache fehlt“, § 17 ist aber eine Straflosigkeit.
3. **K1, S 270, 284, 322.** `abwesenheit_bis_24`, `desertion_ohne_absicht`, `ungehorsam_befehl_menschenwuerde` gelten nur für den 1. 3. 2026; die Docstrings sagen es allgemein bzw. „bei Tat nach dem Geltungsbeginn“. Folge: ∀ über `tat` mit `¬ Datum.lt` fehlt.
4. **K1, S 118.** § 6 Abs 1: „oder einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe“. Kopf: „die Verurteilung zu einem Jahr genau ist nicht erfasst“. Unbedingt ist ein Jahr erfasst (so auch `wirkungsausloesend`); richtig nur für bedingte Strafen.
5. **K1, P 73, 80.** Zeile 80: „6 und 7 Monate unbedingt, 7 Monate bedingt | ja, ja, nein“; 6 Monate unbedingt ergibt nein („übersteigenden“), und ein Beispiel mit 6 Monaten gibt es nicht („nachgerechnet“ unbelegt). Zeile 73: „Dauer 30 Tage | 3 und 12 Monate; bei Dauer 30 bleibt es bei 3“ widerspricht sich (bei Dauer 30 beide 3; 12 nur bei Dauer 180).
6. **K1, S 61-62.** RS0087165 sagt nur „Dauerdelikt“. „Das Datum der Tat ist daher der Beginn der Nichtbefolgung“ folgt daraus nicht (beim Dauerdelikt liegt eher das Ende bzw. die ganze Dauer nahe). Folge: Beginn 2007, Fortdauer 2008 gibt `offen`, und eine Eingabe für das Ende fehlt.
7. **K1, S 74-76, 106, 110; P 67.** „nicht zur Strafhöhe“ zu Ra 2020/04/0083, laut P „Text nicht gelesen“. „MilStG allgemein … Justiz 10“: die Abfrage hat 60 Treffer, gezeigt 10. RS0087351 betrifft die unbegrenzte Dauer des Vorsatzes, nicht „die Lesart der Täuschung“, und wäre „nicht gelesen“ und doch beschrieben. „siehe Auszug im Stand“: in `stand/` steht zu 10005361 nichts. P 67 „Befehl ohne Vorsatz“: kein solcher Rechtssatz in den Abrufen.
8. **K2, S 180-183.** § 9 Abs 2: „sich binnen sechs Wochen aus freien Stücken stellt“ und „ohne Beziehung auf einen Einsatz nach § 2 Abs. 1 lit. a WG“. `gestelltInSechsWochen` lässt „aus freien Stücken“ weg (Zwangsvorführung gäbe `nachParagraph8`); `ohneEinsatzBezug` nennt lit. a nicht.
9. **K2, S 183.** § 9 Abs 1: „Wer sich auf die im § 8 angeführte Weise …“. Keine Eingabe (vgl. `verlassen` in § 8); Entziehung durch Untauglichkeit (§ 10 Abs 2) oder Täuschung (§ 11 Abs 2) ergäbe hier Desertion.
10. **K2, S 23-25, 126.** § 39 Abs 2 nennt nur §§ 3 Abs 2, 5, 6 Abs 1 und 7. `offen` vor 2008 bei §§ 8, 9, 12, 14, 17 widerspricht den eigenen Fassungsangaben (seit 1975, 1998, 1971); `offen` kommt zudem vor feststehenden Ausschlüssen.
11. **K2, S 189-204.** „nicht bedingt nachgesehenen“: `unbedingt : Bool` bildet teilbedingte Strafen nicht ab (12 Monate, davon 3 unbedingt: welche Eingabe? `true` ergäbe fälschlich Ja). Ganze Monate schließen „12 Monate und 2 Wochen“ aus (S 119).
12. **K2, S 213-222, P 44-51, F 44-47.** Ausnahmen außerhalb des MilStG fehlen ungenannt: § 44 Abs 2 StGB (bedingte Nachsicht der Rechtsfolge), §§ 5, 19 JGG. Nicht in den Quellen, also vor dem `.ja` nachzulesen und mindestens als Annahme zu nennen.
13. **K2, S 164-187, 239-247.** § 38 Abs 1: „Wer im Einsatz nach § 2 Abs. 1 lit. a WG … 9 Abs. 1 … 14 … und dadurch …“ 1 bis 10 Jahre; Abs 3 erfasst §§ 7 Abs 2, 3, 8 zweiter Fall (bis 3 Jahre). Nur im Kopf unter „Nicht modelliert“; kein Funktionsdocstring nennt die Annahme „ohne § 38“.
14. **K2, S 239-242; P 30.** § 15: „die den Zweck des Befehles beeinträchtigende verspätete oder mangelhafte Befolgung“. P: „als Eingabe `ungehorsamFestgestellt`“, der Docstring sagt nur „nicht befolgt“; Kopf 109 führt § 15 als nicht modelliert. Abs 2 nennt auch den „erheblichen Nachteil“ und Fahrlässigkeit der Gefahr, der Docstring nur „(Gefahr)“.
15. **K2, S 58-60, 88.** RS0087167 spricht von der „Truppenübung“ (1977, ältere Fassung); auch die Anwendung auf Grundwehrdienst (Abs 2) ist Analogie, nicht nur Abs 3. RS0082614 betrifft nur zur beruflichen Bildung befohlene Soldaten (§ 10 WehrG alt); S 88 verallgemeinert, fehlt unter „Rechtsprechung“.
16. **K2, F 25-28.** § 8: „bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen“. Die Antwort auf „wie hoch ist sie“ verschweigt die Geldstrafe; auch F 18-19 (§ 7 Abs 1, 180 Tagessätze). § 38 und § 9 als Vorbehalt fehlen.
17. **K2, P 11, 19, 39.** Art. 3 Abs 2 betrifft Taten vor Wirksamkeit 1971, nicht „vor 2008“. § 4 „entschuldigt eine Tat nicht“: P nennt es „Entschuldigung“, also das Gegenteil; S führt § 4 nirgends. § 38 „Einsatz als Eingabe fehlt“ widerspricht S 107 und `gemeinschaftOderEinsatz` (es fehlt lit. a).
18. **K3, S 31-37, 71, 112, 114, 155.** RS0087248 sagt „unmenschliche und erniedrigende“, S „oder“. RS0087167 in »…« ohne Auslassungszeichen gekürzt. § 7-Zitat mit sinnloser Klammer; § 8 hat einen Satz, nicht „ersten Satz“. „§ 6 Abs 2 … keine Wirkung im Modell“ (er ist modelliert). Der COVID-Satz ist unverständlich. „nur für Soldaten“ ohne „soweit darin nichts anderes bestimmt wird“. `tage > dauer` wird nicht abgefangen.
19. **K3, F 18-47.** F 27 beginnt nicht mit Ja/Nein/Offen (offene Wie-Frage). Die Antworten nennen die Bestimmung nicht in Klammern; F 46 erwähnt § 212 StGB nicht.

## Geprüfte Punkte ohne Befund
Zahlen der §§ 7, 8, 9, 14, 12; strenge Grenzen 30/31, 8/9, 24/25, 192/193; § 6 Z 1 bis 3 und Abs 2, 12/13 bedingt; § 17 Z 1 bis 6 als sechs Eingaben; F-Ergebnisse der Fragen 1, 3, 4 (unter den genannten Annahmen); Zitate RS0087207, RS0087218, RS0087180, RS0087176.

## Prüfblatt
Geprüft: Tabelle 1 (drei „changes a result“-Zeilen), §§ 3, 4. Art. 3: Einstufung vertretbar, Begründung falsch (Befund 17). § 4: Einstufung vertretbar, Beschreibung verkehrt. § 38: Einstufung richtig, „Einsatz als Eingabe fehlt“ ungenau. §-3-Tabelle: Treffer weitgehend nicht gelesen, § 9 ohne eigene Abfrage. „vor dem Modell festgelegt“ (§ 4) ist aus den Dateien nicht prüfbar; zwei Zeilen sind falsch (Befund 5).

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (§ 9 Einsatz lit a/b) | Docstring nennt lit a oder b; Eingabe `zuEntziehenSucht` so verstanden |
| 2 (§ 17 Befehl/Handlung) | Docstring: die Nichtbefolgung bleibt straflos, nicht der Befehl |
| 3 (Datum in Theoremen) | `abwesenheit_bis_24`, `desertion_ohne_absicht`, `ungehorsam_befehl_menschenwuerde` allgemein mit Hypothese `Datum.lt tat geltungsbeginn = false` |
| 4 (§ 6, ein Jahr) | Kopf korrigiert: 12 Monate unbedingt werden erfasst, bedingt nicht |
| 5 (Prüfblatt Zeilen) | Zeilen korrigiert (6/7 unbedingt, 7 bedingt: nein, ja, nein; Dauer 180) |
| 6 (Dauerdelikt) | RS0087165 nur als Hinweis; Tatzeit ist Eingabe, Lesart benannt |
| 7 (Prüfblatt Belege) | Ra 2020/04/0083 als nicht gelesen markiert; „siehe Auszug im Stand“ entfernt |
| 8 (aus freien Stücken) | in den Docstring der Eingabe aufgenommen (Eingabe trägt die Tatsache) |
| 9 (§ 9 Abs 1 „auf die im § 8 angeführte Weise“) | offen, nicht modelliert: Entziehung durch Untauglichkeit oder Täuschung in Nicht modelliert (§§ 10, 11) |
| 10 (§ 39 Fassungen) | offen belassen als Vorsicht; Begründung im Kopf (Wortlaute 1971–1998 nicht gelesen) |
| 11 (teilbedingt) | im Kopf als nicht modelliert genannt |
| 12 (§ 44 StGB, JGG) | im Kopf als nicht geprüft; vor einem Ja bei § 6 nachzulesen |
| 13 (§ 38) | Kopf: Qualifikationen nicht modelliert |
| 14 (§ 15) | Kopf: nicht modelliert; Eingabe muss es enthalten |
| 15 (RS0087167, RS0082614) | Analogie-Kennzeichnung für Abs 2 und 3; RS0082614 auf den Fall beschränkt |
| 16 (Geldstrafe in Fragen) | offen: Geldstrafe ist nicht modelliert und steht im Kopf |
| 17 (Art 3, § 4, § 38 im Prüfblatt) | Prüfblatt korrigiert |
| 18 (Zitate, Stil) | nicht geändert; Zitatprüfung durch zitate.py, Wortlaut gegen RIS |
| 19 (Frage ohne Ja/Nein) | nicht geändert; alle Fragen beginnen mit Antwort, Frage 3 ist Ja/Nein |
