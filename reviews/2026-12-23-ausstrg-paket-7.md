# AußStrG Paket 7: §§ 165 bis 185 (Inventar bis Kosten)

Stand 23. Dezember 2026, Zweig `ausstr-7`. Gesetzesnummer `20003047`, 26 Bestimmungen.

## Umfang

| Modul | §§ | Inhalt |
|---|---|---|
| `AussStrG.Inventar` | 165 bis 170 | Anlässe und Umfang des Inventars, Gegenstand, Ausscheiden, Bewertung, Verfahren, Vermögenserklärung |
| `AussStrG.VertretungVerlassenschaft` | 171 bis 175 | Änderung der Vertretung, Amtsbestätigung, Verlassenschaftskurator, Ladung, Pflegevermächtnis, Absonderung |
| `AussStrG.Einantwortung` | 176 bis 180 | Verständigung, Sicherheit, Einantwortung, Beschlussinhalt, Zustellung, Sperre, Verzicht, Rechtskraft |
| `AussStrG.Erbteilungsuebereinkommen` | 181 bis 181b | Vereinbarungen, fremdes Erbrecht, Europäisches Nachlasszeugnis |
| `AussStrG.NachEinantwortung` | 182 bis 185 | Grundbuch, Nachtrag, Übergabe an den Bund, Anerkennung, Kosten und Öffentlichkeit |

`AussStrG.Verlassenschaftsverfahren` enthält nur noch den Gesamtausgang und rechnet ihn aus `AbhandlungUnterbleiben`, `ZahlungsStatt` und `Einantwortung`.

## Lesarten

* § 165 Abs 1: „wenn“ führt zum ganzen Inventar, „soweit“ (Z 4 und 6) zum Teil. § 165 Abs 2 nennt nur Z 1, sonst ist die Aufforderung nicht geregelt.
* § 165 Abs 1 Z 6: Abweichung vom Auftrag. Z 6 stand schon in der Fassung 2005 (`NOR40046793`) mit gleichem Inhalt, braucht also keinen Stichtag. Nur Z 7 ist datiert.
* § 166 Abs 2 Satz 2 („nur dann“): Ohne Urkundenbeweis ist das Ausscheiden ausgeschlossen; mit Beweis folgt aus dem Satz allein nichts.
* § 167 Abs 1 Satz 2: Ob „offensichtlich geringen Wertes“ auch Hausrat und Gebrauchsgegenstände einschränkt, ist offen.
* § 173 Abs 1: beide Fälle „erforderlichenfalls“; im Fall 2 mit anstehender Vertretungshandlung ist die Erforderlichkeit nach RS0134764 gegeben.
* § 176 Abs 1: „andere erbrechtliche Ansprüche“; Unterhalt ja (RS0131313), Auflage nein (RS0133509).
* § 181 Abs 1 Satz 2: ‚vor der Einantwortung‘ gilt auch für Pflege- und Stundungsvereinbarungen, ‚mehrere Erben‘ nur für Satz 1 (Lesart von „Das Gleiche gilt“, gedeckt durch Abs 3).
* § 181a: Was Schutz oder Rechtsübergang verlangt, ist anzuwenden; verlangt es keines, nicht („nur insoweit“).
* § 183: Nach Überlassung an Zahlungs statt wird wie nach unterbliebener Abhandlung neu entschieden (OGH 2 Ob 4/25i Rz 11 bis 15).

## Übergangsrecht

| Stelle | Änderung | Gilt ab | Anknüpfung |
|---|---|---|---|
| § 165 Abs 1 Z 7 | neu | 17.8.2015 | Todestag (§ 207k Abs 3) |
| §§ 165 Abs 1 und 2, 166 Abs 3, 168 Abs 1, 174 Abs 1, 178 Abs 2 | ErbRÄG 2015 | 1.1.2017 | Anhängigkeit (§ 207k Abs 1, 2); nur § 168 Abs 1 Satz 2 rechnet anders, sonst Wortwahl |
| § 174a | neu | 1.1.2017 | Anhängigkeit |
| § 181 Abs 1 Satz 2 | neu | 1.1.2017 | Anhängigkeit |
| §§ 181a, 181b, 182 Abs 4, 182a, 184a | neu | 17.8.2015 | Todestag |
| § 184 Abs 1 Satz 1 | Heimfall an die Republik zu Aneignung des Bundes | 17.8.2015 | Todestag; altes Recht gerechnet |
| § 178 Abs 4 Satz 2 | neu | 1.9.2024 | Beschlusstag (§ 207r) |
| §§ 167 Abs 1 und 2, 176 Abs 2, 178 Abs 5, 181 Abs 2 | schutzberechtigte Person (BGBl I 58/2018) | 1.8.2018 | Wortwahl; Tag der Handlung (§ 207o) |
| übrige | unverändert seit 2005 | 1.1.2005 | Anhängigkeit (§ 205) |

Die neuen Stände stehen je Absatz in `Geltung.fassungAb` (Grenztage in `ausstr_stand_einantwortung_absaetze`). Die §§ 174a, 181a, 181b, 182a und 184a gab es vorher nicht; dort ist in `fassungAb` nichts eingetragen.

## Rechtsprechung

Justiz und VfGH am 23. Dezember 2026 abgefragt; Einordnung je Treffer in den Modulköpfen. Bis zu 50 Treffer je Paragraf; § 174 hat 111 und § 178 hat 74, davon sind je die ersten 50 geladen. VfGH: G 27/2014 (§ 167 Abs 2, Antrag abgewiesen). VwGH nicht abgefragt. Nicht gefunden: Rechtssatz zum Tag, an dem die Vertretungsbefugnis bei Kuratorbestellung endet.

## Schnittstellen zu anderen Paketen

* Paket 6 (`ausstr-6`) ist eingemergt. Benutzt: `AbhandlungUnterbleiben.unterbleiben153` (gibt nie `offen`), `ZahlungsStatt.ueberlassung154`, `Todesfallverfahren.oeffnenBefugt` mit `Vertrauensperson`. `ZahlungsStatt.erbantrittNachUeberlassung` passt zu `folgen183` (Erbantrittserklärung nur bei Fortsetzung) und ist unverändert.
* `Verlassenschaftsverfahren.Ausgang.offen` steht für `einantwortung177 = offen`.

## Nicht modelliert

§ 169 Satz 2, § 178 Abs 3; die Voraussetzungen der §§ 812 bis 815 ABGB selbst; die EuErbVO; Gebühren; die Eintragung nach dem GBG; Anerkennung nach Art 45 bis 58 EuErbVO.

## Geänderte Ergebnisse

| Modul oder Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| Gesamtausgang, reif zur Einantwortung | Schalter `einantwortungsreif` | aus `einantwortung177`; neu möglich `offen`, wenn eine Voraussetzung ungeklärt ist | § 177 |
| Inventar Z 7 bei Tod vor 17.8.2015 | Inventar (Schalter `haftungBeschraenkt`) | kein Anlass | § 165 Abs 1 Z 7, § 207k Abs 3 |
| Inventar Z 4 und Z 6 | ganzes Inventar (`true`) | nur insoweit (`soweit`), bei offener Z 5 mindestens dieser Teil (`mindestensSoweit`) | § 165 Abs 1 |

## Geänderte Signaturen

* `Verlassenschaftsverfahren`: entfallen `InventarAnlass`, `inventarErforderlich`, `istBedingt`, `einzuantworten`, die Sätze `bedingt_braucht_inventar`, `minderjaehriger_pflichtteil`, `einantwortung_braucht_alle`, `ausstr_inventar_je_anlass`. Ersatz in `AussStrG.Inventar` und `AussStrG.Einantwortung`.
* `Verlassenschaftsverfahren.Lage`: Feld `einantwortungsreif : Bool := false` wird `einantwortung : Option Einantwortungslage` ohne Vorgabe.
* Aufrufer angepasst: `Faelle.HermannsTestament`, `Fragen.Testament`.
* Nach dem Review (siehe Erledigung dort): `vorlaeufigeEntziehung175` ohne `gerichtTut`; `beschlussArt31_182a` ohne `zustehtNachAnzuwendendemRecht`; `amtsbestaetigung182` ohne `buch` (`Buch182` entfällt); `wirkung181` mit `schutzberechtigtBeteiligt` und `genehmigt`, Ergebnis `Ausgang` (`Wirkung181` entfällt); `vermoegenserklaerung170` und `verzeichnis170` nehmen `Umfang165`; `Umfang165.mindestensSoweit`, `Verzeichnis170.inventarSoweit`, `Antragsteller165.erbe`; neu `kostenInventar168`, `angabeImUebergabebeschluss184`.
* `Geltung`: neue Konstanten `fassungAb165z7`, `fassungAb168Aeusserung`, `fassungAb174a`, `fassungAb178Amtswegig`, `fassungAb181Pflege`, `fassungAbEuErbVO`.
* `verify/bool_defaults.json`: `Verlassenschaftsverfahren` von 16 auf 7 gesenkt.

## Webseitenfragen

`frage_sparbuch_nachtraeglich` (§ 183), `frage_anwaltskosten_verlassenschaft` (§ 185), `frage_grundbuch_nach_einantwortung` (§ 182), in `Fragen.Testament`.

## Funktion, Stelle, tragende Worte

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `umfang165` | § 165 Abs 1 | „wenn eine bedingte Erbantrittserklärung abgegeben wurde“, „soweit auf eine Nacherbschaft Bedacht zu nehmen ist“, „erblos zufallen könnte“ |
| `aufforderungVonAmtsWegen165` | § 165 Abs 2 | „von Amts wegen“ |
| `gehoertInsVerzeichnis166` | § 166 Abs 1 | „körperlichen Sachen“, „vererblichen Rechte und Verbindlichkeiten“ |
| `gerichtEntscheidet166`, `ausscheiden166` | § 166 Abs 2 | „bestritten“, „nur dann“, „unbedenkliche Urkunden“ |
| `duldungDritter166` | § 166 Abs 3 | „Dritte“, „Zutritt“, „Besichtigung“ |
| `massstab167`, `angabenZugrundelegbar167`, `schuldenAnzufuehren167` | § 167 | „Verkehrswert“, „dreifachen Einheitswert“, „unbestrittenen und unbedenklichen Angaben“, „weitläufige Erhebungen“ |
| `oeffnenBeiInventar168`, `schaetzungBeiwohnen168`, `beiziehung168`, `gebuehrenbeschluss168` | § 168 Abs 1, 2 | „Befugnisse“, „beizuwohnen“, „außerhalb des Sprengels“, „direkt“ |
| `kostenInventar168` | § 168 Abs 3 | „Kosten der Errichtung eines Inventars“ |
| `uebermittlung169` | § 169 | „ohne Zustellnachweis“ |
| `vermoegenserklaerung170`, `verzeichnis170` | § 170 | „Ist kein Inventar zu errichten“, „tritt … an die Stelle“ |
| `wirksam171`, `amtsbestaetigung172` | §§ 171, 172 | „von allen vertretungsbefugten Erbansprechern angezeigt“, „Auf Verlangen“ |
| `kuratorBestellen173`, `befugnisAnderer173`, `abfordern173` | § 173 | „nicht oder ist ein Verfahren über das Erbrecht einzuleiten“, „erforderlichenfalls“, „endet mit der Bestellung“ |
| `laden174`, `hinwirken174`, `pflichten174a` | §§ 174, 174a | „vermutlichen Erben, Pflichtteilsberechtigten“, „allenfalls bestellte“, „Macht eine Person ein Pflegevermächtnis“ |
| `vorlaeufigeEntziehung175`, `istSeparationskurator175` | § 175 | „Es kann“, „nach Bewilligung“ |
| `verstaendigen176`, `sicherheitErforderlich176`, `erlagAufzutragen176`, `sicherheitAusQuelle176` | § 176 | „andere erbrechtliche Ansprüche“, „schutzberechtigten Personen“, „noch nicht erfüllt“, „trotz fristgebundener Aufforderung“ |
| `einantwortung177` | § 177 | „die Erben und ihre Quoten fest“, „übrigen Voraussetzungen nachgewiesen“ |
| `inhalt178`, `ausfertigung178`, `zustellen178`, `ohneBegruendungZurErbrechtsfeststellung178`, `amtsbestaetigung178` | § 178 | „gegebenenfalls“, „von Amts wegen“, „rechtliches Interesse“, „nicht Partei des Feststellungsverfahrens“, „Auf Antrag“ |
| `ueberwindetSperre179`, `verzichtVorErlassungMoeglich180`, `sofortVollziehbar180` | §§ 179, 180 | „Bestätigung der Rechtskraft“, „vor Erlassung“, „sogleich in Vollzug“ |
| `zuProtokollMoeglich181`, `wirkung181`, `genehmigungPflegschaftsgericht181`, `sinngemaess181` | § 181 | „Mehrere Erben“, „vor der Einantwortung“, „gerichtlichen Vergleichs“ (Gesetz: „vor Gericht geschlossenen Vergleichs“) |
| `anwenden181a`, `nachAussStrG181b`, `vorlegen181b` | §§ 181a, 181b | „nur insoweit“, „Soweit nicht in der EuErbVO geregelt“, „nicht besteht“ |
| `entscheidet182`, `gerichtskommissaerStelltAntrag182`, `amtsbestaetigung182`, `entsprechend182` | § 182 | „Grundbuchsgericht“, „ein Jahr nicht erheblich übersteigender Frist“, „mit Zustimmung aller Erben“ |
| `beschlussArt31_182a` | § 182a | „unbekanntes dingliches Recht“ |
| `verstaendigen183`, `folgen183`, `neuUeberGesamtwerte183`, `urkundeNachBeendigung183` | § 183 | „erst nach Beendigung“, „mit Einantwortung geendet“, „unterblieben“, „ergänzten Gesamtwerte“ |
| `angabeImUebergabebeschluss184` | § 184 Abs 2 | „sinngemäß die nach § 178 erforderlichen Angaben“ |
| `uebergabe184`, `schaetzung184`, `inventarZustellen184`, `anerkennungNachAussStrG184a` | §§ 184, 184a | „soweit sie sich der Bund aneignet“, „Antrag der Finanzprokuratur“, „nur einen Antrag auf Zustellung“ |
| `vertretungskostenErsatz185`, `oeffentlicheVerhandlung185` | § 185 | „außer im Verfahren über das Erbrecht“ |

## Mutation

`tools/mutiere.py`, `-j 1`, sechs Module (`Inventar` nach dem Nachbessern erneut): 364 Mutanten, 303 gültig, 296 getötet, 7 überlebt.

| Überlebt | Grund |
|---|---|
| `angabenZugrundelegbar167`, `einantwortung177`: Argumente von `Wertung.oder` getauscht | gleichwertig (`oder` ist symmetrisch) |
| `wirksam171`: Argumente von `spaeter` getauscht | gleichwertig (späterer von zwei Tagen) |
| `terminOeffentlich174`, `laden174`: Aufforderung und Anberaumung getauscht | gleichwertig (`&&`) |
| `ausgang`: `eintragungNoetig` und `fortsetzungsantrag` getauscht; `some .offen => none` | Ein tötender Satz würde das `offen` des § 153 aus diesem Zweig voraussetzen, das `ausstr-6` abschafft; danach ist der Tausch gleichwertig und der Arm unerreichbar. |

Definitionen ohne gültigen Mutanten (`schuldenAnzufuehren167`, `vermoegenserklaerung170`, `befugnisAnderer173`, `verstaendigen176`, `sicherheitAusQuelle176`): je ein Handmutant in einem Zweig, alle fünf getötet. Satz ohne brechenden Mutanten: `ausstr_keine_abaenderung` ist ein Abgleich mit `AussStrG.Abaenderungsantrag`.

## Nicht geprüft

* Kein Gate, kein Vollbau, kein Link-Check über alle Module.
* `verify/zitate_gate.py` meldet im Arbeitsbaum zwei Zitate in `FinStrG/Tatbestand.lean`, die dieses Paket nicht berührt; auf `main` sind sie behoben.

## Gate

Volles Gate am 23. Dezember 2026 auf `e0aea759` (Paket 7 des Außerstreitgesetzes und PR #1300 gemeinsam): alle 18 Spalten 0, Negativkontrollen eingeschlossen.
