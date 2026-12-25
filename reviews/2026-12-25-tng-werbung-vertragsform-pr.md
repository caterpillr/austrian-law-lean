# Zweites Review: TNG 2011 §§ 3 bis 7, 17, 18 Abs 1 (25. 12. 2026)

Inoffiziell, keine Rechtsauskunft.

Geprüft: `TNG/Werbung.lean`, `TNG/Vertrag.lean`, `TNG/Drittstaat.lean`, die neuen Fragen in `Fragen/Teilzeitnutzung.lean`, gegen den
zwischengespeicherten RIS-Text (Gesamtfassung 20007145 vom 25. 12. 2026) und die Richtlinie 2008/122/EG. Ohne Lean-Lauf und ohne neue Abfragen.

Ohne Fund: Geltungsgrenze 22./23. 2. 2011, § 3 Abs 2 und § 18 Abs 1 Z 2 (Angebot offen), § 4, § 5 Abs 2 und 3, § 6 Abs 1 und 2,
§ 7, § 17, Subsidiarität in `strafbarAbs1`, § 19 Abs 3. Keine Ungleichung oder Rundung verdreht (Klasse 1 und 2: keine Funde).
§§ 20, 21 und Art 25: keine Folge (Art 25 ist nur der Notifikationshinweis). Die RS-Angaben (RS0115410, RS0111258) betreffen
keine modellierte Stelle; ihr Volltext wurde hier nicht nachgeprüft.

## Klasse 3

1. **Die Informationen nach § 6 Abs 2 fehlen im Vertragsdokument** (`TNG/Vertrag.lean`, `Dokument`, `maengel`, `tatbestandZ4`;
   § 6 `NOR40182075`, § 18 `NOR40126631`). Abs 2 macht die Informationen nach § 5 zum Vertragsbestandteil, Abs 3 sagt „Neben
   den in Abs. 2 angeführten Vertragsbestandteilen muss das Vertragsdokument …“, und § 18 Abs 1 Z 4 nennt „den in § 6
   vorgeschriebenen Inhalten“. `Dokument` hat dafür kein Feld. Gegenbeispiel: Ein Dokument mit Parteien, Datum, Ort,
   Unterschriften und Rücktrittsformular, aber ohne jede Angabe zum Nutzungsobjekt, Preis und den Kosten ist `musterDokument`;
   `maengel` gibt `some []`, `tatbestandZ4` `some .nein`.
   Vorschlag: Feld `informationenEnthalten : Wertung` (Abs 2); `nein` in Z 4 mindestens als `offen`, weil auch die Lesart
   vertretbar ist, dass die Informationen kraft Gesetzes Bestandteil sind, ohne im Dokument zu stehen. Lesart im Kopf nennen.
2. **„Jeder andere Mangel des § 6 hat eine Ziffer“ ist zu weit** (`andere_maengel_haben_ziffer`; § 6 `NOR40182075`). `Mangel`
   enthält weder den dauerhaften Datenträger (Abs 1 Satz 2) noch die Ausfertigung (Abs 6); für beide gibt `tatbestandZ4` selbst
   nur `offen`. Ebenso nennt der Doc-Kommentar von `maengel` „§ 6 Abs 3 bis 5“, enthält aber auch Abs 1 Satz 1.
   Vorschlag: „Jeder andere in `Mangel` geführte Mangel hat eine Ziffer; Abs 1 Satz 2 und Abs 6 stehen nicht in der Liste.“
3. **Strafantwort ohne Vorbehalt** (`frage_geldanlage`; § 18 `NOR40126631`). „Bestraft wird … mit bis zu 1 450 Euro“ lässt den
   Schlussteil des Abs 1 weg (nicht, wenn die Tat gerichtlich strafbar oder anderswo strenger bedroht ist).
   Vorschlag: den Halbsatz ergänzen.

## Klasse 4

4. **Zweite Amtssprache nicht als Annahme genannt** (`frage_uebersetzung`, `frage_vertrag_italienisch`; § 7 `NOR40126620`).
   „Ja, … hier Italienisch“ setzt voraus, dass Italien nur Italienisch als Amtssprache hat; in Südtirol ist auch Deutsch
   Amtssprache (hier nicht an einer Quelle geprüft), und § 7 sagt „der oder einer … Sprache“. Ebenso „hier Deutsch oder
   Italienisch“ ohne die regionalen Amtssprachen Österreichs. Vorschlag: „Angenommen ist, dass …“ in beiden Antworten.
5. **„Lücke“ sagt mehr als der Satz** (`TNG/Drittstaat.lean`, Befund und Doc-Kommentar `objekt_ausserhalb_unmittelbar`;
   § 17 `NOR40126630`). § 17 entspricht hier Art 12 Abs 2 der Richtlinie; Schutz kann aus Art 6 Rom I folgen (aus dem
   Gedächtnis, nicht geprüft; dort Abs 4 lit c zu Teilzeitnutzungsrechten). Vorschlag: „§ 17 allein gibt keine Rechte“.
6. **§ 18 Abs 1 Z 1 ohne Fall „keine Werbung“** (`tatbestandZ1`; `NOR40126631`). Bei einer reinen Veranstaltung muss der
   Aufrufer `nenntErhaeltlich`/`nenntStelle` auf `true` setzen; `false` ergibt `ja`. Vorschlag: `Option (List WerbeMangel)`
   als Eingabe (`none` = keine Werbung) oder die Annahme im Doc-Kommentar.
7. **Zwei Merkmale in einer Wertung** (`Formblatt.deutlich`; § 5 `NOR40126618`): „deutlich und verständlich“ sind zwei
   Merkmale (AGENTS.md: eine Wertung je Merkmal). Vorschlag: `verstaendlich` ergänzen oder das Feld so benennen.
8. **Befund aus einer bloßen Definition** (`formblatt_anhang_reihenfolge`, Kopf „Befunde“ und Modultabelle; § 5
   `NOR40126618`): vergleicht nur 3 < 4. Vorschlag: als ausgewiesen kennzeichnen und aus Befunden und Tabelle nehmen.
9. **Veraltete Notizen** (`stand/TNG-2011-20007145.json`): § 6 „nur Abs 4 und 5 zitiert“, § 18 „Abs 1 nur Z 5 …“; jetzt sind
   § 6 ganz und § 18 Abs 1 Z 1 bis 6 modelliert.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: `Dokument.informationenEnthalten`; ein `nein` macht Z 4 `offen`, die Lesart steht im Doc-Kommentar von `tatbestandZ4`, Grenzfall im Beispiel. |
| 2 | Behoben: Doc-Kommentare von `maengel` und `andere_maengel_haben_ziffer` eingeschränkt. |
| 3 | Behoben: Subsidiaritätsvorbehalt in `frage_geldanlage` ergänzt. |
| 4 | Behoben: Annahme zu den Amtssprachen in beiden Antworten genannt. |
| 5 | Behoben: statt „Lücke“ steht „§ 17 allein“; Rom I wird nicht ohne Prüfung angeführt. |
| 6 | Als Annahme im Doc-Kommentar von `tatbestandZ1` ausgewiesen. |
| 7 | Behoben: eigene Wertung `Formblatt.verstaendlich`, auch in § 18 Abs 1 Z 3. |
| 8 | Behoben: Satz als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| 9 | Die Notizen in `stand/` werden mit dem Integrationscommit nachgezogen. |
