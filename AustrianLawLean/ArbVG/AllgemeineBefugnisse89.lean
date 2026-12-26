import AustrianLawLean.Grundlagen.Wertung

/-!
# Allgemeine Befugnisse: Überwachung, Intervention, Arbeitsschutz, Frauenförderung, Wohlfahrt (§§ 89, 90, 92a, 92b und 93 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 89
(`NOR12112364`), § 90 (`NOR12097062`), § 92a (`NOR40245726`), § 92b (`NOR12115336`), § 93 (`NOR12097065`). Die §§ 91 und 92
(allgemeine Information, Beratung) stehen in `ArbVG.Mitwirkung`.

Zitate:
* **§ 89 Satz 1 ArbVG:** „Der Betriebsrat hat das Recht, die Einhaltung der die Arbeitnehmer des Betriebes betreffenden Rechtsvorschriften zu überwachen.“
* **§ 89 Z 1 Satz 1 ArbVG:** „Der Betriebsrat ist berechtigt, in die vom Betrieb geführten Aufzeichnungen über die Bezüge der Arbeitnehmer und die zur Berechnung dieser Bezüge erforderlichen Unterlagen Einsicht zu nehmen, sie zu überprüfen und die Auszahlung zu kontrollieren.“
* **§ 89 Z 2 Satz 1 ArbVG:** „der Betriebsrat hat die Einhaltung der für den Betrieb geltenden Kollektivverträge, der Betriebsvereinbarungen und sonstiger arbeitsrechtlicher Vereinbarungen zu überwachen.“
* **§ 89 Z 2 Satz 2 ArbVG:** „Er hat darauf zu achten, daß die für den Betrieb geltenden Kollektivverträge im Betrieb aufgelegt (§ 15) und die Betriebsvereinbarungen angeschlagen oder aufgelegt (§ 30 Abs. 1) werden.“
* **§ 89 Z 3 Satz 1 ArbVG:** „der Betriebsrat hat die Durchführung und Einhaltung der Vorschriften über den Arbeitnehmerschutz, über die Sozialversicherung, über eine allfällige betriebliche Altersversorgung einschließlich der Wertpapierdeckung für Pensionszusagen (§ 11 Betriebspensionsgesetz, BGBl. Nr. 282/1990, in der jeweils geltenden Fassung) sowie über die Berufsausbildung zu überwachen.“
* **§ 89 Z 3 Satz 2 ArbVG:** „Zu diesem Zweck kann der Betriebsrat die betrieblichen Räumlichkeiten, Anlagen und Arbeitsplätze besichtigen.“
* **§ 89 Z 3 Satz 3 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat von jedem Arbeitsunfall unverzüglich in Kenntnis zu setzen.“
* **§ 89 Z 3 Satz 4 ArbVG:** „Betriebsbesichtigungen im Zuge behördlicher Verfahren, durch die Interessen der Arbeitnehmerschaft (§ 38) des Betriebes (Unternehmens) berührt werden, sowie Betriebsbesichtigungen, die von den zur Überwachung der Arbeitnehmerschutzvorschriften berufenen Organen oder die mit deren Beteiligung durchgeführt werden, ist der Betriebsrat beizuziehen.“
* **§ 89 Z 3 Satz 5 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat von einer anberaumten Verhandlung sowie von der Ankunft eines behördlichen Organs in diesen Fällen unverzüglich zu verständigen;“
* **§ 89 Z 4 ArbVG:** „werden im Betrieb Personalakten geführt, so ist dem Betriebsrat bei Einverständnis des Arbeitnehmers Einsicht in dessen Personalakten zu gewähren.“
* **§ 90 Abs 1 Satz 1 ArbVG:** „Der Betriebsrat hat das Recht, in allen Angelegenheiten, die die Interessen der Arbeitnehmer berühren, beim Betriebsinhaber und erforderlichenfalls bei den zuständigen Stellen außerhalb des Betriebes entsprechende Maßnahmen zu beantragen und die Beseitigung von Mängeln zu verlangen.“
* **§ 90 Abs 2 ArbVG:** „Der Betriebsinhaber ist verpflichtet, den Betriebsrat auf dessen Verlangen in allen Angelegenheiten, die die Interessen der Arbeitnehmer des Betriebes berühren, anzuhören.“
* **§ 92a Abs 1 Satz 1 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat in allen Angelegenheiten der Sicherheit und des Gesundheitsschutzes rechtzeitig anzuhören und mit ihm darüber zu beraten.“
* **§ 92a Abs 2 Z 5 ArbVG:** „den Betriebsrat über Grenzwertüberschreitungen sowie deren Ursachen und über die getroffenen Maßnahmen unverzüglich zu informieren,“
* **§ 92a Abs 3 Satz 1 ArbVG:** „Der Betriebsinhaber hat mit dem Betriebsrat über die beabsichtigte Bestellung oder Abberufung von Sicherheitsfachkräften, Arbeitsmedizinern sowie von Personen zu beraten, die für die Erste Hilfe, die Brandbekämpfung und Evakuierung zuständig sind weiters über die beabsichtigte Beiziehung eines arbeitsmedizinischen Fachdienstes,, außer wenn die beabsichtigte Maßnahme im Arbeitsschutzausschuß behandelt wird.“
* **§ 92a Abs 3 Satz 3 ArbVG:** „Eine ohne Beratung mit dem Betriebsrat oder Behandlung im Arbeitsschutzausschuß vorgenommene Bestellung von Sicherheitsfachkräften und Arbeitsmedizinern ist rechtsunwirksam.“
* **§ 92a Abs 4 Satz 1 ArbVG:** „Der Betriebsrat kann seine Befugnisse nach Abs. 1 Z 1 bis 3 an die im Betrieb bestellten Sicherheitsvertrauenspersonen delegieren.“
* **§ 92a Abs 4 Satz 3 ArbVG:** „Der Beschluß ist den Sicherheitsvertrauenspersonen sowie dem Betriebsinhaber unverzüglich mitzuteilen und wird erst mit deren Verständigung rechtswirksam.“
* **§ 92b Abs 1 Satz 1 ArbVG:** „Der Betriebsinhaber hat mit dem Betriebsrat im Rahmen der Beratung nach § 92 Maßnahmen der betrieblichen Frauenförderung bzw. der Vereinbarkeit von Betreuungspflichten und Beruf zu beraten.“
* **§ 92b Abs 2 Satz 1 ArbVG:** „Der Betriebsrat hat das Recht, Vorschläge in diesen Angelegenheiten zu erstatten und Maßnahmen zu beantragen.“
* **§ 92b Abs 2 Satz 2 ArbVG:** „Der Betriebsinhaber ist verpflichtet, mit dem Betriebsrat über dessen Vorschläge und Anträge zu beraten.“
* **§ 92b Abs 3 ArbVG:** „Maßnahmen der betrieblichen Frauenförderung sowie Maßnahmen zur besseren Vereinbarkeit von Betreuungspflichten und Beruf können in einer Betriebsvereinbarung geregelt werden.“
* **§ 93 ArbVG:** „Der Betriebsrat ist berechtigt, zugunsten der Arbeitnehmer und ihrer Familienangehörigen Unterstützungseinrichtungen sowie sonstige Wohlfahrtseinrichtungen zu errichten und ausschließlich zu verwalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz). Zum Datenschutz bei der Einsicht in Lohnlisten brachte die Volltextsuche
`Einsicht UND Lohnlisten UND Betriebsrat UND Datenschutz` (Justiz, Rechtssätze) keinen Treffer. VwGH (Rechtssätze, `ArbVG §89`)
fünf Treffer, zu `ArbVG §115` 16 Treffer.

* **RS0129697** (`ECLI:AT:OGH0002:2014:RS0129697`, 6ObA1/14m; 2025-02-27): »Die Befugnisse des Betriebsrates werden durch das DSG 2000 nicht berührt.«
* **RS0132546** (`ECLI:AT:OGH0002:2019:RS0132546`, 9ObA9/19t; 2023-06-28): »Der in der Generalklausel des § 89 ArbVG enthaltene Begriff „Rechtsvorschrift“ ist nicht auf Gesetz, Verordnung oder Kollektivvertrag, Satzung, Mindestlohn oder Betriebsvereinbarungen beschränkt, sondern umfassender auch im Sinne von betrieblichen Übungen, die zumindest einen Teil der Belegschaft betreffen, zu verstehen.«
* **RS0117802** (`ECLI:AT:OGH0002:2003:RS0117802`, 9ObA3/03m; 2003-06-04): »Das in § 89 Z 1 ArbVG geregelte Einsichtsrecht muss jedenfalls solange als ausreichend gewährleistet angesehen werden, als die als Datenträger vorhandenen, vom Einsichtsrecht umfassten Aufzeichnungen als - mit den Originaldaten völlig übereinstimmende - Ausdrucke zur Verfügung gestellt werden. Die Einräumung eines direkten Programmzugriffs ist von diesem Einsichtsrecht nicht umfasst.«
* **RS0051109** (`ECLI:AT:OGH0002:1988:RS0051109`, 9ObA147/88; 1988-08-31): »Eine Befugnis zu einem Eingriff in von der Rechtsordnung geschützte Interessen des Arbeitgebers kann aus den Bestimmungen über die Betriebsverfassung nicht abgeleitet werden.« Einordnung: Grenze jeder Befugnis, nicht gerechnet.
* **RS0035156** (`ECLI:AT:OGH0002:1981:RS0035156`, 4Ob24/81; 2014-01-29): »Der Betriebsrat ist nicht der (gesetzliche) Vertreter der Belegschaft oder einzelner Arbeitnehmer in Bezug auf deren privatrechtliche Ansprüche« Einordnung: Grenze der Intervention des § 90; trägt `interventionKlagebefugnis`.
* **RS0127819** (`ECLI:AT:OGH0002:2012:RS0127819`, 8ObA31/11h; 2012-04-24): »§ 92a Abs 3 Satz 3 ArbVG, der die Folgen der Unterlassung der Befassung des Betriebsrats und des Arbeitsschutzausschusses regelt, bezieht die Sanktion der Unwirksamkeit nur auf die Bestellung von Sicherheitsfachkräften und Arbeitsmedizinern, nicht aber auf deren Abberufung.« Trägt `bestellungUnwirksam`.
* **RS0114761** (`ECLI:AT:OGH0002:2001:RS0114761`, 8ObA182/00y; 2005-06-30): »Auch Wohlfahrtsaktivitäten zugunsten in den Ruhestand getretener ehemaliger Arbeitnehmer und ihrer Angehöriger (Sterbekasse) sind dem Betriebsratsfonds zuzurechnen.« Einordnung: betrifft die Zurechnung zum Betriebsratsfonds; dass § 93 Einrichtungen auch für Ehemalige erlaubt, ist eine **Folgerung** (im Modell offen).
* **VwGH 1844/77** (`ECLI:AT:VWGH:1979:1977001844.X01`, 1979-07-06): »Die Frage, ob der einzelne Arbeitnehmer im einigungsämtlichen Verfahren subjektive Rechte verfolgen kann, wird in dem konkreten Fall bejaht.« Einordnung: zu § 89 Z 4 und § 115 Abs 4; Verfahrensfrage, nicht gerechnet. Ein zweiter Rechtssatz derselben Entscheidung (`ECLI:AT:VWGH:1979:1977001844.X02`) zur Offenlegung vertraulicher Daten: Verstoß gegen § 115 Abs 4 letzter Satz.

## Spannungen

## Befunde

* **Einsicht in Personalakten nur mit Einverständnis (`arbvg_personalakt_einverstaendnis`):** Für die Aufzeichnungen über die
  Bezüge (§ 89 Z 1) verlangt das Gesetz kein Einverständnis, für den Personalakt (§ 89 Z 4) schon.
* **Abberufung bleibt wirksam (`arbvg_bestellung_unwirksam_faelle`):** Ohne Beratung unwirksam ist nur die Bestellung von
  Sicherheitsfachkräften und Arbeitsmedizinern, nicht die Abberufung und nicht die Bestellung anderer Personen.
* **Beiziehung bei behördlichen Besichtigungen nur unter Voraussetzung (`arbvg_ueberwachung_faelle`):** Bei behördlichen
  Verfahren nur, wenn Interessen der Arbeitnehmerschaft berührt werden; bei Kontrollen des Arbeitnehmerschutzes immer.

**Annahmen:** ‚Kann besichtigen‘ und ‚ist berechtigt‘ sind als Befugnis, ‚hat zu gewähren‘ und ‚ist verpflichtet‘ als Pflicht
gerechnet; ob eine Angelegenheit die Interessen der Arbeitnehmer berührt, ist Wertung des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p89/t1/satz2: Einleitungssatz zur Aufzählung der Befugnisse.
* @nicht-modelliert p89/z1/satz2: Erstreckung der Einsicht auf andere durch Rechtsvorschriften vorgesehene Aufzeichnungen; in `einsichtAufzeichnungen` als eigene Art erfasst.
* @nicht-modelliert p89/z2/satz2: Kollektivverträge auflegen, Betriebsvereinbarungen aushängen: Gegenstand einer Aufsicht ohne eigene Rechnung.
* @nicht-modelliert p89/z3/satz1: Überwachung der Vorschriften über Arbeitnehmerschutz, Sozialversicherung, Altersversorgung und Berufsausbildung; Befugnis ohne Voraussetzung.
* @nicht-modelliert p89/z3/satz2: Besichtigungsrecht zum Zweck der Überwachung; bloße Befugnis.
* @nicht-modelliert p89/z2/satz3: Erstreckung der Überwachung der Auflage auf Rechtsvorschriften anderer Gesetze; kein eigener Tatbestand.
* @nicht-modelliert p90/abs1/satz2: Einleitungssatz zur Aufzählung der Interventionsrechte.
* @nicht-modelliert p90/abs1/z1: Anträge zur Einhaltung der Rechtsvorschriften; Antragsrecht ohne Entscheidungsfolge.
* @nicht-modelliert p90/abs1/z2: Vorschläge zu Arbeitsbedingungen, Ausbildung und Unfallverhütung; Antragsrecht ohne Entscheidungsfolge.
* @nicht-modelliert p90/abs1/z3: sonstige Maßnahmen zugunsten der Arbeitnehmer; Antragsrecht ohne Entscheidungsfolge.
* @nicht-modelliert p92a/abs1/satz1: Anhörung und Beratung in Sicherheitsfragen; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs1/z1: Anhörung bei neuen Technologien; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs1/z3: Beteiligung an Gefahrenermittlung und Unterweisung; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z5: Information über Grenzwertüberschreitungen; bloße Wiedergabe.
* @nicht-modelliert p92a/abs1/satz2: Einleitungssatz zu Z 1 bis 3.
* @nicht-modelliert p92a/abs1/z2: Beteiligung bei der Auswahl der Schutzausrüstung; Beteiligungsform ohne Rechtsfolge im Text, die Delegierung rechnet `delegierbar`.
* @nicht-modelliert p92a/abs2/satz1: Einleitungssatz zur Aufzählung der Informationspflichten.
* @nicht-modelliert p92a/abs2/z1: Zugang zu Sicherheits- und Gesundheitsschutzdokumenten und Unfallaufzeichnungen; Herausgabepflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z2: Unterlagen zur Arbeitsgestaltung; Herausgabepflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z3: Ergebnisse von Messungen und Untersuchungen; Herausgabepflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z4: Aufzeichnungen über Arbeitsstoffe und Lärm; Herausgabepflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z6: Information über Auflagen und Anhörung; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z7: Anhörung zu Informationen über Gefahren; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs2/z8: Anhörung zur Information betriebsfremder Arbeitgeber; Pflicht ohne Voraussetzung.
* @nicht-modelliert p92a/abs3/satz2: Recht, das Arbeitsinspektorat zu den Beratungen beizuziehen; Erlaubnis ohne Voraussetzung.
* @nicht-modelliert p92a/abs4/satz2: Verweis auf § 68 (Beschlussfassung des Betriebsrates).
* @nicht-modelliert p92a/abs5: Verweis auf § 68 für Entsendungen in den Arbeitsschutzausschuss.
* @nicht-modelliert p92b/abs1/satz2: Beispielhafte Aufzählung der Frauenfördermaßnahmen (‚insbesondere‘); offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89, 90, 92a, 92b, 93 ArbVG, OGH RS0127819 | `arbvg_einsicht_faelle`, `arbvg_personalakt_einverstaendnis`, `arbvg_bestellung_unwirksam_faelle`, `arbvg_delegierung_faelle`

namespace AustrianLawLean.ArbVG.AllgemeineBefugnisse89

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Unterlagen, um deren Einsicht es geht. -/
inductive Unterlage where
  /-- Aufzeichnungen über die Bezüge und die zur Berechnung erforderlichen Unterlagen (§ 89 Z 1 Satz 1). -/
  | bezuege
  /-- Andere die Arbeitnehmer betreffende Aufzeichnungen, deren Führung Rechtsvorschriften vorsehen (§ 89 Z 1 Satz 2). -/
  | gesetzlichVorgesehen
  /-- Personalakt eines Arbeitnehmers (§ 89 Z 4); `einverstanden` = Einverständnis dieses Arbeitnehmers. -/
  | personalakt (einverstanden : Bool)

/-- **§ 89 Z 1 und 4:** Hat der Betriebsrat ein Einsichtsrecht in diese Unterlage?
    @key 10008329/p89/z1/satz1
    @key 10008329/p89/z4 -/
def einsichtRecht : Unterlage → Bool
  | .bezuege => true
  | .gesetzlichVorgesehen => true
  | .personalakt einverstanden => einverstanden

/-- **§ 89 Z 1 mit RS0117802:** Ist das Einsichtsrecht durch vollständig übereinstimmende Ausdrucke erfüllt? Ein direkter
    Programmzugriff ist nicht geschuldet. -/
def einsichtDurchAusdruck (stimmtVollstaendigUeberein : Bool) : Bool := stimmtVollstaendigUeberein

/-- **§ 89 Z 2:** Überwachungsgegenstände: Kollektivverträge, Betriebsvereinbarungen, sonstige arbeitsrechtliche Vereinbarungen
    (und nach RS0132546 betriebliche Übungen zumindest eines Teils der Belegschaft).
    @key 10008329/p89/t1/satz1
    @key 10008329/p89/z2/satz1 -/
def ueberwachungsGegenstand (kv betriebsvereinbarung arbeitsrechtlicheVereinbarung betrieblicheUebung rechtsvorschrift : Bool) :
    Bool := kv || betriebsvereinbarung || arbeitsrechtlicheVereinbarung || betrieblicheUebung || rechtsvorschrift

/-- Ereignisse, an die § 89 Z 3 Pflichten des Betriebsinhabers knüpft. -/
inductive Ereignis where
  /-- Ein Arbeitsunfall ist geschehen. -/
  | arbeitsunfall
  /-- Betriebsbesichtigung: berührt sie Interessen der Arbeitnehmerschaft (§ 38), und wird sie von den Organen des
      Arbeitnehmerschutzes oder mit deren Beteiligung durchgeführt? -/
  | behoerdlicheBesichtigung (interessenBeruehrt : Wertung) (durchArbeitnehmerschutz : Bool)

/-- Folge eines Ereignisses für den Betriebsinhaber. -/
structure Verstaendigung where
  /-- Unverzügliche Verständigung des Betriebsrates. -/
  unverzueglich : Wertung
  /-- Der Betriebsrat ist beizuziehen. -/
  beiziehen : Wertung
  deriving DecidableEq

/-- **§ 89 Z 3 Satz 3 bis 5:** Nach Arbeitsunfall unverzüglich informieren; zu behördlichen Besichtigungen beiziehen und
    unverzüglich verständigen, wenn Interessen der Arbeitnehmerschaft berührt werden oder der Arbeitnehmerschutz besichtigt.
    @key 10008329/p89/z3/satz3
    @key 10008329/p89/z3/satz4
    @key 10008329/p89/z3/satz5 -/
def pflichtenBei : Ereignis → Verstaendigung
  | .arbeitsunfall => ⟨ja, nein⟩
  | .behoerdlicheBesichtigung interessen arbeitnehmerschutz =>
    let b := oder (ofBool arbeitnehmerschutz) interessen
    ⟨b, b⟩

/-- **§ 90 Abs 1 Satz 1 und Abs 2:** Antrag und Anhörung: in allen Angelegenheiten, die die Interessen der Arbeitnehmer
    berühren; anzuhören ist auf Verlangen.
    @key 10008329/p90/abs1/satz1
    @key 10008329/p90/abs2 -/
def anhoerungPflicht (beruehrtArbeitnehmerinteressen : Wertung) (verlangt : Bool) : Wertung :=
  und beruehrtArbeitnehmerinteressen (ofBool verlangt)

/-- **RS0035156:** Darf der Betriebsrat privatrechtliche Ansprüche einzelner Arbeitnehmer geltend machen? Nur mit eigenem
    privatrechtlich begründeten Akt (zum Beispiel Abtretung). -/
def interventionKlagebefugnis (eigenerPrivatrechtlicherAkt : Bool) : Bool := eigenerPrivatrechtlicherAkt

/-- Wer bestellt oder abberufen werden soll. -/
inductive Funktion where
  /-- Sicherheitsfachkraft. -/
  | sicherheitsfachkraft
  /-- Arbeitsmediziner. -/
  | arbeitsmediziner
  /-- Erste Hilfe, Brandbekämpfung oder Evakuierung. -/
  | ersteHilfeBrandschutz

/-- **§ 92a Abs 3 Satz 3 mit RS0127819:** Unwirksam ist die Bestellung von Sicherheitsfachkräften und Arbeitsmedizinern ohne
    Beratung mit dem Betriebsrat und ohne Behandlung im Arbeitsschutzausschuss; Abberufung und andere Personen nicht.
    @key 10008329/p92a/abs3/satz1
    @key 10008329/p92a/abs3/satz3 -/
def bestellungUnwirksam (f : Funktion) (bestellung beraten imAusschuss : Bool) : Bool :=
  bestellung && !beraten && !imAusschuss &&
    match f with
    | .sicherheitsfachkraft => true
    | .arbeitsmediziner => true
    | .ersteHilfeBrandschutz => false

/-- **§ 92a Abs 4:** Delegieren kann der Betriebsrat nur die Befugnisse nach Abs 1 Z 1 bis 3; wirksam erst mit Verständigung der
    Sicherheitsvertrauenspersonen und des Betriebsinhabers.
    @key 10008329/p92a/abs4/satz1
    @key 10008329/p92a/abs4/satz3 -/
def delegierungWirksam (ziffer : Nat) (absatz : Nat) (verstaendigtSvpUndInhaber : Bool) : Bool :=
  absatz == 1 && [1, 2, 3].contains ziffer && verstaendigtSvpUndInhaber

/-- **§ 92b:** Beraten muss der Betriebsinhaber über Frauenförderung und Vereinbarkeit sowie über Vorschläge und Anträge des
    Betriebsrates; regeln lässt sich das in einer Betriebsvereinbarung.
    @key 10008329/p92b/abs1/satz1
    @key 10008329/p92b/abs2/satz1
    @key 10008329/p92b/abs2/satz2
    @key 10008329/p92b/abs3 -/
def frauenfoerderungBeratungspflicht (imRahmenDerBeratung92 vorschlagOderAntrag : Bool) : Bool :=
  imRahmenDerBeratung92 || vorschlagOderAntrag

/-- **§ 93:** Der Betriebsrat darf Wohlfahrtseinrichtungen „zugunsten der Arbeitnehmer und ihrer Familienangehörigen“ errichten
    und allein verwalten. Nur für Ehemalige: offen (Folgerung aus RS0114761, das die Zurechnung zum Fonds betrifft).
    @key 10008329/p93/t1 -/
def wohlfahrtseinrichtungZulaessig (arbeitnehmerOderAngehoerige ehemaligeOderAngehoerige : Bool) : Wertung :=
  if arbeitnehmerOderAngehoerige then ja else if ehemaligeOderAngehoerige then offen else nein

/-! ## Grenzfälle -/

/-- **Satz (§ 89 Z 1):** Bezüge und gesetzlich vorgesehene Aufzeichnungen ohne Einverständnis; Ausdrucke genügen, wenn vollständig. -/
theorem arbvg_einsicht_faelle :
    einsichtRecht .bezuege = true ∧ einsichtRecht .gesetzlichVorgesehen = true ∧ einsichtDurchAusdruck true = true ∧
    einsichtDurchAusdruck false = false := by decide

/-- **Satz (§ 89 Z 4):** Personalakt nur mit Einverständnis des Arbeitnehmers. -/
theorem arbvg_personalakt_einverstaendnis :
    einsichtRecht (.personalakt true) = true ∧ einsichtRecht (.personalakt false) = false := by decide

/-- **Satz (§ 89 Z 2, 3):** Betriebliche Übung zählt; bei Arbeitsunfall nur Information; bei behördlichem Verfahren nur, wenn
    Interessen berührt sind, bei Arbeitnehmerschutz-Kontrollen immer. -/
theorem arbvg_ueberwachung_faelle :
    ueberwachungsGegenstand false false false true false = true ∧ ueberwachungsGegenstand false false false false false = false ∧
    (pflichtenBei .arbeitsunfall) = ⟨ja, nein⟩ ∧ (pflichtenBei (.behoerdlicheBesichtigung nein false)) = ⟨nein, nein⟩ ∧
    (pflichtenBei (.behoerdlicheBesichtigung ja false)) = ⟨ja, ja⟩ ∧ (pflichtenBei (.behoerdlicheBesichtigung nein true)) = ⟨ja, ja⟩ ∧
    (pflichtenBei (.behoerdlicheBesichtigung offen false)) = ⟨offen, offen⟩ := by decide

/-- **Satz (§ 90):** Anhören auf Verlangen; Klagen für Einzelne nur mit eigenem Akt. -/
theorem arbvg_intervention_faelle :
    anhoerungPflicht ja true = ja ∧ anhoerungPflicht ja false = nein ∧ anhoerungPflicht offen true = offen ∧
    interventionKlagebefugnis false = false := by decide

/-- **Satz (§ 92a Abs 3):** Bestellung ohne Beratung unwirksam; mit Ausschussbehandlung, als Abberufung oder für Erste Hilfe nicht. -/
theorem arbvg_bestellung_unwirksam_faelle :
    bestellungUnwirksam .sicherheitsfachkraft true false false = true ∧
    bestellungUnwirksam .arbeitsmediziner true false false = true ∧
    bestellungUnwirksam .sicherheitsfachkraft true false true = false ∧
    bestellungUnwirksam .arbeitsmediziner false false false = false ∧
    bestellungUnwirksam .ersteHilfeBrandschutz true false false = false := by decide

/-- **Satz (§ 92a Abs 4):** Nur Abs 1 Z 1 bis 3 und erst mit Verständigung; Abs 2 ist nicht delegierbar. -/
theorem arbvg_delegierung_faelle :
    delegierungWirksam 3 1 true = true ∧ delegierungWirksam 3 1 false = false ∧ delegierungWirksam 4 1 true = false ∧
    delegierungWirksam 1 2 true = false := by decide

/-- **Satz (§§ 92b, 93):** Beratung im Rahmen des § 92 oder auf Vorschlag; Einrichtung für Arbeitnehmer und Angehörige, nur für
    Ehemalige offen. -/
theorem arbvg_foerderung_wohlfahrt :
    frauenfoerderungBeratungspflicht false true = true ∧ frauenfoerderungBeratungspflicht false false = false ∧
    wohlfahrtseinrichtungZulaessig true false = ja ∧ wohlfahrtseinrichtungZulaessig false true = offen ∧
    wohlfahrtseinrichtungZulaessig false false = nein := by decide

/-- **Satz (§§ 89 Z 2, 3 und 92a Abs 4):** Jeder Überwachungsgegenstand genügt allein; beide Ereignisse lösen die unverzügliche
    Verständigung aus; delegierbar sind Z 1, 2 und 3. -/
theorem arbvg_befugnisse_einzeln :
    ueberwachungsGegenstand true false false false false = true ∧ ueberwachungsGegenstand false true false false false = true ∧
    ueberwachungsGegenstand false false true false false = true ∧ ueberwachungsGegenstand false false false false true = true ∧
    (pflichtenBei .arbeitsunfall).unverzueglich = ja ∧ (pflichtenBei (.behoerdlicheBesichtigung ja true)).unverzueglich = ja ∧
    delegierungWirksam 1 1 true = true ∧ delegierungWirksam 2 1 true = true := by decide

end AustrianLawLean.ArbVG.AllgemeineBefugnisse89
