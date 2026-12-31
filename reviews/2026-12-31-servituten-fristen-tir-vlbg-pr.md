# Zweite Gegenprüfung: Tirol WWSG und Vorarlberg Servituten-Ablösungsgesetz (Holzbezug, UVP, Fristen)

## Geprüft

`TirWWSG/Holzbezug.lean`, `TirWWSG/Verfahren.lean`, `VlbgSAG/Verfahren.lean`, `Fragen/ServitutenTirVlbg.lean` gegen die gespeicherten
Gesetzestexte, LGBl Tirol Nr 41/2026 und LGBl Vorarlberg Nr 37/2025. Zuerst Text, Fragen und eigene Antworten, dann das Modell, zuletzt
die erste Gegenprüfung. Kein RIS-Abruf, kein `lake`-Lauf. Keine Rechtsauskunft.

Ohne Fund: die Schwelle „mehr als 20 ha“, die Wochen- und Dreimonatsfristen an den nachgerechneten Grenztagen, Art III Abs 3 LGBl
Tirol Nr 41/2026 (Verfahren bis 22. 5. 2026 eingeleitet: `none`), die Zitate der drei Modulköpfe gegen die geltenden Texte. OGH
5 Ob 81/25k (Grundbuch, Löschung von Weiderechten) und VwGH Ra 2026/07/0127 (§ 4 Abs 4 WWSG) berühren nichts Modelliertes.
Stichprobe „ohne Wirkung“: Tirol § 53 und Vorarlberg § 44 ändern nichts; Tirol § 38g ändert ein Ergebnis (Befund 1).

## Befunde

### 1 (Klasse 1): Reinweide im Ablösungsverfahren erhält „keine UVP“

`TirWWSG/Verfahren.lean`, `uvpPflichtig`: `rodungReineWeide` ist laut Docstring die Rodung „in einem Neuregulierungs- oder
Regulierungsverfahren“. § 38g erstreckt die §§ 38a bis 38f sinngemäß auf die Schaffung von Reinweide in einem Verfahren nach § 22 Abs 1
(Ablösung von Weiderechten; § 22 Abs 1 Satz 3 setzt die UVP voraus). Wer 30 ha in einer Ablösung rodet, muss nach dem Docstring `false`
eingeben und bekommt `some false`. Das Prüfblatt führt § 38g zu Unrecht als folgenlos. Dasselbe gilt für § 48 Abs 11.
Behebung: Docstring von `rodungReineWeide` auf „im Neuregulierungs- oder Regulierungsverfahren oder (§ 38g) im Verfahren nach § 22
Abs 1“ erweitern, `@key p38g` setzen, Beispiel ergänzen, § 38g unter „Nicht modelliert“ und im Prüfblatt streichen.

### 2 (Klasse 3): Höchstfristen der Behörde still verschoben

`planEnde` (Vorarlberg) und beide `entscheidungEnde` liefern nur das nach § 33 Abs 2 AVG verschobene Ende; `vlbg_plan_drei_jahre` legt
für 16. 7. 2025 den 17. 7. 2028 fest. Ob eine Höchstfrist der Behörde („spätestens drei Jahre“, „innerhalb von drei Monaten“) am freien
Tag weiterrückt, sagen weder Text noch ein gelesener Rechtssatz (`AGENTS.md`, „Fristen: Rahmen, Beginn, Richtung“).
Behebung: `Fristende.Ende.aus` zwischen rechnerischem und verschobenem Tag zurückgeben (wie `alsZugestellt`), Beispiele anpassen.

### 3 (Klasse 3): `beschwerde` macht aus Schweigen ein `.nein`

`VlbgSAG/Verfahren.lean`, `beschwerde` mit `.uvpFeststellung`: Standortgemeinde und ausländische Organisation erhalten `.nein`. § 43g
Abs 1 nennt sie dort nur nicht; `revision` und Tirol `beschwerdeFeststellung` geben dafür `none`. Eine Gemeinde, die selbst Eigentümerin
einer berechtigten Liegenschaft ist, hat nach § 43b Abs 3 Parteistellung.
Behebung: `none`; `vlbg_gemeinde_nicht_gegen_feststellung` und `frage_vlbg_gemeinde` entsprechend (die Antwort kann als „nicht aus
§ 43g“ bleiben).

### 4 (Klasse 3): Zwei-Wochen-Hinweis nach § 43 WWSG fehlt, obwohl `@key p43` ihn beansprucht

Kopf und § 43 nennen Einsicht (zwei Wochen) und Hinweis an der Amtstafel (zwei Wochen). `mindestTage` hat nur `planEinsicht`;
`amtstafelHinweis` gibt 42 (§ 38d Abs 3), also für den Hinweis nach § 43 bei 14 Tagen „nicht ausreichend“.
Behebung: Konstruktor `planAmtstafelHinweis => 14` (unabhängig von `neuesRecht`), `amtstafelHinweis` im Docstring auf § 38d Abs 3 und
§ 38f Abs 4 beschränkt benennen.

### 5 (Klasse 3): Antwort zur späten Meldung übergeht § 36

`frage_tir_spaete_meldung`: „Nein, der Gesetzestext nimmt Ihnen den Anspruch nicht.“ Wer Monate später meldet und inzwischen ohne
Inanspruchnahme des Servitutsrechts wieder aufgebaut hat, kann das verbaute Holz nicht nachfordern (§ 36, `nachforderung`).
Behebung: Satz ergänzen: „Haben Sie den Bau inzwischen ohne das Holzrecht wiederhergestellt, können Sie das verbaute oder ersparte Holz
nicht mehr nachfordern (§ 36).“

### 6 (Klasse 4)

`vlbg_gemeinde_nicht_gegen_feststellung` ist reines `rfl`, steht aber in „Befunde“ und Modultabelle, ohne als Entfaltung ausgewiesen zu
sein. `antragEnde` (Tirol) nimmt eine Zustellung vor der Einleitung an. Die Novelle LGBl Tirol Nr 41/2026 nennt in § 48 Abs 4 „§ 17b“
(vom RIS auf § 38b bereinigt), § 38f Abs 4 verweist noch auf „§ 17b Abs. 4“ und „§ 17e“: im Kopf vermerken (Kandidat für die Seite
„Fehler“). § 33 Abs 1: „bevor sie fällig sind“ erfasst dem Wortlaut nach auch einen urkundlichen Vorausbezug; die Annahme, dafür sage
der Text nichts, und `ausserplanmaessig` sollten das als Lesart nennen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (§ 38g) | `TirWWSG.Verfahren.uvpPflichtig` nennt im Docstring die Reinweide in Verfahren nach § 22 Abs 1; ebenso `VlbgSAG.Verfahren.uvpPflichtig` für § 43h (Verfahren nach § 9). |
| 3 (Höchstfristen der Behörde) | Beide `entscheidungEnde` und `VlbgSAG.Verfahren.planEnde` geben eine Spanne (`Fristende.Ende`); Beispiele angepasst. |
| 3 (Beschwerde gegen die UVP-Feststellung) | Für Standortgemeinde und ausländische Organisationen `none`; Satz heißt `vlbg_gemeinde_feststellung_ungeregelt`, Frage antwortet „offen“. |
| 3 (§ 43 Amtstafel) | Neuer Fall `planAmtstafelHinweis` (14 Tage), unabhängig von der Übergangsregel. |
| 3 (Frage zur späten Meldung) | Vorbehalt nach § 36 ergänzt. |
| 4 | Die Frage zum Vorausbezug nennt jetzt den Bezug über die Urkunde hinaus. Die Verweise auf §§ 17a, 17b und 17e stehen als offene Frage im Beitrag. Sonst nicht geändert. |
