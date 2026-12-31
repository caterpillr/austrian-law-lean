# Review ASVG Paket 10 (§§ 262 bis 291), Zweig asvg-10

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nicht gebaut.

**Zahl je Klasse: K1 4 · K2 0 · K3 5 · K4 7**

## K1 (falsches Rechtsergebnis)

**1. § 7 APG fehlt: Abfindung sechsfach/dreifach für Jahrgänge ab 1955.** `ASVG/HinterbliebeneAbfindung266.lean:251` (`abfindungHoehe`), Frage in `Fragen/BerufsunfaehigkeitHinterbliebene.lean:83`.
Norm, § 7 APG: „Die §§ 264, 266 und 269 ASVG … sind so anzuwenden, dass … 4. die Abfindung anstelle des Sechsfachen der Bemessungsgrundlage sechs Vierzehntel und anstelle des Dreifachen der Bemessungsgrundlage drei Vierzehntel jener Bemessungsgrundlage, die bei einem Arbeitsunfall zum Stichtag (§ 223 Abs. 2 ASVG) gegolten hätte, beträgt.“ § 1 Abs 3 APG nimmt nur vor 1955 Geborene aus (§ 7 Z 3 gilt auch für sie).
Modell und Antwort („das Sechsfache der Bemessungsgrundlage“) rechnen für alle Jahrgänge 6× bzw. 3× nach § 238, also im Regelfall heute falsch.
Vorschlag: Geburtsdatum als Eingabe; ab 1955 6/14 bzw. 3/14 der Unfall-Bemessungsgrundlage (eigener Parameter); Frage und Test anpassen. Den Fall unter sechs Versicherungsmonaten ändert Z 4 dem Wortlaut nach nicht.

**2. `ehegatteBerechtigt` sagt im Fall Z 2 `true`.** `HinterbliebeneAbfindung266.lean:270`: `f.isSome && !…` ergibt für `some .ohneHinterbliebene` true.
Norm, § 269 Abs 1 Z 2: „der Reihe nach die Kinder, die Mutter, der Vater, die Geschwister“; Witwe und Partner stehen nur in Z 1.
Vorschlag: `f == some .ohneWartezeit && !…`, dazu ein Beispiel mit Z 2.

**3. `pensionspunkte` kennt den Deckel von 280 Monaten nur beim vorzeitigen Antritt.** `ASVG/Knappschaft275.lean:409`; der Test `pensionspunkte 300 0 = 300` belegt 30 Punkte.
Norm, § 285 Abs 4: „Bei der Bemessung des Steigerungsbetrages … sind nur Versicherungsmonate der knappschaftlichen Pensionsversicherung und Beitragsmonate aus der Angestelltenversicherung gemäß § 235 Abs. 2 bis zum Höchstausmaß von 280 Versicherungsmonaten zu berücksichtigen.“ `bemessungsMonate` deckelt, `pensionspunkte` nicht: zwei Funktionen, zwei Antworten.
Vorschlag: `pensionspunkte` auf `min 280` setzen (Eingabe aus `bemessungsMonate`), Test korrigieren.

**4. Knappschaftspension ohne § 254 Abs 3.** `Knappschaft275.lean:181` (`knappschaftspensionAnspruch`) trägt `@key …/p277/abs2`, rechnet den Verweis aber nicht.
Norm, § 277 Abs 2: „§ 254 Abs. 3 und § 256 in der am 31. Dezember 2013 geltenden Fassung sind entsprechend anzuwenden.“ § 254 Abs 3: nach Anfall einer Alterspension (außer Knappschaftssold) „kann ein Anspruch auf Invaliditätspension nicht mehr entstehen“. Das Modell sagt auch dann `ja`.
Vorschlag: Eingabe `fruehereEigenpension` wie in `vollpensionAnspruch`; § 256 aF (Befristung) rechnen oder `@nicht-modelliert`.

## K3 (fehlende Prüfung)

**5. § 7 Z 1 bis 3a APG auch bei Witwen- und Waisenpension nirgends genannt** (`Witwenpensionsausmass264.lean:138`, Köpfe von 264 und 266). Z 1: fiktive Pension nach §§ 5 und 6 APG; Z 2: weitere Monate nach Invaliditätspension +0,25 % je Monat (die Basis `erhoehteInvaliditaetspension` folgt § 261); Z 3, 3a: Neufeststellung. §§ 264, 266 gelten auch für APG-Pensionen, aber mit diesen Abwandlungen; das Modell sagt dazu nichts. Vorschlag: Geburtsdatum in `bemessungsPension` oder mindestens Annahme und „Nicht modelliert“.

**6. § 284 Z 3: 1,955 Steigerungspunkte nicht gerechnet.** `Knappschaft275.lean:367` trägt `@key …/p284/z3`, rechnet nur 4,45 % und die Höchstausmaße. „Statt 1,78 Steigerungspunkten sind jeweils 1,955 Steigerungspunkte … heranzuziehen“. Vorschlag: Funktion ergänzen.

**7. Bergmannstreuegeld bei Tod.** `Knappschaft275.lean:270` (`zustehtAn`) liefert einen Empfänger ohne Prüfung der Voraussetzungen („die Voraussetzungen … gemäß Abs. 1, mit Ausnahme des Anfalles … gegeben“). Weder die Teilung „im Verhältnis der Höhe ihrer Pension“ noch „zu gleichen Teilen“ ist gerechnet, obwohl Satz 1 und 2 getaggt sind.

**8. `verwaisung` ohne toten Elternteil** (`HinterbliebeneAbfindung266.lean:97`): `verwaisung false false _ = einfach`; `waisenpension` gibt dann 40 vH. Vorschlag: `Option`.

**9. § 284c ohne Stichtag** (`aufschubDeckel`): § 261c nannte 91,76 noch in der Fassung von 2012 (NOR40049423); für jene Zeit ist die Ersetzung eindeutig, das Modell hat aber kein Datum. Dazu § 607 Abs 7: bei Anspruch bis 31. Dezember 2003 alte Fassung, wenn günstiger. Vorschlag: Stichtag als Eingabe oder Geltung angeben.

## K4 (Text)

10. `Fragen/…:83`: „Mein Partner … Ja“: für Lebensgefährten ist es nicht ja. Frage auf „Mein Ehemann oder eingetragener Partner“; Ausnahme § 269 Abs 3 und „nur mangels Wartezeit“ nennen.
11. `Fragen/…:62`: „Sie endet“ ist durch den Satz nicht gedeckt (`Witwenpension258.erlischt` mit einsetzen).
12. `Witwenpension258.lean:242`: „Die Abfertigung nach § 265 … ist nicht modelliert“ stimmt nicht mehr.
13. `Knappschaft275.lean:83`: „nur als Verhältnisrechnung gezeigt“: eine solche Rechnung gibt es nicht.
14. `Witwenpensionsausmass264.lean:420`: `@key …/abs7/satz5` an `antragFuerFeststellung`; Satz 5 („Das gleiche gilt für die Festsetzung eines geringeren Ausmaßes“) betrifft Beginn/Ende.
15. `Knappschaft275.lean:202`: „die fünfte Voraussetzung“ ist Z 4. `Kinderzuschuss262.lean:140`: Docstring nennt `invalide`, Parameter heißt `genannteLeistung`.
16. `Witwenpensionsausmass264.lean:56`: Abs 6a nennt fest die Höchstbeitragsgrundlage 2012 (§ 45); sie ist aus der Kundmachung für 2012 zu belegen, nicht aus BGBl. II Nr. 386/2026 (Kundmachung für 2027). Ob 386/2026 etwas dazu sagt, wurde nicht geprüft; die Beispiele setzen 8 460 € ohne Beleg ein.

## Zu den Schwerpunkten

* § 264 Abs 2, 3, 4, 6, 6a, 8 bis 10: Wortvergleich stimmt (Tabelle).
* § 265: 35fach stimmt; `wiederaufleben` stimmt; Anrechnung nur aus aufgelösten Ehen deckt RS0108700 (im Kopf nicht zitiert, Ergänzung empfohlen: eigene Pension wird nicht angerechnet).
* § 273 gegen § 255: Abs 2a, 90 Monate, halbe Zeit, Abs 3 (3a, 4, 6, 7) stimmen.
* § 266: aus fiktiver Witwenpension mit 60 samt 60 vH Steigerungsbetrag; kein Mindestbetrag im Text.
* § 262: 29,07 €, ab 18 auf Antrag, einmal je Kind: stimmt.
* § 284c: Fehler-Eintrag trifft zu (§ 261c nennt heute 94,28, früher 91,76). Ergänzen: § 607 Abs 7 hält die Fassung 2003 für Altfälle.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `bemessungsPension` | § 264 Abs 1 | stimmt, APG § 7 fehlt (5) |
| `steigerungsbetragMitWeiteren` | Abs 1 Z 4 | stimmt |
| `anteil`, `hundertsatzAusAnteil` | Abs 2 | stimmt |
| `grundlageWitwe`, `grundlageVerstorben` | Abs 3, 4 | stimmt |
| `zaehltAlsEinkommen`, `mitAbs5a/5b` | Abs 5 bis 5b | stimmt |
| `erhoehterSatz`, `verminderterSatz`, `witwenpension` | Abs 6, 6a | stimmt |
| `beginn`, `endeMit`, `laengstensBis` | Abs 7, 7a | stimmt |
| `deckelEntfaellt`, `geschiedenenPension` | Abs 8 bis 10 | stimmt |
| `waisenpension` | § 266 | stimmt (APG: 5) |
| `abfertigung`, `wiederaufleben`, `wiederauflebenAb`, `anrechnung`, `anrechnungAb` | § 265 | stimmt |
| `fall`, `reihenfolge`, `erfuelltZ2` | § 269 Abs 1 | stimmt |
| `abfindungHoehe` | § 269 Abs 2, § 291 | Abweichung (1) |
| `ehegatteBerechtigt` | § 269 Abs 3 | Abweichung (2) |
| `leistungMitZuschuss`, `anspruch`, `betrag`, `monatlich` | §§ 262, 286 | stimmt |
| `fruehstarterbonus` | §§ 262a, 286a | stimmt |
| `berufsschutz`, `berufsunfaehig`, `anspruch`, `rehabilitationsgeld` | §§ 271, 273, 273b | stimmt |
| `soldAnspruch`, `soldStand`, `alterspension…` | §§ 275, 276 | stimmt |
| `dienstunfaehig`, `pensionStand` | §§ 277 Abs 3, 278 | stimmt |
| `knappschaftspensionAnspruch` | § 277 Abs 1, 2 | Abweichung (4) |
| `vollpensionAnspruch`, `treuegeld`, `nichtUnterbrochen` | §§ 279, 281, 288 | stimmt |
| `zustehtAn` | § 281 Abs 2 | Abweichung (7) |
| `leistungszuschlagZehntel`, `mitDeckel66`, `bemessungsPensionKnappschaft` | §§ 284, 289 | stimmt |
| `verminderung` | § 284 Z 3 | unvollständig (6) |
| `pensionspunkte` | § 285 | Abweichung (3) |

## Gründe, Werkzeuge, Stichprobe, Übersicht

* `@nicht-modelliert`: tragfähig; bei §§ 270, 282 gilt die Begründung nur, solange die verwiesenen Funktionen vollständig sind (APG § 7).
* `stellen --streng` 83/83, 203/203, 0/0; `stellen` gesamt 0 Fehler (204 Warnungen); `hinweise` 0/0; `zitate --offline` OK (6 Dokumente ohne Text); `kernlogik` 0 harte Verstöße; `vorpruefung` 0.
* Mitgelieferte Reviews mit „behobenen“ Funden gibt es nicht (nur der Bericht des Schreib-Agenten); Stichprobe entfällt. `stand/` neue Datei, nichts verloren.
* Übersichtsseiten: möglich, nicht zwingend: (a) Frühstarterbonus 2027 1,28 € je Monat, höchstens 60 Monate (§ 262a); (b) Abfertigung bei Wiederheirat 35fach, Wiederaufleben frühestens nach 2½ Jahren (§ 265).

## Nicht geprüft

BGBl. II Nr. 386/2026 selbst (Beträge 2027 nur rechnerisch stimmig mit 1,034 bzw. 1,046); Jahresbeträge 2017 bis 2026 nur stichprobenweise gegen die Anmerkungen; Rechtssätze außer jenen zu § 265 nicht am Volltext; VwGH, VfGH; Vorfassungen der §§ 262 bis 291; Mutation und Bau.
