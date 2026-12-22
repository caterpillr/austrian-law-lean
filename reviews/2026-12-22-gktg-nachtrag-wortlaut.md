# Review GKTG, Nachtrag zum Wortlaut (§§ 4, 6, 14 Abs 3, 17)

Stand: Nachtrag zu `GKTG/Amtshandlungen.lean`, `GKTG/Tarif.lean`, `Fragen/Notargebuehren.lean` und
`Faelle/Verlassenschaftsgebuehr.lean`. Geprüft gegen die zwischengespeicherten RIS-Texte von §§ 4, 5, 6, 14, 17 und 21 GKTG.
Keine RIS-Abrufe, kein Build, kein Gate; Zahlen von Hand nachgerechnet.

## Befunde

1. **Klasse 3, Rundung beim Hof**, `GKTG/Amtshandlungen.lean`, Docstring von `einzelgebuehr`.
   „einmal gerundet käme weniger heraus“ gilt nicht allgemein. Gegenbeispiel (Stand 2023, Bemessungsgrundlage 360 Euro, Hof,
   Sperre): § 14 Abs 1 gibt 2,80 Euro, 75 vH aufgerundet 2,10 Euro, das Doppelte 4,20 Euro; `vH 150 280` ist ebenfalls 420.
   `hof_rundung_lesarten` zeigt nur ein Beispiel mit Unterschied (1 000 Euro).
   Richtig wäre: „einmal gerundet kann weniger herauskommen (Beispiel `hof_rundung_lesarten`)“.

2. **Klasse 3, § 17 letzter Halbsatz ohne Inventar**, `Einzelakt.schaetzungZumInventar`, `einzelgebuehr`, `gesamt`.
   Der Text befreit nur Schätzungen, die „mit der Errichtung eines Inventars verbunden“ sind. Das Modell prüft nicht, ob ein
   Inventar vorliegt: `gesamt .vo2023 false 25000000 [.schaetzungZumInventar]` ist `some 0`, `einzelgebuehr` ebenso 0.
   Wer den Konstruktor wählt, ohne ein Inventar anzugeben, erhält still „keine Gebühr“. `verbundene_schaetzung_ohne_gebuehr`
   gilt deshalb auch für Listen ohne `.inventar`.
   Richtig wäre: `gesamt` gibt ohne `.inventar` in der Liste `none` (der Satz dann mit dieser Voraussetzung), oder die
   Docstrings von Konstruktor und Satz nennen das Inventar als Annahme, die das Modell nicht prüft (auch: Inventar außerhalb
   der Liste).

Weitere Funde der Klassen 1, 2 und 4 gibt es nicht.

## Geprüft ohne Befund

* **§ 17, übrige Wirkung des neuen Konstruktors:** `nach13`, `nach14bis17`, `teilakt_nie_teurer_als_verfahren` und
  `gesamt_hoechstens_13` bleiben richtig; der Fall ruft `zuschlag21` nur für die Todesfallaufnahme auf. `zuschlag21` gibt für
  die verbundene Schätzung `none` und begründet das als offen. 278 200 = 158 970 + 119 230 stimmt.
* **§ 4 zweiter Halbsatz:** `zahlungspflichtigAntrag182` gibt „ja“ nur für die vertretenen Personen, sonst „offen“ (kein
  Umkehrschluss); die Lesart steht im Docstring, die Grenze unter „Nicht modelliert“.
* **§ 14 Abs 3, Hof:** Die Lesart ist benannt, `kuerzung_hof_lesarten` zeigt den Unterschied (3 083,10 gegen 2 839,40 Euro).
  Die Zahlen in `hof_rundung_lesarten` (13,00 gegen 12,90 Euro) stimmen.
* **§ 6:** „ist … festzusetzen“ (Pflicht, Antrag oder von amtswegen, nicht unter der Hälfte) entspricht dem Wortlaut in
  Docstring und `frage_ueberschuldet`. Dass der Spielraum den Tarif als Randpunkt nennt, ist bei `Spielraum` ausgewiesen.
* **`frage_hoechstgebuehr`, `frage_nachtrag`:** Die Prosa zu §§ 5 und 21 und zu RES0000064 (mit dem Hinweis auf die
  Liegenschaft) sagt nicht mehr als Text und Rechtssatz, soweit dieser im Kopf wiedergegeben ist.
* **Fall:** 536 330 − 362 960 = 173 370; die Haftung aller drei nach § 4 beruht auf der Lesart „Erben sind Parteien“, die der
  folgende Punkt „Wer zahlt“ ausweist.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (`einzelgebuehr`, „weniger heraus“) | Docstring: „kann weniger herauskommen (Beispiel `hof_rundung_lesarten`)“. |
| 2 (`Einzelakt.schaetzungZumInventar` ohne Inventar) | `gesamt` gibt ohne `.inventar` `none`; `verbundene_schaetzung_ohne_gebuehr` setzt das Inventar voraus; Beispiel für den Fall ohne Inventar. `einzelgebuehr` bleibt 0 (der Akt heißt „zum Inventar“). |
