# Review: Jagdgebiete und Jagdpacht in Vorarlberg und Burgenland, unabhängige Prüfung vor dem PR (25. 12. 2026)

Geprüft: `VbgJagdG/Jagdgebiet.lean`, `VbgJagdG/Pacht.lean`, `BgldJagdG/Jagdgebiet.lean`, `BgldJagdG/Pacht.lean` und die fünf
Fragen zu beiden Ländern in `Fragen/Jagdpacht.lean` (Steiermark und Tirol nicht). Normtext: RIS-Fassung vom 25. 12. 2026. Zuerst nur
Gesetzestext, Fragen und Signaturen, dann der Vergleich; die Datei `reviews/2026-12-25-jagdgebiet-pacht-vbg-bgld.md` erst danach.
Die Bibliothek wurde nicht gebaut; die Gegenbeispiele zu Fund 4, 5 und 6 sind mit `#eval` nachgerechnet.

**Funde: Klasse 1 (falsches Ergebnis): 3, Klasse 2: 1, Klasse 3: 4, Klasse 4: 5.**

## Eigene Antworten und Grenztage (Schritt 1)

116 ha mit 4 ha öffentlicher Straße und wilddichtem Zaun: nein (112 ha). Zwölf Jagdjahre: Eigenjagd ja, Genossenschaft sechs, nach
vorzeitigem Ende nur der Rest. 19 Jahre, zwei Kartenjahre: als Einzelpächter nein, als Mitglied einer Jagdgesellschaft möglich. Alte
Eigenjagd mit 150 ha: ja bei Gestaltung, Anmeldung und ungeteiltem Besitz. Drei Gesellschafter auf 200 ha: offen vertretbar. Letzte Tage
wie im Modell: 12. 2. 2030 (Anmeldung), 29. 3. 2030 (Widerspruch), 1. 4. 2026 und 1. 3. 2027 (Vorlage in Vorarlberg).

## Klasse 1: Falsche Ergebnisse

1. **`BgldJagdG/Jagdgebiet.lean`, `strasse_verbindet_nie`, `## Befunde`, `Verbindung.strasseOderGewaesser`.** Der Befund sagt:
   ‚Ein Punkt genügt, eine durchschneidende Straße nie‘. § 5 Abs 3 sagt für die durchschneidende Straße das Gegenteil: Wege, Straßen und
   Wasserläufe, „welche die Grundflächen durchschneiden, bilden keine Unterbrechung des Zusammenhanges“. Nur ihr Längenzug durch fremde
   Grundstücke stellt keinen Zusammenhang her. Der Konstruktor meint laut Doc-Kommentar den zweiten Fall, der Befund und der Satzname
   (auch in der Modultabelle) den ersten. Gegenbeispiel: Eine Straße quert die eigene Fläche; der Befund verneint den Zusammenhang, das
   Gesetz bejaht ihn. Vorschlag: eigener Konstruktor für die durchschnittene Fläche (`true`), Befund und Satzname auf den Längenzug
   durch fremde Grundstücke beschränken.

2. **`Fragen/Jagdpacht.lean`, `frage_bgld_paechter_kartenjahre`.** „Nein, nötig sind mindestens drei Jahre mit Jagdkarte“ gilt nicht
   für jeden Weg zur Pacht. § 35 Abs 2: Jagdleiter und Stellvertretung brauchen die Eignung nach § 34 Abs 1, „Die übrigen Mitglieder
   müssen volljährig sein und die Voraussetzungen des § 34 Abs. 1 Z 1 erbringen.“ Eine 19-Jährige mit zwei Kartenjahren kann also als
   übriges Mitglied einer Jagdgesellschaft mitpachten. Außerdem zählt Z 2 auch Jagdkarten anderer Bundesländer mit Eignungsprüfung; die
   Frage nennt nur burgenländische. Vorschlag: ‚Nein, nicht allein‘, mit der Annahme, dass keine andere Landesjagdkarte dazukommt, und dem
   Hinweis auf die Jagdgesellschaft (wie bei der steirischen Frage).

3. **`Fragen/Jagdpacht.lean`, `frage_vbg_pachtzeit_zwoelf`.** „Eine Genossenschaftsjagd wird nur auf sechs Jahre verpachtet.“ § 20
   Abs 2 Satz 2: Nach vorzeitiger Beendigung darf die Jagd „nur auf den Rest der Pachtzeit verpachtet werden“, also auch auf weniger als
   sechs Jagdjahre. Das Modell selbst gibt `nachverpachtungZulaessig 2 2 = ja`. Fund 11 des ersten Reviews hat den Zusatz verlangt, in
   der Antwort fehlt er noch. Vorschlag: ‚bei einem neuen Pachtverhältnis sechs; nach vorzeitigem Ende nur für den Rest‘.

## Klasse 2: Widerspruch und Schweigen als Nein

4. **`BgldJagdG/Jagdgebiet.lean`, `eigenjagd` gegen `teilung`.** Schrumpft ein festgestelltes Gebiet während der Jagdperiode unter
   300 ha, gibt `eigenjagd` sofort `some nein`: `eigenjagd ⟨2026,12,25⟩ ⟨2000000, true, ja, false, nein, true, false⟩`. Dasselbe Modul
   gibt für diesen Teil `teilung false false 2000000 = .nichtGeregelt`. Nach § 6 Abs 2 wird er nur „über Antrag des Jagdausschusses“
   zugewiesen, und auch unter 115 ha fällt er ohne Antrag erst „mit Beginn des nächsten Jagdjahres“ zu. Vorschlag: Eingabe ‚nach der
   Feststellung verkleinert‘, die auf `teilung` bzw. `offen` führt, oder im Doc-Kommentar sagen, dass `eigenjagd` nur für die unveränderte
   Fläche gilt.

## Klasse 3: Fehlende oder zusätzliche Voraussetzung

5. **`BgldJagdG/Jagdgebiet.lean`, `eigenjagd`, vor dem 1. 2. 2023.** Für umfriedete Eigenjagdgebiete bestand die Befugnis ohne
   Mindestfläche (§ 10 Abs 3 Satz 2). `eigenjagd ⟨2022,1,1⟩ ⟨1000000, …⟩ = some nein`, obwohl die Funktion Tage ab dem 1. 5. 2017
   annimmt. Die Begründung des ersten Reviews (‚läuft durch die Auflassung leer‘) gilt erst ab dem 1. 2. 2023. Vorschlag: Stichtag im
   Doc-Kommentar nennen und das Nein davor auf nicht umfriedete Gebiete beschränken.

6. **`BgldJagdG/Jagdgebiet.lean`, `Anspruch.warAnerkannt`.** Der Doc-Kommentar verlangt, dass das Recht in der abgelaufenen Periode
   ‚trotz weniger als 300 ha‘ anerkannt war. In § 4 Abs 2 beschreibt „weniger als 300 ha umfasst“ die Fläche heute; der Nachsatz über
   veräußerte Teile und die „Restfläche“ zeigt, dass sie früher größer gewesen sein kann. Wer 350 ha anerkannt hatte und unwesentlich
   verkauft hat, würde nach dem Kommentar `false` eingeben und `nein` bekommen. Vorschlag: ‚war in der abgelaufenen Jagdperiode anerkannt‘.

7. **`BgldJagdG/Pacht.lean`, `kautionZuErgaenzen`.** § 47 Abs 5 nennt das Sinken der Kaution „infolge ihrer Verwendung oder aus anderen
   Gründen, wie zB“ durch Wertsicherung. Ob die 95-%-Grenze des Abs 6 bei einem wertgesicherten Vertrag auch gilt, wenn die Kaution durch
   eine Verwendung auf 96 % gesunken ist, sagt der Text nicht eindeutig. Das Modell entscheidet still mit `false`. Vorschlag: Lesart im
   Doc-Kommentar und im Befund nennen oder diesen Fall offen führen.

8. **`Fragen/Jagdpacht.lean`, `frage_bgld_alte_eigenjagd`.** Die Frage spricht von der Familie, also von mehreren Eigentümern. § 4
   Abs 1 Satz 4 verlangt dann: „muss jedoch der Besitz räumlich ungeteilt sein“. Die Antwort nennt das nicht (unter ‚Nicht modelliert‘
   steht es). Vorschlag: als Bedingung in die Antwort.

## Klasse 4: Text

9. **`VbgJagdG/Jagdgebiet.lean`, `entgeltAn`.** § 9 Abs 4 schuldet ein Entgelt nur, „soweit sie anrechenbar sind (§ 6)“. Weder
   Doc-Kommentar noch ‚Nicht modelliert‘ nennen das; die Funktion nennt auch für eine Straße einen Empfänger.

10. **Satznamen.** AGENTS.md verlangt projektweit eindeutige Namen. Mehrfach vorhanden sind `zweidrittel_grenze`, `ausschluss_grenzen`,
    `anhoerung_grenze`, `teilung_faelle`, `vor_inkrafttreten` (in beiden neuen Gebietsmodulen), `hoechstzahl_grenzen` und
    `fenster_beispiel`; `hoechstzahl_grenzen` und `fenster_beispiel` stehen auch in Befunden bzw. in der Modultabelle.

11. **‚Nicht modelliert‘ in den Burgenland-Modulen.** § 11 Abs 3 (aufgelassenes Wildgehege: auf Antrag Eigenjagd für die restliche
    Periode) und § 15 Abs 2 (Pflicht zur Vereinigung unter 115 ha) fehlen.

12. **`frage_vbg_eigenjagd_flaeche`.** Die Ausnahme des § 6 Abs 4 lit d für vorübergehend zum Schutz gegen Wildschäden eingezäunte
    Waldflächen fehlt in der Antwort.

13. **`BgldJagdG/Pacht.lean`, `verpachtungsform`.** Bei mehr Ja-Stimmen als abgegebenen Stimmen (unmögliche Eingabe) kommt
    `some .versteigerung` statt `none`.

## Nachgelesen ohne Fund

* **Frühere Fassungen von §§ 9 und 10 Vbg** (im Prüfblatt ‚nicht gelesen‘): § 9 zum 1. 1. 2019 (`LVB40007365`) ist bis auf einen
  Tippfehler gleich; § 10 zum 1. 1. 2022 (`LVB40007366`) hat denselben Abs 3, nur Abs 4 ohne den Registersatz. Für `entgeltAn` und
  `wirksamAb` ist kein Stichtag nötig. Fassungen vor diesen Dokumenten sind nicht gelesen.
* **Ohne Wirkung bzw. nicht modelliert:** Bgld § 9 (Genossenschaftsjagdgebiet), § 17 (späterer Wegfall des Vorpachtrechts), § 37
  (Anzeige und Aufhebung des Beschlusses): ändern kein Ergebnis der Funktionen, soweit diese den Beschluss bzw. die Feststellung selbst
  beurteilen. Zu § 11 siehe Fund 11. § 171 betrifft alte Bescheide und Verfahren.
* **Rechtsprechung wiederholt:** VwGH „JagdG Vlbg 1988 §20“ (vier Rechtssätze zu 2000/17/0156 und 94/17/0137) und „JagdG Bgld 2017
  §170“ (vier Treffer, Ra 2025/03/0050 wörtlich wie im Befund).

## Erledigung

| Nr. | Was geschehen ist |
|---|---|
| 1 | Konstruktor `durchschnitten` (kein Unterbrechen); Befund und Satzname auf den Längenzug durch fremde Gründe beschränkt. |
| 2 | Antwort: „nicht allein“, ohne andere Landesjagdkarte, mit Hinweis auf die Jagdgesellschaft. |
| 3 | Antwort nennt den Rest der Pachtzeit nach vorzeitigem Ende. |
| 4 | `Anspruch` beschreibt die Fläche, die für die Feststellung maßgeblich ist; Verkleinerung danach behandelt `teilung`. |
| 5 | `eigenjagd` gibt vor dem 1. Februar 2023 statt eines Nein wegen der Fläche `offen`. |
| 6, 9, 11 | Doc-Kommentare und „Nicht modelliert“ ergänzt. |
| 7 | 95-%-Grenze nach Verwendung als Lesart genannt. |
| 8, 12 | Antworten ergänzt. |
| 10 | Sätze umbenannt. |
| 13 | `verpachtungsform` gibt bei mehr Ja-Stimmen als abgegebenen `none`. |

Keine Rechtsauskunft.
