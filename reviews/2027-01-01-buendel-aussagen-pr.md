# Review der Aussagen: Bündel Notfallpläne, Personalvertretung Steiermark, Kärntner Dienstrecht, NÖ Gemeindebezüge, Pflichtschulen OÖ und Steiermark

1. Jänner 2027. Geprüft wurden nur die Lean-Aussagen und ihre Beschreibungen in den neuen Dateien, nicht das Recht selbst.

Klassen: 1 falsches Ergebnis, 2 Beschreibung sagt Falsches oder mehr als bewiesen ist, 3 schwache oder unmarkierte Aussage, 4 Kleinigkeit.

Kein `sorry`, `axiom` oder `native_decide`, keine Bool-Voreinstellungen in Strukturen, keine unerfüllbaren Hypothesen, keine
`…_gdw`, die nur eine Implikation ist. Klasse 1: kein Fund.

## Klasse 2

1. `Grundlagen/LandesNotfallplan.lean`, `planRechtzeitig_grenze_beispiel` (steht in der Modultabelle). Der Docstring sagt
   „Freitag als letzter Tag, am Samstag und am Montag `offen`“. Die `offen`-Fälle rechnen aber mit Informationen am
   2. März 2028, der letzte Tag ist dort Samstag, der 2. März 2030: Am Samstag ist das Ergebnis `ja`. Mit Ende am Freitag
   (Informationen am 1. März 2028) ist es am Samstag und Montag `nein` (nachgerechnet). Docstring richtigstellen.
2. `Grundlagen/LandesNotfallplan.lean`, `vorFassung_offen` und Dateikopf („antworten davor `offen`“). `ueberpruefungFaellig`
   liefert mit `wesentlicheAenderung = .ja` auch vor dem Geltungsbeginn `ja` (nachgerechnet). Der Satz besteht aus vier
   Einzelfällen und prüft diese Funktion nicht, sondern nur `ueberpruefungInFrist`. Funktion sperren oder Text und Satz
   einschränken.
3. `StmkLPVG/Freistellung.lean`, Docstring von `freistellungen` („`none` ohne Antrag“) und des Beispiels mit 3 000
   Bediensteten. Bei `antrag = .nein` kommt `some` mit lauter Nullen, `none` nur bei `.offen`.
4. `StmkLPVG/Freistellung.lean`, Lesart „Verteilung“: „Ein Gleichstand an der Spitze führt zum Los … `none`“. Befunde, der
   Docstring von `dHondt` und das Beispiel `[12, 12]` bei 5 001 Bediensteten (`some [2, 2]`) zeigen: nur wenn mehr Gleichstehende
   als offene Sitze da sind.
5. `KtnDRG/Freistellungen.lean`, `sabbatical_fruehestens` (Modultabelle). Der Docstring sagt „Die Freistellung beginnt frühestens
   ein Jahr nach Beginn der Rahmenzeit“. Bewiesen ist nur `1 ≤ wartejahre ≤ 2`, ein Entfalten der Definition ohne Datum und ohne
   `freistellungAb`.
6. `KtnDRG/Erholungsurlaub.lean`, `krank_ab_viertem_tag` (Modultabelle). „Ab vier Tagen alle Dienstplanstunden“: bewiesen sind nur
   zwei Punkte (3 und 4 Tage), kein Allsatz über `kalendertage`, und nur für eine Belegung der drei Wertungen.
7. `Fragen/KtnDienstrechtUrlaub.lean`, `frage_ktn_fruehkarenz_partnerin`. Antwort „Ja, Anspruch …, wenn Ehe/Partnerschaft und
   gemeinsamer Haushalt, bis Ende des dritten Lebensmonats“. Der Satz zeigt nur `fruehHoechstTage`; die Anspruchsvoraussetzungen
   sind nicht modelliert, `imDrittenMonat` wird nicht benutzt.

## Klasse 3

8. `Fragen/NOeGBezG.lean`, `frage_noe_gbezg_abfindung`: „Wie hoch ist die Abfindung?“ wird mit „Ja“ beantwortet.
   `frage_noe_gbezg_sonderzahlung` (eine Wie-Frage) und `Fragen/KtnDienstrechtUrlaub.lean`, `frage_ktn_urlaub_frist` („Bis
   wann …“) beginnen nicht mit Ja, Nein oder „Das ist offen“. Als Ja/Nein-Fragen umformulieren.
9. `OOePflichtschulorgG/Erhaltungsbeitraege.lean`, `verspaetet_nie_hoeher` (Befunde und Modultabelle): entfaltet nur
   `min neu voraus ≤ voraus`, nicht als solches gekennzeichnet.
10. `NOeGBezG/Amtsbezug.lean`, Befund „Festsetzung … innerhalb der Stufe … bleibt im Rahmen (`festsetzbar`)“: Tautologie der
    Definition.
11. `KtnDRG/Erholungsurlaub.lean`, `verfall_frueheste`: Docstring „Der Urlaub eines Jahres verfällt frühestens …“, bewiesen nur
    für `verbrauchNichtMoeglich = false` und `karenzTage = 0`.
12. `KtnDRG/Freistellungen.lean`, Befund zu den Schwiegereltern: „Familienhospizfreistellung gibt es für sie ausdrücklich ohne
    Haushalt“ hat kein Gegenstück im Code (`hospizErst` und `Anlass` kennen keine Person).
13. `NOeKHG/`, `StmkKSG/` und `WrKHG/Notfallplaene.lean`, „Geltungsbeginn“ („davor `offen`“): `planNoetig` (und
    `StmkKSG` `nachbarInformieren`) haben keinen Stichtag.
14. `WrKHG/Notfallplaene.lean`, `planNoetig_obereKlasse`: „braucht den Plan, außer …“ ist allgemein formuliert, der Satz sind vier
    Einzelfälle.

## Klasse 4

15. Allgemeine Sätze ohne `example`, das sie anwendet: `planNoetig_nein_gdw`; `stmklpvg_freistellung_monoton`;
    `festsetzbar_ueber_125`, `sonderzahlung_gerade`, `sonderzahlung_ungerade` (`Amtsbezug`); `amtsjahre_zehn_genau_ab_114`,
    `pension_hoechstens_80`, `abfindung_nur_5_bis_9` (`Pension`); `jahresausmass_grenzen`, `dienstklasse_immer_hoch`,
    `verfall_frueheste`, `behinderung_monoton` (`Erholungsurlaub`); `hospiz_gesamt`, `fruehkarenz_seit_2025`,
    `sabbatical_fruehestens` (`Freistellungen`).
16. Entfaltungen als Befund ohne Kennzeichnung: `planNoetig_abfall`, `neun_schulen_nie`, `ab_acht_eingerichtet`,
    `abs4_geht_vor`. Der Befund „Unter 200 … nur, wenn“ (`Pflichtschulcluster`) stützt sich nur auf Einzelfälle.
17. `Fragen/KtnDienstrechtUrlaub.lean`: `frage_ktn_urlaub_ohne_hinweis` zeigt nur `≠ .ja` (Antwort „Nein“, `= .nein` wäre
    beweisbar); `frage_ktn_sabbatical_beginn` zeigt nur `wartejahre`, nicht `freistellungAb`; der Satz der Antwort zur
    Familienhospiz in `frage_ktn_schwiegermutter` ist nicht belegt. `Fragen/PflichtschulenOoeStmk.lean`,
    `frage_stmk_zuschuss` zeigt nur die Obergenze.
18. `KtnDRG/Freistellungen.lean`, „Jede Funktion mit Datum gibt für frühere Tage `none` oder `offen`“: nicht bei
    `kindUnterZwei`, `imDrittenMonat`, `begleitungAlter`, `alterZweiteWoche`.
19. Ohne Beispiel oder Verwendung: `festsetzbarStichtag` (`Amtsbezug`), `beginnStichtag`, `altfallZehnJahre` (`Pension`).

## Erledigung: Pflichtschulen

| Fund | Was geschah |
|---|---|
| 9 | `verspaetet_nie_hoeher` als Entfaltung gekennzeichnet, aus der Modultabelle genommen. |
| 16 | `neun_schulen_nie`, `ab_acht_eingerichtet`, `abs4_geht_vor` als unmittelbar aus der Definition folgend gekennzeichnet; für „unter 200 nur, wenn“ neuer Satz `pflichtschulcluster_unter200`. |
| 17 | `frage_stmk_zuschuss` zeigt Unter- und Obergrenze. |

## Erledigung: Kärnten

| Fund | Erledigung |
|---|---|
| 5 | `sabbatical_fruehestens` neu über `freistellungAb`, mit Beispiel. |
| 6 | `krank_ab_viertem_tag` ist ein Allsatz über Dauer und Stunden (bei feststehenden Wertungen). |
| 7 | Satz zeigt zusätzlich `imDrittenMonat`. Partnerschaft und Haushalt stehen nur in der Antwort als Voraussetzung. |
| 8 | `frage_ktn_urlaub_frist` als Ja/Nein-Frage. |
| 11 | Docstring von `verfall_frueheste` nennt die Voraussetzungen. |
| 12 | Befund sagt, dass der Personenkreis der Hospizfreistellung keine Eingabe ist. |
| 15 | Beispiele zu den allgemeinen Sätzen der K-DRG-Module ergänzt. |
| 17 | `frage_ktn_urlaub_ohne_hinweis` zeigt `= .nein`, `frage_ktn_sabbatical_beginn` zeigt `freistellungAb`. Der Hinweis auf die Hospizfreistellung bleibt als Wortlaut des § 79b. |
| 18 | Der Satz im Kopf nennt die vier reinen Altersrechnungen jetzt als Ausnahme. |

## Erledigung: Notfallpläne und Personalvertretung

| Punkt | erledigt |
| --- | --- |
| 1, 2 | Docstring berichtigt; `ueberpruefungFaellig` vor dem Geltungsbeginn `offen`. |
| 3, 4 | Docstrings zu `.nein` und zum Gleichstand berichtigt. |
| 13, 14 | „davor `offen`“ eingeschränkt; Docstring nennt vier Fälle. |
| 15 | `example` für `planNoetig_nein_gdw` und `stmklpvg_freistellung_monoton`. |
| 16 | `planNoetig_abfall` als Entfaltung ausgewiesen. |

## Hinweis

Das geprüfte Paket zum NÖ Gemeinde-Bezügegesetz ist nicht Teil dieses Beitrags; die Punkte zu `NOeGBezG` betreffen keine Datei hier.
