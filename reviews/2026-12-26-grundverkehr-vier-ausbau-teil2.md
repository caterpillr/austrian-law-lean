# Semantisches Review vom 26. Dezember 2026: Grundverkehr-Ausbau, Teil 2 (Niederösterreich und Kärnten), vor dem Pull Request

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/NoeGVG/Erwerber.lean`, `NoeGVG/Zwangsversteigerung.lean`, `KGVG/Erwerber.lean`, `KGVG/Zwangsversteigerung.lean`,
`Grundlagen/GrundverkehrNeutermin.lean` und die Fragen zu beiden Ländern in `Fragen/GrundverkehrAusbau.lean`.

## Prüfumfang

* Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und eigene Antworten und Grenzfälle notiert, dann mit dem Modell verglichen.
* Geltende Texte beider Gesetze und die früheren Fassungen der hier modellierten Bestimmungen, soweit das RIS sie liefert.
* Von den im Prüfblatt des Autors als wirkungslos eingestuften Bestimmungen neu gelesen: § 33 NÖ GVG, § 10 NÖ GVG, § 17 K-GVG.
  § 10 und § 17 haben keine Wirkung auf die neuen Funktionen, § 33 hat eine (1.2).
* Rechtsprechung: die NÖ-Suche ‚Grundverkehrsgesetz UND Interessent UND Landwirt UND Niederösterreich‘ (VwGH) wiederholt: 0 Treffer, wie angegeben.
  Zusätzlich die Normsuchen „NÖ GVG 2007 §3“, „GVG Krnt 2002 §3“ und „GVG Krnt 2002 §10“ (VwGH, Rechtssätze).
* Die Zitatprüfung des Repositoriums meldet für die vier Module keinen Fehler. Die Gegenbeispiele unten sind aus den Definitionen abgelesen,
  nicht eigens ausgewertet. Der Bau wurde nicht neu durchgeführt.

**Funde: Klasse 1: 3, Klasse 2: 6, Klasse 3: 5.**

## Klasse 1: Falsches Ergebnis

**1.1 § 3 Z 2 NÖ GVG: eine GmbH oder KG kann Landwirtin sein**
`NoeGVG/Erwerber.lean` Zeile 90, `landwirt`.
VwGH 23. 9. 2026, Ra 2026/11/0010 (`ECLI:AT:VWGH:2026:RA2026110010.L01`): Juristische Personen und eine KG sind nicht Landwirte im Sinn des
NÖ GVG 2007, weil sie weder den eigenen noch den Lebensunterhalt der Familie bestreiten. Die Funktion hat dafür keine Eingabe und nennt die
Einschränkung nirgends: Mit `bewirtschaftet = .ja`, `erheblicherTeil = .ja` ergibt sie für eine Gesellschaft `.ja`, und `versagungZ1` greift dann nicht.
Vorschlag: Eingabe `natuerlichePerson` (sonst `.nein`), Fundstelle in den Kopf.

**1.2 § 33 Satz 2 NÖ GVG fehlt bei `versagungZ1`**
`NoeGVG/Erwerber.lean` Zeile 147.
„Für die Entscheidung gemäß § 31 Abs. 2 finden jedoch die Bestimmungen des § 6 Abs. 2 Z 1 und 4 keine Anwendung.“ Bei der Zulassung zur erneuten
Versteigerung gibt `versagungZ1 … .nein .ja` trotzdem `.ja`. Weder Docstring noch ‚Nicht modelliert‘ des neuen Moduls nennen die Ausnahme
(`NoeGVG/Verfahren.lean` führt sie als nicht modelliert). Das Prüfblatt ordnet § 33 zu Unrecht den Bestimmungen ohne Wirkung zu.
Vorschlag: Eingabe `versteigerungsZulassung : Bool` mit Ergebnis `.nein`, Satz und Beispiel dazu.

**1.3 § 5 Abs 1 Z 6 NÖ GVG: Abschluss vor der Rechtskraft gilt als fristgerecht**
`NoeGVG/Erwerber.lean` Zeile 186, `scheidungsfrist`.
Der Text verlangt den Abschluss „innerhalb von zwei Jahren nach rechtskräftiger Scheidung“. Die Funktion prüft nur `abschluss ≤ ende`:
`scheidungsfrist ⟨2026,3,1⟩ ⟨2025,6,1⟩` ergibt `some .ja`, obwohl der Vertrag neun Monate vor der Rechtskraft geschlossen wurde. Praktisch liegt der
Fall nahe (Aufteilungsvereinbarung vor dem Scheidungsbeschluss). Ob eine solche Vereinbarung erfasst ist, sagt der Wortlaut jedenfalls nicht mit Ja.
Vorschlag: vor der Rechtskraft `.offen` (mit Begründung) oder `.nein`, mit Beispiel am Tag davor.

## Klasse 2: Falsche oder überzogene Aussage

**2.1 § 3 Abs 2 K-GVG: bebaute Hofstellen, offene Lesart still entschieden**
`KGVG/Erwerber.lean` Zeilen 127 und 138, `ausgeschlossen`, `bebaut_nicht_land`.
Abs 2 lit a Z 1 nennt „alle bebauten … Grundstücke, sofern nicht ein Fall nach Abs. 1 lit. b vorliegt“. Z 2 nimmt dagegen mit Wohngebäuden bebaute
Grundstücke außerhalb des Baulandes nur auf, „soweit es sich nicht um land- oder forstwirtschaftliche Grundstücke (Abs. 1) handelt“, setzt also
voraus, dass ein solches bebautes Grundstück nach Abs 1 land- oder forstwirtschaftlich sein kann. Liest man Z 1 wörtlich, hat Z 2 samt Ausnahme
keinen Anwendungsbereich. Das Modell folgt Z 1 ohne Hinweis: eine genutzte, betriebszugehörige Hofstelle in der Widmung Land- und Forstwirtschaft
mit Bauernhaus ergibt `some false` (also kein Grundverkehr nach dem 2. Abschnitt), und der Satz sagt „nie“. Das Kopfzitat bricht vor Z 2 ab. Der
Feldname `wohngebaeudeAusserhalb` verlangt zudem die Rechtsfolge schon als Eingabe, und Z 2 wirkt neben `bebaut` nie.
Gesucht: VwGH-Rechtssätze zu § 3 (einer, Ra 2016/11/0124: die Widmung im Flächenwidmungsplan ist maßgebend; zur Bebauung nichts).
Vorschlag: für bebaute Grundstücke mit Widmung Land- und Forstwirtschaft, die die Nutzungsmerkmale erfüllen, `none` bzw. offen, oder mindestens die
Lesart mit Gegenlesart im Kopf und im Abschnitt Spannungen (Wortlautfragen) ausweisen.

**2.2 Kärntner Kopf behauptet einen Ausgang, den es nicht gibt**
`KGVG/Zwangsversteigerung.lean` Zeilen 33 und 34: „Das Modell sagt zum Termin `offen` und folgt für den Zuschlag Abs 7.“
`Neutermin` und `neutermin` sagen zum Termin (Anberaumung nach Abs 6 Satz 2) gar nichts; `neutermin ⟨2026,6,1⟩ false false false false` ergibt
`some .zuschlagErstenWirksam`. `offen` kommt nur bei versäumter Frist vor.
Vorschlag: „Zum Termin sagt das Modell nichts.“

**2.3 „Ohne Bewerber wird der erste Zuschlag wirksam“ ohne die Bedingung**
`KGVG/Zwangsversteigerung.lean` Zeilen 42 und 74, `NoeGVG/Zwangsversteigerung.lean` Zeilen 33 und 66, Frage in `Fragen/GrundverkehrAusbau.lean`
Zeile 94 (Antwort „Ja“).
Beide Sätze tragen `ersterVersaeumt = false` (letztes Argument). Mit `true` sagt das Modell `offen`. Befunde, Docstrings und die öffentliche
Kärntner Antwort nennen das nicht, obwohl das Versäumen der Antragsfrist einer der zwei Gründe für eine zweite Versteigerung ist.
Vorschlag: in Befund, Docstring und Antwort ergänzen: „wenn Sie Ihren Antrag rechtzeitig gestellt hatten; sonst ist es offen“.

**2.4 § 3 Z 4 NÖ GVG: Interessent ohne Anmeldung**
`NoeGVG/Erwerber.lean` Zeile 122, `interessent`.
Die Funktion ergibt `.ja` allein aus Anbot, Zahlungsfähigkeit und Landwirteigenschaft. Nach § 11 Abs 6 und VwGH 23. 9. 2026, Ro 2025/11/0011
(`ECLI:AT:VWGH:2026:RO2025110011.J05`) ist die Interessenteneigenschaft schon mit der Anmeldung in der dreiwöchigen Frist glaubhaft zu machen;
Ra 2026/11/0010 (L02) verlangt für den Vorrang die „ordnungsgemäße Anmeldung“. Weder Eingabe noch Hinweis; wer sich nie oder zu spät meldet, ist im
Modell Interessent.
Vorschlag: Eingabe `rechtzeitigAngemeldet` (vgl. `anmeldungRechtzeitig` in `NoeGVG/Verfahren.lean`) oder ausdrückliche Annahme im Docstring.

**2.5 Abschnitte „Rechtsprechung“ erwecken den Eindruck, es gebe kaum Einschlägiges**
`NoeGVG/Erwerber.lean` Zeile 43: „Justiz und VwGH 0“ gilt nur für die gewählte Wortfolge. Unter „NÖ GVG 2007 §3“ führt das RIS 99 VwGH-Rechtssätze,
darunter die Entscheidungen zu 1.1 und 2.4 und Rechtssätze dazu, wann ein Teil des Lebensunterhalts erheblich ist (Verhältnis zum
Gesamteinkommen), was der Kopf ohne diesen Hinweis als Eingabe führt. `NoeGVG/Verfahren.lean` zitiert Ro 2025/11/0011 bereits.
`KGVG/Erwerber.lean` Zeile 42: „VwGH 1 Treffer zum früheren Recht“; die Normsuchen liefern zum geltenden Gesetz Ra 2016/11/0124 (§ 3) und zu
§ 10 weitere, etwa Ra 2025/11/0108 (24. 3. 2026, lit e).
Vorschlag: Normsuchen nachholen, einschlägige Rechtssätze nennen oder als „nicht gelesen“ mit Trefferzahl ausweisen.

**2.6 Befunde und Satzname breiter als die Sätze**
* `KGVG/Erwerber.lean` Zeile 54: „Praktische Tätigkeit oder fachliche Ausbildung reicht … und vom Betrieb muss er nur ‚zu einem Teil‘ leben.“
  `ktn_eines_von_beiden` beweist nur den Fall Praxis ohne Ausbildung. Ausbildung ohne Praxis und „zu einem Teil“ beweist kein Satz (im Satz ist
  `bewirtschaftet = .nein`, `zumTeil` beliebig).
* `NoeGVG/Erwerber.lean` Zeile 97: `noe_verlangt_beides` beweist nur, dass ohne Ausbildung `.nein` folgt, nicht, dass ohne praktische Tätigkeit
  `.nein` folgt. Der Befund sagt „verlangt Ausbildung und praktische Tätigkeit“.

Vorschlag: je den zweiten Satz ergänzen.

## Klasse 3: Kleineres

* `NoeGVG/Erwerber.lean` Zeile 176: „ohne Erbenstellung“ ist unverständlich (Z 5 hat mit Erben nichts zu tun). Zugleich fehlt, dass die Ausnahme nur
  § 4 betrifft: eine ausländische Nichte bleibt nach §§ 17 und 18 genehmigungspflichtig, `angehoerigenAusnahme` sagt `some true`.
* `NoeGVG/Erwerber.lean`, Geltungsbeginn: § 39 Abs 3 knüpft an den Vertragsabschluss. `landwirt`, `interessent`, `versagungZ1` und
  `angehoerigenAusnahme` nehmen einen `stichtag`, ohne zu sagen, dass es der Abschlusstag sein muss.
* `NoeGVG/Erwerber.lean` Zeile 228, `kautionVerfaellt`: ob die Frist der Auflage schon abgelaufen ist (§ 36 Abs 1 und 2), ist weder Eingabe noch
  Annahme; bei verspäteter Erfüllung nach vorsätzlichem Versäumen sagt das Modell `.nein`, was der Text nicht eindeutig hergibt.
* Befunde ohne tragenden Satz: „Lebensgefährten nicht“ steht nicht in `cousin_angehoerig` (nur ein Beispiel); „hängt nicht an der Strafe“ kann
  `nutzungsverbot_bei_verletzung` nicht zeigen, weil es keinen Parameter zur Strafe gibt.
* Veraltete Angaben unter ‚Nicht modelliert‘ in den früheren Modulen: `NoeGVG/Verfahren.lean` (§ 31 Abs 5 bis 7, § 38 Abs 5),
  `KGVG/Verfahren.lean` (§ 25 Abs 6 und 7), `KGVG/Genehmigung.lean` (§§ 3 und 5).

## Ohne Befund

`angehoerig` (§ 5a), `versagungLitB` und `litL` (Verknüpfung), `freizeitwohnsitz` (§ 5 Abs 2 und 3), `kautionHoechstCent`, `nutzungsverbot`, die
beiden Fragen zu Niederösterreich und die Kärntner Fragen zu Landwirt und Angehörigen.

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 1.1 | `landwirt` hat die Eingabe `natuerlichePerson`; Rechtssatz Ra 2026/11/0010 (L01, L02) im Kopf, Satz `juristische_person_kein_landwirt`. |
| 1.2 | `versagungZ1` hat die Eingabe `zulassungZurVersteigerung` (§ 33 Satz 2), Satz `zulassung_ohne_z1`. |
| 1.3 | Abschluss vor der Rechtskraft: `offen`. |
| 2.1 | `landForstGrundstueck` gibt eine `Wertung`; bebaute Grundstücke außerhalb der lit b, die Abs 1 erfüllen, sind `offen`; Z 2 zitiert, Wortlautfrage unter ‚Spannungen‘; die Eingabe zu Z 2 ist entfallen. |
| 2.2 | Kopf berichtigt: zum Termin sagt das Modell nichts. |
| 2.3 | Befunde, Docstrings und die Kärntner Frage nennen den rechtzeitigen Antrag. |
| 2.4 | `interessent` hat die Eingabe `angemeldet` (§ 11 Abs 6, Ro 2025/11/0011), Satz `ohne_anmeldung_kein_interessent`. |
| 2.5 | Abschnitte ‚Rechtsprechung‘ mit den Normsuchen und ihren Trefferzahlen. |
| 2.6 | Sätze `noe_verlangt_taetigkeit` und `ktn_ausbildung_oder_teil` ergänzt. |
| 3 | Docstring zu § 5 Z 5 mit Hinweis auf §§ 17, 18; Abschlusstag im Kopf; `kautionVerfaellt` mit `verspaetet` (dann `offen`); Satz `lebensgefaehrte_nicht`; Befund zum Nutzungsverbot enger; Verweise in den früheren Modulen. |
