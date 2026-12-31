# Gegenprüfung: Akkreditierungsgesetz 2012, Normengesetz 2016, Beschußgesetz (30. 12. 2026)

## Ergebnis
17 Befunde: 1 der Klasse 1, 9 der Klasse 2, 5 der Klasse 3, 2 der Klasse 4. Gelesen wurden die ganzen Gesetzestexte; gebaut wurde nichts.

## Befunde
1. **Klasse 1** `Beschussgesetz.erprobungspflicht` (§ 1 Abs 1: „bevor sie in den Verkehr gebracht werden … zu erproben“): Der Zweig (a) liest `gueltigesZeichen` nicht, Zweig (c) auch nicht. `erprobungspflicht ja ja nein ja nein nein = ja`: Eine schon erprobte, noch nicht verkaufte Waffe mit gültigem Zeichen wäre noch zu erproben.
2. **Klasse 2** `Akkreditierungsgesetz2012.verwaltungsuebertretung`, `akkg_strafe_gerichtlich_ausgeschlossen`, `frage_akkg_strafe`: § 18 AkkG hat keine Subsidiaritätsklausel (Schlussteil: „begeht eine Verwaltungsübertretung und ist … zu bestrafen“). Docstring („‚sofern‘-Teil des Schlussteils“) und Frage („Ja, nach § 18 … nur, wenn“) schreiben ihm die Klausel des § 18 BeschußG zu. Heute trägt § 22 Abs 1 VStG das Ergebnis; er ist nicht genannt, und für Taten ab 21. 4. 2012 vor dessen Subsidiaritätsfassung (2013) ist das „nein“ ungeprüft.
3. **Klasse 2** `erprobungspflicht`, Zweig (b) (§ 1 Abs 2 Satz 2, gleichgeachtetes ausländisches Zeichen): `gleichwertig` wirkt nur in (c), und es ist nicht gesagt, ob `gueltigesZeichen` das gleichgeachtete Zeichen umfasst. `ja nein ja nein ja ja = ja`: eingeführte Waffe mit gleichgeachtetem Zeichen, schon im Verkehr.
4. **Klasse 2** `erprobungspflicht` (§ 8 „müssen erneut … vorgelegt werden“, § 9 wiederkehrende Erprobung): Das Ergebnis ist `nein` für eine Waffe mit Zeichen, auch wenn sie verändert wurde oder die Frist des § 9 um ist. Name und Docstring beschränken das „nein“ nicht auf § 1.
5. **Klasse 2** `beschussZeichenMoeglich`, `beschg_zeichen_mangel` (§ 5 Abs 2 und 3): Mängelfreiheit ist nur notwendig (so der Docstring), trotzdem kommt `ja`; bei einer Flinte ohne Vorbeschuß ist das falsch. Ohne Mangel wäre `offen` richtig, oder der Vorbeschuß ist Eingabe.
6. **Klasse 2** `erneuterEndbeschuss` (§ 8 „Erprobte Waffen, die …“): „erprobt“ ist weder Eingabe noch Annahme; eine nie erprobte, veränderte Waffe ergibt „erneut vorzulegen“.
7. **Klasse 2** `Normengesetz2016.laenderUeberweisungEnde` (§ 15 Abs 4 „erstmalig …, in der Folge jährlich“): `laenderUeberweisungEnde 2016` gibt den 31. 3. 2016 als Jahrestermin, vor dem Ende der Erstfrist (1. 4. oder 1. 7. 2016); auch 2010 liefert einen Termin.
8. **Klasse 2** `korrekturfristEnde` („Stichtag: 21. April 2012“) prüft keinen Stichtag; `korrekturfristRechtzeitig` sperrt erst vor dem 1. 1. 2000. Für 2005 kommt `ja`/`nein` aus einem Gesetz, das es noch nicht gab.
9. **Klasse 2** `laenderAnteilCent`: `landVz > gesamtVz` wird nicht abgefangen; `laenderAnteilCent 2 1 = some 128000000`, mehr als der ganze Länderbeitrag.
10. **Klasse 2** `anteiligCent` (§ 15 Abs 8, „Mittel gemäß § 15 Abs. 3 bis 5“): gerechnet ist nur der Bundesbetrag, nicht anteilig der Länderersatz; ob der angebrochene Monat des Erlöschens zählt, ist nicht als offen ausgewiesen.
11. **Klasse 3** `@key`-Tags: `p15` und `p13/abs2` (AkkG) stehen nur an der Sechsmonatsrechnung, ohne Antrag, Gründe und Verhinderung des § 15 und ohne die Voraussetzungen des § 13 Abs 2; `p15/abs4` (NormG) deckt auch Satz 2 und 3 (Volkszahl der letzten Registerzählung, Wirkung ab dem Folgejahr), die weder modelliert noch als nicht modelliert genannt sind.
12. **Klasse 3** AkkG-Befund 2: „die Akkreditierung ist dann auszusetzen“. § 16 Abs 1 und 2 sagen „kann“; bewiesen ist nur, dass § 14 nicht zum Entzug zwingt.
13. **Klasse 3** AkkG: Befundtitel 1 („verschiebt sich nur, wenn die Lesart es sagt“) folgt nicht aus `akkg_korrekturfrist_wochenende` (ein Datum). `akkg_entzug_nicht_nur_mit_grund` und `akkg_entzug_nur_ohne_aussetzung` sind Einzelbeispiele mit Allsatz-Namen; der erste Name sagt nicht, was bewiesen ist.
14. **Klasse 3** `frage_beschg_strafe`: Die Antwort nennt Strafe bei verletzter Vorlagepflicht und vier Wochen Arrest; der Satz beweist weder `verwaltungsuebertretung ja nein nein = ja` noch `arrestMaxWochen = 4`.
15. **Klasse 3** BeschG-Befund 1 („zeigen die Grenzen“): Alle fünf Beispiele haben `eingefuehrt = nein`, Zweig (c) ist nie geprüft. Ohne jeden Satz sind auch `nachfristEnde`, `ersteUeberweisungEnde`, `unbrauchbarMachen`, `erneuterEndbeschuss`, `beideStrafartenMoeglich`, `senatGroesse`.
16. **Klasse 4** AkkG-Kopf zitiert § 16 Abs 1 mit „von Amts wegen“, der Text hat „von Amtswegen“. AkkG- und NormG-Kopf verweisen auf eine Datei `RIS-WANT.md`, die im Repo fehlt.
17. **Klasse 4** `frage_beschg_strafe` antwortet „Ja,“ auf „Wie hoch“; BeschG-Befund 2 sagt „Strafrecht“ statt Verwaltungsstrafrecht; `frage_normg_einstimmigkeit`: Die Satzung muss die Regel immer enthalten (§ 4 Abs 4), nur fallen genau 100 000 Euro nicht darunter; `frage_akkg_aussetzung_dauer` nennt die frühere Aufhebung nach § 16 Abs 3 nicht.

## Geprüfte Grenztage
- § 9 Abs 2, Begutachtungsende 5. 1. 2026: Tag +55 ist So 1. 3., verschoben Mo 2. 3.; Tag +56 ist Mo 2. 3. Modell stimmt. Ende 8. 1.: 4. oder 5. 3., stimmt.
- § 12 Abs 6, 1. März 2026 (So): Mo 2. 3., stimmt unter der ausgewiesenen Verschiebung.
- § 15 Abs 4, 31. 3. 2024 (Ostersonntag): 2. 4.; erste Zahlung 1. 4. oder 1. 7. 2016 (je Freitag, § 19 Abs 1 oder 2): offen, stimmt.
- Monatsende, Beginn 31. 8. 2026: 27. oder 28. 2. 2027, vertretbar als offene Lesart.
- AkkG 20./21. 4. 2012 (§ 21 Abs 1): `none` / 10 000 Euro, stimmt. BeschG 31. 12. 2001 / 1. 1. 2002 (§ 24 Abs 1): `none` / 218 Euro, stimmt.
- NormG 31. 12. 2017 / 1. 1. 2018 (§ 19 Abs 3): `offen` / gilt, stimmt. Genau 100 000 Euro: nicht erfasst, 100 000,01 Euro: erfasst.

## Fragen
`mangelfrist` richtig; `aussetzung_dauer` richtig mit Vorbehalt § 16 Abs 3; `entzug_aussetzung` richtig (Wortlaut; dabei bleibt unerörtert, dass Z 3 so kaum je zum Entzug führt, solange der Aussetzungsgrund fortbesteht); `strafe` Ergebnis für heute richtig, Fundstelle falsch (Befund 2); `beitrag` richtig; `einstimmigkeit` richtig, Formulierung ungenau; `anteilig` richtig (offen ist nur die Rundung); `erprobung` richtig, der Ausschluss durch Verordnung (§ 1 Abs 4) fehlt in der Antwort; `beschg_strafe` Beträge und Tag richtig, teils unbewiesen.

## Nicht geprüft
Kein Build, kein `decide`, kein Gate. Rechtsprechung (auch VwGH Ra 2025/03/0036), ältere Fassungen (BeschG § 18 bis 2001, NormG § 15 Jänner bis März 2016), Verordnungen, VO (EG) 765/2008, der Wortlaut des § 22 VStG (nur aus anderen Modulen des Repos) und die Kalenderbausteine in `Grundlagen` über ihre Verwendung hinaus.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Kl. 1) Erprobung mit gültigem Zeichen | `erprobungspflicht`: inländische Waffe mit gültigem Zeichen fällt nicht unter den ersten Zweig; Lesart im Docstring |
| 2 (Kl. 2) § 18 AkkG ohne Subsidiaritätsklausel | `verwaltungsuebertretung` ohne gerichtlichen Parameter; Subsidiarität nach VStG nicht modelliert; Frage und Theorem angepasst |
| 3 (Kl. 2) gleichgeachtetes Zeichen | Lesart im Docstring: Zeichen umfasst gleichzuachtende ausländische Zeichen |
| 4 (Kl. 2) §§ 8, 9 als Geltungsbereich | Docstring: nur § 1 erfasst |
| 5 (Kl. 2) Mängelfreiheit nur notwendig | `beschussZeichenMoeglich mangel vorbeschuss`; `beschg_zeichen_mangel` |
| 6 (Kl. 2) „erprobt“ nicht Eingabe | `erneuterEndbeschuss` mit Eingabe `erprobt`; `beschg_weitere_regeln` |
| 7 (Kl. 2) Überweisung 2016 | `laenderUeberweisungEnde` gibt `none` bis 2016, sonst `Option`; `normg_ueberweisung_ostern` |
| 8 (Kl. 2) Stichtag Korrekturfrist | `korrekturfristRechtzeitig` gibt `offen` vor 21. 4. 2012 und vor 2000 |
| 9 (Kl. 2) Volkszahl größer als Summe | `laenderAnteilCent` gibt `none`; `normg_laenderbeitrag` mit `2 1` |
| 10 (Kl. 2) anteilige Monate nur Bundesbetrag | Annahme im Kopf: nur Bundesbetrag, Monate als Eingabe |
| 11 (Kl. 3) @key-Tags § 15, § 13 Abs 2, NormG Satz 2 und 3 | Scope-Satz im Docstring; Satz 2 und 3 als `@nicht-modelliert` |
| 12 (Kl. 3) „dann auszusetzen“ | Befund umformuliert (§ 16 mit „kann“) |
| 13 (Kl. 3) Befundtitel und Namen | Befund umformuliert; Beispiele als `theorem` benannt |
| 14 (Kl. 3) `frage_beschg_strafe` | Satz beweist Strafrahmen und Tatbestand; Frage umformuliert |
| 15 (Kl. 3) Beispiele ohne Satz | `beschg_weitere_regeln`, `beschg_zeichen_mangel` |
| 16 (Kl. 4) Zitat „von Amts wegen“, Verweis auf Repo-Datei | Zitat „von Amtswegen“; interne Datei nicht mehr genannt; Zitate `zitate.py` ergaben zwei Fehlstellen, beide nun als Paraphrase in ‚…‘ |
| 17 (Kl. 4) Prosa-Fragen | Fragen umformuliert; Satzung-Frage präzisiert |

Gegenprüfung durch Sonnet; die Erledigung ist vom Hauptagenten nachgeprüft (ganzes Gate grün).
