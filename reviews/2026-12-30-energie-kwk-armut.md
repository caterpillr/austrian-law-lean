# Review: Energiearmuts-Definitions-Gesetz und KWK-Gesetz (fünf Dateien)

## Ergebnis
Klasse 1: 9 · Klasse 2: 5 · Klasse 3: 2 · Klasse 4: 1 (Sammelpunkt). Falsche Antworten gibt es (1 bis 5). Rechenformel und Zahlengrenzen (12 %, 7/70 %, 0,6, 50 %) stimmen. Lean wurde nicht gebaut.
Kürzel: F = AustrianLawLean/KWKG/Foerderung.lean, E = AustrianLawLean/KWKG/Effizienz.lean, S = AustrianLawLean/EnergiearmutsG/Schutz.lean, I = AustrianLawLean/EnergiearmutsG/Indikatoren.lean, Q = AustrianLawLean/Fragen/EnergiearmutKwk.lean.

## Funde
1. F:`verfallen`, Q:`frage_kwk_verfall` · Kl. 1. § 11 Abs 4 gilt nur für Anlagen, „die gemäß § 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2009 eine Zusicherung … erhalten haben“. Das Modell hat diese Voraussetzung nirgends (auch nicht im Kopf). Die Frage und alle Beispiele nehmen eine Zusicherung vom 1./2. 3. 2016; da galt § 7 idF BGBl. I Nr. 72/2014 (seit 1. 2. 2015), § 11 Abs 4 greift also nicht. Fix: Pflichteingabe „Zusicherung nach § 7 idF 13/2009“ (sonst eigener Ausgang „nicht erfasst“, nicht „verfällt“/„offen“); Zitat im Kopf ergänzen; Beispiele und Frage auf Zusicherung vor dem 1. 2. 2015.
2. F:`verfallen`, Kopf „Befunde“ · Kl. 1. Die Funktion liefert nie `ja`: auch `verl = .nein` und Inbetriebnahme Jahre später ergibt `offen`, obwohl der Antrag dann „als zurückgezogen und die Zusicherung … als verfallen“ gilt. § 903 ABGB kann das Ende nur um wenige Tage schieben. Fix: nach dem (ggf. verschobenen) Ende `ja` (bei `.nein` nach 4, bei `.ja` und `.offen` nach 6 Jahren); `offen` nur im Verschiebungsfenster (Wochenende/Feiertag, COVID-Zeitraum) und bei `verl = .offen` zwischen 4 und 6 Jahren. Außerdem falsch: „Eingabe mit dem Wert `offen` an, nie als `ja`“ (`verl` hat keine Voreinstellung, `.ja` wird ausgewertet).
3. Q:`frage_anteil_offen` · Kl. 1. Frage: Einkommen unter der Schwelle, 15 %, „energiearm?“; Antwort: „Über 15 % wäre es ja, bis 10 % nein“. Falsch: § 5 Abs 1 sind Indikatoren „für die Messung“ (§ 2 Abs 1 Z 1, 2: Statistik), energiearm ist nach § 4, wer die Mittel „nicht oder nur unzureichend selbst aufbringen“ kann. Und unter der Schwelle erfüllt man auch bei ≤ 10 % lit b (≤ 7 % oder ≤ 70 % des Medians), lit a oder Z 2; das Modell selbst gibt dort mit `objektiv` `ja`. Der Satz prüft nur `anteilC` mit Schwelle 0 und Median 0, also nicht den gefragten Haushalt. Fix: Frage nur nach lit c stellen („Erfüllt der Anteil den Indikator lit c?“), „energiearm“ streichen, Antwort „bis 10 % erfüllt lit c nicht“.
4. I:`Haushaltsdaten.energie`, `energieHoch`, `energieNiedrig` · Kl. 1. § 5 Abs 1 Z 1 lit a, b vergleichen mit den „medianen äquivalisierten Energiekosten“. Das Modell vergleicht die rohen Haushaltskosten mit diesem Median; bei Mehrpersonenhaushalten kann `ja`/`nein` falsch sein. Keine Annahme nennt das. Fix: eigene Eingabe `energieAequivalisiert` für die Median-Vergleiche, rohe Kosten nur für die Anteile.
5. F:`rahmen`, Befund „Ein Investitionszuschuss braucht …“ · Kl. 1. `rahmen .ja .ja .nein = .ja`, ohne Datum. § 13 Abs 4: §§ 7 und 10 sind mit 31. 12. 2020 außer Kraft, § 7 gilt nur für bis dahin gewährte Förderungen; heute gibt es keinen neuen Zuschuss. § 8 Abs 1 („nur zulässig, wenn“) ist zudem nur notwendig. Fix: Gewährungstag als Eingabe (nach dem 31. 12. 2020 `nein`) oder die Funktion ausdrücklich „notwendige Voraussetzungen, kein Anspruch“ nennen.
6. F:`verfallenAm` · Kl. 1. `s` ist laut Docstring der Tag der Zusicherung; vor dem 1. 2. 2015 kommt `none`. Gerade diese Zusicherungen (§ 7 idF 13/2009) erfasst § 11 Abs 4. Fix: Gate streichen oder auf den Beurteilungstag beziehen.
7. F:`erneuert50`, „Nicht modelliert“ · Kl. 1. § 5 Abs 1 Z 8 verlangt Baubeginn der Erneuerung nach der Novelle 2014 und 50 %. Der Docstring sagt „erneuerte Anlage, wenn die Kosten …“ (hinreichend); der Kopf sagt „Der Baubeginn ist deshalb Eingabe“, für Z 8 gibt es keine. Fix: Eingabe `baubeginnNachNovelle : Wertung` oder `erneuert50` als bloße Kostenschwelle bezeichnen.
8. S:42 (Befunde) · Kl. 1. Der genannte Satz `schutz_ist_befugnis` existiert nicht. Fix: Verweis streichen (oder Satz schreiben, der wirklich etwas zeigt).
9. E, Befund „Gesamtsumme gleichwertig für ‚ja‘“ · Kl. 1. `alle_monate_gesamt` zeigt nur eine Richtung (alle Monate ⇒ Summe), nicht Gleichwertigkeit. Fix: „Alle Monate erfüllt ⇒ Summe erfüllt (nicht umgekehrt)“; den Satz „gilt für beide Lesarten gleichermaßen“ streichen.
10. S:`schutzbeduerftig`, Q:`frage_schutz` · Kl. 2. § 8 Abs 1: Die Unterstützungswürdigkeit nach § 7 Abs 1 Z 1 wird gegenüber Förderstellen durch Leistungsbezug nachgewiesen (u. a. ORF-Befreiung, Schuldenregulierungsverfahren Z 4), Einkommensprüfung erst sonst (Abs 3) oder auf Verlangen (Abs 4). „Ein Cent mehr wäre nicht mehr schutzbedürftig“ verschweigt das. Fix: in Antwort und „Nicht modelliert“ sagen, dass nur die Einkommensdefinition gerechnet wird und § 8 Abs 1 den Nachweis anders führen kann.
11. S, „Nicht modelliert“ · Kl. 2. Er führt die Berechnung nach § 7 Abs 1a als Teil der modellierten Fassung; § 14 Abs 4: Abs 1a ist mit Ablauf des 31. 12. 2025 außer Kraft. Fix: nur Abs 2 (Transparenzdatenbank) nennen.
12. F:`rahmen` · Kl. 2. § 2 nennt nur „neuer“ Anlagen; dass erneuerte zählen (§ 4, § 8 Abs 1) und bestehende nicht, ist eine stille Lesart. Fix: als Lesart ausweisen oder für erneuert/bestehend `offen`.
13. F:`erneuert50` · Kl. 2. Z 8 Halbsatz 2 („dies gilt auch für thermische Kraftwerksanlagen, denen Anlagenteile zur Auskopplung von Wärme neu hinzugefügt werden“) fehlt, auch unter „Nicht modelliert“; `erneuert50 0 0 = true` (unmögliche Eingabe gibt ja). Fix: erwähnen; Neuinvestition 0 ausschließen.
14. E:`kriterium` · Kl. 2. Verfehlt ein Monat und die Summe, hat aber ein anderer Monat B = 0, kommt `offen`, obwohl beide Lesarten `nein` sagen. Fix: im `nein`-Zweig die Bedingung „alle Monate mit Brennstoff“ streichen (oder begründen).
15. E, `Monat.waerme` (Docstring) · Kl. 3. § 8 Abs 2: „als Prozesswärme wirtschaftlich genutzt“; „wirtschaftlich“ fehlt. Fix: ergänzen.
16. site/beitraege/befunde/APneu.md (neue Zeile) · Kl. 3. „Die Begriffe des … Gesetzes sind Befugnisse“: nur § 7 Abs 1 („können“); § 5 Abs 1 („sind … heranzuziehen“) ist eine Pflicht. Fix: „Die Zielgruppen-Begriffe des § 7 Abs 1“.
17. Prosa · Kl. 4. F: „bleibt nichts (`nicht`)“ → `nein`; „verfällt nur sicher nicht vor dem Ablauf“ ist unverständlich. I: „§ 5 ist seit dieser Fassung unverändert im Text des Abrufs“ und „Lit b, c: keine Eingaben-Ableitung“ sind unklar. Q:`frage_effizienz`: „Ja“ gilt für diesen Monat (Zeitraum-Lesart laut E offen), so sagen. S: `foerderungswuerdig` hat keine datierte Fassung wie `schutzbeduerftigAm`.

## Geprüft ohne Befund
- § 7 Abs 1 Z 1, 2: 1,12 · R und 1,12 · 2R, Grenze eingeschlossen; `schutz_impl_foerderung` richtig.
- § 14 Abs 2: 1. 4. 2026, der Tag davor `none`.
- § 5 lit b „höchstens“ 7 % / 70 % eingeschlossen, mit „oder“ verbunden.
- lit a genau 140 % und lit c 10 % bis 15 % als `offen`; Verbindung lit a bis c mit Kleene-oder.
- § 8 Abs 2: 10·W + 15·E ≥ 9·B, Grenze eingeschlossen; Zahlenbeispiele nachgerechnet.
- § 11 Abs 4: Jahrestag nach 4 bzw. 6 Jahren noch rechtzeitig; 1. 3. 2020 war ein Sonntag.
- § 13 Abs 4: 31. 12. 2020 `ja`, 1. 1. 2021 `nein`.
- § 5 Abs 1 Z 8: genau 50 % genügt.
- Wörtliche Zitate in den Köpfen stimmen mit dem Gesetzestext überein.
- Alle Antworten beginnen mit „Ja“ oder „Das ist offen“.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 `verfallen` nur für Zusicherungen nach § 7 Fassung 2009 | Eingabe `unter2009`; sonst `none` (nicht geregelt). Frage und Beispiele auf eine Zusicherung 2010 umgestellt. |
| 2 `verfallen` nie `ja` | Eingabe `verschiebung` (Tage, spätestes Ende); danach `ja`, innerhalb `offen`. |
| 3 `frage_anteil_offen` | Antwort neu: Anteil ist nur ein Indikator, lit a und lit b bleiben möglich. |
| 4 Median mit rohen Kosten | Feld `energieAequiv` für den Median-Vergleich (lit a, lit b zweiter Teil); roh bleibt für Anteil (lit b erster Teil, lit c). Annahme (2) genannt. |
| 5 `rahmen` ohne Datum | `rahmenFuerGewaehrung`: nach dem 31. 12. 2020 `nein` (§ 13 Abs 4); Beispiel `kwk_beispiel_nach_2020`. |
| 6 `verfallenAm` und Zusicherungsdatum | Stichtag ist der Beurteilungstag, Fassung ab 1. 2. 2015; Zusicherung vor 2015 nicht ausgeschlossen. |
| 7 Baubeginn für Z 8 | Nicht modelliert klargestellt; Eingabe `neu` trägt Z 6 und Z 8; `erneuert50` prüft nur die Kosten. |
| 8 `schutz_ist_befugnis` | Verweis entfernt. |
| 9 „gleichwertig“ | Befund neu gefasst: alle Monate erfüllt ⇒ Summe erfüllt, nicht umgekehrt. |
| 10 § 8 Nachweis | Antwort nennt § 8; Nachweis nicht modelliert. |
| 11 § 7 Abs 1a | aus den modellierten Teilen genommen; Widerspruch zu § 14 Abs 4 als offen notiert. |
| 12 Lesart „neu“ in § 2 | Annahme (5) mit Begründung als Lesart ausgewiesen. |
| 13 Halbsatz 2 Z 8; Neuinvestition 0 | Halbsatz nicht modelliert genannt; Neuinvestition größer als null als Eingabe dokumentiert (nicht im Typ erzwungen). |
| 14 `kriterium` offen bei B = 0 | `nein` ohne die Bedingung „alle Monate mit Brennstoff“; begründet (ein Monat ohne Brennstoff kann die Summe nicht retten). |
| 15 „wirtschaftlich“ fehlte | ergänzt. |
| 16 Befund „Befugnisse“ | nur § 7 Abs 1; Text in Befundseite und Übergabe korrigiert. |
| 17 Prosa | überarbeitet; nicht jeder Satz neu gefasst. |

Offen aus der Erledigung: Die zweite Prüfrunde nach den Änderungen ist nicht gelaufen (kein zweiter Reviewer).
