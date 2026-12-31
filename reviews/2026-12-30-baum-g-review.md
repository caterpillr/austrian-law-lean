# Review baum-g (Thema G „Pflege und Vorsorge“), 30. Dezember 2026

Stand: Commit `53610cef0` gegen `origin/main`, vier Seiten, 18 Bilder. Geprüft gegen den Normtext, den der Autor geholt hat (RIS, Fassung 29. Dezember 2026), und eigene Abrufe vom 30. Dezember 2026 (AVRAG § 1, BPGG § 21h, ABGB § 1503, AußStrG §§ 127 und 128, EinstV § 8). Am Code, an den Seiten und an den Bildern nichts geändert. Kein Bau, kein Gate.

**Ergebnis: 7 × K1, 16 × K2, 9 × K3. So sollte der Branch nicht veröffentlicht werden.** Die schweren Fehler liegen in Weichen und Sätzen der Seiten, die die Vergleichssätze nicht prüfen.

Abkürzungen: PG = `BPGG/DiagrammPflegegeld.lean`, VT = `ABGB/DiagrammVertretung.lean`, FH = `HeimAufG/DiagrammFreiheit.lean`, AP = `AVRAG/DiagrammAngehoerigePflege.lean`; Bilder unter `site/dot/`.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Heim: Wer schon einen Beschluss hat, erfährt nichts vom Rekurs
`freiheit-heim`, Frage „end“ und Kasten „h-antrag“.
**Dort:** Beschränkung nicht beendet → „Antrag beim Bezirksgericht. Es kommt binnen 7 Tagen ins Haus.“ Ob das Gericht schon entschieden hat, fragt das Bild nicht.
**Norm:** § 16 Abs 1 HeimAufG: „Gegen den Beschluss, mit dem eine Freiheitsbeschränkung für zulässig erklärt wird, können der Bewohner, sein Vertreter und seine Vertrauensperson innerhalb von 14 Tagen ab Zustellung Rekurs erheben.“ (NOR40116536)
**Schaden:** Die Tochter ist Vertrauensperson und hat den Beschluss „zulässig“ bekommen. Die Beschränkung dauert an. Das Bild schickt sie zu einem neuen Antrag. Die Rekursfrist läuft ab. Die Seite nennt den Rekurs, das Bild nicht.
**Vorschlag:** Vor „h-antrag“ fragen: „Hat das Gericht die Beschränkung schon für zulässig erklärt?“ ja → „Rekurs binnen 14 Tagen ab Zustellung. Sofort zur Bewohnervertretung.“

### K1-2 Umzug: „Vertretung darf entscheiden“, auch wenn die Person Nein zeigt
`vertretung-umzug`, Kästen „u-vert“, „u-ger“, „u-vorl“; `ErwachsenenschutzBehandlung.wohnort`.
**Dort:** Kein Ast fragt, ob die Person den Umzug ablehnt.
**Norm:** § 250 Abs 2 ABGB: „Gibt die vertretene Person zu erkennen, dass sie die geplante Vertretungshandlung ablehnt, so hat diese bei sonstiger Rechtsunwirksamkeit zu unterbleiben, es sei denn, das Wohl der vertretenen Person wäre sonst erheblich gefährdet.“ (NOR40193056). § 257 ist Personensorge, § 250 gilt dafür.
**Modellfehler:** `wohnort` bekommt eine `Behandlung` mit dem Feld `lehntAb` und liest es nicht. `vertretung_wohnort_wie_modell` kann das deshalb nicht finden.
**Schaden:** Die Mutter will nicht ins Heim. Der Sohn hat Vorsorgevollmacht und liest „Vertretung darf entscheiden. Person vorher anhören.“ Sie wird gegen ihren Willen verlegt.
**Vorschlag:** Nach „noetig“ fragen: „Zeigt die Person, dass sie nicht umziehen will?“ ja oder weiß nicht → „Dann nicht, außer ihr Wohl ist sonst erheblich gefährdet. Vorher Gericht oder Erwachsenenschutzverein.“ Modell um `lehntAb` und `wohlErheblichGefaehrdet` ergänzen.

### K1-3 Sterbendes Kind: höchstens sechs statt neun Monate
`angehoerige-art`, Reihenfolge „sterbe“ vor „kind“; Kasten „a-hospiz“ (AP `artBaum`).
**Norm:** § 14b AVRAG: „§ 14a ist auch bei der Begleitung von schwersterkrankten Kindern … anzuwenden. Abweichend von § 14a Abs. 1 kann die Maßnahme zunächst für einen bestimmten, fünf Monate nicht übersteigenden Zeitraum verlangt werden; … die Gesamtdauer … neun Monate“ (NOR40255843).
**Schaden:** Eltern eines sterbenden Kindes bejahen „Wollen Sie einen sterbenden Menschen begleiten?“ und lesen „Höchstens 3, verlängert 6 Monate“. Sie verlangen zu wenig und verzichten auf drei Monate.
**Vorschlag:** Erst nach dem schwerst kranken Kind fragen, dann nach der Sterbebegleitung.

### K1-4 „insgesamt bis 9 Monate“ ist nicht die Grenze
`angehoerige-art`, Kasten „a-hkind“.
**Norm:** § 14b letzter Satz AVRAG: „Wurde die Maßnahme bereits voll ausgeschöpft, kann diese höchstens zweimal in der Dauer von jeweils höchstens neun Monaten verlangt werden, wenn die Maßnahme anlässlich einer weiteren medizinisch notwendigen Therapie für das schwersterkrankte Kind erfolgen soll.“
**Schaden:** Ein Vater hat neun Monate verbraucht, das Kind braucht eine neue Therapie. Er glaubt, es gibt nichts mehr. Das Modell kennt die Regel (`erneutMoeglich`), Bild und Seite nicht.
**Vorschlag:** „Zuerst bis 5, verlängert bis 9 Monate. Bei neuer Therapie noch zweimal bis 9.“

### K1-5 Pflegekarenzgeld: „binnen 2 Monaten“ ist für den Kurzanspruch zu spät
`angehoerige-geld`, Kasten „g-vers“. Dorthin führt „nein“ und „weiß nicht“ bei der Vorversicherung.
**Norm:** § 21d Abs 3 Satz 1 BPGG: bei Rechtsanspruch ohne weitere Vereinbarung gilt der Antrag „bis zur Beendigung der Maßnahme, längstens bis zwei Monate nach Beginn … als fristgerecht“; Satz 4: „Verspätete Anträge sind zurückzuweisen.“ Das Modell rechnet es richtig (`antragsausgang`).
**Schaden:** Zwei Wochen Pflegekarenz, die Person ist versichert, weiß es aber nicht. Sie liest „binnen 2 Monaten ab Beginn beantragen“, stellt den Antrag nach fünf Wochen und wird zurückgewiesen.
**Vorschlag:** „Offen: Vielleicht kein Geld. Trotzdem sofort beantragen, spätestens bevor die Karenz endet.“

### K1-6 Seite: „Nach dem Ende wird er zurückgewiesen“
`site/angehoerige-pflege-diagramm.md`, „Geld“.
**Dort:** „Antrag binnen zwei Monaten ab Beginn. Später, aber vor dem Ende: nur ab dem Antragstag. Nach dem Ende wird er zurückgewiesen.“
**Norm:** § 21d Abs 3 Satz 2: „In den übrigen Fällen beträgt die Antragsfrist zwei Monate ab Beginn der Maßnahme.“ Ein Antrag innerhalb der zwei Monate ist auch nach dem Ende rechtzeitig. So rechnet auch Bild 4 („g-ab“).
**Schaden:** Vereinbarte Karenz oder Familienhospiz von einem Monat ist vorbei, seit dem Beginn sind sechs Wochen vergangen. Die Person liest den Satz und beantragt nichts.
**Vorschlag:** „Antrag binnen zwei Monaten ab Beginn, auch wenn die Freistellung schon vorbei ist. Ausnahme: Beim Kurzanspruch von zwei bis vier Wochen vor dem Ende. Nach den zwei Monaten nur noch vor dem Ende und erst ab dem Antragstag.“

### K1-7 Angehörigenbonus: Antragsweg ohne Pensionsversicherung fehlt
`site/angehoerige-pflege-diagramm.md`, „Geld“.
**Dort:** „Wer Angehörige mit Stufe 4 oder höher zu Hause pflegt und dafür selbst pensionsversichert ist, bekommt unter Umständen den Angehörigenbonus.“
**Norm:** § 21h BPGG (NOR40277594): Wer „seit mindestens einem Jahr überwiegend“ pflegt und keinen Anspruch nach § 21g hat, bekommt den Bonus auch, wenn das Netto-Einkommen die Grenze (1.500 Euro, angepasst) nicht übersteigt; „auf Antrag“, ein Jahr rückwirkend. Eine Versicherung ist nicht verlangt. Das Repo hat das schon (`BPGG/Angehoerigenbonus.lean`).
**Schaden:** Eine Pensionistin pflegt ihren Mann mit Stufe 5. Sie ist nicht selbstversichert, liest den Satz und stellt keinen Antrag.
**Vorschlag:** „Wer Angehörige mit Stufe 4 oder höher zu Hause pflegt, kann den Angehörigenbonus bekommen: mit Selbst- oder Weiterversicherung von Amts wegen, sonst auf Antrag nach einem Jahr Pflege und bei kleinem Einkommen.“

## K2: zu weit, ungedeckt oder irreführend

**K2-1 Pflegefreistellung „1 Woche“** (`angehoerige-art` „a-kurz“). § 16 Abs 2 UrlG gibt eine weitere Woche bei Pflege des erkrankten Kindes, das das zwölfte Jahr nicht überschritten hat; Abs 4 auch ohne gemeinsamen Haushalt; Abs 1 Z 3 Spitalsbegleitung unter 10. Eltern verzichten auf die zweite Woche. Vorschlag: „1 Woche, für Kinder bis 12 eine zweite.“

**K2-2 Gemeinde- und Landesbedienstete** (`angehoerige-art` „dienst“: „Nicht frei, nicht beamtet, nicht arbeitslos“). § 1 Abs 2 AVRAG nimmt Arbeitsverhältnisse zu Ländern, Gemeinden und Gemeindeverbänden und dienstrechtlich geregelte zum Bund aus (NOR40279645). Eine Vertragsbedienstete bejaht, liest von zwei Wochen Rechtsanspruch und bleibt weg. Die Seite nennt „Öffentlicher Dienst“ nur unter „Nicht im Baum“. Vorschlag: „nicht bei Land, Gemeinde oder Bund“.

**K2-3 Pflegekinder und Kinder des Partners** (`angehoerige-karenz` „nah“). Der Kasten nennt „Ja: Partner, Eltern, Großeltern, Kind, Enkel“, „Unklar: Geschwister, Schwiegerleute“. § 16 Abs 1 UrlG zählt auch Wahl- und Pflegekinder und im Haushalt lebende Kinder des Partners; das Modell rechnet sie als „ja“. Wer sie in keiner Gruppe findet, sagt „nein“ und liest „Keine gesetzliche Pflegekarenz“. Vorschlag: „Pflegekind, Kind des Partners im Haushalt“ zum Ja ergänzen.

**K2-4 Betriebsgröße „weiß nicht“** (`angehoerige-betrieb`). „nein oder weiß nicht“ endet bei „Nur mit schriftlicher Vereinbarung“. § 14c Abs 4a gibt ab sechs Beschäftigten einen Anspruch ohne Vereinbarung. Wer es nicht weiß, gibt ihn auf. Vorschlag: „weiß nicht“ in einen offenen Kasten mit „Betriebsgröße klären (Betriebsrat, AK)“.

**K2-5 Kündigung ohne Frist in Tagen** (Seite Angehörige). „Anfechtungsfristen sind kurz“. § 15 Abs 1 AVRAG nennt keine Frist; § 105 Abs 4 ArbVG nennt zwei Wochen. Ob sie hier analog gilt, habe ich nicht belegt gefunden (Volltextsuche Justiz „AVRAG UND Motivkündigung UND Anfechtungsfrist“: 0 Treffer). Vorschlag: „Klagen Sie am sichersten binnen zwei Wochen ab Zugang der Kündigung.“

**K2-6 Angehörigenseite anders gebaut.** Die Bilder stehen als `![…](dot/…svg)`. `build.py` macht daraus `<img>` (nur die `SVG:`-Zeile bettet ein). Die Kästen sind nicht anklickbar, es fehlen Verweistabelle, Übergangsliste und Bildüberschriften. Bild 2 bis 4 sagen „Weiter mit Bild 3“, die Bilder sind aber nicht nummeriert. Vorschlag: `<!-- SVG:… -->` und „## Bild n“ wie auf den anderen Seiten.

**K2-7 „auf eigenen Wunsch“** (`freiheit-psychiatrie` „p-verl“). Es fehlt: Patientenanwaltschaft verlangen (§ 14 Abs 6 UbG: „auf sein Ersuchen“); ohne Entscheidungsfähigkeit ist das Verlangen unwirksam (§ 4 Abs 1); nach dem Ende bleibt die Überprüfung drei Jahre (§ 38a). Dieser Ast endet, bevor nach der Entlassung gefragt wird. Vorschlag: „Sie kann jederzeit widerrufen. Patientenanwaltschaft verlangen. Auch später prüfbar (3 Jahre).“

**K2-8 „Beide werden kraft Gesetzes Vertretung“** (Einleitung `freiheit-diagramm.md`). § 14 Abs 1 UbG: nur bei „ohne Verlangen untergebrachten“ Patienten. Bei Verlangen vertritt der Verein nur mit Zustimmung (Abs 6). Vorschlag: „in der Psychiatrie ohne eigenen Wunsch“.

**K2-9 Psychiatrie nach der Anhörung** (`freiheit-psychiatrie` „p-vor“). „nein oder weiß nicht“ umfasst auch: vorläufig für zulässig erklärt, Verhandlung steht bevor. Dann stimmt „Das Gericht kommt binnen 4 Tagen“ nicht, und die zweite Untersuchung gibt es nicht mehr (§ 10 Abs 3). Es fehlt der zweite Sachverständige auf Verlangen (§ 22 Abs 1). Vorschlag: diese zwei Stufen in einem Satz trennen.

**K2-10 Dauer in der Psychiatrie** (Seite). „Höchstens drei Monate, dann höchstens sechs Monate.“ § 30 Abs 2 UbG: über ein Jahr hinaus mit zwei Gutachten „jeweils für längstens ein Jahr“. Vorschlag: den Satz ergänzen.

**K2-11 „weiß nicht“ → „Person entscheidet selbst“** (`vertretung-behandlung` „b-selbst“). § 252 Abs 2 bis 4 ABGB: Hält der Arzt die Person für nicht entscheidungsfähig, muss er Unterstützung suchen, dann gilt § 253; bei Gefahr wird sofort behandelt. Für eine Bewusstlose ist der Kasten falsch. Vorschlag: „Offen: Sie entscheidet selbst, solange sie kann. Die Ärztin klärt das. Im Notfall wird behandelt.“

**K2-12 Keine Vertretung: nur das Gericht genannt** (`vertretung-behandlung` „b-fehlt“). Angehörige können eine gesetzliche Erwachsenenvertretung für Behandlungen eintragen lassen (§§ 268, 269 Abs 1 Z 5 ABGB), solange kein Widerspruch besteht. Das Bild schickt nur zum Gericht. Vorschlag: „Angehörige: beim Notar, Anwalt oder Verein eintragen lassen; sonst Bezirksgericht.“

**K2-13 Patientenverfügung „unklar“ ohne Notfall** (`vertretung-behandlung` „b-pr“). Die Notfallfrage steht erst hinter „nein“. § 12 PatVG lässt die Notfallversorgung unberührt, wenn die Suche Leben oder Gesundheit ernstlich gefährdet; § 253 Abs 4 lässt nur unterbleiben, wenn es keine Hinweise auf Unwirksamkeit gibt. Vorschlag in „b-pr“: „Im Notfall wird behandelt, solange die Verfügung nicht geklärt ist.“ (Ob und wann, entscheiden die Ärzte.)

**K2-14 Befristetes Pflegegeld** fehlt auf Seite und Bild 6. § 9 Abs 2 BPGG: Weiterzahlung ab dem Folgemonat nur, „sofern die Gewährung … innerhalb von drei Monaten nach dessen Wegfall beantragt wurde“. Wer später beantragt, verliert Monate (§ 9 Abs 1). Vorschlag: ein Punkt „Befristet? Vor Ablauf, spätestens binnen drei Monaten danach neu beantragen.“

**K2-15 „Die Arbeiterkammer vertritt kostenlos“** (Seite Pflegegeld, `pflegegeld-bescheid` „Die AK hilft“). Das gilt für Kammermitglieder. Kinder, Selbständige und viele Pensionistinnen sind das nicht zwingend; sie verlassen sich darauf und verlieren Zeit in der Klagefrist. Nicht am AKG geprüft. Vorschlag: „Mitglieder vertritt die AK; sonst Behindertenverband oder selbst klagen.“

**K2-16 „Gesetzliche“ Pflegekarenz schließt Teilzeit aus** (Seite und Bild 3). § 14c Abs 1 letzter Satz und § 14d Abs 1 letzter Satz AVRAG: Wer eine Karenz angetreten hat, kann für dieselbe Person keine Teilzeit mehr vereinbaren, und umgekehrt. Wer die zwei Wochen Anspruch „zum Überbrücken“ nimmt, sollte das vorher wissen. (Ob der Kurzanspruch schon als „angetreten“ zählt, ist offen.)

## K3: klein

1. `pflegegeld-mindeststufe`: § 4a Abs 1 verlangt „überwiegend“ auf den Rollstuhl angewiesen; nur draußen reicht nicht (RS0115589). Das Wort fehlt.
2. `pflegegeld-stufe` „s-0“: „Nach den Stunden keine Stufe“ ohne „Unsicher? Antrag stellen“. Die Stunden schätzt die Familie meist zu niedrig. Die Überschrift sagt es, der Kasten nicht.
3. `vertretung-verfuegung` „unw“: § 10 Abs 1 Z 1 PatVG nennt auch Irrtum, List und „nicht ernstlich“; der Kasten nennt nur Zwang und Täuschung.
4. `vertretung-art` „angeh“: § 268 Abs 2 sagt „volljährige Kinder und Enkelkinder“.
5. `freiheit-heim` „h-antrag“: nennt nicht, wer beantragen kann (§ 11 Abs 1; Angehörige nur als Vertretung oder Vertrauensperson). Seite: „Gegen ‚zulässig‘ … Rekurs“ steht hinter der vorläufigen Entscheidung; gegen die gibt es keinen (§ 13 Abs 1).
6. `freiheit-ort` „heim“: „3 oder mehr solchen Plätzen“ sagt nicht, was „solche“ sind (§ 2 Abs 1: psychisch kranke oder geistig behinderte Menschen). „o-anders“ sagt „Fragen Sie im Spital“, auch wenn es kein Spital ist.
7. `freiheit-psychiatrie` „p-spaet“: auch „weiß nicht“ landet bei „wohl vorbei“. Besser: „Trotzdem sofort Antrag stellen.“
8. `angehoerige-karenz` „stufe“: Pflegegeld muss beim Antritt „gebühren“; es gebührt erst ab dem Monat nach dem Antrag (§ 9 Abs 1 BPGG). Der Kasten „k-pg“ könnte „früh beantragen“ sagen.
9. Seite Angehörige: Nach dem Bescheid zum Pflegekarenzgeld fehlt der weitere Rechtsbehelf (Frist laut Belehrung). Die Seite Pflegegeld sagt „Anleiten und beaufsichtigen zählt“, § 4 Abs 1 EinstV sagt „bei der Durchführung“ der Verrichtungen (vgl. RS0109571).

## Vergleichssätze und „Was bewiesen ist“

* Die Sätze werten die Bäume aus. Sie prüfen aber gegen Modelle mit denselben Lücken: K1-2 (`lehntAb`), K1-3 (`pflege_art_wie_modell` setzt `sterbe` und `kind` fest auf nein).
* `pflege_dauern_wie_modell` prüft nur Zahlen des Modells, nicht die Kästen. Die Zahlen „1 Woche“ (K2-1) und „insgesamt 9“ (K1-4) deckt kein Satz. „Die Höchstdauern stehen in den Modellen“ ist richtig, sagt aber nichts über das Bild.
* „Bild 1 nennt die Rehabilitation genau dann, wenn das Modell sie bejaht“ gilt nur ohne Sterbebegleitung und ohne schwer krankes Kind. Die Bedingung fehlt auf der Seite.
* `pflege_person_wie_modell` prüft die Stufe nur als 3 oder 0; der Fall Demenz oder unter 18 ab Stufe 1 ist eine Eingabe.
* `pflege_geld_wie_modell` setzt die Vorversicherung fest auf ja; „g-vers“ (K1-5) prüft nichts.
* `freiheit_fristen_wie_modell` prüft keine Rekursfrist und keine drei Jahre.

## Beantwortete Fragen des Auftrags

* **Mindeststufen:** Alle Fälle des § 4a sind abgefragt. „odgl.“ bei den Diagnosen ist gedeckt: RS0114271 („grundsätzlich analogiefähig“). Mein erster Verdacht war falsch.
* **Tod vor sechs Monaten:** richtig („andauern wird oder würde“, § 4 Abs 1).
* **Kinder:** Mehraufwand, Zuschlag (zwei Einschränkungen, 7 und 15), § 4a ab 14, Sehen ab 3 (RS0113004): richtig.
* **Klage:** drei Monate, Postlauf, Weiterzahlung (§§ 67, 71 ASGG) richtig. Falsche Belehrung bleibt offen und steht so im Kasten. Erhöhung und Jahresfrist (§ 25 Abs 4) richtig. Spital: § 12 Abs 3 nennt keine Antragsfrist, Abs 5 drei Monate nur für den Bescheid.
* **Beträge 2027:** laut `BPGG/Pflegegeld.lean` aus BGBl. II Nr. 386/2026; die Kästen stimmen mit dem Modul. Die Verordnung habe ich nicht neu abgerufen.
* **Vertretung:** §§ 253, 254 (Gericht) richtig verteilt und gelten auch für Vorsorgebevollmächtigte. Minderjährige deckt der Baum nicht ab. Alte Vorsorgevollmachten, Sachwalterschaften und Angehörigenvertretungen: § 1503 Abs 9 Z 10, 15, 17 gelesen; die Kästen stehen dem nicht entgegen (auch alte Vollmachten brauchen die Eintragung des Vorsorgefalls). Form § 262 gilt für jede Vorsorgevollmacht. Umzug ins Ausland (§ 257 Abs 4) richtig. § 7 Abs 5 PatVG richtig. § 18a: offen, wie die Seite sagt.
* **Heim:** Rekursfristen ab Zustellung richtig. § 19a nennt keine Frist, Antrag nur Bewohner oder Vertretung. § 38a: drei Jahre, Patient oder Vertretung.
* **Angehörige:** § 21d Abs 1 und Fristen siehe K1-5, K1-6. Beamte und Arbeitslose haben eigene Wege zum Pflegekarenzgeld (§ 21c Abs 1, Abs 3 Z 2 und 4); „a-andere“ ist offen, das reicht für die Freistellung, die Seite sollte das Geld erwähnen. Die Frage „3 Monate in diesem Job“ passt nicht für Abgemeldete (AlVG). Kündigungsschutz: § 15a (unwirksam) richtig, § 15 siehe K2-5.

## Schon bekannt

`verify/check_sources.sh`: das neue `Option … := none` in PG ist nicht gesichtet (`verify/option_alle.json`), und NOR40211871 fehlt in `stand/`. Beides gehört zu diesem Branch (im Bericht des Autors steht es anders). Die übrigen roten Meldungen betreffen ZPO, JN und EO.

## Rechtsprechung (nur Rechtssätze gelesen, keine Volltexte)

RS0113004, RS0114271, RS0115589, RS0106389 (§ 4a BPGG); RS0132619 (§ 257 ABGB, Liegenschaft); RS0131392, RS0129050 (§ 19a HeimAufG); RS0134505, RS0130203, RS0128806 (§ 38a UbG); RS0122892 (§ 15 AVRAG); VwGH Ra 2021/08/0061 (§ 21d BPGG, ohne Bedeutung für die Funde). Ohne Treffer: ABGB § 250, PatVG § 7, die Volltextsuche aus K2-5. Kein Fund stützt sich auf eine Entscheidung; die K1 folgen aus dem Wortlaut.

## Ungeprüft

UbG §§ 40b ff (Verlangen bei Minderjährigen, Vertretung dort); HeimAufG-Rechtsprechung zum Begriff über RS0121227 hinaus; ASGG zur Einbringung bei der falschen Stelle; AKG; AußStrG § 46 (Rekursfrist 14 Tage); Fristenbeiträge zum 24. Dezember; die Fassung 2027 über die vom Autor verglichenen Paragraphen hinaus; die Bilder nicht neu gebaut und nicht als PNG angesehen; keine Mutation.
