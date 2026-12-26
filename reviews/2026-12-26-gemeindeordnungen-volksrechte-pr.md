# Review: Mitbestimmen in sechs Gemeindeordnungen (Gesamtdurchsicht vor dem PR, 26. 12. 2026)

Gegenstand: `AustrianLawLean/{OoeGO,NOeGO,KtnAGO,SbgGO,BgldGO,TirGO}/Volksrechte.lean` und `Fragen/GemeindeVolksrechte.lean`.
Verfahren nach `.agents/skills/semantische-pruefung/SKILL.md`: Fragen und Grenzwerte zuerst nur aus Gesetzestext, Fragetext und
Signaturen beantwortet, dann mit den Modellen verglichen. Kein Lean-Lauf; alle Beispiele unten sind von Hand aus den
Definitionen nachgerechnet. Keine Rechtsauskunft.

Die 14 Fragen stimmen im Ergebnis mit dem Wortlaut überein. Kein Fund der Klasse 1.

## Klasse 2: direkter Widerspruch zu Text oder Kopf

### 1. `TirGO.beschwerdeRechtzeitig`: am Samstag nach 17 Uhr sicheres Nein
Zustellung Mittwoch, 2. 9. 2026, dritter Tag Samstag, 5. 9. Die Funktion gibt für Samstag, Minute 1021, `nein`, für Montag,
7. 9., aber `offen` (die Frist kann nach § 33 Abs 2 AVG bis Montag laufen, so auch die Lesart des Projekts). Unter dieser
Verschiebung wäre das Einbringen am Samstagabend rechtzeitig; ein sicheres `nein` gibt es dort nicht. Am Montag nach 17 Uhr
ist es dagegen nach beiden Lesarten verspätet, die Funktion sagt `offen`.
Vorschlag: Die 17-Uhr-Grenze an das Ende der Frist knüpfen: nach Minute 1020 am dritten Tag `nein` nur, wenn dieser Tag ein
Werktag ist, sonst `offen`; am verschobenen letzten Tag nach 1020 `nein`. Beispiel für beide Fälle ergänzen.

### 2. `TirGO.gegenstandZulaessig`: sicheres Ja für individuelle Entscheidungen bis 13. 11. 2026
Vor dem 14. 11. 2026 gibt die Funktion für eine individuelle behördliche Entscheidung `some .ja`. Das Merkblatt für die
Gemeinden Tirols 11/2026 (Amt der Tiroler Landesregierung) beschreibt die Novelle LGBl. Nr. 92/2026 so: ‚Mit der Änderung wird
klargestellt, dass individuelle behördliche Entscheidungen keiner Volksbefragung zugänglich sind.‘ Der alte Wortlaut nennt die
Ausnahme nicht, die amtliche Darstellung hält sie für schon geltend. Eine Übergangsregel wurde nicht gefunden (die
konsolidierte Fassung führt keine; das LGBl selbst ist nicht gelesen).
Vorschlag: bei `einzelentscheidung` und Tag vor dem 14. 11. 2026 `offen`; Satz `einzelentscheidung_seit_november_2026`,
‚Befunde‘ und ‚Geltungsbeginn‘ anpassen und das Merkblatt nennen. Im Kopf auch sagen, welcher Tag mit `stichtag` gemeint ist
(‚Stichtag‘ ist in § 63 Abs 3 TGO der erste Tag der Kundmachung der Ausschreibung, also nach dem Antrag).

### 3. `OoeGO`: Übergang zu LGBl. Nr. 55/2026 wird in drei Funktionen doch entschieden
Der Kopf sagt, für einen vor dem 31. 7. 2026 eingebrachten Antrag seien Fristen, die am oder nach diesem Tag ausgelöst werden
oder enden, `offen`. `zurueckweisungRechtzeitig` und `zurueckziehbar` bekommen den Tag der Einbringung nicht: Ein Antrag vom
20. 7. 2026 mit `ausloeser` 17. 8. bekommt ein sicheres Ergebnis nach neuem Recht (`einsichtZeitraum` ebenso, dort setzt die
Befragung aber erst den Stichtag). `initiativeZulaessig` verneint mit Stichtag ab 31. 7. eine Initiative zur
Befragungsherbeiführung auch dann, wenn sie vorher eingebracht wurde.
Vorschlag: `einbringung` als Eingabe und `uebergang` anwenden, oder den Satz im Kopf auf die Funktionen mit diesem Parameter
beschränken und bei den anderen die Annahme nennen (Antrag ab 31. 7. 2026).

Stand des Übergangsrechts: Weder die konsolidierte GemO noch die Gesamtfassung des Statuts Linz führt einen Artikel zu LGBl.
Nr. 55/2026 (im Statut Linz reichen die Artikel nur bis zur Novelle 2025). Das LGBl (`LGBLA_OB_20260730_55`) wurde nicht gelesen;
es steht auf der RIS-Website, die dem Leser vorbehalten ist. `offen` bleibt richtig, bis es gelesen ist.

## Klasse 3: überzogen oder nicht abgefangen

### 4. `NOeGO.mehrAlsZehnProzent`: § 121 NÖ GemO nicht berücksichtigt
§ 121: ‚Soweit nach den Bestimmungen dieses Gesetzes Berechnungen von Bruchzahlen erforderlich sind, wird eine sich dadurch
ergebene Dezimalzahl, wenn sie 0,5 übersteigt, als ganze Zahl gerechnet‘ (‚in allen Hauptstücken‘). Bei 1.006 Wahlberechtigten
sind 10 % 100,6, also allenfalls 101: ‚mehr als‘ hieße dann ab 102. Das Modell sagt bei 101 sicher `ja` (und damit
`anordnungspflicht`). Vorschlag: `offen`, wo die exakte und die gerundete Rechnung auseinandergehen, oder § 121 als Lesart mit
Gegenlesart im Kopf nennen und am Beispiel zeigen.

### 5. Unmögliche Eingaben geben ein sicheres Ergebnis
* `NOeGO.befragungstagZulaessig true ⟨2026,9,9⟩ ⟨2026,10,24⟩` und `TirGO.befragungstagZulaessig true ⟨2026,9,6⟩ ⟨2026,10,24⟩`
  geben `ja`, obwohl der 24. 10. 2026 ein Samstag ist. Ebenso können in `OoeGO.befragungstagZulaessig` und
  `SbgGO.abstimmungstagZulaessig` die Merker dem Datum widersprechen. Vorschlag: den Sonntag wie in
  `KtnAGO.volksentscheidTerminZulaessig` aus `tag.wochentag` rechnen (Feiertag bleibt Eingabe), bei Widerspruch `offen`.
* `KtnAGO.volksentscheidTerminZulaessig` bejaht einen Stichtag nach dem Abstimmungstag. Vorschlag: `offen`.
* `KtnAGO.beschlussGilt 0 0 0 0` gibt `nein` (Hälfte von null). Vorschlag: `abgegeben = 0` ist `offen`.

## Klasse 4: kleiner

6. Fragen ohne Bundesland (die Seite „Fragen“ ordnet nach Themen, die Frage muss allein stehen):
   `frage_ooe_hundertfuenfzig`, `frage_ooe_amt_geschlossen`, `frage_noe_beharren`, `frage_ktn_petition`,
   `frage_sbg_alte_unterschrift`, `frage_bgld_auskunft`, `frage_tir_kuvert`. Vorschlag: Land in den Fragetext.
7. `OoeGO`, ‚Nicht modelliert‘ `p38/abs11`: Der Grund (‚Stimmzettel und Verweise‘) trägt nicht. Abs 11 enthält dieselbe
   Kuvertregel, die für Tirol als `kuvertStimme` modelliert ist (teils Ja, teils Nein: alle ungültig; gleichlautend: ein
   Stimmzettel). Vorschlag: modellieren oder die Regel als ausgelassen nennen.
8. `KtnAGO`, ‚Geltungsbeginn‘: §§ 60 usw. gelten ‚ab 1. Jänner 2023‘, nur das Volksbegehren kenne die Fassung ab 2018.
   `versammlungsantragTraegt` und `versammlungRechtzeitig` antworten aber ebenfalls ab 1. 12. 2018. Vorschlag: im Kopf nennen.
9. `BgldGO.initiativeEntscheidungRechtzeitig`: § 53 Abs 3 nennt keinen Beginn der Jahresfrist; die Annahme (ab Einbringung)
   steht weder im Doc-Kommentar noch unter ‚Lesarten‘. Vorschlag: nennen, wie bei `TirGO.ausschreibungRechtzeitig`.

## Gegengeprüft

* Die seit den beiden früheren Reviews dazugekommenen Teile: K-AGO §§ 51 bis 54 (Mehrheiten an den Grenzwerten, Lücke bei
  ungültigen Stimmen, Ausschlüsse), Bgld Anzeige und Antrag (§§ 51, 52 GVRG), die Übergangsbestimmung NÖ LGBl. Nr. 23/2022
  (Stichtag vor dem 1. 6. 2022: `none`) und K LGBl. Nr. 104/2022 Art. IV (keine Regel für anhängige Verfahren). Außer
  Fund 1 (Beschwerdefrist) und den oben genannten Punkten ohne Befund.
* Schwellen Oö (18 % mit 50 und 150, 15 % mit 900, 9 % mit 1.400; 2 % mit 25), 5 % (K), 10 % (Sbg), 20 % mit 50, 10 %, 25 %,
  40 % (Bgld), ein Sechstel, zwei Drittel, 10 % (Tirol).
* Stichprobe ‚nicht modelliert‘: Oö § 38 Abs 11 (Fund 7), NÖ § 65 Abs 3 und Sbg § 17 (ohne fehlende Rechenregel mit Zahl oder
  Frist).
* Rechtsprechungsabfrage wiederholt (‚GdO NÖ 1973 §16b‘, VwGH): 1 Treffer, Ra 2026/01/0047, wie im Kopf angegeben.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `TirGO.beschwerdeRechtzeitig`: Die 17-Uhr-Grenze gilt am dritten Tag nur als sicher, wenn er nicht verschoben werden kann, sonst `offen`; am verschobenen letzten Tag nach 17 Uhr `nein`. Beispiele ergänzt. |
| 2 | `TirGO.gegenstandZulaessig`: individuelle Entscheidungen vor dem 14. November 2026 `offen`; Merkblatt (selbst gelesen) im Befund; Bedeutung von `stichtag` genannt. |
| 3 | `OoeGO`: `zurueckweisungRechtzeitig`, `zurueckziehbar`, `einsichtZeitraum` und `initiativeZulaessig` nehmen den Tag der Einbringung; Altanträge sind `offen` bzw. ohne Antwort. |
| 4 | `NOeGO.mehrAlsZehnProzent`: `offen`, wo die Rundung nach § 121 zu einem anderen Ergebnis führt; Lesart und Beispiel. |
| 5 | Der Sonntag wird in NÖ, Tirol, Oberösterreich und Salzburg aus dem Datum gerechnet (Feiertag bleibt Eingabe); Kärnten: Stichtag nach dem Abstimmungstag und null abgegebene Stimmen `offen`. |
| 6 | Die sieben Fragen nennen das Land. |
| 7 | Die Kuvertregel des § 38 Abs 11 Oö. GemO ist als ausgelassen genannt. |
| 8 | Kopf `KtnAGO`: auch die Bürgerversammlung antwortet ab 1. Dezember 2018. |
| 9 | Beginn der Jahresfrist in `BgldGO` als Lesart genannt. |

Das Übergangsrecht zu Oö. LGBl. Nr. 55/2026 und zur Tiroler Novelle LGBl. Nr. 92/2026 bleibt ungelesen; wo es darauf ankommt, ist das
Ergebnis `offen`.
