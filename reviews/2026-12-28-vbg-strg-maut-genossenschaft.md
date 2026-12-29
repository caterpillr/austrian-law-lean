# Semantische Prüfung: Vbg. StraßenG, Maut, Genossenschaften, öffentliche Privatstraßen, Planung, Notstand (28. 12. 2026)

Geprüft gegen den Gesetzestext (Nr. 20000752) und die zwischengespeicherte Rechtsprechung, ohne RIS-Zugriff und ohne Build.
Klassen: 1 = falsches Rechtsergebnis, 2 = überzogen oder ungenau, 3 = klein. Dateien unter `AustrianLawLean/VbgStrG/`.

## Klasse 1

1. `Gebuehren.lean`, `genehmigungNoetig` (auch `einhebungNichtAusgeschlossen`): § 30 Abs 2 Satz 2 „Auf die … Straßen, die nicht dem
   Gemeingebrauch durch Kraftfahrzeuge gewidmet sind, finden die Bestimmungen des 12. Abschnittes keine Anwendung.“
   `genehmigungNoetig ⟨2026,1,1⟩ (.privat false false)` ergibt `some true`, obwohl § 58e zum 12. Abschnitt gehört und nicht gilt
   (richtig: nein). Umgekehrt sagt `einhebungNichtAusgeschlossen` dort `nein`, als stünde § 58b entgegen; er ist nur nicht anwendbar.
2. `Gebuehren.lean`, `nachAbs5Verboten`: § 58b Abs 5 lit d „des Ausgangs- oder Zielpunktes der Fahrt **eines Verkehrsunternehmers**“.
   Die Funktion kennt das Merkmal nicht: `.ausgangOderZiel` ergibt auch für die Privatfahrt `some true` (Beispiel: Tarif je nach Ziel
   für private Pkw). Dazu nennt der Text nichts.

## Klasse 2

3. `Gebuehren.lean`, `einhebungNichtAusgeschlossen` (`.genossenschaft`, `.privat`): `kraftfahrzeug` wird nicht gelesen. § 58b Abs 2
   sagt „mit Fahrzeugen“, § 58a lit a und b definieren beide Gebühren nur für Kraftfahrzeuge. `(.genossenschaft false false) false`
   ergibt `ja`, auch für Fußgänger. Richtig: `offen` (Fahrrad) bzw. nicht erfasst (zu Fuß).
4. `Widmung.lean`, `stillschweigendGewidmet` (`.einmalig`) und Befund „oder die Straße ein einziges Mal sperrt“: sicheres `ja`. Das
   in der Paketarbeit abgerufene Erkenntnis LVwG-343-1/2020-R16 (dasselbe, das der Kopf zitiert) gibt die Materialien zu § 20 StrG 1969
   so wieder: Es genüge, „einmal im Laufe von 20 Jahren eine Tafel“ („Privatweg“ u. ä.) aufzustellen. Ra 2014/06/0038 L01 betrifft eine
   einmalige Sperraktion (Bagger, Schild). Die Spannung bzw. die Grenze zur einmal aufgestellten Tafel fehlt; der Befund ist zu weit.
5. `Planung.lean`, `erklaerungPflicht`: § 12 Abs 4 und § 20 Abs 4 „Es dürfen nur solche Straßen … erklärt werden, deren … Verlauf
   durch einen Straßenkorridor … festgelegt wurde“. Neue notwendige Straße ohne Korridor: `some .ja` („muss erklärt werden“), obwohl
   sie nicht erklärt werden darf. Die Voraussetzung fehlt und ist nicht als Annahme genannt.
6. `Planung.lean`, `korridorNoetig`: § 12 Abs 5 lit b „die **kleinräumige** Verlegung …, sofern die Straßenachse um nicht mehr als
   100 m verlegt wird“. „Kleinräumig“ ist weder Eingabe noch Lesart: eine kilometerlange Verlegung um 80 m ergibt „kein Korridor“.
7. `Genossenschaft.lean`, Kopf „Nicht modelliert“: nennt § 25 Abs 2, § 26 Abs 2 und 3 lit a sowie § 27 Abs 2 bis 4 als nicht
   modelliert. Tatsächlich gibt es `satzungVollstaendig`, `satzungGenehmigungPflicht`, `einbeziehungMoeglich`, `ausscheidenMoeglich`,
   `umzulegen`, `behoerdeEntscheidetStreit` mit `@key`.
8. `Gebuehren.lean`, Docstring von `deckel_schwer_strenger`: „Kein Deckel ist im schweren Nutzfahrzeug strenger als im leichten“ sagt
   das Gegenteil des Satzes (`s < l`: die Deckel für schwere Nutzfahrzeuge sind strenger).
9. `Fragen/StrassenMautVbg.lean`, `frage_vbg_gehsteig_kosten` (und `gehsteig_zahlt_die_gemeinde`): § 14 Abs 2 spricht von den
   „**erforderlichen** Gehsteige[n] im Ortsgebiet“. Die Antwort sagt „Gehsteige … zur Gänze“; zu einem nicht erforderlichen Gehsteig
   sagt der Text nichts.

## Klasse 3

10. `Planung.lean`, `landesstrasseSperrt`: Docstring „`none` = dieser Satz steht nicht entgegen“. Für eine andere Straße kommt
    `some false`; `none` heißt nur „vor dem 1. 7. 2022“.
11. `Genossenschaft.lean`: `@key p25/abs1` an `rechtspersoenlich` deckt auch Satz 5 (Kundmachung), der laut Kopf nicht modelliert
    ist. `p27/abs1/satz1` trägt zugleich `@key` und `@nicht-modelliert`.
12. `satzungGenehmigungPflicht` und `Planung.aufzulassen` reichen die Wertung nur durch (Identität; AGENTS.md: kein Modell).
13. `Planung.erklaerungNichtAufgeschoben` rechnet auch für die Gemeinde ab 2013, obwohl § 20 laut Kopf erst ab 1. 7. 2022 gelesen ist;
    die zwei Wochen nach § 20 Abs 6 stecken ungeprüft in `kundgemacht`.

Sonst keine Funde bei Ungleichungen und Grenztagen (Tarifdeckel, 3,5 t, acht Fahrgäste, zwei Drittel, 20 Jahre, sechs Jahre, Fristen).

## Prüfblatt: drei Abschnitte „no effect“ nachgelesen

* § 11 (Veröffentlichung des Korridors): hält; keine Rechtsfolge, die eine neue Funktion ändert.
* § 28 (Aufsicht): hält für die Ergebnisse. Abs 2 bis 4 haben aber eigene Befugnisse mit Voraussetzungen (Entbindung, Beiträge durch
  Bescheid, Sachwalter): das ist „nicht modelliert“, nicht „ohne Wirkung“.
* § 63 (Übergang 1969): hält nur teilweise. Abs 4 Satz 2 lässt für alte Zufahrtsstraßen zu Eisenbahnen die bisherige Organisation als
  Satzung gelten; `satzungVollstaendig` kennt das nicht (der Modulkopf nennt es).
* Nebenbei: Die Zeile zur COVID-Unterbrechung im Prüfblatt stimmt für § 60 Abs 3 Satz 3 nicht: `festsetzungsantragRechtzeitig` nutzt
  `fristWahrt`, das die Unterbrechung als sicher einrechnet, während Satz 2 sie `offen` lässt. Der Unterschied ist im Kopf nicht begründet.

## Erledigung

Alle Funde gegen Wortlaut und zwischengespeicherte Rechtsprechung geprüft und übernommen.

1. `genehmigungNoetig` folgt auf Privatstraßen der Widmung für Kraftfahrzeuge; `einhebungNichtAusgeschlossen` gibt dort sonst `offen`.
2. `Merkmal.ausgangOderZiel` trägt, ob es die Fahrt eines Verkehrsunternehmers ist.
3. Ohne Kraftfahrzeug `offen`; Mitglieder auf Genossenschaftsstraßen bleiben ausgenommen.
4. Neuer Fall `Sperre.einmalAufschrift` (vor der Vollendung `offen`), Spannung zu den Materialien, Befund eingeschränkt. Die
   Wiedergabe der Materialien wurde im Text des LVwG-Erkenntnisses nachgelesen; die Beilage selbst nicht.
5. `erklaerungPflicht` verlangt die Korridorvoraussetzung als Eingabe.
6. `korridorNoetig` führt „kleinräumig“ als Wertung bei der Verlegung; Ergebnis ist eine `Wertung`.
7., 8., 10., 11. Kopf, Docstrings und Stellenschlüssel berichtigt.
9. Frage und Satz sprechen von den erforderlichen Gehsteigen.
12. `aufzulassen` entfernt (ausgewiesen nicht modelliert); `satzungGenehmigungPflicht` prüft die Gegenstände der lit a bis g.
13. `erklaerungNichtAufgeschoben` unterscheidet Land und Gemeinde samt zwei Wochen Veröffentlichung und Geltungsbeginn.

Prüfblatt: § 60 Abs 3 Satz 3 rechnet die COVID-Unterbrechung jetzt wie Satz 2 (`offen`); § 28 Abs 2 bis 4 ist als nicht
modelliert geführt, § 63 Abs 4 bleibt im Modulkopf genannt.
