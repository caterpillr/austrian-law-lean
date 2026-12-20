# Review Gruppe d (caloon, EStG): #1194, #1195, #1198, #1209

Geprüft auf den lokalen Branches `pr-<N>` (der Integrationszweig im Worktree enthält die PRs nicht; Stand von `caloon-int` = 2035ac20, ohne die vier Module). Texte nur offline (`tools/saetze.py`, `.ris-cache` des Hauptcheckouts). Kein Build, kein Gate, keine RIS-Abfragen.

Allgemein vorab:
- Im Zwischenspeicher liegen nur EStG (GF 17.12.2026) und KryptowährungsVO § 2 vor. Es fehlen alle Verordnungstexte (GrundanteilV, KmGV, RGV, SachbezugswerteV, PKW-AngemessenheitsVO, SteuerreportingVO, Krypto-MPfG, Krypto-MPfG-VO, 109a-VO) sowie die EStG-Altfassung NOR40274822 (§ 4 Abs 4 Z 8 idF 30.6.2026). Alle Zahlen aus diesen Texten sind „nicht geprüft“ (siehe Schlussabschnitt).
- Namens- und Namespace-Kollisionen: keine. Die Modultabellen-Namen (`abzug, grundfall, rueckzahlungJahr`, `firmenwert, rest, neuPkw`, `imZweifel, mengen, anfrage`, `pauschale_obergrenze, lizenz_melden`) kommen weder in main noch zwischen den vier PRs doppelt vor.
- Alle vier PRs fügen in `PLAN.md` eine Überschrift „## Steuerrecht – …“ hinzu (#1194, #1195, #1198 gleichlautend „offene Prüfungen der Modellgrenzen“, #1209 „weitere Modellgrenzen“). Bei der Union entstehen dreifache gleiche Überschriften. Das ist Sache des Hauptagenten.
- In `site/befunde.md` steht bei #1194, #1195 und #1198 nur die erste von zwei Prüffragen (PR-Text und `Fragen.lean` nennen je zwei). #1209 hat beide.

---

## #1194 Einkünfte, Bewirtung und Vermietung (GrundanteilV)

Datei: `AustrianLawLean/EStG/EinkuenfteUndVermietung.lean` (Zeilen aus `pr-1194`).

Gegen den Gesetzestext geprüft und in Ordnung: § 20 Abs 1 Z 3 Satz 3 (Hälfte) und § 124b Z 354 (75 % für Aufwendungen nach dem 30.6.2020 und vor dem 1.1.2021), in `abzug` richtig umgesetzt (Viertelcent: 2 je Cent = 50 %, 3 = 75 %). § 19 Abs 2 Satz 3 (nur Teilstrich 1 und 2), § 19 Abs 1 Z 2 (Teilstriche 1 bis 4) und § 124b Z 399 Satz 1 bis 3 stimmen zu `rueckzahlungJahr`. Die LVO § 2 Abs 2 (3 und 5 Jahre, Satz 4) und Abs 3 (Anlaufzeitraum gilt nicht für Gebäude) passen zu `beurteile`. § 124b Z 399 Satz 3 ist als „kann“ mit `.moeglich`/`.auslegungOffen` ehrlich geführt.

**Klasse 1:** keine belegbaren.

**Klasse 2:**
- `:194` (`grundProzent`) und `:30–32` (`@nicht-modelliert` zu `20009521/p2/abs2/satz1`, `abs3`, `abs4`). Die Funktion liefert für jede Eingabe 20, 30 oder 40 und kennt keinen Ausgang „nicht geregelt“. Sie ordnet „mehr als 10 Einheiten ⇒ 30 %“ auch Gemeinden unter 100 000 Einwohnern mit Preis ab 400 Euro zu. Abs 3 und Abs 4 der GrundanteilV sind als „nicht modelliert“ ausgeklammert, mit einer Begründung („müssen vorab festgestellt sein“), die für Abs 3 und Abs 4 nicht trägt. Der Verordnungstext liegt offline nicht vor. Das ist gegen den Text der GrundanteilV §§ 2 und 3 zu prüfen. Wenn Abs 2 bis 4 weitere Fälle regeln (andere Stufen, andere Schwellen), sind 30 und 40 für diese Fälle falsch. Ohne Prüfung kein Merge der Zahlen.
- `:214–215` (`pauschale`). Die Schwelle „Abweichung ab 50 % des Pauschalwerts ist offenkundig erheblich“ (`2*(t-b+(b-t)) ≥ b`) ist fest eingebaut. § 16 Abs 1 Z 8 lit d Satz 3 sagt nur „offenkundig erheblich“. Steht die 50 %-Grenze nicht in GrundanteilV § 3, ist das eine stille Wahl. Dann gehört die Erheblichkeit als `Wertung` oder als Eingabe in die Signatur. Die Hilfsform `t-b+(b-t)` (Nat-Subtraktion beider Richtungen) ist ein verschleierter Betrag der Differenz, aber korrekt.
- `:169–171` (`horizont`). Untergrenze `beginnZeitraum < 2000 → none` und die Zahlen 25/28 für 2000–2023 sind aus dem offline verfügbaren Text nicht belegt. § 8 Abs 3 Satz 1 setzt als Stichtag den 14.11.1997. Der Wert 25/28 steht im Cache nur in § 2 Abs 4 Satz 3 (Z 3). Das Jahr 2000 ist unerklärt. Die Altfassung von § 2 Abs 3 ist nicht im Zwischenspeicher; „nicht geprüft“.
- `:37, :147, :167` (und PR-Text): Zitat „LVO § 8 Abs. 4“. § 8 kennt im geltenden Text nur Abs 1 bis 3. Die Übergangsregel für Gebäudeüberlassungen mit absehbarem Zeitraum nach dem 31.12.2023 steht in § 8 Abs 3 Satz 3 (Z 3 in Satz 4). Falsches Zitat in Modulkopf, Docstring und PR-Text.
- `:68–74` (`abzug`) hat keine Eingabe „Geschäftsfreunde“. Die Beschränkung auf Bewirtung von Geschäftsfreunden steht nur in der Prosa (`Keine Aussage über ... Mitarbeiteressen`). Ruft man `abzug` für anderes auf, liefert es einen Betrag. Der Datumsbereich 2020 bis 2026 ist als Modellgrenze markiert, in Ordnung.
- `:153` (`beurteile`): `0` als Platzhalter für „unbekannt“ (`beginn = 0 ∨ kosten = 0 ∨ jahr = 0 → datenFehlen`). Ehrlicher wäre `Option Nat`. Außerdem wird Satz 4 des § 2 Abs 2 (Anlaufzeitraum darf nicht angenommen werden, wenn Beendigung vor Gesamtgewinn zu erwarten ist) im Zweig `jahr < beginn` (`vorbereitung`) nicht angewendet, nur im Anlauf-Zweig.
- `:115–129` (`rueckzahlungJahr`). `none` steht gleichzeitig für „unmögliche Reihenfolge“ (`anspruch > abfluss`) und für „Altrecht vor 2022 ohne Antrag, nicht modelliert“. Zwei verschiedene Bedeutungen in einem Ausgang; der Docstring erklärt es nur in Prosa.

**Klasse 3:**
- `:59–61` (`Viertelcent`) wird als „Viertelcent“ benannt, nur der Zähler wird geführt; Rundung fehlt (nicht nötig, 75 % und 50 % sind genau). Kein Fehler, aber ein Einmaltyp ohne eigenen Satz.
- `:76–79` (`grundfall`) beweist nur die Entfaltung von `abzug d k .ja .ja` für 2021 bis 2026. Für den Fall 2020 (Juli bis Dezember: 75 %) gibt es nur das `example`. Es fehlt ein Satz, dass `.nein` oder `.offen` zu `some ⟨0⟩` oder `none` führt (steht nur als Beispiel).
- `:217` (`nachweisGehtVor`) ist ein reiner Entfaltungssatz.
- `GrundanteilV`-Pauschale und das bestehende Modul `EStG/Vermietung.lean` (dort fest „40 % Grund und Boden“, Zeilen 29 und 86) sind nicht verknüpft. Es fehlt ein Verweis, dass 40 % dort nur der Grundwert ist und `Grundanteil.pauschale` 20/30 % ersetzen kann. Überschneidung ohne Wiederverwendung.
- `:46–47` im Modulkopf: Das Modul bündelt vier fachlich getrennte Themen (Bewirtung, § 19 Abs 2, LVO, GrundanteilV) in einer Datei mit Namespaces `Bewirtung`, `Einkunftsarten`, `Liebhaberei`, `Grundanteil`. Der Modulkopf nennt nur GrundanteilV § 2 als „Fassung“. Gesetzesstelle der anderen drei Teile steht nur in „Weitere Rechtsgrundlagen“ und in den Kommentaren. Vertretbar, aber unübersichtlich; `@key` gibt es nur für GrundanteilV § 2.

**Klasse 4:**
- `site/module.md`: In der Spalte „Gesetz“ steht „Einkünfte, Bewirtung und Vermietung“ statt der Normen (§ 19, 20, 124b EStG; LVO § 2; GrundanteilV §§ 1 bis 3). Das gilt auch für die Modulköpfe der anderen drei PRs (Spalte ist ein Titel).
- Befundtext `pauschale`: „Modellabweichung“ ist für einen Befund, der eigentlich eine Modellgrenze beschreibt, missverständlich.
- Stand `LVO-10004804.json`: Die `notiz` „nur als Gegenüberstellung zu LRL 2012 Rz 77 zitiert“ bleibt an den Einträgen für § 1, § 2 und § 8 stehen, die das Modul jetzt direkt rechnet.

**Gemeinsame Dateien:** `Fragen.lean` (2 Fragen, `steuerfrage_grundProzent1`, `…2`), `site/befunde.md` (nur Frage 1), `PLAN.md` (nur der erste Befund), `site/module.md` und `AustrianLawLean.lean` sind vollständig. Stand: EStG § 16/19/20/124b, GrundanteilV §§ 1 bis 3 (NOR40180727, …28, …29, passt zum PR-Text), LVO § 1/2/8.

**Urteil #1194:** größerer Fix nötig (GrundanteilV-Stufen und 50 %-Schwelle gegen den Verordnungstext prüfen, `horizont`-Altwerte belegen, Zitat „§ 8 Abs. 4“ korrigieren). Die Teile Bewirtung und § 19 Abs 2 sind in Ordnung.

---

## #1195 Abschreibung, Kilometergeld und Fahrzeugkosten

Datei: `AustrianLawLean/EStG/AnlagenUndFahrzeuge.lean` (Zeilen aus `pr-1195`).

Gegen den EStG-Text geprüft und in Ordnung: § 8 Abs 3 (Firmenwert 15 Jahre, nur Land- und Forstwirtschaft und Gewerbebetrieb), § 8 Abs 6 Z 1 Satz 1 und 2 (acht Jahre; Ausnahme Fahrschule und mindestens 80 % gewerbliche Personenbeförderung; Gesamtnutzungsdauer bei Gebrauchten), § 7 Abs 1a, Abs 2 (Halbjahresregel), § 13 (1 000 Euro, Satz 5), § 124b Z 356 (nach 30.6.2020; vor 2023 ohne UGB-Bindung; Elektrizitätsunternehmen vor 2026; 10 % für Wirtschaftsjahre 2027 bis 2029) und § 26 Z 4 lit b und c (30 Euro, Zwölftel, 17 Euro Nächtigungsgeld).

**Klasse 1:** keine belegbaren. (Zahlen aus KmGV, RGV, SachbezugswerteV und PKW-VO: siehe „Nicht geprüft“.)

**Klasse 2:**
- `:386–390` (`dienstreiseInland`) und `:44, :244` (Befund und Docstring von `jahresCent`: „Arbeitgeberersatz wird gesondert in dienstreiseInland behandelt“). Der Verweis geht ins Leere. `dienstreiseInland` rechnet nur Tagesgeld und Nächtigungsgeld, nicht Kilometergeld. `jahresCent` gibt bei `steuerfreierErsatzCent > 0` einfach `none` (:247). Wie ein Ersatz von Kilometergeld die Pauschale kürzt, wird nirgends gerechnet. Der Befund behauptet mehr, als das Modul leistet (ehrliche Abdeckung).
- `:370–373` (`mitAfA`) und `:247` (`jahresCent`): `none` bedeutet mehrerlei (Kilometergeld nicht zu berechnen, Ausschluss durch § 3 KmGV, Eingabefehler). Insbesondere gibt `mitAfA` `none` zurück, wenn Kilometergeld > 0 und AfA > 0 für dieselben Fahrten zusammentreffen. Ob dann das Kilometergeld oder die AfA wegfällt, bleibt ungesagt; der Docstring „Ergebnis nur Kilometergeld“ passt nicht zu `none` als Rechtsfolge. Unehrlicher Ergebnistyp.
- `:162–168` (`sofort`): Die Grenze richtet sich nach dem Anschaffungsjahr (800 Euro bis 2022, 1 000 Euro ab 2023). Der Docstring sagt das ausdrücklich („nicht dem Zahlungsjahr“). § 124b Z 387 Satz 2 knüpft aber an „Wirtschaftsjahre, die nach dem 31.12.2022 beginnen“ an, und § 13 Satz 3 an „Jahr der Verausgabung“. Der Prüffall `sofort [90000] .ja true false true 2022 2023 2023 = some 0` (900 Euro, 2022 angeschafft, 2023 bezahlt) entscheidet damit stillschweigend eine Auslegungsfrage zugunsten „800 Euro“. Mit dem Wortlaut „Wirtschaftsjahre, die nach 2022 beginnen“ ist auch 1 000 Euro vertretbar. Entweder als Wertung/Spannung führen oder auf `anschaffungsjahr = zahlung` beschränken. Außerdem bleibt die bestehende Funktion `geringwertigesWirtschaftsgut` (`AbsetzungAbnutzung.lean:394`, fest 100 000 Cent) nicht verknüpft; zwei Grenzen im Projekt.
- `:279–285` (`monat`): `co2 : Nat` mit `0` als „Elektrofahrzeug“. Ein fehlender Messwert ist von „0 g/km“ nicht zu unterscheiden. Der Modulkopf sagt „Kein fehlender Messwert als Ersatz“, aber der Typ erzwingt es nicht. `Option Nat` oder eigener Typ nötig.
- `:281`: `141 - 3 * (min erstjahr 2025 - 2020)`: Die Grenze bleibt für Erstzulassungen ab 2025 bei 126 g/km. Das ist eine Annahme zu SachbezugswerteV § 4; nicht belegt (siehe „Nicht geprüft“).
- `:386–390`: `unterkunftGestellt → 0 Nächtigungsgeld` hat im Wortlaut von § 26 Z 4 lit c keine Grundlage (der Text sagt nur „wenn keine höheren Kosten nachgewiesen werden“). Das ist ein Umkehrschluss ohne Textgrundlage; plausibel, aber als Annahme zu kennzeichnen oder als Eingabe zu führen.

**Klasse 3:**
- `:209–210` (`selbstaendig_unabhaengig := rfl`): `selbstaendigCent` wird in `basis` und `angemessen` nie gelesen. Der Satz ist ein `rfl` über einen wirkungslosen Parameter; genau das, was die Hausregeln als leeren Satz ausschließen. Das Feld selbst ist totes Gewicht.
- `:353–357` (`luxustangenteBeiGebrauchtkauf`): Der zweite Teil der Konjunktion `∧ 4000000 < neu` wiederholt die Voraussetzung.
- `:76` (`rest`): `15 * linearJahrCent ak 15 + ak % 15 = ak` ist die vorhandene Summenformel `linear_summe` mit festem Wert; in der Modultabelle als zweiter Kernsatz aufgeführt, trägt aber nichts Eigenes.
- `:232–233` (`nachweis`) ist ein UND aus sechs Bool-Eingaben. Beide „steuerfrage_nachweis“-Fragen in `Fragen.lean` prüfen nur dieses UND (`decide`). Das ist eine Konstanten-/Entfaltungsprüfung, keine Rechtsaussage. Die `@key`-Zuordnung zu Strich 1 bis 5 ist damit dünn, der Inhalt der Aufzeichnung (Datum, Stand, Tageskilometer, Von-bis, Zweck) wird nicht geprüft.
- `:235–238` (`cent`): `km = 0` mit `belegt = false` gibt `none` (nicht `some 0`). Wer einen Pkw nicht nutzt und kein Fahrtenbuch führt, bekommt in `jahresCent` ein `none` statt 0. Wirkt sich über die Do-Notation auf alle Aufrufe aus (`:249–251`).
- `:140–160`: Die `betrag`-Tests nutzen immer 10 000 000 Cent und 30 %; die 10 %-Kappung für 2027 bis 2029 ist nur an `satz` und an einem Betrag getestet. Kein Satz zu „Restbuchwert fällt nie unter 0“.
- Überschneidung: `Kilometer.cent` (:235) hat 50 und 25 Cent je km fest eingebaut. Das bestehende Modul `Arbeitgeberleistungen.lean` (Z. 8, 160) führt die Sätze der Bundesbediensteten ausdrücklich als Parameter. Keine Verknüpfung.

**Klasse 4:**
- `:11`: Die „Auszug“-Zeile im Modulkopf lautet nur „Datum,“; kein Satz, kein Nutzen. Die „Fassung:“-Zeile nennt nur KmGV § 2, das Modul betrifft überwiegend EStG §§ 7, 8, 13, 26.
- `:57`: Tabelle „`firmenwert`, `rest`, `neuPkw`“: vom Titel „Kilometergeld und Fahrzeugkosten“ ist keiner der Kernsätze betroffen.
- Eine einzige Datei bündelt sechs Namespaces (`Sonderdauer`, `AnlagenErgaenzung`, `PkwAngemessenheit`, `Kilometer`, `Sachbezug`, `AnlagenUndFahrzeuge`).
- Fassungsangabe „Fassung 1.1.2026 und 20.12.2026“ (Sachbezug) ist unklar; mehrere „Fassungen“ in einem Kommentar.
- `site/befunde.md`: nur Frage 1 (`steuerfrage_nachweis1`).
- Stand: In `EStG-1988-10004570.json` kommt ein Eintrag „EStG 1988 §20 Abs1 Z2 litb“, Gericht „Vwgh“ mit leerer Liste `gesichtet` hinzu. Zwei VwGH-Entscheidungen (98/14/0165, 2006/15/0169) stehen im Modulkopf als „nur Kontext“; das ist ehrlich, aber der leere Eintrag sollte stimmig sein.

**Gemeinsame Dateien:** `Fragen.lean` (zwei Fragen) und `PLAN.md` stehen; Stand-Dateien für KmGV, RGV § 10, SachbezugswerteV §§ 4 und 8, PKW-AngemessenheitsVO §§ 1 bis 4 sind angelegt. NOR-Nummern konnten offline nicht gegengeprüft werden.

**Urteil #1195:** mergen nach kleinem Fix (Verweis „dienstreiseInland“ korrigieren oder Kilometergeld-Ersatz rechnen; `rfl`-Satz und totes Feld `selbstaendigCent` streichen; Wertung/Spannung für die GWG-Grenze 2022/2023). Die Zahlen der Verordnungen vorher prüfen.

---

## #1198 Kapitalerträge und Kryptomeldungen

Datei: `AustrianLawLean/EStG/KapitalUndKryptomeldung.lean` (Zeilen aus `pr-1198`).

Gegen den Text geprüft und in Ordnung: KryptowährungsVO § 2 Abs 1 bis 3 (gleitender Durchschnitt, Abs 2 gehört nicht in den Pool, Abs 3: im Zweifel zuerst die Mengen nach Abs 2). `imZweifel` setzt das richtig um: zuerst `min pauschal menge`, Rest aus dem Pool über das bestehende `verkauf`. Wiederverwendung von `KryptowaehrungsVO.Anschaffungskosten` (Bestand, verkauf) ist sauber.

**Klasse 1:** keine belegbaren.

**Klasse 2:**
- `:178–181` (`befreiungAbs1`) rechnet nichts: ein UND aus fünf Bool-Eingaben. Dabei sind die Bedingungen („Fristen bis 1. Oktober des Folgejahres“) im Kommentar genannt, aber die Frist wird nicht berechnet, sondern als `nachweisAuslandFristgerecht : Bool` übergeben. Verweise werden gerechnet, nicht nur zitiert: hier wird eine Frist zitiert und als Eingabe weggereicht. Das Modul schreibt dem Vorgang trotzdem einen Namen („Befreiung“) zu.
- `:102–103` (`aufnehmen`): `kestDemGrundeNach || derivatFreiwilligEinbehaltenUndAbgefuehrt`; ein ODER aus zwei Eingaben, ohne Satz und ohne Beispiel. Die zugehörige Quelle (SteuerreportingVO § 2) ist in `stand` und im Modulkopf zitiert, aber die Funktion bildet nicht ab, was der Text verlangt, nur die Bedingung eines Aufnahmeverzeichnisses.
- `:97–100` (`anfrage`): Die Fünfjahresgrenze `heute ≤ jahr + 5` und das Anfragejahr ab 2025 sind aus dem Verordnungstext (nicht offline) übernommen; `keinAnspruch` vermengt „nicht verlangt“, „nicht natürliche Person“, „Schuldner nach § 27 Abs 2 Z 1“ und „Frist abgelaufen“ in einem Ausgang. Der Ausgang sagt nicht, warum (statt eines Gründe-Typs). Unehrlich für eine Rechtsaussage „kein Anspruch“; die Gründe sind zudem unterschiedlich fest (Frist vs. Person).
- `:188–189` (`loeschpruefungAb`): `jahr + 11` ist ohne Quelle in den Texten (Krypto-MPfG § 20 Abs 4, § 39; nicht offline). Docstring sagt „keine automatische Löschung“, aber die Rechnung zeigt nur ein Jahr. „Nicht geprüft“.
- `:54–58` (`fristAT`) dokumentiert „BAO §§ 108 und 210“; im Stand und in der Quellenliste steht nur § 108. § 210 fehlt dort. `fristendeAvg33` ist der AVG-Kalender (gleiche freie Tage), nicht der von § 108 BAO. Der Docstring sagt das, die Quellenliste nicht.
- `:183–184` (`termin`): Frist 31.7. des Folgejahres mit BAO-Verschiebung; Frist und Zeitpunkt nicht gegen den Text geprüft („nicht geprüft“). Dazu kein Beispiel für 2027 ohne Verschiebung.

**Klasse 3:**
- `:82` (`mengen`) `min p m + (m - min p m) = m` ist eine reine Arithmetik-Tautologie. In der Modultabelle steht sie als zweiter Kernsatz. Es fehlt der eigentlich tragende Satz von `imZweifel`: dass die pauschale Menge vor dem Pool verbraucht wird (nur als `example`, nicht als `theorem`), und dass `pauschalAbgang + poolMenge = menge`.
- `:111–112` (`keinLaufendesJahr`) ist ein reiner Entfaltungssatz zu `anfrage`.
- `:131–137` und `:215–223`: Zwei verschiedene `structure Gruppe` (in `Kryptowertmeldung` und `EStG.KapitalUndKryptomeldung`) mit fast gleichen Feldern, statt einmal definiert und wiederverwendet. Dazu gleich benannte `private def`-Hilfen (`g`, `a`, `b`, `gruppe`, `zeile`) in Beispielen.
- `:243` (`passend`): Schwelle `> 5000000` USD-Cent (50 000 USD) für Massenzahlungen ist eine feste Zahl ohne Quelle im Modul (nur im PR-Text „§ 6 Abs 4“). „Nicht geprüft“.
- `:157–176` (`aggregat`/`betrag`): `mehrere` wird über „irgendein Posten hat eine andere Währung als der erste“ bestimmt. Sind alle Posten in USD und `ziel = EUR`, gibt es `none`, obwohl `umgerechnet` vorläge. Das Beispiel `aggregat g "EUR" [b] … = none` hält das fest; unklar, ob rechtlich gewollt.
- Fragen: `steuerfrage_imZweifel2` („Wird eine Veräußerung ohne Menge ausgewertet? Nein“) prüft nur eine Eingabeabweisung, keine Rechtsfrage.

**Klasse 4:**
- Modulkopf nennt als Kernnorm nur KryptowährungsVO § 2; die Funktionen zu Krypto-MPfG §§ 4 bis 46, SteuerreportingVO und BAO haben weder `@key` noch `@nicht-modelliert`. Das Modul ist faktisch drei Module (Anschaffungskosten, Kapitalbericht, Meldung) in einer Datei mit sieben Namespaces. Der Modulkopf behauptet nicht mehr, als gerechnet wird, deckt aber die Meldeteile nicht in der Abdeckungsliste ab.
- Stand `SteuerreportingVO-20012661.json`: Für § 1 und § 2 bleibt die `notiz` „nur geprüft, ob eine Regel zum 31. 12. … besteht …, nicht zitiert“, obwohl das Modul beide jetzt zitiert. Muss angepasst werden.
- `site/befunde.md`: nur Frage 1.
- Bei `intern`: Bezeichner `intern` und `markt` sind sehr kurz für Modultabelle und Prosa.

**Gemeinsame Dateien:** `Fragen.lean` (zwei Fragen), PLAN-Eintrag, Stand-Dateien (Krypto-MPfG 20013064 mit §§ 4, 6, 16 bis 20, 39, 46; Krypto-MPfG-VO 20013076 §§ 1 und 2; SteuerreportingVO § 5; BAO § 108) vorhanden. Keine fremden Server.

**Urteil #1198:** mergen nach kleinem Fix (`befreiungAbs1`/`aufnehmen`/`mengen` entweder rechnen oder streichen bzw. ehrlich als Eingabe ausweisen; `keinAnspruch` mit Gründen; Stand-Notizen SteuerreportingVO anpassen). Der Teil `imZweifel` ist in Ordnung.

---

## #1209 Arbeitsplatzpauschale und § 109a-Mitteilungen

Datei: `AustrianLawLean/EStG/BetrieblicheMeldung.lean` (Zeilen aus `pr-1209`).

Gegen den Text geprüft und in Ordnung: § 124b Z 495 (§ 4 Abs 4 Z 8 i. d. F. BGBl I 62/2026 erstmals für Wirtschaftsjahre nach dem 31.12.2026): `wohnung` liefert für `beginn ≥ 2027` `nurMobiliarPruefen`. § 4 Abs 4 Z 8 Satz 1 und 2 (300 Euro Mobiliar, soweit nicht als Arbeitszimmer berücksichtigt, keine Aufteilung zwischen Werbungskosten und Betriebsausgaben) deckt sich mit der Prosa. Grenzbetrag 13 539 Euro entspricht § 33 Abs 1 (2026). Wiederverwendung von `mitteilungsfrist`, `Erbringer`, `Kennzeichen`, `inhaltVollstaendig` aus `VerrechnungMitteilungenWeitergeltung` (Datei existiert).

**Klasse 1:** keine belegbaren. Die 2026-Werte der Arbeitsplatzpauschale (1 200 Euro, 300 Euro, `10000`/`2500` Cent je Monat) und die 109a-Grenzen (450/900 Euro in 2026, 900/1 800 Euro ab 2027) lassen sich offline nicht gegen den Text prüfen (siehe „Nicht geprüft“).

**Klasse 2:**
- `:125–131` (`meldedaten`): Es gibt keinen positiven Test. Das einzige `example` (`:138`) zeigt `none` (falsches Kennzeichen). Der Rückgabewert (Frist nach `fristendeAvg33`, nominelle Empfängerfrist) wird nie ausgewertet; auch nicht in `Fragen.lean`. Eine Fristberechnung ohne Beispiel kann nicht als gerechnet gelten. Außerdem wird `mitteilungsfrist` (aus § 109b-Modell, Ende Feber/Ende Jänner) für § 3 der 109a-VO wiederverwendet; die Identität beider Fristen ist unbelegt („Kalenderanker wie bei § 109b“ steht nur im Kommentar). Die zweite Komponente (Empfängerfrist ohne Verschiebung, ignoriert `elektronischZumutbar`) ist nicht begründet.
- `:69` (`betriebe`): Aufteilung einer Pauschale auf mehrere Betriebe im Verhältnis der Einnahmen. Eine Textgrundlage dafür ist weder zitiert noch mit `@key` belegt; im EStG-Text § 4 Abs 4 Z 8 steht zur Aufteilung nur Satz 2 (keine Aufteilung zwischen Werbungskosten und Betriebsausgaben). Ob die Pauschale überhaupt je Betrieb gilt oder nur einmal je Steuerpflichtigem, ist nicht gesichert. Stille Wahl (oder erfundener Verteilungsschlüssel); sollte Eingabe oder `Wertung` sein.
- `:74–78` (`mobiliar2026`): Rechtsgrundlage für 2026 (Altfassung NOR40274822 von § 4 Abs 4 Z 8) liegt offline nicht vor. Die Regel „Mobiliar nur bei kleiner Pauschale (andere Einkünfte über 13 539 Euro), Höchstbetrag 300 Euro, nicht als Werbungskosten“ ist daher nicht prüfbar. Der Docstring sagt „Kosten nach Vorprüfung einschließlich Vortrag“; die Eingabe `kosten` ist dadurch ungeprüfte Vorbedingung.
- `:57–63` (`wohnung`): `monate = 0 → .ausgeschlossen` (statt Pauschale 0) und `zimmer → .ausgeschlossen`; beides ohne Textbeleg. Außerdem ist die Grenze `1353900` fest als Literal geschrieben, statt aus `Tarifstellen` (13 539 Euro 2026) wiederverwendet. Gilt nur für 2026; die PR-Anmerkung in `stand/EStG` („nur den Grenzbetrag für 2026“) ist dazu ehrlich.
- `:102–111` (`honorar`): Rückgabe `.offen` ist auf den Mischfall Z 9 mit unklarer Reichweite beschränkt; das ist ehrlich und gut. Dagegen ist `art` nur „irgendein Posten dieser Art mit Betrag ≠ 0“; ob die Grenzen je Art oder summiert gelten, steht als Prosa („alle erfassten Leistungen“), nicht im Typ. „nicht geprüft“ gegen 109a-VO § 1.

**Klasse 3:**
- `:80–85` (`pauschale_obergrenze`): `n ≤ 120000` ist die Obergrenze der eigenen Konstanten (12 mal 10 000). Beweist nur, dass die zwei Konstanten in `wohnung` richtig multipliziert werden; im Wesentlichen eine Entfaltung. Als Kernsatz in der Modultabelle schwach.
- `:134–136` (`lizenz_melden`) trägt (Z 9 nie befreit), gut. Aber `:132` (`honorar … (.lizenz99a,0) = .ausserhalb`) und die Schwelle `limit := 45000 / 90000` stehen ohne Quellenverweis auf `20001654/p1/abs2` im Beispiel.
- `:32–36` (`@nicht-modelliert` für `124b/z1-24` bis `z496-503`): Rund 1 200 Stellen sind mit demselben Satz „Nur der Übergang für den Arbeitsplatz …“ ausgeklammert. Das ist nach PR-Text „1197 ausdrücklich ausgeklammerte Stellen“. Der Satz erklärt nicht, warum etwa Z 354a oder Z 436–439 nicht relevant sind. Es zählt als Abdeckung, ist aber keine Aussage zu den Stellen. `@key` nur an `wohnung` (`p124b/z495`), `honorar` (`p1/abs2`, `p5/abs3`, `p5/abs4/satz1`) und `meldedaten` (`p3/abs1/satz3`, `abs2`, `abs3`).
- Überschneidung: kein Widerspruch zu bestehenden Modulen gefunden (§ 109b-Modul wird ausdrücklich wiederverwendet).

**Klasse 4:**
- `:12`: Die „Auszug“-Zeile lautet „§ 4 Abs. 4 Z 8, § 17 Abs. 1 und 3a Z 3 lit. a“; ein abgeschnittener Satzanfang, kein Zitat. Die Fassung „RIS 20.12.2026“ nennt als Kernnorm nur § 124b, gerechnet wird aber überwiegend die Altfassung von § 4 Abs 4 Z 8 und die 109a-VO.
- Frage 2 (`praxis_BetrieblicheMeldung_grenze`, Z. 1182): Frage „Gilt der bisherige Pauschalbetrag … weiter?“ wird mit „Der Modellzweig verweist auf die gesonderte Mobiliarprüfung“ beantwortet. Das ist keine Antwort; richtig wäre: Nein, nach § 124b Z 495 gilt für Wirtschaftsjahre ab 2027 § 4 Abs 4 Z 8 in neuer Fassung (Mobiliar bis 300 Euro).
- Stand: neues Feld `historische_hashes` in `stand/EStG-1988-10004570.json` und `stand/Mitteilungen-nach-109a-EStG-20001654.json`; die Werkzeuge werten es laut PR-Text nicht aus. `historisch` ist als Feld vorhanden (`tools/saetze.py`, `merge_stand.py` kennen es); `historische_hashes` nicht. Vor dem Merge klären, dass `check_snapshots.sh` und `verify/test_gesetze.py` das zusätzliche Feld nicht ablehnen (nicht ausgeführt).
- Der Stand-Eintrag für EStG § 4 trägt jetzt eine geänderte `notiz` für Abs 4 Z 8; die Notiz für § 124b ist an ihr Ende gehängt („… Z 502 … Z 495 für das Arbeitsplatzpauschale …“) ohne Trennzeichen.
- Der PR-Text zählt „7 `@key`“ und „339 reine Normverweise“; bei `@key`-Zeilen sind es 3 Zuordnungen mit je mehreren Schlüsseln (7 insgesamt), Stimmigkeit konnte ohne `tools/stellen.py` nicht geprüft werden (nicht ausgeführt).

**Gemeinsame Dateien:** `Fragen.lean` (zwei Fragen), `site/befunde.md` (beide Fragen), `PLAN.md`, `site/module.md`, `AustrianLawLean.lean` und Stand-Dateien (ARG, BAO, EStG, neu: Mitteilungen-nach-109a-EStG) vollständig. NOR-Nummern der 109a-VO (NOR40282084, NOR40025334, NOR40074917, NOR40282085) im PR-Text und Stand stimmen untereinander überein, offline nicht gegengeprüft.

**Urteil #1209:** mergen nach kleinem Fix (positiven Test und Beleg für `meldedaten`, Aufteilungsregel `betriebe` belegen oder als Eingabe führen, Antwort zu Frage 2 klarstellen, Altfassung und 109a-VO-Zahlen vor dem Merge gegen den Text prüfen).

---

## Überschneidungen und Querbezüge

- Zwischen den vier PRs: keine doppelten Begriffe, keine widersprüchlichen Werte. #1209 setzt als einziger auf ein bestehendes Modul der Serie auf (`VerrechnungMitteilungenWeitergeltung`).
- #1194 `Grundanteil.pauschale` und das bestehende `EStG/Vermietung.lean` (fest 40 % Grund und Boden): nicht verknüpft. Das neue Modul sagt nur im Kommentar „Grundwert von 40 Prozent“, ohne Bezug auf `Vermietung`.
- #1195 `Sonderdauer`/`AnlagenErgaenzung` und das bestehende `AbsetzungAbnutzung.lean` (`geringwertigesWirtschaftsgut`, `vorzeitigeAbsetzungMoeglich`): `sofort` rechnet GWG mit eigener Jahresgrenze; `geringwertigesWirtschaftsgut` kennt nur 1 000 Euro. #1195 `Kilometer.cent` und `Arbeitgeberleistungen.kilometergeldFreiCent` (Satz als Parameter): zwei Wege für Kilometergeld.
- #1198 `KryptoKosten.imZweifel` nutzt das vorhandene `KryptowaehrungsVO.Anschaffungskosten`; in den Stand-Dateien wurde die Dateiliste nur umsortiert.
- #1203/#1182 (im Auftrag genannt) liegen nicht in dieser Gruppe; Bezüge zwischen #1194, #1195, #1198 und #1209 untereinander gibt es nicht.

## Nicht geprüft

Mangels Text im Zwischenspeicher (offline) wurden folgende Stellen nicht gegen den Wortlaut geprüft:
- GrundanteilV §§ 1 bis 3 (NOR40180727, …28, …29): Schwellen 100 000 Einwohner, 400 Euro, mehr als 10 Einheiten, Stufen 20/30/40 %, die Erheblichkeitsschwelle von 50 %, Bedeutung von Abs 3 und Abs 4.
- LVO § 2 Abs 3 in der Fassung vor BGBl II 89/2024 (25/28 Jahre, Untergrenze 2000).
- KmGV §§ 1 bis 5 (NOR40265938 bis …42): 50 und 25 Cent je km, 30 000 und 3 000 km, Nachweisfelder (Strich 1 bis 5), Gemischtfahrzeuge; RGV § 10.
- SachbezugswerteV §§ 4 und 8 (NOR40280684, …85): Prozentsätze 0,75/1,5 und 1/2 Prozent, 48 000 Euro Grenze, CO2-Grenzen 141 minus 3 je Jahr (bei 126 g/km gedeckelt ab 2025), Elektrosätze 2026 bis 2028.
- PKW-AngemessenheitsVO §§ 1 bis 4 (NOR40058879 bis …82): 34 000 Euro für 2004, 40 000 Euro ab 2005, 60-Monats-Grenze, Kurzzeitmiete 21 Tage.
- SteuerreportingVO §§ 1, 2, 5 (NOR40264557, …58, …61), EStG §§ 93 und 95 (NOR40254915, NOR40274900): Anfragefrist (5 Jahre), Regeltermin 31.3., Korrekturvermerk (3 Jahre).
- Krypto-MPfG §§ 4, 6, 16 bis 20, 39, 46 und Krypto-MPfG-VO §§ 1, 2: Meldefrist 31.7., Löschfrist 11 Jahre, Schwelle 50 000 USD, Kategorien lit. d bis i.
- EStG § 4 Abs 4 Z 8 in der Fassung vom 30.6.2026 (NOR40274822): Pauschale 1 200 beziehungsweise 300 Euro, Bedingung „anderer Raum“, Mobiliar im Jahr 2026. 109a-VO §§ 1 bis 3, 5 (NOR40282084 und alt NOR40274882, NOR40025334, NOR40074917, NOR40282085): Grenzen 450/900 und 900/1 800 Euro, Arten Z 1 bis 9, Fristen.
- BAO §§ 108 und 210 (nicht im Cache), ARG § 7.
- Der Lean-Code selbst wurde nicht übersetzt; die Aussagen zu `decide`-Beispielen (Werte) beruhen auf Handrechnung. `tools/stellen.py --streng` und `verify/check_snapshots.sh` nicht ausgeführt (Aufgabe: kein Gate). Vollständigkeit der Satzabdeckung (@key/@nicht-modelliert gegen die Gesetzestexte) ist deshalb nur stichprobenhaft geprüft.
