# Review BAO Paket 6 (§§ 205a bis 253)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser, nur gelesen. Geprüft: `git diff main...bao-6`. Nichts gebaut, keine Mutation, kein Gate, keine Subagenten.

**Ergebnis: 6 × K1, 8 × K2, 6 × K3, 7 × K4.** So nicht mergen: K1 und K2 zuerst beheben.

## K1: falsches Rechtsergebnis

### K1-1 Umsatzsteuerzinsen auf neue Gutschriften: „offen“
`AustrianLawLean/BAO/Verzinsung205a.lean:261` (`ustAnwendbar`)

Für `.gutschriftVoranmeldung`, `.gutschriftFestsetzung`, `.unterschiedGutschriftVor` ist das Ergebnis der Eingabe `offenBeiInkrafttreten`. Ein Fall, der erst nach dem 20. Juli 2022 entsteht, war damals nicht offen. Wer das richtig angibt, bekommt `false`, und `ustZinsen` sagt `.offen`: auch für eine Voranmeldung von 2025. `bezugstag` wird in diesen Zweigen nicht gelesen.

§ 323 Abs 75 Satz 1: „§ 205c … tritt mit dem der Kundmachung folgenden Tag in Kraft und ist im Falle von Gutschriften gemäß § 205c Abs. 1 Z 1 lit. a und lit. b und Abs. 2 Z 1 lit. a auf alle zu diesem Zeitpunkt offenen Verfahren anzuwenden.“ Das Inkrafttreten erfasst neue Fälle ohnehin.

Vorschlag: Eingabe „Verfahren vor dem Inkrafttreten abgeschlossen“ (verneint bei neuen Fällen), Beispiel für eine Voranmeldung von 2025. Paket 8 (`paragraf205cAnwendbar`, Arbeitsstand) rechnet schon so.

### K1-2 Aussetzung: nicht abweichende Punkte werden doppelt abgezogen
`AustrianLawLean/BAO/Aussetzung212a.lean:97` (`aussetzung`)

Gerechnet wird `min(Nachforderung aus Abweichung, Herabsetzung) − (wenig erfolgversprechend + nicht abweichend)`. Die Nachforderung enthält die nicht abweichenden Punkte nicht, sie stecken nur in der Herabsetzung.

Beispiel: Nachforderung aus Abweichungen 4.000 Euro. Die Beschwerde würde um 6.000 Euro herabsetzen, davon 2.000 Euro in Punkten, die der Erklärung folgen. Auszusetzen sind 4.000 Euro, die Funktion gibt 2.000 Euro.

§ 212a Abs 1: „… insoweit auszusetzen, als eine Nachforderung … auf einen Bescheid, der von einem Anbringen abweicht, … zurückzuführen ist, höchstens jedoch im Ausmaß der … Herabsetzung der Abgabenschuld.“ Abs 2 lit b: „soweit mit der Bescheidbeschwerde ein Bescheid in Punkten angefochten wird, in denen er nicht von einem Anbringen … abweicht“.

Vorschlag: zuerst die ausgeschlossenen Beträge von der Herabsetzung abziehen, dann mit der Nachforderung deckeln. Für lit a ebenso prüfen (Feld so definieren, dass klar ist, wovon der Teil ist). Beispiel mit beiden Beträgen ungleich null an der Grenze.

### K1-3 Stundungszinsen vor 2024 ohne die 750-Euro-Schwelle
`AustrianLawLean/BAO/Verzinsung205a.lean:343` (`stundungszinsen`, rechnet ab 1. Juni 2012)

§ 323 Abs 76 Satz 6: § 212 Abs 1 bis 3 neu „sind erstmals auf Anträge anzuwenden, die nach dem 31. Dezember 2023 gestellt werden.“ Die Vorfassung (RIS, Stand 1. Juni 2022) lautet in Abs 2: „Für Abgabenschuldigkeiten, die den Betrag von insgesamt 750 Euro übersteigen, sind, …“.

Beispiel: 750,00 Euro, Ansuchen 2013, zwei Jahre Raten, Basiszinssatz um 0 %. Die Funktion setzt rund 67 Euro fest, nach damaligem Recht gibt es keine Stundungszinsen.

Vorschlag: Tag des Ansuchens als Eingabe und Schwelle vor 2024, oder vorher `.offen`. § 323 Abs 76 Satz 6 nennen.

### K1-4 Säumniszuschlag: 50-Euro-Grenze auch für Länder und Gemeinden
`AustrianLawLean/BAO/Saeumnis.lean:822` (`ersterNachHerabsetzung`), `:842` (`selbstberechnetFestzusetzen`)

Beide haben keine Eingabe „Bundesabgabe“. 1.000 Euro Landesabgabe nach Herabsetzung: 20 Euro Zuschlag, die Funktion gibt `none`.

§ 217a Z 3: „abweichend von § 217 Abs. 10 erster Satz sind Säumniszuschläge, die den Betrag von fünf Euro nicht erreichen, nicht festzusetzen.“

Vorschlag: `bundesabgabe` wie in `ersterMitSperren`, Beispiele bei 4,99 und 5,00 Euro.

### K1-5 Unterbrechung kann die Dreimonatsfrist verkürzen
`AustrianLawLean/BAO/Saeumnis.lean:809` (`stichtag2MitUnterbrechung`)

Jedes Hindernis, das bis zum Stichtag beginnt, setzt die Frist auf `stichtag2 ende`, auch wenn es vor der Vollstreckbarkeit schon vorbei war. `beginn ≤ ende` wird nicht geprüft.

Beispiel: vollstreckbar 1. Februar 2026, Hindernis 1. bis 15. Jänner 2026: Ergebnis 15. April statt 4. Mai 2026.

§ 217 Abs 3 Satz 4 und 5: „Die Dreimonatsfristen werden insoweit unterbrochen, als … Anbringen oder Amtshandlungen der Verpflichtung zur Entrichtung von Säumniszuschlägen entgegenstehen. Diese Fristen beginnen mit Ablauf der sich aus Abs. 4 ergebenden Zeiträume neu zu laufen.“

Vorschlag: Ergebnis nie früher als `stichtag2 vollstreckbar`; unmögliche Eingabe abfangen.

### K1-6 Erstbescheid „nicht voll anfechtbar“
`AustrianLawLean/BAO/Beschwerde246.lean:167` (`vollAnfechtbar`), Beispiel `:212`

`vollAnfechtbar false false false = false`. Ein gewöhnlicher erster Bescheid ist aber in vollem Umfang anfechtbar. § 251 sagt nur, was für ersetzende und endgültige Bescheide gilt: „Bescheide, die an die Stelle eines früheren Bescheides treten, sind in vollem Umfang mit Bescheidbeschwerde anfechtbar.“ Eine Beschränkung der Erstbescheide folgt daraus nicht.

Vorschlag: außerhalb der drei Fälle `.offen` („§ 251 sagt nichts“) oder die Funktion umbenennen (`vollNach251`) und den Erstbescheid nicht mit `false` festhalten.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Haftungspflichtige „nicht befugt“
`AustrianLawLean/BAO/Beschwerde246.lean:88` (`befugt`)

Ergebnis `false`, wenn der Bescheid nicht an die Person ergangen ist und kein Feststellungs- oder Grundsteuermessbescheid vorliegt. § 248 Satz 1 gibt Haftungspflichtigen gerade gegen den fremden Abgabenbescheid die Beschwerde: „… auch gegen den Bescheid über den Abgabenanspruch Bescheidbeschwerde einbringen.“ Vorschlag: Fall aufnehmen oder Name und Kommentar auf § 246 beschränken und `.offen` statt `false`.

### K2-2 Erfundener Grund bei § 238 Abs 6
`AustrianLawLean/BAO/Verjaehrung.lean:125`

„Folgen der Verjährung nach Abs 3 bis 5 nicht gerechnet.“ Der Absatz lautet: „Die Abs. 1 bis 5 gelten auch für die Einhebung und zwangsweise Einbringung der im § 207 Abs. 4 bezeichneten gegen Abgabepflichtige gerichteten Ansprüche.“ Vorschlag: richtigen Grund nennen oder als `@key` an die Funktion zur Einhebungsverjährung.

### K2-3 Entlassung „wie Nachsicht, nur die Person“ widerspricht der Rechtsprechung
`AustrianLawLean/BAO/Nachsicht235.lean:204` (`nachsicht`), `:211` (`entlassung`), `:215` (`bao_entlassung_wie_nachsicht_nur_person`)

`nachsicht` kennt keine Gesamtschuld. Der Satz zeigt nur, dass zwei Funktionen dasselbe `unbillig` durchreichen; über die Person sagt er nichts. VwGH 29. September 2011, 2011/16/0190: „Während für die Nachsicht (§ 236 BAO) das Vorliegen der maßgeblichen Voraussetzungen bei allen Mitschuldnern gefordert wird, genügt es für eine Maßnahme nach § 237 BAO, wenn die Billigkeitsgründe lediglich in der Person des antragstellenden Gesamtschuldners gelegen sind.“ Vorschlag: `nachsicht` bei Gesamtschuld „bei allen“ verlangen (mit VwGH-Beleg), Satz ersetzen.

### K2-4 Ein Basiszinssatz für den ganzen Zeitraum, „teilen“ verfälscht
`AustrianLawLean/BAO/Verzinsung205a.lean:43` (ebenso `beschwerdezinsen`, `ustZinsen`, `aussetzungszinsen`)

Der Rat „wechselt er, ist der Zeitraum zu teilen“ führt in die Irre: die 50-Euro-Grenze und die Rundung auf Cent gelten für die Summe, nicht je Teil. Beispiel: 2.500 Euro Stundung im Jahr 2025 mit den wirklichen Sätzen ergibt Teile von 33,78, 40,72 und 84,15 Euro. Zwei Aufrufe sagen „nicht festzusetzen“, richtig sind 158,65 Euro. Im Repo liegen keine Basiszinssätze als Daten.

§ 212 Abs 2: „… über dem jeweils geltenden Basiszinssatz“. Vorschlag: Liste von Abschnitten als Eingabe (die Tagessumme gibt es schon), Grenze auf die Summe; sonst den Rat streichen und die Beschränkung klar sagen.

### K2-5 Beschwerdezinsen: Abzug ohne Zeitbezug
`AustrianLawLean/BAO/Verzinsung205a.lean:170` (`beschwerdezinsen`, `tage205a` zieht `andereZinstage` ab)

§ 205a Abs 3 Satz 2 („Zinsen sind nicht festzusetzen, insoweit Anspruchszinsen gemäß § 205 oder Umsatzsteuerzinsen gemäß § 205c für den selben Zeitraum anfallen.“) fehlt in den RIS-Fassungen zum 1. Juni 2020 und 19. Juli 2022. Die Funktion rechnet ab 2012 und sagt nicht, dass der Abzug für alte Herabsetzungen nicht gilt. Die Übergangsregel dazu habe ich nicht gelesen. Vorschlag: lesen und bedingen, sonst `.offen`.

### K2-6 Mahngebühr-Fälligkeit und Antragsprüfung gelten still für alle Zeiten
`AustrianLawLean/BAO/Einbringung222.lean:177` (`mahngebuehrFaellig`); `AustrianLawLean/BAO/Aussetzung212a.lean:145` (`antragPruefen`)

§ 323 Abs 76 Satz 7: § 227a Z 1 neu „erstmals auf Mahnschreiben, die nach dem 31. Dezember 2023 bekannt gegeben werden“. Vorher (Stand 1. Juni 2023): „Die Mahngebühr wird bei Zustellung des Mahnschreibens mit der Zustellung fällig.“ Die Funktion gibt auch für 2023 zwei Wochen. § 212a Abs 2b gilt erst seit 2023, `antragPruefen` hat keinen Stichtag. Vorschlag: Stichtag oder ausdrücklicher Hinweis am Ergebnis.

### K2-7 „Ja“ aus einer bloß nötigen Bedingung
`AustrianLawLean/BAO/Rueckzahlung239.lean:188` (`zuVollstrecken`), `:194` (`rueckzahlen`); `AustrianLawLean/BAO/Beschwerde246.lean:76` (`gesondertAnfechtbar`)

§ 242 verbietet nur das Vollstrecken kleiner Beträge und das amtswegige Zurückzahlen kleiner Guthaben. `zuVollstrecken` sagt für alles darüber und für Wertzeichen `true`, `rueckzahlen` ab 5 Euro auch ohne Antrag `true`; § 239 Abs 1 sagt „kann … erfolgen“. `gesondertAnfechtbar` sagt für jede nicht nur verfahrensleitende Verfügung `true`. Vorschlag: `ausgeschlossen`/`offen` oder Namen wie `kleinbetragHindertNicht`.

### K2-8 Befund Pfandschuld ist zu weit
`site/befunde.md:291`

„Zahlungen gehen zuerst auf alle anderen Schulden, auch auf jüngere.“ Das gilt nicht bei Verrechnungsweisung (§ 214 Abs 4) und nicht, wenn die Pfandschuld Gegenstand von Mahnung, Vollstreckung oder Lastschrift ist (Abs 6: „sind in erster Linie mit Abgabenschuldigkeiten zu verrechnen, die Gegenstand der Mahnung … sind“). `mitMahnungZuerst` rechnet das selbst so. Vorschlag: „Ohne Widmung und ohne Mahnung …“.

## K3: fehlende Prüfung

### K3-1 Aussetzung der Einbringung ohne Fälligkeit
`AustrianLawLean/BAO/Einbringung222.lean:206`. § 231 Abs 1: „Die Einbringung **fälliger** Abgaben kann ausgesetzt werden, …“. Die Eingabe fehlt.

### K3-2 § 205c Abs 3: Zeitraum der Zusatzzinsen fehlt
`AustrianLawLean/BAO/Verzinsung205a.lean:295`. Frist und Form sind da, die Verzinsung „ab dem 91. Tag nach Einlangen der Voranmeldung bis zum 90. Tag nach Einlangen der Umsatzsteuerjahreserklärung“ wird nirgends gerechnet. Vorschlag: rechnen oder `@nicht-modelliert` dafür.

### K3-3 Einhebungsverjährung ohne Hemmung
`AustrianLawLean/BAO/Verjaehrung.lean:122` und `:441`. Ohne § 238 Abs 3 („Die Verjährung ist gehemmt, solange …“) nennt `einhebungEnde` bei Aussetzung ein zu frühes Jahr, also „verjährt“, obwohl nicht. Zur Hemmung während der Aussetzung VwGH Ra 2019/16/0195 und Ra 2019/13/0010. Die Funktion ist älter als das Paket; das Paket setzt nur den Tag „nicht modelliert“. Vorschlag: modellieren, bis dahin am Ergebnis sagen.

### K3-4 Lücken, je Stelle
| Stelle | Urteil | Vorschlag |
|---|---|---|
| § 209 Abs 2 | Regel mit Rechtsfolge (Hemmung) | mit Eingabe modellieren |
| § 209a Abs 3 | Regel (Bindung bei Teilverjährung) | modellieren oder Grund schärfen |
| § 209a Abs 5, 6 | Regeln mit Jahresfrist | modellieren |
| § 238 Abs 3 | siehe K3-3 | modellieren |
| § 238 Abs 4 | Satz 2: 30 Jahre | modellieren |
| § 238 Abs 5 | 3 Jahre, Wiederaufleben, Neubeginn | modellieren |
| § 238 Abs 6 | Erstreckung | `@key`, siehe K2-2 |
| §§ 227, 228 | Regeln (Mahnung, Ausnahmen) | Tags in `AbgEO/Vollstreckbarkeit`, fehlende Ausnahmen ergänzen |
| §§ 229, 230 Abs 1, 5 Satz 1, 7 | Regeln | ebenso |
| § 245 Abs 5 ab 2027 | in `maengelfristVorschrift` richtig | Grund im Modul genügt |

`stellen.py --bericht --paragraphen BAO 205-253`: 26 von 421 Stellen ohne Nennung (§ 227: 12, § 228: 2, § 229: 3, § 230: 5, § 245: 4).

### K3-5 Funktionen und Sätze ohne Gehalt, Namen versprechen mehr
* `pfandrechtEntsteht` (`Einbringung222.lean:104`), `ersatzZulaessig` (`:112`), `gilt213` (`Gebarung213.lean:106`): geben die Eingabe zurück. `beginnJahr208` (`Verjaehrung.lean:389`) wählt nur ein eingegebenes Jahr aus.
* `faelligZusammengefasst [] = 0` (`Gebarung213.lean:142`): erfundener Wert für die leere Liste.
* `haftungsbescheidZulaessig` (`Einbringung222.lean:126`) prüft nur § 224 Abs 3; `vorausmeldungZulaessig` (`Rueckzahlung239.lean:143`) fragt nicht nach beschränkter Steuerpflicht (§ 240a Abs 1, 3). Beide sagen „zulässig“.
* `bao_unbilligkeit_nie_nein` sagt, dass das Modell aus Beispielen („insbesondere“) nie „nein“ schließt. Das ist brauchbar. `bao_haftender_frist_wie_beschwerde` gilt definitorisch und prüft nichts.
* `haftendenFristEnde` verlangt Antrag und Mitteilung als Paar; „beantragt, noch keine Mitteilung“ (Frist gehemmt) ist nicht eingebbar (§ 248 Satz 2, § 245 Abs 2, 4).
* `zweiProzent` rundet ab, § 204 Abs 1 rundet ab 0,5 Cent auf (alt, wirkt in den neuen Funktionen mit).

### K3-6 Überlebender Mutant ohne Beispiel
`Gebarung213.lean:147` (`vor`, letzter Vergleich `≤`). Der Bericht nennt ihn als nicht gleichwertig. Ein Beispiel mit gleichem Verbuchungstag tötet ihn (Reihenfolge festlegen oder sagen, dass das Gesetz sie nicht regelt).

## K4: Text

1. `Fragen/SteuerschuldUndRatenzahlung.lean:24`: „Angenommen ist ein Basiszinssatz von 1,53 % und ein ganzes Jahr 2025“. So hoch waren die Sätze 2025 nicht durchgehend (OeNB: 2,53 %, ab März 2,03 %, ab Juni 1,53 %); für 10.000 Euro wären es 634,59 statt 602,25 Euro. Vorschlag: „erfundener gleichbleibender Satz“ sagen oder einen Zeitraum mit wirklich festem Satz wählen.
2. ebd. `:32` (Aussetzung): kein Wort, dass Aussetzungszinsen anfallen und bei Erfolglosigkeit zu zahlen ist. Das klingt nach Entwarnung. Vorschlag: „Dafür fallen Zinsen an, wenn sie 50 Euro erreichen.“ und den letzten Satz einfacher: „Wenn Sie das Geld beiseiteschaffen wollen, wird nichts ausgesetzt.“
3. ebd. `:56` (Abzugsteuer): „Zurückgezahlt wird nur, was nicht anders ausgeglichen wird, auch nicht über die Veranlagung.“ ist schwer verständlich. Vorschlag: „Was schon zurückgezahlt ist oder über die Steuererklärung ausgeglichen wird, bekommen Sie nicht noch einmal.“
4. `Rueckzahlung239.lean:18-21`: nennt `rueckzahlbar`, `vollstreckbarAbCent`, `rueckzahlenVonAmtsWegen`; die Funktionen heißen `mindestRueckzahlbar`, `zuVollstrecken`, `rueckzahlen`.
5. `Einbringung222.lean:23` sagt, §§ 227 bis 230 stehen in `AbgEO.Vollstreckbarkeit`, `:48` „nicht modelliert“. Eines angleichen.
6. `Nachsicht235.lean:188` (`unbilligSachlich`): Eingabe und Kommentar „Abweichen von Rechtsprechung oder von … Auslegungen“ verkürzen § 3 der Verordnung. Z 1 betrifft nur VfGH und VwGH, Z 2 den Widerspruch zu Auslegungen der zuständigen Behörde oder des BMF. Vorschlag: so benennen.
7. `site/build.py:1952`: Der Kommentar der Zeile beschreibt jetzt nur eine der zwei Gruppen. Es geht keine Gruppe verloren.

## Wortvergleich

„stimmt“ heißt: Zahlen, Fristen, Bedingungen und Rechtsfolge passen zum heutigen Text; Grenzen der Eingaben wie oben.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `zinsCent`, `tage` | § 204 Abs 4 | stimmt |
| `antragVollstaendig` | § 205a Abs 2 | stimmt |
| `beginn205a`, `anwendbar205a` | § 205a, § 323 | stimmt |
| `tage205a`, `beschwerdezinsen` | § 205a Abs 1 bis 4, § 205b | Abweichung zeitlich: K2-5 |
| `istGutschrift`, `ustBeginn`, `ustZeitraum` | § 205c Abs 1, 2 | stimmt |
| `ustAnwendbar` | § 323 Abs 75 | Abweichung: K1-1 |
| `ustZinsen`, `ustVersagbar` | § 205c Abs 2, 4, 5 | stimmt (Satz: K2-4) |
| `ustAntragsfristEnde`, `ustAntragZulaessig` | § 205c Abs 3 | stimmt; Zeitraum fehlt: K3-2 |
| `stundungsSatzBp`, `tagessumme` | § 212 Abs 2, § 323c Abs 13 | stimmt |
| `stundungszinsen` | § 212 Abs 2 | heute stimmt; vor 2024: K1-3 |
| `stundungszinsenLand` | § 212b Z 1, 2 | stimmt |
| `aussetzung` | § 212a Abs 1, 2 | Abweichung: K1-2 |
| `aussetzungNach48`, `antragInOrdnung`, `aufschub`, `ablaufZuVerfuegen`, `ablaufNach48ZuVerfuegen`, `neuerAntragNachBve` | § 212a Abs 2a, 3, 5, 5a | stimmt |
| `antragPruefen` | § 212a Abs 2b | stimmt; Zeitbezug: K2-6 |
| `einbeziehbar` | § 212a Abs 6 lit a bis e | stimmt |
| `entrichtungsfristEnde`, `nachfristNachAbweisungEnde`, `verwendungAufAusgesetzte` | § 212a Abs 7, 8 | stimmt |
| `zahlungsnachfrist` | § 212 Abs 3, 4 | stimmt |
| `aussetzungszinsen` | § 212a Abs 9, § 212b Z 3, 4 | stimmt (Satz: K2-4) |
| `abstandnahme`, `wirkungAbstandnahme` | § 206 | stimmt |
| `anfechtbar` | § 211a | stimmt |
| `loeschung`, `nachAbschreibung`, `nachEntlassung` | §§ 235, 237 | stimmt |
| `unbilligPersoenlich`, `unbilligSachlich`, `unbilligAusBeispielen` | VO §§ 1 bis 3 | Ergebnis stimmt; Benennung: K4-6 |
| `nachsicht`, `entlassung` | §§ 236, 237 | Gesamtschuld fehlt: K2-3 |
| `verbuchung`, `getrenntWegenWechsel`, `gilt213`, `zusammenfassungZulaessig` | §§ 213, 213a | stimmt |
| `bewilligterTermin`, `faelligZusammengefasst`, `vor`, `reihenfolge`, `mitMahnungZuerst`, `verrechenbar`, `verrechnen` | § 214 Abs 1 bis 3, 6 | stimmt (K3-5, K3-6) |
| `zweckBindet`, `weisungAufheben`, `massnahmeBleibt`, `nurEigene`, `herauszuloesen`, `gutschriftAusBescheid`, `aufrechnung` | § 214 Abs 4, 5, 7 bis 9 | stimmt |
| `guthaben`, `guthabenVerwenden`, `guthabenBerechtigter`, `restweg` | § 215 | stimmt |
| `abrechnungsantragEnde`, `abrechnungsbescheidZulaessig` | § 216 | stimmt |
| `saeumniszuschlag217a`, `kostenErsetzen` | §§ 217a, 218 | stimmt |
| `sicherheitsart`, `wertpapierTauglich`, `sicherheitswert`, `pfandrechtEntsteht`, `sicherheitsartNach`, `ersatzZulaessig`, `sicherheitErgaenzen` | §§ 222, 223 | stimmt (K3-5) |
| `haftungsfristEnde`, `haftungsbescheidZulaessig`, `sachhaftungsweg`, `vollstreckbarCent` | §§ 224 bis 226 | stimmt (Name: K3-5) |
| `mahngebuehrCent`, `mahngebuehr227a` | § 227a | stimmt |
| `mahngebuehrFaellig` | § 227a Z 1 | heute stimmt; vor 2024: K2-6 |
| `zaehlt`, `rueckstandCent` | § 229a | stimmt |
| `einbringungAussetzen` | § 231 Abs 1 | Abweichung: K3-1 |
| `wiederaufnahmePflicht`, `sicherstellung`, `auftragVollstaendig`, `vollzugAbgewendet`, `sicherungsexekution` | §§ 231 Abs 2, 232, 233 | stimmt |
| `mindestRueckzahlbar`, `empfaengerZulaessig`, `bereicherungssperre` | §§ 239, 239a | stimmt |
| `abfuhrpflichtigerDarf`, `rueckzahlungAbzug`, `antragsfristAbzugsteuer`, `rueckzahlungDba`, `antragNachBescheid48Ende`, `haftungsbetragRueckzahlbar` | § 240 | stimmt |
| `vorausmeldungZulaessig`, `antragFormGerecht` | § 240a | Personenkreis fehlt: K3-5 |
| `rueckzahlungZwangsweise`, `rueckzahlungWertzeichen`, `antragsfristZwangsweise`, `rueckforderung` | §§ 241, 241a | stimmt |
| `zuVollstrecken`, `rueckzahlen` | §§ 242, 242a | Grenzen stimmen; `true`: K2-7 |
| `gesondertAnfechtbar` | § 244 | K2-7 |
| `befugt` | § 246 | K2-1 |
| `haftungspflichtigerDarfAbgabenbescheid`, `haftendenFristEnde` | § 248 | stimmt (K3-5) |
| `fristwahrend`, `maengel`, `maengelfristVorschrift` | §§ 249, 250, 85/86 | stimmt, beide Fassungen |
| `vollAnfechtbar` | § 251 | Abweichung: K1-6 |
| `ruegeAusgeschlossen`, `giltAuchGegenNeuen` | §§ 252, 253 | stimmt |
| `sperreAbs4`, `ohneZuschlagCovid`, `ersterMitSperren` | § 217 Abs 4, § 323c Abs 15, 16 | stimmt; „insoweit“ und Abs 10 Satz 2 nicht |
| `stichtag2MitUnterbrechung` | § 217 Abs 3 Satz 4, 5 | Abweichung: K1-5 |
| `letzterTagAbs6`, `faelligNachAbs9` | § 217 Abs 6, 9 | stimmt |
| `ersterNachHerabsetzung`, `selbstberechnetFestzusetzen` | § 217 Abs 8, 10 | Abweichung: K1-4 |
| `beginnJahr208`, `grenzeVorlaeufig`, `grenzeAbs5`, `festsetzungNachAufhebung` | §§ 208, 209, 209a | stimmt (K3-5) |

## Antworten auf die Fragen

**0.** In `stand/` geht nichts verloren (die eine entfernte Zeile bekommt nur ein Komma). Die Dokumentnummern aller Dateiköpfe stehen im Stand. `@key` sitzt überwiegend richtig; Ausnahmen: K2-2; Abs 5 Schlussteil Satz 2 des § 212a wird in `neuerAntragNachBve` gerechnet, der Tag steht an `ablaufZuVerfuegen`.

**1.** Siehe Wortvergleich.

**2.** Sätze, Schwellen, 91. Tag, 1. Oktober, Tageszinssatz und COVID-Zeiträume stimmen für heute. Länder und Gemeinden sind getrennt. Fehler: K1-1, K1-3, K2-4, K2-5, K3-2. Keine Basiszinssätze im Repo.
Handrechnungen: Stundung 10.000 Euro, 2025 mit 70 Tagen zu 7,03 %, 91 zu 6,53 %, 204 zu 6,03 % = 634,59 Euro; 2.500 Euro = 158,65 Euro (K2-4).

**3.** § 212a ist als Pflicht („ist … auszusetzen“) richtig, Widerruf und ein Monat stimmen; zwei Wochen kommen im heutigen Text hier nicht vor. Zinsen ab Einlangen richtig. Fehler: K1-2.

**4.** Reihenfolge, Weisung (drei Monate), Guthaben und Abrechnungsbescheid stimmen. § 217 Abs 2, 5, 7 liegen im älteren `erster`; neu: K1-4, K1-5. `Saeumnis.erster` prüft von Abs 4 nur lit a und kennt § 323c Abs 15 und § 217a nicht. Die neuen Fragen nutzen `ersterMitSperren`; `Faelle/Steuerbescheid` nutzt weiter `erster`. Der Autorenbericht nennt das; es sollte auch am Kommentar von `erster` stehen.

**5.** Ermessen wird nirgends als Anspruch ausgegeben, „unbillig“ ist Wertung. Siehe K2-3, K4-6.

**6.** Siehe K3-1, K3-3, K3-4.

**7.** Fristen und Grenzen (20 und 5 Euro, fünf und drei Jahre bis 31. Dezember) stimmen. Siehe K2-7, K3-5.

**7b.** Beginn und freie Tage am Ende: in den geprüften Grenzfällen keine Abweichung. Fehler bei Stichtagen: K1-3, K2-5, K2-6. § 323c Abs 1 (Frühjahr 2020) ist als abgelaufen nicht modelliert.

**8.** Kein Widerspruch zu `BAO/Beschwerde` bei der Frist gefunden (`monatsfristEnde` wird verwendet). `maengelfristVorschrift` passt für beide Fassungen. Siehe K1-6, K2-1.

**8b, 10 (Rechtsprechung).** Die 35 zitierten Rechtssätze habe ich im Volltext gelesen: Gericht, Zahl und Aussage passen. Aber: 2011/16/0190 trägt den Satz zur Entlassung nicht (K2-3). Eigene Suche in VwGH (§§ 209a, 217, 229, 238, 251), VfGH (Säumniszuschlag, Aussetzungszinsen), OGH (Einhebungsverjährung): außer K3-3 nichts, was dem Modell widerspricht; die VfGH-Suche war nur oberflächlich.

**9. Doppelungen und Widersprüche.**
* Paket 8 (Arbeitsstand, nicht committet) hat `keinSaeumniszuschlag` und `stundungszins` neben `ohneZuschlagCovid` und `stundungsSatzBp`. Die Zeiträume stimmen überein. Beim Zusammenführen eine Fassung behalten.
* `paragraf205cAnwendbar` (Paket 8) und `ustAnwendbar` behandeln neue Gutschriften verschieden (K1-1).
* Paket 8 `Uebergang323` enthält § 323 Abs 76 Satz 6 und 7; Paket 6 sollte sie verwenden (K1-3, K2-6).
* Paket 7 ändert `BAO/Beschwerde`; die Signatur von `monatsfristEnde` bleibt. Nicht gebaut.
* `site/fristen.md`, `site/betraege.md`, `FinStrG`: beim Durchsuchen kein Widerspruch.
* Unmögliche Eingaben: K1-5, K3-5.

**9b (Fragen, Befunde).** Alle acht Fragen haben **Frage** und **Antwort**, höchstens fünf Sätze, Sie-Anrede, klaren Anfang; die Sätze decken die Antwortrichtung. Mängel: K4-1 bis K4-3. Befunde: nur der Pfandschuld-Punkt ist zu weit (K2-8). Theoremnamen sind laut Prüfskript eindeutig.

**9c (Umkehrschlüsse).** K1-6, K2-1, K2-7; `ja`/`zulässig` mit zu kurzer Prüfung: K3-5.

**A (Übergang).** K1-1, K1-3, K2-5, K2-6.

**D.** Keine lokalen Pfade oder Privatpersonen gefunden. `CORRECTIONS.md` unverändert; kein veröffentlichtes Ergebnis geändert.

**E.** `stellen.py --streng` (BAO): 0 Fehler, 15 Warnungen (alte, fremde Module). `hinweise.py --nur-fehler`: 0. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße, 11 Warnungen außerhalb des Pakets. `zitate_gate.py`: kein Treffer aus Paketdateien. `zitate.py --offline` (geänderte Dateien): 3 „nicht gefunden“ in Zeilen, die das Paket nicht geändert hat; 31 Dokumente ohne Zwischenspeicher. `doppelte-saetze.py`: ohne Befund.

## Nicht geprüft

* Kein Bau, keine Mutation, kein Gate; die Zahlen im Autorenbericht sind nicht nachgerechnet.
* EuGH zu Zinsen auf Umsatzsteuer-Guthaben (§ 205c) nicht gelesen; BFG liegt nicht im RIS.
* Keine verwertbare eigene Rechtsprechungssuche zu §§ 205, 205b, 207, 208, 211, 212, 213, 217a, 222 bis 228, 230, 243 bis 245, 249. OLG nicht durchsucht.
* Übergangsregeln zu § 205a Abs 3 Satz 2 und § 212a Abs 9 nicht gelesen. Vorfassungen nur punktuell verglichen.
* Die Beispiele in den Modulen nicht einzeln nachgerechnet.

## Erledigung

Bearbeitet am 26. Dezember 2026. Alle 27 Befunde hielten der Prüfung am Text stand.

| Befund | Erledigt durch |
|---|---|
| K1-1 | `ustAnwendbar` fragt, ob das Verfahren vor dem Inkrafttreten abgeschlossen war; Beispiel für eine Voranmeldung von 2025. |
| K1-2 | Die ausgeschlossenen Teile gehen zuerst von der Herabsetzung ab, dann wird mit der Nachforderung gedeckelt. Der Teil nach lit a ist danach aufgeteilt, ob er auch in der Nachforderung steckt (`Wenig`); der Teil nach lit b steckt nur in der Herabsetzung. |
| K1-3 | Tag des Ansuchens als Eingabe; bis Ende 2023 nur über 750 Euro, Grenzbeispiele. |
| K1-4 | Eingabe `bundesabgabe` bei `ersterNachHerabsetzung` und `selbstberechnetFestzusetzen`, Beispiele an 50 und 5 Euro. |
| K1-5 | `stichtag2MitUnterbrechung` liegt nie vor dem Stichtag ohne Hindernis; Ende vor Beginn ergibt `none`. |
| K1-6 | `vollNach251`: außerhalb der drei Fälle `offen`. |
| K2-1 | `befugtNach246`: `ja` oder `offen`. |
| K2-2 | Der falsche Grund ist gestrichen; § 238 Abs 6 steht an `einhebungsEnde238`. |
| K2-3 | `nachsicht` verlangt die Unbilligkeit bei allen Mitschuldnern (VwGH 2011/16/0190); neuer Satz. |
| K2-4 | Basiszinssatz als Liste von Abschnitten für alle vier Zinsarten; Rundung und Freigrenze auf die Summe (gemeinsame Hilfsfunktion). Beide Handrechnungen als Beispiele. |
| K2-5 | § 323 enthält keine Übergangsregel. Beschwerdezinsen mit anderen Zinstagen und Bekanntgabe vor dem 20. Juli 2022 sind `offen`. |
| K2-6 | Mahngebühr bei Zustellung vor 2024 mit der Zustellung fällig; `antragPruefen` vor 2023 `none`. |
| K2-7 | `zuVollstrecken`, `rueckzahlen`, `gesondertAnfechtbar`: `nein` oder `offen`. |
| K2-8 | Befund auf „Ohne Widmung und ohne Mahnung“ eingeschränkt. |
| K3-1 | `einbringungAussetzen` verlangt Fälligkeit. |
| K3-2 | `ustZusatzTage`, `ustZusatzZinsen`. |
| K3-3 | Neues Modul `BAO/Einhebungsverjaehrung238`; `einhebungEnde` sagt, was ihm fehlt. |
| K3-4 | § 209 Abs 2, § 209a Abs 3, 5, 6 und § 238 Abs 3 bis 6 im neuen Modul; §§ 227 bis 230 in `AbgEO/Vollstreckbarkeit` ergänzt und getaggt; § 245 Abs 5 benannt. |
| K3-5 | `pfandrechtEntsteht` gestrichen; `ersatzZulaessig`, `verbuchungNach213` und `beginnJahr208` rechnen; leere Liste `none`; `haftungsbescheidVerjaehrungHindert`; Vorausmeldung mit Personenkreis; `bao_haftender_offene_mitteilung_hemmt`; offener Mitteilungsantrag eingebbar; `zweiProzent` rundet nach § 204 Abs 1. |
| K3-6 | Beispiel zum Gleichstand; das Gesetz regelt ihn nicht. |
| K4-1 bis K4-3 | Fragen neu formuliert, ohne Paragrafennummern. |
| K4-4, K4-5 | Modulköpfe berichtigt. |
| K4-6 | `unbilligSachlich` trennt Z 1 und Z 2. |
| K4-7 | Zwei Zeilen in `site/build.py`. |

Außerdem: Kommentar an `Saeumnis.erster`, was er nicht prüft; `Faelle/Steuerbescheid` nutzt `ersterMitSperren`; eine Zeile in `CORRECTIONS.md`
(Aufrunden des Säumniszuschlags, das einzige geänderte veröffentlichte Ergebnis).

### Rechtsprechung

Gelesen und zitiert: EuGH C-844/19; VwGH Ro 2015/15/0044, 2011/16/0190, Ra 2026/13/0092, Ra 2025/13/0016, Ra 2022/13/0076,
Ra 2019/16/0195, Ra 2019/13/0010.

### Offen

* `einProzent` (§ 217 Abs 3) rundet weiter ab; § 204 Abs 1 verlangt das Runden ab einem halben Cent. Nicht Teil der Befunde.
* § 238 Abs 1 Satz 2 (§ 209a sinngemäß) ist für die Einhebung nicht modelliert.
* Die Abschnitte der Basiszinssätze sind Eingaben; im Repo liegen keine Sätze als Daten.
* `sperreAbs4` rechnet weiter weder das „insoweit“ noch § 217 Abs 10 Satz 2 im Zusammenspiel.
* Doppelungen mit Paket 8 beim Zusammenführen auflösen: `keinSaeumniszuschlag` und `stundungszins` neben `ohneZuschlagCovid` und
  `stundungsSatzBp`, `paragraf205cAnwendbar` neben `ustAnwendbar`, `Uebergang323` neben den Stichtagen zu § 323 Abs 76 Satz 6 und 7.

### Prüfungen

Geänderte Module und ihre Aufrufer mit `--wfail` gebaut. `module_erzeugen.py --pruefen`, `check_sources.sh --ohne-tests`, `zitate_gate.py`,
`hinweise.py --nur-fehler`, `stellen.py --streng` (0 Fehler), `stellen.py --bericht --paragraphen BAO 205-253` (0 ohne Nennung),
`kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` ohne Fehler. Kein Gate, kein Vollbau.


### Mutation

`tools/mutiere.py` mit `-j 1`, auf die geänderten Definitionen.

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Verzinsung205a | 140 | 120 | 107 | 13 |
| Aussetzung212a | 53 | 48 | 45 | 3 |
| Saeumnis | 71 | 60 | 56 | 4 |
| Beschwerde246 | 33 | 24 | 24 | 0 |
| Nachsicht235 | 14 | 14 | 12 | 2 |
| Gebarung213 | 6 | 4 | 4 | 0 |
| Einbringung222 | 22 | 20 | 18 | 2 |
| Rueckzahlung239 | 23 | 23 | 23 | 0 |
| Einhebungsverjaehrung238 | 96 | 87 | 71 | 16 |
| Vollstreckbarkeit | 22 | 22 | 22 | 0 |

`Verjaehrung.beginnJahr208` ergab keine Mutanten. Danach wurden Grenzfall-Beispiele ergänzt und die betroffenen Definitionen
nochmals geprüft:

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Verzinsung205a (`ueberAbschnitte`, `ustZusatzZinsen`) | 31 | 25 | 21 | 4 |
| Einbringung222 | 3 | 3 | 3 | 0 |
| Einhebungsverjaehrung238 | 77 | 70 | 67 | 3 |

Die verbleibenden Überlebenden sind gleichwertig: Die Änderung geht in der Rundung unter (Rundungskonstanten, Tagessatz), trifft einen
ungenutzten Startwert, verschiebt beide Daten um dieselbe Zahl von Tagen, vertauscht die Argumente von `Wertung.und`/`oder`, ändert eine
Schwelle, die der stets gerade Betrag nicht treffen kann, ändert den Rekursionsvorrat oder ersetzt Monat 1 durch Monat 0 (zählt gleich).
