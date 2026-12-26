# Review: Förderung, Gemeindebeiträge und Aufnahme an Musikschulen (NÖ, Kärnten, OÖ, Tirol)

Keine Rechtsauskunft. Siehe README.

## Gegenstand

* `AustrianLawLean/NOeMSchG/Foerderung.lean`, `AustrianLawLean/NOeMSchG/Foerderung2027.lean`, `AustrianLawLean/NOeMSchG/Statut.lean`
* `AustrianLawLean/KtnMSchG/Finanzierung.lean`
* `AustrianLawLean/OoeMSchG/Foerderung.lean`
* `AustrianLawLean/TirMSchG/Foerderung.lean`
* `AustrianLawLean/Fragen/MusikschulenFoerderung.lean`

## Methode

Zuerst die Gesetzestexte gelesen (Gesamttexte mit Stand 23. Dezember 2026, NÖ §§ 12, 13, 15 in der Fassung ab 1. Jänner 2027, ältere
Fassungen von NÖ §§ 5, 8 und K-MSchG § 9) und die Fragen ohne die Antworten beantwortet, dann die Module dagegen gehalten. Die
Punktetabelle des § 13 Abs 3 Z 2 NÖ MSchG (bis 2026) wurde Zeile für Zeile verglichen: alle 19 Zeilen mal vier Gruppen stimmen. Die
Staffel des § 13 Abs 2 stimmt an allen Grenzen. Die Wochentage der Fristbeispiele stimmen. Kein Build. Eine Abfrage der Rechtsprechung
wiederholt (Lvwg, „Musikschule Förderung Wochenstunden“): 7 Treffer zur Pflichtschulerhaltung (Steiermark, NÖ), keiner einschlägig;
„Musikschulstatut“ (Lvwg): 0. Keine Funde der Klasse 1.

## Funde

### Klasse 2: sachliche Widersprüche

**1. OÖ: Der Ausschluss wegen einer Landesmusikschule verliert seine zeitliche Voraussetzung.**
`OoeMSchG/Foerderung.lean`, `Schule.landesmusikschuleInGemeinde`, `grundvoraussetzungen`, `## Befunde`; Frage `ooeLandesschuleFrage`.
§ 8 Abs 2: „Eine Förderung ist ausgeschlossen, wenn eine Musikschule in einer Gemeinde errichtet wird, in deren Gebiet bereits eine
Landesmusikschule besteht.“ Ausgeschlossen ist die Schule, die errichtet wird, während schon eine Landesmusikschule besteht. Eine ältere
Gemeindemusikschule, neben der später eine Landesmusikschule entsteht, erfasst der Wortlaut nicht. Das Modell verneint auch diesen Fall
(„Wo eine Landesmusikschule besteht, ist die Förderung ausgeschlossen“; Frage „wenn es … schon eine gibt“: „Nein.“).
Vorschlag: Eingabe „bei Errichtung der Musikschule bestand bereits eine Landesmusikschule“. Den späteren Fall als offene Lesart führen
(§ 12 Abs 1 lit a verweist auf die Voraussetzungen des § 8). Frage und Befund anpassen. § 8 Abs 3 (Zweigstellen sinngemäß) nennen.

**2. NÖ: „Nein“ für 25-Jährige übergeht den Gruppenunterricht.**
`Fragen/MusikschulenFoerderung.lean`, `noeAlterFrage`; `NOeMSchG/Foerderung2027.lean`, `hauptfachGefoerdert`.
§ 12 Abs 2: „… bis zum vollendeten 24. Lebensjahr (…), sowie Hauptfach- und Ergänzungsfachunterricht in Gruppen, wenn der überwiegende
Teil der teilnehmenden Kinder und Jugendlichen zum Stichtag das 24. Lebensjahr noch nicht vollendet hat.“ Eine 25-jährige Person im
Hauptfach in einer Gruppe mit überwiegend Jüngeren wird mitgefördert. Die Antwort „Nein“ gilt nur für den Unterricht außerhalb solcher
Gruppen.
Vorschlag: Frage und Docstring auf Einzelunterricht einschränken oder die Unterrichtsform als Eingabe führen und mit
`gruppeGefoerdert` verbinden.

**3. NÖ: „Seit September 2026 genügt eine Anmeldung ohne Schriftform“ ist ein Umkehrschluss.**
`NOeMSchG/Statut.lean`, `aufnahme`, `seit_september_2026_ohne_schriftform`, `## Befunde`.
§ 5 Abs 2 verlangt „entsprechender Anmeldung“, § 5 Abs 3: „Nähere Bestimmungen über Zugang, Aufnahme, Anmeldung und Ausschluss sind im
Musikschulstatut zu treffen.“ Das Gesetz schreibt die Schriftform nicht mehr vor; das Statut kann sie verlangen.
`aufnahme ⟨2026,9,1⟩ true .ja true false = some .ja` sagt mehr als der Text.
Vorschlag: Eingabe „Anmeldung entspricht dem Statut“. Befund: „Das Gesetz selbst verlangt keine Schriftform mehr.“

**4. NÖ: Der Kopf verspricht `none` vor 2027, der Code liefert Antworten.**
`NOeMSchG/Foerderung2027.lean`, `## Geltungsbeginn`: „Die Funktionen mit Förderjahr oder Stichtag antworten erst ab 2027, davor `none`.“
`neueFassungGilt` wird nirgends verwendet, `hauptfachGefoerdert g 2020` gibt `.ja` oder `.nein`, `uebergang 2026 …` gibt
`.nichtGeregelt`.
Vorschlag: Satz berichtigen oder die Schranke einbauen. Beim Stichtag beachten: Für Jänner bis August 2027 zählt das Schuljahr, das 2026
begonnen hat.

### Klasse 3: überzogen oder nicht mitbewiesen

**5. Tirol: `kein_rechtsanspruch` beweist nichts über das Modell.**
`TirMSchG/Foerderung.lean`. Der Schluss `e = .unzulaessig ∨ e = .ermessen` gilt für jeden Wert des Typs, weil er nur diese zwei
Konstruktoren hat; die Hypothese `h` wird nicht gebraucht, und keine Änderung an `foerderfaehigkeit` kann den Satz brechen. Er steht als
Schlüsselsatz in der Modultabelle und im Befund zu § 13 Abs 2.
Vorschlag: `inKraft t = true → erfuellt v = true → foerderfaehigkeit t v = some .ermessen`, dazu der Satz für `erfuellt v = false`; im
Docstring sagen, dass der fehlende Anspruch im Ergebnistyp steckt.

**6. NÖ: `foerderung_hoechstens_45` beweist keine 45 %.**
`NOeMSchG/Foerderung2027.lean`. Der Satz zeigt `p ≤ 15` (die Eingabeschranke), nicht `b ≤ k * 45 / 100`. Name, Docstring und Befund
behaupten die Schranke für den Betrag.
Vorschlag: Schluss `b ≤ (k : Rat) * 45 / 100` beweisen.

**7. NÖ: § 15 Abs 5 bleibt in der neuen Fassung und widerspricht zwei Ausgängen.**
`Foerderung2027.lean`, `uebergang`, `Uebergang.nichtGeregelt`, `## Befunde`; `Foerderung.lean`; Frage `noeBasisFrage`.
§ 15 Abs 5: Eine am 30. Oktober 2005 mit 80 bis 99,9 Wochenstunden angeführte Musikschule „erhält im jeweiligen Förderjahr 100 % der im
Förderjahr 2006 ausbezahlten Förderung“ (bei gleichem Umfang, gleicher Qualität und Voraussetzungen des III. Abschnitts); ist sie später
mit mindestens 100 Wochenstunden angeführt, „erhält [sie] eine Förderung nach dem III. Abschnitt“.
* `uebergang 2027 999 …` sagt „Der Text nennt für diesen Fall keinen Betrag“; für den Altfall nennt Abs 5 einen.
* Für den zweiten Satz liefert das Modell bei 100 bis 249,9 Wochenstunden `genau 80 %`, obwohl Abs 5 auf den III. Abschnitt verweist.
  Das Verhältnis zu Abs 7 ist offen.
* „bekommen im Übergang nie mehr als 100 % der Förderung 2026“ gilt nur für die Abs 7 und 8; Bezugsjahr des Abs 5 ist 2006.
* `Foerderung.lean` nennt § 15 Abs 1 bis 5a unter „Nicht modelliert“ nicht, obwohl Abs 4, 5 und 5a (MK1 bis MK3 der Verträge nach dem
  Gemeinde-Bedienstetengesetz 2025) die Förderung 2015 bis 2026 ändern.
* Die Antwort zu 90 Wochenstunden stimmt für die Basisförderung; ein Altfall nach Abs 5 erhält trotzdem den Gesamtbetrag von 2006.
Vorschlag: Eingabe „2005 mit 80 bis 99,9 Wochenstunden angeführt“ (Ausgang `genau` auf Basis 2006 bzw. `offen`), sonst die Annahme
„kein Altfall nach Abs 5“ in Docstring, Befund und Frage.

**8. NÖ: „offen“ für 2027 bei fehlendem Umfang und fehlender Qualität kann es nicht geben.**
`Foerderung2027.lean`, `mitQualitaet`, `uebergangAndererErhalter` und die Beispiele.
Verglichen wird „am 30. Oktober des dem Förderjahr vorangehenden Jahres … wie am 30. Oktober 2026“. Für das Förderjahr 2027 ist das
derselbe Tag, die Bedingung ist also immer erfüllt. `uebergang 2027 1000 false false … = .offen` und das `nichtGeregelt` für andere
Erhalter 2027 beschreiben unmögliche Eingaben.
Vorschlag: Für 2027 `qualitaet` nicht lesen (immer `genau`), die Lesart auf 2028 beschränken.

**9. NÖ: Voraussetzungen der Förderung fehlen.**
`Foerderung2027.lean`, `foerderungCent`; `Foerderung.lean`, `basisfoerderungCent`.
§ 12 Abs 1 („die diesem Gesetz entsprechen und die im NÖ Musikschulplan vorgesehen sind“) ist in keiner der beiden Fassungen Eingabe oder
ausgewiesene Annahme. § 12 Abs 9 („Die Förderung setzt voraus, dass sich … bereit erklärt …“) ist ab 2027 zitiert, aber keine Eingabe;
modelliert ist nur der Vorrang (`aufnahmeRang`). Die alte Fassung führt die Bereitschaft als `aufnahmebereit`.
Vorschlag: Eingaben ergänzen oder die Annahmen nennen.

**10. Kärnten: „§ 12 Abs 3 gilt sinngemäß“ fehlt.**
`KtnMSchG/Finanzierung.lean`, `aufnahme`, `beitragFuerBegonneneSchuljahre`, Modulkopf.
§ 9 Abs 7 Satz 2: „Der Beitrag ist für jedes vom Schüler begonnene Schuljahr zu berechnen; § 12 Abs 3 gilt sinngemäß.“ Damit kann der
Beitrag ermäßigt oder erlassen werden und ist bei Abbruch aus berücksichtigungswürdigen Gründen anteilig zurückzuerstatten. Das Modell
rechnet stets volle Jahre und verweigert ohne Leistung die Aufnahme, auch wenn der Beitrag erlassen wäre. Der Kopf nennt die Lücke nicht.
Vorschlag: Ermäßigung als Eingabe (mit `KtnMSchG.Schulgeld` verbinden) oder unter „Nicht modelliert“ nennen.

**11. Tirol: `vertragZulaessig` vermischt die Bedingungen von Abschluss und Errichtung.**
§ 4 Abs 3 Satz 1: Landesmusikschulen dürfen nur nach dem Musikschulplan und bei Vorliegen eines Vertrages „errichtet werden“. Satz 2
bindet den Abschluss des Vertrages nur an die gesicherte Leistungsfähigkeit. `vertragZulaessig false true = false` sagt, der Vertrag
dürfe ohne Plan nicht geschlossen werden; so steht es nicht im Text.
Vorschlag: `errichtungZulaessig (plan vertrag)` und `vertragZulaessig (leistungsfaehigkeit)` trennen.

**12. Befunde nennen mehr, als die genannten Sätze zeigen.**
* Kärnten: „und nichts für die Errichtung (`nichtBeigetreten_hoechstens`)“. Der Satz zeigt nur die Höchstgrenze; der Ausschluss der
  Errichtungskosten steckt allein im Namen der Eingabe.
* NÖ 2027: „und ab 250 Wochenstunden mehr als darunter“. Kein Satz zeigt das, `uebergang_kleine_hoechstens_2026` handelt nur von `≤ 100 %`
  und nur von `.genau`.
* OÖ: „Personal- und Instrumentenzuschuss sind je 55 %“. `instrumentenzuschuss_55` betrifft § 5 Abs 3 (Landesmusikschulen). Der
  Instrumentenzuschuss für Gemeindemusikschulen nach § 10 Abs 1 Z 2 (Zugehörigkeit zum Inventar, Notwendigkeit, Beschaffung nach der
  Vereinbarung) ist nicht modelliert und nicht unter „Nicht modelliert“ genannt.

### Klasse 4: kleinere Unschärfen

**13.** `TirMSchG/Foerderung.lean`, Lesarten: Erst heißt es, die Kündigung dürfe „frühestens nach Ablauf von zehn Jahren wirksam möglich
sein“, dann, das Modell lese die zehn Jahre als frühesten Tag der Erklärung. Der erste Satz beschreibt die Gegenlesart. Die Frage
`tirKuendigungFrage` sollte die Annahme „Vertrag nach dem TMG 2024“ nennen (Verträge nach LGBl 44/1992 sind nicht geprüft) und dass
`klauselZulaessig` eine Klausel prüft, nicht eine Kündigung aus wichtigem Grund.

**14.** `noeAbmeldungFrage`: Der Docstring sagt „hier als ‚nein‘ eingegeben“, die Wertung ist aber Parameter und das Beispiel zeigt
`.offen` und `.nein`.

**15.** `errechnetePersonalkostenCent`: § 13 Abs 2 Z 2 rechnet die Kosten „auf die Anzahl der förderbaren Wochenstunden je Lehrperson“
auf. Die Funktion nimmt keine Stundenzahl, der Docstring sagt trotzdem „für die förderbaren Wochenstunden“. Als Annahme nennen
(Eingaben sind bereits anteilig) oder die Stunden ergänzen.

**16.** `genehmigung`: Mit Untersagung am oder vor dem rechnerischen Ende ist das Ergebnis schon an Tagen vor der Untersagung
`.untersagt`; mit Untersagung zwischen rechnerischem und verschobenem Ende ist es an jedem Tag `.offen`, auch vor Fristablauf. Entweder
`tag` auch dort auswerten oder sagen, dass das Ergebnis mit Untersagung der Endstand ist.

**17.** `OoeMSchG/Foerderung.lean` verdrahtet den Fristenrahmen (`Regel.zivilrecht`) fest; nach AGENTS.md ist der Rahmen ein Parameter.

**18.** `instrumentenzuschuss_55`, `personalzuschuss_55`, `gemeindeanteil_45` entfalten nur die Definition und sind nicht als solche
ausgewiesen; die ersten beiden stehen als Befund.

**19.** Tirol: § 12 („Gemeinden als Träger von Musikschulen“) ist als Voraussetzung nicht in `Voraussetzungen`.

**20.** Suchbegriffe der Rechtsprechungsabfragen stehen in „…“ (etwa „K-MSchG 2012“, „Musikschulgesetz 2024“); diese Form ist dem
Wortlaut von Normen vorbehalten, hier ‚…‘.

## Stichprobe der Zuordnung „ohne Wirkung“

Die Einstufung stammt aus der Schulgeld-Runde und trägt für die Förderung nicht überall:

* NÖ § 15 (Übergang): wirkt auf die Förderung; Abs 6 bis 9 sind modelliert, Abs 4, 5 und 5a nicht (Fund 7).
* NÖ § 1: wirkt. Abs 2 (300 Wochenstunden, seit 1. September 2026) ist in der Lesart zu § 15 berücksichtigt, Abs 1 (Gemeinde oder
  Gemeindeverband) in § 15 Abs 9; als Voraussetzung nach § 12 Abs 1 fehlt beides (Fund 9).
* K-MSchG § 11 (Sachaufwand): Begriffsbestimmung; da der Sachaufwand Eingabe ist, ohne eigene Rechtsfolge. Einstufung trägt.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | OÖ: eigene Eingaben für „bei Errichtung“ und „heute“; Landesmusikschule erst später: `offen`. Befund, Frage und Satzname angepasst. |
| 2 | Frage auf den Einzelunterricht im Hauptfach eingeschränkt, Gruppenunterricht in der Antwort genannt. |
| 3 | NÖ § 5: Eingabe `statutVerlangtSchriftform`; der Satz gilt nur ohne Statutvorgabe. |
| 4 | `neueFassungGilt` wird verwendet; `hauptfachGefoerdert` nimmt den Unterrichtstag, gibt vor 2027 `none` und rechnet den Stichtag des Schuljahres. Kopf berichtigt. |
| 5 | Tautologischen Satz gestrichen; stattdessen `ohne_gleiches_schulgeld_unzulaessig`, Befund neu gefasst. |
| 6 | Förderung in Hundertstelcent; `foerderung_hoechstens_45` beweist jetzt die Grenze von 45 % der Kosten. |
| 7 | § 15 Abs 5 als Eingabe (`offen`), Befund auf die Abs 7 und 8 eingeschränkt, § 15 Abs 1 bis 5a unter „Nicht modelliert“. |
| 8 | Für 2027 gilt „Umfang und Qualität“ als erfüllt; `offen` nur noch 2028. |
| 9 | § 12 Abs 1 und Abs 9 als ausgewiesene Annahmen im Kopf. |
| 10 | Kärnten: erlassener Beitrag in `aufnahme`; Verweis auf `beitragErmaessigung` im Kopf. |
| 11 | Tirol: Vertragsabschluss (Leistungsfähigkeit) und Errichtung (Musikschulplan und Vertrag) getrennt. |
| 12 | Befunde auf das Bewiesene gekürzt; Instrumentenzuschuss nach § 10 Abs 1 Z 2 ergänzt. |
| 13 bis 20 | Lesartentext und Fragen (Tirol, Abmeldung) neu gefasst, Untersagung nach dem Betrachtungstag bleibt unberücksichtigt, Regel der Fristverschiebung in OÖ als Eingabe, `rfl`-Sätze als ausgewiesen bezeichnet, § 12 TMG (Gemeinde als Träger) ergänzt, Suchbegriffe in ‚…‘. Die Personalkosten bleiben als Eingabe die Kosten der förderbaren Wochenstunden (im Docstring gesagt). |

Nach dem Review, aus der Datumsprüfung des Gates: Die Fristprüfungen in `OoeMSchG/Foerderung.lean` geben vor dem Jahr 2000 `none`
(die Tageszählung trägt erst ab 2000); `TirMSchG/Foerderung.klauselZulaessig` rechnet Laufzeit und Frist in Monaten statt in Jahren.
Diese beiden Änderungen hat der Reviewer nicht gesehen.
