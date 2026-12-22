# Review WGG Paket 2 (§§ 10a–12, 14a–14c, 14e, 14f, 15, 15a, 15f), Commit 8d95741f

Pfade relativ zu `AustrianLawLean/WGG/`. Die Ergebnisse zu Befund 1 und 3–6 sind mit `#eval` nachgerechnet (`~/scratch/mut/wgg2-review/Probe.lean`).

## Befunde

1. **Klasse 1. § 15a Abs 2 (`p15a/abs2`), `WohnungseigentumPreis.lean:57–64, 224–249, 367`.** Das Modell führt die „offenkundige Unangemessenheit“ als Streit zweier Rechtssätze (RS0110802 gegen RS0124635) und gibt ohne Lesart bei 501 gegen 500 ohne „eklatanten Verstoß“ `.offen`. Richtig: Der geltende § 18 Abs 3b definiert selbst („Ein Fixpreis gemäß §§ 15a und 15d ist offenkundig unangemessen, wenn er den ortsüblichen Preis … übersteigt“, bei § 15d unter Berücksichtigung der übernommenen Verpflichtungen); also `.ja` ohne Lesart, die Spannung „Höchstgericht“, `LesartOffenkundig`, `nachEklatanz` und `massstaebe_auseinander` gehören weg (RS0110802 höchstens als Hinweis zur früheren Rechtslage).

2. **Klasse 1. § 15f (`p15f/abs1/satz1`, `p15f/abs2`), `WohnungseigentumPreis.lean:284, 307`.** Die Übergangsbestimmung in § 39 zur Novelle BGBl I 85/2019 sagt: „§ 15f, idF BGBl. I Nr. 85/2019, ist ab seinem Inkrafttreten auf alle danach abgeschlossenen Miet- oder sonstigen Nutzungsverhältnisse anzuwenden.“ `anspruchMitPersonenkreis` und `angebotDarfGelegtWerden` haben keinen Vertragszeitpunkt und wenden die Regel auf jedes Verhältnis an. Richtig: Vertragsabschluss nach dem Inkrafttreten als Voraussetzung; für ältere Verträge `.offen` (die Vorfassung ist nicht geprüft).

3. **Klasse 1. § 10a Abs 2 (`p10a/abs2/*`), `ZustimmungSitzverlegung.lean:228–275`.** `versagung` sagt `.jedenfallsZuUntersagen` für Vorgänge, die nach `erfordernis` gar keine Zustimmung brauchen: Genossenschaftsanteile über den Einlagen; eine unvermietete Einzelwohnung ohne Angebot (grundD); ebenso `.einbringung false`, `.beteiligungsunternehmen .nein` (grundA/B) und der nach Abs 3 befreite Erwerb. Richtig: Abs 2 betrifft nur „die Zustimmung nach Abs. 1 und Abs. 1a“; `versagung` muss zuerst `erfordernis` prüfen (samt Nennwert) und sonst „nicht anwendbar“ liefern.

4. **Klasse 1. § 10a Abs 4 (`p10a/abs4`), `ZustimmungSitzverlegung.lean:202`.** `eintragungZulaessig` ruft `nachAbs1` statt `erfordernis` auf: Für den nach Abs 3 befreiten AG-/GmbH-Erwerb sagt es ohne Nachweis `.nein`, während `erfordernis` `.befreit` sagt. Richtig: Nennwert-Parameter durchreichen; bei befreitem Erwerb nicht `.nein`.

5. **Klasse 1. § 14b Abs 2 (`p14b/abs2/z2`), `ErhaltungVerbesserung.lean:404`.** `pflichtumfang` prüft weder `ziel` noch die Grundpflicht: Für einen einzelnen Gegenstand ergibt es `some 1000`, `durchfuehrungspflicht` dagegen `.nichtGeregelt`. Richtig: nur dann ein Umfang, wenn die Pflicht nach `durchfuehrungspflicht` besteht.

6. **Klasse 1. § 14c Abs 4 Satz 2 (`p14c/abs4/satz2`), `Durchsetzung14c.lean:344`.** `verbinden true false false false none = .ja` ohne jede Angabe, ob überhaupt ein erhöhtes Entgelt nötig ist. „In diesem Fall“ ist der des Satzes 1 (beantragte Erhaltungsarbeit, nicht vorweg, erhöhtes Entgelt erforderlich). Richtig: diese drei Merkmale als Voraussetzung des ersten Zweigs, sonst `.offen`.

7. **Klasse 1. § 15f Abs 2 (`p15f/abs2`), `WohnungseigentumPreis.lean:284, 404`.** `anspruchMitPersonenkreis … true false = .litB` auch für die geförderte Wohnung mit aufrechter Förderung, für die `angebotDarfGelegtWerden true true false = .nein` sagt; der Befund „lit b bleibt“ ist so zu weit. Richtig: Bei aufrechter Förderung und Person außerhalb des Kreises darf das Angebot nicht gelegt werden; die Folge eines dennoch gelegten Angebots ist offen.

8. **Klasse 2. § 10a Abs 2 lit d (`p10a/abs2/litd`), `ZustimmungSitzverlegung.lean:253`.** Bei `.bautenUndAnlagen` ist der Grund immer `.nein`, auch wenn mit der Baulichkeit vermietete Wohnungen an eine nicht gemeinnützige Person gehen. Der Text stellt auf „Wohnungen und Geschäftsräume, die … übertragen werden“ ab; richtig wäre eine Eingabe dazu oder `.offen`.

9. **Klasse 1. § 14a Abs 2 Z 5 (`p14a/abs2/z5`), `ErhaltungVerbesserung.lean:279`.** `anteilZ5` verlangt `technischGeeignet` für jede Maßnahme und gibt sonst `some 0`. Im Text steht „technisch geeigneten“ nur bei den Gemeinschaftseinrichtungen, nicht bei den „Ausgestaltungen der Baulichkeit“. Richtig: Art der Maßnahme unterscheiden.

10. **Klasse 2. § 14c Abs 1 Satz 2 (`p14c/abs1/satz2`), `Durchsetzung14c.lean:117`.** `vorwegAufzutragen` lässt Posten mit `vorweg = .offen` weg; in der Nummernliste sehen sie wie „nicht vorweg“ aus. Richtig: offene Posten getrennt ausweisen.

11. **Klasse 2. § 14c Abs 2 Satz 3, `Durchsetzung14c.lean:222`.** Fremdwährung ergibt `.offen`, unangemessene Verzinsung `.nein`, obwohl beide Merkmale derselben Ermächtigung sind. Richtig: beide gleich behandeln.

12. **Klasse 4. § 14a Abs 1 Satz 2, `ErhaltungVerbesserung.lean:48, 62–69`.** RS0106158 stammt von 1996; § 14a Abs 1 und 2 wurden durch die WRN 2006 (BGBl I 124) geändert. Das steht nicht in der Spannung, und der Verweis „vor der Z 2b erging der Satz …, siehe Spannungen“ führt ins Leere. Richtig: in der Spannung die Fassung nennen und sagen, ob der Satz 2 damals schon galt (nicht geprüft).

13. **Klasse 4. § 10a Abs 1 lit d, `ZustimmungSitzverlegung.lean:40, 88–93`.** Die Lesart `vonLitDAusgenommen` gibt den Text richtig wieder. `ohneSchwelle` (schon ein Stellplatz braucht die Zustimmung, eine Wohnung erst ab vier) ist schwach begründet. Gemischte Vereinbarungen (Wohnungen und Stellplätze) sind nicht darstellbar, und dass `anzahl` Stellplätze nicht mitzählt, steht nirgends. Richtig: das dazuschreiben.

14. **Klasse 4. `Gewinnverteilung.lean:44, 182`.** Dort steht weiter „§ 10a ist … nicht modelliert“. Richtig: auf `ZustimmungSitzverlegung` verweisen.

15. **Klasse 4. `WohnungseigentumPreis.lean:30–31`.** Die Überschrift nennt „§ 8 Abs 4 bis 6“, zitiert ist nur Abs 4. Richtig: Abs 5 und 6 mitzitieren, weil `Gleichstellung` und `zeugnisbefreit` darauf beruhen.

## Werkzeuge

* `stellen --streng`: 34/34 Absätze, 79/79 Sätze, 0 Fehler, 0 Warnungen. Beide `@nicht-modelliert`-Gründe tragen (p10b/abs2 reine Anzeigepflicht, p15/abs2 Vorgabe an den Verordnungsgeber).
* `hinweise`: 0 Fehler, 0 Hinweise, 14 Rechtssatz-Zitate geprüft.
* `mutiere`: `WohnungseigentumPreis` selbst nachgerechnet (`-j 2`): 100 Mutanten, 87 gültig, 87 getötet, 0 überlebt; stimmt mit dem Modulkopf. Für die übrigen den Bericht unter `~/scratch/mut/wgg2/` gelesen. `ZustimmungSitzverlegung` 6 und `Durchsetzung14c` 2 Überlebende (`mutiere2.txt`), `ErhaltungVerbesserung` 12: Vertauschungen und Beispielwerte, begründet. `restvermoegen_mindestens` und `mrgAntragsteller` sind im Modulkopf mit Handmutant behandelt. Nichts unbehandelt.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 10a | Befunde 3, 4, 8, 13. Lit a–c, e, Abs 1a, Abs 3 (nur Abs 1), Unwirksamkeit in Ordnung; `versagung` ohne Umkehrschluss auf Zustimmung |
| 10b | in Ordnung (zwei Zustimmungen, „kann“ und „jedenfalls“) |
| 11 | in Ordnung |
| 12 | in Ordnung |
| 14a | Befunde 9, 12. Übrige Ziffern, Ausnahmen der Z 2b, 25-Jahres-Grenze (Jahrestag erfasst), Abs 3 in Ordnung |
| 14b | Befund 5. Mehrheit (mehr als die Hälfte der im Zeitpunkt der Vereinbarung vermieteten Objekte), Abs 3 in Ordnung |
| 14c | Befunde 6, 10, 11 |
| 14e, 14f | in Ordnung |
| 15 | in Ordnung |
| 15a | Befund 1 |
| 15f | Befunde 2, 7 |

## Zusatzfragen

1. **§ 10a:** Befunde 3, 4, 8, 13. Zur Spannung RS0083255 in `Gewinnverteilung`: Der Inhalt passt (lit a; Versagung bei Kaufpreis über den Einlagen; Ausnahme Nennwert); nur „nicht modelliert“ ist veraltet (Befund 14). `versagung` kennt die Nennwert-Ausnahme nicht (Befund 3).
2. **§§ 10b, 11, 12:** in Ordnung. Die Verschmelzung mit anderen Unternehmungen nach § 11 Abs 3 ist richtig nur in der negativen Richtung entschieden.
3. **§§ 14a, 14b:** Befunde 5, 9, 12. Die Abweichung vom MRG bei § 14b Abs 2 Z 1 (keine Deckung aus Reserven) stimmt mit dem WGG-Text. Die Spannung zu RS0106158 ist mit dem Rechtssatz belegt, die Fassung aber nicht behandelt.
4. **§ 14c:** Antragsberechtigte richtig (Z 1: Ziffern 1, 2a, 2b, 3, 4, 6; Z 2: 5, 5a, 7 und Verbesserungen; Z 2 des § 14a Abs 2 fehlt tatsächlich). Jahresfrist, Abs 1a („nur“), Verwalter, Abs 3 („oder“, nach Einvernehmung) und Abs 4 Satz 1 in Ordnung. Die Brücken (`antragsrecht`, `mehrheit`, `fristInnerhalbGrenze`, `zwangsverwaltungEinzustellen`, `antragAbzuweisen`) tragen. Befunde 6, 10, 11 betreffen eigene Funktionen.
5. **§§ 14e–15f:** Anteil am Preis, Personenkreis nach Wortlaut des § 8 Abs 4–6 (`imPersonenkreis`: „mehr als fünf Jahre“, Zeugnis oder Befreiung, Gleichgestellte) und Hinweis im Vertrag in Ordnung. „Offenkundig“: RS0110802 (1998) und RS0124635 (zu § 18 Abs 3b idF WRN 2002) betreffen nicht dieselbe Rechtslage, und § 18 Abs 3b entscheidet (Befund 1). Angebot bei aufrechter Förderung: Befunde 2, 7.
6. **Meldung zu `Eigentum.anspruch`:** Stimmt, aber nur für Verhältnisse, die nach Inkrafttreten der Novelle BGBl I 85/2019 abgeschlossen wurden (Befund 2).
   * `Faelle/Genossenschaftswohnung`: Vertrag ab Jänner 2010, § 15f idF 2019 gilt nicht. `berger_kauf` ist deswegen **nicht** falsch; der Satz im Paketbericht ist so zu berichtigen (Vorfassung nicht geprüft). `gruber_kein_anspruch` bleibt richtig.
   * Unvollständig für neue Verträge: `Eigentum.anspruch_beispiele` und das Beispiel zu Bauberechtigten (lit a/b ohne Personenkreis), der Modulkopf („Drei Voraussetzungen, die alle erfüllt sein müssen“), `site/befunde.md` (Absatz „Kaufen kann man die Genossenschaftswohnung …“), `Fragen/Genossenschaftswohnung.frage_nach_30_jahren` (lit b, § 15f Abs 2). `litA_verlangt_alles` bleibt als notwendige Bedingung wahr.
   * **Vorschlag:** `anspruch` um Vertragszeitpunkt (nach Inkrafttreten: ja/nein) und Personenkreis (`Wertung`) ergänzen, ohne Vorgabewerte; `imPersonenkreis` nach `Eigentum` ziehen; § 15f und die Übergangsbestimmung zitieren, Stand-Eintrag ergänzen; im Fall das Vertragsdatum als Grund nennen; Befunde-Text ergänzen.
   * **Dabei aufgefallen (außerhalb des Pakets, dringlicher):** Dieselbe Übergangsbestimmung wendet § 15e Abs 1 idF 2019 auf damals aufrechte Verträge nur insoweit an, als ein Antrag nach dem 15. bis zum 20. Jahr möglich ist. `frage_antrag_im_achten_jahr` („seit acht Jahren“, also Vertrag von 2018; Antwort „Ja“) und „ab dem sechsten Vertragsjahr“ in `site/befunde.md` gelten daher für Altverträge nicht. Eigene Berichtigung von `Eigentum` nötig.
7. **Häufige Fehler:** Umkehrschluss/Regel auf nicht genannte Fälle: Befunde 2, 3, 9; `nein` statt offen: 8, 10, 11; zwei Antworten auf dieselbe Frage: 4, 5, 7. Keine Wertung als `Bool` mit Schaden gefunden (`anordnungNichtBefolgt`, `preisAngemessen` in `Eigentum` sind Tatsachen bzw. Altbestand); kein „insbesondere“ als notwendige Voraussetzung.

## Eigene Mutanten

Keine. Stattdessen `#eval`-Probe zu den Befunden 1 und 3–7 (`~/scratch/mut/wgg2-review/Probe.lean`), alle bestätigt.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Vorfassungen von § 15e und § 15f, Wortlaut von § 14a vor der WRN 2006, Inkrafttretensdatum der Novelle 2019.
* Übergangsrecht zu den übrigen Paragraphen des Pakets.
* RS0118949 nur am Rechtssatztext; die nicht übernommenen Rechtssätze nicht gelesen. VwGH/VfGH nicht.
* Kein Gate, kein Vollbau, keine Negativkontrollen.

Keine Rechtsauskunft. Siehe README.

## Behebung

Commit 1 (Paket 2), Pfade wie oben. Alle 15 Befunde am Normtext nachgeprüft und behoben.

1. § 18 Abs 3b ist der Maßstab (`offenkundigUnangemessen` ohne Lesart, `massstab18_beispiele`); Spannung, `LesartOffenkundig`, `nachEklatanz` entfernt; RS0124635 als Bestätigung, RS0110802 als Hinweis.
2. Vertragsdatum als Eingabe, § 39 Abs 37 Satz 2 zitiert (in Commit 2 auf `Eigentum` umgestellt).
3. `versagung` prüft zuerst `erfordernis` (mit Nennwert), sonst `nichtAnwendbar`; `ohne_erfordernis_nie_untersagt`, `untersagung_nur_bei_erfordernis`.
4. `eintragungZulaessig` ruft `erfordernis`.
5. `pflichtumfang` verlangt `durchfuehrungspflicht = durchzufuehren`.
6. `verbinden` verlangt nicht vorweg aufzutragende Erhaltungsarbeit und erhöhtes Entgelt, sonst offen.
7. Gesperrtes Angebot bei aufrechter Förderung: Folge offen (`Eigentum.anspruch`, lit b).
8. `grundD` bei Bauten und Anlagen: Eingabe `mitBautenWohnungenUebertragen`.
9. `Energieart`: technische Eignung nur bei Gemeinschaftseinrichtungen.
10. `vorwegAufzutragen` weist offene Nummern getrennt aus.
11. `verwalterBefugt`: fremde Währung und unangemessene Verzinsung beide offen.
12. Fassung genannt: Am 30. September 2006 lautete § 14a Abs 1 Satz 2 „Im übrigen bleibt § 1096 ABGB unberührt.“ (`NOR40008344`); das Abdingungsverbot gab es nicht.
13. Lesart `ohneSchwelle`, gemischte Vereinbarungen und Zählung von Stellplätzen beschrieben.
14. `Gewinnverteilung` verweist auf `ZustimmungSitzverlegung`.
15. § 8 Abs 5 und 6 mitzitiert.

Übergangsrecht: § 39 Abs 36 Satz 2 (§ 10a), Abs 25 (§ 14a), Abs 31 lit a (§§ 14e, 14f), Abs 30 und 21 in den Modulköpfen genannt; § 40 enthält keine Übergangsregel für diese Paragraphen.

Commit 2 (Teil B, Antwort 6): `WGG/Eigentum` beachtet § 39 Abs 37 Satz 1 bis 3 (Inkrafttreten 1. August 2019; Vorfassungen `NOR40026144`, `NOR40080557`, `NOR40080558` gelesen), Personenkreis nach `Eigentum` gezogen, Fall, Fragen, `site/befunde.md`, `CORRECTIONS.md`, Stand nachgeführt.
