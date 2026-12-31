# Review ASVG Paket 20 (§§ 500 bis 538z), Commit a7e5e7acc

Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 1, K2: 4, K3: 1, K4: 4**

## K1 (falsches Rechtsergebnis)

### K1-1 `nachentrichtungAbs5` sagt `ja` ohne Vorversicherung und ohne Grund nach § 500
`AustrianLawLean/ASVG/NsVerfolgte500.lean:306`

§ 502 Abs 5: „**Abs. 4 gilt entsprechend** auch für Personen, die sich nach dem 9. Mai 1945 in Österreich aufgehalten haben und danach ausgewandert sind, sofern diese Auswanderung aus Gründen, auf die der (die) Betreffende keinen Einfluß hatte, nicht früher möglich war und sie nicht später als am 15. Mai 1955 erfolgt ist.“

Abs 4 verlangt Beitrags- oder Ersatzzeiten seit dem 1. Juli 1927 (oder den Ersatz nach Abs 6). § 500 zählt Abs 5 zur Gruppe derer, die aus den genannten Gründen einen Nachteil erlitten haben; § 506 Abs 3 verlangt dafür die Glaubhaftmachung. Die Funktion fragt nur Aufenthalt, Hindernis und Datum. `nachentrichtungAbs5 ja ja ⟨1955,5,15⟩ = ja` gilt also auch für jemanden ohne jede Vorversicherung. Das ist eine falsche Zusage.

Vorschlag: Parameter `vorversichert` und `nachteilAusGrund500` ergänzen (wie bei `nachentrichtungAbs4`), Beispiele `vorversichert = nein → nein` und `offen → offen`.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 `nachzahlungspflicht nein = ja` erfindet eine Pflicht
`NsVerfolgte500.lean:292`. § 502 Abs 2 Satz 4: „Für Versicherte, die als Pflichtbeitragszeiten geltende Zeiten gemäß Abs. 1 nachweisen, entfällt die Pflicht zur Nachzahlung der Beiträge“. Abs 2 bis 4 sind Rechte („können … erwerben/nachentrichten“). Die Funktion gibt `ja` (zahlungspflichtig) für jede Person ohne Zeiten nach Abs 1, auch wenn sie nichts beantragt hat. Aus dem Satz folgt nur der Entfall.
Vorschlag: in `entfaelltNachzahlungspflicht` umbenennen und bei `nein` `offen` lassen, oder als Eingabe „Nachzahlung nach Abs 2 bis 4 gewählt“ verlangen.

### K2-2 `zaehltAlsKvPflichtzeit … .anderes = nein` aus schweigendem Text
`AustrianLawLean/ASVG/ZeitenErwerb506a.lean:177–179`. § 506b Abs 8: „Hinsichtlich des Beginnes einer Selbstversicherung … gemäß § 16 und der Erfüllung bzw. des Entfalls der Wartezeit gemäß § 124 gelten Zeiten … als Zeiten der Pflichtversicherung in der Krankenversicherung“. Der Satz enthält kein „nur“; über andere Zwecke (Abkommen, Unionsrecht, andere Bestimmungen) sagt er nichts.
Vorschlag: `.anderes => offen`, Beispiel anpassen.

### K2-3 `neuesLeistungsrecht` übergeht die Ausnahme des § 522 Abs 2
`AustrianLawLean/ASVG/Uebergang507.lean:150`. Abs 1: „gelten, soweit in den folgenden Vorschriften nichts anderes bestimmt ist“. Abs 2: Die Leistungsbestimmungen „gelten nicht für Pensionen aus dem Versicherungsfall des Todes, wenn der Stichtag … zwar nach dem 31. Dezember 1955 liegt, aber im Zeitpunkt des Todes ein Anspruch auf eine Pension … aus der Zeit vor dem 1. Jänner 1956 bestand“. Die Funktion gibt dafür `true`. Der Docstring warnt nur für `false`. Heute praktisch kaum noch ein Fall, die Aussage ist aber falsch.
Vorschlag: Eingabe `todesfallNachAltanspruch` (dann `false`) oder dreiwertig; Abs 2 samt @key mitrechnen.

### K2-4 Frage zu § 506b: „Nein“ und zugleich „was danach gilt, sagt das Gesetz nicht“
`AustrianLawLean/Fragen/NsVerfolgte.lean:39–40`. Gefragt ist: „Können Sie … noch Beiträge … zahlen?“ Die Antwort sagt „Nein“. § 506b Abs 7 sagt nur „sind innerhalb von 18 Monaten … zu leisten“; das Modul nennt die Folge selbst offen. Belegt ist, dass die Frist vorbei ist, nicht, dass die Zahlung ausgeschlossen ist. Die Zeile der Fristen-Seite ist richtig vorsichtig.
Vorschlag: „Nicht mehr in der Frist: Die 18 Monate sind am 30. Dezember 2026 abgelaufen. Ob danach noch gezahlt werden kann, sagt das Gesetz nicht; fragen Sie sofort bei der Pensionsversicherungsanstalt.“ (Oder die Frage als „rechtzeitig?“ stellen.)

## K3 (fehlende Prüfung)

### K3-1 `pflichtschulzeit` ohne „österreichische Pflichtschule“
`NsVerfolgte500.lean:241`. § 502 Abs 1a: „Zeiten des Besuches einer **österreichischen** Pflichtschule“. Die Funktion hat dafür keine Eingabe; ein nachgeholter Schulbesuch im Ausland durch eine nicht ausgewanderte Person ergäbe `ja`.
Vorschlag: Eingabe `oesterreichischePflichtschule`.

## K4 (Text)

- **K4-1** `Uebergang507.lean:90`, Grund zu § 532 trifft nur Abs 1 (Jahrgänge) und teils Abs 3 (Stand 1938). Abs 2 (Angestellte und Knappschaft: Anrechnung, wenn der Zeitraum seit dem ersten Versicherungsmonat zu drei Vierteln belegt ist) hat weder Jahrgangsgrenze noch Stichjahr. Grund neu fassen, etwa: Er knüpft an die Anrechenbarkeit nach § 233 in früherer Fassung an (der heutige § 233 kennt sie nicht).
- **K4-2** `NsVerfolgte500.lean:53`, Zitat RS0106514 bricht mitten im Satz ab. Es folgt „(und nicht in irgendeinem Drittland, aber auch dem außerhalb der Republik Österreich gelegenen ehemaligen Deutschen Reich und damit ebenfalls bezogen auf Österreich im Ausland) zugefügt worden und damit widerfahren ist“. Der Abbruch wirkt enger als der Rechtssatz. Ganz zitieren.
- **K4-3** `Fragen/NsVerfolgte.lean:19`: „Die Behörde hat sie selbst festzustellen (§ 506 Abs 3 ASVG)“. Das steht nicht im Paragrafen, sondern in OGH RS0085654. So nennen, wie es der Befund in `site/beitraege/befunde/ASVG-20.md` tut.
- **K4-4** `Fragen/NsVerfolgte.lean`, Fragen 1 und 2: kein nächster Schritt. Ein kurzer Satz genügt („Stellen Sie den Antrag bei der Pensionsversicherungsanstalt bzw. Ihrem Pensionsversicherungsträger“, soweit im Wortlaut gedeckt). Frage 2 nennt außerdem die Voraussetzung nicht (frühere Versicherungszeiten oder Fall des Abs 6, Zeiten nur bis 31. März 1959). Ton sonst sachlich und würdig.

Anregung, kein Fund: Für lebende Betroffene und Nachkommen wohl am wichtigsten ist § 502 Abs 6 Satz 2 (1938 bis 1945 Geborene). Eine eigene Frage dazu lohnt. Dabei RS0106516 und VwGH 2011/08/0090 beachten: die Voraussetzungen müssen in der eigenen Person vorliegen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| imZeitraum500, grund500, zumKreisNachteil500 | § 500 | stimmt |
| zumKreisAuswanderung500 | § 500 | stimmt |
| lebtNachAusbuergerungAuf, lebtNachRuhenAuf | § 501 Abs 1 | stimmt |
| nachzahlungAb, nachzahlungCent | § 501 Abs 2 S 1 | stimmt |
| zuschlagMoeglich, zuschlagHoechstensCent | § 501 Abs 2 S 2 | stimmt (Ermessen offen) |
| ersatzAbs6Satz1/2, vorversicherung, monatNachentrichtbarAbs6 | § 502 Abs 6 | stimmt (Lesart S 3 gekennzeichnet) |
| pflichtbeitragszeitAbs1, zweigAbs1, auslandsarbeitslosigkeitMonate, militaerGleichgestellt | § 502 Abs 1 | stimmt |
| staatsbuergerschaftErfuellt228 | Abs 1 S 5 | stimmt |
| auswanderungsErsatzzeit | Abs 1 S 6 | stimmt |
| pflichtschulzeit, zweigPflichtschulzeit | Abs 1a | K3-1; Zweig stimmt |
| nachzahlungAbs2, nachzahlungBis, nachzahlungAbs3Cent | Abs 2, 3 | stimmt |
| teilzahlungenZuBewilligen, steigerungsbetragGewaehrt | Abs 2 S 2, 3 | stimmt |
| nachzahlungspflicht | Abs 2 S 4 | K2-1 |
| nachentrichtungAbs4, nachentrichtungBis | Abs 4 S 1 | stimmt |
| nachentrichtungAbs5 | Abs 5 | K1-1 |
| beitragJeMonatCent, nachentrichtungCent | Abs 4 S 2 | stimmt: 47,45 × 1,046 = 49,63; BGBl. II 386/2026 Z 72 bestätigt. Maßgebliches Jahr als offen gekennzeichnet |
| zahlungAnPensionsversicherungsanstalt | Abs 4 S 3 | stimmt |
| schuljahrGiltVollendet, auslandsschuleGleichgestellt | Abs 7 | stimmt |
| ruhenBeiAuslandNichtAnzuwenden | § 503 Abs 1 | stimmt |
| leistungsbeginnNach503 | § 506 Abs 2 | stimmt |
| glaubhaftmachungVerlangt, nachweisErbracht, bindetTraeger | § 506 Abs 3 | stimmt |
| anhaltungErfasst, zeitArt, bundZahltBeitraege | § 506a | stimmt |
| tagesbeitragsgrundlage, massgeblichesJahr | § 506a | stimmt |
| nachentrichtungsrecht506b, erwerbbareMonate, beitragsgrundlage506b, beitragJeMonat506bCent | § 506b Abs 1 bis 4 | stimmt |
| ausgeschiedenFuerWeiterversicherung | Abs 5 | stimmt |
| zahlungsfrist506b, fristgerecht506b | Abs 7 | stimmt (18 Monate, Klemmung, freier Tag offen) |
| zaehltAlsKvPflichtzeit | Abs 8 | K2-2 |
| neuesLeistungsrecht | § 522 Abs 1 | K2-3 |
| witwenpension522k, witwenpension522l | §§ 522k, 522l | stimmt |
| witwenpensionBetragCent | § 522k Abs 2 | 2017 bis 2026 wie Anm. 1; 2027 292,39 € laut BGBl. II 386/2026 Z 73 |
| erstrecktSich210 | § 526 | stimmt |

## „Nicht modelliert“ (Stichprobe am Normtext)

Geprüft: §§ 512a, 514 Abs 2, 519, 520, 521, 522 Abs 2 bis 5, 522f Abs 8 und 9, 525, 528a, 531, 532, 533.

- Tragfähig: 512a, 514 Abs 2, 519, 520, 521, 522 Abs 4 und 5, 525, 528a, 531.
- 522 Abs 2: siehe K2-3. 532: siehe K4-1.
- 522 Abs 3: ehrlich begründet; die Liste (Ruhen, §§ 292 bis 307 u. a.) wirkt für noch laufende Altleistungen und wäre klein modellierbar.
- 522f Abs 8 und 9: nur noch theoretische Fälle; Abs 9 kann beim Tod eines sehr alten Rentenbeziehers noch wirken. Kein Vorrang.
- 533: ehrlich. Er wirkt auf offene Nachentrichtungen nach § 502 Abs 4 (Ausmaß, Fälligkeit); § 31 des 1. SV-NG ist nicht erfasst.

## Beträge, Fristen, Befunde, Rechtsprechung

- 282,78 € (2026) und 292,39 € (2027): monatliche Witwenpension nach § 522k Abs 1, über § 522l Abs 2 auch nach § 522l. Bezeichnung und Jahre stimmen. Eine Zeile auf der Beträge-Seite ist nicht nötig.
- Beträge-Zeile zu § 502 und Fristen-Zeile zu § 506b stimmen. Beide Befunde sind durch Gesetz bzw. RS0085654 gedeckt. Keine alltagstaugliche Übersichtszeile vermisst.
- Am Zwischenspeicher geprüft: RS0085654, RS0083178, RS0085684, RS0085658, RS0106516, RS0053267, RS0106514 (K4-2).
- Am RIS geprüft: VwGH 2011/08/0090 X02 und 2009/08/0016 X03 (Inhalt stimmt).

## Werkzeuge

`vorpruefung.py`: 0 Hinweise. `stellen.py --streng` (drei Module): 0 Fehler, 0 Warnungen. `stellen.py`: 0 Fehler. `hinweise.py`: 0. `verify/kernlogik.py`: OK. `doppelte-saetze.py`: kein Treffer in den neuen Modulen. `zitate.py --offline`: keine Beanstandung, aber 8 Dokumente ohne Text im Zwischenspeicher, diese Dateien nicht geprüft.

## Nicht geprüft

- Bau, Mutation, Gate, Link-Prüfung.
- VwGH 2002/08/0231, 2010/08/0053, 85/08/0161, 87/08/0254, 2009/08/0016 X01; VfGH B89/05; RS0044830, RS0085481, RS0054418.
- „Nicht modelliert“ außerhalb der Stichprobe.
- Anpassungsfaktor 2027 selbst (nur der kundgemachte Betrag).
