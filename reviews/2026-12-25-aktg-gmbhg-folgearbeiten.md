# Folgearbeiten AktG und GmbHG: gemeinsame Bausteine und Unstimmigkeiten (25. Dezember 2026)

Ausgangslage: Das Aktiengesetz ist in neun Paketen formalisiert. Dieselbe Rechtsfrage sollte überall dieselbe Antwort geben. Geändert wurde nur, wo die Antworten auseinandergingen.

## 1. Kapitalmehrheit

Vor der Änderung:

| Funktion | Bestimmung | Gesetz | Satzung darf | genau drei Viertel | 0 vertreten | mehr Ja als vertreten |
| --- | --- | --- | --- | --- | --- | --- |
| `Grundzuege.dreiViertelKapital` | § 146 Abs 1 | drei Viertel | (Regelfall) | erreicht | nein | `true` |
| `Kapitalerhoehung149.kapitalErreicht` | § 149 Abs 1; §§ 153, 160 über `nurGroesser` | drei Viertel | § 149: andere; §§ 153, 160: nur größere | erreicht | nein | `ja` |
| `GenehmigtesKapital169.kapitalMehrheit` | §§ 169, 175, 203 (nur größere); § 174 (andere) | drei Viertel | je Bestimmung | erreicht | nein | `ja` |
| `Fortsetzung215.mehrheitErreicht215` | § 215 Abs 1 | drei Viertel | nur größere | erreicht | nein | im Beschluss `none` |
| `HauptversammlungVerschmelzung221.beschluss221` | § 221 Abs 2 (auch Verschmelzung und Umwandlung) | drei Viertel | nur größere | erreicht | nein | `none` |
| `Vermoegensuebertragung235.beschluss237`, `Gewinngemeinschaft238.beschluss238`, `UmwandlungGmbH239.beschluss239` | §§ 237 bis 239 | drei Viertel | nur größere | erreicht | nein | `none` |
| `Nachgruendung45.beschlussZustande45` | § 45 Abs 4 | drei Viertel, im ersten Jahr zusätzlich ein Viertel des Grundkapitals | größere (als Eingabe) | erreicht | nein | `true` möglich |

Jetzt: Gemeinsamer Baustein ist `Kapitalerhoehung149.kapitalErreicht` mit `nurGroesser`. `kapitalMehrheit` (jetzt `Option Wertung`), `mehrheitErreicht215` und die neue `kapital221` rechnen damit; `dreiViertelKapital` ist nur bei möglicher Eingabe erfüllt. Mehr Ja- als vertretenes Kapital gibt überall keine Antwort bzw. `false`. `beschlussZustande45` gibt dafür `none`.

Nicht zurückgeführt: §§ 87 Abs 8 und 129 Abs 3 rechnen Stimmenmehrheiten, § 146 Abs 2 (benachteiligte Gattung) ist nicht als eigene Funktion gerechnet.

## 2. Beschlüsse je Gattung, ausstehende Einlagen

§§ 149 Abs 2, 169 Abs 2, 175 Abs 2 und 221 Abs 3 verlangen für jede Gattung dieselbe Mehrheit; sie rechnen jetzt alle mit demselben Baustein. `gattungenZugestimmt149` prüft zusätzlich die Stimmen je Gattung und bleibt eigenständig. `alleGattungen` gibt jetzt `Option Wertung`.

§ 149 Abs 4 und § 170 Abs 3 Satz 1 bis 3 haben denselben Inhalt; `einlagen170_wie_149` zeigt für alle Eingaben, dass die Ergebnisse übereinstimmen. Keine Änderung am Ergebnis. § 223 Abs 1 nimmt § 149 Abs 4 für die Kapitalerhöhung zur Verschmelzung aus; dafür gibt es keine eigene Rechnung.

## 3. § 228 und § 212

§ 228 Abs 3 Satz 2: „Der Rest wird unter die Aktionäre verteilt; für die Verteilung gilt § 212 Abs. 2 und 3 sinngemäß.“ Der Text trägt den Verweis. `verteilung228` rechnet den Rest jetzt mit `Verteilung212.verteilung212` unter den gemeldeten Aktionären (§ 228 Abs 3 Satz 3). Gattungen mit verschiedenen Rechten bleiben `nichtGerechnet`.

Lesarten: Auch der Verlust nach § 212 Abs 3 Satz 2 wird nur unter den Gemeldeten geteilt. Ob der besondere Vertreter Nachzahlungen einziehen kann, sagt § 228 nicht ausdrücklich; sie stehen eigens in `mitEinziehung`.

Signatur: `Aktionaer228` hat ein neues Feld `geleistet`; der letzte Parameter von `verteilung228` heißt `verschiedeneGattungsrechte` (vorher `gleicheEinlagenUndGattung`, umgekehrter Sinn).

## 4. Stichtage aus § 262

Alle Werte stimmten überein; kein Ergebnis ändert sich. `AufsichtsratWahl`, `VorstandPflichten` und `Inhaberaktien` beziehen ihre Stichtage jetzt aus `Inkrafttreten262` (`inKraftAb262`, neue Sätze `abs31Satz2` und `abs34Satz1` in `Stichtag262`). Nicht angebunden: `beginn81` und `beginn82` (§§ 81, 82, ältere Novellen, die § 262 nicht nennt), `beginnUebergang262` und `ablaufKraftlos262` (Daten aus Abs 28 und 33, keine Inkrafttretensdaten).

## 5. Missbrauch der Vertretungsmacht

6Ob35/19v (25. April 2019) betrifft eine Privatstiftung, nimmt aber ausdrücklich zu § 20 Abs 2 GmbHG und § 74 Abs 2 AktG Stellung; 9ObA32/20a (24. Februar 2021) wendet die Formel auf eine GmbH an. Beide Entscheidungstexte gelesen. `wirkungGegenDritte20` folgt ihnen: Kenntnis oder Aufdrängen genügt, auch ohne Schädigungsvorsatz. Die ältere Linie RS0026587 (bis 2013, nur Kollusion) steht weiter in den Spannungen. RS0060021 und 6Ob197/24z (Selbstkontrahieren, „nur bei Arglist“) betreffen einen anderen Fall. `wirkung74_wie_gmbh20` hält AG und GmbH zusammen.

Trefferzahlen: Entscheidungstexte ‚6Ob35/19v‘ 1; Rechtssätze mit ‚6Ob35/19v‘ 10; ‚GmbHG §20‘ 27 Rechtssätze; Suchworte ‚Vertretungsmacht schwebend unwirksam aufdrängen Geschäftsführer‘ 1; Entscheidungstexte zu ‚§ 20 Abs 2 GmbHG‘ mit Vertretungsmacht und Kenntnis 13.

## 6. Verjährung nach § 25 Abs 6 GmbHG

Der Text nennt nur fünf Jahre. § 1489 Satz 2 ABGB gibt dreißig Jahre bei Schäden aus vorsätzlich begehbaren, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlungen. Für § 84 Abs 6 AktG verdrängt nach RS0034409 (6Ob3/15g) die kurze Frist diese nicht. Zu § 25 Abs 6 GmbHG wurde keine Entscheidung gefunden:

* Entscheidungstexte und Rechtssätze ‚§ 25 GmbHG Verjährung dreißigjährige § 1489‘: 0 Rechtssätze, 2 Texte (6Ob171/15p: § 1489 Satz 2 nur beiläufig; 2Ob566/88: Gläubigeransprüche, dreißig Jahre bei § 114 ASVG, keine Analogie zu § 84 Abs 6 AktG). Beide gelesen.
* ‚§ 25 Abs 6 GmbHG strafbare Handlung dreißig Jahre‘ und ‚Geschäftsführer Verjährung fünf Jahre § 1489 dreißig Jahre strafbare Handlung GmbHG‘: je 0.
* ‚GmbHG §25‘: 111 Rechtssätze, die ersten 50 gelesen; mit ‚dreißig‘, ‚dreißigjährig‘, ‚dreißigjährige‘, ‚strafbar‘ je 0; ‚1489‘ 2; ‚strafbare‘ 1; ‚Verjährung‘ 1.

Daher `offen` in genau diesem Teil: `klageRechtzeitig25` und `klageRechtzeitig33` haben die neue Eingabe `straftat1489 : Wertung`. Die fünf Jahre allein stehen in `fuenfJahreRechtzeitig25` (für § 64 Abs 2 und § 83 Abs 5, deren Ergebnisse gleich bleiben). Das Ende der dreißig Jahre wird nicht gerechnet (wie in `verjaehrungRechtzeitig101` und `rechtzeitig227`).

## 7. Gemeldet, nicht geändert

* **Stimmenmehrheit (§ 121 Abs 2):** `beschlussErmaechtigung169`, `beschlussAusgabe174`, `beschlussHerabsetzung175`, `aufloesungsBeschluss203` und `fortsetzungsBeschluss215` rechnen nur die Kapitalmehrheit und können `ja` sagen, obwohl die Stimmenmehrheit fehlt. §§ 149, 160, 221, 237 und 45 rechnen beide. Eine Änderung verlangt neue Eingaben; vorerst im Modulkopf vermerkt.
* **§ 84 Abs 6 AktG** ist nirgends als Verjährungsrechnung modelliert.
* **§ 26 Abs 2 Satz 2 GmbHG** (`klageRechtzeitig26`, Ansprüche der Gesellschaft, fünf Jahre ab Anmeldung) wirft dieselbe Frage wie Punkt 6 auf; nicht geändert.
* **`verjaehrungsende25AusFall`** rechnet nur die fünf Jahre, obwohl der Sachverhalt das Merkmal der Vorsatzstraftat kennt.

## Geänderte Ergebnisse

| Modul / Norm | Vorher | Nachher | Bestimmung |
| --- | --- | --- | --- |
| `beschlussAusgabe174` | (1,2): 60 und 50 von 100 `ja` | 60 `offen`, 50 `nein` | § 174 Abs 1 Satz 3 |
| `beschlussAusgabe174` | (0,1) `ja` | keine Antwort | § 174 Abs 1 |
| `beschlussErmaechtigung169`, `beschlussHerabsetzung175`, `aufloesungsBeschluss203`, `fortsetzungsBeschluss215` | unmögliche Klausel: `nein` | unbeachtlich (Gesetz) | §§ 169, 175, 203, 215 |
| `beschluss221`, `beschlussMitGattungen221` | Angabe über 100 Prozent: scheitert immer | unbeachtlich (Gesetz) | § 221 Abs 2 |
| §§ 146, 149, 153, 160, 169, 174, 175, 203, 45 | mehr Ja- als vertretenes Kapital: Mehrheit erreicht | keine Antwort (`dreiViertelKapital`: `false`) | §§ 121, 146 |
| `verteilung228` | ungleiche Einlagen: `nichtGerechnet` | gerechnet nach § 212 Abs 3 | § 228 Abs 3 Satz 2 |
| `wirkungGegenDritte20` | erkannter Missbrauch: `offen` | `besteht` | § 20 Abs 2 |
| `klageRechtzeitig25`, `klageRechtzeitig33` | nach fünf Jahren `nein` | `offen`, solange die Straftat nicht ausscheidet | § 25 Abs 6, § 33 Abs 1 |

## Geänderte Signaturen

`kapitalMehrheit` und `alleGattungen` (`Option Wertung`), `verteilung228` und `Aktionaer228`, `klageRechtzeitig25` und `klageRechtzeitig33` (Eingabe `straftat1489`), `Anteile228.mitEinziehung` neu, `erhoehung_wie_satzungsaenderung_ag149` mit Voraussetzung Ja-Kapital höchstens das vertretene.

## Mutation

`tools/mutiere.py -j 1` auf den geänderten Definitionen. Stand nach den ergänzten Testzeilen:

| Modul | Definitionen | gültig | getötet | überlebt |
| --- | --- | --- | --- | --- |
| `Grundzuege` | `dreiViertelKapital` | 12 | 12 | 0 |
| `Kapitalerhoehung149` | `kapitalErreicht`, `ausschlussZulaessig153` | 54 | 52 | 2 |
| `GenehmigtesKapital169` | `alleGattungen`, `beschlussErmaechtigung169` | 16 | 15 | 1 |
| `Schuldverschreibungen174`, `Kapitalherabsetzung175` | je die Beschlussfunktion | 8 | 6 | 2 |
| `Aufloesung203`, `Fortsetzung215` | `aufloesungsBeschluss203`, `mehrheitErreicht215` | 6 | 6 | 0 |
| `HauptversammlungVerschmelzung221` | `kapital221`, `beschluss221`, `beschlussMitGattungen221` | 17 | 15 | 2 |
| `Nachgruendung45` | `beschlussZustande45` | 22 | 22 | 0 |
| `Glaeubiger226` | `anteile228`, `aufAlle228`, `verteilung228` | 17 | 15 | 2 |
| `AufsichtsratWahl`, `VorstandPflichten` | `nichtBeachtet87`, `gilt79` | 13 | 13 | 0 |
| `Haftung25` | `fuenfJahreRechtzeitig25`, `klageRechtzeitig25` | 9 | 8 | 1 |

Die Überlebenden sind gleichwertig: vertauschte Argumente von `Wertung.und` (§§ 169, 174, 175, 221 zweimal) und von `seitHV`; bei der einfachen Kapitalmehrheit `0 ≤` statt `0 <` (bei 0 vertretenem Kapital ist auch `0 < 2 · 0` falsch); in `aufAlle228` ein anderer Ersatzwert für die nie leere Liste, in `anteile228` ein anderes Aufgeld (`aufgeld212_unerheblich`); `fuenfJahreAb25` statt `verjaehrungsende25` (gleicher Rumpf).

Für `wirkungGegenDritte20` und `kapitalMehrheit` erzeugt das Werkzeug keine gültigen Mutanten, für `gilt79` nur einen. Zwölf Handmutanten (Zweige von `wirkungGegenDritte20`, `kapitalMehrheit`, `alleGattungen`, die Stichtagssätze in `gilt79` und `nichtBeachtet87`) sind alle getötet.

## Nicht geprüft

Kein Gate und kein Vollbau (Auftrag). Gebaut wurden die geänderten Module und ihre direkten Importeure mit `--wfail`. VwGH, VfGH und Literatur nicht abgefragt. Die Rechtssätze zu ‚GmbHG §25‘ sind nur zu 50 von 111 gelesen.
