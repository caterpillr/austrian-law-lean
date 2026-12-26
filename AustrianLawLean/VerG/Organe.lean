import AustrianLawLean.Grundlagen.Fristende

/-!
# Verein: Entstehung, Haftung der Organwalter, Ende (§§ 2, 12, 13, 23, 24, 27, 28, 29 VerG 2002)

Schließt an `VerG/Statuten.lean` an (dort Statuten, Organe, Schlichtung). Hier: wann der Verein entsteht, wer
für seine Schulden haftet, wann Organwalter dem Verein haften und wann der Verein endet.

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 2 (`NOR40029813`), § 12 (`NOR40154777`), § 13
(`NOR40154778`), § 23 (`NOR40029834`), § 24 (`NOR40134925`), § 27 (`NOR40029838`), § 28 (`NOR40029839`),
§ 29 (`NOR40029840`).

Zitate:
* **§ 2 Abs 1 Satz 3 VerG 2002:** „Er entsteht als Rechtsperson mit Ablauf der Frist gemäß § 13 Abs. 1 oder
  mit früherer Erlassung eines Bescheids gemäß § 13 Abs. 2.“
* **§ 2 Abs 3 Satz 1 VerG 2002:** „Hat ein Verein nicht innerhalb eines Jahres ab seiner Entstehung
  organschaftliche Vertreter bestellt, so ist er von der Vereinsbehörde aufzulösen.“
* **§ 2 Abs 4 VerG 2002:** „Für Handlungen im Namen des Vereins vor seiner Entstehung haften die Handelnden
  persönlich zur ungeteilten Hand (Gesamtschuldner). Rechte und Pflichten, die im Namen des Vereins vor
  seiner Entstehung von den Gründern oder von bereits bestellten organschaftlichen Vertretern begründet
  wurden, werden mit der Entstehung des Vereins für diesen wirksam, ohne dass es einer Genehmigung durch
  Vereinsorgane oder Gläubiger bedarf.“
* **§ 12 Abs 1 und 2 VerG 2002:** „(1) Die Vereinsbehörde hat bei Vorliegen der Voraussetzungen des Art. 11
  Abs. 2 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr.
  210/1958, mit Bescheid zu erklären, dass die Gründung eines Vereins nicht gestattet wird, wenn der
  Verein nach seinem Zweck, seinem Namen oder seiner Organisation gesetzwidrig wäre. (2) Eine Erklärung
  gemäß Abs. 1 muss ohne unnötigen Aufschub, spätestens aber binnen vier Wochen nach Einlangen der
  Errichtungsanzeige bei der zuständigen Vereinsbehörde schriftlich und unter Angabe der Gründe erfolgen.“
* **§ 13 Abs 1 Satz 1 und 2 VerG 2002:** „Ergeht binnen vier, im Fall einer Verlängerung gemäß § 12 Abs. 3
  binnen längstens sechs Wochen nach Einlangen der Errichtungsanzeige keine Erklärung gemäß § 12 Abs. 1, so
  gilt das Schweigen der Vereinsbehörde als Einladung zur Aufnahme der Vereinstätigkeit. Der mit
  Fristablauf entstandene Verein (§ 2 Abs. 1) kann seine Tätigkeit beginnen.“
* **§ 23 VerG 2002:** „Für Verbindlichkeiten des Vereins haftet der Verein mit seinem Vermögen. Organwalter
  und Vereinsmitglieder haften persönlich nur dann, wenn sich dies aus anderen gesetzlichen Vorschriften
  oder auf Grund persönlicher rechtsgeschäftlicher Verpflichtung ergibt.“
* **§ 24 Abs 1 bis 3 und 5 VerG 2002:** „(1) Verletzt ein Mitglied eines Vereinsorgans unter Missachtung der
  Sorgfalt eines ordentlichen und gewissenhaften Organwalters seine gesetzlichen oder statutarischen
  Pflichten oder rechtmäßige Beschlüsse eines zuständigen Vereinsorgans, so haftet es dem Verein für den
  daraus entstandenen Schaden nach den §§ 1293 ff ABGB; dies gilt sinngemäß auch für Rechnungsprüfer. Ist
  der Organwalter oder der Rechnungsprüfer unentgeltlich tätig, so haftet er nur bei Vorsatz oder grober
  Fahrlässigkeit, wenn nicht anderes vereinbart oder in den Statuten festgelegt ist. […] (2) Organwalter
  können insbesondere schadenersatzpflichtig werden, wenn sie schuldhaft 1. Vereinsvermögen zweckwidrig
  verwendet, 2. Vereinsvorhaben ohne ausreichende finanzielle Sicherung in Angriff genommen, […] 4. die
  Eröffnung des Insolvenzverfahrens über das Vereinsvermögen nicht rechtzeitig beantragt, […] gesetzt
  haben. (3) Die Ersatzpflicht tritt nicht ein, wenn die Handlung auf einem seinem Inhalt nach
  gesetzmäßigen und ordnungsgemäß zustande gekommenen Beschluss eines zur Entscheidung statutengemäß
  zuständigen Vereinsorgans beruht. Die Ersatzpflicht entfällt jedoch nicht, wenn der Organwalter dieses
  Vereinsorgan irregeführt hat. […] (5) Ist ein unentgeltlich tätiger Organwalter oder Rechnungsprüfer
  einem Dritten zum Ersatz eines in Wahrnehmung seiner Pflichten verursachten Schadens verpflichtet, so kann
  er vom Verein die Befreiung von der Verbindlichkeit verlangen. Das gilt nicht, wenn er den Schaden
  vorsätzlich oder grob fahrlässig verursacht hat oder wenn anderes vereinbart oder in den Statuten
  festgelegt ist.“
* **§ 27 VerG 2002:** „Die Rechtspersönlichkeit eines Vereins endet mit der Eintragung seiner Auflösung im
  Vereinsregister; ist eine Abwicklung erforderlich, verliert er seine Rechtsfähigkeit jedoch erst mit
  Eintragung ihrer Beendigung.“
* **§ 28 Abs 1 und 2 (Auszug) VerG 2002:** „(1) Die Statuten bestimmen, unter welchen Voraussetzungen sich ein
  Verein selbst auflösen kann und was in diesem Fall mit dem Vereinsvermögen zu geschehen hat. (2) Der Verein
  hat der Vereinsbehörde das Datum der freiwilligen Auflösung […] binnen vier Wochen nach der Auflösung
  mitzuteilen.“
* **§ 29 Abs 1 VerG 2002:** „Jeder Verein kann unbeschadet des Falls nach § 2 Abs. 3 bei Vorliegen der
  Voraussetzungen des Art. 11 Abs. 2 der Europäischen Konvention zum Schutze der Menschenrechte und
  Grundfreiheiten, BGBl. Nr. 210/1958, mit Bescheid aufgelöst werden, wenn er gegen Strafgesetze verstößt,
  seinen statutenmäßigen Wirkungskreis überschreitet oder überhaupt den Bedingungen seines rechtlichen
  Bestands nicht mehr entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (4. Dezember 2026): `ris.py judikatur "VerG 2002 §23"` und `"VerG §24"`, `--gericht Justiz`. Die Treffer zu
„VerG §24“ betreffen das VerG 1951 (dort war § 24 die Auflösung) und sind nicht übernommen.

* **OGH RS0120155** (6Ob95/05x u. a., `ECLI:AT:OGH0002:2005:RS0120155`), zu § 23 VerG 2002: »Es kann zu einer Durchgriffshaftung auf die Organe des Vereins und zu persönlichen Haftungen von Organwaltern kommen, wenn diese in Ausübung ihrer Vereinsfunktion gegenüber Dritten ein deliktisches Verhalten setzten.« Im Modell ist das ein Haftungsgrund `andereGesetzlicheVorschrift` (der Rechtssatz nennt »rechtswidrige Verletzungen
  absolut geschützter Rechte Dritter«; welche Delikte im Einzelnen, ist nicht modelliert).
* **OGH RS0120941** (11Os52/05i, 9ObA117/06f, `ECLI:AT:OGH0002:2006:RS0120941`): »Eine Haftungsbeschränkung im
  Außenverhältnis auf Grund der Unentgeltlichkeit der Tätigkeit der Organwalter war nie anerkannt und ist
  auch im VerG 2002 (vgl § 23) nicht vorgesehen.« Der Rechtssatz betrifft Vorstandsmitglieder von Vereinen
  mit umfangreicher unternehmerischer Tätigkeit (Krida); er stützt, dass die Unentgeltlichkeit nur im
  Innenverhältnis (§ 24 Abs 1, 5) wirkt. Die Übertragung auf andere Vereine ist eine **Analogie**.

## Befunde

* **Keine Haftung des Obmanns für Vereinsschulden ohne besonderen Grund (`ohne_grund_keine_persoenliche_haftung`):**
  Für Schulden des Vereins haftet nach § 23 der Verein. Obmann und Mitglieder haften persönlich nur, wenn
  ein anderes Gesetz es anordnet (etwa eigenes Delikt, OGH RS0120155) oder wenn sie sich persönlich
  verpflichten (etwa als Bürge). Vor der Entstehung des Vereins haften dagegen die Handelnden persönlich
  (§ 2 Abs 4, `vor_entstehung_haften_handelnde`).
* **Unentgeltlich: nur grobe Fahrlässigkeit (`unentgeltlich_leicht_nie_haftbar`):** Ein unentgeltlich tätiger
  Organwalter haftet dem Verein nicht für leichte Fahrlässigkeit, ein entgeltlich tätiger schon
  (`entgeltlich_leicht_haftet`). Wer unentgeltlich haftet, haftet auch entgeltlich
  (`unentgeltlich_haftet_auch_entgeltlich`). Im Regelfall des Gesetzes; Statuten und Vereinbarungen dürfen
  abweichen (§ 24 Abs 1 Satz 2, nicht modelliert).
* **Beschluss entlastet, außer bei Irreführung (`beschluss_entlastet`):** Beruht die Handlung auf einem
  gesetzmäßigen, ordnungsgemäßen Beschluss des zuständigen Organs, besteht keine Ersatzpflicht, es sei denn,
  der Organwalter hat das Organ irregeführt (`irrefuehrung_hebt_entlastung_auf`).
* **Freistellung nie bei grober Fahrlässigkeit (`freistellung_nie_bei_grober_fahrlaessigkeit`):** Der
  unentgeltliche Organwalter kann vom Verein Befreiung von einer Drittschuld verlangen, aber nicht bei
  Vorsatz oder grober Fahrlässigkeit.
* **Der Verein lebt bis zur Beendigung der Abwicklung (`abwicklung_haelt_rechtsfaehig`):** Ist eine Abwicklung
  erforderlich, bleibt der Verein trotz eingetragener Auflösung rechtsfähig, bis ihre Beendigung eingetragen
  ist; sonst endet die Rechtspersönlichkeit mit der Eintragung der Auflösung
  (`ohne_abwicklung_endet_mit_aufloesung`).

**Annahmen:** Die Entstehung nach §§ 2, 13 rechnet `entstanden` in ganzen Wochen (nach vier ganzen Wochen ohne
Erklärung entsteht der Verein; tagesgenau in `VerG.Gruendung`). Das Jahr des § 2 Abs 3 (`ohneVertreterAufzuloesen`)
und die vier Wochen des § 28 Abs 2 (`mitteilungRechtzeitig`) sind Kalenderrechnungen. Beide Fristen verlangen eine
Handlung; der freie letzte Tag rückt (Art 5 EuFrÜb; VwGH 95/18/0786 zu materiellrechtlichen Fristen des
Verwaltungsrechts, siehe `Grundlagen.Fristende`). COVID-Sonderrecht (22. März bis 30. April 2020) ist nicht
berücksichtigt; für Fristen, die diesen Zeitraum berühren, gilt das Ergebnis nur unter Vorbehalt.

## Nicht modelliert

* Abweichende Vereinbarungen oder Statuten zur Haftung der Organwalter (§ 24 Abs 1 Satz 2, Abs 5 Satz 2),
  Haftungshöchstgrenzen der Rechnungsprüfer (§ 24 Abs 4), Streitverkündung (Abs 6), Versicherung (Abs 7),
  Geltendmachung von Ersatzansprüchen und Sondervertreter (§ 25), Verzicht und Vergleich (§ 26).
* Die Haftung des Obmanns nach Steuer- und Abgabenrecht, Sozialversicherungsrecht und Strafrecht sowie die
  Voraussetzungen der Delikte; Gründungsverfahren im Einzelnen (Errichtungsanzeige, §§ 11, 12 Abs 3 bis 5),
  Verlängerung der Frist nach § 2 Abs 3 Satz 2, Abwicklung und Verwertung des Vermögens (§ 29 Abs 3, 4),
  große Vereine (§ 22), Vereinsregister (§ 16 ff).
* Ob die Voraussetzungen des Art 11 Abs 2 EMRK vorliegen (§ 12 Abs 1, § 29 Abs 1): Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 12, 13, 23, 24, 27, 28, 29 VerG 2002, OGH RS0120155, RS0120941 | `ohne_grund_keine_persoenliche_haftung`, `unentgeltlich_leicht_nie_haftbar`, `beschluss_entlastet`, `abwicklung_haelt_rechtsfaehig`

namespace AustrianLawLean.VerG.Organe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender rechtzeitigAvgOderArt5)

/-- § 2 Abs 1 Satz 3, § 13: Der Verein entsteht mit Ablauf der Frist von vier Wochen (bei Verlängerung nach
    § 12 Abs 3 sechs Wochen) nach Einlangen der Errichtungsanzeige, wenn die Vereinsbehörde nicht die
    Gründung mit Bescheid nach § 12 Abs 1 untersagt hat, oder schon mit früherer Einladung durch Bescheid
    (§ 13 Abs 2). -/
def entstanden (wochenSeitAnzeige : Nat) (fristVerlaengert untersagt einladungDurchBescheid : Bool) : Bool :=
  !untersagt && (einladungDurchBescheid || decide ((if fristVerlaengert then 6 else 4) ≤ wochenSeitAnzeige))

/-- § 2 Abs 4 Satz 1: Für Handlungen im Namen des Vereins vor seiner Entstehung haften die Handelnden
    persönlich zur ungeteilten Hand. -/
def handelndeHaften (imNamenDesVereinsVorEntstehung : Bool) : Bool := imNamenDesVereinsVorEntstehung

/-- § 2 Abs 4 Satz 2: Rechte und Pflichten, die Gründer oder bereits bestellte organschaftliche Vertreter vor
    der Entstehung im Namen des Vereins begründet haben, werden mit der Entstehung für den Verein wirksam. -/
def wirksamFuerVerein (vonGruendernOderBestelltenVertretern vereinEntstanden : Bool) : Bool :=
  vonGruendernOderBestelltenVertretern && vereinEntstanden

/-- § 2 Abs 3 Satz 1: Hat der Verein nicht innerhalb eines Jahres ab seiner Entstehung organschaftliche Vertreter
    bestellt, ist er von der Vereinsbehörde aufzulösen. `bestellt` ist der Tag der Bestellung (`none`: nicht bestellt),
    `pruefTag` der Tag, an dem gefragt wird. Die Bestellung ist eine Handlung innerhalb der Frist; ein freier letzter
    Tag rückt auf den nächsten Werktag (Art 5 EuFrÜb, § 903 Satz 3 ABGB, `Regel.zivilrecht`; Karfreitag bei offener
    Notifikation `offen`). Die Verlängerung nach Abs 3 Satz 2 ist nicht modelliert. -/
def ohneVertreterAufzuloesen (entstehung : Datum) (bestellt : Option Datum) (pruefTag : Datum) : Wertung :=
  let ende := Regel.zivilrecht.ende (argKalender .offen) (Datum.plusJahre entstehung 1).toTag
  let nochNichtVersaeumt := ende.rechtzeitig pruefTag.toTag
  match bestellt with
  | none => Wertung.nicht nochNichtVersaeumt
  | some b =>
    match ende.rechtzeitig b.toTag with
    | .ja => .nein
    | .offen => Wertung.und .offen (Wertung.nicht nochNichtVersaeumt)
    | .nein => Wertung.nicht nochNichtVersaeumt

/-- Warum ein Organwalter oder ein Mitglied einem Dritten persönlich haftet (§ 23 Satz 2). -/
inductive Haftungsgrund where
  /-- Kein besonderer Grund: nur die Stellung als Organwalter oder Mitglied. -/
  | keiner
  /-- Eine andere gesetzliche Vorschrift ordnet es an (etwa eigenes deliktisches Verhalten, OGH RS0120155). -/
  | andereGesetzlicheVorschrift
  /-- Persönliche rechtsgeschäftliche Verpflichtung (etwa Bürgschaft, Schuldbeitritt). -/
  | persoenlicheVerpflichtung
  deriving DecidableEq, Repr

/-- § 23: Für Verbindlichkeiten des Vereins haftet der Verein mit seinem Vermögen; Organwalter und
    Mitglieder haften persönlich nur bei einem besonderen Grund. -/
def haftetPersoenlich (g : Haftungsgrund) : Bool := g != .keiner

/-- Grad des Verschuldens eines Organwalters (für § 24, §§ 1293 ff ABGB). -/
inductive Verschulden where
  /-- Kein Verschulden: die Sorgfalt wurde gewahrt. -/
  | keines
  /-- Leichte Fahrlässigkeit. -/
  | leicht
  /-- Grobe Fahrlässigkeit. -/
  | grob
  /-- Vorsatz. -/
  | vorsatz
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 3: Haftet der Organwalter dem Verein für den Schaden? Voraussetzung ist eine
    Pflichtverletzung mit Verschulden. Unentgeltlich haftet er nur bei Vorsatz oder grober Fahrlässigkeit
    (Regelfall des Abs 1 Satz 2). Die Ersatzpflicht tritt nicht ein, wenn die Handlung auf einem
    gesetzmäßigen, ordnungsgemäß zustande gekommenen Beschluss des zuständigen Organs beruht, außer der
    Organwalter hat das Organ irregeführt (Abs 3). -/
def haftetDemVerein (entgeltlich pflichtverletzung : Bool) (v : Verschulden)
    (beschlussGedeckt organIrregefuehrt : Bool) : Bool :=
  pflichtverletzung && (!beschlussGedeckt || organIrregefuehrt) &&
    (match v with
     | .keines => false
     | .leicht => entgeltlich
     | .grob => true
     | .vorsatz => true)

/-- § 24 Abs 5: Der unentgeltlich tätige Organwalter, der einem Dritten für einen in Wahrnehmung seiner
    Pflichten verursachten Schaden haftet, kann vom Verein Befreiung verlangen, nicht aber bei Vorsatz oder
    grober Fahrlässigkeit (Regelfall; abweichende Vereinbarungen nicht modelliert). -/
def kannFreistellungVerlangen (unentgeltlich : Bool) (v : Verschulden) : Bool :=
  unentgeltlich && v != .grob && v != .vorsatz

/-- § 27: Die Rechtspersönlichkeit endet mit der Eintragung der Auflösung im Vereinsregister; ist eine
    Abwicklung erforderlich, verliert der Verein die Rechtsfähigkeit erst mit Eintragung ihrer Beendigung. -/
def rechtspersoenlichkeitBesteht (aufloesungEingetragen abwicklungErforderlich beendigungEingetragen : Bool) :
    Bool :=
  if !aufloesungEingetragen then true
  else if abwicklungErforderlich then !beendigungEingetragen
  else false

/-- § 28 Abs 2: Die freiwillige Auflösung ist der Vereinsbehörde binnen vier Wochen nach der Auflösung mitzuteilen.
    Die Mitteilung ist eine Handlung innerhalb der Frist. Ob das Fristende an einem freien Tag nach § 33 Abs 2 AVG
    oder nach Art 5 EuFrÜb rückt, ändert nur am 24. Dezember und Karfreitag etwas; dort `offen`. -/
def mitteilungRechtzeitig (aufloesung mitteilung : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusTage aufloesung 28) mitteilung

/-- § 29 Abs 1: Behördliche Auflösung mit Bescheid, wenn die Voraussetzungen des Art 11 Abs 2 EMRK vorliegen
    und der Verein gegen Strafgesetze verstößt, seinen statutenmäßigen Wirkungskreis überschreitet oder
    den Bedingungen seines rechtlichen Bestands nicht mehr entspricht. -/
def behoerdlichAufloesbar (art11Abs2Voraussetzungen strafgesetzVerstoss wirkungskreisUeberschritten
    bedingungenEntfallen : Bool) : Bool :=
  art11Abs2Voraussetzungen && (strafgesetzVerstoss || wirkungskreisUeberschritten || bedingungenEntfallen)

/-- § 23: Ohne besonderen Grund haftet kein Organwalter und kein Mitglied persönlich für Vereinsschulden. -/
theorem ohne_grund_keine_persoenliche_haftung : haftetPersoenlich .keiner = false := by decide

/-- § 23: Mit einem besonderen Grund (Gesetz oder persönliche Verpflichtung) haftet die Person persönlich. -/
theorem mit_grund_persoenliche_haftung (g : Haftungsgrund) (h : g ≠ .keiner) : haftetPersoenlich g = true := by
  simp [haftetPersoenlich, h]

/-- § 2 Abs 4: Vor der Entstehung des Vereins haften die Handelnden persönlich; nach der Entstehung wird,
    was Gründer oder bestellte Vertreter im Namen des Vereins begründet haben, für den Verein wirksam. -/
theorem vor_entstehung_haften_handelnde :
    handelndeHaften true = true ∧ wirksamFuerVerein true true = true ∧ wirksamFuerVerein true false = false ∧
    wirksamFuerVerein false true = false := by
  decide

/-- § 24 Abs 1: Ein unentgeltlich tätiger Organwalter haftet dem Verein nicht für leichte Fahrlässigkeit. -/
theorem unentgeltlich_leicht_nie_haftbar (p b i : Bool) :
    haftetDemVerein false p .leicht b i = false := by
  simp [haftetDemVerein]

/-- § 24 Abs 1: Ein entgeltlich tätiger Organwalter haftet bei Pflichtverletzung mit leichter Fahrlässigkeit,
    wenn kein Beschluss die Handlung deckt. -/
theorem entgeltlich_leicht_haftet : haftetDemVerein true true .leicht false false = true := by decide

/-- § 24 Abs 1: Wer unentgeltlich haftet, haftet erst recht entgeltlich (die Haftung ist nie schwächer). -/
theorem unentgeltlich_haftet_auch_entgeltlich (p : Bool) (v : Verschulden) (b i : Bool)
    (h : haftetDemVerein false p v b i = true) : haftetDemVerein true p v b i = true := by
  cases p <;> cases v <;> cases b <;> cases i <;> simp_all [haftetDemVerein]

/-- § 24 Abs 3 Satz 1: Beruht die Handlung auf einem gesetzmäßigen, ordnungsgemäßen Beschluss und hat der
    Organwalter das Organ nicht irregeführt, tritt keine Ersatzpflicht ein. -/
theorem beschluss_entlastet (e p : Bool) (v : Verschulden) :
    haftetDemVerein e p v true false = false := by
  simp [haftetDemVerein]

/-- § 24 Abs 3 Satz 2: Hat der Organwalter das Organ irregeführt, hilft der Beschluss nicht: Die Haftung
    ist dieselbe, als gäbe es keinen Beschluss (für jede Entgeltlichkeit, jede Verschuldensform und jede
    Pflichtverletzung). -/
theorem irrefuehrung_hebt_entlastung_auf (e p : Bool) (v : Verschulden) :
    haftetDemVerein e p v true true = haftetDemVerein e p v false false := by
  simp [haftetDemVerein]

/-- Beispiel dazu: Der entgeltlich tätige Organwalter haftet bei leichter Fahrlässigkeit trotz Beschluss,
    wenn er das Organ irregeführt hat. -/
theorem irrefuehrung_beispiel : haftetDemVerein true true .leicht true true = true := by decide

/-- § 24 Abs 5 Satz 2: Bei Vorsatz oder grober Fahrlässigkeit gibt es keinen Freistellungsanspruch. -/
theorem freistellung_nie_bei_grober_fahrlaessigkeit (u : Bool) (v : Verschulden)
    (h : v = .grob ∨ v = .vorsatz) : kannFreistellungVerlangen u v = false := by
  rcases h with h | h <;> simp [kannFreistellungVerlangen, h]

/-- § 27: Ist eine Abwicklung erforderlich, besteht der Verein trotz eingetragener Auflösung bis zur
    Eintragung der Beendigung weiter. -/
theorem abwicklung_haelt_rechtsfaehig :
    rechtspersoenlichkeitBesteht true true false = true ∧ rechtspersoenlichkeitBesteht true true true = false := by
  decide

/-- § 27: Ist keine Abwicklung erforderlich, endet die Rechtspersönlichkeit mit der Eintragung der
    Auflösung; vorher besteht sie. -/
theorem ohne_abwicklung_endet_mit_aufloesung (b : Bool) :
    rechtspersoenlichkeitBesteht true false b = false ∧ rechtspersoenlichkeitBesteht false false b = true := by
  simp [rechtspersoenlichkeitBesteht]

/-- Beispiele für die Entstehung (§§ 2, 13): nach vier Wochen ohne Erklärung, nicht schon nach drei; bei
    verlängerter Frist erst nach sechs; mit Bescheid früher; nach Untersagung nie. -/
theorem entstehung_beispiele :
    entstanden 4 false false false = true ∧ entstanden 3 false false false = false ∧
    entstanden 4 true false false = false ∧ entstanden 6 true false false = true ∧
    entstanden 1 false false true = true ∧ entstanden 8 false true false = false := by
  decide

/-- **Satz (§ 2 Abs 3, beide Grenztage und freier Tag):** Entstanden am 10. März 2026: Am 10. März 2027 ist noch nicht
    aufzulösen, am 11. März 2027 schon; eine Bestellung am 10. März 2027 verhindert das, eine am 11. März nicht.
    Entstanden am 6. März 2026, endet die Frist am Samstag, dem 6. März 2027: Am Montag, dem 8. März, ist noch nicht
    aufzulösen, am 9. März schon. -/
theorem vertreter_frist_grenzen :
    ohneVertreterAufzuloesen ⟨2026, 3, 10⟩ none ⟨2027, 3, 10⟩ = .nein ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 10⟩ none ⟨2027, 3, 11⟩ = .ja ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 10⟩ (some ⟨2027, 3, 10⟩) ⟨2028, 1, 1⟩ = .nein ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 10⟩ (some ⟨2027, 3, 11⟩) ⟨2028, 1, 1⟩ = .ja ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 6⟩ none ⟨2027, 3, 8⟩ = .nein ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 6⟩ none ⟨2027, 3, 9⟩ = .ja := by
  decide +kernel

/-- **Satz (§ 2 Abs 3, Karfreitag):** Entstehung am 26. März 2026, das Jahr endet am Karfreitag 2027. Ob er zählt, ist offen; die
    Antwort bleibt offen, solange es darauf ankommt (Ostermontag ohne Bestellung; Bestellung am Ostermontag, später geprüft). -/
theorem vertreter_frist_karfreitag :
    ohneVertreterAufzuloesen ⟨2026, 3, 26⟩ none ⟨2027, 3, 29⟩ = .offen ∧
    ohneVertreterAufzuloesen ⟨2026, 3, 26⟩ (some ⟨2027, 3, 29⟩) ⟨2027, 3, 31⟩ = .offen := by
  decide +kernel

/-- **Satz (§ 28 Abs 2, beide Grenztage und freier Tag):** Auflösung am 1. März 2027: rechtzeitig am 29. März (Ostermontag,
    daher erst recht am 30. März), verspätet am 31. März. Auflösung am 26. November 2027: Die vier Wochen enden am
    24. Dezember, einem Freitag; am Montag, dem 27. Dezember, ist offen, ob die Mitteilung noch rechtzeitig ist. -/
theorem mitteilung_grenzen :
    mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    mitteilungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 31⟩ = .ja ∧ mitteilungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ = .nein ∧
    mitteilungRechtzeitig ⟨2027, 11, 26⟩ ⟨2027, 12, 27⟩ = .offen := by
  decide +kernel

/-- Beispiele für Haftung, Freistellung, Mitteilung und behördliche Auflösung (§§ 23, 24, 28, 29). -/
theorem haftung_beispiele :
    haftetPersoenlich .andereGesetzlicheVorschrift = true ∧ haftetPersoenlich .persoenlicheVerpflichtung = true ∧
    haftetDemVerein false true .grob false false = true ∧ haftetDemVerein false false .vorsatz false false = false ∧
    haftetDemVerein true true .keines false false = false ∧
    kannFreistellungVerlangen true .leicht = true ∧ kannFreistellungVerlangen false .leicht = false ∧
    behoerdlichAufloesbar true true false false = true ∧ behoerdlichAufloesbar true false false false = false ∧
    behoerdlichAufloesbar false true false false = false := by
  decide

end AustrianLawLean.VerG.Organe
