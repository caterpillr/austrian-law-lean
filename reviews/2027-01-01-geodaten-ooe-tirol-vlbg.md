# Review: Geodateninfrastruktur Oberösterreich, Tirol, Vorarlberg (1. 1. 2027)

Klasse 1: Ergebnis oder Aussage falsch gegen den Text. Klasse 2: Überbehauptung oder unmarkierte Lesart. Klasse 3: Wortlaut.
Pfade unter `AustrianLawLean/`.

## Funde

1. **Klasse 1**, `GeoDIG/Gemeinsam.lean:50`: Bericht „Oö § 14, Tirol § 13, Vorarlberg § 15: Veröffentlichung am 31. März jedes zweiten Jahres“.
   Nur Vbg § 15 Abs 1 sagt das („spätestens am 31. März eines jeden zweiten Jahres“). Oö § 14 und Tirol § 13 verlangen nur die Übermittlung an den Bundesminister („rechtzeitig zu übermitteln“).
2. **Klasse 1**, `Fragen/GeodatenLaender.lean:50-53`: Tirol § 5 Abs 3 lit a regelt „interoperabel verfügbar zu machen“, nicht die Nutzbarkeit für andere Behörden (das ist § 10, ohne Frist).
   Falsch: „binnen zwei Jahren für andere Behörden nutzbar machen? Ja“.
3. **Klasse 1**, `GeoDIG/Gemeinsam.lean:51`, `VlbgGeoDIG/Zugang.lean:38`: Behauptet, für ausländische Stellen seien die Entgelte (bzw. Gründe und Entgelte) modelliert; nichts davon existiert.
   Es fehlt Oö § 11 Abs 2, Tirol § 11 Abs 2, Vbg § 12 Abs 2 (Oö: „dürfen diesen gegenüber keine Entgelte gefordert werden“).
   Fall: EU-Organ, Berichtspflicht, Entgelt 1 100 Euro, Minimum 1 000, Spanne 100: `nutzungEntgeltEingehalten`/`nutzungEingehalten` = `true`.
4. **Klasse 1**, `VlbgGeoDIG/Entgelt.lean:39`: „Die Berechnungsgrundlagen (§ 10 Abs 2 letzter Satz, § 10 Abs 3)“. Vbg nennt nirgends Berechnungsgrundlagen;
   § 10 Abs 2 letzter Satz ist die Regel über andere Rechtsvorschriften („Sofern in anderen Rechtsvorschriften geringere Entgelte …“), die das Modell als `sonst` führt.
5. **Klasse 1**, `VlbgGeoDIG/Entgelt.lean:17`: Oö/Tirol als „Gesamteinnahmen zuzüglich Gewinnspanne“. § 9 Abs 3: Die Gesamteinnahmen dürfen „die Kosten … zuzüglich einer angemessenen Gewinnspanne nicht übersteigen“.
6. **Klasse 2**, `GeoDIG/Gemeinsam.lean:149-152`: `sonst` fasst „Unentgeltlichkeit oder geringere Entgelte“ zusammen. Steht Unentgeltlichkeit fest, ist ein Entgelt nach dem Text ausgeschlossen,
   das Modell sagt `offen` (`entgeltErlaubt .download nein ja 110000 100000 10000`, `OoeGeoDIG/Entgelt.lean:71-72`: Kommentar „Unentgeltlichkeit anordnet“). Feststehend schlägt offen; sonst als Lesart benennen.
7. **Klasse 2**, `GeoDIG/Gemeinsam.lean:172-174`, `VlbgGeoDIG/Entgelt.lean:60-62`: Nutzungsentgelt ist ein reines `Bool`. Nicht genannt: „sofern in sonstigen Rechtsvorschriften nicht anderes bestimmt wird“ (Oö § 10 Abs 4, analog Tirol, Vbg § 11 Abs 3)
   und „Selbstfinanzierungserfordernisse … zu beachten“. Fall: Selbstfinanzierung verlangt mehr als Minimum plus Spanne, Modell `false`; andere Vorschrift verbietet Entgelt, Modell `true`.
8. **Klasse 2**, `OoeGeoDIG/Zugang.lean:37`, `TirGeoDIG/Zugang.lean:39`, `VlbgGeoDIG/Zugang.lean:37`: Abwägung (Oö/Tirol § 8 Abs 4, Vbg § 9 Abs 3) sei „Eingabe“; keine Signatur hat eine.
   Fall: Sicherheit `ja`, öffentliches Interesse überwiegt: Modell `ja`. Als Annahme ausweisen (die Gründe-Wertungen enthalten die Abwägung) oder Eingabe ergänzen.
9. **Klasse 2**, `VlbgGeoDIG/Entgelt.lean:32-33, 82-85`: „Der Grenzkostendeckel ist strenger als der Gesamtdeckel“ ist nicht bewiesen; die Beispiele vergleichen eine Gesamtsumme (Oö) mit einem Einzelentgelt (Vbg).
   „je Dokument“/„des Dokuments“ (`:13, :18`, `Fragen:58`) ist eine Lesart (Text: „Grenzkosten … von Dokumenten“), nur in `Gemeinsam.lean:20` so markiert.
10. **Klasse 2**, alle Module, „Nicht modelliert“: Der Geltungsbereich fehlt ganz, auch die Zustimmung Dritter bei geistigem Eigentum (Oö/Tirol § 2 Abs 3, Vbg § 3 Abs 2: „nur … wenn … zustimmt“ bzw. „soweit der Dritte zustimmt“).
    Ebenso die Pflicht zur elektronischen Abwicklung bei Entgelten (Oö/Tirol § 9 Abs 4, Vbg § 10 Abs 4). Die `ja` setzen beides voraus.
11. **Klasse 3**, Zitate in „…“ nicht wörtlich: `Gemeinsam.lean:17` „Kosten zuzüglich einer angemessenen Gewinnspanne“ (Text: „die Kosten der Erfassung, … Geodatendienste zuzüglich …“) und „notwendiges Minimum …“ (Text: „notwendige Minimum“; Vbg: „notwendige Ausmaß … Rendite“);
    `OoeGeoDIG/Zugang.lean:38`, `TirGeoDIG/Zugang.lean:40` „sofern erforderlich“ (Text: „sofern dies … erforderlich ist“); `Gemeinsam.lean:146-147` schreibt den Oö/Tirol-Wortlaut auch Vbg zu.
12. **Klasse 3**, `Gemeinsam.lean:36`: „(Ende der Durchführungsbestimmungen)“; die Fristen laufen ab der „Erlassung“. `Gemeinsam.lean:92`: `gerichtsverfahren` „ist … die strafrechtliche Untersuchung“; es umfasst auch laufende Gerichtsverfahren und faires Verfahren.
13. **Klasse 3**: `OoeGeoDIG/Zugang.lean:72-73` Satz verdreht („betroffen (beide `nein`)“); `VlbgGeoDIG/Zugang.lean:32` „Das Gericht in § 9 … nennt“ (gemeint: der Grund Gerichtsverfahren); `TirGeoDIG/Entgelt.lean:29` „der Tirol nicht bestimmt“ (den);
    `OoeGeoDIG/Entgelt.lean:11` Abs 4 ist nicht bloß „Lizenzbedingungen“; `VlbgGeoDIG/Entgelt.lean:12` „sonst“ liest sich als Fall ohne Wartungszweck.

Geprüft, ohne Befund: Gründe und Dienste nach Oö/Tirol § 8 Abs 1, 2, 5 und Vbg § 9 Abs 1, 2, 4 (gesperrt Z 2, 4, 6, 7 bzw. lit b, d, f, g bzw. lit a, c, d, f); Gründe der Nutzung; alle Beispiele und Sätze nachgerechnet (beide Seiten der Grenzen, Wertungen); Zeiträume 24/84 Monate;
Fassungsdaten und „Geltungsbeginn“ gegen INDEX.md, Oö § 20, Tirol § 17, Vbg § 18 und § 19; die übrigen sechs Fragen in Ergebnis und Landesnennung.
