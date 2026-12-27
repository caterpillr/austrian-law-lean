# Review K-FLG: Teilung, Agrargemeinschaft, Regelung und Fragen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten, unabhängige Gegenprüfung nach
`.agents/skills/semantische-pruefung/SKILL.md`.

Gegenstand: `AustrianLawLean/KtnFLG/{Teilung,Agrargemeinschaft,Regelung}.lean` und
`AustrianLawLean/Fragen/FlurTeilungKtn.lean`. Zuerst wurden Gesetzestext, Fragentexte und Signaturen gelesen, dann die
Rümpfe. Die Gegenbeispiele zu K1-1, K1-2, K2-3 und K3-1 sind mit `#eval` nachgerechnet, die übrigen am Code gelesen. Ein
ganzer Build und das Gate liefen in diesem Review nicht.

## Befunde

### Klasse 1 (falsches Ergebnis)

**K1-1. `Teilung.einstellung`: Teilung im Einvernehmen wird eingestellt, obwohl sie zulässig ist.**
§ 83 Abs 2: einzustellen, wenn „die Teilung wegen Nichtvorliegens oder des Wegfalls einer der Voraussetzungen des § 52
Abs. 3 unzulässig ist“. Nach § 52 Abs 3 („sofern Abs. 3a nicht anderes bestimmt“) und Abs 3a ist eine Teilung im
Einvernehmen ohne diese Voraussetzungen zulässig; § 82 Abs 1 lässt das Übereinkommen nach Abs 3a genehmigen. Die
Funktion liest nur „Voraussetzung fehlt“, nicht „deshalb unzulässig“.
Gegenbeispiel: `einstellung false .nein .nein .ja = .ja`, während `teilungZulaessig ⟨.nein, .nein, .nein⟩ true .nein = .ja`.
Vorschlag: statt `voraussetzung52` das Ergebnis von `teilungZulaessig` (oder Übereinkommen und Widerspruch) eingeben;
Satz dazu, dass das Einvernehmen die Einstellung aus diesem Grund ausschließt.

**K1-2. `Agrargemeinschaft.beschwerderecht`: einzelnes Mitglied als Antragsteller bei Körperschaft.**
§ 95 Abs 2: gegen die Ablehnung steht die Beschwerde „nur dem nach Abs. 1 berechtigten Antragsteller“ offen. Bei
körperschaftlicher Einrichtung ist das nach Abs 1 nur der Obmann mit Beschluss.
Gegenbeispiel: `beschwerderecht 20261227 true .ablehnung .antragsteller = some true`, während
`antragsberechtigt 20261227 true .antragsteller = some false`.
Vorschlag: `.ablehnung, .antragsteller => some (!koerperschaftlich)` und ein Satz, der beide Funktionen verbindet.

### Klasse 2 (irreführend)

**K2-1. Frage 1 und der Befund in `Agrargemeinschaft` sagen „kein Beschluss nötig“.** § 49 Abs 4 verlangt für lit a und b
keinen Beschluss als Bewilligungsvoraussetzung. Ob die Agrargemeinschaft für den eigenen Erwerb (lit b) nach ihrer Satzung
einen Beschluss braucht (§ 93 Abs 2 lit f und g), sagt das nicht. Die Antwort beginnt mit „Nein“, der Befund sagt
„braucht es keinen Beschluss der Vollversammlung“.
Vorschlag: „§ 49 Abs 4 verlangt dafür keinen Beschluss als Voraussetzung der Bewilligung; was die Satzung für den Erwerb
verlangt, ist nicht geprüft.“

**K2-2. Kopf von `Teilung`: Stichtag der §§ 55 und 56.** „die Funktionen dazu geben vor dem 1. Jänner 2014 `none`“ stimmt
nur für `antragHauptteilungGenuegt`. `beschwerdeHauptteilungWirksam` hat keinen Stichtag und antwortet für jede Zeit,
obwohl die frühere Fassung des § 56 nicht verglichen ist. Vorschlag: Stichtag ergänzen oder den Satz berichtigen.

**K2-3. § 93 Abs 4 Satz 1: Bezugsgröße der einfachen Mehrheit ist eine nicht ausgewiesene Lesart.** Der Text sagt „die
Mehrheit der Stimmen, die nach dem Verhältnis der Anteile … zu zählen sind“. `beschlussOhneKoerperschaft` rechnet gegen
alle Anteile: `beschlussOhneKoerperschaft false false 100 40 = some false`, auch wenn nur 30 dagegen stimmen und 30 sich
nicht äußern. Nach der Lesart „Mehrheit der abgegebenen Stimmen“ wäre das angenommen. Vorschlag: Lesart nennen oder die
abgegebenen Stimmen als Eingabe und bei Abweichung offen.

**K2-4. `antragHauptteilungGenuegt .partei` gilt auch für die Ortsgemeinde ohne Gemeindebeschluss.** § 55 Abs 3 Satz 4
verlangt den Beschluss. Die Lücke steht im Docstring, das Ergebnis lautet trotzdem `some true` (AGENTS.md: jede
Voraussetzung ist Eingabe oder das Ergebnis bleibt offen). Vorschlag: eigener Antragsteller `ortsgemeinde` mit Eingabe
zum Beschluss.

### Klasse 3 (klein)

* **K3-1.** `abfindungOrtsgemeinde` rundet die Untergrenze ab: `abfindungOrtsgemeinde true true 0 10004 = some 2000`, ein
  Fünftel sind 2000,8 Cent. „mindestens“ verlangt Aufrunden; `ortsgemeinde_mindestens_fuenftel` beweist nur `w / 5 ≤ x`.
* **K3-2.** § 59 Abs 1: Der letzte Satz (größerer Anspruch aus besonderem Rechtstitel) fehlt unter „Nicht modelliert“; dass
  `nutzung` die eigene Berechtigung nicht enthalten darf (vorletzter Satz), steht nicht am Parameter.
* **K3-3.** Frage 9 und „Lesarten“ zu § 91: „nur den Wald oder gar nichts“ lässt die wörtlichste Lesart aus, dass wegen des
  „oder“ der Verzicht alles betrifft. Das Ergebnis `offen` ist richtig, die Begründung sollte „alles“ nennen.
* **K3-4.** Frage 8 sagt nicht, dass es keinen Forstbesitz gibt; mit kleinem Wald wäre die Antwort des Modells `offen`.
* **K3-5.** Frage 2 sagt nicht, dass das Anteilsrecht an eine Liegenschaft gebunden ist; für walzende Anteile gilt
  § 49 Abs 6 (Genehmigung, kein Beschluss nach Abs 4).
* **K3-6.** `absonderungBewilligbar`: Der Antrag des Eigentümers oder Erwerbers (§ 49 Abs 4) ist weder Eingabe noch
  ausgewiesene Annahme.
* **K3-7.** Befund in `Teilung` („seither muss sie zusätzlich …“) nennt die Ausnahme des Abs 3a nicht.
* **K3-8.** `teilungZulaessigAm` wendet den alten Text auch für Tage vor der Stammfassung (1979) an; andere Funktionen
  des Gesetzes geben dort `none`. `einstellung` hat keinen Stichtag, und frühere Fassungen des § 83 sind laut Kopf nicht
  als verglichen ausgewiesen.
* **K3-9.** `durchschnittNutzung`: Weniger als zehn Werte heißt nicht, dass „die Nachweise fehlen“; der Text fragt, ob sie
  „zu einem Durchschnitt genügen“. `none` ist richtig, der Docstring sagt mehr.
* **K3-10.** `gegenleistung_zwanzigfach_monoton` entfaltet nur die Definition und steht als Schlüsselsatz in der
  Modultabelle (AGENTS.md, Namen und Schlüsselsätze).
* **K3-11.** `beschwerderecht .genehmigung .antragsteller = some false`, `.genehmigung .gemeinschaft = none`: Beide Fälle
  nennt der Absatz nicht; sie sollten gleich behandelt werden.

## Ohne Abweichung

§ 52 Abs 3 und 3a samt Altfassung (31. 8. und 1. 9. 2013), § 55 Abs 3 Drittel, § 56 beide Mehrheiten, § 75, § 49 Abs 4
Beschlussmehrheit, Abs 5 und Abs 9, § 51 Abs 1a und 3, § 93 Abs 1 und Zweidrittel, § 95 Abs 1, § 85 Abs 3 und 6, § 91
Grenzwerte, § 73 Abs 4a, § 43 Abs 2, § 44. Die Lesart „Beschluss nur bei lit c“ deckt VwGH 2009/07/0101. Die Fragen 3 bis 7
und 10 stimmen mit dem Text überein. Die Wortlautzitate der drei Modulköpfe finden sich im abgerufenen Text (abweichend
nur zwei hervorgehobene Einzelwörter, keine Zitate eines Satzes). Keine Doppelung mit `KtnFLG.{Wirkungen,Verfahren,
Abfindung}` gefunden (§ 50 und § 66 liegen in `Wirkungen`).

## Prüfblatt: selbst nachgelesen

* § 82 (nicht geführt): Sonderteilung durch Übereinkommen nach § 52 Abs 3a; trägt K1-1.
* § 101 („keine Wirkung“): Erklärungen und Vergleiche ohne Zustimmung Dritter, Rechtsnachfolge. Bestätigt.
* § 100 (nicht geführt): Parteien sind die in §§ 7, 55 Abs 2, 65 Abs 2 und 85 Abs 1 Genannten. Keine Abweichung.

## Rechtsprechungssuche (27. 12. 2026, VwGH, nur Rechtssätze)

Laut Prüfblatt der Autorin oder des Autors: Normabfragen `K-FLG §43/49/50/51/52/55/66/73/85/91/93/95` ohne Treffer;
Volltextsuchen zu Absonderung (2009/07/0101, 2003/07/0005), Einzelteilung, Verwaltungssatzungen (Ra 2017/07/0083) und
Haus- und Gutsbedarf (ohne Treffer).

Im Review wiederholt: „Kärnten UND Absonderung UND Anteilsrecht“ (3 Treffer: 2009/07/0101, zweimal 2003/07/0005; deckt die
Angaben im Kopf), „Flurverfassung UND Verwaltungssatzungen UND Kärnten“ (4 Treffer, Ra 2017/07/0083 wie angegeben),
„Kärnten UND Regulierungsplan UND Abänderung UND Obmann“ (ohne Treffer). Zu 2003/07/0005 gibt es zusätzlich den Rechtssatz
X02 (kein Beschluss der Vollversammlung bei Teilung nach § 49 Abs 7); der heutige Abs 7 Satz 3
verlangt in einem Teil dieser Fälle einen Beschluss, der Rechtssatz sollte daher nicht ohne Weiteres übernommen werden.

## Erledigung

| Befund | Erledigt |
|---|---|
| K1-1 | `Teilung.einstellung` prüft die Unzulässigkeit über `teilungZulaessig` (mit Abs 3a); Satz `einvernehmen_keine_einstellung`. |
| K1-2 | `Agrargemeinschaft.beschwerderecht`: Ablehnung für den Antragsteller nur ohne Körperschaft; Satz `ablehnung_nur_berechtigter`. |
| K2-1 | Frage, Befund: nur § 49 Abs 4 verlangt keinen Beschluss; Satzung nicht geprüft. |
| K2-2 | `beschwerdeHauptteilungWirksam` hat einen Stichtag und gibt vor 2014 `none`. |
| K2-3 | `beschlussOhneKoerperschaft` nimmt Gegenstimmen; ohne absolute Mehrheit, aber mit mehr Ja als Nein `offen`; Lesart genannt. |
| K2-4 | Antragsteller `ortsgemeinde` mit Gemeindebeschluss. |
| K3-1, K3-2 | Fünftel aufgerundet; eigene Berechtigung am Parameter; letzter Satz unter „Nicht modelliert“. |
| K3-3 bis K3-5 | Fragen und Lesart ergänzt. |
| K3-6 | Antrag als Annahme genannt. |
| K3-7 | Befund nennt Abs 3a. |
| K3-8 | `teilungZulaessigAm` vor 1979 `offen`; `einstellung` mit Stichtag. |
| K3-9, K3-10 | Docstring gekürzt; Satz als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| K3-11 | Beide nicht genannten Fälle `none`. |

**Nachtrag nach dem Review:** Die Funktionen zu § 73 Abs 2 und Abs 4a, § 75 und § 85 haben nun einen Stichtag und geben vor dem 1. Jänner 2014 `none`, weil noch frühere Fassungen nicht verglichen sind. Diese Änderung wurde nicht nachgeprüft.
