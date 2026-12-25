import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.EheG.Geltung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Aufteilung des ehelichen Vermögens (§§ 81, 82, 83, 91, 95 EheG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EheG § 81 (`NOR12024822`), § 82 (`NOR40108870`),
§ 83 (`NOR12024824`), § 91 (`NOR12041172`), § 95 (`NOR12024836`).

Zitierte Normen außerhalb der Fassung: ABGB § 902 (`NOR12018626`), § 903 (`NOR12018627`) und § 1497
(im Rechtssatz RS0034613), Europäisches
Übereinkommen über die Berechnung von Fristen Art 5 (`NOR12010626`); die Verschiebung an einem freien Tag rechnet
`Grundlagen.MaterielleFrist`.

Zitate:
* **§ 81 Abs 1 Satz 1 EheG:** „Wird die Ehe geschieden, aufgehoben oder für nichtig erklärt, so sind das
  eheliche Gebrauchsvermögen und die ehelichen Ersparnisse unter die Ehegatten aufzuteilen.“
* **§ 81 Abs 2 EheG:** „Eheliches Gebrauchsvermögen sind die beweglichen oder unbeweglichen
  körperlichen Sachen, die während aufrechter ehelicher Lebensgemeinschaft dem Gebrauch beider Ehegatten
  gedient haben; hierzu gehören auch der Hausrat und die Ehewohnung.“
* **§ 81 Abs 3 EheG:** „Eheliche Ersparnisse sind Wertanlagen, gleich welcher Art, die die Ehegatten
  während aufrechter ehelicher Lebensgemeinschaft angesammelt haben und die ihrer Art nach üblicherweise
  für eine Verwertung bestimmt sind.“
* **§ 82 Abs 1 EheG:** „Der Aufteilung unterliegen nicht Sachen (§ 81), die 1. ein Ehegatte in die Ehe
  eingebracht, von Todes wegen erworben oder ihm ein Dritter geschenkt hat, 2. dem persönlichen Gebrauch
  eines Ehegatten allein oder der Ausübung seines Berufes dienen, 3. zu einem Unternehmen gehören oder
  4. Anteile an einem Unternehmen sind, außer es handelt sich um bloße Wertanlagen.“
* **§ 82 Abs 2 Satz 1 EheG:** „Die Ehewohnung, die ein Ehegatte in die Ehe eingebracht oder von Todes
  wegen erworben oder die ihm ein Dritter geschenkt hat, ist in die Aufteilung dann einzubeziehen, wenn
  dies vereinbart wurde, wenn der andere Ehegatte auf ihre Weiterbenützung zur Sicherung seiner
  Lebensbedürfnisse angewiesen ist oder wenn ein gemeinsames Kind an ihrer Weiterbenützung einen
  berücksichtigungswürdigen Bedarf hat.“
* **§ 82 Abs 2 Satz 2 EheG:** „Gleiches gilt für den Hausrat, wenn der andere Ehegatte auf seine
  Weiterbenützung zur Sicherung seiner Lebensbedürfnisse angewiesen ist.“
* **§ 83 Abs 1 Satz 1 EheG:** „Die Aufteilung ist nach Billigkeit vorzunehmen.“
* **§ 83 Abs 2 EheG:** „Als Beitrag sind auch die Leistung des Unterhalts, die Mitwirkung im Erwerb,
  soweit sie nicht anders abgegolten worden ist, die Führung des gemeinsamen Haushalts, die Pflege und
  Erziehung gemeinsamer Kinder und jeder sonstige eheliche Beistand zu werten.“
* **§ 91 Abs 1 EheG:** „Hat ein Ehegatte ohne ausdrückliche oder stillschweigende Zustimmung des anderen
  frühestens zwei Jahre vor Einbringung der Klage auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe
  oder, wenn die eheliche Lebensgemeinschaft vor Einbringung der Klage aufgehoben worden ist, frühestens
  zwei Jahre vor dieser Aufhebung eheliches Gebrauchsvermögen oder eheliche Ersparnisse in einer Weise
  verringert, die der Gestaltung der Lebensverhältnisse der Ehegatten während der ehelichen
  Lebensgemeinschaft widerspricht, so ist der Wert des Fehlenden in die Aufteilung einzubeziehen.“
* **§ 95 EheG:** „Der Anspruch auf Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse
  erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft der Scheidung, Aufhebung oder
  Nichtigerklärung der Ehe durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht
  wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurden `ris.py judikatur "EheG §55a"` und `"ABGB §231"` (beim Gericht `Justiz`), nicht aber
eigens EheG §§ 81 ff; Rechtssätze zur Aufteilung (etwa zur Gewichtung der Beiträge oder zur
Hälfteteilung als Ausgangspunkt) sind daher **nicht** zitiert. Die in diesem Modul benutzte
Aufteilungsquote ist ein Parameter (Ausdruck der Billigkeit nach § 83 Abs 1), kein Rechtssatz.

Zur Jahresfrist des § 95 am 22. Dezember 2026 in den Entscheidungstexten (Justiz) gesucht (§ 95 EheG mit § 903, mit
Werktag und mit Postaufgabe) und im Volltext gelesen:

* **OGH 2 Ob 636/90** (30. 1. 1991, `JJT_19910130_OGH0002_002OB000636_9000000_000`), Rechtskraft am 22. Jänner 1988,
  Antrag am Montag, 23. Jänner 1989: »Die Einjahresfrist des § 95 EheG ist eine Präklusivfrist«; »sie ist nach
  §§ 902, 903 ABGB zu berechnen«. »Der Endtermin wäre im vorliegenden Fall der 22. Jänner 1989 gewesen. Da dieser Tag
  jedoch ein Sonntag war, lief die einjährige Frist des § 95 EheG in analoger Anwendung des § 903 dritter Satz ABGB
  erst am nachfolgenden Werktag, demnach am 23. Jänner 1989, ab.« Einordnung: Das Ende rückt (`inJahresfrist95`).
  Entschieden ist der Sonntag; für den Feiertag folgt dasselbe aus § 903 Satz 3 ABGB.
* **OGH 4 Ob 285/04x** (14. 3. 2005, `JJT_20050314_OGH0002_0040OB00285_04X0000_000`): Die Frist ist
  nach herrschender Auffassung »eine materiellrechtliche Fall-, Ausschluss- oder Präklusivfrist. Sie wird durch Antragstellung bei Gericht gewahrt. Die
  Postaufgabe des Antrags reicht nicht aus, weil § 89 GOG nur auf prozessuale Fristen anzuwenden ist«. Einordnung:
  Maßgebend ist der Tag, an dem der Antrag bei Gericht einlangt. Die Stelle ist nicht tragend: Der Antrag war rechtzeitig,
  entschieden wurde über die Frist zur Verbesserung.
* **OGH 1 Ob 536/92** (19. 2. 1992, `JJT_19920219_OGH0002_0010OB00536_9200000_000`): ebenso »eine materiellrechtliche
  Ausschlussfrist, deren Nichtbeachtung zum Anspruchsverlust führt«; auf Fallfristen werden die Verjährungsvorschriften
  »weitgehend sinngemäß angewendet«. Vergleichsverhandlungen hemmten die Frist, der Antrag vier Tage nach ihrem Scheitern
  war rechtzeitig.
* **OGH RS0034613** (1Ob681/90; 1Ob536/92; 1Ob215/22g; 2022-12-20): »Die allgemeine Verjährungsbestimmung des § 1497 ABGB ist auf die
  Präklusivfrist des § 95 EheG - auch in Ansehung des vom Antragsgegner gestellten Gegenantrages - analog anzuwenden.«
  Einordnung: Ist eine Hemmung oder Unterbrechung behauptet, bleibt offen, ob der Anspruch nach dem Jahr noch besteht
  (`hemmung_behauptet_nie_erloschen`).
* **OGH 1 Ob 46/13s** (11. 4. 2013, `JJT_20130411_OGH0002_0010OB00046_13S0000_000`): Nach Ablauf der Jahresfrist können
  die Parteien »zwar nicht die Zuweisung weiterer, nicht rechtzeitig behaupteter Vermögensgegenstände verlangen«; die
  Forderung einer Ausgleichszahlung »wird davon allerdings nicht berührt«. Einordnung: Grenze der Frist in einem
  Verfahren, das schon läuft; nicht modelliert.

## Befunde

* **Erbstück und Geschenk bleiben draußen (`geschenkte_sache_nicht_aufteilbar`):** Was ein Ehegatte in die
  Ehe eingebracht, geerbt oder von Dritten geschenkt bekommen hat, wird nicht aufgeteilt (§ 82 Abs 1
  Z 1), außer es ist die Ehewohnung und eine der drei Ausnahmen des § 82 Abs 2 Satz 1 liegt vor
  (Vereinbarung, Angewiesensein des anderen Ehegatten, Bedarf eines gemeinsamen Kindes;
  `geerbte_wohnung_mit_ausnahme_aufteilbar`) oder es ist Hausrat und der andere Ehegatte ist auf seine
  Weiterbenützung angewiesen (§ 82 Abs 2 Satz 2; `geerbter_hausrat_mit_bedarf_aufteilbar`). Die
  Ausnahmen Z 2 bis 4 bleiben stets ausgenommen.
* **Das Jahr (`aufteilung_nach_einem_jahr_erloschen`):** Wird der Anspruch nicht binnen einem Jahr nach
  Rechtskraft der Scheidung anerkannt oder geltend gemacht, erlischt er; dies gilt unabhängig vom Wert. Ist eine Hemmung
  oder Unterbrechung behauptet (etwa durch Vergleichsverhandlungen), bleibt das offen (`hemmung_behauptet_nie_erloschen`).
* **Der freie Tag am Ende (`jahresfrist_sonntag_nachgebildet`, `jahresfrist_freie_tage`):** Endet das Jahr an einem
  Samstag, Sonntag oder Feiertag, genügt noch der nächste Werktag; am Karfreitag bleibt das offen.
* **Ausgleichszahlung erhält die Masse (`ausgleich_erhaelt_masse`,
  `keine_zahlung_bei_gleichheit`):** Zahlt der eine Ehegatte dem anderen die Ausgleichszahlung, bleibt die
  Summe der Werte gleich (`ausgleich_erhaelt_masse`); bei Quote 50 % und gleichen Zuteilungen ist nichts
  zu zahlen (`keine_zahlung_bei_gleichheit`).

**Annahmen:** (1) Geld in Cent. (2) Der Wert der Aufteilungsmasse ist gegeben; die Bewertung ist nicht
modelliert. (3) Die zwei Jahre des § 91 Abs 1 zählen in **verstrichenen Monaten, ohne den Tag gleicher Benennung**:
Bei einer Verringerung am 5. 4. 2024 sind am 5. 4. 2026 erst 23 Monate verstrichen, am 6. 4. 2026 sind es 24.
„Frühestens zwei Jahre vor“ heißt daher `monate < 24`. Wer mit vollendeten Monaten rechnet (Datumsdifferenz), liegt am
Tag gleicher Benennung um eins zu hoch (Review AP 162). Mit Kalenderdaten rechnet hier `EPG.Aufteilung`.
Das Jahr des § 95 rechnet mit Datum und Kalender (`inJahresfrist95`): Der Tag der Rechtskraft zählt nicht, das Jahr endet
am Tag gleicher Benennung (§ 902 ABGB; beim 29. Februar am 28.). An einem Samstag, Sonntag oder Feiertag rückt das Ende
auf den nächsten Werktag. Für den Sonntag ist das entschieden, für den Samstag folgt es aus Art 5 EuFrÜb; ob der Karfreitag
mitzählt, ist offen (`Regel.zivilrecht`). Endet das Jahr rechnerisch vor dem 1. Jänner 2000, sind die vier
Tage danach offen, weil die Tageszählung erst dort beginnt; weiter reicht keine Verschiebung (`Grundlagen.MaterielleFrist`). Wann das Urteil rechtskräftig wird, ist Eingabe.
(4) Die Quote in Prozent wählt der Aufrufer (Billigkeit, § 83); ganze Prozent genügen für das Modell.

## Nicht modelliert

* Die Billigkeitsabwägung selbst (§ 83 Abs 1 Satz 2: Beiträge, Wohl der Kinder, Schulden), der
  Beitragsbegriff des Abs 2 als Wertung, das Vermeidungsgebot für Berührung (§ 84), die Unternehmensausnahmen im Einzelnen
  (§ 82 Abs 1 Z 3 und 4, § 91 Abs 2 und 3), Bewertung und Schulden (§ 81 Abs 1 Satz 2). Die Anordnungen zur Ehewohnung (§ 87)
  stehen in `EheG.AufteilungAnordnungen`, Ausgleichszahlung samt Stundung und Raten (§ 94) in `EheG.AufteilungDurchfuehrung`.
* Ob und wie lange die Jahresfrist (§ 95) gehemmt oder unterbrochen war (Eingabe: behauptet oder nicht), und die Ausgleichszahlung, die erst nach Ablauf der Frist
  im laufenden Verfahren verlangt wird.
* Das Recht vor 1978 (6. Durchführungsverordnung zum EheG); die Funktionen dieses und der weiteren Aufteilungsmodule
  setzen voraus, dass die §§ 81 ff anwendbar sind (`aufteilbarNach81`).
* Die Aufteilung im Fall des Todes eines Ehegatten (§ 82 Abs 1 Z 2 bis 4 sind nur als Merkmale gegeben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 82, 83, 91, 95 EheG | `geschenkte_sache_nicht_aufteilbar`, `geerbte_wohnung_mit_ausnahme_aufteilbar`, `geerbter_hausrat_mit_bedarf_aufteilbar`, `ausgleich_erhaelt_masse`, `aufteilung_nach_einem_jahr_erloschen`, `jahresfrist_sonntag_nachgebildet`, `jahresfrist_freie_tage`, `jahresfrist_vor_2000`, `hemmung_behauptet_nie_erloschen`, `ehegAufteilungUebergang`

namespace AustrianLawLean.EheG.Aufteilung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)

/-- Art des Vermögensgegenstandes nach § 81 EheG. -/
inductive Art where
  /-- Eheliches Gebrauchsvermögen (§ 81 Abs 2), ohne Ehewohnung und Hausrat (etwa Auto). -/
  | gebrauchsvermoegen
  /-- Hausrat (§ 81 Abs 2; Sonderregel § 82 Abs 2 Satz 2). -/
  | hausrat
  /-- Ehewohnung (Gebrauchsvermögen nach § 81 Abs 2, Sonderregel § 82 Abs 2). -/
  | ehewohnung
  /-- Eheliche Ersparnisse (§ 81 Abs 3). -/
  | ersparnis
  deriving DecidableEq, Repr

/-- Merkmale einer Sache, die § 82 Abs 1 und 2 EheG verwendet. -/
structure Sache where
  art : Art
  /-- § 82 Abs 1 Z 1: eingebracht, von Todes wegen erworben oder von einem Dritten geschenkt. -/
  eingebrachtOderGeerbtOderGeschenkt : Bool := false
  /-- § 82 Abs 1 Z 2: dient dem persönlichen Gebrauch eines Ehegatten allein oder der Berufsausübung. -/
  persoenlichOderBeruf : Bool := false
  /-- § 82 Abs 1 Z 3: gehört zu einem Unternehmen. -/
  zuUnternehmen : Bool := false
  /-- § 82 Abs 1 Z 4: Anteil an einem Unternehmen, der keine bloße Wertanlage ist. -/
  unternehmensanteil : Bool := false
  /-- § 82 Abs 2 Satz 1: Einbeziehung der Ehewohnung wurde vereinbart. -/
  einbeziehungVereinbart : Bool := false
  /-- § 82 Abs 2: der andere Ehegatte ist auf die Weiterbenützung zur Sicherung seiner
      Lebensbedürfnisse angewiesen. -/
  anderer_angewiesen : Bool := false
  /-- § 82 Abs 2: ein gemeinsames Kind hat an der Weiterbenützung einen berücksichtigungswürdigen
      Bedarf. -/
  kindBedarf : Bool := false
  deriving DecidableEq, Repr

/-- § 82 Abs 2: Einbeziehung einer eingebrachten, geerbten oder geschenkten Ehewohnung oder, soweit
    der andere angewiesen ist, des Hausrats. -/
def ausnahmeWohnung (s : Sache) : Bool :=
  s.einbeziehungVereinbart || s.anderer_angewiesen || (s.art == .ehewohnung && s.kindBedarf)

/-- § 81 Abs 1 mit § 82: Unterliegt die Sache der Aufteilung? Die Ausnahmen des Abs 1 Z 2 bis 4 gelten
    immer; Z 1 gilt nicht für eine Ehewohnung oder den Hausrat, wenn die Ausnahme des Abs 2 vorliegt
    (beim Hausrat nur, wenn der andere Ehegatte angewiesen ist, Satz 2). Gerechnet ist die heutige Fassung
    für Scheidungen, auf die die §§ 81 ff anwendbar sind (Eingang: `aufteilbarNach81`). -/
def aufteilbar (s : Sache) : Bool :=
  !(s.persoenlichOderBeruf || s.zuUnternehmen || s.unternehmensanteil) &&
  (!s.eingebrachtOderGeerbtOderGeschenkt ||
    ((s.art == .ehewohnung && ausnahmeWohnung s) ||
     (s.art == .hausrat && s.anderer_angewiesen)))

/-- § 82 Abs 2 in der Fassung vor dem 1. Jänner 2000 (`NOR12024823`): „Die Ehewohnung sowie Hausrat, auf dessen
    Weiterbenützung ein Ehegatte zur Sicherung seiner Lebensbedürfnisse angewiesen ist, sind in die Aufteilung
    auch dann einzubeziehen, wenn sie ein Ehegatte in die Ehe eingebracht, von Todes wegen erworben oder ihm ein
    Dritter geschenkt hat.“ Die Ehewohnung also immer; beim Hausrat zählt, ob irgendein Ehegatte angewiesen ist, das
    Merkmal `anderer_angewiesen` nennt nur den anderen (sonst `none`). -/
def aufteilbarAlt82 (s : Sache) : Option Bool :=
  if s.persoenlichOderBeruf || s.zuUnternehmen || s.unternehmensanteil then some false
  else if !s.eingebrachtOderGeerbtOderGeschenkt || s.art == .ehewohnung then some true
  else if s.art == .hausrat then (if s.anderer_angewiesen then some true else none)
  else some false

/-- Eingang der Aufteilung mit den beiden Übergangsweichen. Art XXIII § 3 Abs 5 BGBl 280/1978 (`Geltung.neuesRecht`):
    Die §§ 81 ff gelten nicht, wenn die Rechtskraft vor dem 1. Juli 1978 eintrat oder die Verhandlung, auf die das Urteil
    ergeht (`schlussDerVerhandlung`, nach OGH 4 Ob 509/82 die Berufungsverhandlung), davor geschlossen war: `none`, das
    frühere Recht ist nicht gerechnet. Art VII Z 5 BGBl I 125/1999 (`Geltung.unterhalt1999`): War die mündliche
    Streitverhandlung erster Instanz (`schlussErsteInstanz`) am 1. Jänner 2000 schon geschlossen, gilt § 82 Abs 2 in der
    früheren Fassung (`aufteilbarAlt82`; § 91 Abs 1 lautet dort gleich). -/
def aufteilbarNach81 (rechtskraft : Datum) (schlussDerVerhandlung : Option Datum) (schlussErsteInstanz : Datum) (s : Sache) :
    Option Bool :=
  if !Geltung.neuesRecht rechtskraft schlussDerVerhandlung then none
  else if Geltung.unterhalt1999 schlussErsteInstanz then some (aufteilbar s)
  else aufteilbarAlt82 s

/-- Die Weichen an den Grenztagen: Vor 1978 keine Antwort; bei Verhandlungsschluss erster Instanz am 31. Dezember 1999
    wird die eingebrachte Ehewohnung einbezogen, ab dem 1. Jänner 2000 nur mit einer Ausnahme des § 82 Abs 2; ein
    geschenktes Auto ist nach beiden Fassungen nicht aufzuteilen, der eingebrachte Hausrat nach der früheren nur bei
    Angewiesensein sicher. -/
theorem ehegAufteilungUebergang :
    aufteilbarNach81 ⟨1978, 6, 30⟩ none ⟨1978, 1, 1⟩ { art := .ersparnis } = none ∧
    aufteilbarNach81 ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) ⟨1978, 6, 30⟩ { art := .ersparnis } = none ∧
    aufteilbarNach81 ⟨1978, 7, 1⟩ (some ⟨1978, 7, 1⟩) ⟨1978, 7, 1⟩ { art := .ersparnis } = some true ∧
    aufteilbarNach81 ⟨2000, 6, 1⟩ none ⟨1999, 12, 31⟩ { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } = some true ∧
    aufteilbarNach81 ⟨2000, 6, 1⟩ none ⟨2000, 1, 1⟩ { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } = some false ∧
    aufteilbarAlt82 { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, persoenlichOderBeruf := true } = some false ∧
    aufteilbarAlt82 { art := .gebrauchsvermoegen, eingebrachtOderGeerbtOderGeschenkt := true } = some false ∧
    aufteilbarAlt82 { art := .gebrauchsvermoegen } = some true ∧
    aufteilbarAlt82 { art := .hausrat, eingebrachtOderGeerbtOderGeschenkt := true, anderer_angewiesen := true } = some true ∧
    aufteilbarAlt82 { art := .hausrat, eingebrachtOderGeerbtOderGeschenkt := true } = none ∧
    aufteilbarAlt82 { art := .hausrat, zuUnternehmen := true } = some false ∧
    aufteilbarAlt82 { art := .ersparnis, unternehmensanteil := true } = some false ∧
    aufteilbarNach81 ⟨2026, 1, 1⟩ none ⟨2025, 1, 1⟩ { art := .ersparnis } = some true := by decide

/-- Befund: Eine geschenkte (geerbte, eingebrachte) Sache, die keine Ehewohnung ist und
    (beim Hausrat) auf deren Weiterbenützung der andere nicht angewiesen ist, wird nicht aufgeteilt. -/
theorem geschenkte_sache_nicht_aufteilbar (s : Sache) (h : s.eingebrachtOderGeerbtOderGeschenkt = true)
    (ha : s.art ≠ .ehewohnung) (hb : s.anderer_angewiesen = false) : aufteilbar s = false := by
  unfold aufteilbar
  cases hart : s.art <;> simp_all

/-- Befund (§ 82 Abs 2 Satz 1): Eine eingebrachte, geerbte oder geschenkte Ehewohnung wird einbezogen,
    wenn dies vereinbart wurde, der andere Ehegatte auf sie angewiesen ist oder ein gemeinsames Kind einen
    berücksichtigungswürdigen Bedarf hat, also bei jeder der drei Ausnahmen (und wenn kein Ausschluss
    nach Z 2 bis 4 vorliegt). -/
theorem geerbte_wohnung_mit_ausnahme_aufteilbar (s : Sache)
    (ha : s.art = .ehewohnung)
    (hx : s.einbeziehungVereinbart = true ∨ s.anderer_angewiesen = true ∨ s.kindBedarf = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true := by
  unfold aufteilbar ausnahmeWohnung
  rcases hx with h | h | h <;> simp [ha, h, h2, h3, h4]

/-- Befund: Die geerbte Ehewohnung, auf die der andere Ehegatte angewiesen ist, wird einbezogen (ein
    Fall der drei Ausnahmen). -/
theorem geerbte_wohnung_mit_bedarf_aufteilbar (s : Sache) (ha : s.art = .ehewohnung)
    (hb : s.anderer_angewiesen = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true :=
  geerbte_wohnung_mit_ausnahme_aufteilbar s ha (Or.inr (Or.inl hb)) h2 h3 h4

/-- Befund (§ 82 Abs 2 Satz 2): Der eingebrachte, geerbte oder geschenkte Hausrat wird einbezogen, wenn
    der andere Ehegatte auf seine Weiterbenützung angewiesen ist (und kein Ausschluss nach Z 2 bis 4
    vorliegt). -/
theorem geerbter_hausrat_mit_bedarf_aufteilbar (s : Sache) (ha : s.art = .hausrat)
    (hb : s.anderer_angewiesen = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true := by
  unfold aufteilbar
  simp [ha, hb, h2, h3, h4]

/-- Beispiele: gemeinsam angespartes Konto und gemeinsames Auto sind aufteilbar, das geschenkte Auto
    und die geerbte Wohnung (ohne Ausnahme) nicht, die geerbte Wohnung mit Kindesbedarf schon. -/
example :
    aufteilbar { art := .ersparnis } = true ∧
    aufteilbar { art := .gebrauchsvermoegen } = true ∧
    aufteilbar { art := .gebrauchsvermoegen, eingebrachtOderGeerbtOderGeschenkt := true } = false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } = false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true }
      = true ∧
    aufteilbar { art := .hausrat, eingebrachtOderGeerbtOderGeschenkt := true, anderer_angewiesen := true }
      = true ∧
    aufteilbar { art := .gebrauchsvermoegen, zuUnternehmen := true } = false := by
  decide

/-! ## Ausgleichszahlung, Verringerung und Frist -/

/-- § 83 Abs 1 mit der Quote als Parameter: Die Aufteilungsmasse (Summe der Werte, die A und B
    zugeteilt bekommen) steht A zu `quoteA` Prozent zu. Gibt zurück, was A an B zahlen muss
    (negativ: B zahlt an A), in Cent. Der Anteil von A wird abgerundet (ganze Cent). -/
def ausgleichszahlungAnB (zuA zuB : Int) (quoteA : Nat) : Int :=
  zuA - (zuA + zuB) * (quoteA : Int) / 100

/-- Befund: Die Ausgleichszahlung ändert die Gesamtsumme nicht: A behält `zuA - z`, B bekommt `zuB + z`. -/
theorem ausgleich_erhaelt_masse (zuA zuB : Int) (q : Nat) :
    (zuA - ausgleichszahlungAnB zuA zuB q) + (zuB + ausgleichszahlungAnB zuA zuB q) = zuA + zuB := by
  omega

/-- Befund: Bei Hälfte-Hälfte und gleich großen Zuteilungen ist nichts zu zahlen. -/
theorem keine_zahlung_bei_gleichheit (x : Int) : ausgleichszahlungAnB x x 50 = 0 := by
  simp [ausgleichszahlungAnB]
  omega

/-- Beispiel: Erhält A Werte von 300 000 € und B 100 000 €, so zahlt A bei Hälfte 100 000 € an B. -/
example : ausgleichszahlungAnB 30000000 10000000 50 = 10000000 := by decide

/-- § 91 Abs 1 EheG: Wird eine Verringerung (etwa Verschwendung, Verschenken) in die Aufteilung
    einbezogen? Sie muss frühestens zwei Jahre vor Klage (oder vor Aufhebung der Lebensgemeinschaft)
    erfolgt sein, ohne Zustimmung des anderen, und der bisherigen Gestaltung der Lebensverhältnisse
    widersprechen (Wertung, Parameter). `monateVorKlage`: die zwischen Verringerung und Klage (bzw.
    Aufhebung) verstrichenen Monate, **ohne den Tag gleicher Benennung** (Verringerung am 5. 4. 2024, Klage am
    5. 4. 2026: 23 Monate; am 6. 4. 2026: 24); die Grenze ist `< 24`. -/
def verringerungEinzubeziehen (monateVorKlage : Nat) (zugestimmt widerspricht : Bool) : Bool :=
  decide (monateVorKlage < 24) && !zugestimmt && widerspricht

/-- § 95 EheG mit § 902 ABGB: Das rechnerische Ende der Jahresfrist: der Tag gleicher Benennung ein Jahr nach dem Eintritt
    der Rechtskraft (dieser Tag zählt nicht; beim 29. Februar der 28.). -/
def jahresEnde95 (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 1

/-- **§ 95 EheG mit §§ 902, 903 ABGB:** Liegt der Tag `tag` noch in der Jahresfrist ab `rechtskraft`? Bis zum rechnerischen Ende
    `ja`. Fällt es auf einen Samstag, Sonntag oder Feiertag, noch bis zum nächsten Werktag `ja` (OGH 2 Ob 636/90 zum
    Sonntag; `Regel.zivilrecht`), am Karfreitag bis dahin `offen`; danach `nein`. `rechtskraft` ist der Tag, an dem die
    Rechtskraft eintritt; er kann für jede Partei ein anderer sein (Eingabe). Endet das Jahr rechnerisch vor dem
    1. Jänner 2000, sind die vier Tage danach `offen`, jeder spätere `nein` (`Grundlagen.MaterielleFrist.inFrist`).
    `hemmungBehauptet`: Wird behauptet, dass die Frist gehemmt oder unterbrochen war (§ 1497 ABGB analog, OGH RS0034613; etwa durch
    Vergleichsverhandlungen, OGH 1 Ob 536/92)? Dann ist nach dem Ende `offen`, was sonst `nein` wäre; die Dauer rechnet das
    Modell nicht. -/
def inJahresfrist95 (k : Fristkalender) (rechtskraft tag : Datum) (hemmungBehauptet : Bool) : Wertung :=
  AustrianLawLean.Grundlagen.MaterielleFrist.neinWirdOffen (AustrianLawLean.ABGB.VerjaehrungKlage.inKlagefrist k rechtskraft (jahresEnde95 rechtskraft) tag) hemmungBehauptet

/-- **§ 95 EheG:** Bleibt der Anspruch bestehen? Nur, wenn er binnen einem Jahr nach Eintritt der Rechtskraft durch Vertrag oder
    Vergleich anerkannt oder gerichtlich geltend gemacht wird (`inJahresfrist95`). `tag`: der Tag der Anerkennung oder der Tag,
    an dem der Antrag **bei Gericht einlangt**; die Postaufgabe reicht nicht (OGH 4 Ob 285/04x, nicht tragend). Ohne Anerkennung oder
    Geltendmachung `nein`. Ist eine Hemmung oder Unterbrechung behauptet (`hemmungBehauptet`), nach dem Jahr `offen`. -/
def anspruchBleibt (k : Fristkalender) (rechtskraft tag : Datum) (anerkanntOderGeltendGemacht hemmungBehauptet : Bool) :
    Wertung :=
  if anerkanntOderGeltendGemacht then inJahresfrist95 k rechtskraft tag hemmungBehauptet else .nein

/-- Befund: Nach Ablauf des Jahres bleibt der Anspruch ohne behauptete Hemmung oder Unterbrechung nie bestehen, für jeden Kalender und jede Rechtskraft: `tag` liegt nach
    dem rechnerischen Ende (`hr`) und nach dem spätesten Ende der Verschiebung (`hs`); das Jahr endet 2000 oder später. Die Voraussetzung `hc`: Die Rechtskraft liegt am
    30. April 2020 oder später, oder das Jahr ist samt Verschiebung vor dem 22. März 2020 abgelaufen. Sonst kann die Hemmung nach § 2 1. COVID-19-JuBG mitzählen. -/
theorem aufteilung_nach_einem_jahr_erloschen (k : Fristkalender) (r t : Datum) (b : Bool)
    (h2000 : 2000 ≤ (jahresEnde95 r).jahr) (hr : Datum.lt (jahresEnde95 r) t = true)
    (hs : (Regel.zivilrecht.ende k (jahresEnde95 r).toTag).spaet < t.toTag) (hc : AustrianLawLean.AHG.Haftung.covidBis ≤ r.toTag ∨
      (Regel.zivilrecht.ende k (jahresEnde95 r).toTag).spaet < AustrianLawLean.AHG.Haftung.covidVon) :
    anspruchBleibt k r t b false = .nein := by
  have hk : ABGB.VerjaehrungKlage.inKlagefrist k r (jahresEnde95 r) t = Grundlagen.MaterielleFrist.inFrist k (jahresEnde95 r) t := by
    cases hc with
    | inl h => exact ABGB.VerjaehrungKlage.covid_ohne_bedeutung k r (jahresEnde95 r) t h
    | inr h => exact ABGB.VerjaehrungKlage.covid_ohne_bedeutung_davor k r (jahresEnde95 r) t h
  cases b <;> simp [anspruchBleibt, inJahresfrist95, hk, Grundlagen.MaterielleFrist.neinWirdOffen, Grundlagen.MaterielleFrist.nach_verschiebung_abgelaufen k _ t h2000 hr hs]

/-- Befund (§ 1497 ABGB analog, OGH RS0034613): Ist eine Hemmung oder Unterbrechung behauptet, sagt das Modell bei einem
    anerkannten oder geltend gemachten Anspruch nie, er sei erloschen, für jeden Kalender und jeden Tag. -/
theorem hemmung_behauptet_nie_erloschen (k : Fristkalender) (r t : Datum) : anspruchBleibt k r t true true ≠ .nein := by
  cases h : ABGB.VerjaehrungKlage.inKlagefrist k r (jahresEnde95 r) t <;> simp [anspruchBleibt, inJahresfrist95, Grundlagen.MaterielleFrist.neinWirdOffen, h]

/-- Befund: Bis zum rechnerischen Ende wahrt jede Anerkennung oder Geltendmachung den Anspruch, für jeden Kalender und jedes
    Jahr. -/
theorem bis_zum_jahrestag_gewahrt (k : Fristkalender) (r t : Datum) (b : Bool) (h : Datum.le t (jahresEnde95 r) = true) :
    anspruchBleibt k r t true b = .ja := by
  simp [anspruchBleibt, inJahresfrist95, ABGB.VerjaehrungKlage.inKlagefrist, h, Grundlagen.MaterielleFrist.neinWirdOffen]

/-- **Ende an einem Sonntag, der Fall aus OGH 2 Ob 636/90 auf andere Jahre übertragen:** Gerechnet sind die Rechtskraft am
    22. Jänner 2016 und das Ende am Sonntag, 22. Jänner 2017, nicht die Daten der Entscheidung. Dort trat die Rechtskraft am
    22. Jänner 1988 ein, das Jahr endete am Sonntag, 22. Jänner 1989, und der Antrag langte am Montag, 23. Jänner 1989, noch
    rechtzeitig ein. Grund der Übertragung: Die Tageszählung beginnt am 1. Jänner 2000; 2017 fällt jeder Tag auf denselben
    Wochentag wie 1989. Am Montag `ja`, am Dienstag `nein`. Mit den
    echten Daten ist der 23. Jänner 1989 im Modell `offen`. -/
theorem jahresfrist_sonntag_nachgebildet :
    anspruchBleibt argKalender ⟨2016, 1, 22⟩ ⟨2017, 1, 22⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2016, 1, 22⟩ ⟨2017, 1, 23⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2016, 1, 22⟩ ⟨2017, 1, 24⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨1988, 1, 22⟩ ⟨1989, 1, 23⟩ true false = .offen := by
  decide +kernel

/-- **Andere freie Tage am Ende (Folgerung):** Feiertag Dienstag, 8. Dezember 2026: noch am 9. `ja`, am 10. `nein`. Samstag,
    12. Dezember 2026: noch am Montag, 14., `ja`, am 15. `nein`. Karfreitag, 3. April 2026: bis Dienstag nach Ostern, 7. April,
    `offen`, am 8. `nein`. -/
theorem jahresfrist_freie_tage :
    anspruchBleibt argKalender ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2025, 12, 8⟩ ⟨2026, 12, 10⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨2025, 12, 12⟩ ⟨2026, 12, 14⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2025, 12, 12⟩ ⟨2026, 12, 15⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 3⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 7⟩ true false = .offen ∧
    anspruchBleibt argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 8⟩ true false = .nein := by
  decide +kernel

/-- **Ende an einem Werktag:** Rechtskraft am 15. März 2027: am Mittwoch, 15. März 2028, `ja`, am 16. `nein`; ohne Anerkennung oder
    Geltendmachung `nein`. Rechtskraft am 29. Februar 2024: Ende am Freitag, 28. Februar 2025. -/
theorem jahresfrist_werktag :
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2027, 6, 1⟩ false false = .nein ∧
    anspruchBleibt argKalender ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ true false = .nein := by
  decide +kernel

/-- **Grenze der Tageszählung:** Endet das Jahr am 31. Dezember 1999, ist der letzte Tag selbst `ja`, der 1. bis 4. Jänner 2000 `offen`,
    der 5. `nein`. Endet es am Samstag, 1. Jänner 2000, wird gerechnet: am Montag, 3. Jänner, `ja`, am 4. `nein`. -/
theorem jahresfrist_vor_2000 :
    anspruchBleibt argKalender ⟨1998, 12, 31⟩ ⟨1999, 12, 31⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨1998, 12, 31⟩ ⟨2000, 1, 1⟩ true false = .offen ∧
    anspruchBleibt argKalender ⟨1998, 12, 31⟩ ⟨2000, 1, 4⟩ true false = .offen ∧
    anspruchBleibt argKalender ⟨1998, 12, 31⟩ ⟨2000, 1, 5⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨1999, 1, 1⟩ ⟨2000, 1, 3⟩ true false = .ja ∧
    anspruchBleibt argKalender ⟨1999, 1, 1⟩ ⟨2000, 1, 4⟩ true false = .nein := by
  decide +kernel

/-- **Behauptete Hemmung oder Unterbrechung:** Rechtskraft am 15. März 2027, Antrag am 20. April 2028: ohne Behauptung `nein`, mit
    Behauptung `offen`; am 15. März 2028 in beiden Fällen `ja`; ohne Anerkennung oder Geltendmachung auch mit Behauptung `nein`. -/
theorem jahresfrist_hemmung :
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 4, 20⟩ true false = .nein ∧
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 4, 20⟩ true true = .offen ∧
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true true = .ja ∧
    anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ false true = .nein := by
  decide +kernel

example :
    verringerungEinzubeziehen 10 false true = true ∧
    verringerungEinzubeziehen 30 false true = false ∧
    verringerungEinzubeziehen 10 true true = false := by
  decide

/-- Grenzfälle der Monatszählung: 23 verstrichene Monate (am Tag gleicher Benennung zwei Jahre später) sind noch
    zulässig, 24 nicht mehr. -/
example :
    verringerungEinzubeziehen 23 false true = true ∧ verringerungEinzubeziehen 24 false true = false := by
  decide

end AustrianLawLean.EheG.Aufteilung
