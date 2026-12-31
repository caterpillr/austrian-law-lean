# Review: StmkGPVG, Versammlung, Mitwirkung, Ausschuss, Freistellung, Wahlverfahren, Fragen

Geprüft: Gesamttext in Kraft, die fünf neuen Module, die Fragen, der Diff an `Wahl.lean`, die alten Fassungen und Rechtssätze im Zwischenspeicher, das Prüfblatt.
Zuerst wurden die Fragen und Signaturen allein am Text beantwortet, dann mit den Modellen verglichen. Kein Build, kein RIS, kein Web.
Ohne Befund: Umlage, Enthebungsmehrheit, Größe von ZA und Kommission, Stufen der Dienstfreistellung, Fristtage 2027, „…“-Zitate, § 10 alte Fassung (nur Abs 12 geändert).

Klassen: 1 falsches Ergebnis, 2 irreführend oder zu weit, 3 fehlende Bedingung oder fehlender Test, 4 Wortlaut.

1. **Klasse 1**, `frage_stmk_gemeinde_karenz`, `Ausschuss.laengerAlsDreiMonate`. § 19 Abs 6: „oder für länger als sechs Wochen beurlaubt, so sind die Bestimmungen über das Ruhen sinngemäß anzuwenden“.
   Ein Karenzurlaub vom 1. März bis 31. Mai dauert länger als sechs Wochen. Die Antwort „Nein. Sie ruht nur …“ ist daher nicht gedeckt; „nur“ ist auch wegen Abs 1 Z 4 bis 6 falsch.
   Ob Abs 1 Z 2 (drei Monate) Abs 6 für den Karenzurlaub verdrängt, ist offen. Vorschlag: Funktion mit beiden Regeln, Ergebnis für 6 Wochen bis 3 Monate Karenz `offen`, Antwort ändern, Wortlautfrage nennen.
2. **Klasse 1**, `Mitwirkung.kommissionZuBefassen`. § 47 Abs 1: „In Gemeinden, in denen ein Dienststellenausschuß besteht, ist eine gemeinderätliche Personalkommission einzurichten.“
   Bei nur einem Dienststellenpersonalvertreter gibt es keine Kommission, die Funktion sagt trotzdem `ja`. Vorschlag: Eingabe `ausschussBesteht` wie in `kommission`, sonst `offen`; auch Abs 8 beachten.
3. **Klasse 2**, `Freistellung.bildungsfreistellung`, `Anspruch.keine`. § 39 Abs 1 gibt Anspruch „bis zum Höchstausmaß von drei Wochen“.
   Bei `5 10 6 .ja .nein` kommt „Keine Freistellung nach § 39“, obwohl noch 5 Tage zustehen; ebenso über fünf Wochen. Vorschlag: Konstruktor `nichtInDiesemUmfang` oder die Zahl der noch zustehenden Tage ausgeben; Docstring von `stmkgpvg_nie_ueber_fuenf_wochen` anpassen.
4. **Klasse 2**, `Mitwirkung.dienstgeberEntscheidet`. § 50 Abs 2: „Wird keine Einigung erzielt, ist die Auffassung der Dienstnehmervertreter dem zuständigen Organ des Dienstgebers, welches endgültig entscheidet, … mitzuteilen.“
   Mit gültigem Beschluss antwortet die Funktion `nein`, obwohl bei fehlender Einigung dennoch das Organ entscheidet. Abs 4 verlangt zudem den Beschluss „innerhalb von drei Monaten“; ein späterer zählt hier auch.
   Vorschlag: als `dreiMonatsFall` benennen, Docstring auf Abs 4 begrenzen, Eingabe „Beschluss innerhalb der Frist“.
5. **Klasse 3**, `Ausschuss.vorzeitigesEnde`, `Ausschuss.erloschen`; Prüfblatt „§§ 46, 46a nicht modelliert“. § 46a Abs 1 Z 2: „ein Organ der Personalvertretung aufzulösen oder … ein Mitglied derselben der Funktion zu entheben“.
   Nach einer solchen Aufsichtsentscheidung liefern beide `nein`. Vorschlag: je eine Eingabe „durch die Aufsicht“ und Ausweis im Kopf.
6. **Klasse 3**, `Versammlung.anhebungBeschlossen`. § 45 Abs 1: „In Gemeinden mit über 2000 Bediensteten kommt dieses Recht der Personalvertreterversammlung zu.“
   Die Funktion sagt auch dort `ja`. Vorschlag: Eingabe Gemeindegröße, sonst `none`. Außerdem gibt es `.neuerlich` nur für die Enthebung; hier besser `none` als `offen`.
7. **Klasse 3**, `Mitwirkung.befassungRechtzeitig`, `einspruchVorzulegen`. § 10 Abs 8: „sind die Abs.2 bis 6 nicht anzuwenden.“ Beide kennen den Sofortfall nicht und sagen `nein` (zu spät). Vorschlag: Eingabe `sofort` oder Vorbehalt im Docstring.
8. **Klasse 3**, `Mitwirkung.urlaubsplanRechtzeitig`. § 10 Abs 7: „von denen eine größere Gruppe von Bediensteten zugleich betroffen ist“. Die Bedingung fehlt. Vorschlag: Wertung `groessereGruppe`.
9. **Klasse 3**, `Ausschuss.ruhtAusGrund`. § 19 Abs 2 Satz 2: Bei Disziplinarverfahren kann der Dienststellenausschuss, ohne ZA, das Ruhen beschließen. Der Fall fehlt; „Ausnahmen“ in `@nicht-modelliert p19/abs2` deckt ihn nicht. Vorschlag: Konstruktor oder eigener Vermerk.
10. **Klasse 3**, `ruhtAusGrund` gegen `erloschen`. § 23 Abs 4 schließt die Wählbarkeit aus, § 19 Abs 3 Z 1 lässt dann erlöschen, Abs 1 Z 1 und 4 lässt für dieselben Fälle nur ruhen.
    `ruhtAusGrund` kann `nein` (übt weiter aus) liefern, ohne die Frage zu nennen. Vorschlag: als Wortlautfrage in den Kopf.
11. **Klasse 3**, `Wahlverfahren.anfechtungBegruendet`, `beschwerdeRechtzeitig`. § 36a wendet das AVG an; nach § 33 Abs 3 AVG zählt der Postlauf nicht. Der Parameter sagt nicht, ob Aufgabe- oder Eingangstag. Vorschlag: Docstring „Tag der Aufgabe oder Übergabe“.
12. **Klasse 3**, Prüfblatt „§§ 5, 6 ohne Wirkung“. § 6 Abs 1 hat eine rechenbare Frist („binnen zwölf Wochen die Wahl … auszuschreiben“). Vorschlag: modellieren oder als nicht modelliert führen, nicht als wirkungslos.
    Ebenfalls nur halb erfasst: die Fristen „innerhalb von drei Wochen“ (§§ 15 Abs 1, 16 Abs 1) und „innerhalb von zwei Wochen“ (§ 48 Abs 1) nach Verlangen; `sitzungAufVerlangen` und `kommissionVerlangenGenuegt` prüfen nur das Quorum, § 16 Abs 1 Verlangen fehlt ganz.
13. **Klasse 3**, `Ausschuss.periodenEnde`. § 53b: Fünf Jahre gelten auch für am 3. Juni 2014 amtierende Organe. Für deren Wahltage kommt `none`; das ist vorsichtig, aber unvollständig. Vorschlag: für am 3. Juni 2014 amtierende Organe fünf Jahre rechnen (Eingabe „damals in Funktion“).
14. **Klasse 4**, `Versammlung.einberufungRechtzeitig`. Docstring: „Sitzungen vor dem 18. Juni 1994: `offen`“; der Code setzt `offen` vor dem 1. Jänner 2000.
15. **Klasse 4**, `stmkgpvg_ende_beispiele`. „nicht mit 5“: `ruecktrittBeschlossen 4 6 5 8 = none` prüft unmögliche Zahlen (6 Stimmen bei 5 Anwesenden), nicht das Quorum; das prüft erst `4 5 5 8`. Vorschlag: Kommentar richten.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Neue Funktion `Ausschuss.ruhtBeiKarenzOderDienst`: über sechs Wochen bis drei Monate `offen`; Frage und Antwort geändert. |
| 2 | `Mitwirkung.kommissionZuBefassen` nimmt den Dienststellenausschuss als Eingabe (`none` ohne). |
| 3 | `Freistellung.Anspruch.teilweise` für den noch gedeckten Teil; Satz `stmkgpvg_nie_ueber_fuenf_wochen` neu gefasst. |
| 4 | `Mitwirkung.dienstgeberEntscheidet` rechnet § 50 Abs 2 (keine Einigung) und den Tag des Beschlusses. |
| 5 | Eingaben `aufsichtAufgeloest` und `aufsichtEnthoben` (§ 46a). |
| 6 | `Versammlung.anhebungBeschlossen` gibt über 2 000 Bedienstete und für `neuerlich` `none`. |
| 7 | Eingabe `sofort` in `befassungRechtzeitig` und `einspruchVorzulegen`. |
| 8 | Eingabe `groessereGruppe` in `urlaubsplanRechtzeitig`. |
| 9 | Neue Funktion `ruhtWegenDisziplinarverfahren`. |
| 10 | Als Wortlautfrage in „Nicht modelliert“ von `Ausschuss` benannt. |
| 11 | Lesart im Kopf von `Wahlverfahren`: Tag der Übergabe oder der Postaufgabe. |
| 12 | `Ausschuss.ausschreibungNeueDienststelle` (§ 6 Abs 1), `Ausschuss.einberufungNachVerlangen`, `Mitwirkung.kommissionEinberufungNachVerlangen`. |
| 13 | Nicht umgesetzt: Die frühere Dauer ist nicht abgeglichen; der Kopf sagt, dass § 53b für am 3. Juni 2014 amtierende Organe nicht umgesetzt ist (`periodenEnde` gibt `none`). |
| 14 | Docstring berichtigt. |
| 15 | Kommentar berichtigt. |
