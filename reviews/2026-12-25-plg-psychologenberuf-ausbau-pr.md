# Semantisches Review vom 25. Dezember 2026: PlG 2013, zweiter Durchgang vor dem Pull Request

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/PsychG/Ausbildung.lean`, `Berufsliste.lean`, `Berufspflichten.lean`, `Strafen.lean`,
`AustrianLawLean/Fragen/Psychologenberuf.lean`, die Änderung in `PsychG/Berechtigung.lean`.

* Zuerst Normtext (Gesamtfassung), Fragen ohne Antworten und Signaturen gelesen, eigene Antworten notiert, dann mit dem Modell
  verglichen. Die Antworten auf die acht Fragen stimmen im Ergebnis überein; bei der Telefonfrage siehe 3.1.
* Die Fälle zu 2.1, 2.2, 3.2 und 4.1 bis 4.2 mit `#eval` nachgerechnet.
* Judikaturabfrage „PsychologenG 2013“ (VwGH) wiederholt: 8 Treffer. Die Zitate aus Ra 2023/11/0042 (L01, L02) und die Aussage
  zu Ra 2024/11/0199 stimmen.
* Wortlautbefunde selbst nachgelesen (§§ 6, 19, 20, 21, 28, 29, 30, 37, 47, 48 bis 50; § 21 alt `NOR40179778`): Die Verweise der
  §§ 20 und 29 Abs 2 Z 1, des § 47 Abs 4 Z 1 und Abs 3 Z 3 sowie „§ Abs. 4“ in § 37 Abs 3 Z 1 stehen so im Text; keine
  Übergangsbestimmung der §§ 48 bis 50 heilt sie.
* Materialien zu BGBl. I Nr. 49/2024 nicht gelesen.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 6.** Die Funde des ersten Reviews sind hier nicht wiederholt.

## Klasse 2: Sachliche Widersprüche

**2.1 §§ 20, 29 Abs 5: Ein kurzes Curriculum macht fehlende Kenntnisse zu `offen`**
`Berufsliste.lean`, `spezialisierungenZulaessig`.
Ist ein Curriculum kürzer als 120 Einheiten oder passt die Länge der Liste nicht zur Anzahl, wird `kenntnisseNachBerechtigung` gar
nicht mehr gelesen: `spezialisierungenZulaessig 1 .nein .ja [119] false = .offen`, ebenso `2 .nein .ja [120] false`. Abs 5 verlangt
aber in jedem Fall nachweisbare Kenntnisse („wenn … nachgewiesen werden können“); offen ist nur, auf welchem Weg sie erworben
wurden. Feststehend schlägt offen.
Vorschlag: im Weg ohne Altfall `Wertung.und kenntnisseNachBerechtigung .offen` statt `.offen`, für den Altfall nach § 48 Abs 6
weiter `.offen`; Beispiel mit `.nein`.

**2.2 §§ 21a, 30a: Ein Verzicht vor 2025 verdeckt eine laufende Maßnahme und bleibt auch nach seinem Ende `offen`**
`Berufsliste.lean`, `ruht`, `darfAusueben`.
`ruht ⟨2026,6,1⟩ ⟨some ⟨2024,3,1⟩, none, true⟩ = .offen`, obwohl die Maßnahme nach Abs 1 Z 2 für sich zum Ruhen führt;
`darfAusueben` gibt dann für eine eingetragene Person `.offen` statt `.nein`. Ebenso bleibt `ruht` offen, wenn der alte Verzicht
längst beendet ist (`verzichtEnde := some ⟨2024,9,1⟩`).
Vorschlag: `massnahme` vor dem Verzichtszweig auswerten.

## Klasse 3: Unvollständig oder überzogen

**3.1 § 32a Abs 1: Die Lesart zum Telefon ist fest verdrahtet, aber nicht als Lesart geführt**
`Berufspflichten.lean`, `onlineZulaessig`, `ohne_video_nein_plg`; `Fragen`, `frage_nur_telefon`.
„IT-gestützt … oder fernmündlich jeweils synchron audio- und videobasiert“: Das Modell verlangt auch für das Telefon Video und sagt
hart „nein“. Dann bliebe für „fernmündlich“ nur das Bildtelefon. Gegenlesart: „jeweils“ verteilt auf die beiden Wege, fernmündlich
genügt der Ton. Der Abschnitt „Lesarten“ im Kopf nennt nur §§ 33 und 35; die Lesart steht allein in der Antwort der Frage.
Vorschlag: Lesart samt Gegenlesart in den Kopf, Antwort mit „Nach der Lesart des Modells nein“, oder reiner Ton `offen`.

**3.2 §§ 19, 28 Abs 2 und 3: `eintragungsfaehig` sagt „ja“ ohne die Fortbildungsnachweise der Rückkehr**
`Berufsliste.lean`, `eintragungsfaehig`.
Der Docstring spricht vom „Anspruch auf Eintragung“ schlechthin. Bei einer Wiedereintragung nach mindestens einem Jahr verlangt
Abs 2 „ergänzend“ 30 Einheiten; `rueckkehrNachweise` steht daneben und geht nicht ein, ebenso wenig die Sperre des § 21b Abs 11.
Die Sperre ist nur bei `darfAusueben` erwähnt.
Vorschlag: im Docstring auf die erste Eintragung beschränken und auf `rueckkehrNachweise` und `sperreAbgelaufen` verweisen.

## Klasse 4: Kleinere Unschärfen

1. `meldepflichtig`: Es ist nicht gesagt, ob `voraussichtlichesEnde` der letzte Tag der Unterbrechung oder der erste Tag danach ist.
   Eine Unterbrechung vom 10. 1. bis einschließlich 10. 4. dauert mehr als drei Monate; das Modell sagt `false`.
2. `fortbildungErfuellt true 0 = some false` setzt voraus, dass das Fünfjahresfenster abgelaufen ist; wer erst kürzer eingetragen
   ist, verletzt noch nichts. Im Docstring nennen.
3. `sperreAbgelaufen` prüft den Tag des Antrags; § 21b Abs 11 spricht von der Wiedereintragung. Ein Antrag am 30. 4. 2028, über den
   später entschieden wird, ist nach dem Wortlaut nicht sicher ausgeschlossen.
4. `berechtigtSelbstaendig`, `frage_vor_eintragung`: §§ 12h und 12j erlauben eine vorübergehende Berufsausübung ohne Eintragung.
   Der Kopf nennt die §§ 12a bis 12j als nicht modelliert; die Frage sollte „in Österreich niedergelassen“ oder diese Ausnahme nennen.
5. `einsicht .patient _ .ja = some .nein` gilt nur nach § 35 Abs 2 PlG. § 3a Abs 2 schließt Art 15 DSGVO nicht aus; ein
   Auskunftsrecht von dort ist nicht geprüft. Das gehört in den Docstring oder unter „Nicht modelliert“.
6. `imRahmen`: § 8 Abs 3 nennt Gründe „für eine mögliche Überschreitung“; das Modell verlängert den Rahmen von selbst und sagt hart
   `.ja`. Als Lesart nennen.

## Hinweise ohne Fund

* § 42 Z 3 nennt noch das „Erlöschen der Berufsberechtigung gemäß den §§ 21 Abs. 2 und 30 Abs. 2“, das es seit 2025 so nicht mehr
  gibt: ein weiterer veralteter Verweis, ohne Folge für die Module.
* Der Befund in `site/befunde.md` sagt „zwei Verweise gehen ins Leere“; § 47 Abs 4 Z 1 zeigt auf einen vorhandenen, aber falschen
  Absatz.

## Prüfblatt, Stichprobe

§§ 3a, 40 und 42 als „keine Wirkung“ nachgelesen: für die gerechneten Ergebnisse richtig, mit den Anmerkungen 4.5 und zu § 42. Die
Begründung zu §§ 12a bis 12k („eigener Weg zur Berechtigung“) passt nicht für § 12h, der gerade keine Eintragung verlangt (4.4).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | `spezialisierungenZulaessig`: bei kurzem Curriculum ohne Kenntnisse `nein` (Beispiel ergänzt). |
| 2.2 | `ruht`: eine geltende Maßnahme wird vor dem Altverzicht ausgewertet. Ein Altverzicht ohne Maßnahme bleibt `offen` (er führte zum Erlöschen, Wiedereintragung nicht geprüft). |
| 3.1 | Das reine Telefonat ist jetzt `offen` (`nur_telefon_lesarten`, `frage_nur_telefon`), beide Lesarten stehen im Kopf von `Berufspflichten`. Die Erläuterungen (ErläutRV 2503 BlgNR 27. GP) sagen dazu nichts. |
| 3.2 | Docstring von `eintragungsfaehig` nennt, was nicht mitgeprüft ist. |
| 4.1 bis 4.6 | Docstrings, Lesart zu § 8 Abs 3 und Annahme der Frage zur Eintragung ergänzt. |
| Hinweis Befund | „gehen ins Leere“ in `site/befunde.md` berichtigt. |

## Nachtrag aus der Schlussdurchsicht

* `darfBezeichnung`: Die Beendigung der Berufstätigkeit (§§ 21, 30 Abs 1 seit 2025) hatte kein eigenes Merkmal, das Ergebnis wäre
  „nein“ gewesen. Sie zählt jetzt wie der Verzicht seit 2025 zum Feld `verzichtet`, privat mit Zusatz also `offen`.
* `aufbewahren`: Maßnahmen vor dem 1. 7. 2014 sind `offen`.
* `sperre_fuenf_jahre_plg`: Das Beispiel rechnet jetzt eine Entziehung nach geltendem Recht (2025), nicht eine Streichung nach § 21 alt.
* Unmögliche Eingaben ergaben „ja“ und sind jetzt `offen`: Abschluss vor der Aufnahme (`imRahmen`), Nachweis nach dem Antrag
  (`nachweisFrischGenug`), Tag vor der Maßnahme (`aufbewahren`).
* Die Fragen stehen in Sie-Form, ohne Paragraphen und Namen aus dem Code; die Sätze sind gleich geblieben.
* Zwei Fehlerseiten: `site/fehler/plg-20-29-abs-2-verweis-verzicht.md` und `site/fehler/plg-47-abs-4-z-1-verweis-6-abs-5.md` (kein Issue).
  Gelesen: §§ 20, 21, 29 und 30 am 31. 12. 2024 und heute, §§ 6 und 47 am 1. 7. 2014 und heute, §§ 48 bis 50.
