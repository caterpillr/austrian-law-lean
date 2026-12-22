# Review PR #1262: Sterbeverfügungsgesetz (22. 12. 2026)

Zweiter Leser, nur gelesen. Geprüft gegen RIS (geltende Fassung und Altfassungen), BGBl. I Nr. 69/2026 (kundgemacht am 29. 7. 2026),
VfGH G 229/2023 (Rechtssatz und Volltext), ErläutRV 525 und AB 567 d.B. XXVIII. GP, Art 140 B-VG. Inoffiziell, keine Rechtsauskunft.

**Zahl je Klasse:** K1: 0, K2: 2, K3: 4, K4: 4.

## Befunde

### 1. K2: Übergang 1. 6. bis 29. 7. 2026: eine offene Frage ist als „wirksam“ entschieden

`AustrianLawLean/StVfG/Wirksamkeit.lean:98-100` (Annahme 4), `:213-217` (`wirksamAm`, Zweig `nachAufhebung`), `:384`
(`aufhebung_grenze`), `:60-62` (Materialien).

Betroffen sind Verfügungen, deren Jahr zwischen 1. 6. und 29. 7. 2026 endete (errichtet 1. 6. bis 29. 7. 2025). Beispiel:
errichtet am 1. 6. 2025, Stichtag 15. 6. 2026: `wirksamAm = true`.

Art 140 Abs 7 B-VG, zweiter und dritter Satz: „Auf die vor der Aufhebung verwirklichten Tatbestände mit Ausnahme des Anlassfalles
ist jedoch das Gesetz weiterhin anzuwenden, sofern der Verfassungsgerichtshof nicht in seinem aufhebenden Erkenntnis anderes
ausspricht. Hat der Verfassungsgerichtshof in seinem aufhebenden Erkenntnis eine Frist gemäß Abs. 5 gesetzt, so ist das Gesetz auf
alle bis zum Ablauf dieser Frist verwirklichten Tatbestände mit Ausnahme des Anlassfalles anzuwenden.“

Der VfGH hat eine Frist gesetzt und nichts anderes ausgesprochen (Spruch I: Außerkrafttreten mit Ablauf des 31. 5. 2026, frühere
Bestimmungen treten nicht wieder in Kraft). Ist der ‚verwirklichte Tatbestand‘ die Errichtung, gilt die Jahresfrist für diese
Verfügungen weiter. Ist es der Ablauf, gilt sie nicht (Lesart des Modells). Das Modul nennt Art 140 Abs 7 nirgends.

Die Materialien entscheiden das nicht. ErläutRV 525, ‚Zu Z 8 (§ 14)‘: ‚so kann sich weiters die Frage stellen, ob jene
Sterbeverfügungen, deren Wirksamkeit nach dem § 10 Abs. 2 aF erst nach dem 1.6.2026, aber noch vor dem Inkrafttreten der Novelle
abgelaufen wäre, nun unbeschränkt wirksam wären. Damit dieser Zweifelsfall nicht eintritt‘, soll die neue Frist auch für ältere
Verfügungen gelten. Sie nennen einen Zweifel und räumen ihn nur ab dem Inkrafttreten aus. „das stützt Annahme 4“
(`:62`) ist damit nicht gedeckt.

Vorschlag: In diesem Fenster `offen` ausgeben (`wirksamAm` als `Wertung`) oder die Lesart als Eingabe mit Voreinstellung `.offen`
führen; Art 140 Abs 7 B-VG mit beiden Lesarten nennen; den Satz „stützt Annahme 4“ ersetzen; `aufhebung_grenze` (dritte Zeile),
`site/befunde.md` und den Befund zur Altverfügung nachziehen. Die Frage zum 15. 7. 2025 bleibt richtig (beide Lesarten: Juni 2026
wirksam, 1. 8. 2026 nicht).

### 2. K2: `wirksamAm` gibt Erneuerungen ohne ihren Tatbestand als wirksam aus

`Wirksamkeit.lean:189-218`, Annahme 5 (`:100-101`).

§ 8a Abs 1: „Eine Sterbeverfügung kann wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf innerhalb von fünf Jahren ab
ihrer Errichtung schriftlich erneuert werden. Dazu ist die Bestätigung einer ärztlichen Person nach § 8 Abs. 1 dritter Satz
notwendig, die nicht älter als ein Jahr ist.“

Jeder Tag in `erneuerungen` zählt, auch wenn `pruefeErneuerung` ihn ablehnt oder offen lässt. Von Hand aus der Definition
nachgerechnet:

* errichtet 5. 1. 2026, „erneuert“ 1. 1. 2040: am 1. 6. 2040 `true` (fünf Jahre verstrichen);
* errichtet 1. 3. 2025, „erneuert“ 1. 3. 2026 (vor der Novelle): am 1. 8. 2026 `true`, obwohl die Verfügung abgelaufen ist;
* Erneuerung am 6. 1. 2031 (`fristendeOffen`): in der Liste ergibt sich `true`, ohne Eintrag `false`; offen kann der Typ nicht.

Die Annahme im Kopf („prüft der Aufrufer“) fängt unmögliche Eingaben nicht ab (AGENTS.md 3.2).

Vorschlag: Die Liste führt je Erneuerung Tag, Bestätigungstag und Stelle; `wirksamAm` ruft `pruefeErneuerung` und gibt eine
`Wertung` aus (abgelehnt: zählt nicht; offen: `offen`). Passt mit Befund 1 zusammen.

### 3. K3: Aufklärung über die Behandlungsalternativen ist nicht an die zwei Aufklärungen gebunden

`Errichtung.lean:194-198`, `:263-268` (`reihenfolgeEingehalten`).

§ 8 Abs 1: „Die Sterbeverfügung muss innerhalb von fünf Jahren nach der ärztlichen Aufklärung über die Behandlungsalternativen
errichtet werden.“ § 7 Abs 3: „Eine ärztliche Person, die über die Behandlungsalternativen aufklärt (Abs. 2 Z 1), …“ gehört zu den
zwei Aufklärungen nach § 7 Abs 1.

Gegenbeispiel: `{ beispiel ⟨2031, 11, 4⟩ with behandlungsaufklaerung := ⟨2031, 10, 1⟩, bestaetigung := some ⟨2031, 10, 1⟩ }`
ergibt `zulaessigImModell`, obwohl beide Aufklärungen vom November 2026 stammen. Ein beliebiges späteres Datum setzt die
Fünfjahresfrist neu.

Vorschlag: `behandlungsaufklaerung` (und die weitere) müssen der Tag der ersten oder der zweiten Aufklärung sein; soll eine
spätere ergänzende Aufklärung genügen, als Lesart nennen bzw. `offen` ausgeben. Dazu ein Satz.

### 4. K3: Kein Anfangstag in `wirksamAm`; Aufklärungen vor 2022

`Wirksamkeit.lean:210-212`, `Errichtung.lean:264`, `:274`.

§ 14 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 2022 in Kraft.“ `pruefe` hat die Schranke, `wirksamAm` nicht:
errichtet 1. 1. 2020, Stichtag 1. 6. 2020 ergibt `true`. Auch eine Aufklärung von 2021 trägt eine Errichtung 2022.

Vorschlag: Errichtung vor dem 1. 1. 2022 in `wirksamAm` abfangen; für die Aufklärung mindestens eine Annahme nennen.

### 5. K3: Grenzfälle ohne Satz (erwartbar überlebende Mutanten)

Kein Mutationslauf (VM-Last), aus den Sätzen abgelesen:

* `pruefe`: `zweiAerztlichePersonen := false` kommt nicht vor (nur `palliativ`);
* `inkrafttretenGesetz`: kein Paar 31. 12. 2021 / 1. 1. 2022 (nur 1. 3. 2021);
* `reihenfolgeEingehalten`: `weitereBehandlungsaufklaerung` vor der ersten Aufklärung oder nach der Errichtung;
* `wirksamAm`, Zweig `nachAufhebung`: Widerruf und Stichtag vor der Errichtung;
* `deckt`: Grenztage des Widerrufs gegen den Erneuerungstag (`s = w`).

Vorschlag: je ein Grenzsatz.

### 6. K3: Neues Gesetz ohne Gesetzesseite

`site/gesetze/liste.json` hat keinen Eintrag `StVfG` (Gesetzesnummer 20011782). AGENTS.md, „Gesetzesseiten“: Eintrag in
`site/gesetze/liste.json`, dann `python3 tools/gesetze_gliederung.py abholen --gesetz StVfG`. Weder `verify/test_gesetze.py`
(58 Tests, OK) noch `gesetze_gliederung.py pruefen` melden etwas; das Kürzel stünde ohne Link in der Tabelle.

### 7. K4: Hinweis auf Beratung und Telefonseelsorge 142 fehlt auf der Webseite

`Fragen/Sterbeverfuegung.lean:11-15`; `site/build.py`, `fragen_abschnitte` und `fragen_seiten`.

Die Fragenseite übernimmt nur die Titelzeile des Dateikopfs und alles nach `namespace`. Beide Hinweise erscheinen dort nicht,
auch nicht in `site/befunde.md`; sichtbar sind sie in der Datei (und im Modultext der API-Dokumentation). § 7 Abs 2 Z 4: „einen
Hinweis auf konkrete Angebote für ein psychotherapeutisches Gespräch sowie für suizidpräventive Beratung“. Unter den Befunden
zu diesem Paket ist das der wichtigste Text-Fund.

Vorschlag: Den Hinweis mit 142 sichtbar auf die Fragenseite setzen (etwa ein Abschnitt `/-! … -/` nach `namespace` mit
Unterstützung im Erzeuger, oder ein fester Zusatz je Seite) und in den Eintrag in `site/befunde.md`.

### 8. K4: Wortlaut der Befunde

`Wirksamkeit.lean:82`, `site/befunde.md:582`.

* „ein abrupter Übergang“ ist eine Wertung. Vorschlag: „Drei Fassungen im Jahr 2026“.
* Das Beispiel 29. 7. 2025 verliert die Wirksamkeit am 30. 7. 2026, das ist zugleich der erste Tag nach einem vollen Jahr. Der
  Text liest sich, als habe erst die Novelle gekürzt; ein Halbsatz („zugleich der Tag nach Ablauf eines Jahres“) fehlt.
* „gilt eine Erneuerung vor dem Ablauf nicht länger als eine am letzten Tag“: gemeint ist „endet nie später“ (so der Satz). Als
  Überschrift für Laien kann es als Rat zum Zuwarten gelesen werden; nüchtern etwa: „Das Jahr einer Erneuerung zählt ab ihrem Tag,
  auch wenn sie erst später zu gelten beginnt.“

### 9. K4: Doppelte Namen und Bausteine

`fuenf_jahre_grenze` steht in beiden neuen Modulen (`Errichtung.lean:420`, `Wirksamkeit.lean:400`) und noch zweimal im Projekt
(AGENTS.md: Satznamen sind projektweit eindeutig). Auch `bestaetigung_grenze`, `frage_ablauf`, `frage_wartefrist`, `jahresgrenze`
gibt es schon. `le_trans'` (`Wirksamkeit.lean:154`) verdoppelt `Grundlagen.Pflichtschablone.le_trans`; `le_total'`,
`plusJahre_eins` und `plusJahre_eins_mono` sind allgemeine Kalendersätze und gehören nach `Grundlagen`.

### 10. K4: § 902 ABGB zur Wartefrist nicht erwähnt

`Errichtung.lean:88-92`. § 902 Abs 2 ABGB: „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf
denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses
entspricht, mit dem der Lauf der Frist beginnt, …“ Annahme 1 nennt § 902 nur für das Jahr. Er spricht für `nachFristablauf`
(die zwölf Wochen enden erst mit dem 25. 1. 2027), entscheidet aber nicht ausdrücklich, was ‚frühestens … nach‘ heißt.
Vorschlag: als Argument nennen.

## Antworten

1. **§§ 6 bis 8.** Voraussetzungen und Längen entsprechen dem geltenden Wortlaut: 84 bzw. 14 Tage ab der ersten Aufklärung
   (2. 11. 2026: 25./26. 1. 2027 bzw. 16. 11. 2026), ein Jahr ab der zweiten (9. 11. 2027 / 10.), Bestätigung ein Jahr ab
   Ausstellung (2. 11. 2028 / 3.), fünf Jahre (2. 11. 2031 Sonntag, 3. offen, 4. nein). Die zwei Lesarten sind vertretbar: § 902
   legt das Fristende fest und spricht für die strengere, das StVfG ordnet nichts an (Befund 10). Die Lesart ist Pflichteingabe,
   nichts ist still entschieden. Zur Bindung der Aufklärung über die Alternativen siehe Befund 3.
2. **§§ 8a, 10 Abs 2.** Alle drei Fassungen und alle Zitate stimmen mit RIS und BGBl überein. Die Novelle fügt in § 1 Abs 2 und 3
   die Erneuerung ein, ändert § 6 Abs 1 und 4, ersetzt den dritten Satz von § 8 Abs 1 durch drei Sätze, fügt § 8a ein, fasst § 10
   Abs 2 und 3 neu und ergänzt § 14 Abs 2. Der VfGH hat in § 10 Abs 2 „, sowie nach Ablauf eines Jahres nach ihrer Errichtung“
   (und eine Folge in § 10 Abs 3 Z 1, dazu „anbietet, ankündigt oder“ in § 12 Abs 1) aufgehoben, mit Ablauf des 31. 5. 2026.
3. **Übergangsrecht.**

   | Ereignis | Stichtag | Richtung | Grenztage im Modell |
   |---|---|---|---|
   | Gesetz (§ 14 Abs 1) | 1. 1. 2022 | Beginn | `pruefe` ja, `wirksamAm` nein (Befund 4) |
   | Aufhebung (VfGH) | Ablauf 31. 5. 2026 | Jahresfrist entfällt | 31. 5./1. 6. richtig; Altfälle Befund 1 |
   | §§ 1, 6, 8, 8a, 10 neu (§ 14 Abs 2 Satz 1) | Ablauf 29. 7. 2026 | ab dann | 29./30. 7. richtig |
   | § 8 Abs 1 Satz 3, 4 (Satz 2) | Bestätigung nach 29. 7. 2026 | nur neue | Erneuerung: 29. 7. offen, 30. 7. ja |
   | § 8 Abs 1 Satz 5 (Satz 3) | Errichtung nach 29. 7. 2026 | nur neue | 29. 7. nein, 30. 7. ja |
   | § 8a, § 10 Abs 2, 3 (Satz 4) | 30. 7. 2026 | auch ältere Verfügungen | richtig |
   | Erneuerung vor ärztlicher Person (Satz 5) | 1. 2. 2027 | ab dann | 31. 1./1. 2. richtig |

   29. 7. 2025: Im Juni 2026 wirksam und am 30. 7. 2026 nicht mehr, in beiden Lesarten. ‚Ohne Frist‘ ist die Lesart des Modells;
   für Errichtungen ab 1. 6. 2025 macht sie beim Ergebnis einen Unterschied (Befund 1). `pruefe` wendet auf ältere Errichtungen
   den neuen Text an; in den modellierten Punkten (Datum der Bestätigung, keine Fünfjahresgrenze) ergibt sich dasselbe.
4. **Freies Fristende.** Das Unwirksamwerden ist bloßer Zeitablauf (rechnerischer Tag, Gegenlesart genannt), die Erneuerung eine
   Handlung. `offen` am 6. und 7. 1. 2031 ist richtig: Rechtsprechung zu § 903/Art 5 spricht für die Verschiebung, das Beispiel
   der Materialien dagegen, zum StVfG gibt es nichts.
5. **Ergebnistyp, Präparat.** `pruefe` und `pruefeErneuerung` haben je Mangel einen Ausgang; `wirksamAm` ist `Bool` und gibt
   Offenes als wirksam aus (Befunde 1, 2). **Keine Angabe zu Präparat, Dosis, Abgabe oder Durchführung** in Modulen, Fragen,
   Befunden, Stand oder Bericht; § 11 nur als ‚nicht modelliert‘. Kein K1.
6. **Rechtsprechung.** Selbst abgefragt (VfGH, Justiz, VwGH, LVwG, BVwG, Norm und Suchwort getrennt): nur G 229/2023 (VfGH) und
   OLG Wien 32 Bs 54/26i (Strafsache, legt nichts Modelliertes aus). Nichts Einschlägiges fehlt. Die VfGH-Wiedergaben
   (Wartefrist, zwei Wochen, palliativmedizinische Qualifikation, Vorgabe zur Erneuerung) stehen so im Volltext.
7. **Fragen, Befund, Kopf.** Dritte Person, sachlich, Antworten decken sich mit den Sätzen, keine Anleitung. Hinweis und 142
   sind auf der Webseite nicht sichtbar (Befund 7). Wortlaut siehe Befund 8.
8. **Modellierung.** Fehlender Tatbestand und Bool statt `offen`: Befunde 1, 2; lose Eingabe: 3, 4; Namen und Doppel: 9.
   `fruehe_erneuerung_nie_laenger` ist im Kern Monotonie von ‚plus ein Jahr‘. `vfgh_vorgabe_erneuerung` entfaltet die Definition
   (ausgewiesen). Keine stillen Voreinstellungen, Wertungen als `Wertung`.
9. **Stand und Werkzeuge.** `stand/` vollständig (§§ 1, 3, 6, 7, 8, 8a, 10, 14, zwei VfGH-Abfragen; `ris.py stand` für §§ 8, 10:
   0 offen). `THEMA_GESETZ` und `FRAGEN_GRUPPE` eingetragen. Gesetzesseite fehlt (Befund 6). `site/befunde.md`: kein Vorwurf an
   den Gesetzgeber; Wortlaut Befund 8. Grün: `test_gesetze`, `test_ris`, `hash_gate`, `stellen --streng`, `zitate` (offline
   fehlen Texte im Zwischenspeicher, online OK), `hinweise` (0 Fehler; ein Namenshinweis zu
   `vor_novelle_keine_fuenfjahresgrenze`, unbedenklich), `kernlogik`, `module_erzeugen --pruefen`. Keine lokalen Pfade im
   mitgelieferten Bericht.

## Definitionen, die eine Mutation brauchen

`wirksamAm`, `deckt`, `reihenfolgeEingehalten`, `pruefe`, `pruefeErneuerung`, `fristRechtzeitig`, `bestaetigungGueltig`,
`fuenfJahreEingehalten`, `fuenfJahresgrenzeEingehalten`, `jahresregelEingehalten`, `wartefristAbgelaufen`, `fassungAm`,
`inkrafttretenGesetz`, `inkrafttretenNovelle`, `erneuerungVorAerztinAb`, `letzterTagStammfassung`.

## Nicht geprüft

* `lake build`, Gate, Mutation, Axiome, Webseitenbau und Linkprüfung (VM-Last, keine `.lake`); die Sätze gelten als vom Bau
  geprüft erst mit dem Gate, die Gegenbeispiele sind von Hand aus den Definitionen gerechnet.
* Rechtsprechung und Lehre zu Art 140 Abs 7 B-VG bei befristeter Wirksamkeit (welcher Tatbestand ‚verwirklicht‘ sein muss).
* 1 Ob 55/13i und 7 Ob 157/07z nur an der Wiedergabe in `Grundlagen/Fristende.lean`, RS0017550 ebenso.
* Stammmaterialien (RV 1177 BlgNR 27. GP).
