import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Soziale Mitwirkung: Ausbildung, Wohlfahrt, Leistungsentgelt, Disziplin, Werkwohnung, Beförderung, einvernehmliche Auflösung (§§ 94 bis 104a ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 94
(`NOR12097066`), § 95 (`NOR12097067`), § 100 (`NOR12097074`), § 102 (`NOR12097076`), § 103 (`NOR12097077`), § 104
(`NOR12097078`), § 104a (`NOR12097079`), § 169 (`NOR12112274`). Die §§ 96 bis 99 und 101 stehen in `ArbVG.Betriebsvereinbarung`
und `ArbVG.Mitwirkung`. Die §§ 32 und 33 AVG stehen in `AVG.Fristen`.

Zitate:
* **§ 94 Abs 1 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat über geplante Maßnahmen der betrieblichen Berufsausbildung sowie der betrieblichen Schulung und Umschulung zum ehestmöglichen Zeitpunkt in Kenntnis zu setzen.“
* **§ 94 Abs 2 Satz 2 ArbVG:** „Der Betriebsinhaber ist verpflichtet, mit dem Betriebsrat über dessen Vorschläge und Anträge zu beraten.“
* **§ 94 Abs 3 Satz 1 ArbVG:** „Der Betriebsrat hat das Recht, an der Planung und Durchführung der betrieblichen Berufsausbildung sowie betrieblicher Schulungs- und Umschulungsmaßnahmen mitzuwirken.“
* **§ 94 Abs 6 Satz 3 ArbVG:** „Kommt zwischen Betriebsinhaber und Betriebsrat über den Abschluß, die Abänderung oder Aufhebung einer solchen Betriebsvereinbarung eine Einigung nicht zustande, entscheidet auf Antrag eines der Streitteile die Schlichtungsstelle.“
* **§ 94 Abs 8 ArbVG:** „Der Betriebsrat kann die Auflösung einer betriebs- oder unternehmenseigenen Schulungs- oder Bildungseinrichtung binnen vier Wochen beim Gericht anfechten, wenn sie den in einer Betriebsvereinbarung vorgesehenen Auflösungsgründen widerspricht oder, wenn solche Regelungen nicht bestehen, unter Abwägung der Interessen der Arbeitnehmer und des Betriebes nicht gerechtfertigt ist.“
* **§ 95 Abs 1 Satz 1 ArbVG:** „Der Betriebsrat hat das Recht, an der Verwaltung von betriebs- und unternehmenseigenen Wohlfahrtseinrichtungen teilzunehmen.“
* **§ 95 Abs 1 Satz 3 ArbVG:** „Kommt zwischen Betriebsinhaber und Betriebsrat über den Abschluß, die Abänderung oder Aufhebung einer solchen Betriebsvereinbarung eine Einigung nicht zustande, entscheidet auf Antrag eines der Streitteile die Schlichtungsstelle.“
* **§ 95 Abs 3 Satz 1 ArbVG:** „Der Betriebsrat kann die Auflösung einer betriebs- oder unternehmenseigenen Wohlfahrtseinrichtung binnen vier Wochen beim Gericht anfechten, wenn“
* **§ 95 Abs 3 Z 1 ArbVG:** „die Auflösung der Wohlfahrtseinrichtung den in einer Betriebsvereinbarung vorgesehenen Auflösungsgründen widerspricht, oder“
* **§ 95 Abs 3 Z 2 ArbVG:** „eine Betriebsvereinbarung über Gründe, die den Betriebsinhaber zur Auflösung einer Wohlfahrtseinrichtung berechtigen, nicht besteht, der Betriebsratsfonds (Zentralbetriebsratsfonds) oder die Arbeitnehmer zum Errichtungs- und Erhaltungsaufwand der Wohlfahrtseinrichtung erheblich beigetragen haben und die Auflösung unter Abwägung der Interessen der Arbeitnehmer und des Betriebes nicht gerechtfertigt ist.“
* **§ 100 ArbVG:** „Entgelte der in § 96 Abs. 1 Z 4 bezeichneten Art für einzelne Arbeitnehmer oder einzelne Arbeiten, die generell nicht vereinbart werden können, bedürfen, wenn zwischen Betriebsinhaber und Arbeitnehmer eine Einigung nicht zustandekommt, zu ihrer rechtswirksamen Festsetzung der Zustimmung des Betriebsrates.“
* **§ 102 Satz 2 ArbVG:** „Die Verhängung von Disziplinarmaßnahmen im Einzelfall ist nur zulässig, wenn sie in einem Kollektivvertrag oder in einer Betriebsvereinbarung (§ 96 Abs. 1 Z 1) vorgesehen ist; sie bedarf, sofern darüber nicht eine mit Zustimmung des Betriebsrates eingerichtete Stelle entscheidet, der Zustimmung des Betriebsrates.“
* **§ 103 ArbVG:** „Der Betriebsinhaber hat die beabsichtigte Vergabe einer Werkwohnung an einen Arbeitnehmer dem Betriebsrat ehestmöglich mitzuteilen und über Verlangen des Betriebsrates mit diesem zu beraten.“
* **§ 104 Abs 1 Satz 1 ArbVG:** „Der Betriebsinhaber hat die beabsichtigte Beförderung eines Arbeitnehmers dem Betriebsrat ehestmöglich mitzuteilen und über Verlangen des Betriebsrates mit diesem zu beraten.“
* **§ 104 Abs 2 ArbVG:** „Unter Beförderung im Sinne des Abs. 1 ist jede Anhebung der Verwendung im Betrieb zu verstehen, die mit einer Höherreihung im Entlohnungsschema oder ansonsten mit einer Erhöhung des Entgeltes verbunden ist.“
* **§ 104a Abs 1 ArbVG:** „Verlangt der Arbeitnehmer vor der Vereinbarung einer einvernehmlichen Auflösung des Arbeitsverhältnisses gegenüber dem Betriebsinhaber nachweislich, sich mit dem Betriebsrat zu beraten, so kann innerhalb von zwei Arbeitstagen nach diesem Verlangen eine einvernehmliche Lösung rechtswirksam nicht vereinbart werden.“
* **§ 104a Abs 2 Satz 1 ArbVG:** „Die Rechtsunwirksamkeit einer entgegen Abs. 1 getroffenen Vereinbarung ist innerhalb einer Woche nach Ablauf der Frist gemäß Abs. 1 schriftlich geltend zu machen.“
* **§ 104a Abs 2 Satz 2 ArbVG:** „Eine gerichtliche Geltendmachung hat innerhalb von drei Monaten nach Ablauf der Frist gemäß Abs. 1 zu erfolgen.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz). Unter § 94 kein Rechtssatz. Suchen ohne Treffer (Rechtssätze):
`Disziplinarmaßnahme UND ohne UND Zustimmung UND Betriebsrat UND unwirksam` fand nur RS0051165;
`einvernehmliche UND Auflösung UND Betriebsrat UND beraten UND zwei UND Arbeitstagen` keinen Rechtssatz. In den
Entscheidungstexten zu § 104a neun Treffer (darunter die zwei unten); die übrigen wurden nicht gelesen.

* **RS0051165** (`ECLI:AT:OGH0002:1977:RS0051165`, 4Ob127/77; 2002-06-13): »Die Verhängung einer Disziplinarmaßnahme im Einzelfalle bedarf der Zustimmung des Betriebsrates, wenn darüber nicht eine mit Zustimmung des Betriebsrates eingerichtete Stelle entscheidet.«
* **RS0053043** (`ECLI:AT:OGH0002:1984:RS0053043`, 4Ob121/83; 2021-03-25): »Kündigungen und Entlassungen sind keine Disziplinarmaßnahmen im Sinne des § 102 ArbVG« Trägt `disziplinar`.
* **RS0051344** (`ECLI:AT:OGH0002:1980:RS0051344`, 4Ob101/80; 2016-11-29): »Unter "Disziplinarmaßnahmen" sind alle Maßnahmen des Betriebsinhabers (Arbeitgebers) zur Wahrung oder Wiederherstellung der betrieblichen Ordnung zu verstehen, mit denen dem Arbeitnehmer ein - rechtlich zulässiger - Nachteil zugefügt oder zumindest angedroht wird.«
* **RS0029832** (`ECLI:AT:OGH0002:1980:RS0029832`, 4Ob67/79; 2025-04-29): »Es besteht ein umfassendes, auch die tatsächlichen Feststellungen der Disziplinarkommision einschließende Recht des Gerichtes zur Nachprüfung betrieblicher Disziplinarerkenntnisses (mit ausführlicher Begründung).«
* **RS0051117** (`ECLI:AT:OGH0002:1990:RS0051117`, 9ObA170/90; 1997-11-13): »Nach Lehre und Rechtsprechung kommen etwa Werksküchen und Kantinen, Werksläden, Kindergärten, Sporteinrichtungen und Fitneßeinrichtungen, Werkskinos, Erholungsheime und Urlaubsheime, Pendlerbusse und dergleichen typischerweise als Wohlfahrtseinrichtungen im Sinne des § 95 ArbVG in Betracht.«
* **RS0018047** (`ECLI:AT:OGH0002:1987:RS0018047`, 14ObA5/87; 1990-06-27): »Sowohl die Errichtung als auch grundsätzlich die Auflösung einer Wohlfahrtseinrichtung liegt im Ermessen des Betriebsinhabers« Einordnung: die Anfechtung des § 95 Abs 3 ist die gesetzliche Schranke dieses Ermessens.
* **OGH 9ObA56/23k** (`ECLI:AT:OGH0002:2023:009OBA00056.23K.1018.000`, 18.10.2023): »Zweck der Vorschrift ist ein Übereilungsschutz für den Arbeitnehmer« Einordnung: stützt, dass eine entgegen der Sperre geschlossene Vereinbarung auf Geltendmachung des Arbeitnehmers hin unwirksam ist; die Anwendbarkeit auf eine einvernehmliche Auflösung an Stelle einer Kündigung ließ der OGH offen.
* **OGH 9ObA137/14h** (`ECLI:AT:OGH0002:2015:009OBA00137.14H.0129.000`, 29.1.2015): Das Verlangen nach Beratung muss gegenüber dem Betriebsinhaber erhoben werden; die Auslegung einer Erklärung ist Einzelfallfrage (Zurückweisung; kein Zitat).

## Spannungen

## Befunde

* **Ohne Grundlage in KV oder Betriebsvereinbarung keine Disziplinarmaßnahme (`arbvg_disziplinar_zwei_voraussetzungen`):** Auch mit
  Zustimmung des Betriebsrates ist eine nicht vorgesehene Maßnahme unzulässig; eine vorgesehene ohne Zustimmung ebenso.
* **Die Sperre nach § 104a läuft in Arbeitstagen (`arbvg_einvernehmlich_grenzen`):** Der Arbeitnehmer muss die Unwirksamkeit
  binnen einer Woche nach Fristablauf schriftlich geltend machen und spätestens drei Monate danach vor Gericht; ein bloßer
  Zeitablauf macht die Vereinbarung also nicht von selbst unwirksam.

**Annahmen:** ‚Arbeitstag‘ ist im Gesetz nicht definiert; die zwei Arbeitstage werden als Eingabe (letzter Sperrtag) übergeben.
Fristen der Geltendmachung werden nach § 169 ArbVG mit §§ 32, 33 AVG ab dem Ablauf der Sperrfrist gezählt (Kalender des
Aufrufers). Eine Erklärung vor Ablauf der Sperre ist als Fall der Geltendmachung offen.

## Nicht modelliert

* @nicht-modelliert p94/abs2/satz1: Vorschlags- und Antragsrecht zur Berufsausbildung; die Beratungspflicht rechnet `ausbildungsBeratung`.
* @nicht-modelliert p94/abs3/satz2: Art und Umfang der Mitwirkung kann eine Betriebsvereinbarung regeln; Erlaubnis.
* @nicht-modelliert p94/abs4/satz1: Teilnahme an Verhandlungen mit der Arbeitsmarktverwaltung; Teilnahmerecht ohne Voraussetzung.
* @nicht-modelliert p94/abs4/satz2: Zeitpunkt und Gegenstand sind rechtzeitig mitzuteilen; unbestimmter Zeitbegriff.
* @nicht-modelliert p94/abs4/satz3: gleiches bei investiven Förderungen nach dem Arbeitsmarktförderungsgesetz; Erstreckung ohne eigene Folge.
* @nicht-modelliert p94/abs5: Teilnahme an behördlichen Besichtigungen zur Berufsausbildung; Teilnahmerecht ohne Voraussetzung.
* @nicht-modelliert p94/abs6/satz1: Teilnahme an der Verwaltung; Art und Umfang regelt die Betriebsvereinbarung (`schlichtungBeiUneinigkeit`).
* @nicht-modelliert p94/abs6/satz2: Regelungspflicht durch Betriebsvereinbarung; die Ersatzentscheidung rechnet `schlichtungBeiUneinigkeit`.
* @nicht-modelliert p94/abs7: Errichtung und Auflösung können durch Betriebsvereinbarung geregelt werden; Erlaubnis.
* @nicht-modelliert p95/abs1/satz2: Regelung durch Betriebsvereinbarung; die Ersatzentscheidung rechnet `schlichtungBeiUneinigkeit`.
* @nicht-modelliert p95/abs2: Errichtung und Auflösung können durch Betriebsvereinbarung geregelt werden; Erlaubnis.
* @nicht-modelliert p102/t1/satz1: Programmsatz über die Mitwirkung an der Disziplin.
* @nicht-modelliert p104/abs1/satz2: angemessene Vertraulichkeit während der Beratung; unbestimmter Begriff.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94, 95, 100, 102, 103, 104, 104a ArbVG, OGH 9ObA56/23k und RS0051165 | `arbvg_disziplinar_zwei_voraussetzungen`, `arbvg_einvernehmlich_grenzen`, `arbvg_einvernehmlich_frist`, `arbvg_auflosung_anfechtung`

namespace AustrianLawLean.ArbVG.SozialeMitwirkung94

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender fristEndeWochen fristEndeMonate kalender2026 tagNr)

/-! ## Ausbildung und Wohlfahrt -/

/-- **§ 94 Abs 1 und Abs 2 Satz 2:** Pflichten des Betriebsinhabers: über geplante Maßnahmen ehestmöglich informieren, über
    Vorschläge und Anträge beraten.
    @key 10008329/p94/abs1
    @key 10008329/p94/abs2/satz2 -/
def ausbildungsBeratung (geplanteMassnahme vorschlagOderAntrag : Bool) : Bool × Bool :=
  (geplanteMassnahme, vorschlagOderAntrag)

/-- **§ 94 Abs 3 Satz 1:** Mitwirkung an Planung und Durchführung: ein Recht des Betriebsrates.
    @key 10008329/p94/abs3/satz1 -/
def ausbildungsMitwirkungRecht (betrieblicheAusbildungOderSchulung : Bool) : Bool := betrieblicheAusbildungOderSchulung

/-- **§§ 94 Abs 6, 95 Abs 1:** Entscheidet die Schlichtungsstelle? Nur wenn keine Einigung über Abschluss, Abänderung oder Aufhebung
    der Betriebsvereinbarung zustande kommt und ein Streitteil den Antrag stellt.
    @key 10008329/p94/abs6/satz3
    @key 10008329/p95/abs1/satz1
    @key 10008329/p95/abs1/satz3 -/
def schlichtungBeiUneinigkeit (einigung antragEinesStreitteils : Bool) : Bool := !einigung && antragEinesStreitteils

/-- Angaben zur Auflösung einer Einrichtung, die angefochten werden soll. -/
structure Aufloesung where
  /-- Es gibt eine Betriebsvereinbarung über Gründe der Auflösung. -/
  bvUeberGruende : Bool
  /-- Die Auflösung widerspricht den dort vorgesehenen Gründen. -/
  widersprichtGruenden : Bool
  /-- Betriebsratsfonds oder Arbeitnehmer haben erheblich zum Aufwand beigetragen. -/
  erheblichBeigetragen : Wertung := offen
  /-- Unter Abwägung der Interessen ist die Auflösung nicht gerechtfertigt. -/
  nichtGerechtfertigt : Wertung := offen
  /-- Anfechtung binnen vier Wochen. -/
  fristgerecht : Bool

/-- **§ 95 Abs 3:** Begründete Anfechtung der Auflösung einer Wohlfahrtseinrichtung: entweder Widerspruch zu den vereinbarten
    Gründen, oder keine Vereinbarung, erheblicher Beitrag und fehlende Rechtfertigung; jeweils fristgerecht.
    @key 10008329/p95/abs3/satz1
    @key 10008329/p95/abs3/z1
    @key 10008329/p95/abs3/z2 -/
def anfechtungWohlfahrt (a : Aufloesung) : Wertung :=
  und (ofBool a.fristgerecht)
    (if a.bvUeberGruende then ofBool a.widersprichtGruenden else und a.erheblichBeigetragen a.nichtGerechtfertigt)

/-- **§ 94 Abs 8:** Bei Schulungseinrichtungen braucht es ohne Betriebsvereinbarung keinen erheblichen Beitrag.
    @key 10008329/p94/abs8 -/
def anfechtungSchulung (a : Aufloesung) : Wertung :=
  und (ofBool a.fristgerecht)
    (if a.bvUeberGruende then ofBool a.widersprichtGruenden else a.nichtGerechtfertigt)

/-! ## Leistungsentgelt, Disziplin, Werkwohnung, Beförderung -/

/-- **§ 100:** Braucht die Festsetzung eines Leistungsentgelts im Einzelfall die Zustimmung des Betriebsrates? Ja, wenn es nicht
    generell vereinbart werden kann und Betriebsinhaber und Arbeitnehmer sich nicht einigen.
    @key 10008329/p100/t1 -/
def leistungsentgeltZustimmungNoetig (artNachP96Z4 generellVereinbar einigungMitArbeitnehmer : Bool) : Bool :=
  artNachP96Z4 && !generellVereinbar && !einigungMitArbeitnehmer

/-- Disziplinarmaßnahme im Einzelfall. -/
structure DisziplinarFall where
  /-- Maßnahme zur Wahrung der betrieblichen Ordnung mit Nachteil (RS0051344). -/
  disziplinarmassnahme : Wertung := offen
  /-- Kündigung oder Entlassung (RS0053043: keine Disziplinarmaßnahme). -/
  kuendigungOderEntlassung : Bool
  /-- Vorgesehen in Kollektivvertrag oder Betriebsvereinbarung (§ 96 Abs 1 Z 1). -/
  vorgesehen : Bool
  /-- Eine mit Zustimmung des Betriebsrates eingerichtete Stelle entscheidet. -/
  eingerichteteStelle : Bool
  /-- Zustimmung des Betriebsrates. -/
  zustimmungBr : Bool

/-- **§ 102 Satz 2:** Ist die Maßnahme zulässig? Ist es keine Disziplinarmaßnahme (oder Kündigung, Entlassung), greift § 102 nicht
    (`none`).
    @key 10008329/p102/t1/satz2 -/
def disziplinar (f : DisziplinarFall) : Option Wertung :=
  if f.kuendigungOderEntlassung || f.disziplinarmassnahme == nein then none
  else some (und f.disziplinarmassnahme (ofBool (f.vorgesehen && (f.eingerichteteStelle || f.zustimmungBr))))

/-- **§ 103:** Werkwohnung: mitteilen ehestmöglich, beraten auf Verlangen.
    @key 10008329/p103/t1 -/
def werkwohnungBeratung (verlangt : Bool) : Bool := verlangt

/-- Angaben zu einer Änderung der Verwendung. -/
structure Verwendungsaenderung where
  /-- Die Verwendung wird angehoben. -/
  anhebung : Bool
  /-- Höherreihung im Entlohnungsschema. -/
  hoeherreihung : Bool
  /-- Sonstige Erhöhung des Entgeltes. -/
  entgelterhoehung : Bool

/-- **§ 104 Abs 2:** Beförderung: Anhebung der Verwendung mit Höherreihung oder sonstiger Entgelterhöhung.
    @key 10008329/p104/abs2
    @key 10008329/p104/abs1/satz1 -/
def befoerderung (v : Verwendungsaenderung) : Bool := v.anhebung && (v.hoeherreihung || v.entgelterhoehung)

/-! ## Einvernehmliche Auflösung -/

/-- **§ 104a Abs 1:** Ist die Vereinbarung an diesem Tag gesperrt? Nur nach nachweislichem Verlangen des Arbeitnehmers gegenüber dem
    Betriebsinhaber und bis zum Ablauf der zwei Arbeitstage (`letzterSperrtag`, Tageszahl).
    @key 10008329/p104a/abs1 -/
def sperreNachP104a (verlangtBeimInhaberNachweislich : Bool) (letzterSperrtag tag : Nat) : Bool :=
  verlangtBeimInhaberNachweislich && tag ≤ letzterSperrtag

/-- **§ 104a Abs 2 Satz 1:** Letzter Tag der schriftlichen Geltendmachung: eine Woche nach Ablauf der Sperre.
    @key 10008329/p104a/abs2/satz1
    @key 10008329/p169/t1 -/
def schriftlichBis (k : Kalender) (letzterSperrtag : Nat) : Nat := fristEndeWochen k letzterSperrtag 1

/-- **§ 104a Abs 2 Satz 2:** Letzter Tag der gerichtlichen Geltendmachung: drei Monate nach Ablauf der Sperre.
    @key 10008329/p104a/abs2/satz2 -/
def gerichtlichBis (k : Kalender) (letzterSperrtag : Datum) : Nat := fristEndeMonate k letzterSperrtag 3

/-- Ob die Unwirksamkeit durchgesetzt ist. -/
structure Geltendmachung where
  /-- Tag der schriftlichen Geltendmachung, `none` wenn unterblieben. -/
  schriftlich : Option Nat
  /-- Tag der gerichtlichen Geltendmachung. -/
  gerichtlich : Option Nat

/-- **§ 104a:** Bleibt die Vereinbarung unwirksam? Nur bei Verstoß gegen die Sperre und rechtzeitiger Geltendmachung, schriftlich und
    gerichtlich. Eine schriftliche Erklärung vor Ablauf der Sperre ist offen; die Unwirksamkeit tritt nicht durch Zeitablauf ein.
    Ergebnis `nein` heißt: die Vereinbarung ist wirksam. -/
def auflosungUnwirksam (k : Kalender) (sperrverstoss : Bool) (letzterSperrtag : Datum) (g : Geltendmachung) : Wertung :=
  if !sperrverstoss then nein else
  match g.schriftlich, g.gerichtlich with
  | some s, some c =>
    if !(c ≤ gerichtlichBis k letzterSperrtag) || !(s ≤ schriftlichBis k letzterSperrtag.toTag) then nein
    else if s ≤ letzterSperrtag.toTag then offen
    else ja
  | _, _ => nein

/-! ## Grenzfälle -/

/-- **Satz (§§ 94 Abs 3, 6, 95):** Schlichtungsstelle nur auf Antrag und ohne Einigung; Mitwirkung an der Ausbildung ist ein Recht. -/
theorem arbvg_schlichtung_soziales :
    schlichtungBeiUneinigkeit false true = true ∧ schlichtungBeiUneinigkeit false false = false ∧
    schlichtungBeiUneinigkeit true true = false ∧ ausbildungsBeratung true false = (true, false) ∧
    ausbildungsMitwirkungRecht true = true := by decide

/-- **Satz (§§ 94 Abs 8, 95 Abs 3):** Ohne Beitrag nur die Schulungseinrichtung, verspätet keine, offene Abwägung offen. -/
theorem arbvg_auflosung_anfechtung :
    anfechtungWohlfahrt ⟨true, true, offen, offen, true⟩ = ja ∧
    anfechtungWohlfahrt ⟨true, false, ja, ja, true⟩ = nein ∧
    anfechtungWohlfahrt ⟨false, false, nein, ja, true⟩ = nein ∧
    anfechtungSchulung ⟨false, false, nein, ja, true⟩ = ja ∧
    anfechtungWohlfahrt ⟨false, false, ja, offen, true⟩ = offen ∧
    anfechtungWohlfahrt ⟨true, true, ja, ja, false⟩ = nein := by decide

/-- **Satz (§ 100):** Zustimmung nur ohne Einigung und ohne generelle Vereinbarkeit. -/
theorem arbvg_leistungsentgelt_faelle :
    leistungsentgeltZustimmungNoetig true false false = true ∧ leistungsentgeltZustimmungNoetig true false true = false ∧
    leistungsentgeltZustimmungNoetig true true false = false ∧ leistungsentgeltZustimmungNoetig false false false = false := by decide

/-- **Satz (§ 102):** Vorgesehen und zugestimmt oder eingerichtete Stelle; fehlt eines, unzulässig; Kündigung fällt nicht darunter. -/
theorem arbvg_disziplinar_zwei_voraussetzungen :
    disziplinar ⟨ja, false, true, false, true⟩ = some ja ∧ disziplinar ⟨ja, false, true, true, false⟩ = some ja ∧
    disziplinar ⟨ja, false, true, false, false⟩ = some nein ∧ disziplinar ⟨ja, false, false, false, true⟩ = some nein ∧
    disziplinar ⟨offen, false, true, false, true⟩ = some offen ∧ disziplinar ⟨ja, true, true, false, true⟩ = none := by decide

/-- **Satz (§§ 103, 104):** Beratung auf Verlangen; Beförderung nur mit Anhebung und Höherreihung oder mehr Entgelt. -/
theorem arbvg_befoerderung_faelle :
    befoerderung ⟨true, true, false⟩ = true ∧ befoerderung ⟨true, false, true⟩ = true ∧
    befoerderung ⟨true, false, false⟩ = false ∧ befoerderung ⟨false, true, true⟩ = false ∧ werkwohnungBeratung true = true := by
  decide

/-- **Satz (§ 104a Abs 1):** Am letzten Sperrtag gesperrt, am Tag danach nicht; ohne Verlangen nie. -/
theorem arbvg_einvernehmlich_grenzen :
    sperreNachP104a true 100 100 = true ∧ sperreNachP104a true 100 101 = false ∧ sperreNachP104a false 100 100 = false := by
  decide

/-- **Satz (§ 104a Abs 2):** Sperre bis Mittwoch, 15. April 2026: schriftlich bis Mittwoch, 22. April, gerichtlich bis Mittwoch,
    15. Juli 2026; schriftlich zu spät oder ohne Klage wirksam. -/
theorem arbvg_einvernehmlich_frist :
    schriftlichBis kalender2026 (Datum.toTag ⟨2026, 4, 15⟩) = tagNr 2026 4 22 ∧
    gerichtlichBis kalender2026 ⟨2026, 4, 15⟩ = tagNr 2026 7 15 ∧
    auflosungUnwirksam kalender2026 true ⟨2026, 4, 15⟩ ⟨some (tagNr 2026 4 22), some (tagNr 2026 7 15)⟩ = ja ∧
    auflosungUnwirksam kalender2026 true ⟨2026, 4, 15⟩ ⟨some (tagNr 2026 4 23), some (tagNr 2026 7 15)⟩ = nein ∧
    auflosungUnwirksam kalender2026 true ⟨2026, 4, 15⟩ ⟨some (tagNr 2026 4 15), some (tagNr 2026 7 15)⟩ = offen ∧
    auflosungUnwirksam kalender2026 true ⟨2026, 4, 15⟩ ⟨some (tagNr 2026 4 16), none⟩ = nein := by decide +kernel

/-- **Satz (§§ 94 Abs 8, 104a):** Verspätet ist auch die Anfechtung bei Schulungseinrichtungen unbegründet; ohne Sperrverstoß ist die
    Vereinbarung wirksam. -/
theorem arbvg_anfechtung_verspaetet :
    anfechtungSchulung ⟨false, false, ja, ja, false⟩ = nein ∧
    auflosungUnwirksam kalender2026 false ⟨2026, 4, 15⟩ ⟨none, none⟩ = nein := by decide +kernel

end AustrianLawLean.ArbVG.SozialeMitwirkung94
