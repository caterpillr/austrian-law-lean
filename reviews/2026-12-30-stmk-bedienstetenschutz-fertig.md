# Review Stmk BSG (20000224): StmkBSG und Fragen/StmkBedienstetenschutz
Die Ergebnisse passen zu meinen unabhängigen Antworten auf alle 11 Fragen; bei F7 fehlt dem „Ja“ eine Bedingung. Keine verdrehte Ungleichung gefunden.

## Funde
1. [K1] StmkBSG/Arbeitsplatz `bildschirmpause`, Fragen `frage_stmk_bildschirm`: liefert bei 50 min immer `zehnMinuten`. § 40 Abs 3 Z 1: „Sofern der Arbeitsablauf es erfordert, kann im ersten Zweistundenblock … die … Ruhepause in die anschließende zweite Stunde verlegt werden.“ Dann steht sie nicht „jetzt“ zu; widerspricht `verlegungZulaessig 1 .ja = ja`. Behebung: Verlegung als Eingabe (dann nicht „jetzt fällig“), oder in Frage und Docstring „erste Pause nicht zulässig verlegt“ als Bedingung nennen.
2. [K2] StmkBSG/Untersuchungen `dienstgeberTraegtKosten`: `@key 20000224/p46/abs2` ist falsch. Abs 2 („erforderliche Zeit gilt als Dienstzeit“) ist nirgends modelliert, steht aber in Titel, Fassung und Modultabelle. Behebung: Funktion `zeitIstDienstzeit` ergänzen oder `@nicht-modelliert` und Abs 2 aus Titel/Tabelle nehmen.
3. [K2] StmkBSG/Arbeitsplatz `bildschirmpause`/`verlegungZulaessig`: `@key …/p40/abs3` deckt den ganzen Abs 3, also auch Z 2–4 (Augenuntersuchung, Sehhilfen), die unter „Nicht modelliert“ stehen; ebenso Z 1 Satz 1 und 5. Behebung: Schlüssel auf z1/satz2–4 verengen, Rest `@nicht-modelliert`.
4. [K2] StmkBSG/Geltungsbereich `erfasst` (`inBetrieb`) und Befund: § 2 Abs 1 Z 11 lit b zählt „die Anstalten und Betriebe des Landes …“ (z. B. Straßenmeistereien, landwirtschaftliche Betriebe) zu den Dienststellen; § 1 Abs 2 Z 3 nimmt Bedienstete aus, „soweit sie in Betrieben tätig sind“. Wer in einer Straßenmeisterei „Betrieb“ ankreuzt, bekommt sicheres `nein`. Der Begriff ist ungeklärt und nirgends genannt. Behebung: Lesart/Wortlautfrage in den Kopf, `inBetrieb : Wertung` (offen → offen); „soweit“ (teilweise Tätigkeit) nennen.
5. [K2] StmkBSG/Kommission `innerhalbSechsMonaten`: verschiebt Sa/So/Feiertag fest und antwortet `ja` (18.3.2027 → 20.9.). Der Kopf nennt die Anwendung von § 33 AVG selbst „Lesart“ (§ 58 Abs 4 steht bei Zustellungen und Rechten der Kommission), der Docstring stellt sie als Gesetz dar („beide sinngemäß nach § 58 Abs 4“); kein Satz zeigt die Gegenlesart (AGENTS „offene Lesarten“, „Höchstfristen nicht still verschoben“). Behebung: zwischen rechnerischem und verschobenem Ende `offen`, sonst Gegenlesart mit Beispiel und Docstring anpassen.
6. [K2] StmkBSG/Abberufung `verweis_abberufung_nicht_erloeschen`: Docstring „lässt die Mitgliedschaft … nicht von selbst erlöschen“. Bewiesen ist nur `offen` für `false false 0`; „Verweis“ kommt nicht vor, und die zwei Konjunkte betreffen verschiedene Personen. Behebung: Docstring auf „die Funktion stellt kein Erlöschen fest (offen)“ kürzen, Namen ändern. Der Befund in site/beitraege/befunde/APneu.md folgt dem Text (§ 9 Abs 3 Z 4 / § 56 Abs 5 Z 1), ist aber durch diesen Satz nicht mehr als so belegt.
7. [K3] `Einwand.stmkbsg_ohne_zustimmung_nicht` („ab dem Inkrafttreten nie“), `Arbeitsplatz.spaetere_pausen_nicht_verlegbar`, `Baubestand.neubau_immer_voll`: nur für den Stichtag 1.2.2027 bewiesen. Behebung: über `t` mit `¬ t < 1.5.2000` quantifizieren oder Docstring „am 1.2.2027“.
8. [K3] `Arbeitsplatz.verlegungZulaessig`: sicheres `nein` ab Pause 2 ohne die Voraussetzungen aus Abs 3/4 (überwiegend, nicht nur gelegentlich); bei gelegentlicher Nutzung gibt es keine solche Schranke. Behebung: als Annahme in den Docstring.
9. [K3] Aufzeichnungen, Befund „drei Tage genügen nicht“: das Modell gibt `offen`. Besser „drei Tage genügen nach Z 2 nicht“.
10. [K3] Fragen `frage_stmk_altbau`: „wäre ein Umbau der Arbeitsräume … teuer“ klingt nach § 64 Abs 3 („gilt nicht für Umbauten und Neubauten“) und damit nach der Gegenantwort. Besser „eine bauliche Änderung“.
11. [K3] `Geltungsbereich.erfasst`: `nein` für Nicht-Bedienstete ohne Hinweis auf § 8 Abs 2 (Pflichten des Dienstgebers gegenüber externen Arbeitnehmern). In „Nicht modelliert“ nennen.
12. [K4] Wertungen als `Bool`: `begruendet` (§ 51), `gefaehrdung` („offenbar“, § 64), `pflichtverstoss` („gröblich“). Letzterer Name verschweigt „unvereinbares Verhalten“ (§ 9 Abs 3 Z 2; nur im Kopf erwähnt).
13. [K4] Modultabellen: `bestellungZulaessig` (und Abs 1 Satz 1, Abs 2) fehlt bei Einwand, `mitgliedschaftRuht` bei Kommission. Einwand-Befund „Kein Umkehrschluss: … auch wenn … nicht zwingend gewechselt werden muss“ ist unverständlich. § 43 Abs 2 (wiederkehrende Hörprüfung) hat in `Art` keinen Kostenfall; § 45 Abs 5 nennt sie nicht, das gehört in „Nicht modelliert“.

## Grenzfälle (eigene Antwort / Modell)
| Fall | eigene | Modell |
|---|---|---|
| Einwände 5/10, 4/10, 3/5, 2/5 | ja, nicht ja, ja, nicht ja | ja, offen, ja, offen (ok) |
| Ausfall 4 / 3 Tage | ja / keine Pflicht aus Z 2 | ja / offen (ok) |
| Toiletten 5+5 / 5+4 | ja / keine Pflicht aus Abs 3 | ja / offen (ok) |
| 49 / 50 min | keine / Pause, außer Verlegung | offen / zehnMinuten (Fund 1) |
| 2 bzw. 3 von 5 ständigen | nein / möglich | nein / offen (ok) |
| unentschuldigt 3 / 4 | nein / erlischt | offen / ja (ok) |
| 15.3.2027: 15.9. / 16.9. | drin / abgelaufen | ja / nein (ok) |
| Ende Sa 18.9.2027, Tag 20.9. | offen oder ja (Lesart) | ja (Fund 5) |
| 31.8.2026 → So 28.2.2027 | 1.3. bei § 33 AVG | ja bis 1.3. (Fund 5) |
| vor 1.5.2000 | keine Aussage | none (ok; `dienstgeberTraegtKosten` ohne Stichtag) |
| Abberufung wichtiger Grund 29./30.1.2010 | nein vorhanden / ja | none / ja (ok; alte Fassung LST40003593 geprüft) |
| § 56/§ 54 Novelle 13.6.2026 | Abs 5 unverändert | ok (LST40003643, LST40003640 geprüft) |

## Erledigung

Das Review lief in zwei Schritten (zuerst nur Gesetzestext, Fragen und Signaturen, dann das Modell).

| Fund | Erledigung |
|---|---|
| 1 | `bildschirmpause` hat die Eingabe `zulaessigVerlegt` und den Ausgang `verlegt`; die Frage nennt die Annahme. |
| 2 | `@key p46/abs2` entfernt, `@nicht-modelliert`; Abs 2 aus Titel, Zitaten und Modultabelle genommen. |
| 3 | Schlüssel auf `p40/abs3/z1` verengt, Z 2 bis 4 als nicht modelliert gekennzeichnet. |
| 4 | `inBetrieb` ist eine `Wertung`; die Wortlautfrage zu § 2 Abs 1 Z 11 lit b steht im Kopf. |
| 5 | `innerhalbSechsMonaten` gibt zwischen rechnerischem Ende und nächstem Werktag `offen`; Beispiele angepasst. |
| 6 | Satz umbenannt (`disziplinarstrafe_abberufung_und_mitgliedschaft`), Docstring sagt nur, was bewiesen ist. |
| 7 | Die drei Sätze gelten für jeden Stichtag ab dem Inkrafttreten. |
| 8 bis 11 | Annahme im Docstring, Wortlaut des Befunds und der Frage geändert, § 8 Abs 2 unter „Nicht modelliert“. |
| 12 | `begruendet`, `gefaehrdung`, `groeblichOderWiederholt`, `unvereinbaresVerhalten` sind `Wertung`. |
| 13 | Modultabellen und Befund ergänzt, Kosten der Hörprüfung unter „Nicht modelliert“. |
