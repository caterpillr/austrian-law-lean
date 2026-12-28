import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ASVG: Dienstgeber, Bevollmächtigte und Selbstmeldung (§§ 35 bis 39 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 35 (`NOR40211780`),
§ 35a (`NOR40275034`), § 36 (`NOR40262579`), § 37 (`NOR40120998`), § 37a (`NOR12093480`), § 37b (`NOR12093481`),
§ 37c (`NOR40211035`), § 37d (`NOR40211036`), § 38 (`NOR12093484`), § 38a (`NOR40201625`), § 39 (`NOR12093485`).

Zitate:
* **§ 35 Abs 1 Satz 1 ASVG:** „Als Dienstgeber im Sinne dieses Bundesgesetzes gilt derjenige, für dessen Rechnung der Betrieb
  (die Verwaltung, die Hauswirtschaft, die Tätigkeit) geführt wird, in dem der Dienstnehmer (Lehrling) in einem
  Beschäftigungs(Lehr)verhältnis steht“.
* **§ 35 Abs 2 Satz 4:** „gilt der/die Beschäftiger/in nicht als Dienstgeber/in“.
* **§ 35 Abs 3:** „Der Dienstgeber kann die Erfüllung der ihm nach den §§ 33 und 34 obliegenden Pflichten auf Bevollmächtigte
  übertragen. Name und Anschrift dieser Bevollmächtigten sind unter deren Mitfertigung dem zuständigen Versicherungsträger
  bekanntzugeben.“
* **§ 35 Abs 4:** „Der Dienstnehmer hat die in den §§ 33 und 34 vorgeschriebenen Meldungen selbst zu erstatten,“ (lit a bis c).
* **§ 35a Abs 3 Satz 2:** „als Dienstgeber das Auftrag gebende Unternehmen, wenn es wusste oder wissen musste, dass es sich
  beim Auftrag nehmenden Unternehmen um ein Scheinunternehmen nach § 8 SBBG handelt, und nicht beweist, von diesen Personen
  keine Arbeitsleistungen erhalten zu haben oder zu erhalten.“
* **§ 39 Satz 1:** „Die nach den §§ 16 bis 20 freiwillig Versicherten haben alle für die Versicherung bedeutsamen Änderungen
  dem zuständigen Versicherungsträger binnen einer Woche zu melden.“

## Rechtsprechung

* VwGH 2. 4. 2026, Ra 2026/08/0032 (`ECLI:AT:VWGH:2026:RA2026080032.L01`, Stammrechtssatz): Die Übertragung an Bevollmächtigte
  nach § 35 Abs 3 wirkt nur, wenn Name, Anschrift und Mitfertigung dem Versicherungsträger bekanntgegeben werden.
* VwGH 3. 9. 2026, Ra 2025/08/0025 (`ECLI:AT:VWGH:2026:RA2025080025.L14`): Wer einen beherrschenden Einfluss auf den
  Dienstgeber ausübt, ist nicht sein Dienstnehmer; niemand ist sein eigener Dienstnehmer. Nicht modelliert.

Abgefragt am 28. 12. 2026: `ASVG §35`, VwGH, 441 Treffer, zehn angezeigt, zwei ausgewertet.

## Spannungen

**Wortlaut:**
* § 35 Abs 3 nennt nur die Pflichten nach §§ 33 und 34; § 35a Abs 3 Satz 3 erklärt für Scheinunternehmen § 49 sinngemäß.

## Nicht modelliert

Wer im Einzelfall Dienstgeber nach § 35 Abs 1 ist (Tatfrage), die Liste der Meldepflichtigen in § 36 Abs 1 (reine
Zuständigkeitsliste) und die Meldungen der Ministerien und Träger (§§ 37c, 37d, 38, 38a).

## Stellen

@nicht-modelliert p35/abs1/satz1: Dienstgeberbegriff, Tatfrage ohne Rechenregel
@nicht-modelliert p35/abs1/satz2: entsprechende Geltung des Dienstgeberbegriffs
@nicht-modelliert p35a/abs1: Bindung an die Feststellung der Abgabenbehörde
@nicht-modelliert p35a/abs2/satz1: Datenfluss zwischen Behörden
@nicht-modelliert p35a/abs2/satz2: Datenfluss zwischen Behörden
@nicht-modelliert p35a/abs3/satz1: Ermittlungspflicht des Trägers
@nicht-modelliert p35a/abs3/satz3: Verweis auf § 49, siehe Spannungen
@nicht-modelliert p36/abs1/satz1: Liste der Meldepflichtigen, reine Zuständigkeit
@nicht-modelliert p36/abs1/z1: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z3: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z4: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z5: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z6: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z7: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z8: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z10: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z11: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z12: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z13: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z13a: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z13b: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z14: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z15: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z16: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z17: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z18: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z19: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z19a: Zuständigkeitsliste
@nicht-modelliert p36/abs1/z20: Zuständigkeitsliste
@nicht-modelliert p36/abs2: entsprechende Geltung des § 35 Abs 3
@nicht-modelliert p36/abs3/satz2: entsprechende Anwendung der §§ 33 Abs 1 und 34 Abs 1
@nicht-modelliert p37/t1/satz1: Verweis auf die §§ 33 bis 36 mit anderem Empfänger
@nicht-modelliert p37/t1/satz2: Verweis auf das GSVG
@nicht-modelliert p37/t1/satz3: Verweis auf die Satzung
@nicht-modelliert p37a/t1: Verweis auf die §§ 33 bis 35 mit anderem Empfänger
@nicht-modelliert p37b/t1: Verweis auf die §§ 33 und 34 und die Satzung
@nicht-modelliert p37c/t1/satz1: Datenfluss vom Ministerium zum Dachverband
@nicht-modelliert p37c/t1/satz2: Verordnungsermächtigung
@nicht-modelliert p37d/t1/satz1: Datenfluss vom Ministerium zum Dachverband
@nicht-modelliert p37d/t1/satz2: Verordnungsermächtigung
@nicht-modelliert p38/t1: Datenfluss zwischen Trägern, ‚unverzüglich‘
@nicht-modelliert p38a/t1: Meldung der Stellen bei Leistungsbezug, ‚unverzüglich‘
@nicht-modelliert p39/t1/satz2: Zuständiger Träger
@nicht-modelliert p39/t1/satz3: Wirkung für die Pensionsversicherung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 bis 39 ASVG, VwGH Ra 2026/08/0032 | `asvg_selbstmeldung35_faelle`, `asvg_bevollmaechtigte35`

namespace AustrianLawLean.ASVG.Dienstgeber35

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Pflichtversicherte ohne gewöhnlichen Dienstgeber (§ 35 Abs 2). -/
inductive Gruppe where
  /-- § 4 Abs 1 Z 4 und 5, § 8 Abs 1 Z 3 lit c und m (Ausbildung, Therapie, Unterbringung). -/
  | einrichtung
  /-- § 4 Abs 1 Z 8 (berufliche Ausbildung durch einen Versicherungsträger). -/
  | berufsausbildungTraeger
  /-- § 4 Abs 1 Z 9 (Entwicklungshilfe). -/
  | entwicklungshilfe
  /-- § 4 Abs 1 Z 11, § 8 Abs 1 Z 4a (Freiwilligengesetz). -/
  | freiwilligendienst
  /-- Heimarbeiter (§ 4 Abs 1 Z 7). -/
  | heimarbeit
  /-- Überlassene Arbeitskräfte nach § 3 Abs 3 vorletzter Satz. -/
  | ueberlassungNach3
  deriving DecidableEq, Repr

/-- Wer als Dienstgeber gilt. -/
inductive Dienstgeberrolle where
  | traegerDerEinrichtung
  | gewaehrenderVersicherungstraeger
  | entwicklungshilfeorganisation
  | traegerNachFreiwilligengesetz
  | auftraggeber
  | beschaeftiger
  deriving DecidableEq, Repr

/-- § 35 Abs 2 Satz 1 bis 3.
    @key p35/abs2/satz1, p35/abs2/satz2, p35/abs2/satz3 -/
def dienstgeberBei : Gruppe → Dienstgeberrolle
  | .einrichtung => .traegerDerEinrichtung
  | .berufsausbildungTraeger => .gewaehrenderVersicherungstraeger
  | .entwicklungshilfe => .entwicklungshilfeorganisation
  | .freiwilligendienst => .traegerNachFreiwilligengesetz
  | .heimarbeit => .auftraggeber
  | .ueberlassungNach3 => .beschaeftiger

/-- § 35 Abs 2 Satz 4: Im Zusammenschluss unter einheitlicher Leitung (etwa Organfunktion) oder sinngemäß bei Körperschaften
    öffentlichen Rechts gilt der Beschäftiger nicht als Dienstgeber; sonst sagt der Satz nichts.
    @key p35/abs2/satz4 -/
def beschaeftigerIstNichtDienstgeber (konzerninterneUeberlassung : Bool) : Wertung :=
  if konzerninterneUeberlassung then .ja else .offen

/-- § 35 Abs 3 (mit Ra 2026/08/0032): Wirksam übertragen ist erst, wenn Name, Anschrift und Mitfertigung bekanntgegeben sind.
    @key p35/abs3/satz1, p35/abs3/satz2 -/
def uebertragungWirkt (uebertragen name anschrift mitfertigung : Bool) : Bool :=
  uebertragen && name && anschrift && mitfertigung

/-- § 35 Abs 4: Die Dienstnehmerin oder der Dienstnehmer muss sich selbst melden, wenn der Dienstgeber exterritorial oder
    privilegiert ist (lit a), keine Betriebsstätte im Inland hat und keine der beiden EU-Verordnungen gilt (lit b), oder das
    Verhältnis dem Dienstleistungsscheckgesetz unterliegt (lit c).
    @key p35/abs4/satz1, p35/abs4/lita, p35/abs4/litb, p35/abs4/litc -/
def dienstnehmerMeldetSelbst (vorrechte keineBetriebsstaetteInland euVerordnungAnwendbar dienstleistungsscheck : Bool) :
    Bool :=
  vorrechte || (keineBetriebsstaetteInland && !euVerordnungAnwendbar) || dienstleistungsscheck

/-- § 36 Abs 3: Vorstandsmitglieder (§ 4 Abs 1 Z 6) und heimarbeitergleichgestellte Personen melden selbst.
    @key p36/abs3/satz1 -/
def meldetSelbst36 (vorstandsmitglied heimarbeitergleichgestellt : Bool) : Bool :=
  vorstandsmitglied || heimarbeitergleichgestellt

/-- § 35a Abs 3 Satz 2: Wurde Arbeit beim Scheinunternehmen glaubhaft gemacht (Satz 1) und ist der Dienstgeber nicht zu
    ermitteln, gilt ab der rechtskräftigen Feststellung (rechtskraft; für den Zeitraum ab tag) das Auftrag gebende Unternehmen,
    wenn es vom Scheinunternehmen wusste oder wissen musste und nicht beweist, keine Arbeit erhalten zu haben. Die anderen
    Fälle regelt der Satz nicht.
    @key p35a/abs3/satz2 -/
def auftraggeberGiltAlsDienstgeber (arbeitGlaubhaft dienstgeberErmittelbar : Bool) (rechtskraft : Option Datum)
    (tag : Datum) (wissen : Wertung) (beweisKeineArbeit : Bool) : Wertung :=
  if !arbeitGlaubhaft || dienstgeberErmittelbar || beweisKeineArbeit || !rechtskraft.any (Datum.le · tag) then .offen
  else match wissen with
    | .ja => .ja
    | _ => .offen

/-- § 39 Satz 1: freiwillig Versicherte melden Änderungen binnen einer Woche.
    @key p39/t1/satz1 -/
def aenderungFreiwilligRechtzeitig (aenderung tag : Datum) : Wertung :=
  inFrist (argKalender .offen) (aenderung.plusTage 7) tag

/-- Wer sich selbst melden muss, je Fall des § 35 Abs 4. -/
theorem asvg_selbstmeldung35_faelle :
    dienstnehmerMeldetSelbst true false false false = true ∧ dienstnehmerMeldetSelbst false true false false = true ∧
    dienstnehmerMeldetSelbst false true true false = false ∧ dienstnehmerMeldetSelbst false false false true = true ∧
    dienstnehmerMeldetSelbst false false false false = false ∧
    meldetSelbst36 true false = true ∧ meldetSelbst36 false true = true ∧ meldetSelbst36 false false = false := by decide

/-- Fehlt eines, wirkt die Übertragung nicht. -/
theorem asvg_bevollmaechtigte35 :
    uebertragungWirkt true true true true = true ∧ uebertragungWirkt false true true true = false ∧
    uebertragungWirkt true false true true = false ∧ uebertragungWirkt true true false true = false ∧
    uebertragungWirkt true true true false = false := by decide

/-- Zuordnung nach § 35 Abs 2, Scheinunternehmen und die Wochenfrist des § 39. -/
theorem asvg_dienstgeber35_zuordnung :
    dienstgeberBei .einrichtung = .traegerDerEinrichtung ∧ dienstgeberBei .heimarbeit = .auftraggeber ∧
    dienstgeberBei .ueberlassungNach3 = .beschaeftiger ∧ beschaeftigerIstNichtDienstgeber true = .ja ∧
    beschaeftigerIstNichtDienstgeber false = .offen ∧
    auftraggeberGiltAlsDienstgeber true false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .ja false = .ja ∧
    auftraggeberGiltAlsDienstgeber true false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 1⟩ .ja false = .offen ∧
    auftraggeberGiltAlsDienstgeber true false none ⟨2026, 3, 2⟩ .ja false = .offen ∧
    auftraggeberGiltAlsDienstgeber false false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .ja false = .offen ∧
    auftraggeberGiltAlsDienstgeber true false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .nein false = .offen ∧
    auftraggeberGiltAlsDienstgeber true true (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .ja false = .offen ∧
    auftraggeberGiltAlsDienstgeber true false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .ja true = .offen ∧
    aenderungFreiwilligRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .ja ∧
    aenderungFreiwilligRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .nein := by decide +kernel

/-- Alle Zuordnungen des § 35 Abs 2, unklares Wissen und die sieben Tage an einem Werktagsende. -/
theorem asvg_dienstgeber35_alle_gruppen :
    dienstgeberBei .berufsausbildungTraeger = .gewaehrenderVersicherungstraeger ∧
    dienstgeberBei .entwicklungshilfe = .entwicklungshilfeorganisation ∧
    dienstgeberBei .freiwilligendienst = .traegerNachFreiwilligengesetz ∧
    auftraggeberGiltAlsDienstgeber true false (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ .offen false = .offen ∧
    aenderungFreiwilligRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = .ja ∧
    aenderungFreiwilligRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 11⟩ = .nein := by decide +kernel

/-- Endet die Woche des § 39 am Karfreitag, bleibt der Dienstag nach Ostern offen. -/
theorem asvg_freiwillig39_karfreitag : aenderungFreiwilligRechtzeitig ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ = .offen := by
  decide +kernel

end AustrianLawLean.ASVG.Dienstgeber35
