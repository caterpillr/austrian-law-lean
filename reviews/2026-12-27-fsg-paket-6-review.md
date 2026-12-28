# Review FSG Paket 6 (ee4993913: §§ 34 bis 42 und 44)

Zweiter Leser, nur gelesen. Inoffiziell, keine Rechtsauskunft. Pfade relativ zum Repository; `F/` = `AustrianLawLean/FSG/`.

## K1: falsches Rechtsergebnis

**K1-1 Befunde-Punkt entwarnt beim Fahren.** `site/befunde.md:470`: „Nein, nach drei Tagen ist der abgenommene Führerschein nicht verloren. … Ob man bis dahin fahren darf, ist nach Ablauf der drei Tage ohne Verfahren offen.“
§ 39 Abs 5: „Das Lenken von Kraftfahrzeugen, für die der Besitz einer Lenkberechtigung vorgeschrieben ist, vor der Wiederausfolgung des vorläufig abgenommenen Führerscheines … ist unzulässig.“ (Abs 5 nennt keine Befristung; § 37 Abs 3 Z 2: mindestens 363 Euro.)
Die Gegenansicht ist ein einziges Einzelrichter-Erkenntnis (LVwG NÖ S-1816/001-2022, ganz gelesen: Abnahme wegen Übermüdung, nur Anordnung nach § 24 Abs 4, kein Entziehungsverfahren, kein Antrag; Bestrafung aufgehoben). Dagegen stehen VwGH 20. 2. 2001, 2000/11/0167 (Rechtssatz: Lenkverbot „für die Zeit zwischen der vorläufigen Abnahme des Führerscheines und der Wiederausfolgung“, nicht zu genau diesem Fall entschieden) und das im Modul selbst zitierte LVwG Steiermark 42.4-2667/2024 („bis zur Wiederausfolgung des Führerscheins daran zu halten“). Der Satz kann dazu führen, dass jemand ohne Rückgabe fährt. Er widerspricht außerdem der Fristen-Seite, der Diagramm-Seite, dem Baum und `frage_bescheinigung`.
Vorschlag: „Nach drei Tagen ist der abgenommene Führerschein nicht verloren: Sie können die Rückgabe auch später beantragen, solange kein Entziehungsverfahren läuft. Fahren Sie nicht, bevor Sie ihn zurückhaben; das Gesetz verbietet es.“ Die abweichende LVwG-Entscheidung höchstens als Zusatz („ein Gericht sah das in einem Einzelfall anders“).

**K1-2 Wiederbestellung alter Fahrprüfer: falsches „nein“.** `F/Fahrpruefer34.lean:192,207` geben `.nein`, wenn Grundausbildung oder Befähigungsprüfung fehlt. § 41a Abs 9 Satz 1: „Vor dem 19. Jänner 2013 bereits bestellte Fahrprüfer sind vom Nachweis der Grundausbildung sowie von der Verpflichtung zur Ablegung einer Befähigungsprüfung … für jene Klasse(n) ausgenommen, für die sie bereits … bestellt wurden.“ Der Satz steht als `@nicht-modelliert` „ohne eigene Rechnung“, ist aber eine Ausnahme zu genau diesen Rechnungen. Vorschlag: Eingabe „vor dem 19. 1. 2013 für diese Klasse bestellt“, mit Test.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1** `F/Fahrpruefer34.lean:153` `eigeneBerechtigungReicht [.B] .F = false` (Liste `contains`). § 34a Abs 3 Satz 2 endet „wobei § 34b Abs. 3 anzuwenden ist“, und Abs 3: „Die Prüfberechtigung für die Klassen B oder CE umfasst auch jene für die Klasse F.“ Der `@key` behauptet den ganzen Satz. Vorschlag: § 34b Abs 3 einbeziehen oder ohne Umfassung `offen`.

**K2-2** `F/Fahrpruefer34.lean:207` „weitere Klassen seit 1. Jänner 2016 so“: falsch. Die Fassung vom 1. 1. 2016 (`NOR40172288`) enthält in Z 2 noch „für den Erwerb der Prüfberechtigung für die Klasse F ist auch eine Lenkberechtigung für die Klassen B und BE ausreichend“; die Fassungen vom 31. 8. 2026 und heute nicht mehr. Für die Zeit dazwischen kann die Funktion falsch `.nein` geben. Stichtag nachziehen (wann die Ausnahme entfiel, nicht geprüft).

**K2-3** `F/Fahrpruefer34.lean:222` `pruefberechtigungUmfasst .D .D = .ja` (auch `.C .C`, `.D1 .D1`). Abs 3: D(D1) und D1E nur, „wenn er die Prüfberechtigung für die Klasse DE erworben hat“. Selbstumfassung für diese Klassen auf `offen` setzen.

**K2-4** `F/Fahrpruefer34.lean:235,254` `darfEingeteiltWerden`, `darfKlasseDAbnehmen` sagen `.ja` aus einem Teil der Voraussetzungen (§ 34a Abs 3 Satz 2 eigene gültige Lenkberechtigung, § 34b Abs 5 Satz 2 kein Einsatz bei aktiver Fahrlehrertätigkeit). Umbenennen oder `offen`. `voraussetzungenB` liest auch Abs 4a „für jene Klassen, auf die sich ihre Fahrschullehrerberechtigung erstreckt“ nicht.

**K2-5** `F/Fahrpruefer34.lean:131` `arztAusgeschlossen … = .nein` ohne „besonders geeignet“ (§ 34 Abs 1 Satz 2: „müssen für diese Begutachtung besonders geeignet sein“). Der `@key` p34/abs1/satz2 an `bestelldauerZulaessig` rechnet nur die Höchstdauer.

**K2-6** `site/fehler/fsg-41a-abs-14-verweis-34b.md` („Folge“): „Der dritte Satz desselben Absatzes nennt ausdrücklich die ‚Prüfberechtigung für die Klasse DE‘.“ Falsch: Der dritte Satz ist der über die Klasse F, DE steht im vierten. Der Absatz widerspricht sich selbst. Vorschlag: „Der vierte Satz …“. Der Befund selbst stimmt (nachgezählt: heute fünf Sätze, 2016 vier; D(D1) im vierten; Fassung 2015 drei Sätze).

**K2-7** `F/VorlaeufigeAbnahme39.lean:206` `zurueckNachZweiTagen` = `.ja`, auch wenn daneben Alkohol, Verweigerung oder ein anderer Grund vorliegt. § 39 Abs 2 gilt, wenn „wegen eines außergewöhnlichen Erregungs- oder Ermüdungszustandes“ abgenommen wurde. Zweite Voraussetzung „kein weiterer Grund“ als Eingabe. (Der Baum fragt sie ab, die Funktion nicht.) Ohne Erregung/Ermüdung liefert sie `.nein`, was wie „nicht zurück“ liest, obwohl Abs 3 bleibt.

**K2-8** `F/VorlaeufigeAbnahme39.lean:235,244` `lenkverbot` und `uebermittlungAnWohnsitzbehoerde` haben keinen Stichtag (`.ja` auch für 1990), der Kopf sagt „Vor den Stichtagen antwortet das Modell `offen`“.

**K2-9** `F/VorlaeufigeAbnahme39.lean:224` `ausfolgungAufAntrag` = `ausfolgen`, sobald kein Verfahren läuft, auch nach vollstreckbarer Entziehung (dann läuft keines mehr) oder vollstreckbarem Lenkverbot. Eingabe oder Annahme ergänzen.

**K2-10** `F/Strafen37.lean:208` `organstrafverfuegungAusgeschlossen .technischeUnterstuetzung` = `.ja` ab 2013, obwohl `strafrahmen` diese Tat vor dem 1. 9. 2026 `offen` lässt (der Tatbestand des Abs 4 Schlussteil kam erst dann).

**K2-11** `F/Strafen37.lean:192,204` `klasseDAlkohol true` → Ermahnung/Organstrafverfügung `.nein` („nicht ausgeschlossen“). Die Tat ist dann nach StVO zu bestrafen; § 37 sagt dazu nichts. `offen` oder eigener Ausgang.

**K2-12** `F/Strafen37.lean:162` `alkoholgrenzeStrafbar false true = false` ohne Klasse-D-Eingabe. Satz 2 gilt „unbeschadet des Abs. 3 Z 3“: Bei Klasse D schließt § 37a die Strafe nicht aus. Eingabe ergänzen. Der `@key` abs1/satz3 (Weg von der Grenzabfertigungsstelle) wird hier nicht gerechnet.

**K2-13** `F/AlteFuehrerscheine40.lean:175` `gruppeDGilt = true` aus „gelten längstens bis zum 1. November 2002“ (nur Höchstgrenze). Nur `false` danach, davor `offen`.

**K2-14** `F/Ermaechtigungen36.lean:186` `zuWiderrufen .nein .nein .nein = .nein`, obwohl Abs 4 Satz 3 (Abgabenrückstand) den Widerruf verlangt. `F/Ermaechtigungen36.lean:122` `wirktMit .sonstige = false`, während Z 4 „sonstige Straßenaufsichtsorgane“ nennt (dort heißt der Konstruktor `strassenaufsicht`): `.sonstige` umbenennen.

**K2-15** Baum `F/DiagrammAbnahme39.lean:76`: „am selben oder nächsten Tag“ → „nein“ schickt auch den übernächsten Tag, den das Modell `offen` lässt, ohne Hinweis in den Antrags-Zweig. Hinweis ergänzen („am übernächsten Tag fragen, ob er zurückgegeben wird“).

## K3: fehlende Prüfung

**K3-1** `site/fsg-fuehrerschein-abgenommen-diagramm.md:15`, Baum, Fristen-Seite: § 39 Abs 4 fehlt („Wird kein Entziehungsverfahren eingeleitet oder … nach Ablauf der dreitägigen Frist nicht ausgefolgt, ist er unverzüglich der Behörde zu übermitteln, in deren örtlichem Wirkungsbereich der Führerscheinbesitzer seinen Wohnsitz hat.“). Wer später beantragt, wird zur falschen Behörde geschickt. Das Baum-Ergebnis „Rückgabe beantragen“ nennt gar keine Behörde.

**K3-2** § 39 Abs 3 nennt nur den Führerschein; der Baum unterscheidet den Mopedausweis nicht („Nicht fahren: sonst mindestens 363 Euro“ gilt für ihn laut eigenem Befund nicht, und das Antragsrecht steht nur für den Führerschein).

**K3-3** Fristen in `F/VorlaeufigeAbnahme39.lean:201` von Hand (`toTag`-Differenz), entgegen der Fristenregel in AGENTS.md; weder § 33 AVG noch Wochenende/Feiertag/24. Dezember stehen als Annahme oder Lesart im Kopf.

**K3-4** Spannung `F/VorlaeufigeAbnahme39.lean:86` nennt nur die eine Seite; VwGH 2000/11/0167 (Rechtssatz zu Abs 5) und LVwG Steiermark 42.4-2667/2024 dazustellen (siehe K1-1).

**K3-5** `F/Strafen37.lean:97`: nur eine Tat je Aufruf; dass mehrere Tatbestände zusammentreffen können (etwa abgenommen und ohne Klasse), steht weder als Annahme noch unter „Nicht modelliert“.

**K3-6** `F/AlteFuehrerscheine40.lean:252` `busAusnahmeKlasseC` verlangt keine heute noch bestehende Klasse C oder Gruppe C (§ 41a Abs 15: „mit einer Lenkberechtigung für die Klasse C … zu lenken“).

**K3-7** Satzname `frage_ermahnung` (`Fragen/FuehrerscheinAbnahme.lean`) gibt es auch in `Fragen/SozialhilfeKaernten.lean`.

**K3-8** § 37a: `stellen.py` zählt 0 von 2 Sätzen. Zur Vollständigkeit: `@key` für Satz 1 an der Funktion in `StVO/Alkohol` (samt Ersatzfreiheitsstrafe bis sechs Wochen und dem Vorbehalt § 99 Abs 1 bis 1b), Satz 2 als `@nicht-modelliert` (Bemessung).

**K3-9** Keine Verweise auf Paket 5: `VorlaeufigeAbnahme39` nennt nur `FSG/Entziehung`, nicht `FSG/EntziehungEnde27` (§ 29 Abs 3 und 4, Lenken vor Ausfolgung) und `FSG/DiagrammFuehrerscheinZurueck`; `sicherheitImRahmen` nennt `VStG/Sicherheit37` nicht. Widersprüche zu Paket 5 wurden nicht gefunden.

## K4: Text

* `site/befunde.md:470-471`: Aussagesätze statt „Nein, …“/„Nicht unbedingt, …“ ohne Frage: „Nach drei Tagen ist der abgenommene Führerschein nicht verloren.“ (Rest wie K1-1) und „Nicht jedes Fahren ohne passende Klasse kostet mindestens 363 Euro.“
* `F/DiagrammAbnahme39.lean:86`: „Nicht fahren: mindestens 726 Euro Geldstrafe“ → „Nicht fahren: sonst mindestens …“.
* `Fragen/FuehrerscheinAbnahme.lean`: Die Antworten nennen Österreich nur in der Frage. Bei „mindestens 20/363 Euro“ fehlt, dass es die gesetzliche Mindeststrafe ist (§ 20 VStG kann sie unterschreiten, so auch der Modulkopf). `frage_uebermuedung`: „wenn kein anderer Grund vorliegt“ ergänzen.
* `StVO/Alkohol.lean`: Der Konstruktor `nichtModelliert` steht jetzt für eine modellierte Strafe.

Antworten sonst: klares Wort zuerst, höchstens fünf Sätze, „Sie“, Theoreme decken sie; keine Doppelung mit `Fragen/FuehrerscheinEntzug`.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `strafrahmen` | § 37 Abs 1 bis 4 | stimmt (Beträge in Fassungen 19. 1. 2013, 31. 8. 2026 und heute gleich) |
| `alkoholgrenzeStrafbar` | § 37 Abs 1 S 2, 3 | Abweichung (K2-12) |
| `versuchStrafbar`, `freiheitsstrafe` | Abs 1 S 4, Abs 2 | stimmt |
| `ermahnungAusgeschlossen`, `organstraf…` | Abs 5 | Abweichung (K2-10, K2-11) |
| `sicherheitImRahmen` | Abs 7 | stimmt |
| `abnahmeWegenZustand`, `…Entzug`, `…Zweitdokument`, `…Tempo`, `bescheinigungVollstaendig`, `nichtMitgefuehrt…` | § 39 Abs 1, 1a | stimmt (0,8 g/l, 0,4 mg/l „oder mehr“; „deutlich zu erkennen“; „haben“; Tempo mit Technik und Entziehung; Vorfassung 2013 bestätigt) |
| `zurueckNachZweiTagen` | Abs 2 | Abweichung (K2-7) |
| `ausfolgungAufAntrag` | Abs 3 | Abweichung (K2-9) |
| `uebermittlung…` | Abs 4 | Wortlaut stimmt, Stichtag fehlt (K2-8) |
| `lenkverbot` | Abs 5 | Abweichung: `offen` nur aus LVwG (belegt als Spannung), Stichtag fehlt |
| `darfHindern`, `zwangsmassnahme…` | § 38 Abs 1, 2 | stimmt („berechtigt“; Aufhebung beide Gründe) |
| `bestelldauer`, `arzt…`, `eigenschaftFehlt`, `bedienstet…`, `keinGebrauch`, `audit…`, `ersteWeiterbildungBis` | §§ 34, 34a, 34b, 41a Abs 9 | stimmt außer K2-5 |
| `eigeneBerechtigungReicht`, `voraussetzungenB/Weitere`, `pruefberechtigungUmfasst`, `darf…` | §§ 34a, 34b, 41a Abs 14 | K1-2, K2-1 bis K2-4 |
| `behoerde…`, `wirktMit`, `zustaendig`, `zuErteilen`, `stufeBeiVerweigerung`, `neuerAntrag…`, `widerrufWegenAbgaben` | §§ 35, 36 | stimmt außer K2-14 |
| `klasseBeimUmtausch` bis `p6Z4a…` (ohne die zwei genannten) | §§ 40, 41a | stimmt (2033, C ab 45 mit 36 Monaten, Mopedausweis, Wiedererteilung ab 24) |

## Geprüft ohne Befund

* `stand/`: keine Zeile verloren; die im Kopf genannten Dokumentnummern sind vorhanden.
* `stellen.py --streng` 0 Fehler; `hinweise.py` 0; `kernlogik.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests` grün; `zitate.py` (mit Netz) OK für die vier Module mit Zitaten. `zitate.py --offline` über alle geänderten Dateien meldet Treffer nur als Bestand in Sammeldateien (angezeigte Zeilen gehören nicht zum Paket, nicht alle 69 einzeln nachgesehen).
* Altersgrenze 27 (§ 34b Abs 1 Z 3) und der Fristen-Hinweis zu Abs 2 und 3 stimmen, vorbehaltlich K3-1.
* CORRECTIONS.md: kein veröffentlichtes Ergebnis geändert.
* `site/build.py`: nur ergänzt.

## Abweichung vom Auftrag

Eine VwGH-Abfrage zu § 39 lief mit `--text` und hat rund 37 Einzelabrufe ausgelöst (dazu 2 für das LVwG-Erkenntnis), also deutlich mehr als 12. Danach keine weiteren Judikatursuchen.

## Nicht geprüft

* VwGH zu § 37 Abs 3 Z 1 und Abs 4 (nur bei aufrechter Entziehung); LVwG-Suche zu §§ 37, 38, 39; OGH, OLG, VfGH; die „nichts gefunden“-Vermerke (nur „37 Treffer VwGH § 39“ bestätigt).
* Rechtssätze und Entscheidungen außerhalb von S-1816 nicht im Volltext; Einordnung als tragend/obiter nur dort und über `zitate.py` (Wortlaut, ECLI).
* Beträge gegen das BGBl (nur RIS-Fassungen), Materialien zu § 41a Abs 14.
* §§ 41, 43 im Einzelnen; §§ 42, 44 nur über die Abdeckung; `site/module.md` und SVG nicht Zeile für Zeile; kein Bau, keine Mutation, keine Webseite.

## Erledigung

Alle Befunde wurden am Normtext (RIS) nachgeprüft; alle tragen. Kein Gate, kein Vollbau.

### K1

* **K1-1:** `lenkverbot` gibt bis zur Rückgabe `ja` (§ 39 Abs 5; VwGH 2000/11/0167). Beispiel: Abnahme am 1. Dezember, Kontrolle am 5. Dezember ohne Verfahren und Antrag: früher `offen`, jetzt `ja`. Das LVwG NÖ steht nur noch als abweichender Einzelfall in der Spannung. Baum, Diagrammseite, Fristen-Hinweis, Befunde-Punkt und Antworten sagen: nicht fahren, bis er zurück ist. § 29 Abs 4 (`FSG/EntziehungEnde27`) passt dazu.
* **K1-2:** Neue Eingabe „vor dem 19. Jänner 2013 für diese Klasse bestellt“. Beispiel: ohne Grundausbildung und Prüfung, aber alt für B bestellt: früher `nein`, jetzt `ja` (`fsg_pruefer_alt_bestellt`). Bei weiteren Klassen ist eine fehlende Prüferausbildung `offen`, weil § 41a Abs 9 die Grundausbildung nennt.

### K2

* **K2-1:** § 34b Abs 3 steht in einer Tabelle (`abs3Tabelle`); die eigene Lenkberechtigung benützt sie. Beispiel: B deckt F, früher `false`, jetzt `ja`.
* **K2-2:** Die F-Ausnahme steht in der Fassung vom 1. Jänner 2019 (`NOR40172288`), in der vom 31. August 2019 (`NOR40216168`) nicht mehr; dazwischen `offen`. Beispiel: nur B und BE am 1. Jänner 2019 `ja`, früher `nein`.
* **K2-3:** Selbstumfassung für Klassen, für die Abs 3 eine andere Berechtigung verlangt (auch A1, A2): `offen`. Beispiel: D für D früher `ja`.
* **K2-4:** `pruefpauseHindertNicht` und `klasseDBerechtigungReicht` statt `darf…`. Abs 4a liest jetzt, ob sich die Fahrschullehrerberechtigung auf B erstreckt.
* **K2-5:** `arztAusgeschlossen` fragt nach der besonderen Eignung.
* **K2-6:** Fehlerseite: vierter Satz.
* **K2-7:** Eingabe „kein weiterer Abnahmegrund“, Ausgang `nurNachAbs3`. Beispiel: Übermüdung und Alkohol früher `ja`.
* **K2-8, K2-10:** Stichtage über `FSG/Stichtag`. Beispiel: `lenkverbot` für 2013-01-18 jetzt `offen`; Organstrafverfügung bei technischer Unterstützung vor dem 1. September 2026 `offen`.
* **K2-9:** Vollstreckbare Entziehung oder vollstreckbares Lenkverbot schließt die Ausfolgung aus.
* **K2-11:** Klasse D mit StVO-Verstoß: Ermahnung und Organstrafverfügung `offen`.
* **K2-12:** Eingabe Klasse D; nur § 99 Abs 1 bis 1b StVO schließt dann aus. Beispiel: Klasse D mit 0,6 Promille (§ 37a) bleibt strafbar, früher nicht.
* **K2-13:** `gruppeDGilt` nach dem 1. November 2002 `nein`, davor `offen`.
* **K2-14:** `zuWiderrufen` erfasst den Abgabenrückstand; Konstruktoren `sonstigeStrassenaufsicht` und `anderesOrgan`.
* **K2-15:** Der Baum fragt nach dem übernächsten Tag (12 Knoten).

### K3

* **K3-1:** Baum, Seite und Fristen-Hinweis nennen die Behörde am Ort der Abnahme und nach den drei Tagen die am Wohnsitz.
* **K3-2:** Mopedausweis: § 41a Abs 6 lässt ihn in Österreich als Führerschein gelten, § 37 Abs 3 Z 2 und § 39 Abs 3 nennen ihn nicht. Strafrahmen, Ermahnung und Organstrafverfügung sind deshalb `offen` (früher: ab 36 Euro, „nein“). Der Baum nennt die 363 Euro nur beim Führerschein.
* **K3-3:** `binnenDreiTagen` rechnet mit `AVG/Fristen` (beide Lesarten zum Abnahmetag, Ende rückt nach § 33 Abs 2 AVG, Lesart); die zwei Tage rücken nicht. Annahmen im Kopf.
* **K3-4:** Spannung mit beiden Seiten.
* **K3-5:** Annahme „eine Tat“ in Kopf und Docstring; Zusammentreffen unter „Nicht modelliert“.
* **K3-6:** Eingabe „Klasse oder Gruppe C besteht“.
* **K3-7:** Satz heißt `frage_abgenommen_ermahnung`.
* **K3-8:** `strafrahmen37a` in `FSG/Strafen37` (Satz 1), Satz 2 `@nicht-modelliert`; `StVO/Alkohol.Sanktion.nachParagraf37` statt `nichtModelliert`.
* **K3-9:** Verweise auf `FSG/EntziehungEnde27`, `FSG/DiagrammFuehrerscheinZurueck`, `VStG/Sicherheit37`.

### K4

Umgesetzt: Befunde als Aussagesätze, „sonst mindestens“ im Baum, „gesetzliche Mindeststrafe“ und „kein anderer Grund“ in den Antworten.

### Nachgeholt

* VwGH zu § 37 Abs 4 Z 1: Ro 2025/11/0005 (Rechtssatz J01): Wird der Entziehungsbescheid aufgehoben, ist eine spätere Bestrafung rechtswidrig. Das Modell nimmt eine noch bestehende Entziehung an. Ra 2025/11/0205 (L02) gelesen, ohne Änderung.
* VwGH zu § 37 Abs 3 Z 1: sechs Treffer in den Rechtssätzen, nur die Liste durchgesehen.
* Geänderte Signaturen (alle in den neuen Modulen): `lenkverbot` (ohne Verfahren), `zurueckNachZweiTagen`, `ausfolgungAufAntrag` und `uebermittlungAnWohnsitzbehoerde` (mit Kalender), `alkoholgrenzeStrafbar`, `arztAusgeschlossen`, `eigeneBerechtigungReicht`, `voraussetzungenWeitere`, `BewerberB` (zwei Felder), `zuWiderrufen`, `gruppeDGilt`, `busAusnahmeKlasseC`.
* Veröffentlichte Ergebnisse ändern sich nicht, daher keine CORRECTIONS-Zeile.

### Mutation

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `VorlaeufigeAbnahme39` | 158 | 152 | 6 |
| `Strafen37` | 143 | 140 | 3 |
| `Fahrpruefer34` | 204 | 184 | 20 |
| `Ermaechtigungen36` | 52 | 46 | 6 |
| `AlteFuehrerscheine40` | 125 | 123 | 2 |
| `DiagrammAbnahme39` | 46 | 46 | 0 |

Die Überlebenden sind vertauschte Glieder von `und`/`oder` oder einer Addition, Testwerte (`heute`, `guter`) und in `gruppeCUntersuchungBis` der Grenztag mit gleichem Datum in beiden Zweigen. Ausnahme: In `pruefberechtigungUmfasst` waren eine Stichtagsabfrage doppelt und ein Testfall offen; beides ist behoben und für diese Funktion und `abs3Tabelle` nachgeprüft (einziger Rest, `.A2`, danach mit einem Testfall abgedeckt, ohne weiteren Mutationslauf).

### Offen

* Ob auch der Mopedausweis unter § 37 Abs 3 Z 2 und § 39 Abs 3 fällt, und der Abnahmetag bei den zwei und drei Tagen.
* Die F-Ausnahme zwischen 2. Jänner und 30. August 2019.
* Materialien, Webseitenbau, Gate.
