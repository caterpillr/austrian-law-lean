# Review WRG 1959 Paket 5 (§§ 60 bis 97), Zweitlektüre

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 26. Dezember 2026. Gegenstand: `git diff main...wrg-5` (Autor-Commit 4e1156c40). Nur gelesen; nichts gebaut, keine Mutation, kein Gate.

Ergebnis: **6 × K1, 13 × K2, 6 × K3, 9 × K4.** Vor dem Merge zu beheben sind K1-1 bis K1-6.

Abkürzungen: ZR = `AustrianLawLean/WRG/Zwangsrechte60.lean`, EB = `WRG/ErloeschenBetreten70.lean`, WG = `WRG/Wassergenossenschaft73.lean`, MG = `WRG/Mitgliedschaft80.lean`, WV = `WRG/Wasserverband87.lean`, FR = `AustrianLawLean/Fragen/ZwangsrechteUndWassergenossenschaft.lean`.

## K1: falsches Rechtsergebnis

### K1-1 Frage „Leitung durch mein Grundstück“: § 111 Abs 4 fehlt (FR:32–37)
Antwort: „Eine dauernde Leitung braucht Ihre Zustimmung oder ein Zwangsrecht der Behörde. Ein Zwangsrecht gibt es nur ohne gütliche Einigung, gegen Entschädigung und bei überwiegenden Vorteilen im allgemeinen Interesse.“

§ 111 Abs 4 Satz 1: „Hat sich im Verfahren ergeben, daß die bewilligte Anlage fremden Grund in einem für den Betroffenen unerheblichen Ausmaß in Anspruch nimmt, und ist weder vom Grundeigentümer eine Einwendung erhoben noch ein Antrag auf ausdrückliche Einräumung einer Dienstbarkeit nach § 63 lit. b gestellt noch eine ausdrückliche Vereinbarung […] getroffen worden, so ist mit der Erteilung der wasserrechtlichen Bewilligung die erforderliche Dienstbarkeit im Sinne des § 63 lit. b als eingeräumt anzusehen.“ (Entschädigung nach Satz 2 binnen Jahresfrist.) Bestätigt durch VwGH Ro 2025/07/0006 (J07, J23, J24).

Wer schweigt, kann die Dienstbarkeit also ohne Zustimmung und ohne Zwangsrechtsbescheid bekommen. Das ist der für Laien wichtigste Punkt der Frage. Außerdem verlangen nur § 63 lit b bis d „überwiegende Vorteile“; die Antwort verallgemeinert.

Vorschlag: „Nein, nicht in jedem Fall. … Vorsicht: Nimmt die Anlage Ihren Grund nur unerheblich in Anspruch und erheben Sie im Bewilligungsverfahren keine Einwendung, gilt die Dienstbarkeit mit der Bewilligung als eingeräumt, sofern weder ein Antrag auf ausdrückliche Einräumung gestellt noch eine Vereinbarung getroffen wurde. Sie müssen die Entschädigung dann geltend machen.“ Die Einwendungsfolge auch im Kopf von ZR nennen.

### K1-2 „Dauernde Eingriffe nur ausnahmsweise“ (site/befunde.md:946, EB:71)
befunde.md: „Dauernde Eingriffe sind nur ausnahmsweise bei behördlich angeordneten Maßnahmen zulässig“. EB:71: „… und nur vorübergehend.“

Das stimmt nur für § 72. Auf Dauer darf fremder Grund durch Zwangsrechte nach §§ 63, 64 (VwGH Ro 2017/07/0007 J06: dauernde Inanspruchnahme braucht ein Zwangsrecht), durch die Legaldienstbarkeit des § 111 Abs 4 und nach § 72 Abs 1 lit g („Bestand“, siehe K1-3) genutzt werden. Der Befund ist eine falsche Entwarnung an Grundeigentümer.

Vorschlag: „Das Betretungsrecht des § 72 deckt nur, was unbedingt notwendig ist. Für eine dauernde Nutzung kann die Behörde aber ein Zwangsrecht gegen Entschädigung einräumen, und bei unerheblicher Inanspruchnahme kann eine Dienstbarkeit schon entstehen, wenn Sie im Bewilligungsverfahren nichts einwenden.“

### K1-3 `wrg_duldung72`: dauernde staatliche Messeinrichtung wird als nicht zu dulden gerechnet (EB:269)
§ 72 Abs 1 lit g: „zur Errichtung, Erhaltung und **für den Bestand** von staatlichen gewässerkundlichen Einrichtungen sowie zur Vornahme von Beobachtungen und Messungen“.
Mit `z = .gewaesserkundlicheEinrichtungen` und `dauerndOderSubstanz = true` kommt `.nein` heraus, weil nur lit e und f den Dauerweg nach Abs 4 haben. Der „Bestand“ einer Einrichtung ist aber dauernd. Die Spannung zu RS0109023 ist keine Entscheidung: Vorschlag `.offen` für lit g (und im Modul begründen).

### K1-4 `wrg_anlagenEinzuloesen` ohne Verlangen des Eigentümers (ZR:350)
§ 69 Abs 3 Satz 1: „In gleicher Weise sind, unbeschadet der Vorschrift des § 16, bestehende Wasserbenutzungsanlagen einzulösen, die durch ein neues Unternehmen ihre zweckmäßige Benutzbarkeit verlieren würden […]“ und Abs 2: „**auf Verlangen des Eigentümers**“.
Die Funktion hat keinen Parameter für das Verlangen und antwortet `.ja`, auch wenn niemand etwas verlangt hat. `wrg_ganzeEinloesung` (ZR:344) hat ihn. Vorschlag: Parameter `verlangenDesEigentuemers` ergänzen und als Konjunktion.

### K1-5 Befund „Streit aus der Mitgliedschaft geht zuerst zur Schlichtung“ gilt nicht allgemein (MG:88, MG:284–290)
Der Befundsatz ist als Allsatz falsch:
- § 79 Abs 6: Wahlbeschwerden sind „bei der Behörde einzubringen“; VwGH 2012/07/0045 (X01): ausschließlich Behörde, keine interne Schlichtung.
- § 82 Abs 5: VwGH 2013/07/0040 (X01, im Modul selbst zitiert): „kommt ein internes Schlichtungsverfahren nicht in Betracht“.
`wrg_anrufung` hat keinen Streitgegenstand und liefert für jeden `.nichtVersucht`-Fall `.schlichtungsstelle`.

Vorschlag: Ausnahmen als Eingabe (Wahlbeschwerde, Antrag nach § 82 Abs 5) oder Name, Docstring und Befund auf „sonstige Streitfälle“ einschränken.

### K1-6 `wrg_anrufung`, Genossenschaft bei hängender Schlichtung: `.offen` trotz Rechtsprechung (MG:290)
Das Modul (und die Beschreibung) sagt, das Gesetz sage dazu nichts. VwGH 2002/07/0098 (X02, 7. 7. 2005) und 2013/07/0253 (X02, 20. 2. 2014): „Auch wenn die Schlichtung nicht binnen einer zumutbaren Frist erreicht werden konnte, kann die Wasserrechtsbehörde angerufen werden.“
Kein falsches Ja oder Nein, aber der Rechtsunterworfene wird an die Schlichtungsstelle verwiesen bzw. ohne Weg gelassen. Vorschlag: Parameter `zumutbareFristVerstrichen : Wertung`, Ergebnis `.behoerde` bei `.ja`; beide Entscheidungen zitieren.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

Jeweils Funktion, Normtext, Vorschlag.

- **K2-1 `wrg_einfacheMehrheit` / `wrg_vorstandsbeschluss` (WG:451, WV:424).** § 78a Abs 3 Satz 2 (ebenso § 88e Abs 3): „Für die zur Gültigkeit eines Beschlusses oder einer Wahl erforderliche Stimmenzahl sind die Satzungen maßgebend; falls diese darüber nichts besagen, genügt die einfache Mehrheit“. Kein Satzungsparameter; `.ja` auch wenn die Satzung eine größere Mehrheit verlangt, obwohl die Stelle per `@key` zugeordnet ist. Parameter `satzungRegeltAnders` → `.offen`.
- **K2-2 `wrg_aenderungBeschlossen` (WG:352).** § 77 Abs 5: „wenigstens“ Zweidrittelmehrheit. `true` liest sich als „beschlossen“, die Satzung kann mehr verlangen. Ebenso `wrg_zweckerweiterungBeschlossen` (WV:407). Name/Doku „Mindestmehrheit erreicht“ oder Wertung mit Satzungsvorbehalt.
- **K2-3 `wrg_obmannwahl` (WG:486).** § 79 Abs 2: „Sofern die Satzungen nicht eine **Direktwahl durch die Mitgliederversammlung** vorsehen“. Die Funktion lässt jede abweichende Satzungsregel gelten; die Ausnahme ist nur die Direktwahl (beim Verband, § 88f Abs 1, „nichts anderes bestimmt“, ist es richtig). Eingabe `satzungSiehtDirektwahlVor`, je Körperschaft trennen.
- **K2-4 `wrg_zaehlendeStimmen` (WG:441).** § 78a Abs 2, § 88e Abs 2: „Sofern die Satzungen nichts anderes bestimmen“. Vorbehalt fehlt in der Signatur.
- **K2-5 `wrg_ohneNutzenBeizuziehen` (WG:308).** § 75 Abs 2: Beteiligte ohne Nutzen „nur insoweit …, als sie … mitveranlaßt haben“. `hatNutzen = ja → ja` folgert aus einer Einschränkung eine Pflicht; bei `hatNutzen` entscheidet § 75 Abs 1. Entweder nur den Fall ohne Nutzen rechnen oder `.offen`.
- **K2-6 `wrg_brauchtBescheid .benutzungsbefugnis = false` (ZR:144).** § 60 Abs 3: „Zwangsrechte nach Abs. 1 lit. a bis c, werden durch Bescheid … begründet“. Zu lit d schweigt Abs 3; § 71 setzt selbst eine Verfügung voraus. `false` ist „Schweigen ist nein“; Wertung `.offen`.
- **K2-7 `wrg_trifft72`/`wrg_duldung72`: `.sonstige` und „Eingriffe in fremde Rechte“ (EB:257, 269).** § 72 Abs 1 nennt Grundeigentümer, Wasser- und Fischereiberechtigte; Abs 4 lässt bei angeordneten Maßnahmen weitergehend „Eingriffe in fremde Rechte“ zu. Für andere Verpflichtete (etwa Mieter) kommt auch unter Abs 4 `.nein` heraus. `.offen`.
- **K2-8 `wrg_beseitigungFordern` (MG:205) und Docstring.** § 82 Abs 4: „entbehrlich gewordenen, auf seinem Grund errichteten Anlagen“; § 88g Abs 4: „entbehrlich gewordenen, in seinem Bereich errichteten“. Für den Verband gibt die Funktion `true` ohne diese beiden Bedingungen. Parameter `entbehrlichGeworden`, `imBereichDesAusscheidenden`.
- **K2-9 Verneinungen aus Schweigen:** `wrg_umbaukostenZuErsetzen .genossenschaft = false` (MG:191; § 82 sagt dazu nichts), `wrg_massHerabsetzbar false = .nein` (ZR:312; § 21a lässt andere Änderungen zu), `wrg_abgabeErweiterbar false = .nein` (ZR:307), `wrg_ruecksichtNachbarbetriebe = false` (ZR:302; § 66 Abs 1 nennt auch den „landwirtschaftlichen Betrieb“, der keine Eingabe ist). Jeweils Docstring „nach dieser Bestimmung“ oder `.offen`.
- **K2-10 `wrg_aufloesungAuszusprechen` (MG:230).** Docstring: „Immer erst nach Sicherstellung der Verbindlichkeiten“; der Code ignoriert `verbindlichkeitenGesichert` bei `.zwang`. Der Code folgt § 83 Abs 2 bzw. § 95a Abs 2 („unter der Voraussetzung des Abs. 1 letzter Halbsatz“); Docstring ändern oder Lesart als offen kennzeichnen.
- **K2-11 `wrg_erwerberSchuldetPersoenlich` (MG:151).** `.ja` für nach dem Erwerb fällige Beiträge ohne „einbezogen“, ohne Ausscheiden, und beim Verband ohne § 93 Satz 1 (Mitgliedschaft nur, wenn Liegenschaften maßgebend sind). Parameter übernehmen oder an `wrg_erwerberWirdMitglied`/`wrg_beitragspflichtLaeuft` binden.
- **K2-12 Fehlende Bedingungen, die ein `true`/`.ja` zu weit machen:** `wrg_gebildet` (WG:230) ohne § 74 Abs 3 (mindestens drei Beteiligte); `wrg_zwangsgenossenschaftZulaessig` (WG:338) und `wrg_zwangsverbandZulaessig` (WV:402) ohne Zahl der Beteiligten bzw. Gemeinden; `wrg_einvernehmlichEinbeziehen` (MG:159) ohne § 87 Abs 4 „Nach Maßgabe der Satzung“; `wrg_sanierungsplanZuGenehmigen` (WV:443) `.ja` allein aus fehlendem Widerspruch, § 92 Abs 3 Satz 2 verlangt „keine Bedenken“; `wrg_beitragNichtmitglied` (MG:330) ohne „Eigentümer von Liegenschaften oder von Wasseranlagen“ (§ 86 Abs 1, § 95c); `wrg_abberufungZulaessig` (WV:432): `.ja` auch bei bloßer Zustimmung, „nur mit Zustimmung“ ist notwendig, nicht hinreichend.
- **K2-13 Spannung „Braucht § 72 einen Bescheid?“ (EB:59–67, befunde.md:946).** LG RKL0000109 (3R138/11w) sagt selbst zuerst, die Benutzung sei „ohne Zustimmung … und ohne wasserrechtliches Verfahren“ zu dulden (wie VwGH), dann: „Diese Verpflichtung kann aber rechtens erst aufgrund eines … Bescheides umgesetzt werden.“ Streitig ist also die **Durchsetzung**: LG gegen OGH RS0129071/RS0045860 (ordentliche Gerichte), nicht LG gegen VwGH Ro 2017/07/0007 (J05: kein Ausspruch im Bewilligungsbescheid nötig; der VwGH kennt Duldungsbescheide, Ra 2014/07/0087, Ra 2022/07/0060). Modul um den ersten Satz ergänzen; befunde.md „ein Zivilgericht hat allerdings einen Bescheid verlangt“ → „ob man die Duldung erst mit Bescheid durchsetzen kann, ist strittig“.

## K3: fehlende Prüfung

- **K3-1 Unmögliche Eingaben werden entschieden:** `dafuer > anwesend/alle` → `true` (WG:352), `dafuer > abgegeben` → `.ja` (WG:451), `anteil > gesamt` (WG:441, MG:217), Eingang vor Verständigung/Schaden/Kenntnis/Wahl → `.ja` (`wrg_fristgerecht`, ZR:117), ebenso `zurPost` vor Fristbeginn. `WRG.Eingriffe56.ersatzFrist58` macht es besser (`none`).
- **K3-2 Zeit vor der gelesenen Fassung:** Nur Fristen und `wrg_einfacheMehrheit`/`wrg_vorstandsbeschluss` sind abgesichert. `wrg_aenderungBeschlossen`, `wrg_zaehlendeStimmen`, `wrg_anrufung` (entgegen der Aussage im Modul „vor 2000 offen“), `wrg_anspruchAufAufnahme` (Modul: § 81 Abs 2 erst ab 11. 8. 2001) antworten ohne Datum. Außerdem: `wrg_ersatz72Frist` schneidet bei 22. 12. 2003, `ersatzFrist58` (verweist auf § 72 Abs 2) bei 2000.
- **K3-3 Rechenbare Regeln als `@nicht-modelliert` („Wertung ohne Rechnung“):** § 77 Abs 6 (WG:174) und § 88c Abs 6 (WV:270): „Haben sich die … Verhältnisse geändert oder erscheint der Maßstab … unbillig und wird innerhalb zumutbarer Frist keine Änderung … beschlossen, so hat die Behörde auf Antrag eines Mitgliedes … festzusetzen.“ Folge für jedes Mitglied; modellieren: (geändert ∨ unbillig) ∧ keine Änderung in zumutbarer Frist ∧ Antrag → Behörde muss.
- **K3-4 § 82 Abs 6 Satz 3** („Die Haftung wird durch einen Eigentümerwechsel nicht berührt“, MG:103) ist für den Hauskauf wesentlich und nur `@nicht-modelliert`; in Frage und Befund zum Hauskauf berücksichtigen.
- **K3-5 `wrg_mitbenutzungWasserleitung` (ZR:334):** § 68 „gegen einen angemessenen Beitrag“; die Funktion verlangt, der Beitrag sei schon geleistet. Gegen heißt Zug um Zug, nicht Vorleistung: `.ja` unter der Bedingung, Beitrag als Rechtsfolge. § 62 Abs 1 ist zugeordnet, die „angemessene Frist“ aber nicht gerechnet.
- **K3-6 § 31 Abs 5 Satz 2 ist jetzt rechenbar.** „Soweit durch solche Maßnahmen Rechte Dritter berührt werden, findet § 72 Anwendung.“ `WRG/Verunreinigung31.lean:106` (`@nicht-modelliert … § 72 ist nicht Teil dieses Pakets`) und :51 („§ 72 ist nicht modelliert“) sind nach diesem Paket falsch; mit `wrg_duldung72 .verunreinigungBekaempfen` verbinden.

## K4: Text

- **K4-1** Fragen 2 und 3 (FR:27, 33) beginnen mit „Nicht unbedingt“ statt Ja/Nein/Offen.
- **K4-2** FR:27 „Einvernehmlich geht es immer“ überzieht (bei Zwangsgenossenschaften braucht es die Behörde; § 82 verlangt zudem die dort genannten Voraussetzungen). „Einvernehmlich ist es möglich, bei … mit Zustimmung der Behörde.“
- **K4-3** FR:20–21 antwortet auf eine Doppelfrage mit „Ja“; zum zweiten Teil (alte Rückstände) ist die Antwort nicht „Ja“. Trennen.
- **K4-4** FR:46 (Feuerwehr) nennt die Voraussetzung „durch das öffentliche Interesse geboten“ nicht, die die Funktion verlangt. Außerdem gilt der Weg für die ermächtigten Kommandanten, nicht für „die Feuerwehr“ allgemein.
- **K4-5** site/befunde.md (Hauskauf): „Wer ein Grundstück einer Wassergenossenschaft kauft“ → „ein in die Genossenschaft einbezogenes Grundstück“. „Wasserverband … gibt es nur für … mehrere Gemeinden“ (WV:234): „gebildet werden kann er nur …“ (§ 139 Abs 2 machte alte Konkurrenzen ohne diese Schwelle zu Verbänden).
- **K4-6** § 78 Abs 1 Satz 3 steht in WG:177 als `@nicht-modelliert`, ist in WV aber per `@key` gerechnet (`wrg_abrechnungsabstand`); eines von beiden.
- **K4-7** EB zu RS0109023: „gehen nur nach Abs 4“ liest in den Rechtssatz von 1997 einen Absatz hinein, den er nicht nennt. RS0129005: „Gegen Fischereiberechtigte braucht es daher keine Zwangsrechte“ ist eine eigene Folgerung; der Rechtssatz spricht auch von Entschädigung.
- **K4-8** Namen: Die neuen Module setzen `wrg_` vor alle Funktionen, die 416 Funktionen der übrigen WRG-Module haben kein Präfix (dort tragen nur Sätze `wrg_`). Empfehlung: Präfix bei Funktionen entfernen, solange Paket 6/7 noch nicht darauf aufbauen; sonst bewusst so lassen und in PLAN festhalten.
- **K4-9** site/suche.json hat keine Stichworte für die neuen Themen (Wassergenossenschaft, Wasserverband, Enteignung, Dienstbarkeit, Leitungsrecht); beim Fragen-Ziel ergänzen. site/koerperschaften.md nennt Wassergenossenschaften ohne Zahl; ein Verweis auf die neuen Fragen ist sinnvoll, aber nicht nötig.

## Antworten auf die Prüfpunkte

**0. Eigenes KI-Paket.** Alle in den Modulköpfen genannten Dokumentnummern stehen in `stand/WRG-10010290.json`; der Diff dort ist rein ergänzend (624 Einfügungen, 0 Löschungen). `stellen.py --streng`: 189/189 Absätze, 388/388 Sätze, 0/0. `@key` mit nur halber Rechnung: K2-1 (§ 78a Abs 3 Satz 2), K3-5 (§ 62 Abs 1).

**0b. Typische Fehler.** Vergessene Bedingung: K1-4, K2-8, K2-12. Ja aus notwendiger Bedingung: K2-5, auch `wrg_abberufungZulaessig` (in K2-12). Zu weites Nein: K2-6, K2-7, K2-9. Unmögliche Eingaben: K3-1. Zeit vor Fassung: K3-2. Funktionen, die nur eine Eingabe durchreichen: `wrg_organgroesse`, `wrg_funktionsdauer` (Vorgabewert, vertretbar), `wrg_auftragAnMitglied`, `wrg_erfuelltDurchSanierungsplan` (reine Konjunktionen, vertretbar).

**1. §§ 60–69.** § 60 Abs 2 und 4, § 62 Abs 2, § 63 a–d, § 64 Abs 1 a–d und Abs 3, § 67, § 69 Abs 1, 2 und Abs 3 Satz 2 stimmen. Abweichungen: K1-4, K2-6, K2-9, K3-5. VwGH zu §§ 60, 63, 64 („allgemeines Interesse“ = öffentliches Interesse, 2010/07/0084): kein Widerspruch gefunden.

**2. §§ 70–72.** § 70 (ein Jahr ab Verständigung) stimmt und passt zu `Erloeschen28`. § 71: Organ, Ausnahmen, Frist, „erheblich“ stimmen. § 72: K1-2, K1-3, K2-7, K2-13. Ro 2017/07/0007 und RKL0000109: kein echter Widerspruch zum VwGH (K2-13).
Fristen: `wrg_fristgerecht` (ZR:117), `Eingriffe56.ersatzFrist58` und `Abwasser33b.fristHandlungCovidOffen` sind **nicht** gleich: die dritte hat weder Schutz vor 2000 noch Postlauf; `ersatzFrist58` liefert bei unmöglichen Daten `none`. Zusammenlegen in `Grundlagen` (Ergebnis `Option Wertung`, Fristbeginn, Ende, Eingang, Aufgabe zur Post); `wrg_ersatz72Frist` sollte dann dasselbe rechnen wie `ersatzFrist58`.

**3. §§ 73–79.** Mehrheit nach Kosten mit Schweigen als Ja, § 76-Zwecke, Perioden (3/1, 6/2), Maßstab, § 79 Abs 1 Satz 2, Abs 3, 4, 6, 7 stimmen. Deckel an den Beispielen nachgerechnet (60 von 100 zählt 33⅓ bzw. 50; 49 bleibt 49; Anteile 60/25/15 zählen 33⅓/25/15, A hat 45 %). § 77 Abs 5 wird erst mit Genehmigung wirksam: richtig. Abweichungen: K2-1 bis K2-5, K3-3.

**4. §§ 80–86.** Grundlast, Vorrang, drei Jahre, § 82 Abs 1–3 und 5, § 83 Abs 4, § 84, § 85 Abs 2, 4, 5, § 86 Abs 2 stimmen. Persönliche Haftung für alte Rückstände: auch meine Suche (OGH, VwGH) fand keine Entscheidung; `.offen` ist richtig. Abweichungen: K1-5, K1-6, K2-8 bis K2-11, K3-4.

**5. §§ 87–97.** Mitglieder, Zwecke, Organgröße, Vorstandsbeschluss, Einstufung, Bericht (5 Jahre), § 92 Abs 5, § 94, § 95 Abs 2, 3, § 96 Abs 3, § 97 Abs 1–3 (fünf Jahre Verschwiegenheit) stimmen. Abweichungen: K2-1, K2-2, K2-12, K3-3.

**6. Datum vor 2000.** Die Aussage stimmt: `Datum.toTag` zählt vor 2000 nur den Tag im Jahr. Alle Fristen des Pakets laufen durch den Schutz. Weitere WRG-Module, die Nutzerdaten in Fristfunktionen geben und bei denen ich keinen Schutz gesehen habe (nicht nachgerechnet): `Abwasser33b`, `Abaenderung21a`, `Einwirkungen32`, `Erloeschen28`. `Hochwasserkarten55j` nutzt `toTag`, betrifft aber nur Recht ab 2011. Besser wäre, `toTag` selbst zu reparieren.

**7. Namen.** K4-8.

**8. Falsche Entwarnung und falscher Alarm.** „Darf jeder auf mein Grundstück?“ Nein, nur für die Zwecke des § 72 und soweit unbedingt notwendig; das kommt richtig herüber, die Dauerseite nicht (K1-1, K1-2). „Austritt fast unmöglich?“ Die Bedingungen stimmen, die Formulierung zum einvernehmlichen Austritt überzieht (K4-2). Hauskauf: K3-4, K4-3, K4-5.

**9. Fehlerseite § 79 Abs 1.** Am authentischen BGBl. I Nr. 155/1999 nachgeprüft: Z 35 streicht § 78 Abs 7 und macht Abs 8 zu Abs 7, Z 36 bringt die Stimmenregel als § 78a Abs 2, Z 37 ändert in § 79 Abs 1 nur „haben die Mitglieder“; der Verweis blieb. Die Seite ist richtig. § 31 Abs 5 Satz 2: K3-6.

**10. Abdeckung.** `stellen.py --bericht`: §§ 60–86 ohne unbenannte Stelle; in §§ 87–97 meldet die Heuristik 14 (darunter § 93 und § 95c, die in MG zugeordnet sind). `@nicht-modelliert`: Kataloge, Ermessen und Verfahrensschritte sind vertretbar. Nicht vertretbar: § 77 Abs 6, § 88c Abs 6 (K3-3), § 82 Abs 6 Satz 3 (K3-4), § 31 Abs 5 Satz 2 (K3-6); zu § 78 Abs 1 Satz 3 siehe K4-6.

**11. Fragen und Befunde.** Siehe K1-1, K1-2, K2-13, K4-1 bis K4-5. Stichworte: K4-9.

**12. Zitate.** `tools/zitate.py` mit und ohne `--offline`: OK. `hinweise.py`: 0/0 (13 Zitate geprüft, 15 nicht prüfbar). `verify/zitate_gate.py`: keine neuen Fehler. `kernlogik.py`: 0 harte Verstöße (Warnungen nicht in WRG). `check_sources.sh --ohne-tests`: nur die bekannten Warnungen. Doppelte Satznamen: keine neuen. Inhaltlich gelesen und stimmig: RS0109023, RS0129071, RS0045860, RS0109022, RS0000025, RS0035369, RS0080116 bis RS0080118, RS0082199, RS0082662, RS0112643, RS0113582, RS0129005, RKL0000109; VwGH Ra 2022/07/0060, Ra 2021/07/0106, Ro 2017/07/0007, Ro 2014/07/0020, Ro 2022/07/0004, 2012/07/0049, Ro 2025/07/0006, Ra 2020/07/0068, Ro 2024/07/0011, Ra 2021/07/0073, 2013/07/0040, 2012/07/0045, Ra 2019/07/0085, Ro 2021/07/0007; VfGH G11/00. Einschränkungen: K4-7.

**13. Eigene Suche.** Neu und einschlägig: VwGH 2002/07/0098, 2013/07/0253 (K1-6), 2012/07/0045 X01 (K1-5), Ro 2025/07/0006 zu § 111 Abs 4 (K1-1).

**CORRECTIONS.md.** Kein veröffentlichtes Ergebnis geändert, kein Eintrag nötig; wird K3-6 umgesetzt, prüfen. `site/build.py`: nur eine Zeile dazu, keine Gruppe verloren.

**Übergangsrecht.** §§ 139–143, 145 gelesen: für §§ 60–97 ist § 141 (Satzungen alter Genossenschaften und Verbände) und § 139 Abs 2 einschlägig, ohne Folge für die gerechneten Ergebnisse ab 2000.

## Nicht geprüft

- Nichts gebaut: ob Sätze und Beispiele beweisbar sind, habe ich nicht geprüft; keine Mutation. Ob jedes Modul an jeder Grenze ein eigenes Beispiel hat, habe ich nicht systematisch durchgezählt.
- Übergangsbestimmungen späterer Novellen (außer § 145) nicht gelesen; § 145b nicht gelesen.
- VwGH Ra 2022/07/0069 (L02) nicht gesehen.
- `verify/zitate_gate.py` überspringt offline Dateien; Materialien zu den Novellen nicht gelesen.
- Die vorgegebene Grenze von 14 Judikatur-Abrufen habe ich **überschritten: 19 Suchabrufe** (dazu die Abrufe zur Zitatprüfung).
- Der Wortvergleich stützt sich auf die Zitate in den Modulköpfen (gegen RIS durch die Zitatprüfung abgeglichen), nicht auf eine eigene Abschrift jeder Bestimmung.

## Wortvergleich

„stimmt“ heißt: Parameter, und/oder, Ausnahmen und Rechtsfolge passen zum zitierten Wortlaut; bei Zahlen und Fristen auch die Werte.

| Modul | Funktion | Stelle | Ergebnis |
|---|---|---|---|
| ZR | `wrg_beruehrtFruehjahr2020` | COVID-Frist 22. 3. bis 30. 4. 2020 | stimmt |
| ZR | `wrg_fristAb` | Grenze 2000 | Hilfsgröße |
| ZR | `wrg_fristgerecht` | § 33 AVG | Abweichung: K3-1 |
| ZR | `wrg_brauchtBescheid` | § 60 Abs 1 lit a, § 60 Abs 1 lit b, § 60 Abs 1 lit c, § 60 Abs 1 lit d u. a. | Abweichung: K2-6 |
| ZR | `wrg_nach60Erfuellt` | § 60 Abs 2, § 60 Abs 4 | stimmt |
| ZR | `wrg_oeffentlicherklaerungZulaessig` | § 61 Abs 1 | stimmt |
| ZR | `wrg_beitragNach61Abs2Moeglich` | § 61 Abs 2 | stimmt |
| ZR | `wrg_duldungVorarbeiten` | § 62 Abs 1 | stimmt |
| ZR | `wrg_vorarbeitenFrist` | § 62 Abs 2 S 2 | stimmt |
| ZR | `wrg_vorarbeitenErsatz` | § 62 Abs 2 S 1 | stimmt |
| ZR | `wrg_eingang63` | § 63 | stimmt |
| ZR | `wrg_fallLitB` | § 63 lit b bis d | stimmt |
| ZR | `wrg_massnahmeNach63` | § 63 t1 S 1, § 63 lit a, § 63 lit b, § 63 lit c u. a. | stimmt |
| ZR | `wrg_massnahmeNach64` | § 64 Abs 1 S 1, § 64 Abs 1 lit a, § 64 Abs 1 lit b, § 64 Abs 1 lit c u. a. | stimmt |
| ZR | `wrg_verlegungStaedtebaulich` | § 64 Abs 2 | stimmt |
| ZR | `wrg_vorzugNach64Abs3` | § 64 Abs 3 | stimmt |
| ZR | `wrg_enteignetesRechtErloschen` | § 64 Abs 4 | stimmt |
| ZR | `wrg_ruecksichtNachbarbetriebe` | § 66 Abs 1 | Abweichung: K2-9 |
| ZR | `wrg_abgabeErweiterbar` | § 66 Abs 2 | Abweichung: K2-9 |
| ZR | `wrg_massHerabsetzbar` | § 66 Abs 3 S 1 | Abweichung: K2-9 |
| ZR | `wrg_stellungnahmeWasserbauverwaltung` | § 66 Abs 3 S 2 | stimmt |
| ZR | `wrg_aenderungStattEnteignung` | § 67 Abs 1 | stimmt |
| ZR | `wrg_ersatzwasserGenuegt` | § 67 Abs 2 | stimmt |
| ZR | `wrg_mitbenutzungWasserleitung` | § 68 t1 | Abweichung: K3-5 |
| ZR | `wrg_einloesungspflicht` | § 69 Abs 1 | stimmt |
| ZR | `wrg_ganzeEinloesung` | § 69 Abs 2 | stimmt |
| ZR | `wrg_anlagenEinzuloesen` | § 69 Abs 3 S 1, § 69 Abs 3 S 2 | Abweichung: K1-4 |
| ZR | `wrg_beispielLage63` | Testwert | Hilfsgröße |
| ZR | `wrg_beispielLage64` | § 64 Abs 1 | Hilfsgröße |
| EB | `wrg_dienstbarkeitErlischtVonSelbst` | § 70 Abs 1 S 1 | stimmt |
| EB | `wrg_aufhebungVerlangbar` | § 70 Abs 1 S 2 | stimmt |
| EB | `wrg_anspruchsberechtigtRueckuebereignung` | § 70 Abs 2 S 2 | stimmt |
| EB | `wrg_rueckuebereignung` | § 70 Abs 2 S 1 | stimmt |
| EB | `wrg_ausgenommenesWasser` | § 71 Abs 1 S 2 | stimmt |
| EB | `wrg_notverfuegungErlaubt` | § 71 Abs 1 S 1 | stimmt |
| EB | `wrg_anspruchNotnutzung` | § 71 Abs 2 S 1 | stimmt |
| EB | `wrg_notnutzungFrist` | § 71 Abs 2 S 2 | stimmt |
| EB | `wrg_zweckNach72` | § 72 Abs 1 lit a, § 72 Abs 1 lit b, § 72 Abs 1 lit c, § 72 Abs 1 lit d u. a. | stimmt |
| EB | `wrg_trifft72` | § 72 Abs 1 s1 S 2 | Abweichung: K2-7 |
| EB | `wrg_duldung72` | § 72 Abs 1 s1 S 1, § 72 Abs 4 S 1, § 72 Abs 4 S 2 | Abweichung: K1-3, K2-7 |
| EB | `wrg_ersatz72` | § 72 Abs 1 s1 S 3 | stimmt |
| EB | `wrg_fassung72` | § 72 | Hilfsgröße |
| EB | `wrg_ersatz72Frist` | § 72 Abs 2 | Abweichung: K3-2 (Stichtag) |
| EB | `wrg_vorherZuHoeren` | § 72 Abs 4 S 3 | stimmt |
| WG | `wrg_gebildet` | § 74 Abs 1 lit a, § 74 Abs 1 lit b, § 74 Abs 1 lit c, § 88 Abs 1 S 1 u. a. | Abweichung: K2-12 |
| WG | `wrg_rechtspersoenlich` | § 74 Abs 2 S 2, § 88 Abs 2 S 2 | stimmt |
| WG | `wrg_genugBeteiligte` | § 74 Abs 3, § 88 Abs 3 | stimmt |
| WG | `wrg_bestandUnveraendert` | § 74 Abs 4, § 88 Abs 4 | stimmt |
| WG | `wrg_zusatzzweckZulaessig` | § 73 Abs 3 S 1, § 73 Abs 3 S 2 | stimmt |
| WG | `wrg_dafuer` | § 75 Abs 3 S 2, § 88a Abs 3 S 2 | stimmt |
| WG | `wrg_gesamt` | § 75 Abs 3 | stimmt |
| WG | `wrg_mehrheitNachKosten` | § 75 Abs 4, § 88a Abs 4 | stimmt |
| WG | `wrg_minderheitBeizuziehen` | § 75 Abs 1 S 1, § 75 Abs 5, § 88a Abs 1 S 1, § 88a Abs 5 | stimmt |
| WG | `wrg_umbildungZulaessig` | § 75 Abs 1 S 2, § 88a Abs 1 S 2 | stimmt |
| WG | `wrg_ohneNutzenBeizuziehen` | § 75 Abs 2, § 88a Abs 2 | Abweichung: K2-5 |
| WG | `wrg_zwangszweck76` | § 76 Abs 1 lit a, § 76 Abs 1 lit b, § 76 Abs 1 lit c | stimmt |
| WG | `wrg_zwangsgenossenschaftZulaessig` | § 76 Abs 1 S 1 | Abweichung: K2-12 |
| WG | `wrg_aenderungBeschlossen` | § 77 Abs 5 S 1, § 88c Abs 5 S 1 | Abweichung: K2-2, K3-1, K3-2 |
| WG | `wrg_aenderungWirksam` | § 77 Abs 5 S 2, § 88c Abs 5 S 2 | stimmt |
| WG | `wrg_genehmigungZuVersagen` | § 77 Abs 7 S 1, § 88c Abs 8 S 1 | stimmt |
| WG | `wrg_periodeHoechstens` | §§ 78, 88d Abs 1 | stimmt |
| WG | `wrg_periodeOhneSatzung` | §§ 78, 88d Abs 1 | stimmt |
| WG | `wrg_geschaeftsperiode` | § 78 Abs 1 S 2, § 88d Abs 1 S 2 | stimmt |
| WG | `wrg_masszahl` | § 78 Abs 3 S 1, § 78 Abs 3 lit a, § 78 Abs 3 lit b, § 78 Abs 3 lit c u. a. | stimmt |
| WG | `wrg_deckel` | §§ 78a, 88e Abs 2 | stimmt |
| WG | `wrg_zaehlendeStimmen` | § 78a Abs 2 S 2, § 88e Abs 2 S 2 | Abweichung: K2-4, K3-1 |
| WG | `wrg_fassung2000` | §§ 75 | Hilfsgröße |
| WG | `wrg_einfacheMehrheit` | § 79 Abs 1 S 1, § 78a Abs 3 S 2, § 88e Abs 3 S 2 | Abweichung: K2-1, K3-1 |
| WG | `wrg_minderheitsvertretung` | § 79 Abs 1 S 2, § 88e Abs 5 | stimmt |
| WG | `wrg_geschaeftsfuehrerStattAusschuss` | § 79 Abs 3 S 1 | stimmt |
| WG | `wrg_engereWahl` | § 79 Abs 4, § 88f Abs 2 | stimmt |
| WG | `wrg_obmannwahl` | § 79 Abs 2 S 1, § 88f Abs 1 S 1 | Abweichung: K2-3 |
| WG | `wrg_wahlbeschwerdeFrist` | § 79 Abs 6, § 88f Abs 4 | stimmt |
| WG | `wrg_funktionsdauer` | § 79 Abs 7 S 1, § 88f Abs 5 S 1 | stimmt |
| WG | `wrg_bisherigeImAmt` | § 79 Abs 7 S 2, § 88f Abs 5 S 2 | stimmt |
| WG | `wrg_beispielZwangslage` | Testwert | Hilfsgröße |
| MG | `wrg_erwerberWirdMitglied` | § 80 Abs 1 S 1, § 93 t1 S 1 | stimmt |
| MG | `wrg_bevorrechteterBetrag` | § 80 Abs 1 S 2, § 93 t1 S 2 | stimmt |
| MG | `wrg_beitragspflichtLaeuft` | § 80 Abs 1 S 3, § 93 t1 S 3 | stimmt |
| MG | `wrg_haftetFuerAltenBeitrag` | § 80 Abs 1 S 4, § 93 t1 S 4 | stimmt |
| MG | `wrg_erwerberSchuldetPersoenlich` | § 80 Abs 1 S 1 | Abweichung: K2-11 |
| MG | `wrg_einvernehmlichEinbeziehen` | § 81 Abs 1, § 87 Abs 4 | Abweichung: K2-12 |
| MG | `wrg_anspruchAufAufnahme` | § 81 Abs 2, § 87 Abs 5 | Abweichung: K3-2 (Datum) |
| MG | `wrg_einvernehmlichesAusscheiden` | § 82 Abs 1 S 1, § 82 Abs 1 S 2, § 88g Abs 1 S 1, § 88g Abs 1 S 2 | stimmt |
| MG | `wrg_anspruchAufAusscheiden` | § 82 Abs 2, § 88g Abs 2 | stimmt |
| MG | `wrg_beseitigungspflicht` | § 82 Abs 3, § 88g Abs 3 | stimmt |
| MG | `wrg_umbaukostenZuErsetzen` | § 88g Abs 3 | Abweichung: K2-9 |
| MG | `wrg_rueckerstattung` | § 82 Abs 4, § 82 Abs 5 S 2, § 88g Abs 4, § 88g Abs 5 S 2 | stimmt |
| MG | `wrg_beseitigungFordern` | § 82 Abs 4, § 88g Abs 4 | Abweichung: K2-8 |
| MG | `wrg_ausscheidenDurchBehoerde` | § 82 Abs 5 S 1, § 88g Abs 5 S 1 | stimmt |
| MG | `wrg_haftungNachAusscheiden` | § 82 Abs 6 S 1, § 88g Abs 6 S 1 | Abweichung: K3-1 |
| MG | `wrg_aufloesungAuszusprechen` | § 83 Abs 1 S 1, § 83 Abs 1 lit a, § 83 Abs 1 lit b, § 83 Abs 2 u. a. | Abweichung: K2-10 (Docstring) |
| MG | `wrg_liquidatorZuBestellen` | § 83 Abs 4 S 1, § 95a Abs 4 S 1 | stimmt |
| MG | `wrg_vermoegensziel` | § 83 Abs 4 S 5, § 95a Abs 4 S 5 | stimmt |
| MG | `wrg_aufloesungskostenDerMitglieder` | § 83 Abs 4 S 6, § 95a Abs 4 S 6 | stimmt |
| MG | `wrg_eintreibungNachVvg` | § 84 t1, § 95b t1 | stimmt |
| MG | `wrg_ersatzvornahme` | § 85 Abs 2 S 2 | stimmt |
| MG | `wrg_anrufung` | § 85 Abs 1 S 1, § 88c Abs 7 S 1, § 88c Abs 7 S 2, § 96 Abs 1 S 2 | Abweichung: K1-5, K1-6 |
| MG | `wrg_sachwalter` | § 85 Abs 4, § 96 Abs 4 S 1 | stimmt |
| MG | `wrg_aufsicht` | § 85 Abs 5, § 90 Abs 3 S 1 | stimmt |
| MG | `wrg_beitragNichtmitglied` | § 86 Abs 1 S 1, § 95c t1 S 1 | Abweichung: K2-12 |
| MG | `wrg_einbeziehungDesBeitragenden` | § 86 Abs 2 | stimmt |
| WV | `wrg_verbandMoeglich` | § 87 Abs 1 S 1 | stimmt |
| WV | `wrg_alsMitgliedInBetracht` | § 87 Abs 2 lit a, § 87 Abs 2 lit b, § 87 Abs 2 lit c, § 87 Abs 3 S 1 | stimmt |
| WV | `wrg_beitrittspflichtAbs6` | § 87 Abs 6 | stimmt |
| WV | `wrg_zwangszweck88b` | § 88b Abs 2 | stimmt |
| WV | `wrg_zwangsverbandZulaessig` | § 88b Abs 2 S 1, § 88b Abs 2 S 2 | Abweichung: K2-12 |
| WV | `wrg_zweckerweiterungBeschlossen` | § 88b Abs 3 | Abweichung: K2-2 |
| WV | `wrg_abrechnungsabstand` | § 78 Abs 1 S 3, § 88d Abs 1 S 3 | stimmt |
| WV | `wrg_organgroesse` | § 88e Abs 1 S 3 | stimmt |
| WV | `wrg_vorstandsbeschluss` | § 88e Abs 4 S 3 | Abweichung: K2-1 |
| WV | `wrg_einstufungUeberfaellig` | § 88e Abs 4 S 2 | stimmt |
| WV | `wrg_abberufungZulaessig` | § 88e Abs 6 S 2 | Abweichung: K2-12 |
| WV | `wrg_berichtUeberfaellig` | § 89 Abs 2 | stimmt |
| WV | `wrg_sanierungsplanZuGenehmigen` | § 92 Abs 3 S 2, § 92 Abs 3 S 5 | Abweichung: K2-12 |
| WV | `wrg_erfuelltDurchSanierungsplan` | § 92 Abs 5 | stimmt |
| WV | `wrg_auftragAnMitglied` | § 94 Abs 1 S 1, § 94 Abs 1 S 2 | stimmt |
| WV | `wrg_unterlagenRechtzeitig` | § 94 Abs 4 | stimmt |
| WV | `wrg_verbandIstPartei` | § 94 Abs 5 S 1, § 94 Abs 5 S 2 | stimmt |
| WV | `wrg_notmassnahmeErlaubt` | § 95 Abs 2 | stimmt |
| WV | `wrg_stellungnahmeEinzuholen` | § 95 Abs 3 | stimmt |
| WV | `wrg_beschlussZuBeheben` | § 96 Abs 3 S 1 | stimmt |
| WV | `wrg_ersatzvornahmeVerband` | § 96 Abs 3 S 3 | stimmt |
| WV | `wrg_verschwiegenheitGilt` | § 97 Abs 1 S 1, § 97 Abs 1 S 2 | stimmt |
| WV | `wrg_fassung97` | § 97 | Hilfsgröße |
| WV | `wrg_schlichtungsanrufungFrist` | § 97 Abs 2 S 1 | stimmt |
| WV | `wrg_rechtsschutz` | § 97 Abs 2 S 2, § 97 Abs 3 S 2 | stimmt |

## Erledigung

Stand 26. Dezember 2026. Jeder Fund wurde am Normtext nachgeprüft. Die Funktionen heißen seit K4-8 ohne Präfix `wrg_`; die Namen oben sind die alten.

### K1

* **K1-1** erledigt. Antwort beginnt mit „Nicht unbedingt“ und nennt die Folge des Schweigens (§ 111 Abs 4). Der Kopf von `Zwangsrechte60` weist darauf hin; gerechnet wird § 111 Abs 4 erst in Paket 6.
* **K1-2** erledigt: Befund auf der Webseite und Modulkopf neu gefasst.
* **K1-3** erledigt: dauernde Einrichtung nach lit g `offen`, Grund im Dokumentationskommentar.
* **K1-4** erledigt: `anlagenEinzuloesen` verlangt jetzt das Begehren des Eigentümers.
* **K1-5** erledigt: Streitgegenstand als Eingabe (Wahlbeschwerde, Ausscheidungsantrag der Körperschaft, sonstiger).
* **K1-6** erledigt: `anrufungGenossenschaft` hat die Eingabe `zumutbareFristVerstrichen`; VwGH 2002/07/0098 und 2013/07/0253 wörtlich zitiert. Aus `anrufung` wurden zwei Funktionen (Genossenschaft, Verband).

### K2

* **K2-1** teilweise: `einfacheMehrheit` hat den Satzungsvorbehalt. Für `vorstandsbeschluss` trifft der Fund nicht zu, § 88e Abs 4 Satz 3 nennt keinen.
* **K2-2** erledigt für § 77 Abs 5 und § 88c Abs 5 („wenigstens“: verlangt die Satzung mehr, `offen`). § 88b Abs 3 hat weder „wenigstens“ noch Vorbehalt; dort nur umbenannt (`zweckerweiterungMehrheitErreicht`) und mit Datum.
* **K2-3** erledigt: `obmannwahlGenossenschaft` (Ausnahme nur Direktwahl) und `obmannwahlVerband`.
* **K2-4** erledigt. **K2-5** erledigt (`offen`). **K2-6** erledigt (lit d `offen`). **K2-7** erledigt (`offen` für sonstige Verpflichtete bei dauernden oder nach § 72 gedeckten Eingriffen).
* **K2-8** erledigt: Bedingungen „entbehrlich geworden“ und „im Bereich“ ergänzt.
* **K2-9** erledigt: `offen` bzw. Name und Kommentar auf „nach dieser Bestimmung“ eingeschränkt; der landwirtschaftliche Betrieb ist Eingabe.
* **K2-10** erledigt: Zwangsgenossenschaft ohne Sicherstellung jetzt `offen`, Kommentar angepasst.
* **K2-11** erledigt: Einbeziehung, maßgebende Liegenschaft, Ausscheiden und Auflösung als Eingaben.
* **K2-12** erledigt: fehlende Bedingungen ergänzt (drei Beteiligte, Satzung beim Verband, „keine Bedenken“, Eigentümer beim Nichtmitglied); die Abberufung liefert außer im Verneinungsfall `offen`.
* **K2-13** erledigt: Spannung heißt jetzt „Wie wird die Duldung nach § 72 durchgesetzt?“ mit wörtlichen Zitaten beider Seiten.

### K3

* **K3-1** erledigt: unmögliche Eingaben liefern `offen` oder `none`.
* **K3-2** erledigt: Stichtage in den genannten Funktionen; die Ersatzfrist nach § 72 Abs 2 rechnet jetzt wie § 58 über `Eingriffe56.ersatzFrist58` (Stichtag 1. 1. 2000, der Absatz steht schon in der Fassung von 2000).
* **K3-3** erledigt: `kostenaufteilungDurchBehoerde`.
* **K3-4** erledigt: `haftungNachEigentuemerwechsel`, in Frage und Befund zum Hauskauf genannt (§ 88g hat keinen entsprechenden Satz 3).
* **K3-5** erledigt für § 68 (Beitrag Zug um Zug als Rechtsfolge). Die Frist nach § 62 Abs 1 wird weiter nicht gerechnet; das steht jetzt im Modulkopf.
* **K3-6** erledigt: `Verunreinigung31.duldungDritterBeiMassnahmen` rechnet § 31 Abs 5 Satz 2 über `duldung72`. Kein veröffentlichtes Ergebnis geändert.

### K4

* **K4-1** keine Änderung nötig: „Nicht unbedingt“ ist eine zulässige klare Antwort.
* **K4-2** erledigt. **K4-3** erledigt: zwei Fragen (jetzt sechs). **K4-4** erledigt. **K4-5** erledigt.
* **K4-6** erledigt: die `@nicht-modelliert`-Zeile ist entfallen.
* **K4-7** erledigt: RS0109023 ohne Absatznummer, RS0129005 mit dem Satz zur Entschädigung statt eigener Folgerung.
* **K4-8** erledigt: Präfix bei Funktionen, Typen und Beispielwerten der fünf Module entfernt; Sätze behalten es.
* **K4-9** erledigt: Stichworte in `site/suche.json`, ein Satz auf der Körperschaften-Seite.

### Offen

* § 111 Abs 4 und § 117 (Paket 6), Dauer der Frist nach § 62 Abs 1.
* Die Fristfunktionen in `Grundlagen` sind nicht zusammengelegt (Prüfpunkt 2 und 6), andere WRG-Module mit Daten vor 2000 nicht geprüft.
* Kein Gate, kein Vollbau, keine Linkprüfung der Webseite.

### Mutation

`tools/mutiere.py -j 1` über die geänderten und neuen Funktionen: 308 Mutanten, 279 gültig, 29 ungültig. Der Lauf hatte 7 Überlebende; drei sind durch zwei neue Testfälle getötet (Postaufgabe am Tag des Einlangens, Fristbeginn vor 2000).
Vier bleiben, alle gleichwertig: in `vorarbeitenFrist` liefert die Kappung auf den Tag der Bekanntgabe bei Gleichheit denselben Tag; in `zaehlendeStimmen` ist der Zähler des Deckels immer 1; in `erwerberSchuldetPersoenlich`
ist `beitragspflichtLaeuft` in seinen zwei Eingaben symmetrisch; in `zweckerweiterungMehrheitErreicht` zählt die Zahl der Anwesenden beim Umlaufbeschluss nicht.
