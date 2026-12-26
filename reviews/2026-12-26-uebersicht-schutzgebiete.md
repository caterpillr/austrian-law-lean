# Übersicht „Nationalparks und Schutzgebiete“ (26. 12. 2026)

Seite `site/schutzgebiete.md`, Module `AustrianLawLean/Nationalparks/` (9), `Schutzgebiete/{Formen,Beispiele,Uebersicht}.lean`,
`Fragen/Schutzgebiete.lean`, Daten `site/naturschutzgebiete.json`, Test `verify/test_uebersicht_schutzgebiete.py`.

## Tabellenzeile → Funktion → Paragraf → RIS-Nummer

| Zeile | Funktion | Paragrafen (RIS) |
|---|---|---|
| Neusiedler See | `Nationalparks.NeusiedlerSee.regel` | § 5 Bgld. NPG (LBG40029135) |
| Hohe Tauern K | `HoheTauernKtn.regel` | §§ 6, 8, 42 K-NBG (LKT40012863, -865, LKT40019763), VO § 6 (LKT40006624), §§ 14, 15, 17 K-NSG (LKT40011636, LKT40015748, LKT40011638) |
| Hohe Tauern S | `HoheTauernSbg.regel` | §§ 3, 6, 7 (LSB40026404, LSB40016698, LSB40026405) |
| Hohe Tauern T | `HoheTauernTir.regel` | §§ 6, 7, 8 (LTI40037364, LTI12003416, LTI12003417) |
| Donau-Auen NÖ | `DonauAuen.noe` | §§ 5, 6 NÖ NPG (LNO40027085, -086), VO §§ 2, 5 (LNO40036552, -555) |
| Donau-Auen W | `DonauAuen.wien` | § 6 Wr. NPG (LWI40013528) |
| Thayatal | `Thayatal.regel` | §§ 5, 6 NÖ NPG, VO § 2 (LNO40023254) |
| Kalkalpen | `Kalkalpen.regel` | §§ 7–9 Oö. NPG (LOO40002300, LOO40026999, LOO40027000), VO § 13 (LOO40026700) |
| Gesäuse | `Gesaeuse.regel` | § 8 (LST40015332) |
| Länder-Tabelle | `Schutzgebiete.fundstelle`, `nsgRegel` | Nummern im Kopf von `Formen.lean` |
| Beispiele | `Schutzgebiete.Beispiele.verbote` | Nummern im Kopf von `Beispiele.lean` |

Alle Quellen sind am 26. 12. 2026 gelesen; keine Zeile stützt sich auf ein älteres Modul, daher keine Stichprobe alter Module.

## Auslegungen

1. Kärnten: §§ 14, 15, 17 K-NSG gelten auch im Nationalpark (§ 42 K-NBG nimmt nur §§ 23–26 aus und schränkt Abschnitt III nicht ein).
2. „Nicht geregelt“ heißt: in den genannten Bestimmungen nicht genannt. Ob ein Campingfeuer ein verbotener „Eingriff“ ist,
   entscheidet die Seite nicht; die Zelle sagt, dass jeder Eingriff verboten ist.
3. Gesäuse: Das Befahren abseits der Straßen ist in der Bewahrungszone nach § 8 Abs 4 Z 1 iVm Abs 3 Z 1 gestattet.

## Naturschutzgebiets-Liste

Titelsuche `Naturschutzgebiet*` je Land, Landesrecht konsolidiert, Fassung 26. 12. 2026. Treffer (Dokumente): Bgld 91, K 74,
NÖ 51, OÖ 674, Sbg 118, Stmk 792, T 120, V 223, W 11. Ausgeschlossen: reine Europaschutzgebiets-, Naturpark-,
Managementplan- und Kennzeichnungsverordnungen sowie „Landschaftsschutzgebiet Rauth“ (K, 20000898; Titel nennt ein
Naturschutzgebiet, Kurztitel ein Landschaftsschutzgebiet). Einträge: Bgld 8, K 42, NÖ 76 (Absätze des § 2 der
Sammelverordnung), OÖ 119, Sbg 14, Stmk 124, T 18, V 24, W 1 = 426.

## Was fehlt und warum

* Gemeinde fehlt bei Teilen der Einträge (vor allem Kärnten und Steiermark): weder Titel noch ein § 1 im RIS nennen sie.
* Die Titelsuche findet Verordnungen ohne das Wort im Titel nicht; Verordnungen und Bescheide der Bezirkshauptmannschaften
  stehen oft nicht im RIS. Die Seite sagt, dass sie nur zeigt, was im RIS steht.
* Keine Einzellisten für Landschaftsschutzgebiete, Naturdenkmäler, Europaschutzgebiete und keine Zahlen dazu.
* Keine Webadressen der Nationalparks (nicht belegt).
* Kein Entscheidungsbaum: Zelten, Feuer und Pflücken hängen an der Verordnung des einzelnen Gebiets; ein Baum endete fast
  überall bei „in die Verordnung sehen“.
* Rechtsprechung nicht recherchiert (in jedem Modul so vermerkt).

## Prüfungen

Bau der neuen Module und Fragen mit `--wfail`; `tools/mutiere.py -j 1`: alle Mutanten der Regelfunktionen getötet (nach
ergänzten Sätzen). Offen: Mutanten der Verbotslisten in `Beispiele.lean` – reine Daten ohne Regel; sie bindet der Seitentest
(Listen wörtlich und Prüfsummen). 14 Mutationen am Seitentest, alle erkannt: Zelle, RIS-Link, Zeile gelöscht, Modulpfad, Zahl
in einer Notiz, Land, Paragraf der Länder-Tabelle, Listeneintrag gelöscht, Listen-Adresse, Modulwert, Verbotsliste,
Grundregel eines Landes, Warnhinweis, Zahl in einer Listenüberschrift.

Korrekturen an bestehenden Modulen: keine.
