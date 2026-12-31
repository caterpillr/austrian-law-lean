# Review: K-ChG, eigene Mittel, Kürzung, Kostenersatz, Pflichten (31. 12. 2026)

Module `AustrianLawLean/KtnChancG/{Einkommen,Kuerzung,Ersatz,Pflichten}.lean`, `AustrianLawLean/Fragen/ChancengleichheitKaernten.lean`.
Erst eigene Antworten aus dem Gesetzestext, dann Modell. Ohne Lean-Build und Gate; die Gegenbeispiele sind aus den Definitionen gelesen.

## Grenztage (eigenes Ergebnis / Modell)

- B1: Ende 31. 8. 2027, Erwerb 31. 8. 2030 zählt, 1. 9. 2030 nicht. Gleich (`anlassTraegt`).
- B2: Kenntnis 1. 3. 2027, 28 Tage = Ostermontag 29. 3.: 30. 3. rechtzeitig, 31. 3. nicht. Gleich (`anzeigeRechtzeitig`).
- B3: Februar 2027: 28. 2. 2057; März 2027: 31. 3. 2057 (Samstag, Verschiebung offen). Gleich (`rueckforderungZulaessig`).
- B4: Leistung 2027: 31. 12. 2030, gleich. Leistung 2018, Forderung 28. 11. 2024: aus dem geltenden Text nicht zu entscheiden; Modell `none`, gleich (aber Fund 1).
- B5: 15. 7. 2027. Gleich. B6: 900 Euro, Antrag am 16.: 450 Euro. Gleich.
- B7: Antrag 1. 7. 2027: 1. 1. 2027, gleich. Antrag 28. 2. 2027: ich 28. 8. 2026; Modell 28. bis 30. 8. `offen`, ab 31. 8. `ja` (ausgewiesene Lesart).
- B8: Schenkung 10. 5. 2024, Bezug 10. 5. 2027: ich „innerhalb“; Modell `offen` (ausgewiesene Lesart, aber Funde 2 und 11).

## Funde (1 falsches Ergebnis, 2 Bedingung fehlt / zu sicher, 3 Wortlaut / Dokumentation)

1. **Klasse 1, `Pflichten`: Übergangsrecht übersehen.** Kopf: „Anlage 1 nennt dazu keine Übergangsbestimmung“, die neuen Grenzen gälten auch für früher bezogene Leistungen. Anlage 1 (LGBl 107/2020 Abs 2) ordnet für Rückerstattung zu Leistungen vor dem 1. 1. 2021 das alte Recht an (ebenso LGBl 23/2021 Abs 2, „insbesondere“ Kostenersätze). `kostenbeitragEinforderbar 2018 ⟨2025,1,1⟩` gibt `.nein`, `rueckforderungZulaessig ⟨2018,4,1⟩` antwortet nach neuem § 29 Abs 5: beides sollte `none`/offen sein (Kostenbeitrag: mindestens offen). Die Stichtage prüfen nur den Tag der Forderung, nicht den Leistungsmonat.
2. **Klasse 1, `Kuerzung.schenkungKuerzbar`: Ursächlichkeit fehlt.** § 6a Abs 5 verlangt, dass die Notlage selbst herbeigeführt wurde, „indem“ verschenkt wurde. Vor Bezugsbeginn gibt `erfasst` ohne jede Eingabe dazu `.ja`: kleine Schenkung 2025, Notlage 2027 allein durch Jobverlust, Ergebnis „kürzbar“.
3. **Klasse 1, `Ersatz.uebergangErfasst`:** § 19 Abs 6 rechnet die sechs Monate ab „Erstattung der Anzeige“, das Modell ab Einlangen beim Dritten. Erstattung 14. 9. 2027, Einlangen 20. 9., Aufwand 16. 3.: Modell `.nein`, Text erfasst. Außerdem fehlt das Ende („Beendigung der Leistungserbringung“): Aufwand lange nach Leistungsende gibt `.ja`.
4. **Klasse 1, `Einkommen.sonstigeVermoegenswerte`:** Docstring: Zusammenrechnung mit Ersparnissen offen. Liegt `wert` allein über dem Freibetrag, kommt trotzdem ein fester Betrag: Wert 30 000, Ersparnisse 10 000, Freibetrag 26 000 ergibt `.ueberschuss` 4 000; bei gemeinsamem Freibetrag wären es 14 000.
5. **Klasse 2, Frage `frage_kchg_anzeige_strafe` und `uebertretung .anzeige`:** „Ja“ ohne Verschulden. § 5 VStG verlangt mindestens Fahrlässigkeit, § 29 Abs 1 Kenntnis der Änderung. Wer ohne Verschulden (schwere Erkrankung) verspätet meldet, ist nicht strafbar; die Antwort sagt das Gegenteil.
6. **Klasse 2, Frage `frage_kchg_kuerzung_ermahnung`:** „Darf Kärnten kürzen? Nein“ ist zu weit. § 5a Abs 2 lit c gewährt nur „insoweit“, als der notwendige Arbeitseinsatz erbracht wird; § 6a Abs 1 lit a braucht keine Ermahnung. Antwort auf die Kürzung nach § 6a lit d beschränken und das sagen.
7. **Klasse 2, `Einkommen.anrechenbareErsparnisse`:** § 18 Abs 1 Satz 2: bei Kostenzuschüssen bleibt das verwertbare Vermögen außer Ansatz. Weder Eingabe noch Einschränkung im Kopf; für diesen Fall ist der angerechnete Betrag falsch.
8. **Klasse 2, ganze Monate:** `einstellung` (§ 27 Abs 2 lit c „länger als sechs Monate“) gibt bei sechs Monaten und zehn Tagen `.keine`; ebenso hält `sonstigeVermoegenswerte` dann noch `.frei` (§ 6 Abs 8 lit c). § 27 Abs 3 ist nicht modelliert, `einstellung` sagt dort trotzdem `.keine`.
9. **Klasse 2, `Ersatz.ersatzErben`:** Für lit c und d (nur nachträglich bekannt, nichts „innerhalb der Frist erworben“) deckelt das Modell auf 0. § 19 Abs 2 Satz 1 lässt die Pflicht gerade auch dann übergehen; die Spannung zu Satz 2 ist nirgends als Lesart genannt.
10. **Klasse 2, `Kuerzung.ausmass`:** 100 vH im Ausnahmefall ist `.zulaessig`, obwohl Abs 1 nur bis zum „für die unmittelbare Bedarfsdeckung unerlässlichen Ausmaß“ erlaubt.
11. **Klasse 3:** (a) Befund „Höchstens die Hälfte“ widerspricht Abs 4 Satz 2 (Ausnahmefälle). (b) Köpfe: „für frühere Leistungen/Tage `none`“ stimmt nicht für `uebergangErfasst`, `geschenknehmerErsatz`, `unterhaltsErsatz`, `verwirkungsRahmen`, `nochKuerzbar`, `rueckerstattungGeschuldet` u. a. (c) „Drei Jahre“: § 19 Abs 7 zählt den Jahrestag (`.ja`), § 6a Abs 5 bei gleicher Wendung `.offen`. (d) `Pflichten`: „Verschiebung offen gelassen“ ist falsch formuliert, verschoben wird in beiden Regimen; offen ist nur, welches gilt. (e) § 19a Abs 1 Halbsatz 2: eine Schenkung 1. 3. 2024 lässt die Frist am 1. 3. 2027 enden, auch wenn die Leistung erst danach erbracht wird; Wortlautfrage fehlt. (f) Heizzuschüsse (Anlage 1, LGBl 82/2024) zählen nicht als Einkommen; fehlt unter „Nicht modelliert“.

## Kopfbehauptungen, Rechtsprechung, Fragen

- § 19a Abs 1 nennt lit d nicht: bestätigt (über Abs 2 gilt die Frist gegen den Nachlass trotzdem, das deckt `.nachlass`).
- § 50 Abs 1 lit b, „Auskunftspflicht gemäß § 22 Abs. 1“: bestätigt, § 22 Abs 1 bindet die Behörde. Nach AGENTS.md 8a fehlen Seite unter `site/fehler/` und Issue.
- KLVwG-1761/7/2019 (Rückerstattung bis April 2018, Kenntnis 13. 4.) und KLVwG-1320/2/2024 (rückwirkende Einstellung behoben) stimmen mit dem Text.
- Fragen 1, 2, 5, 7 in Ordnung; Frage 4 gilt für Leistungen vor 2021 nicht ohne Vorbehalt (Anlage 1); Fragen 3 und 6 siehe Funde 6 und 5.

## Prüfblatt: Stichproben

- § 18 („nicht modelliert“): wirkt doch auf ein Ergebnis, Fund 7.
- §§ 21 bis 24a: kein Einfluss auf die neuen Funktionen bestätigt (§ 22 Abs 3 betrifft die Sachverhaltsgrundlage und Nachzahlungen).
- § 25a: kein Einfluss bestätigt.
- Zeile „§§ 51–53, Anl. 1: durch die Stichtage nicht berührt“: trifft nicht zu, Fund 1.
- Abfrage wiederholt (`judikatur "ChancengleichheitsG Krnt 2010" --gericht Lvwg`): 4 Treffer wie angegeben (KLVwG-1149/4/2024, -2378/2/2021, -2099/7/2017, -2100/6/2017).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `kostenbeitragEinforderbar` gibt für Leistungsjahre vor 2022, `rueckforderungZulaessig` für Leistungsmonate vor April 2021 `none`; Kopf von `Pflichten` nennt das Übergangsrecht. |
| 2 | `Vermoegensaufgabe.notlageDadurch`: ohne Ursächlichkeit nie kürzbar, auch vor Bezugsbeginn. |
| 3 | `uebergangErfasst` rechnet ab Erstattung der Anzeige und hat das Ende der Leistungserbringung. |
| 4 | `sonstigeVermoegenswerte`: über dem Freibetrag zusammen mit Ersparnissen `offen`. |
| 5 | `uebertretung` hat `verschulden`; Frage nennt die Nachlässigkeit und § 5 VStG. |
| 6 | Frage auf die Kürzung nach § 6a beschränkt. |
| 7 | `anrechenbareErsparnisse` hat `kostenzuschuss` (§ 18 Abs 1). |
| 8 | `einstellung`: „länger als sechs Monate“ als Tatsache, § 27 Abs 3 als Eingabe; Docstring: Bezugsmonate aufgerundet. |
| 9 | `ersatzErben` gibt bei lit c, d `none`, wo Satz 2 die Haftung senken würde; Lesart im Kopf. |
| 10 | `ausmass`: 100 vH auch im Ausnahmefall höchstens `offen`. |
| 11 | a bis f: Befund und Köpfe berichtigt, `geschenknehmerErsatz` am Jahrestag `offen`, Wortlautfrage zu § 19a Abs 1 und Heizzuschüsse genannt. |

Offen: die Seite unter `site/fehler/` zum Verweis in § 50 Abs 1 lit b (nicht Teil dieses Beitrags).
