# Semantische Prüfung (Zweitreview): Bgld. RPG 2019, §§ 2a, 22b, 22c, 22d, 22h, 22i, 52, 53

Geprüft: Gesetzestext (.ris-cache, Gesamtfassung), die vier Module unter `BgldRPG/`, `Fragen/RaumplanungBurgenland.lean`, die
Erledigung des früheren Reviews, Zitate der Köpfe (Skriptvergleich: wörtlich). Nicht gelaufen: lake; die Beispiele sind aus dem
Code abgeleitet. Kein RIS-Abruf, Rechtsprechung nicht geprüft.

## Klasse 1 (falsches Ergebnis)

**1. § 56 Abs 12 heilt jedes „unzulässig“** (`Speicher.lean`, `zulaessig`; Korrektur zu früherem Fund 9).
`zulaessig { musterSpeicher with versiegeltNeuM2 := 50000, altwidmung := .ja }` ist `offen` (50 % versiegelt, in der PV-Zone).
Abs 12 betrifft nur Flächen, die „nicht vom räumlichen Geltungsbereich … der Eignungszone umfasst sind“, nicht die 0,5 %. Ebenso
`offen`: Stand-alone bis 25 MWh ohne Zusatzwidmung innerhalb der Speicherzone.
Vorschlag: `offen` nur, wenn zusätzlich `!a.inSpeicherZone` und (`a.art ≠ .hybridPhotovoltaik` oder `versiegelungZulaessig a`);
dazu ein Satz mit beiden Gegenbeispielen (`unzulaessig`).

**2. § 22h Abs 3 Satz 2 fehlt für Nicht-Windhybride** (`Speicher.lean`, `Anlage`, `nachArt`).
„Dies gilt für alle Batterie-Energiespeicheranlagen sowohl innerhalb von Windkraft-Eignungszonen … als auch auf Grünflächen mit
gesonderter Widmung … für Windkraftanlagen.“ Ein PV-Hybrid in einer PV-Zone, die auch Windkraft-Eignungszone ist, braucht also die
Speicherzone; das Modell hat dafür keine Eingabe und gibt `keinHindernis`.
Vorschlag: Pflichtfeld `aufWindflaeche : Bool`; ist es wahr und `inSpeicherZone` falsch, vor `mitBetrieb` `unzulaessig` (Abs 12
wie bei Fund 1); Befund und Satz `windhybrid_nur_speicherzone` ergänzen.

## Klasse 3 (klein)

**3.** `sicherheitNoetig`: alter Errichtungsbeginn gibt `some .offen` auch bei `aufFreiflaeche = false`, obwohl § 22i nur
Freiflächen trifft. Vorschlag: zuerst `!aufFreiflaeche` → `some .nein`.
**4.** `speicherEingestellt`: keine Eingabe zur Freifläche; ein Speicher im Gebäude ergibt `ja`, die Frage `stillstand_drei_jahre`
liest das als Rückbaupflicht. Vorschlag: im Docstring sagen, dass nur Anlagen auf Freiflächen gemeint sind (§ 22i Abs 1).
**5.** `Einkaufszentren.ortskernlageKlein`: Abs 9 gilt „Für Supermärkte“, eine Eingabe dazu fehlt (anders als bei
`kleinerSupermarkt`). Vorschlag: Parameter `supermarkt : Bool`.
**6.** `Bausperre.unbilligeHaerte`: `kundgemachtAm` ist nach Abs 2 die Kundmachung der **beabsichtigten** Aufstellung bzw. die
Meldung der Änderung, in `antragRechtzeitig` heißt `kundmachung` die des Planes. Wer dieses Datum einsetzt, bekommt falsch `ja`.
Vorschlag: Parameter `absichtKundgemachtOderGemeldetAm`, Docstring mit „beabsichtigten“.
**7.** `Bausperre.bewilligungMoeglich`: `ja` heißt nur „§ 52 steht nicht entgegen“; Name sagt mehr. Vorschlag: Docstring ergänzen.

## Klasse 4 (Prosa)

**8.** `Bausperre.lean` Kopf: „die Ausnahmen nach Feststellung des Gemeinderats (Abs 3 Satz 2)“ steht unter „Nicht modelliert“,
`bewilligungMoeglich` hat aber die Eingabe `ausnahme`. Vorschlag: „nur als Eingabe“.
**9.** `Bausperre.lean` Kopf „Geltungsbeginn“: „davor `nichtGeregelt`“; die Funktionen geben `none`.
**10.** `Einkaufszentren.lean` Befund „Fristende am Samstag (`baubeginn_wochenende`)“: Der Satz rechnet mit Sonntag, 4. März 2029.
Vorschlag: „am Wochenende“, „vom freien Tag“.
**11.** `Solaranlagen.ueber_grenze_nur_in_zone`: Docstring nennt die Voraussetzung `altwidmung = .nein` nicht (§ 56 Abs 12).
**12.** Frage `kleiner_speicher_braucht_widmung` („Nein“) setzt voraus, dass § 56 Abs 12 nicht greift; in der Frage ergänzen.
**13.** Frage `eigenversorgung_siebzig`: Die Antwort verschweigt, dass die Fläche der **Anlage** selbst Betriebs- oder
Industriegebiet in der Zone sein muss (die Frage nennt nur die Werkshalle). Satz ergänzen.

## Frühere Korrekturen

Funde 1 bis 8, 10 bis 23 des ersten Reviews: im Code vorhanden und gegen den Text stimmig (Rest: Funde 3, 5 und 8 oben).
Fund 9 ist zu weit umgesetzt (Fund 1 oben).

## Prüfblatt: drei Abschnitte „no effect“

§ 2 (Abgrenzung Bund und Nachbarländer), § 22f (kein Treffer zu Speicher oder Solar; § 22h Abs 3 verweist nur auf die Zonenlage,
die aber fehlt, siehe Fund 2) und §§ 57, 58 (Umsetzung, Informationsverfahren): bestätigt.

## In Ordnung

35 m² und 200 m², Widmungen Z 1 bis 6 und 9, genau 10 ha offen, 70 % inklusiv, 80 und 500 m², Ortskernkriterien,
Flächengrenzen, § 22c Z 1 und 2, sechs Wochen (Montag 15. Februar 2027), 25 MWh, „mehr als zwei Jahre“, Bausperre zwei und drei
Jahre ab Erlassung mit Beginn nach dem Kundmachungstag, Jahresfrist § 53.

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | `offen` nach § 56 Abs 12 nur noch außerhalb der Speicherzone und nur, wenn die Versiegelung nicht entgegensteht |
| 2 | Eingabe `aufWindflaeche` ergänzt, Satz `windflaeche_braucht_speicherzone` |
| 3 | ohne Freifläche jetzt `nein`, vor der Prüfung des Errichtungsbeginns |
| 4 | Docstring sagt, dass nur Anlagen auf Freiflächen gemeint sind |
| 5 | Parameter `supermarkt` ergänzt |
| 6 | Parameter in `absichtBekanntAm` umbenannt, Docstring mit „beabsichtigten“ |
| 7 bis 13 | Docstrings, Kopftexte und die beiden Fragen wie vorgeschlagen berichtigt |

Nicht abgefragt bleibt die Rechtsprechung zu den einzelnen Bestimmungen (§§ 22b bis 22d, 22h, 22i, 52, 53).
