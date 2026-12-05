# Semantisches Review vom 5. Dezember 2026: AP 65, AP 86 und Querschnitt Lebensalter (Gruppe 16)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md`. Geprüft
wurde der Stand im Arbeitsverzeichnis.

| Commit | Inhalt |
|---|---|
| `7eaf696` | AP 65: Kindergartenpflicht (NÖ KG 2006 §§ 18, 19a, 21, 23, 25, 37; Art. 15a B-VG), Fall 2.14 |
| `118c613` | AP 86: Denkmalschutz (DMSG §§ 1 bis 5, 8 bis 10, 37), Fall 3.9 |
| Querschnitt | alle Module mit Lebensalter und Datumstypen (kein eigener Commit) |

Werkzeuge: `tools/zitate.py` über die geänderten Dateien (nach Umstellung von Umschreibungen auf ‚…‘ nur noch
die bekannten Rechtssatz-Fehlalarme in `Grundlagen/Lebensalter.lean`), `lake build AustrianLawLean --wfail`,
`verify/check_sources.sh`, `lake env lean verify/Axioms.lean`.
RIS-Abfragen: SchPflG § 2, § 7; ABGB § 902, § 903; StGB § 7; VStG § 17; Judikatur `ABGB §902` (Justiz, Vwgh),
`ABGB §903`, `ABGB §21`, `ABGB §865`, `StGB §74`, `JGG §1`, `StGB §7` (Justiz), `Schulpflichtgesetz §2`
(Vwgh, Vfgh), `DMSG §5` (Vwgh). Die Gegenbeispiele stehen als `theorem` und `example` im Code (alt gegen neu:
unten angegeben), eine Scratch-Datei war nicht nötig.

---

## Teil A — Querschnitt: Wann ist ein Lebensjahr vollendet?

### Rechtslage (RIS)

* **§ 902 Abs 1 und 2 ABGB:** Der Tag des Ereignisses wird nicht mitgezählt; das Ende einer nach Jahren
  bestimmten Frist fällt auf den Tag, der dem Tag des Ereignisses „nach seiner Benennung oder Zahl“
  entspricht (den Geburtstag). **§ 903 ABGB:** „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden
  ist, wird mit dem Anfang dieses Tages erworben. Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit
  oder eines Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein.“
* **VwGH 95/08/0240** (Rechtssatz, `ECLI:AT:VWGH:1996:1995080240.X02`, ebenso 94/08/0041): Der zweite
  Geburtstag ist der erste Tag des dritten Lebensjahres; „das zweite Lebensjahr des Kindes ist mit Ablauf
  des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet“; bei Dauerzuständen „aber auch das Alter“ ist der
  fristauslösende Tag einzubeziehen. Der Rechtssatz nennt VwGH 2601/77 (§ 5 FamLAG) ausdrücklich als
  abweichend.
* **VwGH 84/03/0354** (`ECLI:AT:VWGH:1985:1984030354.X02`, Stammrechtssatz aus 2601/77): „Ein Lebensjahr
  wird am Geburtstag vollendet, sodaß der an die Vollendung des Geburtsjahres anknüpfende Rechtsverlust erst
  mit Ende dieses Tages (24 Uhr) eintritt“.
* **OGH RS0103987** (JGG): Die Strafmündigkeit beginnt „mit Ablauf des 14. Geburtstages“.

**Ergebnis.** „Vollendet mit Ablauf des Vortags des Geburtstags“ und „mit dem Anfang des Geburtstags“
bezeichnen denselben Zeitpunkt (Mitternacht). Eine Konvention „am Geburtstag gilt das Alter schon“ ist daher
die des § 903 Satz 1 ABGB und des VwGH 95/08/0240; die Konvention „erst am Tag danach“ ist die des OGH zum JGG
(und die ältere Linie des VwGH für den Rechtsverlust). Die Judikatur ist also nicht einheitlich; für den
Erwerb von Rechten (Mindestalter) spricht alles für den Geburtstag selbst, für belastende Rechtsfolgen
(Strafbarkeit) hat der OGH die strengere Regel.

### Bestandsaufnahme der Module

* **Einheitlich `Datum.vollendetAmAnfang` oder `Datum.lebensalter` (am Geburtstag gilt das Alter):**
  `ABGB/Adoption`, `ABGB/AdoptionWirkung`, `ABGB/Geschaeftsfaehigkeit` (über die Übersicht
  `Altersgrenzen.lean`), `ZDG/Dauer`, `WG/Wehrpflicht` (17, 35, 50), `APflG/Ausbildungspflicht` (18),
  `NOeJagdG/Jagdkarte`, `OoeJagdG/Jagdkarte`, `NOeFischG/Fischerkarte`, `OoeFischG/Legitimation`, `GebG/Reisedokumente`,
  `Faelle/Spenderniere`, `Faelle/Lehrling`, `SchPflG/Schulpflicht` (6, 16), `NOeKGG` (5). Das ist die
  dokumentierte Konvention in `Grundlagen/Lebensalter.lean`.
* **Bewusste Ausnahme, gedeckt durch Judikatur:** `JGG/Strafmuendigkeit` mit `vollendetNachAblauf` (OGH
  RS0103987); unverändert, in `Altersgrenzen.lean` (`geburtstag_zivil_vs_jgg`, `vierzehn_buendel`) erklärt.
* **Nicht über die Geburtsdatum-Funktion, sondern über eine Zahl:** Jugendschutz-Module (`WrJSchG`, `Jugendschutz`,
  `OoeJSchG`, `NOeJG`, `BgldJSchG` …) rechnen mit einer eingegebenen Zahl vollendeter Lebensjahre
  (`WrJSchG/Begriffe.lean`: „Lebensalter wird als Zahl vollendeter Lebensjahre angegeben“). Das ist
  deklariert und widerspricht der Konvention nicht, solange Aufrufer `Datum.lebensalter` benutzen.
* **Kalenderjahr statt Geburtstag, gesetzlich so bestimmt:** `WG/Aufschub` (15. September des Jahres, in dem
  das 28. Lebensjahr vollendet wird), `VoBG/Eintragung.inWaehlerevidenz` (Geburtsjahr). Kein Fund.
* **Eigene Altersfunktion, gleiche Regel:** `VoBG/Eintragung.lean:157` (`lebensalter` auf `AVG.Fristen.Datum`):
  gleiche Konvention (am Geburtstag gilt das Alter), aber ohne Schalttagsregel (Wer am 29. Februar 2012
  geboren ist, hat am 28. Februar 2026 nach `Datum.lebensalter` 14 Jahre, nach `VoBG.lebensalter` 13). Im
  Docstring ausdrücklich „nicht gesondert behandelt“, folgenlos für die Fälle des Moduls (Stichtage 2027);
  nicht geändert (siehe Klasse 4, Fund 3).
* **Abweichung, die nicht durch das Gesetz gedeckt war:** `SchPflG/Schulpflicht.beginn` und mit ihm
  `NOeKGG` (siehe Fund 1).

### Klasse 2 — Direkte sachliche Widersprüche

1. **Der 1. September als Sonderfall im Schulpflicht-Modul (`SchPflG/Schulpflicht.lean:117-124`, alt):**
   * **Behauptung (Docstring):** „Wer am 1. September geboren ist, vollendet am 1. September das sechste
     Lebensjahr; der ‚folgende‘ 1. September ist dann der des nächsten Jahres.“
   * **Tatsächliche Aussage:** `beginn` (alt): `if geb.monat ≤ 8 then ⟨geb.jahr + 6, 9, 1⟩ else ⟨geb.jahr + 7, 9, 1⟩`.
     Das schloss den 1. September aus und machte den „folgenden“ 1. September zum nächsten Jahr. Das
     Lebensjahr ist aber (VwGH 95/08/0240, § 903 Satz 1) mit Ablauf des 31. August vollendet; der 1. September
     beginnt in diesem Moment und „folgt“ darauf. Gegenüber der eigenen Annahme (2) des Moduls („mit Beginn
     des Geburtstags“) war die Modellierung inkonsistent: mit Beginn des Geburtstags am 1. September ist das
     Jahr zu Beginn des 1. September vollendet.
   * **Folge in AP 65:** Das Kind vom 1. September 2021 hatte nach NÖ KG (bis inklusive 1. September) 2026,
     nach SchPflG (alt) 2028: `pflichtjahre ⟨2021, 9, 1⟩ = 2` (`pflichtjahre_am_1_september`). Das
     Landesgesetz hätte mit „inklusive“ eine Regel geschaffen, die nur für dieses eine Geburtsdatum ein
     zweites Pflichtjahr erzeugt; das ist kein vernünftiger Gesetzeszweck. Die Art. 15a-Vereinbarung
     („bis zum 31. August … vollendet“, Pflicht „im letzten Jahr vor Beginn der Schulpflicht“, Art. 13 Abs 2)
     lieferte dieselbe Unstimmigkeit in umgekehrter Richtung (`noe_weicht_nur_am_1_september_ab`).
   * **Gegenbeispiel (alt):** `beginn ⟨2019, 9, 1⟩ = ⟨2026, 9, 1⟩`; `pflichtjahre ⟨2021, 9, 1⟩ = 2`.
   * **Lesart und Grenze:** SchPflG § 2 Abs 1 („dem auf die Vollendung … folgenden 1. September“) lässt
     beide Lesarten zu (folgt der 1. September, der im Moment der Vollendung beginnt, oder erst der
     nächste?). Keine Judikatur zu § 2 (VwGH und VfGH `"Schulpflichtgesetz §2"`: null Treffer). Das Modell
     nimmt jetzt die Lesart, die zu Konvention, § 19a NÖ KG („inklusive“) und Vereinbarung passt; die andere
     bleibt als offene Frage (Issue 1).

### Klasse 3 — Überzogene Behauptungen

2. **„Bis zum 31. August vollendet“ als Stichtag (`NOeKGG/Anschluss.lean`, alt `vereinbarungPflicht`):** Die
   Funktion rechnete `fuenfterGeburtstag ≤ 31. August`, also „am Tag des 31. August vollendet“. Der Text der
   Vereinbarung sagt „bis zum 31. August … vollendet“; „bis zum Tag d“ umfasst den Ablauf von d, und der
   Ablauf des 31. August ist der Beginn des 1. September. Das ist der Grund für `Datum.vollendetBisAblauf`
   (neu), mit dem `vereinbarungPflicht` jetzt rechnet. Die strengere Tageslesart bleibt Teil von Issue 1.

### Klasse 4 — Kleinere Unschärfen

3. **`VoBG/Eintragung.lean:157`: eigene Altersfunktion ohne Schalttagsregel.** Siehe oben. Nicht geändert: Das
   Modul benutzt `AVG.Fristen.Datum`, nicht `Grundlagen.Datum`; ohne Umrechnung zwischen beiden Typen wäre
   eine Umstellung mehr als ein kleiner, sicherer Anschluss (siehe Teil C).
4. **`Grundlagen/Lebensalter.lean` nannte nur OGH-Rechtssätze:** VwGH 95/08/0240 und 84/03/0354 fehlten,
   obwohl sie die Konvention tragen beziehungsweise einschränken. Ergänzt.
5. **Höchstgrenzen:** Module, die „bis zur Vollendung“ als `!vollendetAmAnfang` rechnen (`APflG`, Jagdkarte
   `zustimmungBis`), nehmen die Regel „Rechtsfolge endet am Geburtstag“; sie stützt VwGH 95/08/0240, der ältere
   VwGH 84/03/0354 sähe den Rechtsverlust erst mit Ende des Geburtstags. Kein Fund, aber ein Hinweis im
   Dateikopf von `Grundlagen/Lebensalter.lean` (jetzt dort).

### Eingearbeitet (Teil A)

* `Grundlagen/Lebensalter.lean`: Rechtsprechung VwGH 95/08/0240 und 84/03/0354 im Kopf; Befunde zur
  Konvention des Repositories und zu Stichtagen „bis zum“; neu `Datum.folgetag`, `Datum.vollendetBisAblauf`,
  `bis_31_august`, `vollendetBisAblauf_erster_september`, `geburtstag_tag_eq`.
* `SchPflG/Schulpflicht.lean`: `beginn` rechnet nach der Konvention (Geburtstag bis einschließlich 1. September
  gleich der 1. September desselben Jahres), Docstrings, Annahme (2), Rechtsprechung, `beginn_charakterisierung`
  (jetzt `le` statt `lt`), `beginn_stichtag_september`, Beweis `schulpflichtig_alter`.
* `APflG/Ausbildungspflicht.lean`: Beweis `schulpflicht_endet_vor_18` an die neue Fallunterscheidung angepasst
  (Aussage unverändert).
* `NOeKGG/Pflichtjahr.lean`: `pflichtjahre_ein_jahr` gilt jetzt für alle Geburtsdaten, `pflichtjahre_am_1_september`
  entfällt; Befund, Annahme (4), Beispiele.
* `NOeKGG/Anschluss.lean`: `vereinbarungPflicht` über `vollendetBisAblauf`; `noe_nie_spaeter` und
  `noe_weicht_nur_am_1_september_ab` entfallen, dafür `noe_wie_vereinbarung`; `uebergang_zur_schulpflicht` ohne
  Sonderfall; Befunde.
* `Faelle/Kindergartenpflicht.lean`, `Fragen/Kindergarten.lean` (Frage `kind_am_1_september`: Antwort jetzt
  „Ja“ mit der Lesart), `site/start.md` (Befund „Wer am 1. September geboren ist“), `README.md` (Satznamen),
  `PLAN.md` (Zeile AP 65, offene Frage).

---

## Teil B — AP 65 und AP 86

### AP 65 (Kindergartenpflicht NÖ)

Der zentrale Fund ist Fund 1/2 oben. Weitere Prüfungen ohne Fund: § 19a Abs 1 Satz 1 („bis inklusive 1. September
des jeweiligen Jahres den 5. Geburtstag“) steht wörtlich im Modul und wird als `fuenfterGeburtstag ≤ ⟨y, 9, 1⟩`
umgesetzt (`hatFuenftenBis_iff` stimmt); `ersterPflichtjahr` ändert sich nicht. Die Lesart „Schulpflicht beginnt
am sechsten Geburtstag, wenn dieser der 1. September ist“ erklärt jetzt, warum der Landesgesetzgeber den 1.
September mit „inklusive“ aufnimmt.

### AP 86 (Denkmalschutz)

#### Klasse 2 — Direkte sachliche Widersprüche

6. **Zerstörung ohne Vorsatz „strafbar“ (`DMSG/Strafen.lean`, `rahmen`, alt Zeile `| .zerstoerung => some …`):**
   * **Behauptung:** Docstring „ehrliche Ergebnistypen“: `none` heißt „nicht nach § 37 strafbar, weil der Vorsatz
     fehlt“; alle anderen Delikte verlangen Vorsatz.
   * **Tatsächliche Aussage (alt):** `rahmen .zerstoerung false = some ⟨.landesgericht, .tagessaetze 360⟩`. Das
     Modell erklärte die fahrlässige Zerstörung für gerichtlich strafbar; im Dateikopf stand nur „ob Abs 1
     Vorsatz verlangt, sagt der Wortlaut nicht“. Nach § 7 Abs 1 StGB („Wenn das Gesetz nichts anderes bestimmt,
     ist nur vorsätzliches Handeln strafbar.“, RIS NOR12029548) ist Fahrlässigkeit ohne ausdrückliche Anordnung
     nicht strafbar; § 37 Abs 1 DMSG ordnet sie nicht an. Das Modell gab einen Strafrahmen für etwas aus, das
     nach dem Wortlaut mit dem StGB nicht strafbar ist.
   * **Gegenbeispiel (alt):** `rahmen .zerstoerung false = some _` und `fahrlaessig_nicht_nach_37` galt nur für
     `d ≠ .zerstoerung`.
   * **Grenze:** Dass § 7 StGB auf § 37 Abs 1 DMSG anzuwenden ist, ist eine Anwendung ohne Rechtsprechung (OGH
     `"StGB §7"` nach Nebenstrafrecht: nichts gefunden).

#### Klasse 3 — Überzogene Behauptungen

7. **Verfall und Eigentum (`DMSG/Bodenfunde.lean`, Befund zuletzt):** „ob die Behörde einen Fund einziehen oder
   verwahren kann (§ 9 Abs 3, § 37 Abs 3 Verfall), ändert das Eigentum nach dem Wortlaut nicht (Lesart)“. Der
   Verfall (§ 37 Abs 3 Satz 2: „die aus einer Nachforschung stammenden Gegenstände“) ist seiner Natur nach ein
   Eingriff in das Eigentum; § 17 Abs 1 VStG lässt ihn „sofern die Verwaltungsvorschriften nicht anderes
   bestimmen“ nur für Gegenstände im Eigentum des Täters zu. Das DMSG sagt nichts zum Verhältnis zur
   Schatzteilung (§§ 399, 400 ABGB). `Strafen.lean` führte das selbst als „offen“; `Bodenfunde.lean` stellte es
   als gelöst („ändert nicht“) dar. Das ist ein Widerspruch zwischen den Modulen.
8. **Fall 3.9 zeigt das Zusammenspiel nur in einer Richtung (`Faelle/Denkmalbauernhaus.lean`,
   `gartenhaus_und_bauordnung`):** Es gab nur den Fall `frei` (Bauordnung verlangt nichts) und benutzte als
   Maßnahme den Fenstertausch (`fenster`) für das Gartenhaus. Die Gegenrichtung (`denkmal_ersetzt_baurecht_nicht`:
   Bauordnung verlangt ein Verfahren, das BDA hat bewilligt) kam im Fall nicht vor.

#### Klasse 4 — Kleinere Unschärfen

9. **„Werktag“ (§ 9 Abs 1 DMSG)** war als Annahme ohne Beleg vermerkt. § 903 Satz 3 ABGB nennt als Gegenstück
   zum „Werktag“ den „Sonntag oder anerkannten Feiertag“ (RIS NOR12018627; der Samstag ist danach Werktag);
   die OGH-Rechtssätze RS0017541 und RS0017546 betreffen nur § 903 Satz 3 selbst. § 33 Abs 2 AVG (Samstag
   frei) gilt für Verfahrensfristen und nicht hier. Die Annahme Mo–Sa ohne Feiertage ist also gestützt, aber
   nicht durch Judikatur zu § 9 DMSG; Docstring ergänzt. Keine Codeänderung.
10. **§ 9 Abs 1: ohne Meldung kein Fristende** (`ohne_meldung_kein_ende`) ist eine Wortlaut-Lesart, schon als
    solche gekennzeichnet; geprüft, kein Fund. Der Wortlaut „bis zum Ablauf des fünften Werktages nach Einlangen
    der Fundmeldung“ stützt sie.
11. **„Baubewilligung ersetzt § 5 nicht“** hängt am Wortlaut von § 4 Abs 2 DMSG („Bewilligung des
    Bundesdenkmalamtes“); als Anwendung gekennzeichnet; Judikatur zum Verhältnis zur Baubewilligung in den
    Landesrecht-Verfahren wurde nicht gefunden (`DMSG §5`, Vwgh, die gesichteten Rechtssätze betreffen es
    nicht). Kein Fund.
12. Die Rechtssatz-Fundstellen VwGH Ra 2025/09/0024 (`L05`, `L01`) und Ra 2023/09/0125 (`L02`) gibt es im RIS
    mit den genannten Normen; die Aussagen sind wortlautgetreu. Kein Fund.

### Eingearbeitet (Teil B)

* `DMSG/Strafen.lean`: `rahmen .zerstoerung false = none` (§ 7 Abs 1 StGB, als Anwendung gekennzeichnet),
  `fahrlaessig_nicht_nach_37` ohne Ausnahme, `rahmen_beispiele`, Befund, „Nicht modelliert“, Rechtsprechungsabsatz.
* `DMSG/Bodenfunde.lean`: Befund zu Verfall und Eigentum auf „offen“ gestellt, Werktag-Annahme mit § 903 Satz 3 ABGB belegt.
* `Faelle/Denkmalbauernhaus.lean`: eigene Maßnahme `gartenhausMassnahme`, neuer Satz `carport_und_bauordnung`
  (Bauordnung verlangt Anzeige, das BDA bewilligt: nur beides zusammen macht das Vorhaben ausführbar), Text.
* `stand.json`: `StGB § 7` um `DMSG/Strafen.lean` ergänzt.

---

## Teil C — Datums- und Fristtypen im Repository (Bestandsaufnahme)

| Typ | Ort | Benutzt von | Bemerkung |
|---|---|---|---|
| `Grundlagen.Datum` (Jahr, Monat, Tag; gültig ab Jahr 0) | `Grundlagen/Lebensalter.lean` | etwa 76 Dateien öffnen `Grundlagen` (Lebensalter, Schulpflicht, Jagd, Fischerei, GebG, ZDG, WG, NOeKGG …) | Hat `le`, `lt`, `geburtstag`, `vollendetAmAnfang`, `lebensalter`, `folgetag`, `vollendetBisAblauf`; keine Tageszählung, keine Wochentage, keine Monatsfristen |
| `AVG.Fristen.Datum` und `Tag` (Zählung ab 1. 1. 2000, Samstag) | `AVG/Fristen.lean` | etwa 68 Dateien (BAO, VStG, ZustG, KHVG, VersVG, BStMG, IFG, VoBG …) | Hat `toTag`, `plusMonate`, `plusJahre`, Wochentage, Kalender mit Feiertagen; nur Jahre ab 2000 |
| `WEG.Frist.Tag` | `WEG/Frist.lean` | WEG | eigener Tagestyp (Jahr, Monat, Tag), eigene Hilfen |
| `Datum := Nat` (jjjjmmtt) | `AlVG/Weiterbildungsgeld.lean`, `TSchG/Hundehaltung.lean` | je ein Modul | Reihenfolge der Zahlen ist Reihenfolge der Tage, aber ohne Gültigkeitsprüfung und ohne Fristrechnung |
| `APG.Geburt` (Jahr, Monat) | `APG/Pension.lean` | APG | nur Monatsgenauigkeit, passend zum Gesetz |
| `BAO.Fristen.Datum.ofTag` | `BAO/Fristen.lean` | BAO | Erweiterung von `AVG.Fristen.Datum` |

Brücke: `WG/Zeit.lean` rechnet zwischen `Grundlagen.Datum` und `AVG.Fristen.Datum` (Tageszahl, `plusMonate`) und
hat `vortag`; das Gegenstück `Datum.folgetag` liegt jetzt in `Grundlagen`. `VoBG/Eintragung` rechnet mit
`AVG.Fristen.Datum` und hat dafür eine eigene Altersfunktion (siehe oben). Eine allgemeine Umrechnung
(`Grundlagen.Datum ↔ AVG.Fristen.Datum`) fehlt außerhalb von `WG/Zeit`. Da `AVG.Fristen` keinen Import von
`Grundlagen` hat und umgekehrt, wurde sie nicht ergänzt (Umbau über viele Module; „keine große Vereinheitlichung
jetzt“).

---

## Issues

Die Texte sind für GitHub-Issues vorbereitet; sie wurden nicht angelegt.

### Issue 1 (question, help wanted): Beginnt die Schulpflicht für ein am 1. September geborenes Kind am selben 1. September oder ein Jahr später?

**Frage.** § 2 Abs 1 Schulpflichtgesetz 1985: „Die allgemeine Schulpflicht beginnt mit dem auf die Vollendung des
sechsten Lebensjahres folgenden 1. September.“ Ein Kind wird am 1. September 2027 sechs Jahre alt. Beginnt seine
Schulpflicht am 1. September 2027 oder erst am 1. September 2028? Davon hängt ab, ob es nach § 19a NÖ KG 2006 („bis
inklusive 1. September des jeweiligen Jahres den 5. Geburtstag“) ein oder zwei Kindergartenpflichtjahre hat. Dazu: Ist
in Art. 5 Abs 1 der Vereinbarung nach Art. 15a B-VG („bis zum 31. August des jeweiligen Jahres das fünfte Lebensjahr
vollendet“) ein Kind, das am 1. September fünf wird, schon erfasst?

**Modellannahme.** Ein Lebensjahr ist mit dem Anfang des Geburtstags vollendet (§ 903 Satz 1 ABGB, VwGH 95/08/0240:
„mit Ablauf des dem … Geburtstag VORANGEHENDEN Tages“). Der „folgende“ 1. September ist der erste, der in oder nach
diesem Zeitpunkt beginnt; „bis zum 31. August vollendet“ umfasst den Ablauf des 31. August. Damit beginnt die
Schulpflicht am sechsten Geburtstag, wenn dieser der 1. September ist, und es gibt für jedes Geburtsdatum genau ein
Pflichtjahr. Die andere Lesart („folgend“ heißt strikt nach dem Tag der Vollendung) gäbe diesem einen Geburtsdatum zwei
Pflichtjahre.

**Datei und Deklaration.** `AustrianLawLean/SchPflG/Schulpflicht.lean` (`beginn`, `beginn_charakterisierung`,
`beginn_stichtag_september`), `AustrianLawLean/NOeKGG/Pflichtjahr.lean` (`pflichtjahre_ein_jahr`),
`AustrianLawLean/NOeKGG/Anschluss.lean` (`vereinbarungPflicht`, `noe_wie_vereinbarung`),
`AustrianLawLean/Grundlagen/Lebensalter.lean` (`vollendetBisAblauf`).

**Im RIS gesucht.** SchPflG § 2 und § 7 im Wortlaut; Judikatur zu § 2 beim VwGH und VfGH (null Treffer); NÖ KG 2006 § 19a;
Judikatur Kindergarten bei VwGH, Lvwg, VfGH (null Treffer). Zur Vollendung eines Lebensjahres allgemein VwGH 95/08/0240.

**Hilfreich wäre:** Eine Entscheidung (VwGH, Lvwg) oder eine Veröffentlichung der Bildungsdirektion zum Schulbeginn bei
Geburtstag am 1. September; die Materialien zu § 19a NÖ KG 2006 („inklusive“).

Inoffizielles Projekt, keine Rechtsauskunft.

### Issue 2 (question, help wanted): Gilt die Ablaufregel für die Strafmündigkeit auch für andere belastende Altersgrenzen?

**Frage.** Nach OGH RS0103987 beginnt die Strafmündigkeit nach dem JGG „mit Ablauf des 14. Geburtstages“ (also am Tag
danach). Nach § 903 Satz 1 ABGB und VwGH 95/08/0240 ist man am Geburtstag selbst schon 14. Gilt die strengere Regel
nur für die gerichtliche Strafmündigkeit oder auch für andere belastende Altersgrenzen (Strafmündigkeit nach § 4 Abs 1
VStG, Beginn der Wehrpflicht mit 17, Strafen nach den Jugendschutzgesetzen), und welche Regel gilt für das Ende einer
Pflicht „bis zur Vollendung des 18. Lebensjahres“ (VwGH 84/03/0354: erst mit Ende des Geburtstags; VwGH 95/08/0240:
mit Ablauf des Vortags)?

**Modellannahme.** Alle Module außer `JGG/Strafmuendigkeit` rechnen mit `Datum.vollendetAmAnfang` (am Geburtstag gilt das
Alter, Pflichten enden am Geburtstag). Das JGG rechnet mit `vollendetNachAblauf`.

**Datei und Deklaration.** `Grundlagen/Lebensalter.lean` (`vollendetAmAnfang`, `vollendetNachAblauf`),
`JGG/Strafmuendigkeit.lean`, `WG/Wehrpflicht.lean`, `APflG/Ausbildungspflicht.lean`, `Altersgrenzen.lean`.

**Im RIS gesucht.** ABGB §§ 902, 903 im Wortlaut; Judikatur `ABGB §902`, `ABGB §903`, `JGG §1` (OGH), `ABGB §902` (VwGH).

**Hilfreich wäre:** Eine OGH- oder VwGH-Entscheidung, die den Geburtstag bei einer anderen belastenden Altersgrenze
behandelt, etwa zu § 4 VStG.

Inoffizielles Projekt, keine Rechtsauskunft.

### Issue 3 (enhancement, help wanted): Modell: Ein gemeinsamer Datumstyp mit Fristrechnung für alle Module

**Frage.** Das Repository hat zwei große Datumstypen: `Grundlagen.Datum` (Lebensalter, etwa 76 Dateien) und
`AVG.Fristen.Datum` mit Tageszählung, Monatsfristen und Feiertagskalender (etwa 68 Dateien), dazu `WEG.Frist.Tag`, zwei
Kodierungen als Zahl `jjjjmmtt` (`AlVG/Weiterbildungsgeld`, `TSchG/Hundehaltung`) und `APG.Geburt`. Die Umrechnung gibt es
nur in `WG/Zeit.lean`; `VoBG/Eintragung` hat eine eigene Altersfunktion ohne Schalttagsregel. Sollen die Module auf einen
Typ umgestellt werden (etwa `Grundlagen.Datum` mit `toTag`, `plusMonate`, `vortag`, `folgetag` aus einem gemeinsamen
Grundlagenmodul, `AVG.Fristen` darauf aufgebaut)?

**Modellannahme.** Heute bleibt jeder Typ, wo er ist; Brücke in `WG/Zeit`.

**Datei und Deklaration.** `Grundlagen/Lebensalter.lean`, `AVG/Fristen.lean`, `WG/Zeit.lean`, `WEG/Frist.lean`,
`AlVG/Weiterbildungsgeld.lean`, `TSchG/Hundehaltung.lean`, `VoBG/Eintragung.lean`.

**Im RIS gesucht.** Nichts (Modellierungsfrage, keine Rechtsfrage).

**Hilfreich wäre:** Ein Vorschlag für die Modulstruktur (ein Basismodul `Grundlagen/Datum.lean`), der die Importketten
nicht verlängert; Beweise `Datum.le`/`toTag` ordnungserhaltend.

Inoffizielles Projekt, keine Rechtsauskunft.

### Issue 4 (question, help wanted): Verdrängt der Verfall nach § 37 Abs 3 DMSG die Schatzteilung nach §§ 399, 400 ABGB?

**Frage.** Ein Sondengänger findet ohne Bewilligung auf fremdem Acker Münzen im Wert von 4 000 Euro. Die
Bezirksverwaltungsbehörde kann „die aus einer Nachforschung stammenden Gegenstände“ für verfallen erklären (§ 37 Abs 3
Satz 2 DMSG). Wem gehören die Münzen dann, und was geschieht mit dem Anteil des Grundeigentümers nach §§ 399, 400
ABGB? § 17 Abs 1 VStG lässt den Verfall nur für Gegenstände im Eigentum des Täters zu, „sofern die
Verwaltungsvorschriften nicht anderes bestimmen“.

**Modellannahme.** Das Modell teilt nach ABGB (`ABGB.Fund`, `Bodenfunde.folgen`) und führt den Verfall nur als
Möglichkeit (`Strafen.verfallMoeglich`); die Wechselwirkung ist nicht modelliert.

**Datei und Deklaration.** `AustrianLawLean/DMSG/Bodenfunde.lean`, `AustrianLawLean/DMSG/Strafen.lean`
(`verfallMoeglich`), `AustrianLawLean/ABGB/Fund.lean`.

**Im RIS gesucht.** DMSG §§ 8 bis 10, 37 im Wortlaut; VStG § 17; Judikatur zu DMSG § 8 und § 10 (VwGH): nichts zum
Verfall.

**Hilfreich wäre:** Eine Entscheidung des VwGH oder LVwG zum Verfall nach § 37 Abs 3 DMSG, oder Materialien zur Novelle
BGBl. I Nr. 41/2024.

Inoffizielles Projekt, keine Rechtsauskunft.

---

## Zusammenfassung der Funde

* Klasse 1: 0.
* Klasse 2: 2 (Fund 1 Schulpflichtbeginn am 1. September und die daraus folgenden „zwei Pflichtjahre“ in AP 65;
  Fund 6 Zerstörung ohne Vorsatz in AP 86).
* Klasse 3: 3 (Fund 2 Stichtag „bis zum 31. August vollendet“; Fund 7 Verfall und Eigentum; Fund 8 Fall 3.9 nur eine
  Richtung).
* Klasse 4: 7 (Funde 3, 4, 5, 9, 10, 11, 12; davon nur 3, 4, 5 und 9 mit Änderung beziehungsweise Hinweis, 10 bis 12
  ohne Befund bestätigt).
