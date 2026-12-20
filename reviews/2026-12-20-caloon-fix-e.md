# Fix caloon-Gruppe E (#1188, #1189, #1192, #1196, #1197, #1206)

Bezug: `reviews/2026-12-20-caloon-review-e.md`. Branch `caloon-fix4` (von `caloon-int`, HEAD vorher `ea7ae0bf`), ein Commit je PR. Nicht gepusht, nicht gemergt. Die Befunde stehen je PR in der Reihenfolge des Reviews; „Klasse“ ist die des Reviews.

Gemeinsames Vorgehen: Alle Fristen laufen jetzt über `BAO.Fristen` mit einem Kalender als Eingabe (`AVG.Fristen.Kalender`) und einem Bereich der Jahre, für die der Kalender vollständig ist; außerhalb gibt es kein Datum (kein stilles Ergebnis). `fristendeAvg33` kommt in keinem der acht Module mehr vor.

## #1188 ElAbgG Bahnstrom / Jahresabrechnung

* Klasse 2, falsche `@nicht-modelliert` (abs1, abs3/satz2, abs3/s1/satz1, abs3/satz5, abs3/z1, z2 …): richtiggestellt. Was gerechnet wird, hat jetzt `@key` (an `millicent`, `abrechnung`, `bahnAntragsende`), Nicht-Gerechnetes `@nicht-modelliert` mit eigenem Grund je Stelle. § 5 Abs 2 Satz 3, Abs 6, 7, 8 sind aufgenommen. `stellen.py --streng`: 0 Fehler, 0 Warnungen für `Jahresabrechnung`, `Abgabe`, `Stromgrenze`.
* Klasse 2, Abzug vor der 50-Euro-Grenze als stille Lesart: Die Lesart ist jetzt Eingabe (`AbzugLesart`), im Kopf als Spannung beschrieben und in `Fragen`/`befunde.md` gezeigt. `abzug_lesarten_unterscheiden_sich` zeigt den Grenzfall, `abzugVorGrenzeNieMehr` die Richtung.
* Klasse 2, `abzugCent > brutto` und `jahr ≠ 2026` als `none`: eigener Ergebnistyp `Ausgang` statt `none` (`monateUnvollstaendig`, `saetzeNichtModelliert`, `abzugNichtGeregelt`, `abzugUeberSchuld`); das Jahr ist ein Parameter, die Sätze je Zeitpunkt kommen aus `ElAbgG.Abgabe` (vor Mai 2022 `saetzeNichtModelliert`).
* Klasse 3, `millicent` verdrahtet Sätze neu: nimmt die Sätze aus `ElAbgG.Abgabe` (`satz`, `bahnstromSatz`, `bahnstromVerguetung`), keine Doppelung.
* Klasse 3, `fristAT`/`fristendeAvg33`: ersetzt durch `BAO.Fristen`: `bahnAntragsende` rechnet das Datum des Antragsendes ohne freie Tage, `bahnAntragsendeEffektiv` verschiebt nach § 108 Abs 3 BAO mit dem Kalender als Eingabe.
* Klasse 3, `satzM` irreführend, `bahnstromEinheit` Konstantensatz, `bahn`/`steuerfrage_bahn1/2` spiegeln nur die Definition: Name geklärt (Vergütung), Konstantensatz gestrichen, Fragen auf `bahnVerguetungCent` und `bahnAntragsende` umgestellt (echte Rechnung statt Spiegel).
* Klasse 4, Modultabelle ohne die Hauptsätze: `bahnSatzPlusVerguetung`, `bahnTerminBrauchtVerguetung`, `ohneAbzugLesartGleich`, `abzugVorGrenzeNieMehr`, `abzug_lesarten_unterscheiden_sich`. Die Namen sind projektweit eindeutig (`lesarten_unterscheiden_sich` kam schon sieben Mal vor und heißt jetzt `abzug_lesarten_unterscheiden_sich`).
* Mutationstest: 60 Mutanten, 57 gültig, 51 getötet, 6 überlebt (alle gleichwertig: Faktorentausch, `range' 1 13`, Tag 0 im Beispielkalender); Endstand im Modulkopf.

## #1189 BAO/KommStG/FLAG Termine und Lohnabgaben

* Klasse 1, `steuerSelbstberechnung2026` ohne Jahresparameter und zwei widersprüchliche Modelle (Abrunden im Grundmodul): `Lohnabgaben.steuerSelbstberechnet jahr basis` hat den Jahresparameter (rechnet ab 2012, davor `none`), die Rundung nach § 204 BAO steht als Spannung mit beiden Sichten im Kopf; `rundung_zwischen_abrundung` begrenzt den Unterschied auf einen Cent. Das Grundmodul bleibt unverändert (siehe „Offen“).
* Klasse 2, nur ein `@key`: `@key` für KommStG § 9, § 11 Abs 1, 2, BAO §§ 204, 210 Abs 3, 108 Abs 3 und FLAG §§ 41, 43; Nicht-Gerechnetes (KommStG § 10 Abs 1, 3–6, § 11 Abs 3–5, FLAG § 41 Abs 1–2, 4 lit a bis e, g bis j) einzeln mit `@nicht-modelliert`. Abs-Bereiche in Schreibweise `abs3-6` nur dort, wo `stellen.py` sie zulässt (`lita-litd` nicht). `stellen.py --streng`: 108/108 Absätze, 223/223 Sätze, 0 Fehler.
* Klasse 2, `gueltig` mit `2025 ≤ jahr` ohne Textgrundlage, kein Bezugsmonat vor der Zahlung: Die Gültigkeit prüft nur noch Kalendertage und das Jahr 2000 (Beginn der Tageszählung); Vorschüsse (Bezugsmonat nach dem Zahltag) sind zulässig und im Docstring begründet (Steuerschuld im Monat der Zahlung, § 11 Abs 1 Satz 1).
* Klasse 3, `nachDauer`: Der Freibetrag vor oder nach der Zerlegung ist jetzt Eingabe (`Freibetragslesart`) mit Spannung im Kopf; `freibetragslesarten_beispiel` zeigt den Unterschied.
* Klasse 3, `erhaltung` (`Nat.mul_add`), `keineFristBeiFehler`, `laufendGleich` schwach: `erhaltung` gestrichen und durch `zerlegung_summe_gleich_unternehmen` ersetzt; `laufendGleich` (Termine bei laufenden Bezügen gleich) und `nur_db_fenster` mit Gegenbeispiel (`nur_db_fenster_beispiel`) sagen mehr als die Definition, `keineFristBeiFehler` bleibt als Satz über ungültige Eingaben.
* Klasse 3, `effektiv` nutzt `fristendeAvg33` statt `BAO.Fristen`: `BAO.Fristen.fristEnde k (.tage 0)` mit Kalender und Kalenderbereich als Eingabe.
* Klasse 3, Namespaces fremder Module erweitert: Die Rechnung steht in `BAO.Lohntermine`, `BAO.Lohnabgaben`, `BAO.Abgabentermine`; `KommStG.Kommunalsteuer` und `FLAG.Dienstgeberbeitrag` werden nicht mehr erweitert (nur gelesen).
* Mutationstest: 191 Mutanten, 175 gültig, 157 getötet, 18 überlebt (gleichwertig oder private Testdaten); Endstand im Kopf.

## #1192 BAO/RKSV/BarUV Aufbewahrung und Kassen

* Klasse 1, `eintragung` (Monat und 15 Tage): `eintragungsende` rechnet kalendergenau — letzter Tag des Zeitraums, plus ein Monat (Klemmregel), plus 15 Tage. April 30. 4. → 14. Juni, Februar 2026 → 12. April, Februar 2028 → 13. April; `eintragungsende_grenzfaelle` und `eintragungsfrist_laenge` (43 bis 46 Tage). `eintragungsendeEffektiv` verschiebt nach § 108 Abs 3 BAO (Annahme im Kopf). Das Jahr 2026 ist weg: Jahre vor 2012 geben `fassungNichtGeprueft`.
* Klasse 2, nur ein `@key`: Alle zitierten und gerechneten Stellen haben `@key` (BAO §§ 131, 131b, 132, 132a; UGB § 212; UStG § 18 Abs 10–12; BarUV §§ 1–6, 9; RKSV § 7; FinStrG §§ 49d, 51a); der Rest steht als `@nicht-modelliert`. §§ 323 BAO, 28 UStG sind wegen ihrer Größe nur im Text zitiert (siehe „Offen“). `stellen.py --streng`: 66/66 Absätze, 174/174 Sätze, 0 Fehler.
* Klasse 2, `plattform` Strafrahmen mit `some 0`: eigener Typ (`Pruefung`, `strafrahmenPlattform` mit `Schuld`): Vorsatz und grobe Fahrlässigkeit haben die Obergrenzen 50 000 und 25 000 Euro, sonst „keine Strafe“ statt `some 0`; `verfaelschung` (ASCII statt `verfälschung`) ebenso.
* Klasse 2, `erstmalig` mit festem Jahr, Quartalsende ungeprüft: `Zeitraum` (Monat 1–12, Quartal 1–4), Jahr ist Eingabe, Zeiträume außerhalb sind `eingabeUnmoeglich`; die Schwellen 15 000 / 7 500 / 45 000 Euro und der Beginn „viertfolgender Monat“ sind abgeglichen (BarUV, RKSV: Text im Zwischenspeicher nachgeholt).
* Klasse 2, `erleichterung` und `onlineKassenausnahme` mit `Bool`: eigener Typ `Hinreichend` (`erfuellt` / `nichtGeregelt`); `false` heißt nicht „keine Ausnahme“. Die Fragen `steuerfrage_onlineKassenausnahme1/2` sind angepasst, beide stehen in `befunde.md`.
* Klasse 3, `aenderung` als harte Bedingung: Sollvorschrift, `aenderungSollErfuellt` mit `datentraeger_verschaerft`.
* Klasse 3, `status` mit einem `Option Bool` für „Verfahren“: `Verfahren {bao, ugb : Wertung}` mit den beiden Voraussetzungen (BAO: Abgabenverfahren mit Parteistellung, UGB: jedes Verfahren); `verfahren_haelt_baoBezug`, `ugbVerfahren_haelt_keinenBaoBezug`.
* Klasse 3, Fristbeginn Grundstück / WGG (stille Lesart): `Bezug.grundstueck`/`wggSonderfall` tragen das Fristbeginnjahr als Eingabe (`Option Nat`); `grundstueck_ohneFristbeginn_offen`.
* Klasse 3, `plattform` doppelt `UStG.Aufzeichnung`: wiederverwendet (`aufbewahrungBisPlattform`, `uebermittlungBis`, `vorlageOhneAufforderung`); `systemeingriffSubsidiaritaet`/`ohneExport` durch `verfahren_haelt_plattform` und `protokoll_braucht_export_ab_2017` ersetzt.
* Klasse 4, fremde Namespaces und Umlaut: ein Namespace, ASCII-Namen.
* Mutationstest: Endstand im Kopf.

## #1196 BAO/AbgEO Erhebung und Nachweise

* Klasse 2, `bescheide` mit stiller Nat-Subtraktion: Die Verteilung steht explizit (`min`/Subtraktion mit Begründung im Docstring); `Erloes {keiner, netto}` statt `none` für „kein Verkauf“; `erloes_wird_vollstaendig_verteilt`. Der Verzicht nach § 26 Abs 6 ist als `@nicht-modelliert` ausgewiesen.
* Klasse 2, `anmeldungEntbehrlich` als Umkehrschluss: `Entbehrlich` mit `anmeldungKannUnterbleiben`; `anmeldung_nur_mit_verrechnungsweisung`; `false` heißt nicht „nicht entbehrlich“.
* Klasse 2, keine `@key`/`@nicht-modelliert` für GebG, AbgEO, DBA-VO: `@key` für BAO § 238, AbgEO § 26 Abs 5, § 51 Abs 1–2, DBA-EntlastungsVO §§ 2–4; Rest `@nicht-modelliert`. GebG §§ 33/37 nur im Text zitiert (zu groß für Tags, siehe „Offen“). `stellen.py --streng`: 19/19 Absätze, 43/43 Sätze, 0 Fehler.
* Klasse 3, `dokumentation` mit „kann“-Vorschriften: `Dokumentation {genuegt, unvollstaendig, nichtGeregelt}`; `unvollstaendig_nur_bei_gesellschaft`, `dokumentation_ohne_bescheinigung_nur_bis_10000`, `ohne_firmenanschrift_luecken`, `bescheinigung_genuegt_jeder_hoehe`, `anteil_ueber_10000_braucht_bescheinigung`.
* Klasse 3, `transparent`: umbenannt in `personengesellschaftNachweise` (Nachweisstand, `Substanz`), die stille `!ps.isEmpty` ist weg.
* Klasse 3, `einhebungUntergrenze` doppelt `einhebung_nie_vor_festsetzung`: gestrichen; `konsensNichtVorFestsetzung` verweist auf `BAO.Verjaehrung`.
* Klasse 3, VwGH 96/16/0165 getragen vom Satz nicht: Das Zitat und der zweite VwGH-Verweis sind aus „Rechtsprechung“ entfernt (kein tragender Satz).
* Klasse 3, `dokumentiert` mit Fassung: nur 2026–2027 (`dokumentiert_nur_2026_2027`), davon abweichend `andereFassung`.
* Fragen `steuerfrage_konsens1/2` verweisen auf den neuen Namespace, `steuerfrage_konsens2` steht in `befunde.md`.
* Mutationstest: Endstand im Kopf.

## #1197 Bier-, Versicherungs-, Werbe- und Digitalsteuer

* Klasse 2, `differenz` mit `none` für drei Dinge: `Ausgang` (`betragHc`, `mangel (List Mangel)`, `eingabeUnstimmig`, `kalenderOffen`). Mängel: Ausland ohne Bestätigung, kein volles Jahr, kein Nachweis, Frist versäumt, Unterlagen. `betrag_nur_wenn_voraussetzungen`, `mangel_leer_gdw`, `fristversaeumt_ist_mangel`. Lizenzbier über der Lizenzmenge ist `eingabeUnstimmig` (Eingabe, nicht Recht).
* Klasse 2, nur ein `@key`: `@key` für BierStG § 3 Abs 7 Satz 1, 2, Abs 8, VersStG § 8 Abs 1a, WerbeAbgG § 4 Abs 1, 4 Satz 1, DiStG § 3 Abs 1 Satz 2, § 5 Abs 1; alles andere dieser Paragraphen einzeln `@nicht-modelliert`. Die Quelle von `externe` ist jetzt DiStG § 3 Abs 1 Satz 2 (nicht § 2). `stellen.py --streng`: 42/42 Absätze, 73/73 Sätze, 0 Fehler.
* Klasse 3, `voraus` rundet still kaufmännisch gegen `VersStG.Steuerschuld.sondervorauszahlung` (abgeschnitten): Die Rundung ist Eingabe (`Rundung`), beide Sichten stehen im Code (`zwoelftel`), `abgeschnitten_wie_steuerschuld` beweist, dass die abschneidende Lesart genau das Grundmodul ist, `rundungsspannung` (1206 Cent: 101 gegen 100), `zwoelftel_hoechstens_ein_cent`. Das Grundmodul bleibt unverändert. `negativ` bleibt ein eigener Ausgang. `entfaellt` ASCII.
* Klasse 3, `antragsende` und `faellig` ohne Anbindung: `antragsende` ist Teil von `differenz` (mit Antragsdatum); `faellig` nimmt Kalender und Jahre; `exakt` (`omega` über Division) ist durch `entfall_bei_novemberzahlung` und `betrag_nur_mit_zwoelf_monaten` ersetzt. Das Jahr 2026 ist weg; Fassungsgrenzen sind benannte Werte (`ersteGepruefteFassung` 2012, `neueFassungAb` 2027, ab dann `andereFassung`).
* Klasse 3, `zahlung` mit Freigrenzen-Lesart und festem Jahr: `Lesart` (Freigrenze oder Freibetrag) ist Eingabe, `lesarten_nur_an_der_grenze`, `unter_grenze_nur_klassisch`; das Jahr ist Parameter, Fassungen ab 2020 (`ersteFassung`); Kalender und Jahre sind Eingabe.
* Klasse 3, `externe` mit `none` für uneinig: `Vorleistungen {einig, uneins}`, `externe_uneins_nur_bei_verschiedenen_lesarten`.
* Klasse 4, vier Gebiete in einer Datei: bleibt eine Datei (drei Namespaces `BAO.Biererstattung`, `BAO.Versicherungstermin`, `BAO.Werbungstermine`; ein Teilen wäre eine Strukturänderung außerhalb des Fix); `Sonder.entfällt` → `entfaellt`.
* Fragen `steuerfrage_zahlung1/2` auf die neue Signatur umgestellt (beide in `befunde.md`).
* Mutationstest: Endstand im Kopf.

## #1206 BAO Entrichtung, Verspätungszuschlag, Anspruchszinsen

* Klasse 2, `zinsen` ohne ESt/KSt-Voraussetzung: `Abgabenart`; jede andere Abgabe gibt `nichtEStKSt`. `zinsen_nur_est_kst`.
* Klasse 2, falsches `@nicht-modelliert 10003940/p205/abs1`: `@key` für § 205 Abs 1 Satz 1, Abs 2 Satz 1–3, Abs 3 Satz 4, Abs 4, Abs 5 Satz 1; nicht Gerechnetes (Abs 1 Satz 2, lit a bis c, Abs 3 Satz 1–3, 5, 6, Abs 5 Satz 2, Abs 6) einzeln `@nicht-modelliert`; die Bereiche `z2-5`, `abs3-8` sind von `stellen.py` akzeptiert. `stellen.py --streng`: 20/20 Absätze, 46/46 Sätze, 0 Fehler.
* Klasse 2, Bescheid vor dem 1. Oktober liefert still `some 0`: eigener Ausgang `keinZinszeitraum` (`kein_zinszeitraum_vor_oktober`); `Anspruchszinsen` trennt `betragCent`, `nichtFestzusetzen` (unter 50 Euro), `nichtEStKSt`, `satzOffen`, `eingabeUnstimmig`.
* Klasse 3, `zuschlag … (landOderGemeinde : Bool := false)`: `Ebene` (`bund`/`landOderGemeinde`) ohne Voreinstellung; die Grenzen stehen als `rundungsfallAb`/`mindestAbgabe`; `mindestbetrag_bund_ab_50_euro`, `ermessen_nur_ab_mindesthoehe`. `Fragen`: `praxis_Zahlungsfolgen_grenze` angepasst (beide Fragen in `befunde.md`).
* Klasse 3, `gutschriftBasis` mit stiller Kürzung: `Gutschrift {cent, nachforderungStattGutschrift, ueberzahlungOffen}`; `gutschrift_nie_ueber_differenz`. Die Kürzung der Nachforderungsbasis auf null ist als Rechtsfolge von § 205 Abs 3 Satz 4 im Docstring begründet.
* Klasse 3, `anzahlung_nur_bezahlt` zu schwach, `keine_verspaetung`/`keine_nullfestsetzung`/`eingang_bleibt` Entfaltungen: ersetzt durch `unbezahlte_anzahlung_mindert_nicht`, `basis_nie_ueber_differenz`, `ermessen_nur_ab_mindesthoehe`, `respiro_nur_innerhalb_dreier_tage`, `rechtzeitig_nur_bis_zur_frist`, `zinsen_hoechstens_48_monate`, `zinsen_ab_50_euro`.
* Klasse 3, `fristendeAvg33` in `ohneFolge`/`entrichtung`: `respiroEnde` und `entrichtung` rechnen über `BAO.Fristen`; Fristende, das auf einen freien Tag fällt, ist `eingabeUnstimmig`, ein Kalender ohne das Jahr `kalenderOffen`.
* Klasse 4, Kopf ohne Titelzeile: Titelzeile in üblicher Form; Modultabelle mit den neuen Satznamen.
* Mutationstest: Endstand im Kopf.

## Gemeinsame Dateien

`Fragen.lean`: angepasst wurden `steuerfrage_bahn1/2`, `steuerfrage_onlineKassenausnahme1/2`, `steuerfrage_konsens1/2`, `steuerfrage_zahlung1/2`, `praxis_Zahlungsfolgen_grenze` (neue Signaturen, geänderte Texte). `site/befunde.md`: je PR beide Fragen eingetragen. `PLAN.md`: die sechs Einträge neu formuliert. `site/module.md`: durch `tools/module_erzeugen.py` neu erzeugt (nur die Zeilen der acht Module).

Prüfungen: `lake build` je Modul und `AustrianLawLean.Fragen` grün (keine Warnungen); `tools/stellen.py --streng`, `tools/hinweise.py`, `tools/zitate.py` sauber; `tools/module_erzeugen.py --pruefen`, `verify/check_sources.sh` OK; `verify/kernlogik.py` ohne neue Verstöße (1457 Bool-Voreinstellungen und 185 Option-none-Felder wie im Bestand); `verify/option_alle.json` unverändert. Kein Gate, kein Vollbau.

## Offen

1. `KommStG.Kommunalsteuer.steuer` und `FLAG.Dienstgeberbeitrag.beitrag` schneiden Bruchteile eines Cents ab, § 204 Abs 2 mit Abs 1 BAO rundet kaufmännisch. Die neuen Module (#1189) rechnen mit der Rundung nach § 204 und zeigen den Unterschied (höchstens ein Cent); die Grundmodule gehören nicht zur Modulliste und bleiben unverändert. Gleiches bei `VersStG.Steuerschuld.sondervorauszahlung` (#1197). Vorschlag: Rundung als Parameter oder Anpassung nach Entscheidung.
2. KommStG § 9 ist ab 2012 gerechnet (Wortlaut der RIS-Fassungen vom 1. 6. 2011 und 20. 12. 2026 gleich); die Zwischenfassungen wurden nicht einzeln abgerufen. VersStG § 8 Abs 1a ist ab 2012 gerechnet (Vorhandensein in den Fassungen 2012, 2020, 2024 geprüft, Wortlaut dazwischen nicht Wort für Wort).
3. SKZG Anlage I war im Zwischenspeicher nicht auswertbar; die Sätze aus `ElAbgG.Abgabe` wurden gegen den Wortlaut der Paragraphen geprüft.
4. Es ist angenommen (nicht entschieden), dass § 108 Abs 3 BAO das Fristende der Antragsfrist (§ 5 Abs 8 ElAbgG, § 3 Abs 7 Satz 2 BierStG, § 131 Abs 1 Z 2 lit a BAO) auf den nächsten freien Tag verschiebt; das steht jeweils im Kopf als Annahme.
5. §§ 323 BAO und 28 UStG sowie §§ 33/37 GebG sind nur im Text zitiert, nicht mit Tags erfasst: Jeder Tag an einem Paragraphen verlangt die vollständige Zuordnung aller seiner Sätze im Repository, und diese Paragraphen haben mehrere hundert Sätze. Entscheidung offen, ob ein eigenes Paket sie erfasst.
6. Der Fristbeginn nach § 18 Abs 10 UStG ist Eingabe (Lesart), weil die Vorschrift keinen Beginn nennt; das Bezugsjahr ist ungeklärt, solange der Aufrufer nichts wählt.
7. Der Wortlaut von BAO § 131 Abs 1 Z 2 lit a vor 2012 wurde nicht geprüft (`fassungNichtGeprueft`).
8. Die Kalender-Hilfen (`Kalenderbereich` in #1189, `Kalenderjahre` in #1197 und ein Jahr in #1206) sind je Modul dasselbe Muster; sie in `BAO.Fristen` zusammenzuführen wäre sinnvoll, liegt aber außerhalb der Modulliste (und würde die PRs voneinander abhängig machen).
9. Die Fassungsgrenzen 2012 (VersStG § 8 Abs 1a, KommStG § 9, BAO § 131) und 2020 (WerbeAbgG § 4, DiStG) sind benannte Werte; sie sind aus den RIS-Fassungen abgeleitet und nur bei Änderung des Wortlauts zu prüfen.

## Nicht geprüft

* Die Rechtssatztexte zu VwGH Ra 2025/15/0042 (#1206) liegen nicht offline vor und wurden nicht gelesen; die Aussage dazu im Kopf ist deshalb allgemein gehalten.
* BarUV §§ 1–6, 9 und RKSV § 7 wurden mit dem Text im Zwischenspeicher abgeglichen (BarUV § 6 enthält Bildmarker von RIS; das Zitat im Kopf von #1192 ist deshalb zweigeteilt). Die Fassung der BarUV vor 2016 ist nicht geprüft.
* Kein Gate, kein Vollbau, keine Seitenerzeugung (`site/` wurde nur in `befunde.md` und `module.md` verändert).
* Die Mutationsläufe sind je Modul mit `-j 1` gelaufen; Mutanten mit gleichwertigem Verhalten (Faktorentausch, Monus am Rand) sind im Kopf je Modul ausgewiesen, nicht getötet.
