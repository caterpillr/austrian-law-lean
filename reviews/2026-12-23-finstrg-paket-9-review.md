# Review PR #1318: FinStrG Paket 9 (§§ 143 bis 170), 24. 12. 2026

Unabhängiger zweiter Leser. Umfang: `git diff main...pr-1318`. Nur gelesen; nichts gebaut, geändert oder veröffentlicht.
Pfade relativ zu `AustrianLawLean/`.

**Zahl: K1 2, K2 11, K3 2, K4 11.** Die Verhandlungstabelle (§ 160) und der Befund zum Widerruf nach § 146 halten. Die K1 liegen bei `darfAktAnfechten` und bei den Altfällen der Geringfügigkeit.

## K1: falsches Rechtsergebnis

### K1-1 `FinStrG/Beschwerde.lean:151`: `darfAktAnfechten` verneint gesetzlich eingeräumte Beschwerderechte
`.verletzter` mit Bescheid gibt `.nein`.
- § 93 Abs 7: „Jeder, der durch die Durchsuchung in seinem Hausrecht betroffen ist, ist berechtigt, sowohl gegen die Anordnung als auch gegen die Durchführung der Durchsuchung Beschwerde an das Bundesfinanzgericht zu erheben.“ Die Anordnung richtet sich nach § 93 Abs 1 an die Finanzstrafbehörde, der Betroffene ist also nicht Adressat.
- § 99 Abs 3a: „Der Beschuldigte und jeder durch die Ermittlungsmaßnahme Betroffene ist berechtigt, gegen die Anordnung Beschwerde …“
- § 99 Abs 6: „… steht dem Beschuldigten und den aus der Geschäftsverbindung verfügungsberechtigten Personen das Rechtsmittel der Beschwerde zu.“

Das widerspricht `Durchsuchung` und `Auskunft.darfBeschwerde`. Bei der Beschlagnahme ist der Fall als ausgenommen dokumentiert (`Beschlagnahme.darfBeschlagnahmeAnfechten`), die Funktion antwortet trotzdem `.nein`. Eine „Nicht modelliert“-Zeile trägt kein `nein`. `.beschuldigterNichtAdressat` ist `.offen`, obwohl die zitierten Sätze hier `ja` sagen.
**Vorschlag:** eigene Eingabe „das Gesetz räumt das Recht für diesen Akt eigens ein“ (dann `.ja`), oder ohne sie `.offen`; Verweis auf die Sonderfunktionen und je ein Beispiel.

### K1-2 `FinStrG/Strafverfuegung.lean:252`: `geringfuegig` vor 20. 7. 2022 verneint Finanzordnungswidrigkeiten
§ 146 Abs 2 lit a der alten Fassung nennt „Finanzordnungswidrigkeiten“ ohne Einschränkung. `.anderes` umfasst auch die §§ 49, 49a, 49b, 50, 51a und gibt `.nein`; der Test sichert `alt .anderes 0 = .nein` ab. Wirkung nur in Altfällen (die alten Strafsätze des Abs 1 sind eng).
**Vorschlag:** eigener Konstruktor für sonstige Finanzordnungswidrigkeiten (vor 2022 `.ja`), Beispiel an beiden Grenztagen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Höchst- und Verjährungsfristen: offene Lesart fest verdrahtet
`Strafverfuegung.lean:395` (§ 149 Abs 5), `Beschwerdeverfahren.lean:364` (§ 170 Abs 4), `Wiederaufnahme.lean:304` (§ 168 Abs 4), `Wiederaufnahme.lean:154` (§ 31 Abs 2 über § 165 Abs 6, unverschoben), `Beschwerde.lean:217` (§ 152 Abs 3 Satz 3, still verschoben, nirgends genannt).
- § 149 Abs 5: „Nach Ablauf von drei Jahren, von der Rechtskraft … an gerechnet, ist ein Antrag … nicht mehr zulässig.“
- § 168 Abs 4: „Nach Ablauf eines Jahres … ist ein Antrag auf Wiedereinsetzung nicht mehr zulässig.“
- § 170 Abs 4: „… nur innerhalb eines Jahres nach Eintritt der Rechtskraft der Entscheidung zulässig.“
- § 152 Abs 3: „innerhalb einer Frist bis zu drei Monaten“

AGENTS.md verlangt ohne Anordnung im Text oder Rechtssatz beide Enden rechnen und dazwischen `offen`. `saeumnisbeschwerde` macht das richtig.
**Vorschlag:** ebenso, mit je einem Beispiel an einem freien Tag. Wo § 108 Abs 3 BAO als anwendbar gelten soll, die Lesart im Doc-Kommentar nennen und mit einem Satz den Unterschied zeigen.

### K2-2 `Beschwerde.lean:35`: Befund widerspricht dem Code
Der Befund sagt, ein Verzicht vor der Verkündung sei keiner („hat nach § 154 nicht verzichtet“). `beschwerdeVerzichtet` (Z. 300) gibt `.offen`, und der Kopf nennt zwei Lesarten.
**Vorschlag:** Befund als offen formulieren oder die Funktion auf `.nein` stellen und begründen (§ 154: „wenn nach Verkündung oder Zustellung … ausdrücklich auf ein Rechtsmittel verzichtet wurde“).

### K2-3 `Beschwerde.lean:145–151`: Personengruppen überschneiden sich
`Betroffener.verletzter` ist als „ohne Adressat oder Beschuldigter zu sein“ beschrieben, der Doc-Text der Funktion sagt „auch als Beschuldigter“. `.beschuldigterNichtAdressat` mit Befehlsgewalt gibt `.nein`, obwohl ein verletzter Beschuldigter nach § 152 Abs 1 Satz 3 berechtigt ist. `.adressat` mit Befehlsgewalt ist eine unmögliche Eingabe und gibt `.nein`.
**Vorschlag:** Akt und Eigenschaften der Person getrennt als Eingaben (Adressat, behauptet Verletzung, Amtsbeauftragter).

### K2-4 `Wiederaufnahme.lean:304`: `wiedereinsetzung` gegen die zitierte Entscheidung
VwGH 2013/16/0215 (Rechtssatz X01) beschränkt die Wiedereinsetzung auf verfahrensrechtliche Fristen. Die Funktion kennt die Unterscheidung nicht und gibt für eine materielle Frist `zuBewilligen`. Sie nimmt außerdem unmögliche Eingaben an (Hindernis endet vor Fristende; Antrag vor Fristende).
**Vorschlag:** Eingabe „verfahrensrechtliche Frist“ mit Rechtssatz; unmögliche Daten als eigenes Ergebnis.

### K2-5 `Beschwerdeverfahren.lean:233`: `strafeErlaubt` erlaubt Verschlechterungen
§ 161 Abs 3 Satz 1: „Eine Änderung des angefochtenen Erkenntnisses zum Nachteil des Beschuldigten oder der Nebenbeteiligten ist nur bei Anfechtung durch den Amtsbeauftragten zulässig.“
`Strafe` kennt nur Geld- und Ersatzfreiheitsstrafe. Kommt eine Freiheitsstrafe, ein Verfall oder ein Wertersatz dazu, lautet die Antwort trotzdem `true`, während der Doc-Text sagt „darf kein Teil der Strafe steigen“. Für die Ausnahme „außer sie beträgt schon nur einen Tag“ steht keine Quelle da. VwGH 83/15/0161 (X02: kein Verschlechterungsverbot nach unzuständiger Behörde oder falsch besetztem Senat) fehlt.
**Vorschlag:** Typ um die übrigen Strafteile erweitern oder Ergebnis `offen`, wenn andere Teile im Spiel sind; Ausnahme belegen oder `offen`; Rechtsprechung nach Prüfung aufnehmen.

### K2-6 `Beschwerdeverfahren.lean` um Z. 105: § 160 Abs 3 ohne Zeitgrenze
„… wenn die Parteien ausdrücklich darauf **bis zum Beginn der (fortgesetzten) Verhandlung** verzichten.“ `alleVerzichten` trägt die Bedingung nicht, auch nicht im Doc-Text.
**Vorschlag:** in Name und Doc-Text aufnehmen („ausdrücklich und rechtzeitig“).

### K2-7 `Beschwerdeverfahren.lean:266`: `bfgBraucht`, Revisionsausspruch beim Beschluss
`.zulaessigkeitDerRevision` ist beim Beschluss `.offen`. § 162 Abs 3 Satz 1: „Der Spruch hat … die Aufhebung des angefochtenen Erkenntnisses (Bescheides) unter Zurückverweisung der Sache … sowie den Ausspruch über die Zulässigkeit einer Revision … zu enthalten.“ Die Zurückverweisung ist ein Beschluss (§ 161 Abs 4).
**Vorschlag:** `.ja`, mindestens für die Zurückverweisung; der Doc-Satz „Abs 3 nichts Eigenes über die Revision“ entfällt.

### K2-8 `Beschwerdeverfahren.lean:61`: „Das übrige Modul gilt seit 1. Jänner 2014“
BGBl I 13/2014 (1. 3. 2014) hat auch § 157, § 161 Abs 4, § 162 Abs 3 (letzter Satz entfiel), § 170 Abs 2 („oder deren Vorsitzenden“) und Abs 3 („Oberbehörde, die“ entfiel; vorher durfte sie auch dort) geändert. `aufhebung` hat keinen Tag und gibt für Januar und Februar 2014 das heutige Ergebnis.
**Vorschlag:** Tagesparameter (`none`/`offen` davor) oder den Satz berichtigen.

### K2-9 `Wiederaufnahme.lean:154`: `letzterTag` rechnet mit den heutigen Verjährungsfristen
`Verjaehrung.fristJahre` ist der heutige Stand (z. B. 10 Jahre beim Abgabenbetrug erst seit 2023; § 49b bis 2018 ein Jahr). `Verjaehrung.fruehereFrist` bleibt ungenutzt, obwohl das Modul sich seit 2014 für anwendbar erklärt.
**Vorschlag:** frühere Fristen berücksichtigen oder davor `offen`; Übergangsrecht nennen.

### K2-10 `Strafverfuegung.lean:188`: `folge` sagt vor Fristablauf „bleibt gegen den Beschuldigten bestehen“
Hat bisher nur ein Nebenbeteiligter Einspruch erhoben und ist `heute ≤ ende`, ergibt sich `.abgesondertesVerfahren`, obwohl der Beschuldigte noch Einspruch erheben kann. § 145 Abs 2 Satz 4: „Erheben nur Nebenbeteiligte rechtzeitig Einspruch …“ steht erst mit Fristablauf fest (außer der Beschuldigte hat verzichtet).
**Vorschlag:** bis zum Fristende `.nochAnfechtbar` oder eigener Ausgang.

### K2-11 Verallgemeinerungen und Umkehrschlüsse in `Beschwerde.lean`
- Z. 127 `anfechtbar`: `fuerUnzulaessig` unterscheidet nicht „abgesondert unzulässig“ (§ 79 Abs 4, mit der Endentscheidung anfechtbar) von ganz unzulässig (§ 124 Abs 1, § 127 Abs 7). Bei einer Verfahrensanordnung ergibt `fuerUnzulaessig` nach Abschluss `.sofort`; das verallgemeinert einen Rechtssatz zur Akteneinsicht (Ro 2023/16/0010 J02).
- Z. 191 `aufschub .haftNachErkenntnis`: `.keiner` („und kein Anspruch darauf“) folgt nicht aus der Ausnahme in § 151 Abs 2 („hat aufschiebende Wirkung, ausgenommen … Haft“); das Gesetz verneint nur die Wirkung kraft Gesetzes.

**Vorschlag:** Sonderregel in zwei Fälle teilen; Akteneinsicht eigens führen; Doc-Text bei der Haft auf „nicht kraft § 151 Abs 2“ beschränken.

## K3: fehlende Prüfung

### K3-1 `Beschwerdeverfahren.lean:65–70`: § 161 Abs 3 Satz 2 und Abs 2 nicht modelliert
„Überzeugt sich das Bundesfinanzgericht aus Anlass der Beschwerde, dass zum Nachteil eines anderen Beschuldigten oder Nebenbeteiligten, welcher keine Beschwerde eingebracht hat, das Gesetz unrichtig angewendet wurde, so hat es so vorzugehen, als wäre auch von diesen Personen eine Beschwerde eingebracht worden.“
Eine klare Wenn-dann-Pflicht; einen Grund für das Weglassen nennt der Kopf nicht (der Bericht des Autors behauptet es). Abs 2 (Wertersatz bei anerkanntem Eigentum, Stellung als Beschuldigter) ebenso.
**Vorschlag:** beide aufnehmen.

### K3-2 Grenztage und Tage vor 2000
Beispiele mit Fristende an einem freien Tag fehlen für § 150 Abs 2, § 149 Abs 5, § 152 Abs 3 Satz 3, § 165 Abs 4, § 167 Abs 2, § 168 Abs 4, § 170 Abs 4 (vorhanden: Widerruf, Amtsrevision, Säumnis). `toTag` bildet Jahre vor 2000 auf 2000 ab; `widerrufBis`, `abgesondert` und die anderen Fristfunktionen ohne Zeitschranke geben dort falsche Werte.
**Vorschlag:** Beispiele ergänzen; vor 2000 `offen`.

## K4: Text

1. `Fragen/FinanzstrafrechtRechtsmittel.lean:33–34`: „Bis Juli 2024 konnten Sie den Verzicht … widerrufen“: nur von Juli 2022 bis Juli 2024 (davor war schon der Einspruch ausgeschlossen). „widerrufen Sie gleich schriftlich“: „binnen drei Tagen“ und „oder zur Niederschrift“ ergänzen.
2. Ebenda `:26` und `:53`: „Wirtschaftstreuhänder“: § 77 Abs 1 nennt heute Personen nach § 48 Abs 1 Z 5 StPO „sowie Steuerberater“.
3. Ebenda `:15`: „zählt er nur, wenn er noch in der Frist zur Behörde kommt“ übergeht den Postlauf (§ 108 Abs 4 BAO): Bei rechtzeitiger Weiterleitung per Post ist nach der allgemeinen Rechtsprechung nicht der Einlangenstag maßgeblich (hier nicht an einer Entscheidung belegt). Der Postlauf kommt im ganzen Paket nicht vor; die Form (schriftlich) fehlt.
4. Ebenda `:41–43`: Die Antwort zur Beschwerde nennt weder Stelle noch Form (§ 150 Abs 3: „bei der Behörde …, die das angefochtene Erkenntnis … erlassen hat“; auch beim Bundesfinanzgericht rechtzeitig).
5. Ebenda `:80`: Die Säumnisbeschwerde-Antwort bzw. ihr Sachverhalt lässt § 124 Abs 1 Satz 4 weg (dieser Antrag ist erst sechs Monate nach Einleitung bzw. letzter Entscheidung zulässig).
6. `FinStrG/Beschwerdeverfahren.lean:41` (auch Bericht und PR-Text): „Wer … eine Verhandlung will, muss sie schon in der Beschwerde beantragen“ ist zu weit: Außerhalb von § 160 Abs 2 lit a bis d ist ohnehin zu verhandeln. Art 6 EMRK und Art 47 GRC fehlen; ErläutRV 24 BlgNR XXV. GP, Zu Z 4 und 5, begründen die Fassung des § 160 gerade damit.
7. `FinStrG/Beschwerdeverfahren.lean:37`: „ErläutRV 190 BlgNR XXVI. GP, Zu Z 20“: Die Stelle zu § 159 ist „Zu Z 21“.
8. `FinStrG/Strafverfuegung.lean` um Z. 347 (`Zustellweg.nachZustellgesetz`): § 56 Abs 3 Satz 2 fehlt („Zustellungen in Verfahren nach den §§ 147 und 148 können auch durch öffentliche Bekanntmachung nach § 25 des Zustellgesetzes erfolgen“).
9. Auslegung zum Antrag des Amtsbeauftragten (lit a/e): ErläutRV 874, Zu Z 48 („Dabei soll klargestellt werden, dass dem Amtsbeauftragten ein eigenes Recht zur Beantragung einer solchen Wiederaufnahme zusteht“, im Zusammenhang mit lit e) stützt eine Lesart und fehlt.
10. Rechtsprechung: „Wer die Geldstrafe herabsetzt und die Ersatzfreiheitsstrafe unverändert lässt, verstößt dagegen“ steht nur in VwGH 2003/14/0086 (X03), nicht auch in 2009/16/0099. Die Wiedergabe von Ra 2021/16/0057 (L03) lässt die Bedingung „wenn hiedurch mangelnde Rechtskenntnis oder Rechtsirrtum … veranlasst wurde“ weg.
11. Kleinigkeiten: `Verzicht.widerruf` „in derselben Form“ (Gesetz: schriftlich oder zur Niederschrift); `beschwerdeVerzichtet` nennt § 154 Satz 2 nicht (Bekanntgabe an die erlassende Behörde); `betreiben (.amtsbeauftragter false)` ist `.offen`, `pruefe` sagt `nichtGeregelt`; `bfgUmlaufbeschluss` mit leerer Antwortliste ist `.ja`; `saeumnisende true .nein` ist `.offen`, ohne die beiden Lesarten am Doc-Text zu nennen.

## Wortvergleich (eigene Tabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `grundlageGenuegt`, `strafverfuegungErlaubt` | § 143 Abs 1, 3 | stimmt („eingeleitet“ bei Angaben: VwGH 2009/16/0083) |
| `widerrufBis`, `verzichtBindet`, `einspruchVerzichtet` | § 145 Abs 3 | stimmt; Doc-Text K4-11 |
| `einspruchWirksam` | § 145 Abs 1, 4 | stimmt (Postlauf K4-3) |
| `folge` | § 145 Abs 2, 5 | Abweichung K2-10 |
| `geringfuegig` | § 146 Abs 2 | heute stimmt; alt Abweichung K1-2 |
| `vereinfachteErlaubt`, `zollVerzichtWiderrufbar` | § 146 Abs 1 | stimmt |
| `verhandlungErlaubt`, `zustellweg` | §§ 147, 148 | stimmt; K4-8 |
| `abgesondert` | § 149 Abs 1, 5 | Voraussetzungen stimmen; Fristende K2-1 |
| `massnahmenfristEnde` | § 150 Abs 2 | stimmt |
| `darfErkenntnisAnfechten` | § 151 Abs 1 | stimmt |
| `anfechtbar` | § 152 Abs 1 | Abweichung K2-11 |
| `darfAktAnfechten` | § 152 Abs 1 | Abweichung K1-1, K2-3 |
| `auszusetzen`, `aufschub` | § 151 Abs 2, § 152 Abs 2 | stimmt außer Haft (K2-11) |
| `saeumnisbeschwerde` | § 152 Abs 3 Satz 1, 2 | stimmt |
| `nachholfristErlaubt` | § 152 Abs 3 Satz 3 | Fristende K2-1 |
| `verlaengerungErlaubt`, `saeumnisende` | § 152 Abs 3 Satz 4, 5; § 161 Abs 5 | stimmt; K4-11 |
| `inhalt`, `fehlend` | § 153 Abs 1, 3, 4 | stimmt |
| `beschwerdeVerzichtet` | § 154 | stimmt bis auf K4-11; Befund K2-2 |
| `zuruecknehmbar`, `erledigung` | §§ 155, 156 | stimmt |
| `bfgVerhandlung` | § 160 Abs 1 bis 3 | stimmt; Abs 3 K2-6 |
| `bfgUmlaufbeschluss` | § 160 Abs 5 | stimmt; leere Liste K4-11 |
| `amtspartei` | § 159 | stimmt |
| `entscheidung` | § 161 Abs 1, 4 | stimmt |
| `strafeErlaubt` | § 161 Abs 3 | Abweichung K2-5 |
| `bfgBraucht` | § 162 | Abweichung K2-7 |
| `empfaenger` | § 163 Abs 1 | stimmt |
| `amtsrevisionBis` | § 169, § 26 VwGG | stimmt (gerechnet über die BAO-Fristen, gleiches Ergebnis) |
| `berichtigung` | § 170 Abs 1 | stimmt |
| `aufhebung` | § 170 Abs 2 bis 4 | Zeit K2-8, Fristende K2-1 |
| `Grund.litBbisD`, `betreiben`, `pruefe` | § 165 Abs 1 bis 4 | stimmt; K4-11 |
| `letzterTag` | § 165 Abs 6 | Abweichung K2-1, K2-9 |
| `standDanach`, `rechtszug`, `strengerErlaubt` | § 166 | stimmt |
| `Verschulden.hindert`, `wiedereinsetzung` | §§ 167, 168 Abs 4 | Wortlaut stimmt; K2-4, K2-1 |
| `entscheider`, `beschwerdegang` | § 167 Abs 2, § 168 | stimmt |

Die Tabelle des Autors nennt Stellen und tragende Worte zutreffend, deckt aber die obigen Abweichungen nicht auf. Seine Aussage, jedes `nein` sei auf Umkehrschlüsse durchgesehen, trifft für K1-1 und K2-11 nicht zu; die „Gründe in den Modulköpfen“ fehlen für K3-1.

## Die Fragen

1. **§§ 143 bis 146:** Voraussetzungen und alle Ausschlüsse richtig; Einspruch richtig bis auf K2-10 und den Postlauf. Strengere Strafe danach: VwGH 2002/14/0073 trägt. § 146: 3 000 Euro und frühere Grenzen richtig bis auf K1-2. Widerruf seit 20. 7. 2024: BGBl I 107/2024 Z 7 streicht den Satz, ErläutRV 2598 BlgNR XXVII. GP, Zu Z 7: „Diese Widerrufsmöglichkeit soll daher entfallen“. Absicht, kein Versehen, keine Fehlerseite. Ob § 145 Abs 3 noch hilft, ist zu Recht offen.
2. **§§ 147 bis 149:** Logik stimmt; drei Jahre ab Rechtskraft, Fristende K2-1.
3. **§§ 150 bis 156:** Monatsfrist, Maßnahmenbeschwerde, Säumnisbeginn, Nachholfrist, einmalige Verlängerung, Inhalt, Mängel, Zurücknahme richtig. Mängel: K1-1, K2-2, K2-3, K2-11. Akteneinsicht ist vertretbar eingeordnet (K2-11 zur Verallgemeinerung); Durchsuchung, Konteneinschau und Beschlagnahme nicht (K1-1); Haft K2-11.
4. **§ 160:** Schlussteil gilt für lit a bis d: Auszeichnung im geltenden Dokument und in BGBl I 13/2014 ist die eines Schlussteils. Satzbau von Abs 1 und 3 stimmt (außer K2-6). Tabelle: Abs 1 (zurückzuweisen, aufzuheben, einzustellen seit 29. 12. 2015, Zurückverweisung) → nicht nötig; sonst (a, b, c bis 500 Euro, d) ohne Antrag, oder Verzicht aller → Absehen möglich; sonst Pflicht. Art 6 EMRK fehlt (K4-6).
5. **§§ 157 bis 163:** Prüfungsumfang, Sachentscheidung, Zurückverweisung, Zustellung richtig; Verschlechterungsverbot K2-5; Satz 2 von § 161 Abs 3 ohne genannten Grund weggelassen (K3-1); Umlauf K4-11; Spruchinhalt K2-7.
6. **§§ 169, 170:** Sechs Wochen ab Zustellung an den Amtsbeauftragten richtig; Berichtigung bis zur Verjährung richtig; zugunsten/zulasten (§ 170 Abs 4 Satz 3) durch `strengerErlaubt .aufhebung = .nein` erfasst; ein Jahr K2-1, Zeit K2-8.
7. **§§ 165, 166:** Gründe, Amtswegigkeit, Antragsrecht und drei Monate richtig; absolute Frist K2-1, K2-9. Der Befund zur Bestrafung stimmt (§ 165 Abs 2 sperrt lit b bis d von Amts wegen ganz). „Strenger ja“ bei Amtswegigkeit ist im Doc-Text begründet; keine Beanstandung.
8. **§§ 167, 168:** Frist und Verhandlung erfasst, „minderer Grad des Versehens“ steht in § 167 Abs 1 Satz 2, Monat, Jahr, Zuständigkeit und Aufschub richtig; K2-4, K2-1.
9. **Fragen:** Daten richtig (auch 28. 12. wegen 24. bis 27. 12.); K4-1 bis K4-5. Keine Umgehungsratschläge.
10. **„Nicht enthalten“:** § 161 Abs 3 Satz 2 und Wertersatz gehören ins Modell (K3-1). Beweiswiederholung (§ 158) nicht beanstandet. `standDanach`, `verhandlungErlaubt`, `zuruecknehmbar` sind sehr schlicht, aber vertretbar.
11. **Geltung:** Novelle 1. 3. 2014 und beide Grenztage richtig; spätere und gleichzeitige Änderungen sagt das Modul nur unvollständig (K2-8, K2-9).
12. **Verweise:** Die in §§ 143 bis 170 genannten Verweise wurden aufgelistet und stichprobenweise gelesen; kein Fehler gefunden (§ 149 Abs 1 lit c „letzter Satz“ ist heute Satz 4 und passt). Nicht jeder Zielparagraph gelesen.
13. **Umkehrschlüsse:** K1-1, K1-2, K2-3, K2-11.
14. **Fristende/Postlauf/vor 2000:** K2-1, K3-2, K4-3.

## A bis E

- **A Übergangsrecht:** K2-8 und K2-9; Grenztage 1. 3. 2014, 29. 12. 2015, 15. 8. 2018, 20. 7. 2022, 20. 7. 2024 geprüft.
- **B:** siehe K1 und K2; unmögliche Eingaben K2-3, K2-4, K4-11.
- **C:** Die zitierten Rechtssätze wurden geholt und verglichen; Abweichungen K2-4, K2-11, K4-10. „Nichts gefunden“ bei VwGH zu §§ 148 und 166 bestätigt (0 Treffer).
- **D:** Keine lokalen Pfade, keine Namen von Privatpersonen; Modultabelle der Webseite in Ordnung; CORRECTIONS nicht nötig (keine veröffentlichten Ergebnisse geändert); kein Aufrufer durch den neuen `Geltung`-Konstruktor gebrochen (grep, nicht kompiliert).
- **E:** `stellen.py --streng` 0 Fehler, 0 Warnungen. `hinweise.py` (geänderte Dateien) 0/0, 37 Rechtssatz-Zitate mangels Text nicht prüfbar. `zitate.py --offline` OK, aber 6 Dokumente ohne Text, Dateien damit nicht geprüft. `zitate_gate.py` kein neuer Fehlschlag in der gelesenen Ausgabe (Bestand 1581, gemessen 1528). `check_sources.sh --ohne-tests` OK. `kernlogik.py` 0 harte Verstöße, 2 bestehende Warnungen. `doppelte-saetze.py` ohne Ausgabe.

## Nicht geprüft

- Entscheidungen des Bundesfinanzgerichts (Findok); der Vermerk dazu steht im Bericht des Autors.
- Kein Build, kein Lean-Lauf, keine Mutation, kein Gate, keine Linkprüfung. Die Ergebnisse der Funktionen sind aus dem Code abgelesen.
- Trefferzahlen in den Modulköpfen (nur Stichproben).
- Alle Zielparagraphen der Verweise (Frage 12).

## Erledigung

Stand: 24. Dezember 2026. Alle 26 Befunde am Normtext (RIS), an den Rechtssätzen oder an den Materialien geprüft. Alle sind eingearbeitet; bei K2-4 weicht die Lösung in einem Punkt vom Vorschlag ab.

| Befund | Erledigung |
|---|---|
| K1-1 | `darfAktAnfechten` hat die Eingabe `eigens` (ein Gesetz räumt die Beschwerde gegen diesen Akt ein): dann `ja`. `finstrg_sonderbeschwerde_beispiele` zeigt § 93 Abs 7, § 99 Abs 3a und 6 und den Eigentümer der beschlagnahmten Sache und vergleicht mit `Auskunft.darfBeschwerde` und `Beschlagnahme.darfBeschlagnahmeAnfechten`. |
| K1-2 | Neuer Fall `andereFinanzordnungswidrigkeit`: bis 19. Juli 2022 `ja`, seither `nein`; Beispiele an beiden Grenztagen. Weil § 146 Abs 1 damals ihre Strafsätze nicht nannte, ist `vereinfachteErlaubt` dort `offen` (zwei Lesarten im Kopf). |
| K2-1 | `abgesondert`, `aufhebung`, `wiedereinsetzung`, `nachholfristErlaubt` und die Frist des § 165 Abs 6 (jetzt `fristOffen`, vorher `letzterTag`) rechnen beide Enden, dazwischen `offen`. |
| K2-2 | Befund als offen formuliert, wie im Code. |
| K2-3 | `Betroffener` ersetzt durch `Anfechtungsfall`: Bescheid mit Adressat, Beschuldigtem, Amtsbeauftragtem oder anderem; Befehls- und Zwangsgewalt nur mit der Frage, ob jemand eine Verletzung behauptet. Unmögliche Eingaben gibt es nicht mehr. |
| K2-4 | `Versaeumt.frist` mit der Eingabe `verfahrensrechtlich`; materiell-rechtliche Frist: `nichtBeiDieserFrist`. Antrag vor dem Fristende: `nochNichtVersaeumt`. Endet das Hindernis vor der Frist, ist das nicht unmöglich, sondern strittig (reichte der Rest der Zeit?): `offen` mit zwei Lesarten. |
| K2-5 | `Strafe` mit Freiheitsstrafe, Verfall und Wertersatz; Ergebnis `Wertung`. Ersatzfreiheitsstrafe von einem Tag und Wertersatz statt Verfall: `offen`. VwGH 83/15/0161 (X02) im RIS gelesen und als Anlass `nachUnzustaendigkeit` aufgenommen, auch in `Wiederaufnahme.strengerErlaubt`; der Befund dort und sein Satz (`verschlechterung_je_weg`) nennen die Ausnahme. |
| K2-6 | Feld heißt `alleRechtzeitigVerzichtet`, Doc-Text und Kopf mit „bis zum Beginn der (fortgesetzten) Verhandlung“. |
| K2-7 | `bfgBraucht` unterscheidet Erkenntnis, Zurückverweisung und andere Beschlüsse; Ausspruch über die Revision bei den ersten beiden `ja`, sonst `offen`. Der falsche Satz ist weg. |
| K2-8 | Kopf nennt die Änderungen durch BGBl. I Nr. 13/2014 einzeln; `aufhebung` ist vor 1. März 2014 `offen`, mit Grenztag. |
| K2-9 | `fristOffen` verwendet `Verjaehrung.fruehereFrist`: vor der Verlängerung die kürzere Frist, danach zwischen beiden Enden `offen` (Übergang mit zwei Lesarten im Kopf). |
| K2-10 | Eigener Ausgang `beschuldigterKannNoch`; `abgesondertesVerfahren` erst nach Fristablauf oder Verzicht des Beschuldigten. |
| K2-11 | `Sonderregel` trennt `abgesondertUnzulaessig` und `ganzUnzulaessig`; die Akteneinsicht ist ein eigener Akt, andere Anordnungen nach Abschluss des Verfahrens sind `offen`. Haft nach § 142: `nichtGeregelt` statt `keiner`. |
| K3-1 | `alsHaetteErBeschwerde` (§ 161 Abs 3 Satz 2) und `verfallsfolge` (Abs 2) neu, mit Beispielen zu jedem Fall. |
| K3-2 | Beispiele an freien Tagen für alle sieben genannten Fristen. Vor 2000 sind `widerrufBis` und `abgesondert` `none` oder `offen`; die übrigen Fristfunktionen geben vor 1. Jänner 2014 `none`, `offen` oder (Säumnisbeschwerde, die es nicht gab) `nein`. |
| K4-1 bis K4-5 | Antworten ergänzt: Zeitraum des Widerrufs, drei Tage und Niederschrift; Steuerberater; Postlauf (§ 108 Abs 4 BAO) und Schriftform; Stelle und Form der Beschwerde; sechs Monate nach § 124 Abs 1. |
| K4-6 | Befund auf die vier Fälle des § 160 Abs 2 beschränkt, auch in Bericht und PR-Text; Materialien zu Art 6 EMRK und Art 47 GRC im Kopf, das Verhältnis dazu unter „Nicht modelliert“. |
| K4-7 | Berichtigt auf Zu Z 21. „Zu Z 20“ stand im Ministerialentwurf (36/ME), nicht in der Regierungsvorlage. |
| K4-8 | § 56 Abs 3 Satz 2 im Kopf und in `zustellweg` (Ausgang `auchBekanntmachung`); das Verhältnis zum Kurator unter „Auslegung“. |
| K4-9 | Materialien bei der Auslegung zu lit e genannt. |
| K4-10 | Beide Stellen berichtigt; die Bedingung aus Ra 2021/16/0057 (L03) wörtlich ergänzt. |
| K4-11 | Alle fünf Punkte: Doc-Texte zu `Verzicht.widerruf`, `beschwerdeVerzichtet` und `saeumnisende`; `betreiben` gibt `none`, wo `pruefe` `nichtGeregelt` sagt; `bfgUmlaufbeschluss` nimmt genau drei Antworten. |

## Gate

Volles Gate am 24. Dezember 2026 auf `ad5846cfa`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
