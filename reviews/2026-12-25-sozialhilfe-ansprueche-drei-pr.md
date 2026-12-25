# Review vor dem Pull Request: Sozialhilfe-Ansprüche NÖ, Burgenland, Salzburg (25. 12. 2026)

Zuerst aus Gesetzestext, Fragen und Signaturen beantwortet, dann mit dem Modell verglichen. Nicht gebaut. Die Antworten der Fragen und
die Grenztage (zwei und vier Wochen, drei Monate, sechs Monate, 90 Tage, Strafrahmen, frühere Fristen in Salzburg) stimmen, bis auf die
Punkte unten. `tools/zitate.py` für die neuen Module und `NOeSHAG/Ersatz.lean`: OK. `tools/hinweise.py --nur-fehler`: 0 Fehler.
Abfragen wiederholt: `SHG Slbg 1975 §44` (VwGH) 4 Treffer wie angegeben; `SHG Bgld 2024` und `SAG NÖ 2019` 0 Treffer;
`--suchworte "Sozialhilfe dringend benachrichtigt"` 2 Treffer (2012/10/0111 und, zu OÖ, 2000/11/0119).

## Klasse 1: falsches Ergebnis

1. **`SbgSHG/Ansprueche.lean`, `fristEnde`: Die Sicherstellung verschlechtert das Ergebnis.** Der Zweig `sichergestellt` steht vor
   `heim` und vor der Prüfung der drei Jahre. `fristEnde true true ⟨2018,3,1⟩ ⟨2021,6,1⟩` ist `offen`, ohne Sicherstellung `laeuft`,
   obwohl beide Fassungen bei § 17 fünf Jahre geben. Ebenso außerhalb von § 17 innerhalb der drei Jahre (Hilfe 2018, Geltendmachung
   2021), wo das Modell ohne Sicherstellung `laeuft` sagt. Kleinste Korrektur: zuerst `heim` (bis fünf Jahre `laeuft`, danach bei
   Sicherstellung `offen`, sonst `abgelaufen`), dann `geltend.jahr ≤ hilfe.jahr + 3` (`laeuft`), erst dann der Zweig
   `sichergestellt`; ein Beispiel mit beiden Werten.
2. **`SbgSHG/Ansprueche.lean`, `uebergangCent`: Großeltern und Enkel bei Anzeigen nach der früheren Fassung.** § 45 Abs 2
   (`LSB40012695`): „Großeltern, Enkel und weiter entfernte Verwandte dürfen vorbehaltlich § 44a nicht zum Ersatz herangezogen
   werden.“ Für eine Anzeige 2015 gegen einen Großvater (`Verhaeltnis.sonstige`) gibt die Funktion den vollen Betrag, während
   `weiterEntfernteAusgenommenAlt` im selben Modul ihn ausnimmt. Nach der Lesart des Moduls (ein Ausschluss des Ersatzes sperrt
   auch den Übergang) muss das Ergebnis dort 0 bzw. bei offenem § 44a `none` sein. Kleinste Korrektur: Eingaben `weiterEntfernt` und
   `vorbehalt44a`, ausgewertet über `weiterEntfernteAusgenommenAlt anzeige`; Docstring nennt, dass § 45 Abs 3 früherer Fassung
   (zwei Jahre nach Eheschließung) nicht geprüft ist.

## Klasse 2: Widerspruch oder überzogene Aussage

3. **`Fragen/SozialhilfeAnsprueche.lean`, `fehler_der_behoerde`:** „**Annahme:** Verschulden und Gutglauben sind festgestellt.“ sagt
   das Gegenteil der Eingabe (`ohneVerschulden = ja`). Richtig: „Dass kein Verschulden vorliegt und die Leistung gutgläubig empfangen
   wurde, steht fest.“
4. **`BgldSHG/Ansprueche.lean`, Befunde:** Die Überschrift „Rückerstattungspflicht nur bei verletzter Anzeigepflicht“ ist ein
   Umkehrschluss; das Modell selbst sagt für andere Gründe `none`. Besser: „§ 20 Abs 2 ordnet die Rückerstattung nur für die
   verletzte Anzeigepflicht an; zu anderen Gründen sagt das Modell nichts“.
5. **`SbgSHG/Ansprueche.lean`, Befunde:** „Frühere Fassung: drei statt fünf Jahre außerhalb von Heimen“ und der Name
   `frist_frueher_kuerzer` lesen sich, als gälten außerhalb von Heimen heute fünf Jahre. Der Satz vergleicht nur § 17 mit den
   übrigen Hilfen innerhalb der früheren Fassung. Titel: „Frühere Fassung: drei Jahre außerhalb von § 17, fünf bei § 17“.

## Klasse 3: fehlende Prüfung

6. **`BgldSHG/Ansprueche.lean`, `uebergegangenCent`:** § 24 Abs 1 verlangt Ansprüche „zur Deckung des Lebensbedarfs“ für die Zeit der
   Hilfe. NÖ (`dientDemBedarf`) und Salzburg (`dientLebensbedarf`) fragen das, Burgenland nicht. Eingabe ergänzen.
7. **`BgldSHG/Ansprueche.lean`, `beitragsBasisCent`:** Die Ausnahmen des § 8 Abs 4 werden nicht gefragt; für die Tochter im Heim liefert
   die Funktion eine positive Basis. Docstring: „ohne die Ausnahmen des Abs 4 (`beitragAusgenommen`) und das Absehen nach Abs 5“.
8. **`NOeSHAG/Ansprueche.lean`, `abwesenheitAnzuzeigen`:** `.sonstige` bis 14 Tage ist `nein`. § 29 Abs 1 verlangt aber jede Änderung
   „der für die Leistung maßgeblichen Umstände, insbesondere“; eine kurze Abwesenheit kann eine solche sein (etwa beim Aufenthalt im
   Inland). Docstring: `nein` heißt nur „nicht als Abwesenheit anzuzeigen; die allgemeine Pflicht bleibt“.
9. **`NOeSHAG/Ansprueche.lean`, `uebergang`:** Dass für Schadenersatz dieselbe Zweckwidmung gilt („Abs. 1 gilt auch“), ist fest
   verdrahtet, steht aber nicht unter „Lesarten“. Dort ergänzen.
10. **`SbgSHG/Ansprueche.lean`, `uebergangCent`:** § 44 Abs 1 lässt nur „für die Dauer der Hilfeleistung“ übergehen. Der Parameter
    `anspruchCent` sagt das nicht. Docstring: Anteil für den Hilfezeitraum.
11. **`NOeSHAG/Ansprueche.lean`, `anspruchDritter`:** Hilfsbedürftigkeit und „eine der Sozialhilfeleistung entsprechende Hilfe“ (§ 38
    Abs 1) sind keine Eingaben. Im Docstring sagen, dass `dringend` sie mit umfasst, oder sie als Annahme nennen.

## Klasse 4: Text

12. **`NOeSHAG/Ersatz.lean`, „Geltungsbeginn“:** `NOeSHAG.Ansprueche.geltendmachbar` gibt es nicht; gemeint ist
    `dreijahresfristLaesstZu`. Der Bau der Webseite (Namen in Code-Schrift) wird daran scheitern.
13. **`Faelle/SozialhilfeDritte.lean`:** Die Überschrift nennt „Übergang“, ein Satz dazu fehlt. Wort streichen oder Satz ergänzen.
14. **`BgldSHG/Ansprueche.lean`, „Nicht modelliert“:** „§ 47 Abs 3 für andere als Z 3“ ergibt keinen Sinn (Abs 3 gilt nur für Z 3);
    streichen. Im Abschnitt „Geltungsbeginn“ fehlt `uebertretung` in der Liste der Funktionen ohne Datum.
15. **`Fragen`, `uebergang_2025`:** „Nein, nicht vor dem 15. September 2025 … Ab diesem Tag ja.“ Die Frage nach den Aufwendungen
    von 2025 ist teils zu bejahen („Nur zum Teil“ bzw. „Nein, nicht alle“), und „ja“ gilt nur, soweit § 24 Abs 1 und 3 erfüllt sind.
16. **`NOeSHAG/Ansprueche.lean`, Docstring `rueckerstattung_ohne_frist`:** „einem nicht gesicherter Ersatz“, richtig: „einem nicht
    gesicherten Ersatz“.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `fristEnde`: zuerst die Jahre beider Fassungen, Sicherstellung wirkt erst danach; Beispiele für beide Werte. |
| 2 | `uebergangCent` fragt `weiterEntfernt` und § 44a für Anzeigen bis 17. Juli 2020; als Lesart genannt, § 45 Abs 3 als nicht geprüft. |
| 3 bis 5 | Annahme der Frage, Befund Burgenland und Befund Salzburg umformuliert. |
| 6 | Nicht geändert an der Signatur: `uebergegangenCent` bildet Abs 2 und 3 ab, die Zweckbindung steht in Abs 1 (Anzeige nach Ermessen). Der Doc-Kommentar sagt das jetzt. |
| 7 bis 11 | Doc-Kommentare und Lesarten ergänzt. |
| 12 bis 16 | Deklarationsname, Fallüberschrift, Kopf, Antwort zum Übergang und Schreibfehler berichtigt. |
