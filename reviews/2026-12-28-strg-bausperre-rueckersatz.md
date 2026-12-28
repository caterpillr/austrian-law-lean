# Semantische Prüfung: Straßengesetze Tirol, Salzburg, NÖ, OÖ (Bausperre, Rückerstattung, Zufahrten, Verfahren)

Keine Rechtsauskunft. Siehe README.

Geprüft: `TirStrG/Bausperre.lean`, die Ergänzung in `TirStrG/Enteignung.lean` (§ 73 Abs 2 und 3), `SbgStrG/Einmuendungen.lean`,
`NOeStrG/Wiederherstellung.lean`, `OoeStrG/Bauwerksverfahren.lean`, `Fragen/StrassengesetzeAnrainer.lean` und die geänderten
Modulköpfe. Erst wurden Gesetzestexte, Fragetexte und Signaturen gelesen und eigene Antworten notiert, dann die Module verglichen.
Geprüft wurde durch Lesen; Build und Gate waren nicht Teil der Prüfung.

Klassen: 1 Ergebnis falsch, 2 Widerspruch zum Text oder stille Voraussetzung, 3 überzogene Behauptung oder fehlender Teil,
4 Prosa und kleine Unschärfen.

## Funde

### 1. Klasse 1: Die Bausperre der Anlage 3 endet im Modell mit der Straßenbaubewilligung für immer

`TirStrG.Bausperre.sperreBesteht`: Sobald die Rechtskraft am Stichtag eingetreten ist, gilt nur noch `bewilligungWirksam`; der Zweig
`anlage3Trasse` wird nicht mehr erreicht. Gegenbeispiel: `sperreBesteht ⟨none, true, some ⟨2025, 1, 1⟩, .nein⟩ ⟨2027, 1, 1⟩ = some .nein`.
§ 60 Abs 1 Satz 2 sagt „besteht … eine Bausperre“ und nennt kein Ende. Außer Kraft tritt nach Abs 7 nur die „Verordnung nach Abs. 1“;
Abs 8 ordnet für die Zeit der Wirksamkeit der Bewilligung etwas an und hebt die gesetzliche Sperre nicht auf. Dass sie nach Erlöschen
der Bewilligung weg ist, sagt der Text nirgends. Der Befund „ohne Frist“ und die Antwort zur Fünfjahresfrage („kraft Gesetzes“) passen
dazu nicht. Vorschlag: bei `anlage3Trasse` und unwirksamer Bewilligung `ja` oder mindestens `offen`, mit einem Beispiel.

### 2. Klasse 2: § 60 Abs 9 fehlt bei Bestand, Verbot und Beseitigung

Abs 9 nimmt öffentliche Wege von „Abs. 1 bis 8“ aus und wendet sie auf öffentliche Privatstraßen nur nach Feststellungsbescheid an.
Das berücksichtigt nur `zuVerordnen`. `Sperre` hat kein Feld für die Straße: Für einen öffentlichen Weg mit rechtskräftiger,
wirksamer Bewilligung liefert `sperreBesteht` `some .ja` (Abs 8 gilt dort nicht); ebenso setzen `zulassung` und
`beseitigungAufzutragen` die Anwendbarkeit stillschweigend voraus. Vorschlag: `erfasst` in `Sperre` mitführen oder die Annahme im
Kopf und in den Doc-Kommentaren nennen.

### 3. Klasse 3: Ersitzung in Niederösterreich, „jahrzehntelange Nutzung“ mit glattem Nein

`frage_noe_ersitzung` fragt nach jahrzehntelanger Nutzung und antwortet „Nein“. Belegt ist nur, dass ab dem Stichtag nicht ersessen
werden kann; ein vor Geltung des Verbots vollendetes Ersitzen beurteilt das Modell nicht. Der Satz „wie es vorher war, sagt es nicht“
widerspricht dem „Nein“ für genau diesen Fall. Außerdem nennt § 27 Abs 3 für die Novelle zum 1. 1. 2026 nur § 13b Abs 1; die Abs 4 und
5 sind also nicht erst damit neu (VwGH 2012/03/0178 behandelt das Verbot schon 2014). `none` vor 2026 ist vorsichtig, sollte aber so
erklärt werden. Vorschlag: Antwort „Nicht mehr neu erwerben; ob ein früher vollendetes Recht besteht, sagt das Modell nicht“.

### 4. Klasse 3: § 13b Abs 5 ohne Straßenart

`Wiederherstellung.Gegenstand.strassengrund` und `.strassenbauwerk` kennen keine Straßenart; `ersitzungAusgeschlossen` sagt auch für
den Grund einer Gemeindestraße `some true`. Abs 5 selbst nennt „Landesstraße“ nicht, steht aber im Paragraphen „Bauten an
Landesstraßen“. Ob er darüber hinaus gilt, ist eine Lesart. Sie steht weder im Doc-Kommentar noch unter den Wortlautfragen.

### 5. Klasse 3: § 59 ohne die Verweisung des Abs 2

`duldenNach59` sagt `some true`, ohne § 59 Abs 2 zu nennen. Er erklärt § 58 Abs 2 Satz 1 (Schonung) und Satz 3 (schriftliche Mitteilung
an die Eigentümer, dort für Boden- und Grundwasseruntersuchungen) für sinngemäß anwendbar. Ob die Duldung eine vorherige Mitteilung
voraussetzt, ist damit offen. Der Kopf führt Abs 2 als nicht modelliert; im Doc-Kommentar sollte stehen, dass `some true` diese
Anforderungen nicht prüft.

### 6. Klasse 4: Oberösterreich, „heute nötige Zustimmung“

`frage_ooe_zaun_neu`: § 18 Abs 2 spricht von „entgegen des Abs. 1 errichteten“ Bauwerken. Maßgeblich ist die beim Neubau nötige
Zustimmung, nicht die „heute nötige“.

### 7. Klasse 4: Stichtage in den Köpfen weiter gefasst als im Code

„Davor `none`“ (NÖ-Modul) gilt nicht für `genugtuung` und `rechteWiederhergestellt`; `Bausperre.zuzuerkennen`, `zuVerordnen`,
`verordnungGilt` und `zulassung` haben ebenfalls keinen Stichtag. Die Köpfe sollten sagen, welche Funktionen Rechenregeln ohne
Stichtag sind.

### 8. Klasse 4: Kleinigkeiten in Tirol

* `Bau.vorherBegonnen`: Der letzte Satz des Abs 4 stellt auf die „Erlassung einer Verordnung“ ab. Für die Sperre der Anlage 3 und für
  Abs 8 ist die Anwendung eine Analogie.
* `frage_tir_zubau_gesundheit`: Die Antwort sollte ausdrücklich sagen, dass erst nach der Bewilligung gebaut werden darf.

## Ohne Befund

* Grenztage nach Wortlaut nachgerechnet: fünfter Jahrestag `offen`, Tag danach `nein`; Rechtskraft beendet die Verordnung am selben Tag;
  NÖ drei Monate ab 12. 1. 2026 bis 13. 4.; OÖ Antrag 2. 3. 2026, am 13. 4. `nein`, am 14. 4. `ja`; Salzburg Zustellung 12. 1. 2026,
  Anrufung 13. 7. `ja`, 14. 7. `nein`.
* Satzzählung der Zitate und Schlüssel in § 60 Abs 4, § 73 Abs 2 und 3, § 16 Abs 1 und 2, § 26 Abs 2, § 11a Abs 4 und 5, § 18 Abs 1
  stimmt mit den Texten.
* Richtung der Bedingungen in `zuVerordnen`, `zulassung` (lit a oder lit b), `zuzuerkennen`, `veraeusserung`, `rueckerstattung`,
  `rechteWiederhergestellt` und `beseitigungAufzutragen` (OÖ) entspricht dem Wortlaut.
* Keine Doppelmodellierung innerhalb desselben Gesetzes gefunden; die Verweise in den geänderten Köpfen zeigen auf vorhandene Module.
* Stichproben der Einordnung „ohne Wirkung“: Tirol §§ 80 bis 83 und § 75, Salzburg § 47; bestätigt.
* Trefferlisten der VwGH-Normsuche zu Tirol § 73 (drei Rechtssätze zu 92/04/0069 und 90/06/0024) und zu Salzburg §§ 16 und 42 sowie
  NÖ § 11a (keine Treffer) nachgelesen; bestätigt. Die Entscheidung 2006/05/0060 wurde nicht erneut im Wortlaut geprüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `TirStrG.Bausperre.sperreBesteht`: Für Trassen der Anlage 3 nach Rechtskraft ohne wirksame Bewilligung `offen`; Beispiel ergänzt. |
| 2 | `Sperre` trägt die Straße; nach § 60 Abs 9 nicht erfasste Straßen geben `nein`. |
| 3 | `frage_noe_ersitzung` neu gefasst (neue Ersitzung; frühere nicht beurteilt); Kopf von `NOeStrG.Wiederherstellung` zu § 27 Abs 3 ergänzt. |
| 4 | `ersitzungAusgeschlossen` nimmt die Straßenart; andere als Landesstraßen `none`, als offene Lesart genannt. |
| 5 | `duldenNach59` nennt § 59 Abs 2 im Doc-Kommentar. |
| 6 | Antwort von `frage_ooe_zaun_neu` angepasst. |
| 7 | Die Köpfe nennen die Funktionen ohne Stichtag. |
| 8 | `Bau.vorherBegonnen` als Analogie für Anlage 3 und Abs 8 gekennzeichnet; Antwort zum Zubau nennt die Bewilligung. |
