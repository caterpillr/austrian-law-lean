# Review: Landes-Heimgesetze (K-HG, THPG, WWPG), 21. Dezember 2026

Geprüft: `AustrianLawLean/KtnHG/{Anwendungsbereich,Bewilligung,Aenderungen}.lean`, `AustrianLawLean/TirHPG/{Anwendungsbereich,Anzeige}.lean`,
`AustrianLawLean/WrWWPG/{Anwendungsbereich,Anzeige}.lean`, `AustrianLawLean/Fragen/Heime.lean`. Quellen: die gespeicherten RIS-Gesamttexte (K-HG, THPG, WWPG,
Fassung 21. 12. 2026), die Titellisten für die Dokumentnummern und die drei gespeicherten Entscheidungstexte (LVwG Tirol LVwG-2019/41/1610-20, LVwG Kärnten
KLVwG-2363/14/2018, VwGH-Rechtssatz 2003/10/0258). Nichts wurde gebaut oder aus dem Netz geholt. Wochentage selbst gerechnet (1. 1. 2026 Donnerstag).

Bestätigt (kein Fund): Alle wörtlichen Zitate in „…“ stimmen mit dem Normtext überein (K-HG § 1, § 16 Abs 1, 2, 2a, 6, 7, 7a, 8, 10, § 18 Abs 2a, 3a, 4;
THPG § 2, § 4, § 14 Abs 4 und 6, § 49 Abs 1 und 2; WWPG § 1, § 2, § 22 Abs 1, 4, 6, 7, § 23 Abs 1 und 2, § 31). Alle Zahlen (neun Personen, zwei Jahre,
fünf Jahre, drei Jahre, zwei Monate, acht und sechs Wochen, drei Monate, „mehr als drei“, „mindestens drei“, vier und sechs Monate, 10 000, 5 000, 2 000,
20 000 Euro) und alle Dokumentnummern (`LKT…`, `LTI…`, `LWI…`) stimmen mit den Texten bzw. Titellisten. Gesetzesnummern 10000206, 20000318, 20000277 stimmen.
Die Beispieldaten der Sätze (15. 5. 2026 Freitag ohne Feiertag; 15. 8. 2026 Samstag und Feiertag, 17. 8. Montag; 1. 6. 2026 Montag; 12. 4. 2026) stimmen.
Die Rechtsprechungsangaben (Gericht, Datum, Geschäftszahl, ECLI, „sechs Personen“ in der Kärntner Entscheidung, „mehr als drei“ in der Tiroler Entscheidung,
Anmerkung zur Revision) stimmen mit den gespeicherten Texten. Keine verbotenen Wörter (`sorry`, `axiom`, `native_decide`), kein `-/` im Kommentartext, keine
`Bool := true/false`-Voreinstellungen in Structures.

## Klasse 1 (falsche Aussage über das Gesetz, falscher Satz, falsche Behauptung)

1. **`TirHPG/Anzeige.lean`, `untersagungGeboten`, `untersagung_nie_ohne_gefaehrdung`, Befund „Untersagung nur bei Gefährdung“ (§ 14 Abs 4 THPG).**
   Der Text nennt zwei Alternativen: „eine Gefährdung des Lebens oder der Gesundheit der Heimbewohner **oder** eine erhebliche Beeinträchtigung der sonstigen
   durch dieses Gesetz geschützten Interessen der Heimbewohner“ (festgestellt), und dazu „Aufträge zur Mängelbehebung nach Abs. 3 nicht zielführend scheinen
   oder solchen Aufträgen nicht fristgerecht entsprochen worden ist“. Das Modell hat nur die erste Alternative (`gefaehrdung`). Der Satz und der Befund
   behaupten „Ohne festgestellte Gefährdung ist die Untersagung nie geboten“ und beweisen `untersagungGeboten .nein a b = .nein`; nach dem Wortlaut kann bei
   „nein“ zur Gefährdung des Lebens oder der Gesundheit eine erhebliche Beeinträchtigung der sonstigen Interessen die Untersagung tragen. Das Ergebnis `.nein`
   ist also für diese Eingaben falsch (Schweigen des Modells als „nein“), und der Name „nie“ ist zu stark. Der Docstring von `untersagungGeboten` nennt die zweite
   Alternative auch nicht in „Nicht modelliert“. Abhilfe: zweite Wertung `beeintraechtigungSonstigerInteressen` aufnehmen,
   `und (oder gefaehrdung beeintraechtigung) (oder nichtZielfuehrend nichtErfuellt)`, den Satz auf „ohne beide Alternativen nie“ umstellen, Befund und Name anpassen.

## Klasse 2 (Prosa oder Befund behauptet mehr als der Satz; Zitat oder Angabe falsch)

1. **`KtnHG/Bewilligung.lean`, `entzug_vorgeschrieben`, Befund „Entziehung nach drei Jahren Ruhen“ (§ 16 Abs 8 K-HG).** Der Docstring sagt „Ohne einen der Gründe
   ist kein Entzug nach Abs 8 vorgeschrieben“ (`entzugVorgeschrieben false false false false = false`). Abs 8 hat fünf Gründe (lit a bis e); lit d („die Voraussetzungen
   nach Abs. 2 lit. c oder e oder Abs. 2a letzter Satz nicht mehr erfüllt“) fehlt in den Eingaben. „Ohne einen der Gründe“ stimmt für die vier Eingaben, nicht für
   Abs 8 insgesamt; `false` liest sich wie „kein Entzug“. Siehe auch Klasse 3, Nr. 8.
2. **`KtnHG/Bewilligung.lean`, Annahme 1 im Kopf.** „Dass der Betrieb durchgehend geruht hat, ist eine Tatsache, die die Eingabe nennt“: `ruheDreiJahre` hat nur
   `ruheBeginn` und `heute`; es gibt keine Eingabe „durchgehend“ (Unterbrechungen). Entweder die Eingabe ergänzen oder die Annahme als „nicht modelliert: Unterbrechung des Ruhens“ führen.
3. **`KtnHG/Bewilligung.lean`, Befund „Die Gesamtdauer der Verlängerungen ist im Text nicht begrenzt (`verlaengerung_grenze`, Annahme 2)“.** Der Satz beweist nur
   drei Einzelwerte von `verlaengerungZulaessig`; über die Gesamtdauer sagt er nichts, und die Funktion hat keinen „offen“-Ausgang für sie (Annahme 2 sagt „bleibt
   deshalb ohne Obergrenze (`offen`)“, im Code gibt es das nicht). Ob mehrere Verlängerungen zulässig sind, sagt § 16 Abs 6 Satz 4 („auf Antrag … um höchstens zwei
   Jahre verlängert werden“) nicht; „im Text nicht begrenzt“ ist eine Lesart, kein Befund. Als „Wortlautfrage ohne eigenen Rechtssatz“ führen und den Verweis auf den Satz streichen.
4. **`schweigen_nie_erfasst` (`KtnHG/Anwendungsbereich.lean`, `WrWWPG/Anwendungsbereich.lean`) und `schweigen_nie_heim` (`TirHPG/Anwendungsbereich.lean`).**
   Name und Docstring sagen „nie `ja` aus offenen Merkmalen“, bewiesen sind je zwei oder drei Zahlenbeispiele per `decide`. „nie“ braucht den Allquantor
   (Hausregel „Namen halten, was bewiesen ist“). Fix: `∀ e, e.artNachAbs1 = .offen → gilt e ≠ .ja` (bzw. je Merkmal) beweisen, oder umbenennen in `…_beispiele`.
5. **`KtnHG/Bewilligung.lean`, `erteilung_nein_entscheidet`.** Docstring: „Steht ein Merkmal fest als nicht erfüllt, ist die Erteilung `nein`“; bewiesen nur für
   `personal`. Die übrigen sechs Merkmale sind nur durch ein Beispiel (`beschaeftigung`) gedeckt. Entweder Satz je Merkmal oder Docstring auf „Personal“ einschränken.
6. **`KtnHG/Aenderungen.lean`, Befund „Die Untersagungsfrist nach Abs 3a (sechs Wochen) endet vor der nach Abs 2a (zwei Monate)“ (`sechs_wochen_nach_acht`).** Der
   Satz ist ein einzelnes Beispiel (Anzeige 1. 3. 2026, Regel `keine`). Es handelt sich um zwei verschiedene Verfahren (Abs 3a: „ab der Anzeige“, Abs 2a: Beginn nicht
   genannt, siehe Klasse 3, Nr. 2). Im Befund „im Beispiel“ schreiben.
7. **`TirHPG/Anwendungsbereich.lean`, Annahme 1.** „Das Hauptstück (§§ 1 bis 14 THPG)“: Das 1. Hauptstück umfasst §§ 1 bis 16 (§ 14 ist im 6. Abschnitt, § 16 im 7. Abschnitt;
   das 2. Hauptstück beginnt mit § 17). Im selben Kopf sagt „Nicht modelliert“ richtig „§§ 3 bis 16“. Annahme auf §§ 1 bis 16 berichtigen.
8. **`Fragen/Heime.lean`, `frage_ktn_auflagenfrist`.** Antwort: „Die Frist für Auflagen darf höchstens zwei Jahre betragen (§ 16 Abs 6 K-HG)“. § 16 Abs 6 Satz 4
   erlaubt zusätzlich eine Verlängerung vor Ablauf um höchstens zwei Jahre. Die ursprüngliche Frist ist auf zwei Jahre begrenzt (die Antwort „Nein“ auf die Frage trifft zu); der Satz
   ist so aber verkürzt. Ergänzen: „(Verlängerung nach Satz 4 möglich)“.

## Klasse 3 (fest verdrahtete Lesart ohne Marke, fehlender Grenzfall, unklarer Ergebnistyp)

1. **Rückwärtsfristen von Hand gerechnet.** `KtnHG/Aenderungen.lean`: `anzeigeAbs3aRechtzeitig` (`anzeige.toTag + 56 ≤ …`), `einstellungAbs4Rechtzeitig`;
   `TirHPG/Anzeige.lean`: `anzeigeAbs4Rechtzeitig`, `anzeigeAbs14Abs6Rechtzeitig`; `WrWWPG/Anzeige.lean`: `anzeigeRechtzeitig`. Alle sind „spätestens/mindestens … vor“
   (Rückwärtsfristen) und vergleichen `Tag` mit `Tag` ohne Kalender. Die Hausregeln verlangen: nicht von Hand, Rückwärtsfristen nicht still unverschoben,
   Verschiebung als offene Lesart (`Fristfunktion.rueckwaerts` und `Ende.rechtzeitig` aus `Grundlagen/Fristende.lean` gibt es). Die Beispielsätze legen Ergebnisse fest, die die Lesart
   offen lässt: `einstellung_monatsende` (K-HG), `anzeige_monatsende` (THPG und WWPG) rechnen das Fristende auf den 28. 2. 2027, einen **Sonntag**; `vier_monate_grenze` (THPG)
   auf den 1. 8. 2026, einen **Samstag**. Ob die Anzeige am 28. 2. 2027 „rechtzeitig“ ist, hängt an der Rückwärtsverschiebung (Freitag, 26. 2. 2027, als letzter Werktag) und am Monatsende (Klemmregel
   Annahme 1; die Zählweise ist dort als Annahme genannt, das Beispiel macht aus ihr ein Ergebnis). Fix: Ausgang als `Wertung` über `Fristfunktion.rueckwaerts`, Grenzbeispiele
   auf Tage legen, an denen beide Lesarten gleich ausgehen, und den Sonntagsfall als `offen` zeigen.
2. **`KtnHG/Aenderungen.lean`, `untersagungsEndeAbs2a`: Fristbeginn.** § 18 Abs 2a Satz 2 sagt „binnen zwei Monaten“, nennt den Beginn nicht (Abs 3a sagt dagegen „ab der Anzeige“,
   WWPG „ab Einlangen“). Das Modell rechnet ab der Anzeige. Annahme 1 sagt nur, der Tag der Anzeige zähle nicht mit; dass der Lauf überhaupt mit der Anzeige beginnt, steht nirgends als Lesart.
   Als Annahme nennen oder als Parameter (Beginn) führen.
3. **`KtnHG/Bewilligung.lean`, `erteilung`.** § 16 Abs 2 gilt nur „soweit Abs. 2a nicht anderes bestimmt“ und „auf Antrag des Rechtsträgers“. Die Funktion hat weder Parameter für
   Kleinheime (Abs 2a hat andere Voraussetzungen: Bewegungsspielraum, bau- und feuerpolizeiliche Vorgaben) noch den Antrag, und „Nicht modelliert“ nennt Abs 2a nicht. Außerdem ist „wenn“ eine
   hinreichende Bedingung: `erteilung = .nein` heißt „Pflicht zur Erteilung besteht nicht“ (Abs 7 verlangt Versagung erst, wenn auch Auflagen nicht helfen), nicht „keine Bewilligung“. Im Docstring so benennen.
4. **`KtnHG/Anwendungsbereich.lean`, `kleinheim`.** Abs 2a nennt „zu Wohnzwecken“; es fehlt als Eingabe und als „Nicht modelliert“.
5. **`KtnHG/Anwendungsbereich.lean`, `Einrichtung.pflegeOderBehinderteWohnen`, Kopfzitat § 1 Abs 1 lit b.** lit b hat eine dritte Gruppe: „sowie für Einrichtungen zur Eingliederung von
   Menschen mit Behinderung und zwar unabhängig von ihrem Alter, die den Bedürfnissen der Bewohner entsprechende Betreuungs- und Hilfeleistungen während des gesamten Zeitraumes der Aufnahme anbieten“. Das Zitat endet mit „…“
   gerade davor, die Eingabe und „Nicht modelliert“ erwähnen die Gruppe nicht. Ergänzen (eigene Wertung oder „Nicht modelliert“).
6. **`KtnHG/Bewilligung.lean`, `verlaengerungZulaessig`, `auflagenfristZulaessig` (Ergebnis `Bool`).** § 16 Abs 6 Satz 3 verlangt eine „angemessene“ Frist, Satz 4 gilt nur „in begründeten Fällen“. Beides
   sind unbestimmte Rechtsbegriffe; die Funktionen liefern `true`/„zulässig“ allein aus Höchstgrenze (und Antragszeitpunkt). `true` liest sich als „zulässig“, obwohl „angemessen“ und „begründeter Fall“ ungeprüft sind.
   Name oder Docstring auf „innerhalb der Höchstgrenze“ (`…Hoechstgrenze`) ändern oder `Wertung` mit Eingaben `angemessen`, `begruendet`.
7. **Einheit der Frist (`auflagenfristZulaessig`, `verlaengerungZulaessig`).** Eingaben in ganzen Jahren; eine Frist von zwei Jahren und einem Monat ist nicht ausdrückbar (Hausregel: kleinste Einheit des Textes).
   Frage `frage_ktn_auflagenfrist` hat dazu die Annahme „in ganzen Jahren“; besser Monate.
8. **`KtnHG/Bewilligung.lean`, `entzugVorgeschrieben` (Ergebnis `Bool`).** Ein nicht modellierter Grund (lit d) darf nicht als `false` erscheinen: `Option Bool` oder eigener Ausgang „nicht entschieden, lit d offen“. (Siehe Klasse 2, Nr. 1.)
9. **`KtnHG/Bewilligung.lean`, `Verstoesse.gewerbeAusschluss : Bool`.** „ein Ausschluss von der Ausübung eines Gewerbes gegeben wäre“ (§ 13 Abs 1 bis 6 GewO) ist eine Rechtsfrage; als `Bool` ohne Offen-Ausgang.
   Sie soll `Wertung` sein (`.offen` möglich); dann entscheidet `.ja` die Verlässlichkeit als `nein`, `.offen` ergäbe `offen`.
10. **`KtnHG/Aenderungen.lean`, `Inbetriebnahme`; `WrWWPG/Anzeige.lean`, `Betrieb`.** Neue Ergebnistypen mit Offen-Ausgang (`offen`) haben keine `Verfeinerbar`-Instanz und keinen `Monoton`-Satz
   (Regel Schnittstelle für Offen-Ausgänge, AP 209b). Nachziehen oder begründen.
11. **`WrWWPG/Anzeige.lean`, `fristbeginn`; `WrWWPG/Anwendungsbereich.lean`, `gilt`.** (a) Das späteste von „Einlangen“ und „vollständige Unterlagen“ ist eine Lesart (Annahme 1), alle Beispiele setzen beide Tage gleich; kein
   Satz unterscheidet `fristbeginn` von „Einlangen“ oder „vollständig“ allein (eine Mutation `≤`/`<` oder Tausch bleibt unentdeckt). Beispiel mit verschiedenen Tagen und Satz `fristbeginn_spaeter` ergänzen.
   (b) § 1 verlangt mehr als die Zahl (aufgenommen, betreut, bei Bedarf gepflegt, fallweise ärztlich betreut); nur die Zahl ist Eingabe, der Rest steckt in `artNachAbs1`, „Nicht modelliert“ nennt es nicht.

## Klasse 4 (Format, Formulierung)

1. **Satznamen nicht projektweit eindeutig:** `ausnahme_nein` (K-HG, THPG, WWPG), `schweigen_nie_erfasst` (K-HG, WWPG), `anzeige_monatsende` (THPG, WWPG, außerdem `LFG/Haftung.lean`),
   `und_nein_l` und `und_nein_r` (THPG, WWPG; beide Hilfssätze sind je gleich), `strafrahmen_grenzen` (THPG, WWPG und weitere), `hoechstbetragEuro` (THPG, WWPG, VfGG). Die Modultabellen und Befunde nennen sie unqualifiziert. Umbenennen
   oder mit Modul schreiben; die Hilfssätze `und_nein_l/r` einmal in `Grundlagen.Wertung` führen.
2. **`TirHPG/Anzeige.lean`, `anzeigeAbs4Rechtzeitig`:** „Abs4“ liest sich als Absatz 4; gemeint ist § 4 (der hat keine Absätze). Besser `anzeigeParagraf4Rechtzeitig` oder `betriebsaufnahmeAnzeigeRechtzeitig`.
3. **Sätze, die nur die Definition entfalten:** `strafrahmen_grenzen` (THPG und WWPG) beweist per `decide` nur die Tabelle `hoechstbetragEuro`; als „ausgewiesen“ kennzeichnen, nicht als Schlüsselsatz in Befund. `strafbarTrotzUntersagung` (THPG) hat keinen Satz und keine Erwähnung im Befund.
4. **`WrWWPG/Anzeige.lean`:** Titel und Kopf nennen „§ 32“ (mit Dokumentnummer), das Modul modelliert aber nichts davon (nur „Nicht modelliert“). Ebenso „Nicht modelliert“ in `WrWWPG/Anwendungsbereich.lean`: Annahme 2 sagt „Z 4 lit c und weiter“, gemeint sind Z 4 lit a bis c, Z 5 (WSHG) und Z 6 (COVID-Ersatzeinrichtungen); Z 5 und Z 6 stehen nirgends.
   In `WrWWPG/Anzeige.lean` fehlt in „Nicht modelliert“ § 22 Abs 5 (Untersagung nach fruchtlosem Ablauf der Frist für Unterlagen).
5. **`TirHPG/Anzeige.lean`:** § 49 Abs 3 (2 000 Euro, Verschwiegenheit § 10, Geschenkannahme § 12) ist modelliert (`Ueberschreitung`, Befund), aber im Kopf nicht zitiert. `TirHPG/Anwendungsbereich.lean`: „(Langtitel: „Tiroler Heim- und Pflegeleistungsgesetz - THPG“)“ ist die Kurzbezeichnung im Langtitel, nicht der Langtitel („Gesetz über Heime für hilfs-, betreuungs- oder pflegebedürftige, insbesondere ältere, Menschen und über die Hilfe zur Betreuung und die Hilfe zur Pflege (Tiroler Heim- und Pflegeleistungsgesetz - THPG)“).
6. **Rechtsprechung:** `TirHPG/*`: Die Anmerkung nennt, dass der VwGH die Revision mit Beschluss vom 2. 4. 2020, Ra 2020/10/0038-4, zurückwies; fehlt. Die Trefferliste enthält weitere Tiroler Erkenntnisse zu Heimen (LVwG-2020/41/1424-5, LVwG-2020/45/1425-4 vom 31. 8. 2020, „Umgehungskonstruktion; Personenbetreuungsvertrag“; LVwG-2020/13/1534-2 vom 1. 9. 2020), die weder als gelesen noch als „nicht gelesen“ genannt sind. `KtnHG/Aenderungen.lean`: „in der Abfrage des Lesers“ ist unklar formuliert (Abfrage dieses Pakets).
7. **`KtnHG/Aenderungen.lean`, `inbetriebnahme_nach_ablauf_nicht_erlaubt`:** Der Name kann als „verboten“ gelesen werden; der Ausgang ist `nichtGeregelt`. Besser `…_nicht_geregelt`. `Fragen/Heime.lean`, `frage_ktn_inbetriebnahme`: „nur vor Ablauf der Untersagungsfrist unzulässig“ ist selbst ein Umkehrschluss; „nach dem Wortlaut ist sie vor Ablauf unzulässig; danach sagt der Text nichts“.
8. **`WrWWPG/Anzeige.lean`, `nach_ablauf_wien_nicht_kaernten`:** „Dieselbe Tagesrechnung“ stimmt nicht ganz: Wien drei Monate (Ende 1. 6., Tag 2. 6.), Kärnten zwei Monate (Ende 1. 5., Tag 2. 5.). Gemeint: gleiche Lage zum Fristende (Tag nach dem Ende).
9. **Beispieldaten:** Anzeige am 15. 3. 2026 (K-HG, `frage_ktn_inbetriebnahme`, Beispiele) und 1. 3. 2026 (WWPG, `frage_wien_aufnahme`) sind Sonntage, 1. 1. 2026 (`frage_ktn_acht_wochen`, `acht_wochen_grenze`) ist ein Feiertag. Für „Einlangen“ der Anzeige (WWPG) wirkt das gekünstelt; Werktage wählen.

Zählung: Klasse 1: 1, Klasse 2: 8, Klasse 3: 11, Klasse 4: 9.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1-1 THPG `untersagungGeboten` | behoben: zweite Alternative „erhebliche Beeinträchtigung“ als Eingabe, Satz `untersagung_nie_ohne_grund` („ohne beide Alternativen nie“), Befund und Modultabelle angepasst; `untersagung_offen` neu gefasst |
| K2-1 `entzug_vorgeschrieben` | behoben: umbenannt in `entzug_durch_gruende`; Docstring nennt die vier erfassten Gründe und dass lit d nicht erfasst ist; `false` heißt „keiner der vier Gründe“ |
| K2-2 Annahme Ruhen „durchgehend“ | behoben: Eingabe ist der Ruhebeginn; Unterbrechungen als „Nicht modelliert“ geführt |
| K2-3 `verlaengerung_grenze` als Befund | behoben: Befund als Wortlautfrage, Annahme 2 ohne „(`offen`)“ |
| K2-4 `schweigen_nie_*` | behoben: umbenannt in `ktn_schweigen_beispiele`, `thpg_schweigen_beispiele`, `wwpg_schweigen_beispiele`; Befunde sagen „an Beispielen gezeigt“ (kein Allsatz) |
| K2-5 `erteilung_nein_entscheidet` | behoben: umbenannt in `erteilung_personal_nein`; Docstring auf das Merkmal Personal eingeschränkt |
| K2-6 Befund `sechs_wochen_nach_acht` | behoben: „Im Beispiel …“ |
| K2-7 THPG Annahme „§§ 1 bis 14“ | behoben: §§ 1 bis 16 |
| K2-8 Frage Auflagenfrist | behoben durch Streichen: die Frage ist aus dem Satz auf sechs Fragen gekürzt (PAKET: 3 bis 6) |
| K3-1 Rückwärtsfristen von Hand | teilweise: Annahme 5 (THPG) und 6 (K-HG) benennen die Lesart ohne Verschiebung; die Umstellung auf `Fristfunktion.rueckwaerts` und die Wertung über Sonntag/Samstag sind offen (PR.md) |
| K3-2 Fristbeginn K-HG Abs 2a | behoben: Annahme 5 |
| K3-3 `erteilung` ohne Abs 2a / Antrag | behoben: Docstring (hinreichende Bedingung), Nicht modelliert benennt Abs 2a und Antrag |
| K3-4 „zu Wohnzwecken“ fehlt | behoben: im Nicht-modelliert-Abschnitt und im Modulkopf benannt |
| K3-5 Gruppe Eingliederung § 1 Abs 1 lit b | behoben: Docstring und Nicht modelliert |
| K3-6 „angemessen“, „begründeter Fall“ als Bool | behoben durch Umbenennung: `auflagenfristInHoechstgrenze`, `verlaengerungInHoechstgrenze`; Annahme 4 nennt, dass nur die Höchstgrenzen geprüft werden |
| K3-7 Einheit Jahre statt Monate | offen (PR.md): Funktion bleibt in ganzen Jahren; die Frage in Jahren ist gestrichen |
| K3-8 `false` als „kein Entzug“ | behoben wie K2-1; der Rückgabetyp bleibt `Bool` (offen, PR.md) |
| K3-9 `gewerbeAusschluss : Bool` | behoben: `Wertung`; `.offen` ergibt `offen`; Tests angepasst |
| K3-10 `Verfeinerbar`/`Monoton` für `Inbetriebnahme`, `Betrieb` | offen (PR.md): Schnittstelle AP 209b wird nicht nachgezogen |
| K3-11a `fristbeginn` ohne Satz für verschiedene Tage | behoben: `fristbeginn_spaeter` (beide Reihenfolgen) |
| K3-11b § 1 mehr als die Zahl | behoben: Nicht modelliert nennt die übrigen Merkmale, die in `artNachAbs1` stecken |
| K4-1 Satznamen nicht eindeutig | behoben für die genannten Namen (`ktn_`/`tir_`/`wwpg_`-Präfixe, `thpg_und_nein_*`, `wwpg_und_nein_*`, `thpg_`/`wwpg_anzeige_monatsende`, `thpg_`/`wwpg_strafrahmen_grenzen`); die Defs `hoechstbetragEuro` bleiben (Defs, keine Sätze) |
| K4-2 `anzeigeAbs4Rechtzeitig` | behoben: `betriebsaufnahmeAnzeigeRechtzeitig` |
| K4-3 `strafrahmen_grenzen` als Schlüsselsatz | teilweise: umbenannt; als Tabellenbeleg noch im Befund (offen, PR.md); `trotz_untersagung_beispiele` ergänzt |
| K4-4 Titel § 32 | behoben: aus Titel entfernt, Text nur als „nicht modelliert“; § 22 Abs 5 ergänzt; Z 4 lit a bis c, Z 5, Z 6 korrigiert |
| K4-5 § 49 Abs 3, Langtitel | behoben: Zitat ergänzt; Langtitel richtig zitiert |
| K4-6 Revision, weitere Erkenntnisse | behoben: Revision (VwGH Ra 2020/10/0038-4, 2. April 2020) und die nicht gelesenen Erkenntnisse genannt; „Abfrage des Lesers“ zu „Abfrage dieses Pakets“ |
| K4-7 `…_erlaubt` und Fragentext | behoben: `inbetriebnahme_nach_ablauf_nicht_geregelt`; Frage beginnt mit „Offen“ |
| K4-8 `nach_ablauf_wien_nicht_kaernten` | behoben: Wortlaut und Daten angepasst |
| K4-9 Sonntags-/Feiertags-Beispieldaten | teilweise: Wien- und Acht-Wochen-Beispiele auf Werktage gelegt; die K-HG-Beispiele mit Anzeige am 15. März 2026 (Sonntag) bleiben (offen, PR.md) |

Gate und Reader-Zitate: siehe PR.md (Offene Punkte) und state/work/landes-heimgesetze-drei/RIS-WEB.md.
