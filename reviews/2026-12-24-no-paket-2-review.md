# Review NO Paket 2 (§§ 25 bis 55, HEAD 3f1af1279)

Nur gelesen und von Hand nachgerechnet; nichts gebaut, kein Gate, keine Mutation, keine Mutanten.

**Urteil: nicht reif.** Die Fehler sind einzeln klein zu beheben, aber mehrere rechnen falsches Recht.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 36b Abs 4** (`p36b/abs4/satz3`), NO/GeldwaescheSorgfalt.lean:325. `eigentuemerMassnahmenErfuellt36b` und sein Beispielsatz lassen die Registereinsicht allein genügen (`… false false true false = .besteht`). § 36b Abs 4 Satz 3 erlaubt sie nur ‚nach Maßgabe des § 11 WiEReG‘, und § 11 Abs 1 sagt: „nicht ausschließlich auf die im Register enthaltenen Angaben … verlassen“; der Auszug taugt nach § 9 Abs 4 und § 10 zur Feststellung, „nicht aber zur Überprüfung“. Richtig: Registereinsicht ohne weitere Maßnahmen ist nicht `.besteht` (höchstens offen, mit § 11 Abs 2).
2. **§ 33 Abs 2 und Abs 3 Schlussteil** (`p33/abs3/s1/satz2`, `satz3`, `p33/abs2`), NO/Befangenheit.lean:216. `urkundeOhneKraftNachOffenlegung33` liest `zugestimmt` nicht: offengelegt, Zustimmung verweigert, trotzdem gehandelt und vermerkt ergibt `.nichtGeregelt`. Das Handeln verstößt gegen Abs 3 Satz 2, Abs 2 gilt für ‚Außerachtlassung dieser Bestimmung‘, und eine nicht erteilte Zustimmung kann nicht vermerkt sein. Richtig: `.besteht`.
3. **§ 55 Abs 3** (`p55/abs3`), NO/NotariatsaktAufnahme.lean:255. Bei einer Urkunde der Z 3 verlangt das Modell zusätzlich den Zeugen (`z && u && g`). Abs 3 sagt „durch Vorlage einer der in Z 3 genannten, das Geburtsdatum enthaltenden Urkunden“, ohne Zeugen. Richtig: die Urkunde mit Geburtsdatum (samt Besitzschluss und ohne Bedenken) genügt.
4. **§ 36f Abs 2 Z 7** (`p36f/abs2/z7/satz1`), NO/PolitischExponiert.lean:111. Für Landesunternehmen antwortet das Modell bei Aufsichtsrat oder Umsatz bis 1 000 000 Euro mit `.nein` (auch als Beispielsatz). Satz 1 und Z 7 sagen beide ‚insbesondere‘; der Hauptsatz nennt Verwaltungs-, Leitungs- und Aufsichtsorgane staatseigener Unternehmen. Richtig: `.offen`, wie das Modul es sonst außerhalb der Aufzählung tut.
5. **§ 49 Abs 3 Satz 1 und 2** (`p49/abs3/satz1`), NO/NotariatsurkundeForm.lean:259 und :266. Am fünften Jahrestag gilt die Aufbewahrungspflicht schon als beendet (`2021-12-24 → 2026-12-24 = true`), am zehnten die Löschpflicht als eingetreten. Die Frist endet erst mit Ablauf dieses Tages (§ 902 Abs 2 ABGB); `anordnungInKraft36c` im selben Paket rechnet richtig ab dem Folgetag. Richtig: `Datum.lt` bzw. Folgetag, Grenztests anpassen.
6. **§ 36b Abs 1 Z 3 und 4** (`p36b/abs1/z3`, `z4`), NO/GeldwaescheSorgfalt.lean:212 und :235. Konstruktor `unverzueglichBeiVerdachtOderZweifel` und die Frage (‚bei Verdacht sofort‘) erfinden einen Zeitpunkt; Z 3 und Z 4 nennen keinen. Richtig: ‚auch unter der Schwelle‘, ohne Frist.
7. **Frage Ausweis** (§§ 36b, 55), Fragen/Rechtsberufe.lean:132. (a) Es steht nur ‚Beim Kauf von Grundstücken oder Unternehmen‘, Z 1 erfasst auch den Verkauf. (b) ‚vor einem einzelnen Geschäft ab 15 000 Euro‘ lässt Laien glauben, darunter brauche es keinen Ausweis; für jeden Notariatsakt verlangt § 55 Abs 1 die Identitätsbestätigung, wenn der Notar die Partei nicht kennt, unabhängig vom Betrag. Beides ergänzen.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

8. **§ 33 Abs 4, RS0127715** (`p33/abs4`), NO/Befangenheit.lean:183. `befangenheit33` hat nur ein `naehe` und sagt nicht, wessen. Der OGH (OGH 4Ob157/11h, im Volltext gelesen) erstreckt die Ausgeschlossenheit **des Notars** auf den Substituten; der Notariatsakt war ungültig. Wer für den Kandidaten dessen eigene Nähe (`.keine`) übergibt, bekommt `nichtErfasst`, obwohl der Notar verwandt ist. Richtig: beide Verhältnisse als Eingabe und die strengere Folge; Einordnung des Rechtssatzes berichtigen.
9. **§ 33 Abs 1 Z 5 und Schlussteil Satz 2** (`p33/abs1/z5`, `s1/satz2`), :142 und :147. Eine begünstigte Person mit offener Folge (Adoption in der Seitenlinie) fällt weg (`== .verbot`), das Ergebnis ist dann `nichtErfasst` statt `offen`. `juristischePersonVerbot33` hängt an keiner Entscheidung (`befangenheit33` kennt keine juristische Person, auch nicht für Abs 3 Z 3).
10. **§ 36b Abs 4a Satz 2** (`p36b/abs4a/satz2`), NO/GeldwaescheSorgfalt.lean:316. Der zweite Halbsatz (Überprüfung erst während der Begründung der Geschäftsbeziehung, wenn notwendig und geringes Risiko) ist zugeordnet, aber nirgends gerechnet oder genannt; `anlaesse36b` sagt ausnahmslos ‚vor Annahme‘.
11. **§ 36d** (`p36d/t1`), :485. Die oberste Führungsebene (§ 2 Z 1 lit b WiEReG, von ‚Z 1 bis 3‘ erfasst) ergibt `.offen`; nur lit a wird gerechnet.
12. **§ 48 Abs 1 Satz 1** (`p48/abs1/satz1`), NO/NotariatsurkundeForm.lean:216. Die Pflicht, mehrere Bogen **der Urkunde** mit Schnur und Siegel zu heften, ist nicht gerechnet; `heftungPapier48` behandelt nur Beilagen.
13. **§ 36c Abs 2 Satz 2** (`p36c/abs2/satz2`), NO/Verdachtsmeldung.lean:168. `karfreitagFrei` ist fest `false`. Sonst hält das Projekt den Karfreitag bei dieser Regel offen; bei einer Anfrage am Donnerstag, 2. April 2026, sagt das Modell ‚erlaubt‘ ab 4. April, die andere Lesart erst nach Dienstag, 7. April. Entweder beide Lesarten rechnen oder die Festlegung unter Spannungen begründen (der Kopf nennt nur den Samstag).
14. **§ 36f Abs 6** (`p36f/abs6`), NO/PolitischExponiert.lean:195. `familieOderNahestehend` gibt immer beide Pflichten mit `.ja`, auch zu einer Person, die das Amt vor Jahren verlassen hat; für diese Person selbst ist die Antwort `.offen`. Der Kopf sagt dazu selbst ‚sagt er nichts‘. Richtig: Status der Bezugsperson mitgeben.
15. **§ 36b Abs 12** (`p36b/abs12`), NO/GeldwaescheSorgfalt.lean:451. Die Ausnahme gilt nur für Hilfskräfte, die die Voraussetzungen des Abs 10 **nicht** erfüllen; `rueckgriff36b` gibt bei `eingebundeneHilfskraft` immer `nichtGeregelt`.
16. **§§ 38, 39** (`p38/t1`, `p39/t1/satz1`), NO/VerwahrungUndPflichten.lean:124, :148 und Befund Zeile 59. Ohne Verschulden ist § 38 `nichtGeregelt`, § 39 `offen`, obwohl der Kopf beide gemeinsam als offene Frage führt. Der Befund verweist für Dritte auf NO/NotariatsaktAufnahme; dort fehlt OGH RS0059802 (4Ob631/88: Haftung wegen Verletzung des § 52 auch gegenüber jedem vertrauenden Dritten), zitiert ist nur RS0071158 mit ‚nicht gerechnet‘.
17. **§ 53 Satz 2** (`p53/t1/satz2`), NO/NotariatsaktAufnahme.lean:158. `akteAufnehmen = .besteht`, sobald die Parteien bestehen, auch wenn es keine Bedenken gibt (Beispielsatz mit dreimal `.nein`). Die Pflicht aus Satz 2 hängt an ‚solchen Bestimmungen‘; ohne Bedenken `nichtGeregelt`.
18. **§ 55 Abs 3, persönlich bekannt** (`p55/abs3`), :255. Partei persönlich bekannt, Geburtsdatum nicht: `.nichtGeregelt`. Abs 3 verlangt dann die Bestätigung auf eine der genannten Arten; das bloße Kennen ist keine (bei einem Zeugen antwortet das Modell `.ausgeschlossen`).

### Klasse 3 (schwacher Satz oder Test)

19. Funktionen ohne Rechtsgehalt: `wirksamkeitBeruehrt52` gibt nur die Eingabe zurück (NotariatsaktAufnahme.lean:106); `zweiNotare51` gibt `angegangen` und ein festes `true` zurück (NotariatsurkundeForm.lean:324); `parteienErhalten49` liefert die unerklärten Zahlen `[1]`/`[2]` statt eines Typs ‚Ausfertigung / beglaubigter Ausdruck‘ (:250); `aufzeichnungen36b`, `sinngemaess29`, `pruefwegZulaessig36b` sprechen nur eine Liste nach.
20. **§ 25** (`p25/t1/satz1`), PartnerschaftErfordernisse.lean:173: `b` (Anzahlen) und `gs` (Gesellschafter) sind unabhängig und können sich widersprechen (`gs = []` ergibt ‚erfüllt‘). **§ 29**: für die Gesellschaft bürgerlichen Rechts lassen sich die Erfordernisse nicht prüfen, weil `.andere` zu ‚nein‘ führt.
21. **§ 55 Abs 2**: ausgeschlossene Identitätszeugen sind nicht an `identitaetBestaetigt55` angeschlossen.
22. Fehlende Grenztests: Karfreitag (§ 36c), Jahrestage § 49 (die vorhandenen schreiben Befund 5 fest), Ablehnung der Zustimmung mit vermerkt = true (§ 33).

### Klasse 4 (Prosa)

23. NO/NotariatsurkundeForm.lean:79: ‚machen die Urkunde nicht von selbst ungültig‘. § 46 sagt nur etwas über die **Glaubwürdigkeit**, nicht über die Gültigkeit.
24. NO/NotariatsurkundeForm.lean:80: Überschrift ‚Löschen nach fünf Jahren‘; nach fünf Jahren endet die Aufbewahrungspflicht, gelöscht werden muss nach zehn.
25. NO/Verdachtsmeldung.lean:51: Befund ‚Warum die Herkunft des Geldes‘ handelt von der Meldepflicht.
26. Frage Verwandtschaft (Rechtsberufe.lean:109): Schwiegereltern (Verbot), Schwager (Offenlegung) und eingetragene Partner fehlen; das ist der praktisch häufige Fall. ‚Nicht die Kraft einer öffentlichen Urkunde‘ braucht einen Satz für Laien, was das für den Vertrag heißt (OGH 4Ob157/11h: bei einem formpflichtigen Geschäft unwirksam; sonst sagt § 33 nichts).
27. NO/NotarPartnerschaft.lean (Kopf und ‚Nicht modelliert‘): ‚§§ 25 ff. … Paket 2‘ ist jetzt veraltet.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| gesellschafterZulaessig25 | § 25 Z 1 lit a, b | stimmt |
| stellungZulaessig25, notarPartnerBezeichnung25 | Z 3 | stimmt |
| rechteWaehrend25 | Z 5 | stimmt |
| treuhandUebertragung25, erteilbar25 | Z 6, Z 10 | stimmt |
| erfordernisseErfuellt25 | Z 2, 4, 7, 8, 9 | Wortlaut stimmt; Befund 20 |
| substitutWieNotar26, verantwortungEinschraenkbar27, sorgfaltErfuellt28, sinngemaess29 | §§ 26 bis 29 | stimmt |
| ausserhalbErlaubt31, kollegialeHilfeErlaubt31, berufspflichtenGelten31, amtsschildGehoerig31, werbungErlaubt31 | § 31 | stimmt |
| amtsausuebungZulaessig32, ereignis32, fortsetzen32, folge32 | § 32 | stimmt |
| folge33, aufsichtsorgan33, frueheresVerhaeltnis33 | § 33 Abs 1, 3 | stimmt |
| vorteilVerbot33, juristischePersonVerbot33, befangenheit33 | § 33 | Befunde 8, 9 |
| urkundeOhneKraft33, handelnErlaubt33 | § 33 | stimmt |
| urkundeOhneKraftNachOffenlegung33 | § 33 Abs 3 S 3 | Befund 2 |
| entscheidung35, beschwerde35 | §§ 34 bis 36 | stimmt |
| erfasst36a, inRisikobewertung36a | § 36a | stimmt |
| anlaesse36b | § 36b Abs 1 | Betrag ‚mindestens 15 000‘ und Summe stimmen; Befunde 6, 10 |
| lichtbildausweis36b, vertreterPflichten36b, zusatzmassnahmenFern36b, auftraggeberNachgewiesen36b, beguenstigteInformationen36b, kopieStattOriginal36b | Abs 2 bis 5 | stimmt |
| eigentuemerMassnahmenErfuellt36b, registerauszug36b | Abs 4, 4a | Befunde 1, 10 |
| ueberwachungErfuellt36b | Abs 6 | stimmt bis auf ‚Informationen aufbewahren‘ (kein Parameter) |
| untersuchungspflicht36b, verstaerkteSorgfalt36b, anwendungBestehende36b, abbruch36b, unterbrechung36b, verantwortungBeimNotar36b | Abs 6 bis 10 | stimmt |
| rueckgriff36b | Abs 10, 12 | Befund 15 |
| wirtschaftlicherEigentuemer36d | § 36d | Befund 11 |
| beispielGeringesRisiko36e, pflichtenEntfallen36e, ueberwachungBleibt36e | § 36e | stimmt |
| meldepflicht36c, informierenDarf36c, ausnahmeGeheimhaltung36c, anordnung*, zuLoeschen36c | § 36c | stimmt |
| durchfuehrung36c / folgenderWerktag36c | § 36c Abs 2 | Befund 13 |
| wichtigesAmt36f | § 36f Abs 2 | Befund 4 |
| familienmitglied36f, nahestehend36f, pruefungNoetig36f | Abs 1, 3, 4 | stimmt |
| pflichten36f | Abs 5, 6 | Befund 14 |
| bekanntgabe37a, kopienWeiterleiten37a | § 37a | stimmt |
| haftetFuerBeurkundung38, folge39, vorherKlagen39 | §§ 38, 39 | Befund 16 |
| zulassung40 | § 40 | stimmt |
| pflichtenSiegel41 bis meldeadressaten41, verstaendigungBehoerden42, abzuliefern42, archivuebergabe42, spracheNachAbs1 | §§ 41 bis 43 | stimmt |
| schriftGehoerig44, aenderungGehoerig45, folge46, erfuellt47, heftungElektronisch48 | §§ 44 bis 48 | stimmt |
| heftungPapier48 | § 48 Abs 1, 2 | Befund 12 |
| urschriftBeimAufnehmenden49, zugriffErlaubt49, ausfolgenZulaessig50, abschriftEingelegt50, ausfertigungAusAbschrift50 | §§ 49, 50 | stimmt |
| aufbewahrungsPflichtBeendet49, loeschpflicht49 | § 49 Abs 3 | Befund 5; Sätze 4 stimmt |
| zweiNotare51, parteienErhalten49 | §§ 51, 49 Abs 1 | Befund 19 |
| pflichtenErfuellt52, ausland52, aktAufzunehmen54, bekraeftigungGehoerig54, verwahrung54 | §§ 52, 54 | stimmt |
| folge53 | § 53 | Befund 17 |
| identitaetBestaetigt55, zeugeAusgeschlossen55 | § 55 Abs 1, 2 | stimmt; Befund 21 |
| geburtsdatumBestaetigt55 | § 55 Abs 3 | Befunde 3, 18 |

## Zusatzfragen

1. **§§ 25 bis 29:** Ziffern kumulativ, Z 3 Satz 1 und Z 6 als Eingaben, ‚jederzeit‘ als Momentaufnahme: in Ordnung. Z 2 wird nur einmal gerechnet (über `partnerschaftMoeglich22`), kein Widerspruch. Befunde 20, 27.
2. **§§ 31, 32:** Zeitpunkte je Gruppe richtig; Folge nur bei Verstoß gegen Abs 1 oder 2. Zurücklegung und Tod: § 32 regelt sie nicht (`none`, dann `nichtGeregelt`), das heißt nicht ‚erlaubt‘. Richtig so.
3. **§ 33:** Seitenlinie (1,1) = 2 und (1,2) = 3 Offenlegung, (2,2) und (1,3) = 4 nicht erfasst; Schwägerschaft bis 2 Offenlegung, 3 nicht; gerade Linie Verbot; Partnerverwandte bis 2: richtig. Lebensgefährte und eingetragener Partner sind erfasst. Aufsichtsorgan richtig. ‚Seitenlinie offen‘ bei Adoption ist am Satzbau begründet (beide Lesarten möglich). Absolute Verbote lassen sich durch Zustimmung nicht heilen (richtig). Befunde 2, 8, 9.
4. **§§ 34 bis 36:** keine Überschneidung, Verbot geht vor; Beschwerde richtig. `mitwirkungVersagen5` (§ 5 Abs 3) betrifft andere Tätigkeiten, kein Widerspruch.
5. **§§ 36a, b, d, e:** Geschäfte, ‚mindestens‘ und verbundene Vorgänge richtig; Vereinfachung nie bei Verdacht, ungewöhnlichem Geschäft, Hochrisikoland: richtig. Befunde 1, 6, 10, 11, 15.
6. **§§ 36c, 36f:** Ausnahme und Rückausnahme, Geheimhaltung, fünf Jahre (Beginn als Lesart ausgewiesen), Samstag: richtig. Zwölf Monate und Zustimmung richtig. Befunde 4, 13, 14.
7. **§§ 37a bis 43:** richtig bis auf Befund 16; § 40 steht neben § 5 ohne Widerspruch; Siegelverlust richtig.
8. **§§ 44 bis 51:** § 46 trägt: Mängel nach §§ 44, 45 sind in § 66 (54 bis 65) nicht genannt, das Gericht beurteilt die Glaubwürdigkeit; § 292 ZPO (‚in der vorgeschriebenen Form‘) wird nicht gerechnet. Über die Gültigkeit sagt § 46 nichts (Befund 23). § 49 Abs 3: Satz 3 (Beginn als Lesart) und 4 stimmen, 5 nicht modelliert zu Recht, Sätze 1 und 2 Befund 5.
9. **§§ 52 bis 55:** RS0134012 im Volltext (OGH 2Ob44/22t) gelesen: trägt die Einordnung. Zu `Beurkundung` (Parameter `identitaetGesichert`) und `TestamentForm` kein Widerspruch. Befunde 3, 17, 18, 21.
10. **Rechenprobe** von Hand, je Modul ein Beispiel: Partnerschaft (1 Notar, Substitut offen → offen), Kanzlei (Ereignis am selben Tag → offen), Befangenheit ((1,2) → Offenlegung), Geldwäsche (10 000 + 5 000 Euro → vor Durchführung), Verdachtsmeldung (Anfrage Freitag 6. 3. 2026 → 9. offen, 10. erlaubt), Exponierte (Amtsende 24. 12. 2025 → Mittelprüfung), Verwahrung (Archiv ab 1. 3. 2026), Form (Löschen am 24. 12. 2026 → Befund 5), Aufnahme (ein Zeuge → nein). Die Sätze passen zu den Definitionen. Die drei Fragen: kurz und alltagssprachlich, praktischer Weg vorhanden (anderer Notar, Gründe schriftlich, Kammer); Mängel Befunde 6, 7, 26. Die Frage zum Ablehnen ist in Ordnung.
11. **Nicht modelliert:** Die Gründe tragen (§§ 31 Abs 2 und 5, 36a Abs 2 bis 6, 36b Abs 6 und 8 und 11, 36c, 36f, 41 Abs 5, 43 Abs 2, 49, 50, 55 Abs 4). Unbenannt fehlt nur § 36b Abs 4a Satz 2 zweiter Halbsatz (Befund 10).
12. Ergebnistypen: Befunde 4, 9, 14, 16, 17, 18, 19.
13. **@key:** nicht wirklich gerechnet: `p48/abs1/satz1` (12), `p36b/abs4a/satz2` zum Teil (10), `p36b/abs2/satz2` (elektronische Wege nicht unterschieden), `p52/abs1` bei `wirksamkeitBeruehrt52` (19). Stichprobe der übrigen am Code: in Ordnung.

## Rechtsprechung

| Nummer | Einordnung |
|---|---|
| RS0071116, RS0112239 | passt |
| RS0129351 (OGH 1Ob14/14m) | passt |
| RS0127715 (OGH 4Ob157/11h) | passt nicht: ändert die Antwort für den Substituten (Befund 8) |
| RS0071096, RS0071100 | passt |
| RS0029145, RS0040449 | passt (ohne Rechengehalt) |
| RG0000146 (bei § 36a und § 41) | passt |
| RS0071147, RG0000122 | passt (nicht modelliert) |
| RS0029097, RS0038775, RS0109681 | passt |
| RS0071153, RS0071148, RS0063933, RS0132337 | passt |
| RS0134012 (OGH 2Ob44/22t) | passt |
| RS0071167, RS0071158 | passt |
| RS0112237, RS0071094, RS0070805, RS0131957 | passt |
| RS0122967 | passt (frühere Fassung) |

Bei § 52 fehlt RS0059802 im Kopf (Befund 16).

**VwGH, VfGH, BVwG** (nur Rechtssatzsuche nach Norm): VfGH §§ 33, 36a, 37, 39, 52 und BVwG ebenso: 0 Treffer. VwGH §§ 33, 36a, 36b, 36c, 36f, 39: 0. VwGH § 37: 4 Treffer (87/02/0080, 85/02/0027 gelesen: ärztliche Schweigepflicht; § 37 ist nicht Teil des Pakets). VwGH § 52: 3 Treffer; Ra 2015/03/0017 (Beweiskraft des Notariatsakts) ändert nichts; VwGH 92/16/0102 (Verletzung des § 52 lässt die Wirksamkeit unberührt) stützt RS0134012. Für §§ 36d, 36e nicht abgefragt. Kein Treffer ändert ein Ergebnis.

## Werkzeuge

* stellen `--streng`: 116/116 Absätze, 289/289 Sätze; 0 Fehler, 0 Warnungen.
* hinweise `--nur-fehler`: 0 Fehler, 0 Hinweise; 22 Rechtssatz-Zitate geprüft.
* zitate_gate: Exit 0, keine Fehlzitate in NO/ oder Fragen/Rechtsberufe.
* kernlogik: 0 harte Verstöße; die 2 Warnungen liegen außerhalb des Pakets.
* doppelte Satznamen, Spannungsnamen: keine Ausgabe.
* mutiere: nicht gelaufen (Vorgabe); die Zahlen im Paketbericht sind nicht nachgeprüft.
* Modulköpfe: jeder hat **Befunde** und den Schlusssatz; Spannungen stehen als Wortlautfragen ohne `###`, eine ‚Art‘ ist nicht nötig.

## RIS-Schreibfehler

§ 36b Abs 6 ‚Vor der Erlassung Erlass‘, Abs 10 ‚zurückzugreifen‘, § 36a Abs 4 ‚risikobasierte Verfahren‘.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation, Webseite. Ältere Fassungen und die Inkrafttretensdaten der Tabelle im Paketbericht. Inhaltlicher Vergleich mit §§ 8a ff RAO und dem FM-GwG. Zitat-Wortlaut und Hashes (Gate).

## Ergebnis

Klasse 1: 7. Klasse 2: 11. Klasse 3: 4. Klasse 4: 5. **Urteil: nicht reif.**

## Erledigung

Am Gesetzestext geprüft (RIS), `main` war vorher eingemischt. Alle 27 Befunde tragen; bei 2 reicht der Text nicht so weit wie der Vorschlag.

1. Registereinsicht ist jetzt ein eigener Typ `Registereinsicht36b` (keine, Auszug, erweiterter Auszug); allein genügt sie nicht, die Erleichterung des § 11 Abs 2 WiEReG ist gesondert gerechnet. § 11 WiEReG (`NOR40281502`) im Modulkopf und in `stand/`. Weil der Kopf damit zwei Gesetzesnummern nennt, tragen die Schlüssel des Moduls die der NO.
2. Offengelegt, nicht zugestimmt, vermerkt: `offen` (statt wie vorgeschlagen `.besteht`). Abs 2 spricht von ‚dieser Bestimmung‘; ob damit auch die Zustimmung aus Abs 3 Satz 2 gemeint ist, sagt der Schlussteil nicht eindeutig. Ohne Vermerk bleibt es `.besteht`. Beide Lesarten stehen am Code und unter den Spannungen.
3. Die Urkunde mit Geburtsdatum genügt ohne Zeugen.
4. Außerhalb von ‚Vorstand und Umsatz über 1 000 000 Euro‘ `offen`.
5. Beide Fristen erst ab dem Folgetag; Tests am Jahrestag und danach, auch zum 29. Februar.
6. Konstruktor `beiVerdachtOderZweifel`, Frage ohne Zeitpunkt.
7. Kauf und Verkauf; beim Notariatsakt Identität unabhängig vom Betrag (§ 55).
8. `befangenheit33` nimmt Notar und Kandidat als zwei Verhältnisse und die strengere Folge; Einordnung von RS0127715 berichtigt. Der Rechtssatz spricht vom Dauersubstituten, die Begründung vom beurkundenden Substituten.
9. Offene Folgen bei begünstigten Personen werden weitergereicht; Beteiligungen an juristischen Personen (`Beteiligung33`) gehen in dieselbe Entscheidung ein.
10. `pruefungErstWaehrendBegruendung36b` (`p36b/abs4a/satz2`); für inländische Parteien `offen`.
11. Die oberste Führungsebene wird gerechnet (`Fuehrungsebene36d`).
12. `heftpflichtUrkunde48` und `heftungUrkundeErfuellt48` für die Urkunde selbst.
13. Karfreitag wie beim Samstag in beiden Lesarten, `offen` nur dazwischen; Tests zum Gründonnerstag und zum 6. März.
14. Die Bezugsperson hat einen eigenen Stand (`Bezug36f`); bei früheren Amtsträgern `offen`.
15. `erfuelltDrittenVoraussetzungen36b`; die Ausnahme des Abs 12 gilt nur für Hilfskräfte, die sie nicht erfüllen.
16. §§ 38 und 39 ohne Verschulden gleich (`offen`). `drittHaftung52` mit RS0059802; OGH 4 Ob 631/88 im Volltext gelesen.
17. Ohne Bedenken `nichtGeregelt`.
18. Persönlich bekannt ohne Geburtsdatum: `.ausgeschlossen`.
19. `wirksamkeit52` mit Rechtsfolge, `Parteienstueck49` statt Zahlen, `unterschriftUndSiegelBeider51`, `aufzeichnungenErfuellt36b`, Prüfwege mit ihren Voraussetzungen; `sinngemaess29` durch `erfordernisseGesbr29` ersetzt; § 51 Abs 1 und 2 `@nicht-modelliert`.
20. Die Anzahlen werden aus der Gesellschafterliste abgeleitet; die Gesellschaft bürgerlichen Rechts ist prüfbar.
21. Identitätszeugen sind eine Liste von `Zeuge55`, ausgeschlossene zählen nicht.
22. Grenztests zu Karfreitag, § 49 und verweigerter Zustimmung ergänzt.
23. Nur noch Glaubwürdigkeit; zur Gültigkeit sagt § 46 nichts.
24. ‚Aufbewahren fünf, Löschen zehn Jahre‘.
25. Überschrift ‚Meldepflicht‘.
26. Schwiegereltern, Schwager, eingetragene Partner und die Folge für den Notariatsakt ergänzt.
27. Kopf und ‚Nicht modelliert‘ verweisen auf `PartnerschaftErfordernisse`.

Die Punkte aus Zusatzantwort 13 sind mit 1, 10, 12 und 19 erledigt; `verify/hash_bestand.json`: ‚ohne Grund‘ 15 auf 13.

### Offen

* `zuLoeschen36c` (§ 36c Abs 5) rechnet am fünften Jahrestag mit `Datum.le`, dasselbe Muster wie Befund 5. Kein Befund, nicht geändert.
* Vor dem frühesten Ende des folgenden Werktags antwortet `durchfuehrung36c` wie bisher `offen`.
* Befund 2 und 10 (inländische Partei) bleiben Wortlautfragen.

### Mutation

`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen: 300 Mutanten, 272 gültig, 261 getötet, 11 überlebt, 28 ungültig. Keine Definition ohne tötenden Satz. Ohne gültigen Mutanten: `erfordernisseGesbr29`. Die Angabe ‚Sätze ohne brechenden Mutanten‘ sagt bei dieser Auswahl nichts, weil ihre Definitionen nicht mutiert wurden.

Die 11 Überlebenden ändern kein Ergebnis:

* Vertauschte Argumente bei symmetrischen Verknüpfungen in `beteiligungFolge33`, `befangenheit33` (3), `pruefungErstWaehrendBegruendung36b`, `folge53`, `identitaetBestaetigt55` und `erfordernisseErfuellt25`.
* `folgenderWerktag36c` (3): § 903 ABGB kennt den Karfreitag nicht, und die Wertung im Kalender wirkt beim Verschieben nicht.

## Gate

Volles Gate am 24. Dezember 2026 auf `9f6e87ade`: alle Spalten 0, die Negativkontrollen eingeschlossen.
