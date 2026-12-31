# Zweites Review: Kärntner Aufzugsgesetz, Geltung, Verfahren, Personen, Betriebskontrolle, Strafen, 28. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `KtnAG/Geltung.lean`, `Verfahren.lean`, `Personen.lean`,
`Betriebskontrolle.lean`, `Strafen.lean`, die Änderungen in `Betrieb.lean` und `Pruefung.lean` sowie `Fragen/AufzuegeKaernten.lean`.
Zuerst Gesetzestext, Fragen und Grenztage für sich, dann die Modelle. Das erste Review wurde erst danach gelesen; dort schon Behobenes
ist hier nicht wiederholt. Die Gegenbeispiele folgen aus den Definitionen (kein Lean-Lauf). Kein RIS-Abruf. Kein Mensch hat die
rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`KtnAG/Verfahren.lean`, `fahrtreppeWesentlich`: Die Fälle des § 6 Abs 5 fallen weg.**
   § 6 Abs 5 gilt für jede „überwachungsbedürftige Hebeanlage“, also auch für Fahrtreppen und Fahrsteige: „Als wesentliche Änderungen
   gelten insbesondere: … h) die Änderung der Antriebsart“. Abs 6 nennt für Fahrtreppen weitere Fälle, schließt Abs 5 aber nicht aus.
   Die Funktion liest nur Abs 6. Eine Fahrtreppe mit getauschter Antriebsart (oder geänderter Art der Benützung, lit g) und
   `einfluss = .nein` ergibt `nein`. Der Docstring von `Aenderung` (‚keine Fahrtreppe und kein Fahrsteig‘) hat im Text keine Stütze.
   Vorschlag: `fahrtreppeWesentlich` zusätzlich mit `genannterFall` verknüpfen (Parameter `Aenderung`). Wer Abs 6 als abschließende
   Sonderregel liest, führt das als Lesart, und die abweichenden Fälle ergeben `offen`.

2. **`KtnAG/Personen.lean`, `Bewerbung` und `bestellbar`: Die „besondere Befähigung“ fehlt.**
   § 15 Abs 1: „die unter Nachweis ihrer besonderen Befähigung ihre Bestellung schriftlich beantragen und verlässlich sind“. Abs 2 nennt,
   was Bewerber „mindestens“ brauchen, also notwendige Bedingungen. Das Modell gibt beim Erreichen des Minimums `ja`; die besondere
   Befähigung ist weder Eingabe noch Annahme.
   Vorschlag: Feld `besondereBefaehigung : Wertung` in `bestellbar` verknüpfen. Wer sie durch Abs 2 als erfüllt ansieht, weist das als
   Lesart aus und gibt ohne Weiteres `offen`. Die Antwort zur HTL-Frage nennt die Voraussetzung mit.

3. **`KtnAG/Personen.lean`, `waerterDarfTaetigSein`: Altbestellte Wärter.**
   Art II Abs 3 LGBl. Nr. 47/2011: „Aufzugsprüfer und Aufzugswärter, die nach den vor dem Inkrafttreten dieses Gesetzes geltenden
   Bestimmungen bestellt wurden, gelten als Aufzugsprüfer und Hebeanlagenwärter im Sinne dieses Gesetzes“ (ebenso § 18 Abs 3).
   `waerterDarfTaetigSein ⟨2027,1,1⟩ false false` gibt `some false`, auch für einen solchen Wärter ohne Eintragung nach § 12 Abs 2.
   Der Kopf von `Personen` sagt ‚gelten weiter‘, die Funktion liest es nicht. Selten, aber das „nein“ ist nicht gedeckt.
   Vorschlag: Eingabe `altbestellt` (dann nicht an der Eintragung scheitern, sondern `some true` oder `offen`); in `Strafen` beim
   Verstoß `waerterOhneEintragung` und bei `giltAlsBestellt` (Altprüfer) die Annahme nennen.

## Klasse 2: irreführend

4. **`Fragen/AufzuegeKaernten.lean`, `frage_htl_als_pruefer`: Der Satz beweist nicht die Antwort.**
   Die Antwort beginnt mit ‚Offen‘. Bewiesen wird `bestellbar … musterBewerbung = .ja` (alle Wertungen `ja`) und `.nein` bei 35 Monaten.
   Kein Teil ergibt `offen`.
   Vorschlag: `bestellbar ⟨2027,1,1⟩ { musterBewerbung with zusammenhang := .offen, verlaesslich := .offen } = .offen` als erste
   Aussage.

5. **`Fragen`, `frage_zeugnis_nicht_hinterlegt`, und `Verfahren.inbetriebnahmeZulaessig`: Umbau ohne wesentliche Änderung.**
   § 7 Abs 1 verlangt die Abnahmeprüfung nur „vor der erstmaligen Inbetriebnahme, nach wesentlichen Änderungen“. Die Frage sagt nur
   ‚Nach dem Umbau‘ und antwortet ohne Bedingung ‚Nein‘. Die Funktion hat anders als `betriebOhneZeugnis` keine Eingabe
   `neuOderGeaendert` und gibt für eine unveränderte Altanlage ohne Zeugnis `some false`; nur der Docstring beschränkt sie.
   Vorschlag: Eingabe `neuOderGeaendert` (sonst `none`), oder wenigstens in Frage und Antwort ‚wesentlicher Umbau‘.

6. **`Betriebskontrolle.lean`, Abschnitt Befunde (Zeilen 48/49): Der genannte Satz trägt die Aussage nicht.**
   ‚muss ein Aufzug … an jedem Betriebstag kontrolliert werden, ein Güteraufzug spätestens alle sieben Tage
   (`ausstattung_nur_bei_aufzuegen`)‘. Der Satz sagt nur, dass die Ausstattung bei anderen Arten nichts ändert. Keine der beiden Aussagen
   folgt aus ihm (der zweite Teil von Fund 7 des ersten Reviews ist noch offen).
   Vorschlag: zwei Sätze `abstand … .aufzug musterOhne = some .jedenBetriebstag` und
   `abstand … .gueteraufzug a = some .laengstensWoechentlich` (mit Fassungshypothese) nennen.

## Klasse 3: Lücke oder kleiner

7. **`Verfahren.abnahmeDurch`, privater Treppenschrägaufzug.** § 7 Abs 1 knüpft an den „mit der Vorprüfung befassten Aufzugsprüfer“.
   § 6 gilt hier nicht (§ 1 Abs 4), § 7 nur sinngemäß. `abnahmeDurch … false .nein` sagt `nein` für jeden Prüfer, obwohl es keinen
   Vorprüfer geben muss. Vorschlag: Eingabe `vorpruefungStattgefunden` (ohne sie `ja` oder `offen`) oder Annahme im Docstring.
8. **`Personen.unternehmenBeauftragbar`, § 13 Abs 2.** Das Leitsystem hat „den in § 14 Abs. 2 HBV 2009 angeführten Voraussetzungen zu
   entsprechen“: Bescheinigung einer akkreditierten Prüfstelle, neue Prüfung nach jeder Änderung und längstens nach fünf Jahren. Das steht
   unter ‚Nicht modelliert‘, das `ja` der Funktion hängt aber davon ab. Vorschlag: `fernueberwachung` als ‚Leitsystem, das § 14 Abs 2
   HBV entspricht‘ beschreiben oder eine Eingabe dafür.
9. **`Verfahren.verbesserungBeiUmbau`, § 15b Satz 2.** „§ 23 Abs. 2 HBV 2009 ist sinngemäß anzuwenden“ (Ausnahme: bei technischer
   Inkompatibilität Ersatzbauteile ohne CE mit Zustimmung der Prüf- und Inspektionsstelle, im Aufzugsbuch zu vermerken). Die Ausnahme ist
   weder modelliert noch unter ‚Nicht modelliert‘ genannt, auch nicht im Prüfblatt.
10. **`Betriebskontrolle.bremsfangGrundsatz`, unmögliche Eingabe.** Eine Hebeeinrichtung für Personen fährt nach § 2 lit b höchstens
    0,15 m/s. Das Beispiel `.hebeeinrichtungFuerPersonen true true 61 = some true` legt trotzdem ein Ergebnis fest. Vorschlag: `none`
    für diese Kombination, Beispiel streichen.
11. **Übergang für Altanlagen.** § 18 Abs 1 und Art II Abs 2 LGBl. Nr. 47/2011: Die Behörde „hat“ bei alten Bewilligungen die Behebung
    von Mängeln und eine Verbesserung der Sicherheit vorzuschreiben, „soweit dies im Hinblick auf“ § 5 erforderlich ist. Das ist eine
    Rechtsfolge mit Eingaben und nicht nur ein Kopfvermerk. Vorschlag: kleine Funktion wie `behebungsauftrag`.

## Klasse 4: Prosa

12. `Verfahren.untersagung_auch_ohne_gefahr`, Docstring: ‚Wird die Anlage ohne Zeugnis betrieben‘. Der Satz setzt
    `neuOderGeaendert = true` fest ein; das gehört in den Docstring.
13. `Verfahren`, Befunde: ‚Zwei Erhöhungen um je 6 % sind zusammen wesentlich (`zwei_kleine_erhoehungen`)‘. Der Satz handelt nur von
    `mehrAls10Prozent`, nicht von `wesentlich`, und ‚jede für sich nicht wesentlich‘ hängt zusätzlich an der Wertung.
14. `Verfahren.PrueferPflichten.behoerdeVerstaendigen`: ‚schriftlich (Abs 4) bzw. unverzüglich (Abs 7)‘. Abs 4 verlangt
    „unverzüglich schriftlich“.
15. `Betriebskontrolle`, ‚Nicht modelliert‘: § 16 Abs 3 HBV ist kein ‚technischer Grundsatz ohne Schwelle‘, sondern eine Vermutung
    (Normen erfüllt, also ausreichend) samt Entfall von Anzeige- und Genehmigungspflicht.
16. Modultabellen und Befunde führen Sätze als Schlüsselsätze, die nur eine Definition entfalten (`ohne_zeugnis_nie_betrieb`,
    `ohne_fernueberwachung_kein_unternehmen`, `behebungsfrist_keine_eigene_strafe`, `voll_ausgestattet_quartalsweise`,
    `hubtisch_nur_gueter_nie`), ohne sie als ‚ausgewiesen‘ zu kennzeichnen (AGENTS.md, Namen und Befunde).
17. Köpfe, ‚Rechtsprechung‘: ‚ohne Datumsgrenze‘. Die gespeicherte LVwG-Abfrage läuft ab 1. 1. 2014 (für LVwG ohne Folge).

## Gesetzestext gegen Prüfblatt (drei Stellen ‚ohne Wirkung‘ oder nicht modelliert)

* **§ 15a:** reine Verordnungsermächtigung; ihre Folgen stehen in `Sicherheitspruefung`, § 10 Abs 2 lit c und `Strafen`. Bestätigt.
* **§ 6 Abs 2** (CE-Kennzeichnung und Konformitätserklärung „erfüllen die Erfordernisse gemäß § 5“): Vermutung mit Wirkung, nicht
  modelliert, aber ausgewiesen. Sie ersetzt weder Vor- noch Abnahmeprüfung; keine falsche Antwort gefunden.
* **§ 18 Abs 1 und 3, Art II Abs 2 und 3 LGBl. Nr. 47/2011:** ‚Köpfe (Übergang)‘ reicht nicht (Funde 3 und 11).

## Rechtsprechung

In den gespeicherten Seiten habe ich keine Entscheidung zu §§ 1 bis 16 K-AG gefunden, die eine Lesart, ein „nein“ oder ein „offen“ berührt.

* Die zehn gespeicherten Entscheidungstexte des LVwG Kärnten (`R3a` bis `R3j`, KLVwG-2490-2491/23/2024 bis KLVwG-482-483/20/2021)
  nennen keinen Paragraphen des K-AG; das Aufzugsgesetz kommt nur im Titel der Novelle LGBl. Nr. 48/2021 vor.
* **Nicht beurteilbar:** KLVwG-4/22/2016 (einziger Kärntner Treffer unter den 27 der LVwG-Liste ‚K-AG‘; kein Text, Stichworte zu einem
  Bauverfahren). Von den übrigen 26 (andere Länder) liegen nur Listeneinträge vor.
* **Nicht beurteilbar:** die 76 VwGH-Treffer (nur Liste mit Datum und teils abgeschnittenem Index; ein Index ‚Aufzug Kärnten‘ ist nicht
  sichtbar) und die drei VfGH-Treffer (Stichworte sachfremd).
* **Nicht beurteilbar:** die weiteren Einträge der Liste ‚Aufzugsgesetz‘ ohne gespeicherten Text (darunter KLVwG-771/5/2021, 2097/2/2020,
  792/21/2020). Die im Kopf genannte Abfrage ‚Aufzugsgesetz UND Kärnten‘ (14 Treffer) habe ich unter den gespeicherten Seiten nicht
  gefunden.
* VGW-011/030/33336/2014 (Aufzugsprüfer, Verständigungspflicht) und die OÖ- und Wiener VwGH-Texte betreffen anderes Landesrecht.

## Ohne Befund

* §§ 1 und 2 (Ausnahmen mit Gegenausnahmen, 15 cm/s, Güter-Hubtisch, Güteraufzugsarten), Liste des § 1 Abs 4, §§ 3 und 4 für §§ 15, 16.
* § 6 Abs 1, 3, 4, 7; Schwellen des Abs 5 (250 mm, 10 %, 50 mm); § 7 Abs 2 bis 4; § 9 Abs 2 Satz 3 und Abs 3.
* § 12 Abs 4, § 13 Abs 1 und 3, § 14 Abs 2, § 15 Abs 2 (18, 24, 36 Monate), Abs 3, 5 und 10 (1. 3. 2029 nein, 2. 3. 2029 ja).
* § 16 Abs 1 und 2: Adressaten, Verweisstellen und Stufen.
* § 7 HBV (Abstände, 14. 5. 2027 `ja`, 18. 5. `offen`, 19. 5. `nein`), § 11a Abs 4 und 5.
* Fragen zu Treppenlift, Antriebsart, Leitsystem und Strafhöhe. Die neuen ‚…‘-Zitate stehen im Gesetzes- bzw. HBV-Text.

## Erledigung

| Nr. | Was getan |
| --- | --- |
| 1 | `fahrtreppeWesentlich` nimmt die Fälle des § 6 Abs 5 mit (Parameter `sonst`), Beispiel mit geänderter Antriebsart. |
| 2 | Feld `Bewerbung.besondereBefaehigung` (Wertung), in `bestellbar` verknüpft, Antwort der HTL-Frage nennt es. |
| 3 | `waerterDarfTaetigSein` mit `altbestellt`: ohne Eintragung und ohne Streichung `none`; Hinweis bei `Strafen.Verstoss`. |
| 4 | `frage_htl_als_pruefer` beweist zuerst den offenen Fall. |
| 5 | `inbetriebnahmeZulaessig` mit `neuOderGeaendert` (sonst `none`), Frage spricht vom wesentlichen Umbau. |
| 6 | Neue Sätze `ohne_ausstattung_taeglich` und `gueteraufzug_woechentlich`, im Befund genannt. |
| 7 | `abnahmeDurch` mit `vorpruefung`; ohne Vorprüfung `offen`. |
| 8 | Lesart im Docstring: `fernueberwachung` meint ein Leitsystem, das § 14 Abs 2 HBV 2009 entspricht. |
| 9 | Ausnahme des § 23 Abs 2 HBV 2009 im Docstring und unter „Nicht modelliert“. |
| 10 | `bremsfangGrundsatz`: Hebeeinrichtung über 15 cm/s ergibt `none`. |
| 11 | Nicht modelliert, jetzt unter „Nicht modelliert“ ausgewiesen (Vorschreibung bei Altbewilligungen). |
| 12 bis 15 | Docstrings, Befund und „Nicht modelliert“ berichtigt. |
| 16 | Sätze, die eine Definition entfalten, als ausgewiesen gekennzeichnet und aus den Modultabellen genommen (`hubtisch_nur_gueter_nie` bleibt: er gilt für jede Anlage dieser Art mit allen übrigen Angaben). |
| 17 | Köpfe: „LVwG ab 1. Jänner 2014“. |
| Rechtsprechung | Die Abfrage nach dem Normfeld steht noch aus; die Trefferlisten sind nicht gelesen. |
