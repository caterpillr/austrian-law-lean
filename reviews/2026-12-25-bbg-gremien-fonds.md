# Semantisches Review vom 25. Dezember 2026: BBG, Beirat, Behindertenanwalt, Monitoringausschuss

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

Die Hälfte zu den §§ 8 bis 13e, 13g bis 13l, 54 und 55 BBG: `AustrianLawLean/BBG/Beirat.lean`, `Behindertenanwalt.lean`, `Monitoring.lean`,
die zugehörigen Fragen in `AustrianLawLean/Fragen/Behindertengremien.lean` und die entsprechenden Zeilen des Prüfblatts.

## Prüfumfang

* Zuerst Gesetzestext (Fassung 25. 12. 2026), Fragentexte und Signaturen gelesen und eigene Antworten samt Grenztagen notiert, dann mit dem
  Modell verglichen.
* Frühere Fassungen § 9 (`NOR40215256`), § 12 (`NOR40100642`), § 13d (`NOR40205183`), § 13j (`NOR40198317`) gelesen.
* Lean-Gegenproben (`#eval`) für 1.1 bis 1.3, 3.1, 3.3, 3.5 und die Grenztage.
* Prüfblatt: drei Zeilen ‚no effect‘ nachgelesen (§§ 13a/13b; § 13; §§ 24, 29 bis 31). Kein Einfluss auf eine modellierte Antwort gefunden.
  § 13b enthält allerdings eigene Rechtsfolgen (Auskunftspflicht, Haftungsausschluss, Klagerecht); sie sind nur nicht modelliert.
* Rechtsprechung: `BBG §13c` (Justiz) wiederholt: 0 Treffer, wie angegeben. Zusätzlich `BBG §10` (Vwgh): 0 Treffer.

Die Antworten der Fragen zu diesen Bestimmungen (Schweiz, halbe Stunde, Weiterführung, Altersgrenze, Abwahl, neue Periode) stimmen mit den
eigenen überein.

**Funde: Klasse 1: 4, Klasse 2: 2, Klasse 3: 8, Klasse 4: 3.**

## Klasse 1: falsche Ergebnisse

**1.1 § 55 Abs 7 Satz 2: Stellvertretung auf unbestimmte Zeit endet einen Tag zu spät**
`Behindertenanwalt.lean`, `stellvertretungEnde`. „Bei Bestellungen auf unbestimmte Zeit beginnt die Funktionsperiode mit Inkrafttreten des
BGBl. I Nr. 98/2024.“ Die Periode beginnt mit dem 19. 7. 2024, dieser Tag zählt mit; fünf Jahre enden mit Ablauf des 18. 7. 2029. Das Modell
(und das Prüfblatt) liefert den 19. 7. 2029. Verwandt: `periodeEnde` (Anwalt und Beirat) und `beendet` setzen bei Bestellungen den Jahrestag
als letzten Tag im Amt (`anwalt_ohne_weiterfuehrung`: am 1. 10. 2029 `nein`). Ob der Jahrestag noch zählt, ist offen; die Zählweise steht nur
beim Anwalt als Annahme, und ein Satz legt das Ergebnis fest. Daran hängt auch, ob eine am 19. 7. 2020 begonnene Periode noch „lief“ (fünf
statt vier Jahre).

**1.2 Anwalt, Bestellung nach alter Fassung: die angerechnete Weiterführung fehlt**
`Behindertenanwalt.lean`, `periodeEnde`. Alte Fassung § 13d Abs 1: „Die Zeit der Weiterführung der Geschäfte durch den amtierenden
Behindertenanwalt zählt auf die Funktionsperiode des neu bestellten Behindertenanwalts.“ Vorgänger-Periode bis 10. 1. 2022, Nachfolger
bestellt am 1. 7. 2022: Seine Periode läuft ab dem 10. 1. 2022, mit § 55 Abs 7 also bis Jänner 2027. `periodeEnde ⟨2022, 7, 1⟩` = 1. 7. 2027;
`beendet` sagt im ersten Halbjahr 2027 `nein`. Entweder den Beginn der Periode statt des Bestellungstags als Eingabe nehmen (mit Doc-Kommentar)
oder die Anrechnung als zweite Eingabe führen.

**1.3 § 13j Abs 4: Abwahl ohne eine einzige Stimme ist „offen“**
`Monitoring.lean`, `abgewaehlt`. `abgewaehlt 0 0 7` = `offen` (weil `2 * 0 ≤ 3 * 0`). Ohne abgegebene Ja-Stimme gibt es unter keiner Lesart
eine Zweidrittelmehrheit. Nebenbei wird `dafuer > abgegeben` nicht abgefangen.

**1.4 § 13c: `bestellbar` sagt `ja` ohne Gutachten und ohne Ausschreibung**
`Behindertenanwalt.lean`, `Bewerbung`, `bestellbar`. Der Doc-Kommentar sagt, eine Bestellung setze „Hearing, Gutachten und Anhörung“ voraus;
ein Feld für das Gutachten (Abs 7 Satz 6, Abs 8) gibt es nicht, ebenso wenig für die Ausschreibung (Abs 4, „hat … vor Bestellung …
auszuschreiben“). `bestellbar ⟨2026, 1, 1⟩ ⟨.ja, true, true⟩` = `some .ja`. Umgekehrt ergibt fehlendes Hearing oder fehlende Anhörung `nein`
(`ohne_anhoerung_nie`), obwohl der Text dafür keine Rechtsfolge nennt; nur Abs 5 („kann nur bestellt werden“) ist ein ausdrücklicher
Ausschluss. Die Folge eines Verfahrensmangels gehört als offen oder als ausgewiesene Lesart geführt.

## Klasse 2: Prosa sagt mehr als das Modell

**2.1 § 13e Abs 1 Satz 1: „Bediensteten seines Ressorts“ fehlt trotz `@key`**
`stellvertretungEnde` trägt `@key p13e/abs1/satz1`, bildet aber nur die fünf Jahre ab. Die Voraussetzung, dass die Stellvertretung eine
bedienstete Person des Ressorts ist, kommt weder als Eingabe noch als Annahme noch unter ‚Nicht modelliert‘ vor.

**2.2 § 13e Abs 4: Verweis mit eigener Rechtsfolge als „nicht modelliert“ abgetan**
Abs 4 erstreckt auch § 13c Abs 5 (volle Handlungsfähigkeit), Abs 6 (Vorzug) und Abs 12 auf die Stellvertretung und gibt dem Anwalt einen
Sitz in der Kommission. Der Grund in `p13e/abs4` (‚Aufgaben, Ausschreibung ressortintern‘) deckt das nicht.

## Klasse 3: kleiner

**3.1 Weiterbestellung wirkt ewig.** `beendet` mit `weiterbestellt := true` sagt auch am 1. 1. 2040 `nein`, obwohl die zweite Periode 2034
endet. Das Feld sollte das neue Periodenende tragen.

**3.2 Alte Weiterführung des Anwalts.** Eine vor dem 19. 7. 2024 abgelaufene Vierjahresperiode, in der der Anwalt nach alter Fassung die
Geschäfte noch weiterführte, ergibt ab 19. 7. 2024 `ja` (beendet). § 55 Abs 7 sagt dazu nichts; die Lesart ist nicht genannt.

**3.3 Unmögliche Kürzung.** `mitgliederzahl ⟨2026, 1, 1⟩ 5 13 49` = `some 0`; Vorsitz, Anwalt und Monitoringvorsitz haben kein
Vorschlagsrecht und können nicht wegfallen. Außerdem bleibt offen und ungenannt, ob Z 7 (‚entsprechend der Anzahl‘) mitschrumpft, wenn
Ministerien nicht vorschlagen.

**3.4 § 13c Abs 11: Randtage als sicheres `Bool`.** `veroeffentlichungZulaessig` entscheidet, ob Erscheinungs- und Entfernungstag mitzählen
(2. 3. bis 1. 4.: `false`, obwohl bei voller Zählung beider Tage ein Monat erreicht ist). Die Zählweise steht nicht unter den Annahmen.

**3.5 § 13d Abs 2.** Zwei Enthebungsgründe mit „hat … zu entheben“ sind modellierbar wie beim Beirat und Monitoringausschuss, werden aber
nur als Eingabe `enthoben` geführt.

**3.6 § 8 Abs 3.** Anhörungspflicht (Satz 1) und Frist für die erste Einladung zur Kommission (sechs Monate) sind weder modelliert noch unter
‚Nicht modelliert‘ aufgeführt; das Prüfblatt führt § 8 als modelliert, `Beirat.lean` nennt § 8 nicht in der Fassungszeile.

**3.7 `gewaehlt`, `vorsitzGewaehlt`.** Die Lesart der einfachen Mehrheit ist genannt, aber fest als `Bool` verdrahtet und ohne Satz, der den
Unterschied zur Gegenlesart an einem Beispiel zeigt.

**3.8 `enthebungZulaessig`.** Wie in 1.4: „ist anzuhören“ ohne genannte Rechtsfolge ergibt ein festes `nein`; der Name sollte sagen, dass nur
die Verfahrensvoraussetzung geprüft wird, oder die Folge offen bleiben.

## Klasse 4: Formulierung und Belege

**4.1** `frage_altersgrenze` fragt nach dem 31. Mai 2026, der Satz prüft den 30. Juni. Das Band zeigen erst 31. 5. (`nein`), 1. 6. (`offen`)
und 1. 7. (`ja`). `frage_weiterfuehrung` sagt „die Stellvertretung und die Gremien“, belegt ist nur die Stellvertretung.

**4.2** Prüfblatt, Abschnitt 2: Die Zweimonatsfrist steht in § 10 Abs 4, nicht in § 9 Abs 2.

**4.3** Abschnitt ‚Rechtsprechung‘ in `Behindertenanwalt.lean` und `Beirat.lean`: §§ 13d, 13e, 8a und 10 bis 12 nicht abgefragt (beim Beirat
offengelegt, beim Anwalt nicht).

## Hinweis an die andere Hälfte

`frage_falscher_traeger` antwortet ‚am selben Tag eingebracht‘; § 4 Abs 2 sagt nur, der Antrag gelte beim zuständigen Träger als eingebracht.

## Erledigung

| Nr | Was geschah |
|---|---|
| 1.1 | `stellvertretungEnde`: bei unbestimmter Altbestellung Ende mit dem 18. 7. 2029. `beendet` sagt am Jahrestag `offen`; eine am Jahrestag 19. 7. 2024 auslaufende Periode ist bei `periodeEnde` (Anwalt, Beirat) `none`. |
| 1.2 | `periodeEnde` (Anwalt) nimmt den Beginn der Periode; bei Weiterführung nach alter Fassung ist das der Ablauf der Vorgängerperiode (Doc-Kommentar). |
| 1.3 | `abgewaehlt`: ohne Ja-Stimme `nein`, unmögliche Zahlen `none`. |
| 1.4, 3.8 | `bestellbar` führt Ausschreibung und Gutachten; fehlende Verfahrensschritte ergeben `offen`, nur fehlende Handlungsfähigkeit `nein`. `enthebungZulaessig` ohne Anhörung höchstens `offen`. |
| 2.1, 2.2 | Neu `stellvertretungBestellbar` (Ressort, Handlungsfähigkeit); der Grund zu § 13e Abs 4 nennt, was nicht eigens modelliert ist. |
| 3.1, 3.2 | Weiterbestellung trägt ihr Ende; vor der Novelle abgelaufene Perioden sind `offen`. |
| 3.3 | `mitgliederzahl` gibt `none`, wenn mehr fehlen sollen, als vorschlagsabhängig sind. |
| 3.4 | `veroeffentlichungZulaessig` ist an den Randtagen `offen`. |
| 3.5, 3.6 | Neu `mussEnthoben` (§ 13d Abs 2); § 8 Abs 3 unter „Nicht modelliert“. |
| 3.7 | Unverändert: Die Lesart ist genannt; § 13k Abs 3 rechnet Beschlüsse ebenso nach abgegebenen Stimmen. |
| 4.1, 4.2 | Fragen und Prüfblatt berichtigt. |
| 4.3 | Im Kopf des Behindertenanwalts ist vermerkt, dass §§ 13d und 13e nicht abgefragt wurden. |
