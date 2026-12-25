# Semantisches Review vom 25. Dezember 2026: Ortsbildschutz Kärnten, Salzburg, Tirol (Verfahren, Fristen, Erhaltung; vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/KtnOBG/Verfahren.lean`, `SbgOBG/Verfahren.lean`, `SbgOBG/Ensembleschutz.lean`, `TirOBG/Verfahren.lean`,
`Ortsbild/Fristablauf.lean`, `Fragen/OrtsbildVerfahren.lean` und die geänderten Köpfe der drei `Bewilligung`-Module.

## Prüfumfang

* Zuerst Gesetzestext der modellierten Paragraphen, Fragentexte und Signaturen gelesen, Antworten und die Grenztage notiert, dann mit dem
  Modell verglichen. Die Grenztage (Monats- und Dreijahresfristen, 4. Jänner 2027 und 9. Jänner 2027) stimmen.
* `lake build AustrianLawLean.Fragen.OrtsbildVerfahren --wfail`: grün. Die Gegenbeispiele unter 3.5, 3.6, 4.2, 4.3 und 4.4 und die Antwort
  `some .nein` unter 3.4 mit `#eval` nachgerechnet.
* Rechtsprechung: Abfrage `OrtsbildschutzG Slbg 1999 §8` (Vwgh) wiederholt, 3 Treffer wie im Modul. § 19 SOG 2021 im RIS nachgelesen.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 8, Klasse 4: 8.**

## Klasse 2: Sachliche Widersprüche

**2.1 § 19 Abs 1 SOG 2021: lit a, b und c sind kein „oder“**
`TirOBG/Verfahren.lean`, `erteilenZone`, Parameter `einfuegung`.
Der Docstring verlangt „die Voraussetzung der lit a, b oder c“. Der Text verbindet mit „und wenn a) im Fall des Neu-, Zu- oder Umbaus …,
b) im Fall des Zubaus zu charakteristischen Gebäuden …, c) im Fall des Umbaus … von charakteristischen Gebäuden“. Beim Zubau zu einem
charakteristischen Gebäude gelten lit a **und** lit b, beim Umbau lit a **und** lit c. Wer dem Docstring folgt, setzt bei erfüllter lit b und
verletzter lit a `einfuegung := .ja` und erhält eine Bewilligung, die nicht zu erteilen ist.
Vorschlag: „alle im Fall zutreffenden lit a bis c“ oder zwei bzw. drei Eingaben mit Beispiel.

**2.2 „§ 19 Abs 4 (Werbeeinrichtungen)“ gibt es nicht**
`TirOBG/Verfahren.lean` (Docstring `erteilenZone`, „Nicht modelliert“) und `TirOBG/Bewilligung.lean` („Nicht modelliert“).
§ 19 in der Fassung `LTI40055124` hat drei Absätze. Abs 1 nimmt nur § 17 Abs 1 lit d Z 1, lit g und Solaranlagen nach lit d Z 4 aus, nicht die
Werbeeinrichtungen (lit d Z 2, lit f). Der Docstring „Nicht für … Werbeeinrichtungen (§ 19 Abs 3 und 4)“ sagt das Gegenteil des Textes.
Vorschlag: die drei Stellen streichen; `erteilenZone` gilt auch für Werbeeinrichtungen.

**2.3 VwGH 91/05/0237 sagt nicht „ebenso“**
`KtnOBG/Verfahren.lean`, „Rechtsprechung“.
Der Satz, es komme auf die Bewilligung im Zeitpunkt des Einschreitens an, ist der Rechtssatz 92/05/0014 (X01). 91/05/0237 (X02) verweist als
gleichlautend auf den **zweiten** Rechtssatz zu 92/05/0014: Übergangsrecht 1990 (Art II Abs 4, halbjährige Fiktion, Erstreckungsansuchen).
Vorschlag: den Klammerzusatz streichen oder mit dem eigenen Inhalt anführen.

## Klasse 3: Unvollständig oder überzogen

**3.1 `anlage_stoerung_allein_genuegt_nicht` beweist nur den Fall ohne Verlängerung**
`SbgOBG/Verfahren.lean`. Das zweite Datum `b` ist zugleich `ablauf` und `begehrtBis`. Der Satz sagt also nur, dass bis zum bisherigen Ende
„verlängert“ wird. Docstring und Befund behaupten die Verlängerung allgemein.
Vorschlag: `verlaengern a ablauf bis true s v .nein = some (.verlaengert (min bis.toTag (Datum.plusJahre ablauf 5).toTag))`.

**3.2 Verlängerung in Schutzgebieten: Annahme fehlt**
`SbgOBG/Verfahren.lean`, `verlaengern`, Kopf „Lesarten“; `Fragen/OrtsbildVerfahren.lean`, `frage_sbg_wand_verlaengern`.
§ 7 Abs 2 Satz 2 verlängert, wenn die Voraussetzungen der Erteilung vorliegen. Im Ortsbildschutzgebiet (§ 15 Abs 4) und im Ensembleschutzgebiet
(§ 34 Abs 2) ist die Erteilung schon bei Beeinträchtigung zu versagen. Wie sich das zu Satz 3 („erhebliche Störung“) verhält, sagt der Text
nicht. Die Funktion kennt keine Lage, und die Frage antwortet ohne Vorbehalt „Ja“.
Vorschlag: „außerhalb der Schutzgebiete“ in Frage, Docstring und Lesarten, oder eine Eingabe Lage mit `offen`.

**3.3 § 12 Abs 3 und § 30 Abs 1 fehlen, ohne als nicht modelliert genannt zu sein**
`SbgOBG/Verfahren.lean` (Abschnittsüberschrift „§ 12 Abs 1 und 3“), `SbgOBG/Ensembleschutz.lean`.
Zum Auftrag der Behörde nach § 12 Abs 3 und zur Erhaltungspflicht nach § 30 Abs 1 (samt verdeckten Bauteilen) gibt es keine Deklaration. Die
alte Liste in `SbgOBG.Bewilligung` nannte „§ 12 Abs 1 und 3“, die neue nur noch Abs 1.
Vorschlag: modellieren (je eine Funktion) oder unter „Nicht modelliert“ eintragen und die Überschrift berichtigen.

**3.4 § 25 SOG 2021 gilt früher, als `instandsetzungsauftrag` sagt**
`TirOBG/Verfahren.lean`. Nach § 7 Abs 2 ist § 25 gegebenenfalls schon ab der Zustellung der Mitteilung (§ 6 Abs 1) anzuwenden, nach § 18 Abs 1
Satz 2 ab Auflegung des Entwurfs auf die dort festgelegten Gebäude. Weder Docstring noch Kopf sagen das; mit
`charakteristisch = false, ensembleschutzzone = false` antwortet die Funktion fest `nein`. Dasselbe „ab Mitteilung“ fehlt für § 24.
Vorschlag: beide Eingaben im Docstring so festlegen („oder vorläufig nach § 7 Abs 2 bzw. § 18 Abs 1“).

**3.5 `baubewilligungNoetig` ohne die Voraussetzung „charakteristischer Bau“**
`SbgOBG/Ensembleschutz.lean`. § 31 Abs 1 spricht von erhaltenen Bauteilen und Änderungen „eines charakteristischen Baues“. Die Funktion hat
dafür keine Eingabe, der Docstring nennt die Voraussetzung nicht. Für einen nicht charakteristischen Bau liefert `false true` ein
`some true`; `some false` liest sich als „keine Baubewilligung nötig“, obwohl § 31 Abs 1 dazu schweigt.
Vorschlag: Eingabe `charakteristisch` (sonst `offen`) oder die Annahme im Docstring.

**3.6 `beschlossen` nimmt unmögliche Stimmenzahlen an**
`KtnOBG/Verfahren.lean`. Die Kommission stimmt in der Angelegenheit zu dritt (§ 12 Abs 1). `beschlossen … 5 0 = some true`; auch `1 0` (zwei
Enthaltungen) gibt `true`, obwohl der Text zu Enthaltungen nichts sagt.
Vorschlag: `jaStimmen + neinStimmen ≤ 3` abfangen; `1 0` als Lesart nennen oder offen lassen.

**3.7 `anschluss_grenze` beweist nur die eine Richtung**
`TirOBG/Verfahren.lean`. Der Satz zeigt: Anlage um 1 W über dem Anschluss, keine Fiktion. „Bis zur Gleichheit ist sie unschädlich“ (Docstring)
und „Ein zu starkes Netz hindert die Fiktion nicht“ (Befund) stehen nur in Beispielen.
Vorschlag: zweiter Satz für `anlage ≤ anschluss` nach Fristablauf, oder Docstring und Befund kürzen.

**3.8 Prüfblatt: „no effect“ stimmt für drei Paragraphen nicht**
Arbeitsblatt zum Paket (nicht im Repository). Neu gelesen: Tir § 18 (Abs 1 Satz 2 wendet § 25 an, siehe 3.4), Tir § 20 (in
Ensembleschutzzonen gilt § 19 sinngemäß mit zusätzlicher Voraussetzung: Sichtbeziehungen und Raumwirkungen), Sbg § 13 (Neubauten im
Ortsbildschutzgebiet müssen sich harmonisch einfügen; Gegenstück zum modellierten § 32). Alle drei ändern Ergebnisse. § 20 und § 13 stehen in
den Modulköpfen als nicht modelliert; das Blatt sollte sie ebenso führen.

## Klasse 4: Kleinere Unschärfen

* **4.1** `KtnOBG.Verfahren.fundWerbung`: setzt voraus, dass die Werbung bewilligungspflichtig ist. § 6 Abs 1 Satz 2 nimmt etwa Fahnen aus;
  `fundWerbung t none` macht daraus trotzdem `ohneBewilligung`. Im Docstring nennen.
* **4.2** `TirOBG.Verfahren.auftragNachAusfuehrung`: ist schon angesucht, aber keine Frist gesetzt (`none (some d) false`), lautet die Antwort
  `fristSetzen`. Dazu sagt § 24 Abs 2 nichts; `abwarten` oder `offen` liegt näher. Verwandt: `beseitigungsauftragNachErloeschen` kennt nur
  „beseitigt“, § 21 Abs 3 verlangt auch die Wiederherstellung des ursprünglichen Zustands.
* **4.3** `SbgOBG.Ensembleschutz.charakteristisch`: für `heute` vor `verordnungSeit` kommt `some .ja` (Verordnung 1. 1. 2028, Stichtag
  1. 1. 2027).
* **4.4** `SbgOBG.Verfahren.aeusserungEinzubeziehen`: eine Äußerung vor der Kundmachung (1. 12. 2026 zum 4. 1. 2027) gilt als „in dieser
  Frist“.
* **4.5** `ankuendigungZuUntersagen`: § 34 Abs 2 gilt für Ankündigungen „zu Reklamezwecken“ und ihre nicht nur geringfügige Änderung; der
  Docstring nennt beides nicht.
* **4.6** `SbgOBG/Ensembleschutz.lean`, Befund „Ohne Feststellung zählt der Bau drei Jahre lang“: nur, wenn er nicht nach § 29 Abs 2 bezeichnet
  ist (der Satz hat diese Hypothese).
* **4.7** `neubauBewilligen`, `aenderungZulaessig`: § 32 Abs 2 und § 30 Abs 4 sind notwendige Bedingungen („nur“). Ein `ja` heißt nur, dass
  diese Hürde genommen ist; so in den Docstrings sagen.
* **4.8** Veraltete Köpfe: `SbgOBG/Bewilligung.lean` nennt an zwei Stellen § 34 Abs 2 noch „nicht modelliert“; `KtnOBG/Bewilligung.lean` führt
  § 9 Abs 2 als nicht modelliert (jetzt `anzeigeVollstaendig`); in `TirOBG/Verfahren.lean` steht unter „Nicht modelliert“ eine Zeile über
  Modelliertes (§ 7 Abs 1 lit c).

## Hinweis

`AustrianLawLean.lean` importiert die neuen Module noch nicht; vor dem Pull Request `python3 tools/module_erzeugen.py` und das ganze Gate.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 | `TirOBG.Verfahren.erteilenZone` führt die Vorhaben getrennt (`Zonenvorhaben`): lit a kumulativ mit lit b oder c; § 20 (Ensembleschutzzone) als zusätzliche Voraussetzung; Satz `zubau_braucht_strassenbild`. |
| 2.2 | Verweis auf den nicht vorhandenen § 19 Abs 4 gestrichen; Ausnahmen des Abs 1 (lit d Z 1, lit g, Solar lit d Z 4) im Docstring benannt. |
| 2.3 | „ebenso VwGH 91/05/0237“ gestrichen. |
| 3.1 | `anlage_stoerung_allein_genuegt_nicht` für getrennten Ablauf und begehrtes Ende. |
| 3.2 | `SbgOBG.Verfahren.verlaengern` hat die Eingabe `besondererSchutz`; dort nur Abweisung oder `offen`; Frage mit Annahme ergänzt. |
| 3.3 | `erhaltungsauftrag` (§ 12 Abs 3) und `SbgOBG.Ensembleschutz.erhaltungspflichtCharakteristisch` (§ 30 Abs 1) ergänzt. |
| 3.4 | `instandsetzungsauftrag` mit der Eingabe `vorlaeufig` (§ 7 Abs 2, § 18 Abs 1); § 24 ab Mitteilung im Abschnitt „Nicht modelliert“ als Eingabe benannt. |
| 3.5 | `baubewilligungNoetig` setzt den charakteristischen Bau voraus, sonst `none`. |
| 3.6 | `beschlossen` antwortet nicht, wenn die Stimmen nicht drei ergeben. |
| 3.7 | Zweite Richtung als Satz `anschluss_gleich_unschaedlich`. |
| 3.8 | Prüfblatt: §§ 18, 20 SOG und § 13 Salzburg neu eingestuft. |
| 4.1 | Docstring von `fundWerbung` auf bewilligungspflichtige Werbungen beschränkt. |
| 4.2 | Bei bereits gestelltem Ansuchen `abwarten`; § 21 Abs 3 verlangt Beseitigung und Wiederherstellung. |
| 4.3 | `charakteristisch` gibt vor Inkrafttreten der Verordnung `none`. |
| 4.4 | Äußerungen vor der Kundmachung zählen nicht. |
| 4.5, 4.6 | Docstring und Befund ergänzt. |
| 4.7 | „nur … wenn“-Voraussetzungen ergeben `nein` oder `offen`; `beseitigenDarf` heißt `ausserhalbBeseitigungsverbot`. |
| 4.8 | Veraltete Angaben in den Modulköpfen berichtigt. |
