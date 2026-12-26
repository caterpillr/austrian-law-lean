import AustrianLawLean.KtnWBFG.Foerderungswerber
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Wohnbauförderungsgesetz 2017: Wohnungsbegriffe, alte Wohnung, befristete Vermietung, Ansuchen (§§ 5, 14, 33, 42 K-WBFG 2017)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer `20000312`), Fassung vom 26. Dezember 2026: § 5 (`LKT40019910`,
seit 1. Jänner 2025), § 14 (`LKT40011834`) und § 33 (`LKT40011853`, beide seit 1. Jänner 2018), § 42 (`LKT40019920`, seit
1. Jänner 2025). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 5 Z 1 lit d:** die Wohnung, „deren Nutzfläche nicht weniger als 25 m² beträgt“ (Auszug).
* **§ 5 Z 21 lit d:** „sich verpflichtet, ihre Rechte an der Wohnung, die sie bisher zur Befriedigung ihres Wohnbedürfnisses
  regelmäßig verwendet hat, binnen einem halben Jahr nach Bezug der geförderten Wohnung aufzugeben; Ausnahmen gelten bei Bezug
  einer Dienstnehmerwohnung und sind darüber hinaus mit Zustimmung des Landes zulässig, wenn die begünstigte Person die bisherige
  Wohnung aus beruflichen Gründen für sich selbst dringend benötigt oder wenn Verwandte in gerader Linie diese Wohnung zur
  Befriedigung ihres dringenden Wohnbedürfnisses verwenden;“
* **§ 5 Z 22 (Auszug):** „Die Beträge vermindern oder erhöhen sich entsprechend den Änderungen des von der Statistik Austria
  verlautbarten Verbraucherpreisindex 2005 oder eines an seine Stelle tretenden Indexes nach der Ausgangsbasis der Indexzahl für
  Dezember 2015, sobald die Änderung dieses Indexes seit der letzten Festsetzung 10 % überschreiten. Die sich so ergebende Höhe
  der Beträge nach Z 1 ist jeweils auf volle 1000,- Euro aufzurunden.“
* **§ 14 Abs 2:** „Die Förderung gemäß Abs. 1 darf begünstigten Personen zur Befriedigung ihres dringenden Wohnbedürfnisses für
  maximal zwei Wohnungen, hinsichtlich einer zweiten Wohnung auch des dringenden Wohnbedürfnisses einer dem Förderungswerber
  nahestehenden begünstigten Person, mit Ausnahme seines Ehegatten oder eingetragenen Partners oder Lebensgefährten, gewährt
  werden.“
* **§ 33:** „Über begründeten Antrag kann das Land die befristete Überlassung (Vermietung) einer geförderten Wohnung an nicht
  nahestehende Personen genehmigen, wenn die Wohnung wegen Abwesenheit aufgrund zwingender beruflicher Gründe, aufgrund von
  Unterrichtszwecken oder aufgrund anderer berücksichtigungswürdiger Fälle für einen Zeitraum von höchstens drei Jahren vom
  Eigentümer und seinen Haushaltsangehörigen nicht benützt werden kann und das für die Überlassung der Wohnung zu entrichtende
  Entgelt den Kategoriemietzins für eine Wohnung der Ausstattungskategorie A nach dem Mietrechtsgesetz nicht übersteigt.“
* **§ 42 Abs 5:** „Förderanträge, welchen eine nach baurechtlichen Vorschriften erforderliche Baubewilligung oder ein nach diesem
  Gesetz oder den dazu ergangenen Richtlinien erforderlicher Nachweis über die elektronische Übermittlung des Energieausweises
  oder des Energieberatungsprotokolls an die Landesregierung nicht angeschlossen ist, gelten als nicht eingebracht.“
* **§ 42 Abs 10:** „Soweit der Förderungswerber im Rahmen von Förderungsanträgen nach diesem Gesetz nachweislich falsche Angaben
  tätigt, ist das Förderansuchen abzulehnen.“

## Geltungsbeginn

`wohnungNutzflaecheGenuegt`, `bedarfNachgewiesen`, `aufgabePflicht`, `aufgabeRechtzeitig` und `anpassung` antworten ab dem 1. Jänner 2025 (Fassung des
§ 5), `zweiteWohnungFuer` und `vermietungVoraussetzungen` ab dem 1. Jänner 2018 (§§ 14 und 33), `antragEingebracht` und `ablehnungWegenFalscherAngaben` ab dem
1. Jänner 2025 (§ 42). `vermietungVoraussetzungen`, `bedarfNachgewiesen`, `aufgabePflicht`, `aufgabeRechtzeitig` und `zweiteWohnungFuer` antworten außerdem nur
für Förderungen, die nach dem 1. Jänner 2018 beantragt wurden (§ 50 Abs 6: Für frühere Vorhaben gilt das frühere Recht). Vorher `none`; die früheren Fassungen sind nicht modelliert.
Nicht geprüft ist § 50 Abs 7: Im III. Abschnitt (mehrgeschoßiger Wohnbau) entscheidet statt des Antragstags das Wohnbauprogramm (ab 2018 dieses
Gesetz, siehe `KtnWBFG.Kuendigung`); die Funktionen setzen ein Vorhaben voraus, für das der Antragstag zählt.

## Rechtsprechung

Abgefragt am 26. 12. 2026 mit `ris.py judikatur`: die Normen ‚K-WBFG 2017 §5‘ und ‚§33‘ (VwGH) und ‚§33‘ (LVwG) sowie
Volltextsuchen (VwGH, VfGH, ordentliche Gerichte) ohne Treffer zu diesen Bestimmungen (VfGH G 34/2017 betrifft das
Mietrechtsgesetz); die Volltextsuche ‚Wohnbauförderungsgesetz‘ (LVwG 48, VwGH 30 Treffer) ergab nach den Normangaben keine
Entscheidung zu diesen Bestimmungen.

## Befunde

* **In Kärnten gibt es ohne Zustimmung des Landes keine Ausnahme von der Aufgabe der alten Wohnung** (`aufgabe_ohne_zustimmung`),
  außer bei einer Dienstnehmerwohnung. Verwandte in gerader Linie müssen anders als in Tirol nicht volljährig sein.
* **Die zweite Wohnung darf nicht für den Ehegatten oder Lebensgefährten sein** (`zweite_wohnung_nicht_partner`).
* **Vermieten nur für höchstens drei Jahre, an keine nahestehende Person und nicht über dem Kategoriemietzins A**
  (`vermietung_grenzen`); die Genehmigung bleibt Ermessen („kann“).
* **Die Einkommensgrenzen steigen nicht schon bei 10 % Indexänderung, sondern erst darüber** (`anpassung_erst_ueber_zehn`).

## Annahmen und Lesarten

* „Binnen einem halben Jahr“ sind sechs Monate ab Bezug (§ 902 Abs 2 ABGB), das Ende rückt nach der gewählten Regel
  (Voreinstellung `Regel.zivilrecht`).
* § 5 Z 22 spricht von den ‚Beträgen nach Z 1‘; gemeint sind nach dem Zusammenhang die Beträge der Z 22 selbst. Das Modell
  rundet alle drei Grenzbeträge.
* § 33 und § 20 Abs 3: § 20 Abs 3 lässt geförderte Wohnungen nur an bestimmte Personen vermieten. Ob das auch für die
  genehmigte befristete Vermietung nach § 33 gilt, sagt der Text nicht: Ist der Mieter nicht sicher begünstigt, ist das Ergebnis
  höchstens `offen`.
* § 33: Der Zeitraum „höchstens drei Jahre“ ist die Dauer der Abwesenheit, gezählt in Monaten (36 sind noch zulässig).
* Bei `nahestehend` gelten die Kinder des eingetragenen Partners und des Lebensgefährten als nahestehend („einschließlich deren
  eigene und adoptierte Kinder und Pflegekinder“).

## Nicht modelliert

* § 5 Z 1 lit b und e bis g (Gruppenwohnbau, Wohnheim, Doppelhäuser, Reihenhäuser), Z 2 (Wohnhaus, 150 m²), Z 3 bis 13, 15 bis
  20 und 23 bis 25 (Begriffe); Z 14 nur die Personen der Aufzählung.
* § 5 Z 21 lit a, c, e und f, Z 22 die Beträge selbst: `KtnWBFG.Foerderungswerber`.
* Langfristig Aufenthaltsberechtigte (Art 11 der Richtlinie 2003/109/EG, EuGH C-94/20): § 5 Z 16 lit c stellt nach dem Recht der
  Europäischen Union gleich; wie weit das reicht, ist nicht geprüft.
* @nicht-modelliert 20000312/p5/z1/satz1: Einleitung der Begriffe zum Wohnraum.
* @nicht-modelliert 20000312/p5/z1/lita: Eigenheim, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z1/litb: Gruppenwohnbau, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z1/litc: mehrgeschossiger Wohnbau, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z1/lite: Wohnheim, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z1/litf: Doppelhäuser, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z1/litg: Reihenhäuser, Gebäudebegriff; daran hängen nur nicht modellierte Förderarten.
* @nicht-modelliert 20000312/p5/z21/satz1: Einleitung der begünstigten Person; die Merkmale stehen in den Literae.
* @nicht-modelliert 20000312/p5/z21/lita: Volljährigkeit mit Ausnahme (Ermessen); in `Foerderungswerber` als Wertung.
* @nicht-modelliert 20000312/p5/z21/litc: Nutzung als Hauptwohnsitz; in `Foerderungswerber` als Wertung, die Ausnahme für Wohnheime nicht getrennt.
* @nicht-modelliert 20000312/p5/z21/lite: Einkommensgrenze; in `Foerderungswerber` gerechnet.
* @nicht-modelliert 20000312/p5/z21/litf: Staatsbürgerschaft oder Gleichstellung; in `Foerderungswerber` als Tatsache.
* § 14 Abs 1 (Fördergegenstand) und Abs 3 (Eigentum): Eingaben in anderen Modulen.
* @nicht-modelliert 20000312/p5/t1: Einleitungssatz ‚Im Sinne dieses Gesetzes gelten‘.
* @nicht-modelliert 20000312/p5/z2: Wohnhaus, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z3: geförderter Wohnraum, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z4: sonstiges Gebäude, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z5: normale Ausstattung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z6: Nutzfläche, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z7: Gesamtbaukosten, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z8: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z9: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z10: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z11: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z12: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z13: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z15: Jungfamilie, Begriff für Förderhöhen und Richtlinien; nicht Gegenstand dieses Moduls.
* @nicht-modelliert 20000312/p5/z16: Gleichstellung; in `Foerderungswerber` nur als Eingabe; nicht Gegenstand dieses Moduls.
* @nicht-modelliert 20000312/p5/z17: Begriffsbestimmung, hier nicht gebraucht; nicht Gegenstand dieses Moduls.
* @nicht-modelliert 20000312/p5/z18: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z19: Begriffsbestimmung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z20: Ersterwerb, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z23: Mietvertrag, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z24: gemeinnützige Bauvereinigung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/z25: Nachverdichtung, Begriff ohne hier gerechnete Folge.
* @nicht-modelliert 20000312/p5/s1: Die Beträge nach Z 22 und ihre Kundmachung; die Beträge stehen in `Foerderungswerber`, die Anpassung in `anpassung`.
* @nicht-modelliert 20000312/p14/abs1: Fördergegenstände der Eigentumsförderung; die Voraussetzungen prüft `Foerderungswerber`.
* @nicht-modelliert 20000312/p14/abs3: Eigentum an der Bauliegenschaft als Tatsache.
* @nicht-modelliert 20000312/p42/abs1: Antragsbehörde und Formblätter.
* @nicht-modelliert 20000312/p42/abs2: Zuständigkeit der Landesregierung.
* @nicht-modelliert 20000312/p42/abs3: Unterlagen zum Antrag, ohne Rechtsfolge in diesem Absatz.
* @nicht-modelliert 20000312/p42/abs4: Nachweis der Übermittlung; die Folge ordnet Abs 5 an.
* @nicht-modelliert 20000312/p42/abs6: Nachweis der Begünstigung.
* @nicht-modelliert 20000312/p42/abs7: Prüfung durch die Landesregierung.
* @nicht-modelliert 20000312/p42/abs8: Zusicherung und Bedingungen (Ermessen).
* @nicht-modelliert 20000312/p42/abs9: Begründung der Ablehnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Z 1, 14, 21 und 22, 14 Abs 2, 33, 42 Abs 5 und 10 K-WBFG 2017 | `aufgabe_ohne_zustimmung`, `vermietung_grenzen`

namespace AustrianLawLean.KtnWBFG.Nutzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnWBFG.Foerderungswerber (Grenzen)

def fassung5Ab : Datum := ⟨2025, 1, 1⟩

def fassung2018 : Datum := ⟨2018, 1, 1⟩

/-! ## Begriffe (§ 5) -/

/-- § 5 Z 1 lit d: Genügt die Nutzfläche (in Hundertstel Quadratmeter, also 2500 für 25 m²) für eine Wohnung?
    `none` vor dem 1. Jänner 2025. Die übrigen Merkmale der Wohnung sind nicht geprüft.
    @key p5/z1/litd -/
def wohnungNutzflaecheGenuegt (hundertstelM2 : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag fassung5Ab then none else some (decide (hundertstelM2 ≥ 2500))

/-- Die Beziehung zum Eigentümer oder Mieter nach § 5 Z 14. -/
inductive Beziehung where
  | ehegatte
  /-- Verwandte in gerader Linie einschließlich Adoptiv- und Pflegekinder. -/
  | verwandtGeradeLinie
  | geschwister
  /-- Verschwägerte in gerader Linie. -/
  | verschwaegertGeradeLinie
  | lebensgefaehrte
  | eingetragenerPartner
  /-- Eigene, adoptierte oder Pflegekinder des Partners oder Lebensgefährten. -/
  | kindDesPartners
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Z 14: nahestehende Person.
    @key p5/z14 -/
def nahestehend : Beziehung → Bool
  | .sonstige => false
  | _ => true

/-! ## Bedarf am geförderten Wohnraum (§ 5 Z 21 lit b) -/

/-- § 5 Z 21 lit b: Ist der Bedarf am geförderten Wohnraum nachgewiesen? Jeder der vier genannten Fälle genügt (lit aa bis dd):
    geänderte Familienverhältnisse oder gesundheitliche Gründe (Wertung), berufsbedingter Ortswechsel, wesentliche Änderung der
    finanziellen Verhältnisse (Wertung), Wechsel von einer nicht geförderten in eine geförderte Wohnung. Ohne einen davon ist das
    Ergebnis `offen`, weil die Aufzählung mit „insbesondere“ eingeleitet ist. `none` vor dem 1. Jänner 2025 und für Förderungen, die
    nicht nach dem 1. Jänner 2018 beantragt wurden.
    @key p5/z21/litb -/
def bedarfNachgewiesen (familieOderGesundheit : Wertung) (ortswechsel : Bool) (finanzAenderung : Wertung)
    (wechselAusNichtGefoerdert : Bool) (foerderungBeantragt stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung5Ab || Datum.le foerderungBeantragt fassung2018 then none
  else some <|
    Wertung.oder
      (Wertung.oder familieOderGesundheit
        (Wertung.oder (Wertung.ofBool ortswechsel) (Wertung.oder finanzAenderung (Wertung.ofBool wechselAusNichtGefoerdert))))
      .offen

theorem bedarf_faelle :
    bedarfNachgewiesen .ja false .nein false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    bedarfNachgewiesen .nein true .nein false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    bedarfNachgewiesen .nein false .ja false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    bedarfNachgewiesen .nein false .nein true ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    bedarfNachgewiesen .nein false .nein false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .offen ∧
    bedarfNachgewiesen .ja true .ja true ⟨2018, 1, 1⟩ ⟨2025, 6, 1⟩ = none ∧
    bedarfNachgewiesen .ja true .ja true ⟨2018, 1, 2⟩ ⟨2024, 12, 31⟩ = none ∧
    bedarfNachgewiesen .ja false .nein false ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some .ja := by decide +kernel

/-! ## Die bisherige Wohnung (§ 5 Z 21 lit d) -/

/-- § 5 Z 21 lit d: Muss die bisherige Wohnung aufgegeben werden? `zustimmungLand` ist die Zustimmung zur Ausnahme,
    `beruflichDringend` die Wertung „aus beruflichen Gründen für sich selbst dringend benötigt“, `verwandteNutzen` die Nutzung
    durch Verwandte in gerader Linie zu ihrem dringenden Wohnbedürfnis. `nein` heißt: Es liegt eine Ausnahme vor.
    @key p5/z21/litd -/
def aufgabePflicht (dienstnehmerwohnung zustimmungLand : Bool) (beruflichDringend : Wertung) (verwandteNutzen : Bool)
    (foerderungBeantragt bezug : Datum) : Option Wertung :=
  if Datum.lt bezug fassung5Ab || Datum.le foerderungBeantragt fassung2018 then none
  else some <|
    if dienstnehmerwohnung then .nein
    else if zustimmungLand then (Wertung.oder beruflichDringend (Wertung.ofBool verwandteNutzen)).nicht
    else .ja

/-- § 5 Z 21 lit d: Wurde die bisherige Wohnung rechtzeitig, also binnen einem halben Jahr nach Bezug, aufgegeben? -/
def aufgabeRechtzeitig (foerderungBeantragt bezug aufgabe : Datum) (r : Regel := Regel.zivilrecht)
    (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt bezug fassung5Ab || Datum.le foerderungBeantragt fassung2018 then none
  else if Datum.le aufgabe bezug then some .ja
  else some ((Regel.ende r k (bezug.plusMonate 6).toTag).rechtzeitig aufgabe.toTag)

/-! ## Anpassung der Einkommensgrenzen (§ 5 Z 22) -/

/-- Ändert sich der Index gegenüber der letzten Festsetzung um mehr als 10 %? -/
def indexUeberZehn (indexAlt indexNeu : Nat) : Bool :=
  decide (10 * indexNeu > 11 * indexAlt) || decide (10 * indexNeu < 9 * indexAlt)

/-- Ein Betrag in Cent, mit dem Index umgerechnet und auf volle 1000 Euro aufgerundet. -/
def umrechnen (betragCent indexAlt indexNeu : Nat) : Nat :=
  (betragCent * indexNeu + indexAlt * 100000 - 1) / (indexAlt * 100000) * 100000

/-- § 5 Z 22 Satz 2 und 3: Die neuen Grenzbeträge, wie sie die Verordnung kundzumachen hätte (geltend werden sie erst durch sie); unverändert, solange die Änderung 10 % nicht überschreitet. `none` vor dem
    1. Jänner 2025 oder ohne Ausgangsindex.
    @key p5/z22 -/
def anpassung (g : Grenzen) (indexAlt indexNeu : Nat) (stichtag : Datum) : Option Grenzen :=
  if Datum.lt stichtag fassung5Ab || indexAlt == 0 then none
  else if indexUeberZehn indexAlt indexNeu then
    some ⟨umrechnen g.einePerson indexAlt indexNeu, umrechnen g.zweiPersonen indexAlt indexNeu, umrechnen g.jedeWeitere indexAlt indexNeu⟩
  else some g

/-! ## Zweite Wohnung (§ 14 Abs 2) -/

/-- § 14 Abs 2: Darf die zweite Wohnung dem dringenden Wohnbedürfnis dieser nahestehenden begünstigten Person dienen?
    `none` vor dem 1. Jänner 2018. Die Begünstigung der Person ist vorausgesetzt.
    @key p14/abs2 -/
def zweiteWohnungFuer (b : Beziehung) (foerderungBeantragt stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag fassung2018 || Datum.le foerderungBeantragt fassung2018 then none
  else some (nahestehend b && b != .ehegatte && b != .eingetragenerPartner && b != .lebensgefaehrte)

/-! ## Befristete Vermietung (§ 33) -/

/-- Der Grund der Abwesenheit nach § 33. -/
inductive Abwesenheitsgrund where
  | zwingendBeruflich
  | unterricht
  /-- Andere „berücksichtigungswürdiger Fälle“: eine Wertung. -/
  | anderer (beruecksichtigungswuerdig : Wertung)
  deriving DecidableEq, Repr

/-- Der Antrag auf befristete Vermietung. -/
structure Vermietung where
  antragBegruendet : Bool
  mieter : Beziehung
  grund : Abwesenheitsgrund
  /-- Zeitraum, für den die Wohnung nicht benützt werden kann, in Monaten; angefangene Monate zählen voll. -/
  dauerMonate : Nat
  /-- Weder der Eigentümer noch seine Haushaltsangehörigen können die Wohnung benützen. -/
  niemandImHaushaltKannBenuetzen : Bool
  /-- Vereinbartes Entgelt in Cent. -/
  entgeltCent : Nat
  /-- Kategoriemietzins der Ausstattungskategorie A für diese Wohnung in Cent (im selben Zeitraum). -/
  kategorieMietzinsACent : Nat
  /-- § 20 Abs 3: Zählt der Mieter zum dort genannten Kreis (begünstigte Person u. a.)? Ob die Bestimmung hier gilt, ist offen. -/
  mieterBeguenstigt : Wertung := .offen
  deriving Repr

/-- § 33: Liegen die Voraussetzungen der Genehmigung vor? Die Genehmigung selbst ist Ermessen („kann“). `none` vor dem
    1. Jänner 2018 und für Förderungen, die nicht nach dem 1. Jänner 2018 beantragt wurden (§ 50 Abs 6).
    @key p33 -/
def vermietungVoraussetzungen (v : Vermietung) (foerderungBeantragt stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung2018 || Datum.le foerderungBeantragt fassung2018 then none
  else some <|
    let grundOk : Wertung := match v.grund with
      | .anderer w => w
      | _ => .ja
    if v.antragBegruendet && !nahestehend v.mieter && decide (v.dauerMonate ≤ 36) && v.niemandImHaushaltKannBenuetzen
        && decide (v.entgeltCent ≤ v.kategorieMietzinsACent) then
      (if v.mieterBeguenstigt = .ja then grundOk else Wertung.und .offen grundOk)
    else .nein

/-! ## Ansuchen (§ 42 Abs 5 und 10) -/

/-- § 42 Abs 5: Gilt der Antrag als eingebracht? Ist nach baurechtlichen Vorschriften eine Bewilligung erforderlich oder verlangt das Gesetz oder die Richtlinie
    den Nachweis über die Übermittlung von Energieausweis oder -beratungsprotokoll und fehlt die Beilage, gilt er nicht als
    eingebracht. `true` heißt nur: nicht nach Abs 5 als nicht eingebracht. `none` vor dem 1. Jänner 2025.
    @key p42/abs5 -/
def antragEingebracht (bewilligungErforderlich bewilligungBeigelegt nachweisErforderlich nachweisBeigelegt : Bool)
    (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag fassung5Ab then none
  else some ((!bewilligungErforderlich || bewilligungBeigelegt) && (!nachweisErforderlich || nachweisBeigelegt))

/-- § 42 Abs 10: Nachweislich falsche Angaben führen zur Ablehnung; ohne sie sagt der Absatz nichts (`offen`).
    @key p42/abs10 -/
def ablehnungWegenFalscherAngaben (nachweislichFalsch : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung5Ab then none
  else some (if nachweislichFalsch then .ja else .offen)

/-! ## Beispiele -/

/-- Ein Antrag, der alle Grenzen genau einhält. -/
def musterVermietung : Vermietung :=
  { antragBegruendet := true, mieter := .sonstige, grund := .zwingendBeruflich, dauerMonate := 36,
    niemandImHaushaltKannBenuetzen := true, entgeltCent := 50000, kategorieMietzinsACent := 50000, mieterBeguenstigt := .ja }

/-- 1. März 2025, der Antrag auf Förderung war am 2. Jänner 2018. -/
theorem vermietung_grenzen :
    vermietungVoraussetzungen musterVermietung ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .ja ∧
    vermietungVoraussetzungen { musterVermietung with dauerMonate := 37 } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .nein ∧
    vermietungVoraussetzungen { musterVermietung with entgeltCent := 50001 } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .nein ∧
    vermietungVoraussetzungen { musterVermietung with mieter := .kindDesPartners } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .nein ∧
    vermietungVoraussetzungen { musterVermietung with antragBegruendet := false } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .nein ∧
    vermietungVoraussetzungen { musterVermietung with niemandImHaushaltKannBenuetzen := false } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩
      = some .nein ∧
    vermietungVoraussetzungen { musterVermietung with grund := .anderer .offen } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .offen ∧
    vermietungVoraussetzungen { musterVermietung with grund := .unterricht } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .ja ∧
    vermietungVoraussetzungen { musterVermietung with mieterBeguenstigt := .nein } ⟨2018, 1, 2⟩ ⟨2025, 3, 1⟩ = some .offen ∧
    vermietungVoraussetzungen musterVermietung ⟨2018, 1, 1⟩ ⟨2025, 3, 1⟩ = none ∧
    vermietungVoraussetzungen musterVermietung ⟨2018, 1, 2⟩ ⟨2017, 12, 31⟩ = none := by decide +kernel

theorem zweite_wohnung_nicht_partner :
    zweiteWohnungFuer .ehegatte ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some false ∧ zweiteWohnungFuer .lebensgefaehrte ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some false ∧
    zweiteWohnungFuer .eingetragenerPartner ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some false ∧
    zweiteWohnungFuer .verwandtGeradeLinie ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some true ∧ zweiteWohnungFuer .geschwister ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some true ∧
    zweiteWohnungFuer .sonstige ⟨2018, 1, 2⟩ ⟨2025, 1, 1⟩ = some false ∧ zweiteWohnungFuer .geschwister ⟨2018, 1, 2⟩ ⟨2017, 1, 1⟩ = none := by
  decide +kernel

theorem aufgabe_ohne_zustimmung :
    aufgabePflicht false false .ja true ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    aufgabePflicht false true .ja false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .nein ∧
    aufgabePflicht false true .nein true ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .nein ∧
    aufgabePflicht false true .nein false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .ja ∧
    aufgabePflicht false true .offen false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .offen ∧
    aufgabePflicht true false .nein false ⟨2018, 1, 2⟩ ⟨2025, 6, 1⟩ = some .nein ∧
    aufgabePflicht true false .nein false ⟨2018, 1, 2⟩ ⟨2024, 12, 31⟩ = none ∧
    aufgabePflicht false false .nein false ⟨2018, 1, 1⟩ ⟨2025, 6, 1⟩ = none := by decide +kernel

/-- Bezug am 1. September 2025: Ende am Montag, 2. März 2026. -/
theorem aufgabe_frist_grenze :
    aufgabeRechtzeitig ⟨2018, 1, 2⟩ ⟨2025, 9, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧ aufgabeRechtzeitig ⟨2018, 1, 2⟩ ⟨2025, 9, 1⟩ ⟨2026, 3, 3⟩ = some .nein := by
  decide +kernel

/-- Genau 10 % ändern nichts; schon eine Einheit mehr hebt die Beträge und rundet sie auf volle 1000 Euro auf. -/
theorem anpassung_erst_ueber_zehn :
    anpassung ⟨5300000, 8200000, 800000⟩ 1000 1100 ⟨2025, 6, 1⟩ = some ⟨5300000, 8200000, 800000⟩ ∧
    anpassung ⟨5300000, 8200000, 800000⟩ 1000 1101 ⟨2025, 6, 1⟩ = some ⟨5900000, 9100000, 900000⟩ ∧
    anpassung ⟨5300000, 8200000, 800000⟩ 1000 900 ⟨2025, 6, 1⟩ = some ⟨5300000, 8200000, 800000⟩ ∧
    anpassung ⟨5300000, 8200000, 800000⟩ 1000 899 ⟨2025, 6, 1⟩ = some ⟨4800000, 7400000, 800000⟩ ∧
    anpassung ⟨5300000, 8200000, 800000⟩ 0 1101 ⟨2025, 6, 1⟩ = none ∧
    anpassung ⟨5300000, 8200000, 800000⟩ 1000 1101 ⟨2024, 12, 31⟩ = none := by decide +kernel

theorem antrag_ohne_beilage :
    antragEingebracht true false false false ⟨2025, 6, 1⟩ = some false ∧
    antragEingebracht false false true false ⟨2025, 6, 1⟩ = some false ∧
    antragEingebracht true true true true ⟨2025, 6, 1⟩ = some true ∧
    antragEingebracht false false false false ⟨2025, 6, 1⟩ = some true ∧
    antragEingebracht false false false false ⟨2024, 12, 31⟩ = none ∧
    ablehnungWegenFalscherAngaben true ⟨2025, 6, 1⟩ = some .ja ∧
    ablehnungWegenFalscherAngaben false ⟨2025, 6, 1⟩ = some .offen ∧
    ablehnungWegenFalscherAngaben true ⟨2024, 12, 31⟩ = none := by decide +kernel

example : wohnungNutzflaecheGenuegt 2500 ⟨2025, 6, 1⟩ = some true ∧ wohnungNutzflaecheGenuegt 2499 ⟨2025, 6, 1⟩ = some false ∧
    wohnungNutzflaecheGenuegt 2500 ⟨2024, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.KtnWBFG.Nutzung
