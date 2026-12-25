# Übersichtsseite „Fristen im Alltag“

Neue Seite `site/fristen.md` mit 30 Zeilen in sieben Lebensbereichen, je ein durchgerechnetes Beispiel. Die Werte stehen in
`Alltagsfristen/Uebersicht.lean`; `verify/test_uebersicht_fristen.py` vergleicht Dauer, Beginn, freie Tage, Fundstelle und Beispieldaten.
Neues Modul `FAGG/Ruecktrittsfrist.lean` (§§ 11 bis 13 FAGG, Ende der Rücktrittsfrist), drei Fragen in `Fragen/Alltagsfristen.lean`.

## Zeile → Funktion → Paragraph

| Zeile | Dauer | Funktion | Paragraph | NOR |
|---|---|---|---|---|
| Beschwerde gegen einen Bescheid an das Verwaltungsgericht | 4 Wochen | `VwGVG.Beschwerde.beschwerdefristEnde` | § 7 VwGVG | NOR40235305 |
| Einspruch gegen eine Strafverfügung | 2 Wochen | `VStG.Strafverfahren.einspruchRechtzeitig` | § 49 VStG | NOR40205647 |
| Anonymverfügung bezahlen | 4 Wochen | `VStG.Strafverfahren.anonymStatus` | § 49a VStG | NOR40280810 |
| Organstrafverfügung mit Erlagschein bezahlen | 2 Wochen | `VStG.Strafverfahren.organZahlungsfristEnde` | § 50 VStG | NOR40280811 |
| Vorstellung gegen einen Mandatsbescheid | 2 Wochen | `AVG.Erlassung.vorstellungsfristEnde` | § 57 AVG | NOR40280800 |
| Vorlageantrag gegen eine Beschwerdevorentscheidung | 2 Wochen | `VwGVG.Vorverfahren.vorlageantragFristEnde` | § 15 VwGVG | NOR40235309 |
| Beschwerde gegen einen Bescheid des Finanzamts | 1 Monat | `BAO.Beschwerde.monatsfristEnde` | § 245 BAO | NOR40145084 |
| Vorlageantrag an das Bundesfinanzgericht | 1 Monat | `BAO.Beschwerde.vorlageantragFristEnde` | § 264 BAO | NOR40189978 |
| Arbeitnehmerveranlagung beantragen | 5 Jahre | `EStG.Veranlagung.antragRechtzeitig` | § 41 EStG | NOR40274881 |
| Einspruch gegen einen Zahlungsbefehl | 4 Wochen | `ZPO.Notfristen464.einspruchsfristEnde` | § 248 ZPO | NOR40030230 |
| Klagebeantwortung | 4 Wochen | `ZPO.Klage226.beantwortungsfristEnde` | § 230 ZPO | NOR40030213 |
| Berufung gegen ein Urteil | 4 Wochen | `ZPO.Notfristen464.berufungsfristEnde464` | § 464 ZPO | NOR12039811 |
| Rekurs gegen einen Beschluss (Regelfall) | 14 Tage | `ZPO.Rekursverfahren521.rekursfristEnde` | § 521 ZPO | NOR40105052 |
| Wiedereinsetzung beantragen | 14 Tage | `ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde` | § 148 ZPO | NOR12020281 |
| Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume | 14 Tage | `FAGG.Ruecktrittsfrist.fristende` | § 11 FAGG | NOR40162337 |
| Rücktritt von einem anderen Haustür- oder Werbefahrtgeschäft | 14 Tage | `KSchG.RuecktrittFristende.rechnerisch` | § 3 KSchG | NOR40204682 |
| Rücktritt vom Verbraucherkredit | 14 Tage | `VKrG.Verbraucherkredit.ruecktrittsfristTage` | § 25 VKrG | NOR40278371 |
| Gewährleistung bei einer Ware (Verbraucherkauf) | 2 Jahre + 3 Monate | `VGG.Frist.fristEnde, verjaehrungEnde` | § 10 VGG, § 28 | NOR40279639, NOR40237889 |
| Gewährleistung bei Haus oder Wohnung | 3 Jahre + 3 Monate | `ABGB.VerjaehrungHemmung.verjaehrungEnde` | § 933 ABGB | NOR40237220 |
| Kündigung bei monatlicher Miete: spätestens so lange vor dem Kündigungstermin zustellen | 1 Monat | `ZPO.Aufkuendigung560.letzterZustelltag560` | § 560 ZPO | NOR12020706 |
| Einwendungen gegen eine gerichtliche Aufkündigung | 4 Wochen | `ZPO.Aufkuendigung560.einwendungsfristEnde562` | § 562 ZPO | NOR12039902 |
| Zu hohen Mietzins überprüfen lassen | 3 Jahre | `MRG.Mietzins.geltendmachungRechtzeitig` | § 16 MRG | NOR40273694 |
| Kündigung anfechten | 2 Wochen | `ArbVG.Kuendigungsverfahren.anfechtungsfrist` | § 105 ArbVG | NOR40245727 |
| Urlaub verjährt | 2 Jahre | `UrlG.Verjaehrung.verjaehrt` | § 4 UrlG | NOR40137145 |
| Pflichtteil einklagen | 3 Jahre, höchstens 30 Jahre | `ABGB.VerjaehrungKurzeFristen.endeKurz` | § 1487a ABGB | NOR40173068 |
| Scheidung wegen Verschuldens | 6 Monate, höchstens 10 Jahre | `EheG.Scheidung.sechsMonateEnde57` | § 57 EheG | NOR40013413 |
| Vertrag wegen Irrtums anfechten | 3 Jahre | `ABGB.VerjaehrungKlage.inKlagefrist` | § 1487 ABGB | NOR40173066 |
| Schadenersatz | 3 Jahre, höchstens 30 Jahre | `ABGB.VerjaehrungSchadenersatz.klageRechtzeitig` | § 1489 ABGB | NOR12019236 |
| Rechnungen für Waren und Leistungen eines Betriebs | 3 Jahre | `ABGB.VerjaehrungKlage.inKlagefrist` | § 1486 ABGB | NOR40108842 |
| Sonstige Forderungen | 30 Jahre | `ABGB.VerjaehrungKlage.inKlagefrist` | § 1478 ABGB | NOR12019224 |

Gelesen am 25. Dezember 2026: Die herangezogenen Paragraphen haben im RIS dieselben Dokumentnummern wie in den Modulen.

## Neu in Lean

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `beginn` | § 11 Abs 2 FAGG | „Die Frist zum Rücktritt beginnt“ bei Dienstleistungen mit dem Vertragsabschluss, beim Kauf mit dem Besitz der Ware |
| `rechnerisch` | § 11 Abs 1, § 12 FAGG | vierzehn Tage; ohne Information zwölf Monate länger; nachgeholt: vierzehn Tage ab Erhalt |
| `rechtzeitig` | § 13 Abs 1 Satz 3 FAGG | Absendung innerhalb der Frist genügt |

## Auslegungen

* Ende an einem freien Tag beim Rücktritt nach FAGG: Art 5 EuFrÜb, wie bei §§ 3 und 3a KSchG; eine Entscheidung zum FAGG ist nicht gesucht.
* Ohne Information: Die beiden Zählreihenfolgen (erst 14 Tage oder erst zwölf Monate) werden nicht entschieden; weichen sie ab, ist das Ende offen.
* Urlaubsverjährung am freien Tag: Lesart des Moduls `UrlG.Verjaehrung`, auf der Seite so bezeichnet.
* § 1487 ABGB nennt für die Irrtumsanfechtung keinen Beginn; die Seite sagt das so und behauptet keinen.

## Was fehlt und warum

* Ohne Lean-Zeile, nur als Hinweis mit RIS-Link: Versicherung (§ 5c VersVG), Garantie (§ 9a KSchG), Probezeit, Kündigungsfristen im
  Dienstverhältnis, Entlassungsanfechtung, Erbantritt, befristete Miete.
* „Freie Tage: nicht erfasst“ bei Arbeitnehmerveranlagung und Verbraucherkredit: Das Fachmodul rechnet dort ohne Kalender.
* Meldefristen: nicht erfasst. Anfechtung wegen Laesio enormis, Furcht und List: nicht in der Tabelle.
* Die Spalte „Ab wann“ ist eine Beschriftung, die kein Satz trägt; sie prüft nur der Seitentest gegen das Modul.

## Korrekturen

Keine an bestehenden Modulen.

## Prüfungen

* Nur die neuen Module gebaut, kein Vollbau, kein Gate. Die Seite wurde nicht gebaut und nicht im Browser angesehen.
* `stellen.py --streng`, `hinweise.py --nur-fehler`, `zitate_gate.py`, `kernlogik.py`, `hash_gate.py`, `check_sources.sh --ohne-tests`,
  `test_ris.py`, `test_gesetze.py`, Seitentest: ohne Fehler.
* Mutation `FAGG/Ruecktrittsfrist.lean`: 39 von 39 gültigen Mutanten getötet.
* Mutation `Alltagsfristen/Uebersicht.lean`: 133 von 156 gültigen getötet. Überlebende: 20 in der Spalte „Ab wann“, zwei in „Freie Tage“
  (nicht erfasste Zeilen), einer im Hilfswert für den 24. Dezember.
