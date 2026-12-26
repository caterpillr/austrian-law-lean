# Übersicht „Nationalparks und Schutzgebiete“ (26. 12. 2026)

Seite `site/schutzgebiete.md`, Module `AustrianLawLean/Nationalparks/` (9), `Schutzgebiete/{Formen,Beispiele,Uebersicht}.lean`,
`Fragen/Schutzgebiete.lean`, Daten `site/naturschutzgebiete.json`, Test `verify/test_uebersicht_schutzgebiete.py`.

## Tabellenzeile → Funktion → Paragraf → RIS-Nummer

| Zeile | Funktion | Paragrafen (RIS) |
|---|---|---|
| Neusiedler See | `Nationalparks.NeusiedlerSee.regel` | § 5 Bgld. NPG (LBG40029135); Verordnung Neusiedlersee §§ 1, 2, 7 (LBG40006056, -057, -062) |
| Hohe Tauern K | `HoheTauernKtn.regel` | §§ 6, 8, 42 K-NBG (LKT40012863, -865, LKT40019763), VO §§ 6, 8, 9 (LKT40006624, -626, -627), §§ 14, 15, 17 K-NSG (LKT40011636, LKT40015748, LKT40011638) |
| Hohe Tauern S | `HoheTauernSbg.regel` | §§ 3, 6, 7 in der Fassung ab 1. 1. 2027 (LSB40032133, -135, -136) |
| Hohe Tauern T | `HoheTauernTir.regel` | §§ 3, 6, 7, 8, 9 (LTI12003412, LTI40037364, LTI12003416, LTI12003417, LTI12003418) |
| Donau-Auen NÖ | `DonauAuen.noe` | §§ 4, 5, 6 NÖ NPG (LNO40027084, -085, -086), VO §§ 2, 5 (LNO40036552, -555), Naturschutzgebiete § 2 (LNO40088817), § 11 NÖ NSchG (LNO40007765) |
| Donau-Auen W | `DonauAuen.wien` | § 6 Wr. NPG (LWI40013528) |
| Thayatal | `Thayatal.regel` | §§ 4, 5, 6 NÖ NPG, VO § 2 (LNO40023254), Naturschutzgebiete § 2 |
| Kalkalpen | `Kalkalpen.regel` | §§ 7–9 Oö. NPG (LOO40002300, LOO40026999, LOO40027000), VO § 13 (LOO40026700) |
| Gesäuse | `Gesaeuse.regel` | §§ 8, 15 (LST40015332, LST40021238) |
| Länder-Tabelle | `Schutzgebiete.fundstelle`, `nsgRegel` | Nummern im Kopf von `Formen.lean` |
| Beispiele | `Schutzgebiete.Beispiele.verbote` | Nummern im Kopf von `Beispiele.lean` |

Alle Quellen sind am 26. 12. 2026 gelesen; keine Zeile stützt sich auf ein älteres Modul, daher keine Stichprobe alter Module.

## Auslegungen

1. Kärnten: §§ 14, 15, 17 K-NSG gelten auch im Nationalpark (§ 42 K-NBG nimmt nur §§ 23–26 aus und schränkt Abschnitt III nicht ein).
2. ‚Keine eigene Regel gefunden‘ heißt: in den genannten Bestimmungen nicht genannt. Wo das Forstgesetz oder das
   Naturschutzgesetz greift, sagt die Zelle das. Ob ein Campingfeuer ein verbotener „Eingriff“ ist,
   entscheidet die Seite nicht; die Zelle sagt, dass jeder Eingriff verboten ist.
3. Gesäuse: Das Befahren abseits der Straßen ist in der Bewahrungszone nach § 8 Abs 4 Z 1 iVm Abs 3 Z 1 gestattet.

## Naturschutzgebiets-Liste

Titelsuche je Land im konsolidierten Landesrecht, Fassung 26. 12. 2026: `Naturschutzgebiet*`, `Natur- und
Europaschutzgebiet*`, `*schutzgebietsverordnung`, `Naturschutzgebietsverordnung*` (Salzburg) und `Natur- und
Landschaftsschutz*`. Die 423 gefundenen Vorschriften stehen in `verify/naturschutzgebiete_treffer.json`, jede gelistet oder
mit Grund ausgeschlossen. Einträge: Bgld 9, K 43, NÖ 76 (Absätze des § 2 der Sammelverordnung), OÖ 120, Sbg 28, Stmk 130,
T 19, V 24, W 1 = 450.

## Was fehlt und warum

* Gemeinde fehlt bei Teilen der Einträge (vor allem Kärnten und Steiermark): der Titel nennt sie nicht.
* Die Titelsuche findet Verordnungen ohne das Wort im Titel nicht (in Tirol fehlt etwa das Naturschutzgebiet Karwendel); Verordnungen und Bescheide der Bezirkshauptmannschaften
  stehen oft nicht im RIS. Die Seite sagt, dass sie nur zeigt, was im RIS steht.
* Keine Einzellisten für Landschaftsschutzgebiete, Naturdenkmäler, Europaschutzgebiete und keine Zahlen dazu.
* Keine Webadressen der Nationalparks (nicht belegt).
* Kein Entscheidungsbaum: Zelten, Feuer und Pflücken hängen an der Verordnung des einzelnen Gebiets; ein Baum endete fast
  überall bei „in die Verordnung sehen“.
* Rechtsprechung: nur zwei Entscheidungen (in den Modulen Donau-Auen und Kalkalpen), sonst nicht recherchiert.
* Europaschutzgebietsverordnungen sind nicht auf Besucherregeln geprüft.

## Prüfungen

Bau der geänderten Module und Fragen mit `--wfail`. Mutation und Seitentest: siehe den Abschnitt „Erledigung“ im Bericht der
Zweitprüfung.

Korrekturen an bestehenden Modulen: keine.

## Gate

Volles Gate am 26. Dezember 2026 auf `90f0325fa`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
