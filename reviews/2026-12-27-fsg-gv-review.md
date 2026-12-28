# Review FSG-GV, §§ 10 und 12 bis 25 (Paket-Commit `dd825be8c`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

**Ergebnis: nicht mergen, bevor die K1 behoben sind.** K1: 3, K2: 9, K3: 6, K4: 6. Falsche Ergebnisse und Fragen stehen zuerst. Zeilenangaben beziehen sich auf `AustrianLawLean/`, sofern nicht `site/` davorsteht.

## K1: falsche Ergebnisse

### K1-1 Einziger Anfall im Schlaf oder ohne Bewusstseinsstörung: Epilepsie wird nicht gefragt
`FSGGV/Anfaelle12.lean:242` `nurOhneBewusstsein`; `FSGGV/DiagrammAnfall.lean:90` (`schlafTeil`); `site/dot/anfall.dot`.
§ 12a Abs 4 Satz 1: „… wenn dieses Krankheitsmuster über einen Zeitraum von einem Jahr ab dem ersten Anfall beobachtet wurde, es sei denn, dass die Erteilung oder Belassung einer Lenkberechtigung für die Gruppe 1 gemäß Abs. 2 zu einem früherem Zeitpunkt möglich ist.“
§ 12a Abs 3 Satz 1: „Personen, die an einer Epilepsie leiden (… ein nicht provozierter Anfall und im EEG epilepsietypische Veränderungen und/oder im MRT nachweisbare ursächliche strukturelle Läsion) … kann eine Lenkberechtigung der Gruppe 1 nach einer anfallsfreien Zeit von einem Jahr … erteilt oder belassen werden.“
`einziger = true` führt ungeprüft auf Abs 2 (`zeitErfuellt .eins .erstanfall`). Das widerspricht dem eigenen `fall 1 1 .ja = some .mehrereOderEpilepsie`.
Fall: ein Schlafanfall mit epilepsietypischem EEG, sechs Monate her, Stellungnahme befürwortet. Modell `unterBedingungen`, Baum (Schlaf ja, ein Jahr beobachtet nein, nur ein Anfall ja, sechs Monate ja) ‚Möglich‘. Richtig: noch nicht, ein Jahr.
Vorschlag: statt `einziger : Bool` den `Fall` (oder Zahl und EEG/MRT) als Eingabe; im Baum im Schlafzweig zuerst ‚Epilepsie festgestellt?‘; Test.

### K1-2 Frage und Befund ‚erster epileptischer Anfall‘: sechs Monate ohne die Epilepsie-Bedingung
`Fragen/FuehrerscheinKrankheit.lean:20`, `site/befunde.md:472`.
Antwort: „Nach sechs anfallsfreien Monaten kann die Behörde die Lenkberechtigung der Gruppe 1 erteilen oder belassen …“. Nach § 12a Abs 3 Satz 1 (oben) gilt schon beim ersten nicht provozierten Anfall ein Jahr, wenn EEG oder MRT auf Epilepsie weisen. Wer ‚zum ersten Mal einen epileptischen Anfall‘ hatte, ist dafür der naheliegende Fall.
Vorschlag: „Zeigen EEG oder MRT Zeichen einer Epilepsie, ist es ein Jahr.“ In beiden Texten; bei Lkw und Bus dann zehn Jahre.

### K1-3 Herzschrittmacher: § 16 Abs 1 (Implantat) fehlt
`Fragen/FuehrerscheinKrankheit.lean:28`, `FSGGV/Herz10.lean:27`.
Antwort: „Den Einbau oder Tausch eines Schrittmachers nennt die Gesundheitsverordnung nur für Lkw und Bus … Für das Auto regelt sie den Einbau selbst nicht“.
§ 16 Abs 1: „Personen, an denen eine Organtransplantation vorgenommen wurde oder die ein Implantat erhalten haben, darf, wenn sich dies auf die Fahrtüchtigkeit auswirken kann, eine Lenkberechtigung nur nach einer befürwortenden Stellungnahme eines zuständigen Facharztes … erteilt oder belassen werden.“
Ein Schrittmacher ist ein Implantat; `Psyche13.implantat` rechnet die Regel im selben Paket. Die Aussage ist falsch und lässt glauben, der Einbau sei beim Auto ohne Belang. Der Modulkopf nennt für die andere Gruppe nur § 5 Abs 1 Z 1 und § 3.
Vorschlag: „Nicht unbedingt. Kann sich der Schrittmacher auf die Fahrtüchtigkeit auswirken, braucht es auch für das Auto eine befürwortende fachärztliche Stellungnahme (§ 16 Abs 1).“ Satz über `implantat`, Kopf ergänzen.

## K2: unehrliche Typen, Umkehrschlüsse, Widersprüche

### K2-1 Baum ‚Offen: Früher ist möglich‘ ohne Stellungnahme; Modell sagt ausgeschlossen
`FSGGV/DiagrammAnfall.lean:88` (`erstTeil`), `:112` (`modell`).
Der Zweig `ausnahme = ja` endet in `vielleichtFrueher`, ohne nach der Stellungnahme zu fragen. Mit `stellungnahme = false` liefert `modell` `nichtErteilbar`, das Blatt sagt ‚Offen: Früher ist möglich, aber nur wenn die Behörde zustimmt‘. § 12a Abs 1 Satz 1: „nur unter Einbeziehung einer befürwortenden fachärztlichen Stellungnahme“.
Vorschlag: auch hier die Stellungnahme fragen.

### K2-2 Provozierter Anfall: zweite Voraussetzung fehlt in Baum und Seite
`site/anfall-diagramm.md:15`, Blatt-Frage `fragAusnahme`.
§ 12a Abs 2 Satz 2: „… auf eine erkennbare und vermeidbare Ursache zurückzuführen ist, deren Auftreten am Steuer unwahrscheinlich ist (provozierter Anfall).“ Beide Texte nennen nur ‚erkennbare, vermeidbare Ursache‘.

### K2-3 §§ 13 bis 16 und 18 bis 22 antworten für jedes Datum
`Psyche13.lean` (gar kein Datum, Kopf Z. 7 ohne Geltungsbeginn), `Verkehrspsychologie17.lean` (§§ 18 bis 21), `AerzteKosten22.lean` (§ 22).
Aus den RIS-Daten: §§ 13, 14, 15 gelten in dieser Fassung seit 20. November 2002 (BGBl. II Nr. 427/2002; `NOR40037067` bis `NOR40037069` gelesen). Aus § 25: § 18 Abs 4 seit 1. März 2018 (Abs 7); § 18 Abs 5 und 5a, § 19 Abs 5, § 20 Abs 1 seit 1. September 2016 (Abs 6); § 20 Abs 2 seit 1. August 2024 (Abs 10); § 22 Abs 4 seit 1. September 2019 (Abs 8). § 16 (`NOR12158018`, nicht neu abgerufen) ist vermutlich die Stammfassung vom 1. November 1997.
`zuweisungAmtsarzt`, `volleUntersuchungNachScreening`, `ausbildungErfuellt` und alle Funktionen in `Psyche13` antworten auch für früher mit dem heutigen Text.
Vorschlag: Stichtag mit `offen`, oder wenigstens im Kopf ‚gilt für den heutigen Text‘ mit den Daten. Die Begründung zu `p25/abs1-6` (‚Daten in den Modulen genannt‘) trifft für diese Module nicht zu.

### K2-4 `nichtErteilbar` beim ‚Belassen‘ ohne § 3 Abs 4
`Herz10`, `Anfaelle12`, `Psyche13`.
§ 3 Abs 4: „Besitzer einer Lenkberechtigung, bei denen Erkrankungen oder Behinderungen festgestellt wurden, die nach den nachfolgenden Bestimmungen die Eignung … ausschließen würden, gelten dann als geeignet … der Gruppe 1, wenn sie“ (zwei Jahre gelenkt, Ausgleich durch Geübtheit). `Eignung.geuebtheit` rechnet das, die neuen Module erwähnen es nicht. Ob Geübtheit eine Krankheit ausgleichen kann, ist Sache des Gutachtens.
Vorschlag: ein Satz unter ‚Annahmen‘ je Modul.

### K2-5 Alkoholabhängigkeit und ‚aus medizinischen Gründen‘
`Psyche13.lean:102` `abhaengig`. § 14 Abs 4 betrifft Personen, die „aus medizinischen Gründen Sucht- oder Arzneimittel erhalten“. Die Funktion nimmt nur ‚abhängig‘, ohne Mittel: Ein Alkoholabhängiger, der daneben verordnete Schmerzmittel bekommt, ergäbe mit den Eingaben `.ja .ja .ja` `unterBedingungen`.
Vorschlag: Eingabe und Doc auf ‚abhängig von dem verordneten Mittel‘ fassen.

### K2-6 ‚Ohne Fahren‘ steht nicht im Rechtssatz
`Psyche13.lean:31` (VwGH Ro 2023/11/0002). Der Rechtssatz (gelesen) sagt, für gehäuften Missbrauch „von Suchtmitteln“ genüge „nicht ein gelegentlicher wiederholter Missbrauch“. Der Kopf folgert: ‚Gelegentlicher Konsum ohne Fahren führt also nicht schon deshalb zu § 14 Abs 5.‘ Vom Fahren steht dort nichts.
Vorschlag: ‚ohne Fahren‘ streichen, ‚Suchtmittel‘ nennen.

### K2-7 `ja` und `nein` aus notwendiger Bedingung oder Schweigen
* `Verkehrspsychologie17.lean:149` `zweiteUntersuchungZulaessig true true = .ja`: „darf nur auf ausdrückliche Anordnung“ ist notwendig, nicht hinreichend.
* `Psyche13.lean:172` `psychiatrischeStellungnahmeNoetig .nein .nein = .nein`: §§ 13 und 14 Abs 1 sagen nicht, dass sonst keine verlangt werden darf (vgl. § 3 Abs 3, § 14 Abs 3).
* `AerzteKosten22.lean:84` `zuweisungAmtsarzt` gibt `false`, wo § 22 Abs 4 schweigt.
Vorschlag: `Wertung` mit `offen`, oder Funktionsname und Doc enger (‚nach § … geboten‘).

### K2-8 Schmerzmittel: ‚Darf ich behalten?‘
`Fragen/FuehrerscheinKrankheit.lean:45`. § 14 Abs 4 sagt „darf nach einer befürwortenden fachärztlichen Stellungnahme“, die Antwort setzt ‚nur‘ ein und sagt ‚Ohne diese Stellungnahme geht es nicht‘, ohne die Lesart zu kennzeichnen. Sie trennt nicht zwischen ‚Führerschein behalten‘ (bis die Behörde entscheidet, bleibt er) und ‚heute fahrtauglich‘.
Vorschlag: „Offen. Wer solche Mittel bekommt, braucht für die Lenkberechtigung eine befürwortende fachärztliche Stellungnahme. Unabhängig davon dürfen Sie nicht fahren, wenn Sie beeinträchtigt sind.“ (§ 58 Abs 1 StVO, hier nicht am Text geprüft).

### K2-9 ‚Noch nicht‘ nach Absetzen der Medikamente
Blatt `wartenTherapie`: ‚Erst wieder wirksam behandeln und drei Monate ohne Anfall.‘ § 12a Abs 5 ist eine Erleichterung bei „Wiederaufnahme der zuvor wirksamen Behandlung“. Wer auf eine andere Behandlung umgestellt wird, ist damit nicht gesagt; ob dann Abs 3 (ein Jahr) greift, sagt der Text nicht. Das Blatt stellt die drei Monate mit der früheren Behandlung als einzigen Weg dar.
Vorschlag: Blatt ‚Offen‘ für ‚andere Behandlung‘.

## K3: fehlende Prüfung

* **K3-1 `@key` mit halber Rechnung:** `Verkehrspsychologie17.lean:187` `ausbildungErfuellt` trägt `p20/abs3/satz1` und rechnet die vier Jahre nicht (`ausbildnerBefugt` hat keinen Key); `:154` `verbesserungZusatzCent` = 0 trägt `p18/abs5a/satz1` (Zurückstellung nicht gerechnet); `:183` `intervisionMindestStunden` trägt `p19/abs4/satz1` und Z 1 bis 4; `Sehen.lean:261` `doppeltsehenOderNystagmus` trägt `p8/abs5` ohne Auflage, fünf Jahre und Abs 4; `Zucker.lean:229` `entscheidung` trägt `p11/abs4/satz1`, obwohl der Fall außerhalb des Wachzustands laut Doc nicht modelliert ist.
* **K3-2** `fsggv_anfall_baum_wie_modell` prüft nur ‚möglich‘ gegen ‚unter Bedingungen‘. Ob ein Blatt ‚noch nicht‘, ‚ohne Stellungnahme‘ oder ‚offen‘ richtig ist, belegt er nicht (siehe K2-1); `fsggv_anfall_jedes_blatt` wertet nur den Baum aus. `modell` ist zudem eigens für den Vergleich geschrieben (21 überlebende Mutanten laut Autor). Vorschlag: drei Ausgänge vergleichen.
* **K3-3** Satzname doppelt: `zuweisung_faelle` in `AerzteKosten22.lean:103` und `BVG/Mandatare.lean` (`doppelte-saetze.py`).
* **K3-4** Unmögliche Eingaben entschieden: `nurOhneBewusstsein true` mit verschiedenem `erster` und `letzter` oder `erster` nach `letzter` liefert ein Ergebnis (über die Jahresbeobachtung sogar `unterBedingungen` bei einem ‚einzigen‘ Anfall von gestern). `kostenNachAnmeldung` mit Anmeldung nach der Untersuchung ebenso.
* **K3-5** Sätze ohne Gehalt für das Modul: letzter Teil von `sucht_frueher` (`Psyche13.lean:131`, prüft nur `kontrolleOhneBefristung`), `herz_kontrolle_nie_allein`. `sucht_schwelle_wie_fsg24` (`Psyche13.lean:143`) behauptet „dieselbe Untersuchung“; bewiesen sind nur zwei getrennte Werte.
* **K3-6** `Herz10.herz` mit `.abs3` ist immer `offen` (keine Position); `folge .abs3` ist über `herz` nicht erreichbar, der Doc-Text sagt das nicht.

## K4: Text

1. `Anfaelle12`, Kopf: ‚LVwG zur Norm FSG-GV 1997 §12a (0 Treffer)‘. Die Volltextsuche findet drei Entscheidungen, etwa LVwG Tirol 29. 6. 2018, LVwG-2018/31/0326-5 (dort als „FSG-GV §12a“ erfasst; nur angelesen).
2. `site/befunde.md:474` ‚Hausarzt … meist nicht‘: ‚meist‘ deckt nichts. Besser ‚Nein, wenn er Sie in den letzten fünf Jahren regelmäßig betreut hat.‘
3. `Herz10.lean:23` (2005/11/0120): Der Rechtssatz sagt „ohne Untersuchung der Umstände … nicht von vornherein“; beides fehlt, und ‚(Lenkberechtigung zu befristen)‘ ist unverständlich.
4. Blatt ‚Möglich‘: ‚höchstens fünf Jahre, mit Kontrollen‘ auch bei einem Anfall vor mehr als fünf Jahren (dagegen VwGH L06, im Modulkopf zitiert); die amtsärztliche Nachuntersuchung (§ 2 Abs 1) fehlt in Blatt und Seite.
5. Die früheren Beträge lassen sich mit einem Abruf ergänzen: `NOR40235148` (Fassung 31. 7. 2024): Screening 130, Leistungsfähigkeit 181, volle Untersuchung **363**, Untersuchung nach § 18 Abs 4a 181 Euro (Geltungsbeginn nach § 25 Abs 9: 1. Juli 2021).
6. Die Lesart ‚darf nur … wenn‘ bei § 15 Abs 1 und § 14 Abs 4 und 5 (Wortlaut ohne ‚nur‘) sollte unter ‚Annahmen‘ stehen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `nervensystem`, `verschlechterung` | § 12 | stimmt |
| `epilepsie`, `fall`, `zeitraumMonate`, `verkuerzbar`, `zeitErfuellt` | § 12a Abs 2, 3 | stimmt |
| `gruppeZweiBesonders`, `nachAnfall`, `folgeNachAnfall`, `erhoehtesRisiko` | § 12a Abs 1, 6 | stimmt |
| `nurOhneBewusstsein` | § 12a Abs 4 | Abweichung (K1-1) |
| `nachTherapieAbbruch` | § 12a Abs 5 | stimmt |
| `schwere`, `apnoeVerdacht`, `apnoe` | § 12b | stimmt |
| `Herz10.folge`, `abs1Liste`, `abs2Liste`, `nyhaAbsatz`, Messwerte, `hcmAbs2`, `klappeEins`, `klappeZwei` | § 10 (23 und 9 Ziffern, Gruppen, Schwellen, und/oder) | stimmt |
| `ausreichendFrei`, `schwereStoerung`, `beeintraechtigtGefahren`, `niere`, `implantat`, `anderesLeiden`, `stellungnahmeWegenAlkohol` | §§ 13 bis 16 | stimmt |
| `abhaengig`, `medizinisch`, `frueher`, `psychiatrischeStellungnahmeNoetig` | § 14 | K2-5, K2-7, K4-6 |
| `verlangtNach…`, `bereitschaftMangelt`, `klasseVerlangt`, `darfExplorationFuehren`, `darfUebermittelt`, `stelleVoraussetzungen`, `nachAusscheiden`, `jahrespflichtErfuellt` | §§ 17 bis 20 | stimmt (Stichtage: K2-3) |
| `zweiteUntersuchungZulaessig` | § 18 Abs 5 | K2-7 |
| `zuBestellen`, `darfUntersuchen`, `fortbildungGenuegt`, `honorarArzt`, `gebuehrAmtsarzt`, `aufteilung`, `kostenPsychologie`, `darfAlteCVerlaengern` | §§ 22 bis 24 | stimmt; `gebuehrAmtsarzt` setzt den Anlass nach Abs 2 voraus, ohne ihn als Eingabe zu haben |
| `stellungnahmenBeiVerdacht` | § 5 Abs 2 | stimmt |

## Antworten auf die Fragen

* **0:** `stand/` nur ergänzt, alle in den Köpfen genannten Dokumentnummern vorhanden. `@key`: nicht überall (K3-1).
* **1:** Falsche Entwarnungen: K1-1, K1-2, K1-3.
* **2:** Jeder Pfad zu ‚Möglich‘ fragt die Stellungnahme und sagt ‚höchstens fünf Jahre‘ und ‚Die Behörde kann‘. ‚Nur Gruppe 1‘ steht deutlich auf der Seite. Falsch ist der Schlafzweig (K1-1), dazu K2-1, K2-2, K2-9. Der Satz belegt nicht jedes Blatt (K3-2).
* **3:** Beginn jeder Zeit, Randtage (Folgetag, als Lesart gekennzeichnet), Schwellen 15/30, drei und ein Jahr stimmen. Ausnahme K1-1.
* **4:** Keine Abweichung.
* **5:** K2-3, K2-5 bis K2-8. 1,6 Promille und 0,8 mg/l stimmen; § 24 Abs 3 FSG verlangt zusätzlich das Gutachten, wie gesagt (aber K3-5). ‚insbesondere‘ und ‚dreimal in fünf Jahren‘ stimmen.
* **6:** Beträge 35, 50, 30, 47,20, 18, 17, 130, 181, 300, 480, 145, 363, 60 stimmen mit dem RIS-Text; Aufteilung 3540/1180 und 2265/755 nachgerechnet; Umsatzsteuer-Hinweis vorhanden. Befangenheit und Ausnahmen der Zuweisung stimmen. Frühere Gebühr: ja (K4-5). Anl. 1: Das PDF unter der Dokumentnummer enthält nur das Datenblatt.
* **7:** Fehlerseite stimmt: § 2 Abs 2 Satz 2 nennt weiter „Z 1 und 2“, Z 2 ist seit 1. September 2016 außer Kraft (§ 25 Abs 6). Befunde-Seite: K1-2, K4-2; Schlafapnoe und Beträge-Zeilen stimmen. Fristen-Seite: nichts nötig. Es sind Wartezeiten, man kann nichts versäumen; ein Eintrag dort würde eher verwirren.
* **8:** `stellen.py --streng` ohne Fehler (die 19 Warnungen betreffen andere Gesetze). `@nicht-modelliert`: § 22 Abs 6 und 7 Satz 1, § 24, § 12a Abs 1 Satz 2, § 19 Abs 5, § 20 Abs 3 Satz 2 tragen; § 18 Abs 4 Satz 3 ist nur eine Anmerkung; `p25/abs1-6` siehe K2-3. Die neuen Felder in `Folge` sagen mit ihren Voreinstellungen für § 11 nichts Falsches. Kein CORRECTIONS-Eintrag nötig (`wartefristFruehestens` rechnet gleich).
* **9:** Alle sechs haben Frage und Antwort, höchstens fünf Sätze, ‚Österreich‘; keine Doppelung mit `Fragen/Lenkberechtigung` oder Fall 6.21 gesehen (nur Frageliste und Fallkopf verglichen). Inhaltlich K1-2, K1-3, K2-8.
* **10:** Alle geprüften ECLI passen zu ihrem Inhalt (die RIS-Dokumentnummern zählen anders als die ECLI). Zitate online ohne Befund. Eigene Fehler: K2-6, K4-1, K4-3.

## Eigene Beispiele am Grenzwert

* Erstanfall 31. 8. 2026: sechs Monate enden mit Februar 2027, ab 1. März 2027 `unterBedingungen`.
* § 10 Abs 1 Z 14: 55 mm trifft nicht, 56 mm trifft. § 14 Abs 2: 1,59 ‰ nein, 1,60 ‰ ja.
* § 19 Abs 6: sechs keine Folge, fünf ergänzen, zwei entziehen.
* § 23 Abs 2 nach Zuweisung: 47,20 − 17 = 30,20 Euro; 22,65 und 7,55.
* Übergang: `kostenPsychologie` 31. 7. 2024 `none`; `Psyche13` hat kein Datum (K2-3).

## Rechtsprechung: eigene Suche

11 Abrufe in Suche und Volltext: VwGH zur Norm § 12a (6, wie im Kopf); LVwG Volltext § 12a (3), § 17 (135, nur Liste), § 16/Schrittmacher (3); LVwG zur Norm § 10 (5); VwGH Volltext § 14 Abs 4 (7, nur Liste); OGH Volltext (0); VfGH Volltext (0). Gelesen bzw. angelesen: LVwG Tirol 2018/31/0326-5 (gibt § 12a wieder), ein Rechtssatz LVwG NÖ 820/001-2019 (nicht einschlägig), VwG Wien 5. 3. 2018, VGW-131/036/10658/2017 (Befristung nach Reanimation; gibt die alte Fassung des § 10 mit eigener Schrittmacher-Regel wieder). Nichts davon widerspricht dem Modell; keine tragende Entscheidung zu §§ 14 oder 17 über die Rechtssätze des Kopfs hinaus im Volltext gelesen.

## Werkzeuge

`hinweise.py`, `zitate.py` (offline alle geänderten Lean-Dateien, online die fünf neuen Module), `check_sources.sh --ohne-tests`, `kernlogik.py`, `zitate_gate.py`: ohne neuen Befund. `doppelte-saetze.py`: K3-3.

## Nicht geprüft

* Kein Build, keine Mutation, kein Gate; die Mutationszahlen des Autors sind nicht nachgeprüft.
* `site/build.py --check-only` lief in 115 Sekunden nicht fertig; die gebaute Seite und das Bild wurden nicht angesehen.
* Vorfassungen der §§ 10, 12a, 14 nicht gelesen; Materialien nicht gelesen.
* Volltexte zu §§ 14 und 17; nur die im Kopf zitierten Rechtssätze.

## Erledigung

Alle 24 Befunde wurden am Normtext geprüft (RIS, §§ 3, 8, 11, 12a, 14, 16, 18, 19, 23 samt Fassung vom 31. Juli 2024, 24, 25 und § 58 StVO) und umgesetzt. Keiner trug nicht; bei K3-1 (Sehen) und K4-1 ist die Umsetzung enger als vorgeschlagen.

### K1

* **K1-1:** `FSGGV.Anfaelle12.nurOhneBewusstsein` bekommt Zahl der Anfälle, nicht provozierte Anfälle und EEG/MRT und ordnet den Fall mit `fall` zu. Abs 2 gibt nur beim einzelnen Anfall ohne Epilepsie den früheren Weg, sonst gilt ein Jahr ab dem ersten Anfall. Beispiel: ein Schlafanfall mit EEG-Befund vor sechs Monaten ist nicht erteilbar, ohne Befund schon (`anfall_schlaf_epilepsie`). Im Baum wird vor dem Schlafzweig nach Epilepsie oder mehreren Anfällen gefragt; ein einzelner Schlafanfall ohne Befund folgt den Fragen des einzelnen Anfalls (`fsggv_anfall_schlaf_einzeln`).
* **K1-2:** Frage und Befundseite nennen das Jahr bei Zeichen einer Epilepsie und die zehn Jahre für Lkw und Bus. Beispiel: sechs Monate reichen beim ersten Anfall ohne Befund, nicht mit EEG-Befund.
* **K1-3:** Die Antwort lautet ‚Nicht unbedingt‘; der Satz rechnet § 16 Abs 1 (`Psyche13.implantat`). Modulkopf und Docstring von `Herz10` verweisen darauf. Geprüft: Die Lücke besteht nur beim Schrittmacher (Gruppe 1); der Defibrillator ist in Abs 1 und 2 für beide Gruppen genannt, die Herzklappenchirurgie ebenfalls. Beispiel: Schrittmacher beim Auto ohne Stellungnahme ist nicht erteilbar, mit ihr unter Bedingungen.

### K2

* **K2-1, K2-2, K2-9, K3-2, K4-4:** Der Baum hat 16 Knoten. Die Stellungnahme wird zuerst gefragt; jeder günstige Weg geht durch sie. Die Ausnahme nennt beide Voraussetzungen des provozierten Anfalls. Eine andere Behandlung führt auf ‚Offen‘ (`nachTherapieAbbruch` hat dafür die Eingabe `fruehereBehandlung`). Befristung, Kontrollen und Nachuntersuchung stehen im Blatt und gelten nur für die ersten fünf Jahre. `fsggv_anfall_baum_wie_modell` vergleicht alle vier Antworten (möglich, noch nicht, ohne Stellungnahme, offen) mit den Funktionen des Moduls.
* **K2-3:** `Psyche13` hat in jeder Funktion ein Datum (§§ 13 bis 15 ab 20. November 2002, im RIS an der Vorfassung geprüft; § 16 ab 1. November 1997). `zuweisungAmtsarzt` ab 1. September 2019. Für §§ 18 bis 21 und die übrigen Absätze der §§ 22 und 24 steht der Geltungsbeginn im Kopf. Beispiel: `abhaengig` am 19. November 2002 ist `offen`.
* **K2-4:** Satz zu § 3 Abs 4 unter ‚Annahmen‘ in den drei Modulen und im Docstring von `herz`, `nachAnfall` und `abhaengig`.
* **K2-5:** Die Eingabe heißt `vomVerordnetenMittel`, als Lesart im Kopf. Beispiel: Abhängigkeit von einem anderen Mittel ist nicht erteilbar, auch mit Stellungnahme.
* **K2-6:** ‚ohne Fahren‘ gestrichen, Suchtmittel genannt (Rechtssatz Ro 2023/11/0002 nachgelesen).
* **K2-7:** `zweiteUntersuchungZulaessig` mit Anordnung ist `offen`, ohne Anordnung nein. `psychiatrischeStellungnahmeNoetig` ohne Verdacht `offen`. `zuweisungAmtsarzt` gibt `Zuweisung` mit `absVierVerlangtSieNicht`.
* **K2-8:** Antwort beginnt mit ‚Nicht unbedingt‘, trennt Lenkberechtigung und Fahren; der Satz nutzt `StVO.FahrzeugUndLadung.verbot`.

### K3

* **K3-1:** Die vier Jahre tragen den Schlüssel an `ausbildnerBefugt`; neu `zurueckzustellen` (§ 18 Abs 5a Satz 1) und `FSGGV.Zucker.abs4Auflage` (§ 11 Abs 4 Satz 1, auch außerhalb des Wachzustands); § 19 Abs 4 nur noch Z 5, der Rest `@nicht-modelliert`. Beim Doppeltsehen sind Höchstdauer und Abs 4 `@nicht-modelliert`, die Auflage nur im Docstring genannt. Keine Ergebnisse in `Sehen` und `Zucker` geändert.
* **K3-3:** `amtsarzt_zuweisung_faelle`.
* **K3-4:** Unmögliche Angaben sind `offen` (`anfall_schlaf_unmoeglich`), eine Anmeldung nach der Untersuchung `none`.
* **K3-5:** `herz_kontrolle_nie_allein` und der letzte Teil von `sucht_frueher` entfallen; der Docstring von `sucht_schwelle_wie_fsg24` behauptet nicht mehr dieselbe Untersuchung.
* **K3-6:** Doc-Satz zu `.abs3`.

### K4

* **K4-1:** Der Kopf nennt die Volltextsuche und die Entscheidung LVwG Tirol; sie ist nicht näher gelesen.
* **K4-2:** Befund und Antwort zum Hausarzt ohne ‚meist‘.
* **K4-3:** Rechtssatz 2005/11/0120 wörtlich zitiert (nachgelesen).
* **K4-5:** Beträge der Fassung vom 31. Juli 2024 (`NOR40235148`, nur hier genannt, weil `stand/` keine Vorfassungen führt) in `kostenAlt`; `kostenNachAnmeldung` wählt nach dem Anmeldetag, vor dem 1. Juli 2021 `none`.
* **K4-6:** Lesart ‚darf nur … wenn‘ unter ‚Annahmen‘.

### Berichtigungen und Offenes

* Der Paketbericht ist in Wortvergleich, Stichtagen, Rechtsprechung und offenen Punkten berichtigt.
* Kein CORRECTIONS-Eintrag: Alle geänderten Ergebnisse gehören zu Modulen dieses noch nicht veröffentlichten Pakets.
* Offen: Volltexte zu §§ 14 und 17, die Entscheidung LVwG Tirol, Anl. 1, Beträge vor dem 1. Juli 2021. `gebuehrAmtsarzt` setzt den Anlass nach § 23 Abs 2 weiter voraus (Hinweis im Wortvergleich, kein Befund). Kein Gate und kein Vollbau (Auftrag).

### Mutation der geänderten und neuen Definitionen (`mutiere.py -j 1`)

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Anfaelle12 (`nurOhneBewusstsein`, `nachTherapieAbbruch`) | 40 | 35 | 33 | 2 |
| Psyche13 (alle Funktionen mit Datum) | 52 | 44 | 43, nach Nachtrag alle | 1, dann 0 |
| Verkehrspsychologie17 (neue und geänderte) | 9 | 9 | 9 | 0 |
| AerzteKosten22 (Zuweisung, Kosten) | 52 | 38 | 38 | 0 |
| Zucker (`abs4Auflage`) | 5 | 3 | 3 | 0 |
| DiagrammAnfall (`modell`, `modellAntwort`, `Blatt.antwort`) | 40 | 36 | 14 | 22 |

* Die zwei in `nurOhneBewusstsein` vertauschen `provoziert` und `verkuerzung`; beim einzelnen Anfall wirken beide symmetrisch (gleiches Verhalten).
* Der eine in Psyche13 (Stichtag von `anderesLeiden`) war eine echte Lücke; ein Beispiel am 1. November 1997 ergänzt, erneuter Lauf für `anderesLeiden` und `implantat`: 6 gültig, 6 getötet.
* Die 22 in `modell` sind Beispieltage auf derselben Seite der Grenze und Argumente, die für die betreffende Gruppe oder Zahl nicht zählen.
