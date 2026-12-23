# Review SMG Paket 1 (§§ 1 bis 24c), Stand 8d1054043, 23. Dezember 2026

**Urteil: nicht reif.** 8 Befunde Klasse 1, 7 Klasse 2, 2 Klasse 3, 5 Klasse 4. Die meisten Fixes sind klein; Abgabe (B3 bis B5) braucht eine neue Fallunterscheidung.

Gelesen und von Hand nachgerechnet, nichts gebaut, keine eigenen Mutanten.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 15 Abs 5 Satz 1, `p15/abs5/satz1`**, `SMG/Einrichtungen.lean:101`: `verschwiegen heute true = some false` sagt, bei Substitution bestehe keine Verschwiegenheit, obwohl § 8a nur die Mitteilung innerhalb seines Kreises regelt und `mitteilen` nach außen selbst ‚nicht erfasst‘ liefert (zusammen: gar kein Schutz). Richtig: bei Anwendbarkeit von § 8a ‚§ 8a regelt‘ (eigener Ausgang), nie ‚nein‘; Satz und Befundtext ‚weicht‘ anpassen.
2. **§ 6a Abs 1, § 6 Abs 2 Z 2, `p6a/abs1/satz1`**, `SMG/ErlaubterVerkehr.lean:213`: `darf` gibt der AGES für Erzeugen und Verarbeiten ‚verboten‘ (damit `vorschriftswidrig = true`), während `anbau` denselben Anbau zur Suchtgiftgewinnung als ‚ausgenommen‘ führt; Gewinnung ist Erzeugung (§ 2 Abs 1). Richtig: Erzeugen (und Ernte, Trocknung) erlaubt oder jedenfalls ‚nicht geregelt‘, nicht ‚verboten‘.
3. **§ 8 (mit § 7 Abs 1 und 2, § 6 Abs 4a bis 4d), `p8/t1`**, `SMG/ErlaubterVerkehr.lean:302`: `abgabeRegel` gibt für jeden Abgeber außer Gewerbe, AGES und Apotheken `false`, also darf nach dem Modell weder eine Ärztin noch ein Notarztdienst ein Suchtmittel abgeben; § 8 nennt „abgegeben“ und die Anwendung in der Behandlung ausdrücklich. Ärzte fehlen auch in `Person` (mit `.sonstige` sind Erwerb und Besitz ‚verboten‘; der Verweis auf `.patient` hilft nur, wer den Doc-Text liest). Richtig: eigene Konstruktoren für Ärzte, Zahn- und Tierärzte, Krankenanstalten; Abgabe in der Behandlung über § 8, sonst ‚nicht geregelt‘. Dazu VwGH Ro 2024/11/0015 (RS J02, J09): Ärzte dürfen suchtgifthaltige Arzneimittel verschreiben und in der Behandlung anwenden.
4. **§ 5 Abs 1, `p5/abs1`**, `SMG/ErlaubterVerkehr.lean:302`: `Abgabe` hat keinen Zweck; eine Abgabe zu einem anderen als medizinischen oder wissenschaftlichen Zweck ist nach dem Modell erlaubt, obwohl § 5 Abs 1 auch „angeboten, überlassen oder verschafft“ an den Zweck bindet. Richtig: Zweck als Feld, `.anderer` ergibt nein.
5. **§ 6 Abs 6 mit Abs 1 Z 1, `p6/abs6`**, `SMG/ErlaubterVerkehr.lean:302`: `abgeber = .gewerbe` darf ohne Bewilligung abgeben, obwohl „Die nach Abs. 1 Z 1 Berechtigten“ eine Bewilligung voraussetzt (`befugnis` verlangt sie für Erwerb und Besitz). Richtig: Bewilligung als Eingabe.
6. **§ 6 Abs 5, `p6/abs5`**, `SMG/ErlaubterVerkehr.lean:213` und `:452`: `.hersteller` erhält ‚erlaubt‘ mit `benoetigt = false` und auch mit medizinischem Zweck (`smgHersteller` beweist beides), obwohl der Text verlangt, dass die Person „zur Herstellung dieser Erzeugnisse ein Suchtmittel gemäß § 5 Abs. 2 benötigen“. Richtig: `benoetigt` und der Zweck der Herstellung sind Voraussetzungen.
7. **§ 6 Abs 1 Z 1, `p6/abs1/z1`**, `SMG/ErlaubterVerkehr.lean:253`: Die Detailgeschäft-Schranke hängt an `nurGrosshandel`; der Text sagt „den zum Großhandel mit Arzneimitteln Berechtigten“, also jeden mit Großhandelsberechtigung. Wer herstellt und großhandelt (der Regelfall der Berechtigung nach § 94 Z 32 GewO), bekommt nach dem Modell die Bewilligung trotz ungetrenntem Detailgeschäft. Richtig: Parameter ‚zum Großhandel berechtigt‘.
8. **§ 19 Abs 1 Z 2, `p19/abs1/z2`**, `SMG/Drogenausgangsstoffe.lean:116`: `befugt .auskunftUnterlagen … .nein = .ja` (`smgBefugnisse`), obwohl nur Auskünfte und Unterlagen verlangt werden dürfen, „die zur Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen erforderlich sind“. Richtig: Erforderlichkeit auch hier; die Einsicht in die nach EU-Recht zu führenden Unterlagen getrennt.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

9. **§ 21 Abs 1, `p21/abs1`**, `SMG/Drogenausgangsstoffe.lean:167`, Paketbericht ‚Keine Fehlerseite‘: **echter Verweisfund mit heutiger Bedeutung.** § 21 Abs 1 (seit 2008 unverändert, `NOR40103131`) nennt „§ 44 Abs. 2 Z 2 bis 4“. In § 44 Abs 2 idF bis 31. 12. 2015 (`NOR40103154`) waren das: Kategorie 1 ohne Erlaubnis (Z 2), Abgabe an Unbefugte (Z 3), Kategorie 2 ohne Registrierung (Z 4). Seit der Neunummerierung (`NOR40176838`) ist Z 2 die fehlende Benennung eines Verantwortlichen, Z 3 und 4 sind die früheren Z 2 und 3, und **Inverkehrbringen ohne Registrierung (heute Z 5) ist nicht mehr erfasst**. Richtig: Spannung mit beiden Fassungen, Fehlerseite (nach Prüfung der Kundmachung), Modell folgt dem Wortlaut und sagt das.
10. **§ 1 Abs 1 mit § 2 Abs 4, `p1/abs1`, `p2/abs4`**, `SMG/Begriffe.lean:120`: `einordnen` gibt für Mohnstroh und Cannabispflanze `unterliegt := false`, obwohl § 2 Abs 4 sie „Nach Maßgabe … dieses Bundesgesetzes“ den Beschränkungen unterwirft. Richtig: `unterliegt` schließt `mohnstrohOderCannabispflanze` ein.
11. **§ 7 Abs 1b, `p7/abs1b`**, `SMG/ErlaubterVerkehr.lean:302`: Die Abgabe an das Pflegeheim prüft nur Verschreibung und ‚Vorschriften‘; „nach Maßgabe des § 6 Abs. 4e und 4f“ fehlt (Aufsicht, Prüfung, Sperre nach Abs 4f Satz 3), auch im Doc-Text von `vorschriftenEingehalten`. `pflege … = nein` und `abgabe … = true` widersprechen sich. Richtig: an `pflege` anschließen, `offen` durchreichen.
12. **§ 24a Abs 2a Satz 1, `p24a/abs2a/satz1`**, `SMG/Register.lean:178`: Die zweite Meldepflicht, „die über beschlagnahmte Vorräte an Suchtmitteln oder Drogenausgangsstoffen getroffenen Verfügungen“, fehlt; `stellen` zählt den Satz als zugeordnet.
13. **§ 5 Abs 1 gegen § 7 Abs 2**, `SMG/ErlaubterVerkehr.lean:244`: Für Abs 3 und 4 geht die besondere Regel dem Zweck vor (`eigenerZweck`), für den Patienten nicht: `.patient` mit `.anderer` hat ‚verbotenen‘ Besitz und damit `vorschriftswidrig = true`. Das ist eine Strafbarkeitsfrage, die weder als Lesart noch mit Gegenlesart genannt ist. Richtig: Lesart ausweisen und `offen` bzw. ‚nicht geregelt‘.
14. **§ 16 Abs 1 Satz 3, `p16/abs1/satz3`**, `SMG/Einrichtungen.lean:175`: „nach Maßgabe der hiefür … verfügbaren Bundesmittel“ ist weder Eingabe noch Annahme.
15. **§ 19 Abs 4, `p19/abs4/satz3`**, `SMG/Drogenausgangsstoffe.lean` (`verfuegenErlaubt`): Ohne Verstoß liefert die Funktion ‚Verfügen erlaubt‘; der Text sagt nur etwas für den Fall der Ablehnung (§ 21 kann trotzdem greifen). Richtig: ‚von Abs 4 nicht beschränkt‘.

### Klasse 3 (schwacher Satz oder Test)

16. `SMG/ErlaubterVerkehr.lean:614`, `smgErlaubtNichtStrafbar` (Schlüsselsatz der Modultabelle): Die Hypothese `ht` setzt `t.vorschriftswidrig = false` voraus; bewiesen ist nur ‚nicht vorschriftswidrig ergibt nicht vorschriftswidrig‘. Kein Weg führt von `darf` zu einer `Suchtgift.Tat`. Richtig: eine Funktion, die die `Tat` aus der `Lage` baut, oder den Satz aus der Tabelle nehmen. Ähnlich dünn ist `smgAbtretungsberichtNurMitteilung` (zwei unverbundene Konjunkte).
17. Stichtage ohne Positivprobe (nur der Vortag): § 7 Abs 1a (1. 1. 2022, `abgabe`), Abs 1b (1. 1. 2024), `darf` für Pflege, Patient, Bundesheer, Innenressort, Gebietskörperschaft, Anstaltsapotheke; `kripoBerichtAnRegister` ganz ohne Stichtagsprobe.

### Klasse 4 (Prosa, Kleines)

18. **Übergang, Widerspruch zwischen Kopf, Code und Paketbericht:** Die Tabelle in `SMG/Geltung.lean` führt §§ 2, 3, § 6 Abs 1 Z 2, Abs 3, 5, 7 als Stammfassung (1998), der Paketbericht §§ 1 bis 5 und § 6 Abs 1, 2, 5, 7 als 20. 12. 2008, der Code gibt für §§ 2, 3 und diese Personen vor 2008 `none`. `fiktion` (`SMG/Substitution.lean:137`) und `bewilligungDarfErteiltWerden` antworten ohne Stichtag (`fiktion` vor 2023 mit `false`), entgegen ‚Jede Funktion antwortet erst ab dem Tag‘.
19. **Fragen** (`Fragen/Suchtmittel.lean:75–110`): (a) Hanfpflanze: Es fehlt, dass der Anbau zur Suchtgiftgewinnung strafbar ist (§ 27 Abs 1 Z 2 SMG), das ist für Laien das Wichtigste. (b) Schmerzmittel: Dass die Weitergabe strafbar sein kann, fehlt; ‚das dürfen nur die im Gesetz genannten Stellen wie Apotheken (§§ 5 und 7)‘ übergeht § 8. (c) Substitution: Es fehlt, dass die Behörde die Daten an das bundesweite Substitutionsregister meldet (§ 24b) und die Apotheke unter § 8a Abs 4 ohne Einwilligung verständigt. Sonst kurz, respektvoll, mit Weg; keine Doppelung mit bestehenden Fragen.
20. § 8: `zulaessig` liefert `.ja`, wo der Text nur eine notwendige Bedingung nennt (‚nur nach‘; die Verordnungen beschränken weiter). VwGH Ro 2024/11/0015 (26. 2. 2026) fehlt in den Köpfen von §§ 7 und 8.
21. `smgStraferkenntnisse`: Kopf sagt, Abs 4a werde nicht gemeldet; `absatz : Nat` kann Abs 4a nicht darstellen, und kein Beispiel prüft ihn.
22. § 24b Abs 3: Dass die drei Monate ab dem letzten Termin (nicht ab dem ersten versäumten) laufen, ist eine Lesart, die nicht so heißt; `behandlungsEnde` verlangt immer ein Rezept, der Text kennt auch Abgabe oder Anwendung allein; ‚`unterbrochenBis`‘ ist nicht definiert (der Tag selbst zählt nicht als Wiederbeginn).

## Werkzeuge

* `stellen.py --streng` (zwölf Module): 98/98 Absätze, 239/239 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Begründungen tragen; grenzwertig nur `p23/abs2/satz3` (Mitwirkungspflicht auf Ersuchen ist eine Regel) und `p17/t1/satz1`.
* `hinweise.py`: 0 Fehler, 0 Hinweise; 2 Rechtssatz-Zitate geprüft. (`--nur-fehler` damit mit erfüllt.) Die Umkehrschlüsse aus B1 und B15 meldet das Werkzeug nicht.
* `zitate_gate.py`: kein Fehler gemeldet (Bestandsausgabe, kein Anstieg). `kernlogik.py`: 0 harte Verstöße, 2 alte Warnungen außerhalb des Pakets. `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Spannungen: Alle tragen eine ‚Art‘ der üblichen Formen.
* Mutation (Zahlen aus dem Paketbericht, nicht neu gelaufen; kein MUTBERICHT): 617 gültig, 574 getötet, 43 überlebt. Von Hand: die 3 vertauschten `Wertung.und`/`oder` sind gleichwertig; die 2 ‚`<` gegen `≤`‘ sind gleichwertig, wenn sie das Minimum in `behandlungsBeginn` und das Maximum in `behandlungsEnde` treffen (der Filter `Datum.lt u d` wäre es nicht, ihn tötet aber `smgBeginn` mit dem Tag der Unterbrechung). Die 6 ‚Ausgangsfälle‘ nennt der Bericht nicht einzeln: nicht beurteilt. `abgabe`, `beginn`, `erzeugnisInverkehr` ohne gültige Mutanten: B4, B5, B11 zeigen Lücken in `abgabe`.

## Wortlautvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `befristet` | § 47 Abs 26 | stimmt (1. 7. 2023 bis 31. 12. 2028) |
| `Stoff.suchtgift`, `psychotrop`, `beschraenktWieSuchtgift` | §§ 2, 3 | stimmt; ohne Verordnung keine stille Bejahung |
| `einordnen` | §§ 1, 4 | B10 |
| `zweckZulaessig` | § 5 Abs 1, 2 | stimmt |
| `befugnis`, `darf` | § 6, § 6a Abs 2, § 7 Abs 2 | B2, B3, B6, B13; Abs 3 bis 4d stimmen (Akte und ‚insoweit‘) |
| `insoweit` | § 6 Abs 3 bis 4d | stimmt |
| `bewilligungDarfErteiltWerden` | § 6 Abs 1 Z 1 | B7 |
| `grosshandelsEmpfaenger` | § 6 Abs 6 | stimmt |
| `abgabeRegel`, `abgabe` | §§ 6 Abs 6, 6a Abs 3, 7 | B3, B4, B5, B11; AGES nur an Gewerbe und Sterbeverfügung nur öffentliche Apotheke stimmen |
| `erzeugnisInverkehr` | § 6 Abs 7 Z 2 | stimmt (‚ja‘ nur iS von Z 2) |
| `sperre`, `pflege` | § 6 Abs 4e, 4f | stimmt; `offen` bei ‚und‘ trägt |
| `anbau`, `tochterZulaessig` | § 6 Abs 2, § 6a Abs 1 | stimmt; genau zwei Ausnahmen |
| `vorschriftswidrig` | § 27 | Zuordnung trägt; siehe B16 |
| `zulaessig` | § 8 | B20 |
| `arztmeldung`, `dauerverschreibungNoetig`, `vidiert`, `fiktion` | § 8a Abs 1 bis 1c | stimmt; B18 zu `fiktion` |
| `emailErlaubt` | § 8a Abs 1d | stimmt bis 2028; danach ‚nein‘ nur iS dieser Bestimmung |
| `mitteilen`, `dokumentieren`, `apothekenmeldung` | § 8a Abs 2 bis 4 | stimmt |
| `amtsaerztlichVerarbeitbar`, `behoerdeVerarbeitet`, `dsgvoRechtAusgeschlossen` | § 8a Abs 1a, 1b, 5, 6 | stimmt |
| `sicherungspflicht`, `gesondertAufbewahren`, `anordnung` | § 9, § 6a Abs 4 | stimmt |
| `pflicht`, `berichtMitteilen` | § 14 | stimmt |
| `erfuelltAnforderungen`, `aenderungAnzuzeigen`, `bestaetigen`, `berichtBis` | § 15 | stimmt |
| `verschwiegen` | § 15 Abs 5, § 16 Abs 5 | B1 |
| `foerderungZulaessig` | § 16 | B14 |
| `anordnung`, `auskunftPflicht`, `zuruecklassen`, `ordnungsgemaessZurueckgelassen` | §§ 17 bis 19 | stimmt |
| `befugt` | § 19 Abs 1, 2 | B8 |
| `verfuegenErlaubt` | § 19 Abs 4 | B15 |
| `genannt`, `sicherzustellen`, `weg`, `sicherungOrdnungsgemaess` | § 21 | Wortlaut stimmt; B9 |
| `regel273`, `regel111`, `zustaendigDurchfuehrung`, `meldefrist` | § 23 | stimmt |
| `zweck`, `begutachtungMelden`, `substitutionMelden`, `mitDosis`, `kripoBerichtAnRegister` | §§ 24 bis 24b | stimmt |
| `straferkenntnisMelden` | § 24a Abs 2a | B12, B21 |
| `unterbrochenDurchNichterscheinen`, `behandlungsBeginn`, `behandlungsEnde` | § 24b Abs 3 | stimmt, Widerspruch Satz 3/5 geführt; B22 |
| `uebermitteln` | § 24c Abs 1, 4 | stimmt |

## Satz für Satz

§§ 2, 3, 4, 7 Abs 1a, 8a, 9, 10, 14, 17, 18, 20, 22, 23, 24, 24b, 24c: in Ordnung (bis auf Klasse 4). § 1: B10. § 5: B4, B13. § 6: B5, B6, B7. § 6a: B2. § 7: B3, B11. § 8: B3, B20. § 15: B1. § 16: B14. § 19: B8, B15. § 21: B9. § 24a: B12, B21.

## Zusatzfragen

1. **Übergangsrecht:** Ereignis ist der Tag der Handlung; Vortage sind weitgehend geprüft, Stichtage selbst teils nicht (B17). §§ 49, 50 und Art. 10 betreffen das Strafrecht; das ist nach dem Paketbericht übernommen, nicht nachgelesen. Außerkrafttreten § 8a Abs 1c, 1d stimmt mit § 47 Abs 26. § 47 Abs 19 gibt § 8a Abs 2, 3, 5 eine neue Fassung ab 25. 5. 2018; am Stand 24. 5. 2018 sind es nur Begriffe (Zustimmung/Einwilligung, verwenden/verarbeiten), kein Befund. Lücken: B18.
2. **§§ 1 bis 4:** trägt, bis auf B10.
3. **§§ 5 bis 7:** Ausnahmen Abs 3 bis 4d vollständig; Abs 4f Satz 3 mit `offen` richtig; Anbauverbot mit genau zwei Ausnahmen. § 11 Abs 1 StVfG sagt ‚öffentliche Apotheke‘: Lesart richtig. **§ 30a Abs 1 Z 39 ASVG:** am Stand 31. 12. 2023 gab es keine Z 39; sie kam gleichzeitig mit § 7 Abs 1b (1. 1. 2024) und betrifft parallel importierte Heilmittel. ‚Sicher falsch‘ lässt sich nicht zeigen; keine Fehlerseite, die Spannung genügt (Datum ergänzen). Vorrang: B13. Anschluss an § 27: B2, B16.
4. **§§ 8, 8a:** Voraussetzungen, Fiktion, Schweigepflicht und Apotheke stimmen; Ärzte als Abgebende B3.
5. **§§ 9, 10, 15, 16, 22, 23:** Zuständigkeiten stimmen; keine Funktion ohne jeden Rechtsgehalt, `meldefrist` und `kripoBerichtAnRegister` sind sehr dünn.
6. **§ 14:** stimmt samt Abs 3 und Anschluss an § 11 und § 35.
7. **§§ 17 bis 21:** B8, B9, B15. Keine Angaben, die zur Herstellung dienen könnten.
8. **§§ 24 bis 24c:** Löschung und Auskunft sind Paket 2; B12, B22; Widerspruch Satz 3/5 richtig geführt.
9. **Verweise:** GewO § 94 Z 10 und 32, ApothekenG § 36 Abs 2, GTelG § 6 und § 27 Abs 10 stimmen. § 27 Abs 12 GTelG ist im geltenden Text aufgehoben (BGBl I 105/2024); § 8a Abs 1d verweist statisch auf die Fassung BGBl I 206/2022, daher kein Befund. ASVG siehe 3, § 44 SMG B9. Chemikaliengesetz nicht abgerufen.
10. **Fragen:** B19.
11. **Überschneidungen:** keine zwei Antworten auf dieselbe Frage mit `SMG/Suchtgift`, `Gesundheit`, `Ruecktritt`, `Faelle/JointAmSchulhof`. Widerspruch innerhalb des Pakets: B2, B11.
12. **Nicht modelliert / Judikatur:** Kein gelesener Treffer kehrt ein Ergebnis um; VwGH Ro 2024/11/0015 stützt B3.
13. **Ergebnistypen:** B1, B10, B13, B15, B20. Tote Parameter: keine gefunden. Unbestimmte Begriffe als `Bool` (‚hinreichend vertraut‘, ‚qualifiziert‘, ‚benötigt‘) wären Kandidaten für `Wertung`.
14. **@key:** an den Stellen wird gerechnet, außer `p24a/abs2a/satz1` nur zur Hälfte (B12); die Aufzählungstypen in `Register` sind reine Inhaltslisten.
15. Siehe Tabelle unten.
16. **Widersprüche zu anderen Modulen:** zu StPO, StGB, StVG §§ 68a, 102a, AMG und ApothekenG nicht systematisch geprüft. Keine veröffentlichten Ergebnisse gegenüber `main` geändert (nur neue Dateien und Liste der Importe).
17. Siehe ‚Werkzeuge‘.
18. Siehe ‚Werkzeuge‘.

## Rechtsprechung

| Entscheidung | Einordnung im Paket | passt? |
|---|---|---|
| OGH 13Os102/02, RS0117221 | frühere Fassung von § 8, Anwendung nur in ärztlicher Behandlung | passt (Volltext des Rechtssatzes) |
| OGH 15Os21/15z, 11Os75/17i, RS0129963 | Zeitpunkt der Gewinnung, nicht Einordnung der Stoffe | passt (Volltext des Rechtssatzes) |
| OGH 14Os151/04 | Zierpflanzen-Einwand an den Feststellungen gescheitert, Verkauf | passt (Entscheidungstext) |
| OGH 15Os7/13p | Stecklinge, Feststellung nicht ausreichend begründet | nicht nachgeprüft |
| VfGH E1435/2023 | legt § 8a nicht aus | nicht nachgeprüft |
| LVwG Vorarlberg LVwG-2-2/2026-R10 | Reise mit Cannabiskraut, hängt an der Verordnung | nicht nachgeprüft |

Nachgeholt (Rechtssätze je Norm, VwGH und VfGH, §§ 5, 6, 6a, 7, 8, 8a, 14, 21): VfGH überall 0; VwGH 0 zu §§ 6a, 8a, 14, 21. Treffer: VwGH 2005/11/0063 (zu §§ 5, 6 Abs 5 und 7: Aufzeichnungspflichten; keine direkte Abgabe an Ärzte durch bewilligte Hersteller) und VwGH Ro 2024/11/0015 (zu § 7 Abs 1: Vignetten auch für den ärztlichen Vorrat; zu § 8: Verschreiben und Anwenden durch Wohnsitzärzte). Beide fehlen im Paket.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## RIS-Schreibfehler (nur genannt)

§ 7 Abs 1b ‚Z 39ASVG‘; § 23 Abs 4 Z 1 ‚Abs. 1 und.‘; § 23 Abs 3 Z 1 doppelte Nennung; § 44 Abs 2 Z 7 ‚Abhangs‘.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation. Stichtage nur stichprobenweise an alten Fassungen (§§ 2, 5, 6, 7, 8, 8a, 9, 14, 15, 24b, 30a ASVG, 44), nicht je Regel. §§ 49, 50 SMG und Art. 10 nicht gelesen. OLG-Treffer nicht gelesen. EU-Verordnungen und die Suchtgift- und Psychotropenverordnung nicht gelesen. Abrufe: 24 zur Rechtsprechung, dazu rund 25 Gesetzesfassungen für Stichtage und Verweise (mit 3 Sekunden Pause); die Obergrenze von 25 zusätzlichen Abrufen ist damit insgesamt überschritten.

## Zahl je Klasse

Klasse 1: 8 (B1 bis B8). Klasse 2: 7 (B9 bis B15). Klasse 3: 2 (B16, B17). Klasse 4: 5 (B18 bis B22). **Urteil: nicht reif.**

## Erledigung

Alle 22 Befunde am Normtext nachgeprüft; alle tragen und sind bearbeitet. Gelesen wurden dazu VwGH Ro 2024/11/0015 und 2005/11/0063, OGH 15Os7/13p,
VfGH E1435/2023, LVwG-2-2/2026-R10, § 44 SMG vor und nach der Neufassung, BGBl. I Nr. 144/2015 und 821 BlgNR XXV. GP.

| Befund | Erledigung |
|---|---|
| 1 | `verschwiegen`: `verpflichtet` oder `paragraf8aRegelt`, nie ‚nein‘ |
| 2 | `befugnis`: Erzeugen und Verarbeiten der AGES ‚nicht geregelt‘; `smgAgesAnbauUndErzeugung` verbindet das mit `anbau` |
| 3 | `Person.arzt`, `zahnarzt`, `tierarzt`, `krankenanstalt`; Abgabe durch Ärzte und Notarztdienste nach § 8, sonst ‚nicht geregelt‘ |
| 4 | `Abgabe.zweck`; anderer Zweck verboten (Sterbeverfügungspräparat: offen) |
| 5 | `Abgabe.bewilligt` beim Gewerbetreibenden |
| 6 | Hersteller: Zweck der Herstellung und ‚benötigt‘ sind Voraussetzungen |
| 7 | `bewilligungNichtAusgeschlossen` mit ‚zum Großhandel berechtigt‘ und Stichtag |
| 8 | `befugt`: Auskünfte und Unterlagen nur, soweit erforderlich; `euUnterlagen` eigener Fall |
| 9 | Fund hält (§ 21 bei der Neufassung des § 44 nicht geändert); Spannung und `site/fehler/smg-21-abs-1-verweis-44-abs-2.md`; das Modell folgt dem Wortlaut |
| 10 | `einordnen`: Mohnstroh und Cannabispflanze unterliegen |
| 11 | Abgabe an das Pflegeheim an `pflegeRegel` angeschlossen, `offen` wird durchgereicht |
| 12 | `verfuegungMelden` |
| 13 | Patient mit anderem Zweck: `offen`, beide Lesarten genannt; `vorschriftswidrig` dann ohne Antwort |
| 14 | `Antrag.bundesmittelVerfuegbar` |
| 15 | `verfuegen`: `nurMitZustimmung` oder `vonAbs4NichtBeschraenkt` |
| 16 | `tatAus` baut die `Suchtgift.Tat` aus der Lage; `smgErlaubtNichtStrafbar` geht von `darf = erlaubt` aus. `smgAbtretungsberichtNurMitteilung` bleibt (nicht in der Modultabelle) |
| 17 | Stichtage je mit Vortag und Tag selbst |
| 18 | Stände in `Geltung`, Code und Bericht angeglichen (§ 9 und § 15 Abs 2, 4 bis 6 wo wortgleich ab 1998); `fiktion` und `bewilligungNichtAusgeschlossen` mit Stichtag |
| 19 | Drei Antworten ergänzt, je ein Satz dazu |
| 20 | `zulaessig`: ‚von § 8 nicht ausgeschlossen‘ statt ja; VwGH in den Köpfen von §§ 7 und 8 |
| 21 | `Absatz44` mit `abs4a` und Beispiel |
| 22 | Lesart zu den drei Monaten benannt, `letztesRezept` optional, `unterbrochenBis` erklärt |

Dazu: Zusatzfrage 3 (§ 30a Abs 1 Z 39 ASVG): Datum 1. 1. 2024 in der Spannung, keine Fehlerseite.

**Über die Befunde hinaus:** `Sicherung.Traeger.arzt` (Ärzte sind nach VwGH Ro 2024/11/0015 an § 9 Abs 1 gebunden; mit `sonstige` hätten sie keine
Sicherungspflicht gehabt). `cannabisAnbauStraftatbestand` (§ 27 Abs 1 Z 2) für die Antwort zur Hanfpflanze (B19).

**Umkehrschluss, alle Funktionen durchgesehen.** Geändert: `verschwiegen`, `verfuegen`, `zulaessig`, `abgabe`, `erzeugnisInverkehr` (nur ‚nach Z 2
verboten‘ oder nicht), `bewilligungNichtAusgeschlossen`, `emailErlaubt` (‚nicht nach Abs 1d‘), `befugnis` für die AGES. Bewusst gelassen:
`Stoff.suchtgift`, `psychotrop`, `beschraenktWieSuchtgift` (abschließende Begriffsbestimmungen), `einordnen`, `zweckZulaessig` („nur für“), `befugnis`
im Übrigen („nur gestattet“), `pflege`, `anbau`, `tochterZulaessig` (der Text gestattet oder verbietet), `arztmeldung` und `dauerverschreibungNoetig`
(‚keine Pflicht nach diesem Satz‘), `vidiert` (die Fiktion braucht ihre Voraussetzungen), `dsgvoRechtAusgeschlossen` (Frage ist der Ausschluss durch
Abs 6), Meldepflichten der §§ 24a bis 24c, `sicherungspflicht`, `befugt`, `genannt`, `sicherzustellen`, `regel273` und `regel111` (leere Liste: nicht
genannt), `bestaetigen` (hat `nichtErfasst`).

**Offen.**

* § 6 Abs 1 Z 1: Ob die Schranke für das Detailgeschäft nur bei Suchtgiften gilt (‚sofern es sich um Suchtgifte handelt … überdies‘), ist eine zweite
  Lesart, die das Modell nicht führt (es wendet sie immer an).
* `darf` der AGES zum Besitz unterscheidet nicht, ob es das selbst gewonnene Cannabis ist (§ 6a Abs 2).
* §§ 17 bis 22 sind für den Stichtag nicht einzeln mit der Stammfassung verglichen.
* `verify/zitate_gate.py` meldet Fehlzitate in `OeZG/Offenhaltezeiten.lean`; die Datei ist gegenüber `main` unverändert.

Mutation: siehe Paketbericht.

## Gate

Volles Gate am 23. Dezember 2026 auf `57b6d3ac3`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist. Der erste Lauf auf `0b6a553fc` war nur bei den Zitaten rot: `OeZG/Offenhaltezeiten.lean` enthielt zehn Zitate ohne Quelle oder in falschen Anführungszeichen; das ist behoben.
