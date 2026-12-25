# Review: Steiermärkisches GVBG 1962, Entgeltfortzahlung, Urlaub, Ende des Dienstverhältnisses (25. 12. 2026)

Keine Rechtsauskunft. Semantische Gegenprüfung nach `.agents/skills/semantische-pruefung`: zuerst eigene Antworten aus
dem Gesetzestext (RIS, Fassung vom 25. 12. 2026), dann Vergleich mit dem Modell.

Geprüft: `StmkGVBG/Entgeltfortzahlung.lean` (§ 24), `StmkGVBG/Urlaub.lean` (§§ 26, 26a, 26b, 26h),
`StmkGVBG/Ende.lean` (§§ 27, 36 Abs 2, 38), `GemVBG/Endtermin.lean`, die steirischen Fragen in
`Fragen/GemeindeBediensteteBezug.lean`. Die Salzburger Module sind nicht Gegenstand. Die Beispielwerte zu den Funden
wurden durch Auswerten der Funktionen bestätigt.

Die Antworten zu den steirischen Fragen (drei Monate bei sieben Jahren; 240 Stunden erst ab 2029; Austritt offen; das
Vierfache nach zwölf Jahren) stimmen. Zur Verfallsfrage siehe Fund 11.

## Klasse 1 (falsches Ergebnis)

1. **`Ende.abfertigungDemGrunde`, § 38 Abs 2 Z 7 zweiter Halbsatz.** „…, oder wenn der Dienstnehmer aus dem
   Vertragsdienstverhältnis unmittelbar in ein Vertragsdienstverhältnis zum Bund, … oder in ein öffentlich-rechtliches
   Dienstverhältnis übernommen wird“ ist ein eigener Ausschlussgrund, nicht an die einverständliche Auflösung gebunden.
   Das Modell liest `uebernahme` nur bei `.einvernehmlich`: `(.kuendigungDienstgeber false)` mit `uebernahme := true`
   gibt `some .ja`, ebenso `.entlassung false` und `.austritt true`. Außerdem hat `Beendigung` keinen Fall für die
   Übernahme in ein öffentlich-rechtliches Dienstverhältnis (§ 33 Abs 1). Vorschlag: `uebernahme` vor allen Arten
   auswerten.
2. **`Ende.ersatzJahr` bei `.verlust`, § 37 Abs 3 und 4.** Dort gilt das Dienstverhältnis als aufgelöst „und jeder
   Anspruch des Vertragsbediensteten aus dem Dienstvertrag als erloschen“. Das Modell gibt eine anteilige
   Ersatzleistung (`.anteil 36200 73000` im Beispiel 200 Stunden, 181 Tage). Nach dem Wortlaut gibt es keine; ob
   Unionsrecht dem entgegensteht, wäre ein eigener Ausgang und eine Spannung.
3. **`Entgeltfortzahlung.fortzahlung`, Verlängerung bei Unfall.** § 24 Abs 1 Satz 2 bis 4 verlängert nur, „wenn die
   Krankheit die Folge“ der Schädigung ist. Die Funktion wendet `verlaengerungHalbe b` auch bei `ursache = .unfall` an:
   ein Unfall mit `⟨true, 80, 0⟩` gibt den doppelten Zeitraum. Das Beispiel nach `stmk_verspaetet_ende_nach_ablauf`
   (Deckel, `.unfall`, `⟨true, 80, 0⟩`, Faktor 4) legt dieses Ergebnis fest.
4. **`Ende.innerhalbZweiJahre`, Fristende am Wochenende.** Die Kündigung ist eine Erklärung am Ende einer Frist
   (§ 903 ABGB; Arbeitsregel: vorwärts laufende Frist mit Handlung nicht still unverschoben lassen). Ereignis
   8. 1. 2026, zweiter Jahrestag Samstag, 8. 1. 2028: Kündigung am Montag, 10. 1. 2028, gibt `false`. Richtig wäre
   mindestens offen. Die Lesart „keine Verschiebung“ steht im Kopf nur für das Ende des Dienstverhältnisses, nicht
   für diese Frist; Feiertage fehlen ebenso.
5. **`verstaendigungRechtzeitig` und `rechtzeitigVorKarenzEnde`, Sonntag.** Die Sonderregel prüft nur den Montag. Bei
   Sprüngen der Monatsrechnung ist das nicht monoton. Verhinderung seit 31. 5. 2025 (Ablauf 30. 5. 2026):
   Verständigung Samstag 28. 2. 2026 `ja`, Sonntag 1. 3. `nein`, Montag 2. 3. `offen`. Dasselbe bei Karenzende
   30. 5. 2026. Der Doc-Kommentar verspricht „an einem Montag (bzw. Sonntag)“ offen.

## Klasse 2 (irreführend)

6. **`endeAbs9`: Voraussetzung „ein Jahr gedauert“.** Ob die Verhinderung bis zum Ablauf angedauert hat, ist weder
   Eingabe noch genannte Annahme. `endeAbs9 ⟨2027,3,1⟩ ⟨2027,10,1⟩ false true` (Dienst wieder angetreten,
   rechtzeitige Verständigung) gibt `.mitAblauf 29. 2. 2028`. `wiederAngetreten` wird in diesem Zweig nicht gelesen.
   Auch die Zusammenrechnung nach Abs 9 Satz 2 (Rückfall innerhalb von sechs Monaten) fehlt und steht nicht unter
   „Nicht modelliert“; `jahresablauf` setzt eine ununterbrochene Verhinderung voraus.
7. **`Urlaub.anpassung`, § 26a Abs 2 Satz 2 fehlt.** „Nicht verfallene Ansprüche auf Erholungsurlaub aus
   vorangegangenen Kalenderjahren bleiben davon unberührt.“ Weder Zitat noch Doc-Kommentar nennen die Ausnahme; „nicht
   verbrauchte Stunden“ lädt dazu ein, auch den Übertrag umzurechnen.
8. **§ 27 Abs 5 (Vorjahre).** Die Lesart „Abs 3 und 5“ sagt, „das Modell gibt dort `offen`“. Es gibt keine Funktion für
   Abs 5, also auch keinen solchen Ausgang. Abs 5 fehlt zugleich unter „Nicht modelliert“.
9. **`eintrittsjahr` bei Befristung im selben Jahr.** Beginnt und endet ein befristetes Dienstverhältnis im selben Jahr,
   zählen nur die begonnenen Monate bis zum Ende (§ 26 Abs 3 und 5). Die Funktion zählt immer bis 31. 12. (Beginn
   1. 3. 2027: 167 Stunden, auch wenn das Verhältnis am 31. 5. endet). Die Annahme „läuft bis Jahresende“ gehört in den
   Doc-Kommentar.
10. **`belassung`, § 24 Abs 6 Satz 3.** „Abs. 4 findet sinngemäß Anwendung“ (Zusammenrechnung bei neuerlicher
    Verhinderung) ist weder zitiert noch modelliert noch unter „Nicht modelliert“. Die Funktion gibt sonst `voll`, obwohl
    die zwei Wochen oder der Monat schon verbraucht sein können.
11. **`verfallen` und die Verfallsfrage, Mehrurlaub.** C-684/16 schützt den Mindesturlaub von vier Wochen. Für den
    darüber hinausgehenden Teil (bei 200 Stunden und voller Beschäftigung eine Woche) ordnet § 26h den Verfall an, und
    das steht fest. Das Modell gibt für alles `offen`. Der Kopf sagt „nicht getrennt“, die Antwort in `Fragen` sollte den
    verfallenen Mehrurlaub ebenfalls nennen.

## Klasse 3 und 4 (klein)

* `jahresablauf ⟨2028,2,29⟩` gibt 27. 2. 2029; nach der Zählweise des § 902 Abs 2 ABGB liegt der 28. 2. 2029 näher.
  `belassung` mit Beginn 31. 1. gibt schon am 28. 2. `keine`. Beide Randfälle besser als Lesart nennen oder offen lassen.
* `ersatzJahr` rechnet auch bei befristeten Verhältnissen nach Tagen; § 26 Abs 5 bestimmt für deren letztes Jahr
  Zwölftel je begonnenem Monat. Das Verhältnis der beiden Regeln ist nicht erwähnt.
* `ersatzJahr` gibt beim unbegründeten Austritt `unionsrechtOffen` auch dann, wenn der anteilige Mindesturlaub schon
  verbraucht ist (dann steht „nichts“ fest).
* Befund „Endtermin nie vor der Frist“: „nie“ ist durch Beispiele (`stmk_endtermin_nach_frist_beispiele`) nicht bewiesen;
  Allsatz ergänzen oder „in den Beispielen“.
* Spannung zum Austritt: `stmk_austritt_mindest` zeigt nur die Rechnung nach RS0133974, nicht den Unterschied zum
  Wortlaut.
* `stmk_abfertigung_eigenkuendigung` entfaltet nur die Definition und hat mit den zwei Jahren nichts zu tun; er sollte
  nicht Schlüsselsatz in Befund und Modultabelle sein.
* § 1b GVBG wendet § 38 Abs 3 Z 1 auf eingetragene Partnerinnen und Partner an; das Modul nennt das nicht.
* § 1 Abs 7 GVBG wendet subsidiär die in § 305 Abs 1 Z 6 und 7 Stmk. L-DBR genannten Gesetze an (Landes-VBG 1974, VBG
  1948 als Landesgesetz). Das steht in keinem der Module; die beiden Gesetze wurden auch in diesem Review nicht gelesen.
* § 39 (günstigere Sonderverträge) fehlt unter „Nicht modelliert“.
* `fortsetzung` nimmt eine neue Verhinderung vor dem Wiederantritt an und gibt `true`.
* Kopf von `Urlaub.lean`: „sind die nicht verbrauchten Stunden „mit demselben Faktor vervielfacht werden …““ ist
  sprachlich schief.

## Rechtsprechung und Abgrenzungen

* C-233/20: Der zitierte Satz entspricht der Antwort des EuGH im Volltext (CELLAR, 62020CJ0233).
* RS0133974 (8 ObA 95/21k u. a.): Zitat, ECLI und Reichweite (vier Wochen, UrlG) stimmen; die Übertragung ist als
  Analogie gekennzeichnet.
* Ro 2020/12/0013: Der Rechtssatz J03 verlangt Aufforderung und Hinweis auf den Verfall; er stützt die Darstellung.
* Stichproben der im Kopf genannten Abfragen (‚Gemeinde-Vertragsbedienstetengesetz AND Urlaub‘, Rechtssätze Justiz;
  ‚Gemeindevertragsbedienstetengesetz AND Abfertigung‘, Entscheidungstexte Justiz): keine Treffer, wie angegeben.
* Ohne Wirkung bestätigt: § 41a (nur Verjährung), § 41b (befristete Zulage, Nebengebühr), Art. II der Novelle 1986 (nur
  Urlaub 1984). Die Betriebliche Mitarbeitervorsorge gilt für Gemeinden nicht (§ 1 Abs 2 Z 1 BMSVG, NOR40232291);
  § 38 hat also keine Stichtagsgrenze wie in Salzburg.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Übernahme schließt bei jeder Beendigungsart außer Tod aus; `stmk_abfertigung_uebernahme`. |
| 2 | Amtsverlust ergibt `unionsrechtOffen`, keine anteilige Leistung mehr (nicht `keine`: dieselbe unionsrechtliche Frage wie beim Austritt). |
| 3 | Verlängerung nur bei Krankheit. |
| 4 | `innerhalbZweiJahre` über `Grundlagen.Fristende`, Grenzfall am Samstag. |
| 5 | Sonntag und Montag werden gleich behandelt (`offen`), Beispiel mit 28. 2. bis 2. 3. 2026. |
| 6 | Eingabe `einJahrGedauert`; Zusammenrechnung nach Abs 9 Satz 2 unter „Nicht modelliert“. |
| 7 | Satz 2 zitiert, Docstring eingeschränkt. |
| 8 | Lesart gestrichen, § 27 Abs 5 unter „Nicht modelliert“. |
| 9, 10 | Docstring und „Nicht modelliert“ ergänzt. |
| 11 | `verfallen` unterscheidet Mindesturlaub und Mehrurlaub; Frage angepasst. |
| 3/4 | Monatsende und Zwölftel als Lesarten; „nie“ im Befund ersetzt; Text zu `stmk_austritt_mindest` berichtigt; anderer Schlüsselsatz in der Modultabelle; §§ 1 Abs 7, 1b, 39 genannt; Satz im Kopf von `Urlaub` berichtigt. Nicht geändert: verbrauchter Mindesturlaub beim Austritt (bleibt `offen`) und `fortsetzung` vor Wiederantritt. |
