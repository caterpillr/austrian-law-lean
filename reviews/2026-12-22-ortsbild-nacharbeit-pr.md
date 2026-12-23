# Semantische Prüfung: Ortsbildschutz Tirol, Salzburg, Steiermark, Kärnten (vor dem PR), 22. 12. 2026

Gegenstand: `AustrianLawLean/{TirOBG,SbgOBG,StmkOBG,KtnOBG}/`, `AustrianLawLean/Ortsbild/`, `AustrianLawLean/Fragen/Ortsbild.lean`.
Geprüft gegen die Gesetzestexte (RIS, 22. 12. 2026) und Rechtssätze. Kein Lean-Build; Gegenbeispiele sind am Code nachgelesen.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund. Die Strafrahmen, Fristen (zwei und vier Wochen, zwei Monate),
Abstände (50 m, 300 m) und Höchstdauern stimmen mit dem Wortlaut.

## Klasse 2: Widerspruch zwischen Text und Modell oder Prosa

**2.1 `Ortsbild/Verjaehrung.lean`, `pruefeDauer`.** Ohne eingetragene Handlung ist das Ergebnis `verfolgungsverjaehrt`, auch
wenn das Jahr noch läuft. Gegenbeispiel: Ende 1. 3. 2027, `handlungen := []`, Straferkenntnis am 1. 6. 2027. Das Erkenntnis ist
selbst eine Amtshandlung gegen den Beschuldigten (§ 32 Abs 2 VStG) und wahrt die Frist. Die Konvention stammt aus
`VStG.Verjaehrung.pruefe`; sie steht hier nirgends. Vorschlag: in `pruefeDauer` `erlassen :: handlungen` als Handlungen der
Jahresfrist prüfen, oder im Doc-Kommentar verlangen, dass `handlungen` das Erkenntnis enthält.

**2.2 `Ortsbild/Anzeige.lean`, `darfBeginnen`.** Eine Zustimmung nach Ablauf der Frist macht eine rechtzeitige Untersagung
„offen“. Gegenbeispiel: `darfBeginnen ⟨2027,3,4⟩ (some ⟨2027,2,1⟩) (some ⟨2027,4,1⟩) ⟨2027,5,1⟩ = .offen`. § 5 Abs 1 Salzburg
und § 9 Abs 5 K-OBG lassen die Freigabe nur „vor Ablauf“ der Frist zählen, also ist die Antwort `nein`. § 7a Abs 4 K-OBG nennt
keine solche Grenze. Vorschlag: die Grenze vom Aufrufer mitgeben (Salzburg, Einfriedung: Freigabe nur bis `e.spaet`).

**2.3 `SbgOBG/Bewilligung.lean`, `bautenBewilligen`.** § 12 Abs 2: „darf unbeschadet der sonstigen dafür geltenden Vorschriften
nur erteilt werden, wenn“. Das sind notwendige Bedingungen; das Modell gibt `.ja`. Vorschlag: `nein`, wenn eine Bedingung
feststeht zu fehlen, sonst `offen`; Beispiele anpassen. Für `bewilligenImSchutzgebiet` (§ 15 Abs 4, ebenfalls „nur … wenn“) die
Lesart nennen, dass die sinngemäße Anwendung von § 6 Abs 3 die Bedingung hinreichend macht, oder ebenso ändern.

**2.4 `SbgOBG/Strafen.lean`, `ersatz_hoechstens_fuenf`.** Doc-Kommentar: „Die Ersatzfreiheitsstrafe ist in keinem Fall länger
als fünf Wochen und nie kürzer als eine.“ § 37 Abs 2 nennt nur Höchstmaße; eine Ersatzstrafe von zwei Tagen ist möglich.
Vorschlag: „Das Höchstmaß … beträgt mindestens eine und höchstens fünf Wochen.“

**2.5 `TirOBG/Strafen.lean`, „Nicht modelliert“.** „lit. b und c für Gebäude und Bereiche, die erst erklärt werden sollen (§ 6):
nur die Lage `entwurfAufgelegt`.“ `entwurfAufgelegt` bildet § 18 (Zonen) ab. Die Gebäude unter Mitteilung nach § 6 sind gar nicht
abgebildet: Für sie liefert das Modell beim Abbruch keinen Verstoß, obwohl § 43 lit. a ihn nennt. Vorschlag: „Gebäude unter
Mitteilung nach § 6 (lit. a und b) sind nicht modelliert; Bereiche nach § 18: Lage `entwurfAufgelegt`.“

**2.6 `KtnOBG/Bewilligung.lean`, `verfahren` (Plakatständer).** Art II Abs 2 LGBl. Nr. 11/2014 (Anlage): Bestehende
rechtskräftige Bewilligungen für nicht ortsfeste Plakatständer bleiben unberührt. Das Modell verlangt immer die Anzeige, und
„Nicht modelliert“ nennt nur die Fiktionen von 1990. Vorschlag: Art II Abs 2 und 3 LGBl. Nr. 11/2014 dort nennen.

## Klasse 3: Prosa weiter als Modell oder Text

**3.1 `Fragen/Ortsbild.lean`, `kaernten_staender`.** „Nein … er ist aber nach § 7a anzuzeigen.“ Es fehlt, dass das Aufstellen nur
dort zulässig ist, wo die Verordnung nach § 5 Abs 3 es zulässt (`darfAufstellen` führt das als Eingabe). Vorschlag: Satz ergänzen.

**3.2 `SbgOBG/Bewilligung.lean`, `zuUntersagen`, `anlageBewilligen`.** Im Ensembleschutzgebiet der Stadt Salzburg gilt nach
§ 34 Abs 2 ein strengerer Maßstab (Beeinträchtigung oder erheblich verminderte Wahrnehmbarkeit). Die Doc-Kommentare nennen nur
die Ausnahme Ortsbildschutzgebiet; „§ 29 bis § 35“ unter „Nicht modelliert“ reicht dafür nicht. Vorschlag: „außer im
Ensembleschutzgebiet (§ 34 Abs 2)“.

**3.3 `SbgOBG/Bewilligung.lean`, `darfAnbringen`.** Im Ortsbildschutzgebiet ist das Ergebnis stets `nein`, auch wo `verfahren`
wegen einer Ausnahme des § 9 `offen` sagt, und es gibt keine Eingabe für eine erteilte Bewilligung. Vorschlag: Doc-Kommentar
„setzt voraus: keine Ausnahme nach § 9 und keine erteilte Bewilligung“.

**3.4 `StmkOBG/Bewilligung.lean`, `folge`.** `folge true false .ja = .bleibt`. § 8 Abs 2 Satz 2 (Wiedererrichtung) hat den
Vorbehalt der nachträglichen Bewilligung nicht; er steht nur in Satz 1. Vorschlag: als Lesart ausweisen oder `offen`.

**3.5 `SbgOBG/Strafen.lean`, Kopf (VwGH 93/06/0241).** „für § 37 Abs 1 Z 1 und 2 nur eine Analogie“: Der Rechtssatz zum
Plakatwechsel betrifft nur die Strafbarkeit der Anlage (Z 2). Nach geltendem Recht braucht ein Plakat auf einer nicht
bewilligten Anlage selbst eine Anzeige (§ 9 Abs 1 Z 1 gilt nur für bewilligte), Z 1 kann also erfüllt sein. Vorschlag: auf Z 2
beschränken.

## Klasse 4: Kleinere Unschärfen

* `TirOBG/Bewilligung.lean`, „Nicht modelliert“: § 7 Abs 1 (Bewilligungsvoraussetzungen) und § 24 fehlen. `Vorhaben.umbau`
  nennt nur Gebäude; die Änderung sonstiger Anlagen (§ 17 Abs 1 lit c) kommt nirgends vor.
* `TirOBG/Strafen.lean`: Taten vor dem 1. 1. 2021 (SOG 2003, § 48) sind nicht genannt.
* `TirOBG/Bewilligung.lean`, Befund „Ausweichregel“: „in der Schutzzone (§ 19 Abs 3)“ ergänzen.
* `KtnOBG/Bewilligung.lean`: § 7 Abs 3 fehlt unter „Nicht modelliert“. `KtnOBG/Strafen.lean`: Dass der Ortsbereich (§ 3 Abs 1)
  vorausgesetzt ist, steht nicht da.
* `StmkOBG/Bewilligung.lean`, `verfahren`: `geschuetzt` sollte auch bei `andereVeraenderung` den betroffenen Teil meinen
  (§ 3 Abs 1 „ganz oder teilweise“).

## Rechtsprechung: Ergänzungen (kein Fehler)

Keine gelesene Entscheidung widerspricht einem `nein` oder entscheidet ein `offen` des geltenden Gesetzes unmittelbar.

* Salzburg, nachträgliche Bewilligung: VwGH 93/06/0241 (Stammrechtssatz wie 89/06/0114, zum Gesetz 1975): Für das Tatbild ist
  maßgebend, dass im Tatzeitraum keine Bewilligung bestanden hat. Als Analogie in der Lesart nennen.
* Kärnten, `bewilligen`: VwGH 92/05/0047 (keine Abwägung mit wirtschaftlichen Interessen bei § 6 Abs 1 und 5) stützt das `nein`.

Die übrigen geprüften Zitate (VwGH Ra 2019/06/0059, Ra 2018/06/0055, Ra 2021/06/0232, 2008/05/0078, 89/06/0114; LVwG Kärnten
KLVwG-2706/4/2015) tragen, was die Köpfe sagen.

## Erledigung

Jeder Fund wurde am Gesetzestext nachgeprüft.

| Fund | Erledigung |
|---|---|
| 2.1 Jahresfrist ohne eingetragene Handlung | Behoben: `pruefeDauer` zählt das Straferkenntnis zu den Handlungen (§ 32 Abs 2 VStG), mit Beispiel. |
| 2.2 Zustimmung nach Fristablauf | Behoben: `darfBeginnen` hat den Schalter „Freigabe nur vor Ablauf“ (Salzburg § 5 Abs 1, K-OBG § 9 Abs 5 ja, § 7a Abs 4 nein), mit Gegenbeispiel. |
| 2.3 `bautenBewilligen` | Behoben: notwendige Bedingungen, `nein` oder `offen`; ebenso `bewilligenImSchutzgebiet` (§ 15 Abs 4). |
| 2.4 Ersatzfreiheitsstrafe | Behoben: Die Aussage betrifft das Höchstmaß. |
| 2.5 § 6 SOG 2021 | Behoben: Gebäude unter Mitteilung stehen als nicht modelliert. |
| 2.6 Art II LGBl. Nr. 11/2014 | Behoben: Abs 2 und 3 unter „Nicht modelliert“. |
| 3.1 Kärntner Plakatständer | Behoben: Frage nennt die Verordnung nach § 5 Abs 3. |
| 3.2 Ensembleschutzgebiet | Behoben: § 34 Abs 2 in beiden Doc-Kommentaren. |
| 3.3 `darfAnbringen` im Schutzgebiet | Behoben: Eingabe, ob Bewilligung oder Ausnahme vorliegt, statt festem `nein`. |
| 3.4 Stmk, nachträgliche Bewilligung nach Abbruch | Behoben: `offen` (§ 8 Abs 2 Satz 2 hat den Vorbehalt nicht). |
| 3.5 VwGH 93/06/0241 | Behoben: als Analogie auf die Anlage (Z 2) beschränkt. |
| Klasse 4 | Ergänzt (§§ 7 Abs 1, 17 Abs 1 lit c, 24 SOG; Taten vor 2021; § 7 Abs 2 und 3 K-OBG; Ortsbereich bei den Kärntner Strafen; Stmk `geschuetzt`). |
| Zusätzliche Satzprüfung: Salzburger nachträgliche Bewilligung ergab „dauert“, die Prosa sagte offen | Behoben: `pruefeVerjaehrungMitBewilligung` gibt `none`, wo die beiden Lesarten auseinandergehen; die Frage nutzt sie. |
| Zusätzliche Satzprüfung: `bewilligung_heisst_strafbar` schwächer als die Prosa | Behoben: Der Satz nennt lit. b oder c. |
| Zusätzliche Satzprüfung: Schweigen als „strafbar“ bei § 15 Abs 3 K-OBG | Behoben: `nein` oder `offen`. |
| Zusätzliche Satzprüfung: Sätze aus der Definition als Befunde, Lesart zu § 5 SOG ungenannt, Befund in `site/befunde.md` zu weit | Als „ausgewiesen“ gekennzeichnet; Lesart genannt; Befund auf Herstellung und Durchführung und die höchste Strafe je Land eingeschränkt. |

Offen geblieben: die unmögliche Eingabe „Ortsbildschutzgebiet und Altstadt-Ausnahme zugleich“ (Salzburg) wird weiter nur benannt.

## Nachprüfung vor dem PR (23. 12. 2026)

| Fund | Erledigung |
|---|---|
| Klasse 2, `SbgOBG.Bewilligung.verfahren`: Die Ausnahmen der Ortsbildschutz-Befreiungsverordnung (LGBl Nr 11/2000, § 9 Abs 2) fehlten; für ein Veranstaltungsplakat am Veranstaltungsort kam `anzeige` heraus. | Behoben: Eingabe `befreiungsverordnung` mit Wortlaut im Kopf, Beispiele für alle Ausgänge, Frage `salzburg_ballplakat`; § 39 Abs 8 damit geklärt. |
