Inoffiziell, keine Rechtsauskunft.

# Gegenprüfung: Tiroler Wohnbauförderungsgesetz 1991, Altförderungen, Kredit, Bürgschaft, Gremien

Gegenstand: `TirWFG/Altfoerderungen`, `Kreditbedingungen`, `Buergschaft`, `Gremien`, `Fragen/TirWFGAlt`, die Kopfänderungen in `Eigentum` und
`Kuendigung`, der Punkt in `site/befunde.md`. Zuerst Normtext und Fragen gelesen und eigene Antworten gebildet, dann das Modell verglichen.
Grundlage: die gespeicherten RIS-Texte (Fassung vom 28. Dezember 2026), keine neue Abfrage. Die Fälle zu 2.3, 2.4, 3.1, 3.3 und 3.4 wurden
mit `#eval` nachgerechnet.

Kein Fund der Klasse 1: Die geprüften Grenzen (20 Jahre, 10 und 20 Jahre Laufzeit, 1,75 Prozentpunkte, sechs Monate, drei Jahre, Beschlußfähigkeit,
Einberufung, Listen in § 45 Abs 1 und 9) stimmen mit dem Text bzw. mit den genannten Lesarten.

## Klasse 2: unehrlicher Typ, Umkehrschluss, Widerspruch, zu sichere Antwort

**2.1 `Fragen.TirWFGAlt.frage_kreditlaufzeit`.** Die Frage lautet, ob die Laufzeit für die Förderung reicht, die Antwort ist Ja. Belegt ist nur,
dass der Kredit § 6 Abs 5 erfüllt. § 6 Abs 1, 4 und 6 bleiben offen. Korrektur: Frage auf die Kreditbedingung des § 6 Abs 5 beschränken und im
Docstring sagen, dass damit noch nicht gefördert wird.

**2.2 `site/befunde.md`, Punkt zur Tiroler Wohnbauförderung.** Der Satz, wer eine alte Förderung mit offenem Eigenmittelersatzdarlehen habe,
bekomme das Verbot nicht gelöscht, ist zu weit. § 45 Abs 2 gilt nur für die Gesetze 1968 und 1984 („Wurde nach diesen Gesetzen neben dem
Förderungskredit auch ein Eigenmittelersatzdarlehen gewährt“); `loeschungAlt` gibt für 1954 selbst `none`. Korrektur: beide Gesetze nennen.

**2.3 `Buergschaft.sicherstellungZulaessig`, Eigentümer mit Treuhanderklärung.** Ohne Unmöglichkeit oder Unzweckmäßigkeit steht `some .nein`,
für `.andere` aber `.offen`, weil § 22 Abs 4 die grundbücherliche Sicherstellung entfallen lassen kann. Dieser Grund gilt für die
Treuhanderklärung ebenso. Korrektur: auch dort `.offen`, oder die Grenze nach Abs 4 als Eingabe nehmen und nur darüber `.nein` sagen.

**2.4 `Buergschaft.zahlungNachBedingung`, Absehen vom Titel.** Mit Absehen und ohne Titel ergibt sich `.offen`, mit Absehen und einem seit
wenigen Wochen vollstreckbaren Titel `.nein`. Ob nach dem Absehen die sechs Monate noch zählen, sagt Abs 3 nicht. Korrektur: bei
`vomTitelAbgesehen` und nicht abgelaufener Frist `.offen`, mit Beispiel.

**2.5 `Buergschaft.vorrangEinraeumbar`.** § 22 Abs 3 nennt nur notwendige Bedingungen („nur einräumen, wenn“). Sind sie erfüllt, liefert das
Modell `.ja`, als dürfe der Vorrang eingeräumt werden, ohne Hinweis im Docstring. Korrektur: umbenennen (etwa `vorrangNichtAusgeschlossen`) oder
im Docstring sagen, dass `.ja` nur heißt, dass Abs 3 nicht entgegensteht.

**2.6 `Buergschaft.rueckstandGedeckt`.** § 12 Abs 2 sagt, worauf sich die Bürgschaft „höchstens“ beziehen darf. `.ja` heißt daher nicht, dass die
Bürgschaft den Rückstand deckt, sondern nur, dass sie sich darauf beziehen darf. Korrektur: Docstring und Name entsprechend; `.nein` bleibt.

**2.7 `Altfoerderungen.quelle1954`.** Für eine Zusicherung nach dem Gesetz 1954 gibt die Funktion pauschal `.frueher`. `regelQuelle` antwortet für
dieselbe Förderung je nach Frage `.ungeklaert` oder `.dieses` (Abs 4, 5 und 9). Korrektur: `quelle1954` streichen oder auf `.ungeklaert` setzen.

**2.8 `Gremien`, Kopf `## Befunde` und `frage_fachausschuss`.** Die Aussage, beim Fachausschuß ersetze niemand den Vorsitzenden, geht über
§ 42 Abs 5 hinaus: Er nennt nur keinen Stellvertreter. Ob das Regierungsmitglied nach anderen Vorschriften vertreten wird, wurde nicht geprüft.
Außerdem fehlt in der Antwort, dass in dringenden Fällen der Umlaufweg bleibt (§ 42 Abs 7). Korrektur: beides so formulieren.

## Klasse 3: fehlende Prüfung

**3.1 `Kreditbedingungen.kreditZulaessig`, Fixzins unter fünf Jahren.** Immer `none`, auch wenn der Kredit mit Zinsen an Z 1 oder Z 2 scheitert
(59 Monate fix, Laufzeit 12 Monate). Dann erfüllt er weder lit a noch b noch c. Korrektur: `some false`, wenn nicht zinsenlos und `z1` oder
`zinsenDekursiv` fehlt; sonst `none`.

**3.2 § 40 Abs 2, Kuratorium.** Die weiteren Mitglieder sind „aus dem Kreis der Mitglieder des Wohnbauförderungsbeirates“ zu bestellen. Das prüft
keine Funktion; `bestellungNichtAusgeschlossen` sagt `true` auch für jemanden außerhalb des Beirats, und `vorschlagsrechte` trägt
`@key 20000205/p40/abs2`. Korrektur: Eingabe `mitgliedDesBeirats` für das Kuratorium (Ersatzmitglieder nach § 40 Abs 4 gesondert bedenken) oder
`@nicht-modelliert` mit Grund.

**3.3 `Gremien.beschlussfaehig`, unmögliche Besetzung.** Vertritt der Stellvertreter den abwesenden Vorsitzenden, bleiben höchstens neun weitere
Mitglieder im Beirat (drei im Kuratorium). Das Modell nimmt zehn an und sagt `some true`. Korrektur: Obergrenze um eins senken, wenn der
Vorsitzende fehlt und der Stellvertreter da ist.

**3.4 `Gremien.umlaufAngenommen`.** § 38 Abs 5 verlangt, dass der Antrag mit Frist „allen übrigen Mitgliedern zugeleitet wird“. Dafür gibt es
keine Eingabe, und `uebrige` ist nicht begrenzt (100 ergibt `some true`). Korrektur: Eingabe für die Zuleitung an alle mit Frist, Gremium als
Parameter und `uebrige` höchstens `weitereMitglieder g`.

## Klasse 4: Text

1. `Fragen.TirWFGAlt`: Bei `frage_altfoerderung_wohnbeihilfe`, `frage_sanierung_zwanzig_jahre`, `frage_buergschaft_alte_rate`,
   `frage_fachausschuss` und `frage_beirat_einberufung` nennt die Frage Tirol nicht. Ergänzen.
2. `frage_kreditlaufzeit`, `frage_sollzins`: § 6 Abs 5 gilt nur für einen aufzunehmenden hypothekarisch gesicherten Kredit. In die Frage
   aufnehmen.
3. `frage_altfoerderung_kuendigung`: Neben Abs 4 kommen auch Abs 5 und 6 (sofortige Fälligstellung, Absehen) aus dem Gesetz 1991. Nennen.
4. `Altfoerderungen.regelQuelle`: Der Docstring verlangt Zusicherung bzw. Gewährung vor dem 1. Oktober 1991. § 45 Abs 1, 4, 5 und 9 nennen
   keinen solchen Tag (nur Abs 3 und 8). Streichen.
5. `Altfoerderungen`, `## Befunde`: Die Wendung, beim Eigenmittelersatzdarlehen halte die Löschung an, ist missverständlich. Besser: Die
   Löschung bleibt gesperrt.
6. `Altfoerderungen.Gesetz` und `## Nicht modelliert`: Die in Abs 5 auch genannten Gesetze (Wohnungsfürsorgefonds, Wohnhaus-Wiederaufbau,
   Bundes-Sonderwohnbau 1982 und 1983, sonst überwiegend mit Bundesmitteln) fehlen ohne Vermerk. Vermerken.
7. `Altfoerderungen` (Kopf) und Nachtrag in `Eigentum`: Die Wiedergabe von OLG Innsbruck 1 R 7/25a nennt acht Jahre und volle Rückzahlung, aber
   nicht, dass keine Zuschüsse mehr geleistet werden. Ergänzen.
8. Köpfe von `Altfoerderungen` und `Kreditbedingungen`: Der Satz, das Modell verschiebe Fristen nach der Zivilrechtsregel, passt nicht; dort
   wird keine Frist verschoben. Streichen.
9. `Gremien`, `## Geltungsbeginn`: Nicht alle Funktionen nehmen einen Tag (`angenommen`, `umlaufAngenommen`, `mindestSitzungenJaehrlich`). Der
   Umlaufweg in dieser Form gilt erst seit 2024. Satz einschränken oder `stichtag` ergänzen.
10. `Buergschaft.sicherstellungZulaessig`: Der Parameter `grundbuecherlicherEigentuemer` meint nach Abs 5 auch Bauberechtigte. Umbenennen
    (`eigentuemerOderBauberechtigt`).
11. `site/befunde.md`: lit a umfasst auch den Kredit der Wohnbauinvestitionsbank, nicht nur den Bausparkredit. Die Löschungssperre ist ein
    zweites Thema und braucht einen eigenen Punkt.
12. `Eigentum`, `## Geltungsbeginn` (schon vorher da): § 45 Abs 9 nennt § 9 Abs 1 lit a; der Satz, Abs 9 nenne § 9 nicht, widerspricht jetzt der
    Liste in `Altfoerderungen`. Auf § 9 Abs 4 einschränken.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1, 4.2 | Behoben: Frage auf die Kreditbedingung des § 6 Abs 5 beschränkt, hypothekarische Sicherung genannt. |
| 2.2, 4.11 | Behoben: zwei Befunde, die Löschungssperre nennt die Gesetze 1968 und 1984. |
| 2.3, 4.10 | Behoben: Treuhanderklärung des Eigentümers ohne Unmöglichkeit ist `offen`; Parameter umbenannt. |
| 2.4 | Behoben: vom Titel abgesehen und Frist noch offen ergibt `offen`. |
| 2.5, 2.6 | Behoben: Docstrings sagen, was `ja` heißt. |
| 2.7 | Behoben: `quelle1954` gestrichen, § 45 Abs 4 steht bei `regelQuelle`. |
| 2.8 | Behoben: Befund und Frage nennen den Wortlaut und den Umlaufweg. |
| 3.1 | Behoben: Fixzins unter fünf Jahren, der Z 1 oder Z 2 verfehlt, ist `false`. |
| 3.2 | Als nicht geprüft ausgewiesen (Docstring `vorschlagsrechte`). |
| 3.3, 3.4 | Behoben: Obergrenze mit Stellvertreter; Umlaufweg mit Gremium, Zuleitung und Obergrenze. |
| 4.1, 4.3 bis 4.9, 4.12 | Behoben. |

Die Behebungen wurden nicht nochmals unabhängig geprüft.
