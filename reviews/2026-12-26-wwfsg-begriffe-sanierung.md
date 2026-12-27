# Semantisches Review vom 26. Dezember 2026: WWFSG, Begriffe, Förderungsvoraussetzungen Neubau, Wohnhaussanierung

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WWFSG/Grundbegriffe.lean`, `Neubau.lean`, `Sanierung.lean`, `AustrianLawLean/Fragen/WWFSGSanierung.lean`.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und eigene Antworten notiert, dann mit dem Modell verglichen.
* Frühere Fassungen verglichen, unter anderem § 5 (2015, 2025), § 15 (2019), § 35, § 39.
* Judikaturabfrage § 2 (VwGH) wiederholt: 32 Treffer wie angegeben. Zusätzlich für im Modul nicht abgefragte Paragraphen:
  §§ 7, 31, 34, 36, 53, 56 ohne Treffer; § 29 ein Eintrag ohne Rechtssatz; § 26 acht Treffer (die gelesenen betreffen Einkommen
  und Formgebrechen, nicht Abs 3).
* Im Prüfblatt als wirkungslos oder unverändert geführte Stellen nachgelesen: § 15, § 25b, § 37. Bei allen dreien gibt es eine
  Wirkung (1.1 bis 1.3, 3.5, 4.6).

**Funde: Klasse 1: 5, Klasse 2: 0, Klasse 3: 5, Klasse 4: 7.**

## Klasse 1: Falsches Ergebnis

**1.1 § 15 Abs 1: Beitrag neben Darlehen, Zuschuss oder Bürgschaft gilt als zulässig**
`Neubau.lean`, `zusammenstellungZulaessig` („Darf diese Zusammenstellung gewährt werden?“).
§ 15 Abs 1: Ein nichtrückzahlbarer Beitrag kann gewährt werden, „wenn dafür keine Förderung gemäß § 7 Abs. 1 Z 1, 2 oder 4 in Anspruch
genommen wird“. Gegenbeispiele: `[.z1, .z3]`, `[.z3, .z2]`, `[.z3, .z4]` ergeben `true`.
Vorschlag: Bedingung `.z3` schließt `.z1`, `.z2`, `.z4` aus ergänzen (Errichtung von Wohnungen, Geschäftsräumen, Heimen), oder
Funktion und Docstring ausdrücklich auf § 7 Abs 2 beschränken.

**1.2 § 15 Abs 2 Z 1: Bei Beitragsförderung gilt § 5 nicht**
`Neubau.lean`, `grundkostenAngemessen`, `bauzinsAngemessen`.
„§§ 5, 6 Abs. 2 und 29 Abs. 1 dritter Satz gelten nicht.“ Für eine nach § 15 geförderte Wohnung gibt das Modell trotzdem `some false`.
Vorschlag: Eingabe `beitragNachParagraf15`, dann `none`.

**1.3 § 15 Abs 2 Z 3: Bei Beitragsförderung gilt § 31 nicht**
`Neubau.lean`, `baubeginnErlaubt`.
„§ 31 gilt nicht. Eine Förderung darf bei bereits begonnenen Bauvorhaben jedoch nur gewährt werden, wenn die Bedingung gemäß § 29 Abs. 4
erfüllt werden kann.“ Das Modell gibt ohne Bewertung `some false`.
Vorschlag: Eingabe wie bei 1.2.

**1.4 § 5 Z 1 letzter Satz: Die Höchstbeträge dürfen verzinst werden**
`Neubau.lean`, `grundkostenAngemessen`, `bauzinsAngemessen`.
„Die Beträge dürfen ab dem Zeitpunkt des Grunderwerbs gemäß § 63 Abs. 1 letzter Satz verzinst werden“ (in beiden gelesenen Fassungen
seit 2019). Ein Preis knapp über 188 € je m² BGF kann also angemessen sein; das Modell sagt `some false`. Der Satz steht weder in den
Zitaten noch unter `## Nicht modelliert`.
Vorschlag: den am Stichtag zulässigen (verzinsten) Höchstbetrag als Eingabe führen (wie `grenzeCent` bei `pauschale`), oder über dem
unverzinsten Betrag offen antworten.

**1.5 § 5 Z 1: Voraussetzung „Übertragung des Eigentums“ fehlt**
`Neubau.lean`, `grundkostenAngemessen`.
Die Grundkostengrenze gilt „bei Übertragung des Eigentums einer Fläche“ (und bei einmaliger Bauzinsvorauszahlung). Das Modell hat dafür
keine Eingabe und gibt auch ohne Übertragung `some false`. Die Zitate nennen die Worte, die Funktion nicht. Beim laufenden Bauzins ist
außerdem die Einschränkung auf die Gebiete für geförderten Wohnbau eine Lesart, die nicht ausgewiesen ist.
Vorschlag: Eingabe `eigentumOderEinmalzahlung`, sonst `none`; Lesart zum Bauzins nennen.

## Klasse 3: Überzogen oder unvollständig

**3.1 § 9 Abs 4: EWR-Sitz steht dem Inlandssitz gleich**
`Grundbegriffe.lean`, `istBaugruppe`, Parameter `juristischInland`.
Juristische Personen mit Sitz in einem EWR-Staat „sind solchen mit dem Sitz im Inland gleichgestellt“. Wer den Parameter wörtlich
befüllt, bekommt für eine Baugruppe mit EWR-Sitz `some .nein`. Ob § 9 Abs 4 auch für die Begriffsbestimmung gilt, ist zu entscheiden;
mindestens im Docstring nennen und den Parameter entsprechend benennen.

**3.2 Gemeinsamer Haushalt verlangt laut VwGH den Hauptwohnsitz**
`Grundbegriffe.lean`, `haushaltsgroesse`, Abschnitt `## Spannungen`.
VwGH 2011/05/0183 wird nur mit dem ersten Satz zitiert. Derselbe Rechtssatz sagt: Der gemeinsame Haushalt ist nur erfüllt, wenn alle
dort den Hauptwohnsitz haben (ebenso 2010/05/0050). Vorschlag: ergänzen (Eingabe oder ausgewiesene Annahme).

**3.3 Frage zum Dach lässt § 38 aus**
`Fragen/WWFSGSanierung.lean`, `sanierung_nach_zwanzig_jahren`.
Die Antwort nennt Flächenwidmung und Wirtschaftlichkeit, nicht aber das Naheliegende bei einem Dach: Reine Erhaltungsarbeiten an einem
Wohnhaus werden nach § 38 nur zusammen mit thermischer Sanierung oder Energiesystem gefördert, und nach § 39 nur der ungedeckte Teil.
Vorschlag: beides in die Antwort.

**3.4 „Versäumung hat keine Sperre“ ist nicht belegt**
`Sanierung.lean`, Befund „Frist der Endabrechnung“.
§ 59 Abs 1 nennt nur die Ermittlung durch den Ziviltechniker. § 56 Abs 4 erlaubt aber den Widerruf der Zusicherung vor vollständiger
Zuzählung, wenn nicht alle für die Auszahlung vorgesehenen Voraussetzungen erfüllt werden. Vorschlag: „§ 59 nennt keine Sperre;
§ 56 Abs 4 bleibt unberührt“.

**3.5 § 25b Abs 2 und § 25a Abs 1 Z 2 schränken Z 8 und Z 7 ein**
`Neubau.lean`, `zusammenstellungZulaessig`.
`[.z8]` und `[.z7]` ergeben `true`. Ansprüche auf Bausparkassendarlehen gehen nur an Werber mit Förderung nach Z 1, 2 oder 3; die
Beteiligung setzt einen Betriebsgegenstand mit Förderung nach Z 3 voraus. Vorschlag: mit 1.1 beheben oder im Docstring ausschließen.

## Klasse 4: Prosa und kleine Unschärfen

* **4.1** `Sanierung.lean`, `rueckstandGedeckt`: „Der Darlehensbetrag … [ist] davon nicht betroffen“ ist eine Lesart (Rückstände können
  auch Tilgungsraten sein); als Lesart kennzeichnen oder streichen.
* **4.2** `Sanierung.lean`, `foerderbareKosten`: Der Parameter `kosten` schließt nach § 39 Abs 1 die notwendigen Finanzierungskosten ein;
  das fehlt im Docstring. Der Abzug wird abgerundet, das Ergebnis also bei nicht aufgehenden Beträgen um bis zu 1 Cent aufgerundet
  („nur insoweit“).
* **4.3** `Neubau.lean`, `pauschaleRahmen`: Auch die Untergrenze wird abgerundet und kann unter 25 vH liegen (Förderung 101 Cent: 25).
* **4.4** `Sanierung.lean`, `Antragsteller.wohnungseigentuemerSelbstbenuetzt`: § 35 Z 4 nennt auch den Eigentümer (Miteigentümer). Wer
  ihn als `liegenschaftseigentuemer` eingibt, bekommt ohne Sockelsanierung `some false`. Docstring am Konstruktor ergänzen.
* **4.5** `Sanierung.lean`, `## Nicht modelliert`: § 58 (steht unter Fassung und Geltungsbeginn, hat keine Funktion), § 41 Abs 1 bis 3
  und 5 (Pfandrecht 150 vH) und der Schlusssatz des § 36 („§ 5 Z 1 gilt sinngemäß“) fehlen.
* **4.6** `Grundbegriffe.lean`, `istWohnung`: VwGH (Ra 2023/11/0033, zur Wohnbeihilfe) stellt für die Bauvorschriften auf den
  Errichtungszeitpunkt ab; das Prüfblatt kennt den Rechtssatz, das Modul nennt ihn nicht. § 37 Z 10 (innerhalb der Wohnung nur mit
  Umstellung der Energieversorgung) ist eine Bedingung, keine bloße Katalogzeile; unter `## Nicht modelliert` so benennen.
* **4.7** `Grundbegriffe.lean`, `istBaugruppe`: „Zusammenschlüsse von Gleichgesinnten“ fehlt als Merkmal. `heimNutzflaeche`: Dass der
  Zuschlag die tatsächliche Fläche der anderen Räume ist, gedeckelt, ist neben der Bezugsgröße eine zweite Lesart.

## Ohne Befund

Die Zahlen und Grenzen in §§ 1, 2 Z 1, 3, 4, 6, 11, 12, 13, 16, §§ 6, 7 Abs 2, 9 Abs 5, 26 Abs 3, 29 Abs 4, 33 bis 36, 44, 46, 53, 56
stimmen mit dem Wortlaut und den eigenen Grenztagen überein, abgesehen von den genannten Punkten. Die Antworten zu Jungfamilie,
Enkelkind, Baubewilligung, Eigenmittelersatzdarlehen, Mieter und den zehn Wohnungen stimmen mit der eigenen Lösung überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | `zusammenstellungZulaessig` prüft jetzt auch § 15 Abs 1. |
| 1.2 | `grundkostenAngemessen` und `bauzinsAngemessen` nehmen `beitragsgefoerdert` und geben dann `none`. |
| 1.3 | `baubeginnErlaubt` ebenso (§ 15 Abs 2 Z 3). |
| 1.4 | Ergebnis ist eine `Wertung`; über 188 € ohne bekannte Zinsen `offen`, beim Bauzins `offen`, solange Zinsen nicht ausgeschlossen sind. |
| 1.5 | Eingabe `erwerbOderVorauszahlung`; die Gebietseinschränkung beim laufenden Bauzins ist als Lesartfrage `offen`. |
| 3.1 | Eingabe `sitzInlandOderEwr`, Lesart nach § 9 Abs 4 genannt. |
| 3.2 | Hauptwohnsitz-Satz des Rechtssatzes zitiert, Annahme im Docstring. |
| 3.3 | Antwort nennt § 38 und § 39. |
| 3.4 | Befund auf den Wortlaut des § 59 begrenzt, § 56 Abs 4 unter „Nicht modelliert“. |
| 3.5 | § 25b Abs 2 in `zusammenstellungZulaessig`; § 25a unter „Nicht modelliert“. |
| 4.1, 4.2, 4.4, 4.5 | Lesart gekennzeichnet, Docstrings und „Nicht modelliert“ ergänzt. |
| 4.3 | Abrundung beider Grenzen im Docstring genannt. |
| 4.6, 4.7 | Ra 2023/11/0033 als Befund genannt; § 37 Z 10 unter „Nicht modelliert“; „Gleichgesinnte“ und zweite Lesart des Heimzuschlags im Docstring. |
