# Review MarkSchG Paket 3 (§§ 51–61a), Merge-Commit 9ac58cbad

**Befunde: K1: 3 · K2: 10 · K3: 3 · K4: 5.**
Vor dem PR beheben: K1-1 bis K1-3, K2-1 bis K2-10, K3-1, K3-2, K4-1, K4-2. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

**K1-1 Klage auf Rechnungslegung hält die Geldklage ewig offen.** `MarkSchG/Durchsetzung.lean`, `geldklageRechtzeitig`: in `oder (am klage) (und (am r) fortgesetzt)` hängt das zweite Glied nicht vom Klagstag ab. Mit `rechnungslegungsklage := some ⟨2029,3,5⟩`, `fortgesetzt := .ja` ist auch eine Geldklage im Jahr 2060 (mehr als 30 Jahre nach der Handlung) `some .ja`. § 154 Satz 2 PatG sagt „unterbrochen“, § 1497 ABGB „wenn … die Klage gehörig fortgesetzt wird“: eine Unterbrechung endet. Vorschlag: `.ja` nur bis zum Ende des Rechnungslegungsverfahrens (Eingabe), danach `.offen` (oder neue Frist, nur mit Beleg); Beispiel mit spätem Tag. Auch `frage_wie_lange_geld` („hält die Frist auch für das Geld offen“) begrenzen.

**K1-2 Mitarbeiter schuldet Auskunft, obwohl § 54 Abs 2 sie nur dem Inhaber auferlegt.** `Ansprueche.lean`, `auskunft`: `.verletzer` ergibt `besteht`, ohne § 54 Abs 2. Normtext: „so trifft die Pflicht zur Zahlung des Entgelts (§ 53 Abs. 1), zur Rechnungslegung (§ 55) und zur Auskunft (§ 55a) nur den Inhaber des Unternehmens, es sei denn …“. `pflichtenNach54` sagt für denselben Fall beim Mitarbeiter `ausgeschlossen`: zwei Funktionen, zwei Antworten. Vorschlag: `auskunft` um das Ergebnis aus `pflichtenNach54` erweitern.

**K1-3 Einstweilige Verfügung: gerechtfertigte Nichtbenutzung zählt nicht.** `Durchsetzung.lean`, `verfuegungNachAbs1`: Eingabe `benutzungGlaubhaft`; „nein“ ergibt `ausgeschlossen`. § 56 Abs 1 Satz 2 verlangt Glaubhaftmachung, „dass der Verfallsgrund des § 33a … nicht vorliegt“; § 33a Abs 1 kennt „es sei denn, dass der Markeninhaber die Nichtbenutzung rechtfertigen kann“ (dazu Abs 2). Wer berechtigte Gründe glaubhaft macht, wird falsch abgewiesen. Vorschlag: Eingabe „Nichtvorliegen des Verfallsgrunds glaubhaft“ (Benutzung oder Rechtfertigung), Docstring nachziehen.

## K2

**K2-1 Unterlassung bei andauerndem Eingriff: Rechtsprechung übergangen.** `unterlassungRechtzeitig` gibt `offen`. RS0071360 (OGH 4Ob317/85, zu § 154 PatG): „Der Unterlassungsanspruch bleibt jedoch - analog § 20 Abs 2 UWG - auch nach Ablauf der Verjährungsfrist gewahrt, solange ein gesetzwidriger Zustand fortbesteht.“ RS0119308 stellt die Marke dem Patent ausdrücklich gleich. Vorschlag: `.ja`, RS zitieren, als Analogie aus dem Patentrecht kennzeichnen. Derzeit ist die Antwort sogar innerhalb der drei Jahre `offen`.

**K2-2 Dreißig Jahre ohne Rücksicht auf den Gegner.** RS0034393: „Die dreißigjährige Frist des § 1489 ABGB gilt nur gegenüber dem Verbrecher selbst, nicht aber gegen Dritte.“ Ausnahme RS0133754 (Straftat eines Organs, juristische Person). `geldklageRechtzeitig` mit `vorsatzstraftat` sagt auch für die Klage gegen den Inhaber nach § 54 Abs 3 `.ja`; Spannung im Kopf und Fristenzeile („bei gewerbsmäßiger Straftat bis 30 Jahre“) nennen die Grenze nicht. Vorschlag: Eingabe „Beklagter ist selbst Täter“, sonst `offen`; Text ergänzen.

**K2-3 Feststellungsantrag fehlt als Unterbrechung.** § 154 Satz 2 PatG: „auch durch die Klage auf Rechnungslegung oder einen Feststellungsantrag (§ 163)“. Das Modell kennt nur die Klage und gibt sonst `nein`; Kopf und `@key` schweigen. Ob es im Markenrecht ein Gegenstück zu § 163 gibt, ist unsicher; dann Eingabe oder `offen`.

**K2-4 Privatanklage: `ja` aus notwendiger Bedingung.** `Strafen.lean`, `verfolgung true = .besteht`. § 60a Abs 1 („nur auf Verlangen“) ist nur notwendig; § 71 Abs 4 Satz 2 StPO: „Zur Anklage nicht berechtigt ist, wer ausdrücklich darauf verzichtet oder … verziehen hat.“ Vorschlag: `true` ergibt nicht `besteht`; `frage_ist_markenverletzung_strafbar` mitziehen.

**K2-5 `juengererInhaberGegenAeltere` lädt zum Fehlschluss ein.** Docstring: „Ergebnis eines der Einwände“. § 56b Abs 4 gilt nur „Im Fall der Abs. 2 bis 3“, § 58 Abs 2 nur „Im Fall des Abs. 1“. Mit dem Ergebnis von `einwandAus56b` (Abs 1) oder `verwirktGegenUnionsmarke` (§ 58 Abs 3) kommt falsch `ausgeschlossen`. Vorschlag: Grund als Typ (§ 56b Abs 2, Abs 3, § 58 Abs 1).

**K2-6 `organStrafbar` widerspricht `leiterStrafbar`.** `organStrafbar true true .ja = .ja` ohne Verletzung im Betrieb; „schuldhaft“ umfasst Fahrlässigkeit, Abs 3 wird aber mit Vorsatz gerechnet. § 60 Abs 4: „wenn sie sich einer solchen Unterlassung schuldig gemacht haben“. Außerdem `.nein` für Nicht-Organe, die als „Leiter“ (Abs 3) strafbar sein können. Vorschlag: auf `leiterStrafbar` aufbauen; „nicht nach Abs 4“ als eigener Ausgang.

**K2-7 Ersatz aus bloß notwendigen Bedingungen.** `immaterielleEntschaedigung`: keine Eingabe, ob es Nachteile ohne Vermögensschaden gibt (§ 53 Abs 4 „die er … erlitten hat“). `zuwiderhandlungsErsatz`: `besteht` allein aus Verschulden, ohne Zuwiderhandlung, Schaden und (Abs 4) besondere Umstände.

**K2-8 Vertretervollmacht.** `vollmachtAufgehoben .tod = .nein` für jede Vollmacht; § 61 Abs 6 Satz 2 („Sie“) betrifft nur die nach Abs 5 (Rechtsanwalt, Patentanwalt, Notar). `befugt .patentanwalt .rechtsmittel = .ja` übergeht „und – soweit er gesetzlich dazu befugt ist – vor den Rechtsmittelinstanzen“.

**K2-9 § 52 Abs 3 Satz 1 trägt `@key`, wird aber nicht gerechnet.** Die Bezeichnung der Teile im Urteil hängt nicht an Möglichkeit oder Vorauszahlung; `teileAusnehmen .ja .ja false = .nichtAusDieser`. Eigene Funktion bauen oder `@key` streichen.

**K2-10 `alleinBefugt` gibt die Eingabe zurück.** `alleinBefugt n b = b` für `n ≥ 1`, trägt `@key`. Durch einen Satz belegen oder als nicht modelliert führen.

## K3

**K3-1 Rechnungslegungsanspruch fehlt.** § 55 mit § 151 Satz 1 PatG („Der Verletzer ist dem Verletzten zur Rechnungslegung und dazu verpflichtet …“) ist der Hauptanspruch; gerechnet sind nur die Prüfkosten und die Zuordnung nach § 54 Abs 2. Modultitel, Fristenzeile und RS0067054 sprechen davon; unter „Nicht modelliert“ steht nichts. Dabei RS0124707 (Mitarbeiter) rechnen oder benennen.

**K3-2 Zoll: Kleinsendungen und Schweigen fehlen.** Der Kopf nennt nur Art 23 VO 608/2013. Gerade Privatpakete fallen unter Art 26 (Kleinsendungen), und § 3 PPG 2020: ohne Zustimmung und ohne fristgerechten Widerspruch „gilt dies als Einverständnis zur Vernichtung der Waren“. Mindestens unter „Nicht modelliert“; besser eine Zeile auf „Fristen“ (10 Arbeitstage).

**K3-3 Nur teilweise gerechnete Ansprüche.** § 52 Abs 6: nur die Höhe der Entschädigung, nicht das Verlangen auf Überlassung. § 59 Abs 1: keine Eingabe, dass die Kundgebung, auf die sich der Titel bezieht, im Druckwerk erscheint.

## K4

**K4-1** `Vertreter.lean`, Geltung: „EWR und Schweiz … seit 1. Jänner 2014“ ist falsch. Die Fassung zum 1. Juni 2018 (`NOR40152733`) verlangt Wohnsitz oder Niederlassung „im Inland“; die heutige gilt für Abs 1 Satz 1 und Abs 4 seit 14. Jänner 2019 (§ 81c Abs 1).

**K4-2** `Verletzung.lean`: Die Zeile „Keine Rechtsauskunft. Siehe README.“ ist aus dem Modulkopf verschwunden.

**K4-3** `verfuegungOhne381`, Docstring „§ 381 EO bleibt“: Geldforderungen sichert § 379 EO, nicht § 381.

**K4-4** Fragen:
- Abmahnung: nennt weder „nur im geschäftlichen Verkehr“ noch, dass Abmahnkosten nicht behandelt sind.
- Fälschung: verschweigt Schadenersatz oder Gewinnherausgabe bei Fahrlässigkeit; liest sich für kleine Betriebe als Entwarnung.
- Wie lange: ohne die 30 Jahre bei Unkenntnis (§ 1489 Satz 2) und ohne „nur gegen den Täter“.
- Geduldet: beginnt mit „Nein, wenn …“ auf eine offene Frage; besser „Das hängt davon ab“.

**K4-5** Die Spannung zu § 56b Abs 2 nennt nicht, dass § 30 Abs 1 im Wortlaut fehlt, das Modell ihn aber mitrechnet (Art 18 Abs 1 RL 2015/2436 stützt die Lesart; dort belegen). `Schutz.kannSichWidersetzen` sagt bei 60 Monaten „verwirkt“, `verwirkung` am fünften Jahrestag `offen`; der neue Docstring-Verweis sollte das nennen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| unterlassungNach30a | § 51 Abs 2 | stimmt |
| vernichtung | § 52 Abs 2, 5 S 1 | stimmt (mit RS0118283) |
| markeEntfernenGenuegt | § 52 Abs 5 S 2 | stimmt |
| teileAusnehmen | § 52 Abs 3 | K2-9 |
| vernichtungStattUnbrauchbarmachung | § 52 Abs 4 | stimmt |
| entschaedigungZulaessig | § 52 Abs 6 | K3-3 |
| immaterielleEntschaedigung | § 53 Abs 4 | K2-7 |
| vonEinemVerlangbar | § 53 Abs 5 | stimmt |
| Tat54.unterlassung, beseitigung | § 54 Abs 1 | stimmt (17Ob9/09m trägt „Privatgeschäft ohne Billigung“) |
| pflichtenNach54, inhaberHaftetNach53 | § 54 Abs 2, 3 | stimmt |
| pruefkostenTraegtVerletzer | § 151 S 2 PatG | stimmt; K3-1 |
| oeffentlichkeitAusschluss, urteilsveroeffentlichung, inhaltsantragRechtzeitig | §§ 119, 149 PatG | stimmt |
| auskunft, verpflichtet, auskunftUmfasst | § 55a | stimmt bis auf K1-2 |
| geldklageRechtzeitig | § 154 PatG | K1-1, K2-2, K2-3 |
| unterlassungRechtzeitig | analog | K2-1 |
| verfuegungOhne381, ohneAnhoerung, handelsgerichtWien | § 56 Abs 1–4, § 56a | stimmt; K4-3 |
| verfuegungNachAbs1 | § 56 Abs 1 S 2 | K1-3 |
| einwandAus56b, juengereMarkeNachAbs2, juengereUnionsmarke | § 56b Abs 1–3 | stimmt (Teilwaren nur je Aufruf); K4-5 |
| juengererInhaberGegenAeltere | §§ 56b Abs 4, 58 Abs 2 | K2-5 |
| gerichtGebunden | § 57 | stimmt |
| verwirkung, verwirktGegenUnionsmarke | § 58 | stimmt (Art 61 UMV, Art 9 RL gelesen) |
| gebotAnVerlagZulaessig / zuwiderhandlungsErsatz | § 59 | K3-3 / K2-7 |
| Tat.strafbar, hoechststrafe, verjaehrung | § 60 Abs 1, 2, 5; §§ 57, 70 StGB | stimmt (1 und 5 Jahre; die Verlängerungen nach § 58 StGB stehen nicht unter „Nicht modelliert“) |
| leiterStrafbar / organStrafbar | § 60 Abs 3 / 4 | stimmt / K2-6 |
| verfolgung / straflandesgerichtWien | § 60a | K2-4 / stimmt |
| verwaltungsstrafe | § 60c | stimmt |
| sitzGenuegt, nachweisGenuegt, handlungWirksamkeit, vertreterNoetig | § 61 Abs 1–4 | stimmt |
| alleinBefugt / befugt, vollmachtAufgehoben | § 61 | K2-10 / K2-8 |
| fiktiveOrte | § 61a | stimmt |

## Weiteres

- `@nicht-modelliert` (§ 52 Abs 1, § 55, § 60a Abs 3, § 60b): Die Gründe tragen; beim § 55 fehlt § 151 Satz 1 PatG (K3-1).
- Bestehende Module: Die entfernten Vermerke sind durch Funktionen ersetzt; verloren ging nur die Zeile aus K4-2.
- Die wörtlichen Rechtssätze mit »…« in den Modulköpfen stimmen mit dem gespeicherten Material überein. `tools/stellen.py --streng` (vier Module): 0 Fehler; `tools/zitate.py --offline` und `verify/kernlogik.py`: keine Meldung zum Paket. `tools/vorpruefung.py`: die vier bekannten Hinweise.
- § 9-Verordnungen: RIS Bundesrecht, Fassung 31. 12. 2026, sechs Suchformen („§ 9 des Markenschutzgesetzes“, „Markenpflicht“, „mit einer eingetragenen Marke“ u. a.): keine Verordnung gefunden, zum Thema nur § 9 MSchG selbst. Das gehört in den Kopf oder Bericht.
- Doppelung mit `Eintragung.lean`: keine (§ 6 Abs 3 mit 218 € ist eine andere Strafe).
- § 71 StPO: Die Aussage, dass es für Markenverletzungen keine eigene Sechs-Wochen-Frist gibt, stimmt.

## Fehlende Fragen (höchstens drei)

1. „Der Zoll hält mein Paket wegen Fälschungsverdacht zurück. Was passiert, wenn ich nicht antworte?“
2. „Ist es eine Markenverletzung, wenn ich privat etwas verkaufe?“ (geschäftlicher Verkehr)
3. „Muss ich die Kosten der Abmahnung zahlen?“ (im MSchG nicht geregelt: offen)

## Nicht geprüft

Bau, Mutation, `alle.sh`. Richtlinie 2004/48/EG. Art 64 UMV nur Abs 2, Art 60 nur Abs 1 und Anfang von Abs 2. PatG § 150. Übergangsrecht nur für die einschlägigen Absätze (§§ 77, 77c, 77f, 81, 81a, 81c). RS0071360, RS0034393, RS0133754 nur als Rechtssatz, nicht die Entscheidungstexte; 4Ob143/04i und 17Ob9/09m nur in den einschlägigen Teilen; 4Ob210/03s, 4Ob170/15a, 13Os39/06v nicht neu gelesen.
