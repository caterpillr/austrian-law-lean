# Semantisches Review vom 29. Dezember 2026: K-KBBG Anstellung, Bewilligung, Aufsicht

Reviewer: ein weiteres KI-Modell, nach `.agents/skills/semantische-pruefung/SKILL.md`; zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit dem Modell.
Gegenstand: `AustrianLawLean/KKBBG/{Anstellung,Bewilligung,Aufsicht}.lean`, `AustrianLawLean/Fragen/KinderbildungKaerntenPersonal.lean`. Kein RIS-Abruf (Zeitfenster zu),
keine Judikatur geprüft. `lake build` der Fragen (samt Modulen) grün; Funde 1 und 5 mit `#eval` bestätigt. „…“-Zitate der Köpfe und Dokumentnummern stimmen mit den Texten.
Grenztage (Antrag 1. 9./30. 10. 2026, drei Monate 8./10. 5. 2027, vier Wochen 5. 4. 2027, Auflassung 4. 3. 2027, Fassungswechsel 31. 8./1. 9. 2026): übereinstimmend.

## Funde (hoch)

1. **Genehmigung wirkt vor ihrem Datum und ohne Ende.** `Bewilligung.abweichenderBetrieb`, `.genehmigt am`. § 8 Abs 3 erlaubt Genehmigung unter Auflagen, befristet oder
   bedingt; Abs 4 macht erst die Genehmigung zulässig. Modell: `heute` wird nicht gelesen (Anzeige 8. 2., Genehmigung 1. 3., geprüft 9. 2. 2027: `some .ja`), Befristung und
   Bedingung fehlen. Fix: `heute < am` wie `.keine` behandeln; Nebenbestimmungen als Eingabe `eingehalten : Wertung` (Voreinstellung `.offen`); Gegenbeispiele.
2. **Andere Äußerung fehlt.** `Bewilligung.Reaktion`. § 8 Abs 4: „Äußert sich die Landesregierung … nicht“. Eine Äußerung, die weder untersagt noch genehmigt (Bedenken,
   Stellungnahme), kann nur als `.keine` eingegeben werden und ergibt nach Fristablauf `ja`. Fix: Konstruktor `sonstigeAeusserung (am)`, binnen Frist `offen` oder `nein`.

## Funde (mittel)

3. **Aufsicht: Lesart fest verdrahtet.** `Aufsicht.begonnen`, `aufsichtspflicht`, `schulkind_ohne_anmeldung`, `frage_kaernten_hort_anmeldung`. § 16 Abs 2 verbindet lit a und
   b mit „oder“; Abs 1 Satz 2 gibt Aufsicht, „wenn und solange“ Kinder unter der Obhut stehen. Modell: Schulkind (auch fremd gebrachtes Kind), übernommen oder beim Ausflug
   unter Obhut, aber nicht angemeldet: `false`. Fix: in diesem Fall `offen` (`Wertung`), Frage entsprechend; sonst Gegenlesart samt Unterscheidungssatz ausweisen.
4. **Bewilligt heißt nicht zulässig.** `Bewilligung.betriebZulaessig`. § 6 Abs 1 nennt eine notwendige Bedingung; Befristung (§ 6 Abs 5, 6) kann abgelaufen, die Einrichtung
   gesperrt sein (§ 19). Modell: `bewilligt = true` ergibt `ja`. Fix: Eingaben `befristungAbgelaufen`, `gesperrt`, oder umbenennen (`bewilligungVorhanden`).
5. **Höchstdauer vor September 2026 „unbekannt“.** `Bewilligung.befristungHoechstensJahre`. Schon die alte Fassung (`LKT40017871`) sagt „auf höchstens drei Jahre“. Modell:
   `none`, auch vor `modellBeginn`. Fix: `none` vor 1. 9. 2024, `some 3` bis 31. 8. 2026 (Verlängerung weiter über `verlaengerungZulaessig` offen), dann `some 9`.
6. **Außerkrafttreten zum 31. 12. 2026 nicht erwähnt.** Kopf `Anstellung`. Anlage 1: Art. II Abs 1 LGBl. 14/2022 („mit Ablauf des 31. Dezember 2026 außer Kraft“; Abs 2
   betrifft § 34 Abs 3 bis 5) und Art. III Abs 2 LGBl. 88/2022 (Art. I Z 2, 4, 5). Ob §§ 28 bis 34 betroffen sind oder spätere Novellen das überholt haben, ist aus den
   gelesenen Texten nicht zu entscheiden. Modell antwortet für 2027 ohne Vorbehalt. Fix: beide LGBl. und die Novelle 13/2023 lesen; bis dahin als offene Frage in den Kopf.
7. **Strafregisterbescheinigung immer verlangt.** `Anstellung.persoenlich`. § 26a lit c letzter Satz: vor der Aufnahme, im laufenden Dienstverhältnis nur „auf
   Aufforderung“. Der Kopf nennt als Stichtag auch die Verwendung; ohne Aufforderung ergibt eine fehlende Bescheinigung `nein`. Fix: Eingabe `vorAufnahmeOderAufgefordert`.

## Funde (niedrig)

8. `aufnahmeUntersagen`: § 7 Abs 2 nennt nur, wann zu untersagen ist; „alles erfüllt → `nein`“ ist Umkehrschluss. Ob §§ 14a, 14b unter „10 bis 14“ fallen, ist nirgends
   als Frage vermerkt. Fix: Lesart im Kopf, Docstring von `uebrige`.
9. `keine_bewilligung_durch_ablauf`, `frage_kaernten_schweigen_bewilligung`: weder Antrag noch Zeit sind Eingaben; bewiesen ist nur `bewilligt = false → nein`, nicht
   „gleich wie lange der Antrag liegt“. Fix: Docstring und Befund abschwächen oder Einlangen und `heute` als wirkungslos beweisen.
10. `nach30`, `.altausbildung`: ohne Stichtag; nach Ablauf der zehn Jahre (2029) ohne Praktikum noch `offen`. Fix: Stichtag, danach `nein`.
11. `nach28`, `nach29` in `ersatz`: § 34 Abs 1 lit b und d nennen „Prüfungen“; dass auch Lehrgänge und Studien (§ 28 lit d bis i, § 29 lit d) zählen, ist eine
    Lesart, die im Kopf fehlt.
12. `untersagungZulaessig` (§ 34 Abs 5): Untersagung vor der Information ergibt `ja`; anders als die Nachbarn kein `modellBeginn`; Voraussetzung „keine geeignete Person“
    für die Verwendung nicht genannt. Fix: abfangen bzw. als Annahme ausweisen.
13. `entscheidungsfrist`: Fristende von Hand (`plusMonate 3`) ohne Verschiebungsfrage (AGENTS 3.2). `Nicht modelliert` fehlt: § 6 Abs 4 (Auflagen), § 8 Abs 1 Satz 2.
14. Fragen: `frage_kaernten_bachelor_leitung` ohne „ununterbrochen“; `frage_kaernten_schweigen_umbau` fragt, ob der „Umbau“ erlaubt ist, § 8 Abs 4 regelt nur den
    abweichenden Betrieb (Baurecht offen). Fix: Wortlaut der Fragen anpassen.
15. Beispiele: `verlaengerungZulaessig` und `ersatz` (`.sozialIntegrationsStudium`) ohne das Paar 31. 8./1. 9. 2026.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | behoben: eine noch nicht ergangene Reaktion zählt nicht; Genehmigung mit Eingabe `nebenbestimmungenEingehalten` |
| 2 | behoben: `Reaktion.sonstigeAeusserung`, binnen Frist `offen` |
| 3 | behoben: `begonnen` ist eine `Wertung`; übernommen oder unter Obhut ohne Anmeldung `offen`; Satz und Frage angepasst |
| 4 | behoben: `betriebZulaessig` liest Befristungsablauf und Sperre |
| 5 | behoben: `some 3` bis 31. August 2026, `some 9` danach, `none` vor dem Modellbeginn |
| 6 | als offene Frage in den Kopf von `Anstellung` aufgenommen; die Landesgesetzblätter sind nicht gelesen |
| 7 | behoben: `vorzulegen` als Eingabe von `persoenlich` |
| 8 | Docstring: `nein` heißt nur, dass Abs 2 die Untersagung nicht verlangt; Lesart zu §§ 14a, 14b genannt |
| 9 | Docstring abgeschwächt, Befristung und Sperre als weitere Eingaben |
| 10 | nicht geändert: eine Folge des versäumten Nachweises nennt der Text nicht (AGENTS 3.2, Schweigen ist nicht ‚nein‘); im Kopf vermerkt |
| 11 | Lesart im Kopf |
| 12 | behoben: `none` bei Untersagung vor der Information und vor dem Modellbeginn; Voraussetzung im Docstring |
| 13 | `entscheidungsfrist` entfernt; „Nicht modelliert“ ergänzt |
| 14 | Fragen umformuliert |
| 15 | Beispielpaare zum 31. August und 1. September 2026 ergänzt |
