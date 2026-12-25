# Gegenprüfung vor dem PR: Feuerwehrgesetze Steiermark, Kärnten, Niederösterreich, Oberösterreich, Vorarlberg

Zwei Durchgänge durch frische KI-Prüfer (Claude) nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Kenntnis der
früheren Berichte; danach eine Nachprüfung der Korrekturen. Keine Rechtsauskunft.

## Semantisches Review: Feuerwehrgesetze Steiermark und Kärnten (Stand 25. 12. 2026)

Geprüft: {Stmk,Ktn}FwG gegen die RIS-Gesamtfassungen. Rechtsprechung und Altfassungen nicht geprüft.
Zahlen, und/oder und Grenzen sonst stimmig. Pfade unter `AustrianLawLean/`.

### Klasse 1 (falsches Ergebnis)

1. `KtnFwG/Mitglieder.lean:180` `ruht`. § 10 Abs 1: „ruht während der Dauer eines strafgerichtlichen Verfahrens … ab dem Zeitpunkt
   der Zustellung der Anklageschrift“. Es fehlt die Dauer: nach Freispruch gibt `ruht 12 true` weiter `true`.
   Fix: Pflichteingabe `verfahrenAnhaengig : Bool`, mit `&&`; Satz für das beendete Verfahren.
2. `StmkFwG/Mitglieder.lean:180` `kandidaturGueltig`. § 41 Abs 2: „wobei eine Kandidatur durch die entlassene Person ausgeschlossen ist“;
   § 26 Abs 6: nach Nichtannahme kein passives Wahlrecht in derselben Periode. Die Eingabe fehlt: eine entlassene Person
   mit `(.feuerwehr, true, 3, false, 1.2.2027, 10.3.2027)` erhält `some .ja`.
   Fix: Eingabe `ausgeschlossenInDieserWahl` wie in `waehlbar*` (auch § 30 Abs 3 Z 4, Ersatzwahl).

### Klasse 2 (Prosa verspricht mehr, irreführend)

3. `KtnFwG/Mitglieder.lean:39`: „zwischen 6 und 15“ steht als Gesetzeszitat da, kommt im Gesetz nicht vor (§ 11 Abs 3: „vom
   vollendeten sechsten bis zum vollendeten 15. Lebensjahr“). Fix: diesen Wortlaut zitieren.
4. `KtnFwG/Pflichten.lean:115` `fehlalarm_neu_alt` (Befund und Modultabelle): `kostenersatzPflicht` (:78) reicht nur die Eingabe
   `ohneHinreichendenGrund` durch; der Satz entfaltet Identität plus Datumstor, „alt“ ist bloß `none`. Fix: als Definitionsentfaltung
   ausweisen, aus Befund und Modultabelle nehmen.
5. `KtnFwG/Pflichten.lean:14` („§§ 28 und 31 … seit 1. August 2025; davor `none`“): `verdienstentgangAnspruch`, `auslagensatzZulaessig`,
   `leistungErlaubt`, `schadenersatzBleibt` haben keinen Stichtag. `StmkFwG/Pflichten.lean:15` („Für Einsätze und Taten davor geben
   die Funktionen `none`“): ebenso `entschaedigungsSchuldner`, `gemeindeErsetztSondermittel`, `ersatzAbs1/2`.
   Fix: „Die Funktionen mit Stichtag …“.

### Klasse 3 (kleiner)

6. `StmkFwG/Pflichten.lean:116` `antragsfristEnde ⟨2019,12,21⟩ = some 23.3.2020` (nachgerechnet): das rechnerische Ende Sa 21.3. liegt
   vor dem 22.3., das nach § 33 Abs 2 AVG verschobene aber im COVID-Zeitraum; die Frist lief am 22.3. noch.
   Fix: die Sperre am verschobenen Ende prüfen.
7. `StmkFwG/Pflichten.lean:132` `hoechststrafe`: § 50a Abs 1 verschiebt nur § 48 Abs 1 Z 1 und 3. Z 2 (mutwillige Alarmierung) gibt
   2012/2013 unnötig `none`.
8. `StmkFwG/Pflichten.lean:48-49`: `brand_grob_fahrlaessig` und `antragsfrist_beispiel` sind Entfaltung bzw. Rechenbeispiel, stehen aber
   als Befunde. :80 „nie bei Brand …“: mit `anderesGesetz` ist es `offen`.
9. `StmkFwG/Mitglieder.lean:305` „nur Feuerwehrkommandant und Stellvertreter“: § 31 Abs 2 „Für die Ernennung gelten die Voraussetzungen
   des § 30 Abs. 3“. Die sinngemäße Geltung der §§ 24 bis 29 für die Betriebswahl (mit drei Unterstützern, § 25 ohne
   Wahlzeitraum für dieses Amt) fehlt auch unter „Nicht modelliert“. Fix: beides nennen.
10. `StmkFwG/Mitglieder.lean` `ersatzwahlSpaetestens`: § 41 Abs 2 verlangt nach Entlassung „Innerhalb von vier Wochen ab Rechtskraft“
    die Einberufung zur Ersatzwahl; das steht weder im Docstring noch unter „Nicht modelliert“ (sonst ggf. `darfUnterbleiben`).
11. `KtnFwG/Mitglieder.lean:44-46` „Nicht modelliert“ ergänzen: § 11 Abs 3 Satz 1 Eignung und Satz 2 („§ 8 Abs. 2 bis 4 gelten in
    gleicher Weise“, `jugendAlter` prüft nur das Alter), § 59 Abs 1 zweiter Wahlgang, § 59 Abs 5 (Stellvertreter, sinngemäß, mit
    Beschränkung für Betriebsfeuerwehrmitglieder).
12. `KtnFwG/Mitglieder.lean:150` `aktivAb`: mit `schonAktivGewesen` ist das Ergebnis `true` auch für Stichtage vor der Aufnahme.
    Fix: `Datum.le aufnahme stichtag`.
13. `ausschlussPflicht` (:214), `leiterUngeeignet` (:166), `absehenMoeglich`, `kostenersatzPflicht` sind Identitäten (AGENTS.md 3.2:
    kein Modell). Fix: im Docstring ausweisen.

Sonst geprüft ohne Fund: COVID-Zeitraum bei den übrigen Fristfunktionen (nur Fund 6 betroffen; die anderen beginnen 2021 bzw. 2026
oder sind bloßer Zeitablauf).

## Review Feuerwehrgesetze NÖ, OÖ, Vbg, Fragen, befunde.md (25.12.2026)
Klassen: 1 = falsches Ergebnis/gegen das Gesetz, 2 = Prosa verspricht mehr/irreführend, 3 = kleiner. `M` = .../Mitglieder.lean, `P` = .../Pflichten.lean. K1-2 bis K1-5 mit `#eval` bestätigt.

### Klasse 1 (5)
- **K1-1** site/befunde.md:688: „bei einer Rettung fahrlässig verursachte Gefahr zu ersetzen“. § 79 Abs 4 NÖ: „vorsätzlich oder grob fahrlässig“; leichte Fahrlässigkeit haftet nicht. Fix: „grob fahrlässig oder vorsätzlich“.
- **K1-2** NOeFwG/M:189 `waehlbar` (Text M:187, M:75). § 70 Abs 2 Z 6: Ausbildung abgeschlossen „oder diese binnen zwei Jahren nach der ersten Wahl nachholen“. Wer 2021 erstmals gewählt wurde und nie nachholte (erloschen 2023, Abs 3), erfüllt 2026 keine Hälfte; `waehlbar ⟨true,120,false,40,false,true⟩ ⟨2026,1,15⟩ = some true`. Fix: Felder `ausbildungAbgeschlossen`, `ersteWahl : Option Datum`; ohne Abschluss und mit abgelaufener Frist (`ausbildungsfristJahre`) `some false`. Befund entsprechend einschränken.
- **K1-3** OoeFwG/M:227 `provisorischHoechstens` und Kopf („provisorische Bestellung … unverändert gebliebene Regeln“). Art. II Abs 5 zu LGBl 95/2024: § 27 Abs 4 gilt nur für „provisorische Bestellungen, die nach Inkrafttreten … vorgenommen werden“, wurde also geändert. `provisorischHoechstens ⟨2023,1,1⟩ = 2024-01-01`. Fix: `Option`, `none` vor 1.12.2024; Kopfsatz berichtigen.
- **K1-4** NOeFwG/M:264 `ersatzwahlRechtzeitig` (§ 87 Abs 12 unterbricht nur laufende Fristen). Ende 20.2.2020, Ausschreibung 21.2.: die zwei Wochen ab Ausschreibung liefen am 6.3. ab, vor dem 13.3.; Wahl 10.7.2020 ergibt `ja`. Nach der eigenen Lesart „ab Ausschreibung oder ab Ende der vier Wochen; dazwischen offen“ wäre es `offen`. Fix: ist `ausschreibung+14 < 13.3.2020`, die Lesart a von der Ausschreibung aus rechnen.
- **K1-5** NOeFwG/P:163 `anfechtungsfristEnde` (COVID-19-VwBG). Bekanntgabe 7.3.2020: +14 = Sa 21.3., Ende nach § 33 Abs 2 AVG erst Mo 23.3., also bei Beginn der Unterbrechung (22.3.) noch offen; Ausgabe `some 2020-03-23` statt `none`. Fix: die Prüfung auf `fristendeAvg33 (…+14) ≥ 22.3.` stellen.

### Klasse 2 (2)
- **K2-1** NOeFwG/M:347 `waehlbar_ohne_ausbildung` (Befund M:75, Fragen:32-37): `Werber` hat kein Ausbildungsfeld, der Satz beweist nichts über die Ausbildung; er entfaltet nur `waehlbar`. Die Frage spricht zudem von einer „zweijährige[n] Kommandantenausbildung“; zwei Jahre ist die Nachholfrist, nicht die Dauer. Fix mit K1-2; Frage: „die vorgeschriebene Ausbildung noch nicht“, „erste Wahl steht bevor“.
- **K2-2** VbgFwG/M:51, :147 `ergaenzung_nur_bei_luecke` wird als Befund geführt, ist aber die Entfaltung eines Konjunkts von `heranziehbar` (Eingabe `mindeststaerkeNichtErreicht` = false ergibt `nein`). Fix: als ausgewiesen kennzeichnen, aus Befunden und Modultabelle nehmen (ebenso NÖ `ablauf_beendet_nicht`, OÖ `wahlrecht_neu_alt`: zeigt für davor nur `none`, nicht „gab es nicht“).

### Klasse 3 (14)
1. befunde.md:688: „jeweils mit Stichtag“ stimmt nicht (viele Funktionen ohne); „je Land verschieden“ wird nur für NÖ ausgeführt.
2. NOeFwG/M:303: Unterabschnitt mit Erstwahl vor 2016 und Wiederwahl: innerhalb `nein`, außerhalb `offen`; § 87 Abs 5 („vor dem 1. Jänner 2016 gewählt“) gegen § 72 Abs 8 Satz 2 wäre eine offene Lesart.
3. NOeFwG/M:332: „mehr als 3-jährig“ in vollen Monaten; 3 Jahre und 1 Tag ergibt `nein` (OÖ hat `zusatzTage`).
4. NOeFwG/M:242: § 68 Abs 2 „§ 65 ist sinngemäß anzuwenden“: Einberufung/Beschlussfähigkeit und „schriftlich“ (Abs 1) sind weder geprüft noch als nicht modelliert genannt.
5. NOeFwG/M:209: Beginn der zwei Wochen (§ 71 Abs 3) ab Wahltag ist eine nicht ausgewiesene Lesart.
6. NOeFwG/M:264: unmögliche Eingaben (Wahl 1.3. vor Ende 3.3. und Ausschreibung 10.3.) ergeben `ja`.
7. OoeFwG/M:188-189: Doc-Satz zerbrochen („möglich an freien Tagen offen“); `anfechtungRechtzeitig` ohne Stichtag und ohne Schranke „nach der Wahl“.
8. OoeFwG/P:99: kein Stichtag; `⟨2019,4,1⟩ ⟨2020,4,15⟩ = nein`, ohne Hinweis auf § 2 COVID-19-VwBG (Anwendbarkeit auf den Gemeindeantrag offen, dann `offen`). OoeFwG/M:224 `provisorischAb` liefert den letzten Tag der sechs Monate, nicht den ersten Tag „ab“.
9. OoeFwG/M:142: `wahljahr 2018 = false`, obwohl die Organe mit 31.3.2018 endeten; Doc sagt nicht, dass `false` vor 2023 nichts bedeutet.
10. VbgFwG/P:102: `hoechststrafe` liest Tatbestand und Versuch nicht (AGENTS: kein Scheinparameter); `hoechststrafe_gleich` ist `rfl`.
11. VbgFwG/M:110: Name `freiwilligMeldbar`, aber `gemeldet = false` ergibt `nein` (sie kann sich melden). Eher `freiwilligAufgenommen`/`angehoerig`.
12. VbgFwG/P:107: Doc lässt „oder für deren zuverlässige Verständigung zu sorgen“ (§ 22 Abs 2) weg; M:82 „das meint `sache`“ ist unverständlich; § 37 Abs 2 (Wählbarkeit) fehlt unter „Nicht modelliert“.
13. Fragen:29: die Antwort „Ja“ sagt nicht, dass die LVwG-Aussage nicht tragend ist (Kopf von NOeFwG/P sagt es). Fragen:73: „erklärt“ statt „ist eingelangt“.
14. Fragen:15: Kopf nennt „Strafen“, es gibt keine Frage dazu.

### Ohne Befund
Stmk-/Ktn-Fragen gegen §§ 37, 27 StFWG und §§ 11, 28 K-FWG; NÖ §§ 35, 64, 65, 79, 81, 85; OÖ §§ 6, 22, 23; Vbg §§ 14, 16, 36, 48, 58. „Sinngemäß“: NÖ § 71 Abs 2, § 75 Abs 3, § 87 Abs 11 und Vbg § 36 Abs 4 stimmen; OÖ § 6 Abs 4 steht unter „Nicht modelliert“.
COVID 22.3. bis 30.4.2020: sonst nur K1-4, K1-5 und Klasse 3 Nr. 8; übrige Fristfunktionen haben Stichtag nach dem Zeitraum, eigene Regel (§ 87 Abs 11) oder keine behördliche Verfahrensfrist.

## Erledigung

Stmk/Ktn: 1 bis 6 behoben (`ruht` mit anhängigem Verfahren, `kandidaturGueltig` mit Ausschluss, Zitat, Befunde,
Köpfe, `antragsfristEnde` am verschobenen Ende). 7 bleibt: `none` vor 2014 ist vorsichtig. 8, 9 bis 13 in Köpfen,
Doc-Kommentaren und `aktivAb` behoben.

NÖ/OÖ/Vbg: K1-1 bis K1-5 und K2-1, K2-2 behoben (Befundtext, `waehlbar` mit Ausbildungsfrist, Stichtag bei
`provisorischHoechstens`, `ersatzwahlRechtzeitig`, `anfechtungsfristEnde`). Klasse 3: 1, 4, 5, 6, 7, 8, 9, 11, 12, 13,
14 in Code oder Text behoben. 2 (Unterabschnitt mit Erstwahl vor 2016 und
Wiederwahl) ist jetzt `offen`, 3 zählt angefangene Monate (drei Jahre und ein Tag sind 37);
10: `hoechststrafe` behält Tatbestand und Versuch als Eingaben, der Satz sagt, dass der Rahmen derselbe ist.

Nachprüfung der Korrekturen: veraltete Modultabelle (neu erzeugt) und ein zu weiter Befundsatz zur NÖ Ausbildung
(berichtigt); sonst kein offener Fund der Klassen 1 oder 2.

Schlussdurchsicht (Gesetzestexte gegen die Definitionen): Legt ein anderes Gesetz die Kosten fest, gibt `ersatzKosten`
(OÖ) jetzt `offen` statt `nein`, wie in der Steiermark. Die Köpfe zu Kärnten nennen Art. II Abs 3 und 4 zu LGBl.
Nr. 53/2025.
