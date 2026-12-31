# Lean-Aussagen: Bündel Katastrophenhilfe, Antidiskriminierung, Wasser, Sanitätsberufe, Berufsprüfungen (29. 12. 2026)

Geprüft: nur Aussagen (Sätze, Fragen, Docstrings, „Befunde“, neue Zeilen in `site/befunde.md`) gegen die Lean-Definitionen, nicht das Recht. Ohne Build.
Klassen: 1 falsch, 2 irreführend, 3 klein, 4 Wortlaut.

## Klasse 1
1. `Fragen/AntidiskriminierungLaender.frage_vbg_bewerbung`: Die Frage setzt „hätte die Stelle erhalten“ voraus, die Antwort sagt, mit Nachweis nach lit b höchstens 500 Euro. `VbgADG.bewerbungsersatz .ja .ja` ist `.offen`.
2. `BgldGlBG`, `KtnLGlBG`, `TirGlBG` `Entschaedigung`, Zeile `Modultabelle` (auch `site/module.md`): sechs genannte Sätze gibt es nicht: `fristFuer_bewerbung`, `mindestEntschaedigung_belaestigung_ohne_vermoegensschaden`, `ersatzBewerbung_zweite_ziffer_hoechstens`, `mindestSchadenersatz_nicht_faellig`, `mindestEntschaedigung_belaestigung`, `ersatzBewerbung_beide_gehaltsstufe2`.
3. `site/befunde.md`, „Grenze 50 m“: „Ungeklärte Ausnahmen ergeben ‚offen‘, nie ‚kein Zwang‘“. Falsch: `NOeWLAG…feststehend_schlaegt_offen` und `ausnahme_wirkt_ohne_wertung` geben trotz ungeklärter Ausnahmen „kein Zwang“.
4. `OoeWVG/Anschluss`, Befund `feststehend_schlaegt_offen`: „über 50 m ist das Ergebnis keine Pflicht“. Falsch mit `altAnschluss` (`alter_anschluss_bleibt`: 60 m, `.besteht`). Satz ist nur ein Beispiel; Docstring `Pflicht.keine` ebenso.
5. `NOeWLAG/Anschlusszwang`, Befund/Docstring `ausnahme_wirkt_ohne_wertung`: „Eine feststehende Ausnahme (`some true`) befreit“. Gilt nicht für `z5` (`nurSoweit`), `z2` ohne geklärte Bedrohung, `z6` beim Haushalt; bewiesen nur für `z4`.
6. `VbgKHG/Strafen`, Befund „Die Obergrenze verdoppelt sich“: 2 000 auf 14 000 Euro ist das Siebenfache.
7. `BgldKHG/Entschaedigung.anmeldung_vor_2014_offen`: Docstring (und „Nicht modelliert“) „Kenntnis bis 31. 12. 2013“; der Satz gilt nur für Kenntnis genau am 31. 12. 2013. `∀ kenntnis, Datum.le kenntnis stichtag → …` beweisen.

## Klasse 2
8. `VbgKHG/Strafen.Tat`: kein Feld, ob das Verhalten vorliegt. `uebertretung` ist bei `.andere` konstant `ja` (auch `uebertretungAm`); Tirol hat `verhaltenLiegtVor`.
9. `TirKKMG/Strafen.kostenersatz` und `VbgKHG.kostenhaftung`: Identitäten auf `Bool`, als Befunde verkauft („auch mittelbar“, „dieselbe Schwelle wie § 36“ steht in keinem Satz). Ebenso `ABAG…schriftlicherTeil`.
10. `TirKKMG/Verguetung`, Befundtitel „Feuerwehrschäden nur bei örtlichen Katastrophen“: das Modell sagt bei überschreitenden `offen`, nicht `nein`.
11. `hoechstbetrag_cent` (Bgld, Tir, Vbg KHG): nur Konstanten; Befund „Obergrenze, nie darüber“, „kein Mindestbetrag“ ist nicht bewiesen.
12. `site/befunde.md`, Katastrophenhilfe: „Vorarlberg und Tirol bis 2.000 bzw. 720 Euro“ verschweigt 14 000 und 3 700 Euro; „entgangener Gewinn nie“ gilt nur für Leistungsverpflichtete (Kopf des Moduls sagt das selbst). „Grenze 50 m“: in NÖ zählt die Grundstücksgrenze, nicht „ein Haus“.
13. `frage_bgld_mutwillig_strafe`: „Ein gutgläubiger Fehlalarm genügt nicht“ folgt aus keinem Satz; Z 8 hat im Zitat eine zweite Variante (Umstand herbeiführen), 7 300 Euro fehlen im Satz.
14. `Fragen/Rechtsanwaltspruefung.frage_sieben_monate`: „Kann ich 2027 ablegen? Nein“; bewiesen nur für den 15. 1. 2027 mit den heutigen Monaten (ein Monat mehr bei Gericht genügt später).
15. `BgldGlBG`, Beispiel „Anfechtungsfrist und Verjährung sind verschieden“: die Aussage beweist nur `∃ a` mit drei Jahren. Die Beispiele „Ausgewiesen … 14 Tage“ (Bgld, Tir) prüfen nur die Bewerbung.
16. `NOeWLAG…feststehend_schlaegt_offen`, `OoeWVG`-`genossenschaft_befreit`, `befristung_zehn_jahre`, `VbgWVG.recht_ohne_zwang`, `RAPG.sieben_monate_fuer_alte_praxis`: Befunde als Allsatz, bewiesen an Einzelwerten (bei RAPG fehlt auch „mit allen Voraussetzungen“).
17. MABG `verurteilung_mit_gefahr_schliesst_aus` („immer“): gilt für `vertrauenswuerdigW`; `berechtigtW … (.fachdienstNach37 true)` gibt trotzdem `ja`.

## Klasse 3
18. Entfaltungssätze ohne „Ausgewiesen“, teils in `Modultabelle`: `anspruch_entgangener_gewinn_nie`, `vu_*`, `gegenbeweis_nur_bei_glaubhaft` (4×), `bewerbung_nachweis_nein_mindestens`, `kein_recht_neben_zwang`, `umfang_drei_bedingungen`, `ausgeschoepft_unzulaessig`, `hoehere_bewertung_setzt_bestehen`, `hoechststrafe_gruppen`.
19. Satznamen mehrfach (AGENTS: eindeutig): `gegenbeweis_nur_bei_glaubhaft`, `hoechstbetrag_cent`, `hoechstbetrag_grenze`, `verurteilung_allein_genuegt_nicht`, `fehlend_schlaegt_offen`, `vor_fassung_offen`.
20. Wertungen als `Bool` ohne `offen`: „ohne hinreichenden Grund“, „grob fahrlässig“, „überwiegend“, „besonders erschwerend“, gesundheitliche Eignung, Sprachkenntnisse.
21. Fragen weiter als der Satz: `frage_bgld_fahrzeug_entschaedigung` (Subsidiarität ungenannt), `frage_vbg_mutwillig_strafe` (Kostenersatz), `frage_noe_anschluss_60m` (nur z1, z2), `frage_vbg_strafe` (Konstante, Behörde nicht im Modell), `frage_noe_strafe_anzeige` („§ 4-Anzeige ist Z 3“ ist Annahme).
22. `Faelle/Berufspruefung.weg_ohne_anrechnung`: „dann sieben Monate“ legt nahe, mit Anrechnung entfiele die Gerichtszeit; dazu steht kein Satz.
23. `antragFruehGenug`-Beispiel (RAPG): „ist nie zu früh“ an einem Wert. `ordinationInAusbildungW`: „ohne Abschluss“ ist keine Eingabe.

## Klasse 4
24. `frage_vbg_zwoelf_stunden`: „Wie hoch?“ mit „Ja“ beantwortet. `frage_vbg_eigene_quelle`: „ich habe aber“ in der Antwort.
25. `ruhen_schliesst_aus` und `nach_wartefrist_ja`: Docstring ohne die Datumsvoraussetzung (ab 2025 bzw. nach 31. 3. 2020). `ohne_praxisantrag`: Satz schwer lesbar. `fehlend_schlaegt_offen_mt`: Name sagt mehr als „ohne Eintragung“.

Sonst keine Befunde; die Beispiele machen die Annahmen der Sätze erfüllbar, die Fragen beginnen mit Ja, Nein oder Offen.

## Erledigung (Wasseranschluss)

| Fund | Was getan wurde |
| --- | --- |
| 3, 12 (50 m) | Befundzeile neu gefasst, „nie kein Zwang“ gestrichen. |
| 4 | OÖ: Befund und Docstring als Beispiel mit dem Vorbehalt des alten Anschlusses. |
| 5 | NÖ: Befund und Docstring auf das Beispiel Z 4 beschränkt. |
| 16 (Wasser) | `genossenschaft_befreit` und `befristung_zehn_jahre` allgemein bewiesen; die übrigen als Beispiel formuliert. |
| 18 (Wasser) | Als „Ausgewiesen“ gekennzeichnet. |
| 19 | `feststehend_schlaegt_offen` steht in zwei Namensräumen; nicht umbenannt. |
| 21, 24 (Wasser) | Fragen auf den Satz beschränkt, Wortlaut berichtigt. Die Anzeige nach § 4 Abs 1 fällt nach dem Wortlaut unter § 12 Abs 1 Z 3. |

| Fund (Katastrophenhilfe) | Erledigung |
|---|---|
| 6, 13 | Siebenfache; Frage zum Fehlalarm berichtigt. |
| 7 | `anmeldung_vor_2014_offen` gilt jetzt für jede Kenntnis bis zum Stichtag. |
| 8, 9 | `verhaltenLiegtVor` ergänzt; `kostenersatz` und `kostenhaftung` entfernt. |
| 10, 11 | Befundtitel berichtigt; Sätze über Konstanten als „Ausgewiesen“ gekennzeichnet. |
| 12 | Zeile in `site/befunde.md`: Leistungsverpflichtete, erhöhte Strafrahmen. |
| 18, 19 | Entfaltungssätze gekennzeichnet; Satznamen mit Landeskürzel. |
| 20 | Verschulden, „ohne hinreichenden Grund“ und Eigenschutz sind `Wertung`. „Besonders erschwerend“ bleibt Eingabe (Feststellung der Behörde). |
| 21, 24 | Fragen ergänzt und berichtigt. |

## Erledigung (Antidiskriminierung)

| Fund | Was getan wurde |
| --- | --- |
| 1 | Behoben: Antwort nennt den Fall `ja`/`ja` als offen, der Satz enthält ihn. |
| 2 | Behoben: Modultabellen nennen nur vorhandene Deklarationen. |
| 15 | Behoben: beide Beispiele prüfen, was ihr Docstring sagt. |
| 18, 19 | Die vier Sätze zur Beweislast sind als ausgewiesen gekennzeichnet, tragen je Land einen eigenen Namen und stehen nicht mehr in den Modultabellen. |

## Erledigung (Sanitätsberufe)

| Fund | Was getan |
| --- | --- |
| 17 | Befund auf den Weg des § 14 eingeschränkt, im Docstring ebenso. |
| 18, 25 (MABG, MusThG) | Sätze als ausgewiesen gekennzeichnet; Datum im Docstring von `ruhen_schliesst_aus`; `fehlend_schlaegt_offen_mt` heißt `ohne_eintragung_nein_mt`. |
| 19 (`verurteilung_allein_genuegt_nicht`, `fehlend_schlaegt_offen`, `vor_fassung_offen`) | Die MABG-Sätze enden auf `_mab`. |
| 20 (Eignung, Sprache) | Unverändert: festgestellte Tatsachen, im Kopf als Eingaben genannt. |
| 23 (`ordinationInAusbildungW`) | Abschluss ist jetzt Eingabe. |

### Berufsprüfungen (RAPG, NPG, ABAG)

| Fund | Was geschah |
| --- | --- |
| 9 (`schriftlicherTeil`) | Definition entfernt, § 7 Abs 1 Satz 2 unter „Nicht modelliert“. |
| 14 | Frage nennt den 15. Jänner 2027 und sechs Monate bei Gericht. |
| 16 (RAPG) | Allsatz `sieben_monate_bei_antrag_2017_bis_2025` mit „allen Voraussetzungen“ bewiesen; Kopf und Befundliste angepasst. |
| 18 | `ausgeschoepft_unzulaessig`, `hoehere_bewertung_setzt_bestehen` als „Ausgewiesen“ gekennzeichnet; erster aus der Modultabelle genommen. |
| 22 | Siehe Fall-Docstring (§ 11 Abs 1 ABAG, nicht modelliert). |
| 23, 25 | Docstrings von `antragFruehGenug`-Beispielen, `nach_wartefrist_ja` und `ohne_praxisantrag` berichtigt. |
