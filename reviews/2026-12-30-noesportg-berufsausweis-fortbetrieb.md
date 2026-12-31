# Review: NÖ Sportgesetz, Berufsausweis, Anerkennung, Fortbetrieb, Radhelm (30. 12. 2026)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-noesportg-berufsausweis-fortbetrieb-pr.md`.

Gegenstand: `AustrianLawLean/NOeSportG/{Befugnisse,Fortbetrieb,Anerkennung,Berufsausweis}.lean` (neu: die drei letzten und `helmRad`) und
`AustrianLawLean/Fragen/NOeSportG.lean`. Maßstab: Gesetzestext (Gesetzesnummer 20000652), AGENTS.md Abschnitt 3.2. Zuerst wurden die
Fragen und Grenzfälle allein aus dem Gesetzestext beantwortet, dann mit den Modellen verglichen. Nichts gebaut: Die Funde beruhen auf
dem Lesen des Codes.

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung, unbelegte sichere Antwort oder falsche Lesart, 3 Name oder Prosa sagt mehr als
bewiesen, 4 Prosa.

## Klasse 1

### 1. § 28 Abs 4: „Beruf oder Ausbildung“ auf ein Feld verkürzt
`Anerkennung.bergfuehrerAuswaerts`, Satz `reglementiert_ohne_erfahrung`.
Text: „Falls der Beruf **oder die Ausbildung** des Bergführers am Niederlassungsort nicht reglementiert ist, muss die Tätigkeit
mindestens zwei Jahre … ausgeübt worden sein.“ Nach dem Wortlaut genügt, dass eines von beiden nicht reglementiert ist. Das Modell hat
nur `reglementiert`; Docstring und Satz lesen es als „der Beruf“. Gegenbeispiel: Beruf reglementiert, Ausbildung nicht, 0 Monate:
Modell `ja`, Wortlaut `nein`. § 28 Abs 5 Z 4 nennt nur den Beruf (dazu passt `meldungsNachweise`).
Vorschlag: zwei Eingaben (`berufReglementiert`, `ausbildungReglementiert`); Hauptantwort nach dem Wortlaut; Satz anpassen. Siehe Fund 4.

### 2. § 30f Abs 7: `offen`, obwohl die Frist noch läuft
`Berufsausweis.fiktion`, Zweig `erledigt = some (d, .abgewiesen)`.
Die Fiktion kann erst nach Fristablauf eintreten. Gegenbeispiel: `fiktion .abs3 ⟨2026,6,1⟩ ⟨2026,6,20⟩ keine
(some (⟨2026,6,15⟩, .abgewiesen)) ja` ergibt `offen`; am 20. Juni ist der Ausweis nach jeder Lesart noch nicht als ausgestellt
anzusehen (Frist bis 1. Juli). Verstoß gegen „feststehend schlägt offen“.
Vorschlag: zuerst `ausstellungsfristOffen … tag = ja → nein`, erst danach nach der Erledigung unterscheiden; Beispiel ergänzen.

## Klasse 2

### 3. § 30a Abs 2: die weiteren Unterlagen fehlen
`Anerkennung.anerkennung` ergibt `.gestatten` ohne Eingabe zu Staatsangehörigkeitsnachweis, Berufserfahrungs-Bescheinigung, Nachweis
der körperlichen Eignung und der Vertrauenswürdigkeit („muss folgende weitere Unterlagen vorlegen“). `nachweisJungGenug` wird nirgends
verknüpft. Auch unter „Nicht modelliert“ steht nichts. Vorschlag: Eingabe `unterlagenAbs2` (mit § 31a als Ausnahme im Kopf).

### 4. § 28 Abs 4: Unionsrecht fehlt, die Frage antwortet ohne Vorbehalt
RL 2013/55/EU hat Art 5 Abs 1 lit b der RL 2005/36/EG geändert: ein Jahr in zehn Jahren (nicht zwei), und die Bedingung entfällt, wenn
„der Beruf oder die Ausbildung zu diesem Beruf reglementiert ist“. Das NÖ Gesetz sagt weiter zwei Jahre und verlangt nach dem Wortlaut
beides reglementiert. `frage_bergfuehrer_auswaerts` (18 Monate, „Nein“) kann nach Unionsrecht anders ausgehen.
Vorschlag: Eintrag `## Spannungen` (Art: Unionsrecht) und Vorbehalt in der Antwort, oder eine Frage mit weniger als 12 Monaten.

### 5. § 30f Abs 1: `weg` stellt ohne anerkannte Ausbildung aus
`Berufsausweis.weg`, `rahmen_genuegt`: `weg ja nein = .ausstellen`, „was auch immer die Anerkennung nach § 30a ergäbe“. Abs 1: Der
Ausweis „darf nur Personen ausgestellt werden, die … über eine anerkannte Ausbildung im Sinne des § 30a verfügen“; Abs 5 letzter Satz:
sonst abzuweisen. `weg` und `abzuweisen` können so zugleich „ausstellen“ und „abweisen“ sagen.
Vorschlag: Abs 1 als Eingabe vor Abs 3 und 4, oder die Spannung zwischen Abs 1 und Abs 3 als offene Lesart führen; Docstring anpassen.

### 6. § 30b Abs 3: Verweis auf § 30a nicht übernommen
`Anerkennung.partiellerZugang`: „Für Anträge nach Abs. 1 gilt § 30a sinngemäß“. Personenkreis (§ 30a Abs 1 Z 1 bis 4) und Unterlagen
(Abs 2) fehlen; ein sonstiger Drittstaatsangehöriger erhält `ja`. Die Verweisnorm steht nur unter „Nicht modelliert“.
Vorschlag: `Angehoerigkeit` und Unterlagen als Eingaben, oder Ergebnis und Name auf „nicht ausgeschlossen nach Abs 1 und 2“ beschränken.

### 7. § 30a Abs 8: formelle Anerkennung der erworbenen Kenntnisse fehlt
`Anerkennung.Ausgleich`, `frage_noesportg_ausgleich`. Ausgleichen können nur Kenntnisse, „die hierfür von einer einschlägigen Stelle
formell als gültig anerkannt wurden“ (vgl. Abs 8a Z 2). Weder Typ, Annahme 3 noch Frage nennen das; „Ihre Berufserfahrung gleicht ganz
aus, Nein“ ist so zu weit. Ob die Bedingung auch die Berufspraxis trifft, ist nach Abs 8a lesbar in zwei Richtungen.
Vorschlag: Bedingung in Docstring, Annahme und Frage nennen.

### 8. § 20 Abs 4: Verschiebung am freien Tag als sicher
`Fortbetrieb.ohneGeschaeftsfuehrer`: Ausscheiden 15. 1. 2026, Tag 16. 2. ergibt `ja`. „längstens jedoch einen Monat“ ist eine
Höchstfrist für die Ausübung; der Kopf nennt sie selbst keine verfahrensrechtliche Frist und verschiebt trotzdem sicher. AGENTS.md 3.2
verlangt hier beide Enden und dazwischen `offen`. Vorschlag: 16. 2. `offen`, 17. 2. `nein`.

### 9. § 20 Abs 4 gilt nur für Gesellschaften
„Scheidet der Geschäftsführer (§ 15a) aus“. `frage_geschaeftsfuehrer_sommer` spricht von „Ihrer Schischule“; auch eine natürliche Person
kann durch einen Geschäftsführer leiten (§ 18 Abs 3), dafür gilt Abs 4 dem Wortlaut nach nicht. Vorschlag: „Die Gesellschaft, die Ihre
Schischule betreibt“; im Docstring nennen.

## Klasse 3

### 10. `frage_ausweis_fiktion`: allgemeine Antwort, Beweis für einen Tag
„Ja, wenn die Frist nicht verlängert wurde“ gilt nicht, wenn das Monatsende ein freier Tag ist (Einlangen 2. 4. 2026: 2. 5. Samstag;
das Modell selbst sagt am 3. 5. `offen`). Außerdem ist der Antrag nach § 30f Abs 2 im Weg der Behörde des Herkunftsstaates
einzubringen; die Frage sagt „in Niederösterreich beantragt“. Vorschlag: Datum in die Frage, Antragsweg nennen.

## Klasse 4

11. `Befugnisse.Bewerber.fachlichBefaehigt` nennt §§ 30a, 30b noch „nicht modelliert“.
12. `Fortbetrieb`: Vor 2015 soll `offen` kommen; `vertretungZulaessig nein …` ergibt für 2010 `nein`.
13. `Fortbetrieb.naechsteSaison`: Bei Ausscheiden am 1. 12. ist die „folgende“ Saison derselbe Tag (Verlängerung wirkungslos);
    `ersteSaisonJahr` zählt am 1. 12. dagegen die nächste. Lesart angleichen oder `offen`.
14. `Berufsausweis.Verlaengerung`: Dass die Verlängerung vor Fristablauf mitgeteilt sein muss, ist weder Eingabe noch Annahme; eine
    nachträgliche würde die eingetretene Fiktion beseitigen.
15. `Berufsausweis.saeumnisbeschwerde`: ein Ende der Mängelfrist vor dem Einlangen wird nicht abgefangen.
16. `Anerkennung`: § 28 Abs 5 (vorherige Meldung) ist bei `bergfuehrerAuswaerts` keine ausgewiesene Annahme; § 30a Abs 9 Satz 1
    (Wahlrecht) fehlt unter „Nicht modelliert“.
17. `helmRad`: Grenze nur am Geburtstag belegt, nicht am Vortag.
18. Abdeckungsliste des Pakets (drei Stellen „ohne Wirkung“ nachgelesen): § 22 Abs 4 regelt Beginn und Ende der Zugehörigkeit (Ablauf
    des 30. September), Abs 6 eine Beitragspflicht; § 30 Abs 2 verpflichtet zur Entziehung der Bergführerbefugnis (Gegenstück zum
    modellierten § 21 Abs 2); § 16 Abs 2 ist ein Verbot. Keine ist „ohne Wirkung“; richtig wäre „nicht modelliert“ (bei § 30 Abs 2
    besser modellieren).

## Geprüft ohne Fund

Unterlagen drei Monate (§§ 17, 30a), zwei Wochen (§ 18), sechs Wochen (§ 17 Abs 2), Anzeige Fortbetrieb (3. 3. 2026: bis Montag,
4. 5.), Stellvertreter, Saisongrenze, Juni bis September und Mai/Oktober beim Geschäftsführer, Vertreter mit 23 Jahren,
Lebensgefährte, Fristen der §§ 30e, 30g, 30h, Verlängerungen, `helmRad` und dessen Frage.

Rechtsprechung: Die gespeicherte Übersicht zur Abfrage „SportG NÖ 1997“ (LVwG, neun Zeilen aus zwei Entscheidungen, §§ 1, 11, 12) und
„SportG NÖ 1991“ (VwGH, § 28 Abs 2 alte Fassung) passt zu den Modulköpfen. Nicht erneut im RIS abgefragt.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | `bergfuehrerAuswaerts` hat zwei Eingaben (Beruf, Ausbildung); Satz und Beispiele angepasst. |
| 2 | `fiktion` prüft zuerst die Frist am Stichtag; neuer Satz `vor_fristablauf_keine_fiktion`. |
| 3 | `anerkennung` hat die Eingabe `unterlagenAbs2`; ohne sie `offen`. |
| 4 | Abschnitt `## Spannungen` (Unionsrecht) in `Anerkennung.lean`; die Frage nennt die Richtlinie. |
| 5 | `weg` verlangt die anerkannte Ausbildung (§ 30f Abs 1), sonst beim gemeinsamen Rahmen `offen`. |
| 6 | `partiellerZugang` liest den Personenkreis; außerhalb höchstens `offen`. |
| 7 | Formelle Anerkennung in Docstring und Frage genannt. |
| 8 | `ohneGeschaeftsfuehrer`: am freien Tag `offen`, nicht still verschoben. |
| 9 | Frage nennt die Gesellschaft, die die Schischule betreibt. |
| 10 | Frage neu gefasst (Einlangen über den Herkunftsstaat, festes Datum). |
| 11 | Docstring von `Bewerber.fachlichBefaehigt` berichtigt. |
| 12 | `vertretungZulaessig` vor dem 18. November 2020 `offen`. |
| 13 | `naechsteSaison`: am 1. Dezember die Saison des Folgejahres. |
| 14 | Annahme zur Mitteilung der Verlängerung im Kopf. |
| 15 | `saeumnisbeschwerde`: Mängelfrist vor dem Einlangen `offen`. |
| 16 | § 28 Abs 5 und § 30a Abs 9 Satz 1 unter „Nicht modelliert“. |
| 17 | Vortagsbeispiel zu `helmRad`. |
| Prüfblatt | § 16 Abs 2 (`aufnahmeNichtVerboten`), § 22 Abs 4 (`letzterZugehoerigkeitstag`) und § 30 Abs 2 (`bergfuehrerEntzug`) modelliert; § 22 Abs 6 unter „Nicht modelliert“. |

Die Änderungen nach dem Review (einschließlich der drei neuen Funktionen) sind nicht erneut unabhängig geprüft.
