import AustrianLawLean.Grundlagen.Wertung

/-!
# Für wen gilt das Urlaubsgesetz? (§§ 1, 8, 13, 14, 15, 17, 18, 19, Art. 8, 9, 10, 79 UrlG)

Das Gesetz hat zwei Abschnitte mit eigenem Geltungsbereich: den Erholungsurlaub (§ 1) und die Pflegefreistellung (§ 15).
Bauarbeiter und Theaterarbeit sind nur vom Erholungsurlaub ausgenommen, die Pflegefreistellung gilt für sie.
Dazu die Aufzeichnungen und die Strafe (§§ 8, 13), günstigere alte Regelungen (§ 14), die Grenzen für Verträge (§§ 17, 18) und
die Verlängerung im Gastgewerbe (Art. 9).

**Befund:** Bauarbeiter und Theaterarbeit haben keinen Erholungsurlaub nach diesem Gesetz, aber die Pflegefreistellung
(`bau_nur_pflege`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, UrlG (Gesetzesnummer `10008376`): § 1 (`NOR40123059`),
§ 8 (`NOR12097977`), § 13 (`NOR40022536`), § 14 (`NOR12097984`), § 15 (`NOR12097985`), § 17 (`NOR12097987`),
§ 18 (`NOR12097988`), § 19 (`NOR40255836`), Art. 8 (`NOR40123061`), Art. 9 (`NOR40014739`), Art. 10 (`NOR40022538`),
Art. 79 (`NOR40113052`).

Zitate:
* **§ 1 Abs 1 UrlG:** „Die Bestimmungen dieses Abschnittes gelten für Arbeitnehmer aller Art, deren Arbeitsverhältnis auf einem
  privatrechtlichen Vertrag beruht.“
* **§ 1 Abs 2 UrlG:** ausgenommen sind unter anderem „Arbeitsverhältnisse zum Bund, auf die dienstrechtliche Vorschriften
  anzuwenden sind, die den Urlaubsanspruch zwingend regeln;“ (Z 4) und „Arbeitsverhältnisse, auf die das
  Bauarbeiter-Urlaubsgesetz 1972, BGBl. Nr. 414/1972, anzuwenden ist;“ (Z 6).
* **§ 15 Abs 2 Z 4 UrlG:** „Arbeitsverhältnisse zum Bund, auf die dienstrechtliche Vorschriften anzuwenden sind, welche den
  wesentlichen Inhalt des Arbeitsverhältnisses zwingend regeln;“
* **§ 8 Abs 2 UrlG:** „Die Verpflichtung nach Abs. 1 ist auch dann erfüllt, wenn diese Angaben aus Aufzeichnungen hervorgehen,
  die der Arbeitgeber zum Nachweis der Erfüllung anderer Verpflichtungen führt.“
* **§ 13 UrlG:** „mit einer Geldstrafe bis 218 Euro zu bestrafen.“
* **§ 17 UrlG:** „Die Rechte, die dem Arbeitnehmer auf Grund des § 16 zustehen, können durch Arbeitsvertrag,
  Arbeits(Dienst)ordnung, Betriebsvereinbarung oder Kollektivvertrag weder aufgehoben noch beschränkt werden.“
* **Art. 9 UrlG:** „Dieser Teil hat die Hälfte dieses Urlaubsanspruchs, höchstens jedoch sieben Werktage zu betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze:

* OGH **RS0106830** (`ECLI:AT:OGH0002:1997:RS0106830`), zu § 17: »Eine Schmälerung einer Umsatzprovision im Krankheitsfall und
  Urlaubsfall, bei Pflegefreistellung und Dienstfreistellung ist unzulässig; eine derartige Vereinbarung ist unwirksam.«
* OGH **RS0100004** (`ECLI:AT:OGH0002:1996:RS0100004`), zu § 8: »Die hier genannten Aufzeichnungen dienen in erster Linie zur
  Erleichterung der Kontrolle der Gesetzmäßigkeit der Urlaubsgewährung durch die mit der Wahrung des Arbeitnehmerschutzes
  betrauten Behörden. Sie haben für das Ausmaß des Urlaubsanspruches keine konstitutive Wirkung. Ein subjektives Recht des
  Arbeitnehmers auf Vornahme von bestimmten Eintragungen in diese Aufzeichnungen besteht nicht.«
* OGH **RS0108749** (`ECLI:AT:OGH0002:1997:RS0108749`), zu § 8: »Die den Arbeitgeber treffende Aufzeichnungspflicht gemäß § 8
  UrlG schließt eine Schätzung des anders nicht feststellbaren Urlaubsverbrauches - erschwert durch schlampige Aufzeichnungen und
  Verbrauch von Zeitausgleich beziehungsweise Beurteilung einzelner Tage des Fernbleibens - gemäß § 273 Abs 1 ZPO nicht aus.«
* OGH **RS0077334** (`ECLI:AT:OGH0002:1984:RS0077334`), zu § 14: »Das Ziel des UrlG war die Zusammenfassung und
  Vereinheitlichung des gesetzlichen Urlaubsrechts, wogegen in Urlaubsregelungen, die nicht auf Gesetzesstufe stehen, nicht
  eingegriffen werden sollte. Doppelanrechnungen auf Grund etwa einer vereinbarten Verdienstzeitenanrechnung und einer
  Anrechnung im Sinne des § 3 Abs 2 Z 1 UrlG sollten durch den § 14 Abs 1 UrlG ausgeschlossen werden.«

Für §§ 13, 15, 18, Art. 8, 10 und 79 fand die Abfrage (OGH, mit „UrlG“ und der Bestimmung) keinen Rechtssatz (je 0 Treffer).

## Annahmen

* § 1 Abs 2 Z 1 und § 15 Abs 2 Z 1 nennen ein Landarbeitsgesetz von 1948. Ob ein Arbeitsverhältnis heute darunter fällt, stellt
  dieses Modul nicht fest: die Eingabe `landarbeit` heißt „die Z 1 ist erfüllt“.
* Die Verlängerung nach Art. 9 rechnet in halben Werktagen. Wie eine halbe Zahl zu runden ist, sagt das Gesetz nicht.

## Nicht modelliert

Ob ein Vertrag privatrechtlich ist, ob dienstrechtliche Vorschriften den Urlaub oder den wesentlichen Inhalt zwingend regeln
und ob ein Kollektivvertrag die Verlängerung nach Art. 9 vorsieht, sind Eingaben. Die Sonderregel für vor 2004 begründete
ÖBB-Dienstverhältnisse (RS0123205) ist nicht gerechnet. Die übrigen Sätze:

* @nicht-modelliert 10008376/p1/abs2/satz1: Einleitungssatz „Ausgenommen sind“; die Ausnahmen sind in den Ziffern gerechnet
* @nicht-modelliert 10008376/p15/abs2/satz1: Einleitungssatz „Ausgenommen sind“; die Ausnahmen sind in den Ziffern gerechnet
* @nicht-modelliert 10008376/p19/abs1: Inkrafttreten 1993, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs2: Inkrafttreten 1993, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs3: Inkrafttreten 1995 für Urlaubsjahre ab 1994, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs4/satz1: Inkrafttreten 1. Jänner 2000, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs4/satz2: Übergang für Urlaubsjahre nach dem 1. Jänner 2000, abgelaufen
* @nicht-modelliert 10008376/p19/abs5: Inkrafttreten 1. Jänner 2001, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs6: Außerkrafttreten des § 9 mit Ablauf 2000
* @nicht-modelliert 10008376/p19/abs7/satz1: Inkrafttreten 1. Oktober 2000, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs7/satz2: Erstattungsansprüche, die bis 30. September 2000 entstanden sind
* @nicht-modelliert 10008376/p19/abs9: Inkrafttreten 1. Juli 2002, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs10: Inkrafttreten 1. Jänner 2010, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs11: Inkrafttreten 1. Jänner 2011, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs12: Inkrafttreten 1. Jänner 2013, Stichtag vergangen
* @nicht-modelliert 10008376/p19/abs13: Inkrafttreten des neuen § 10 Abs 2 (BGBl. I Nr. 167/2022), Stichtag vergangen
* @nicht-modelliert 10008376/art8/abs1/satz1: hebt alte Vorschriften auf; ohne Wirkung für heutige Fälle
* @nicht-modelliert 10008376/art8/abs1/z1: Aufhebung alter Bestimmungen des Angestelltengesetzes
* @nicht-modelliert 10008376/art8/abs1/z2: Aufhebung alter Bestimmungen des Gutsangestelltengesetzes
* @nicht-modelliert 10008376/art8/abs1/z3: Aufhebung einer Bestimmung zum Jugendlichenschutz
* @nicht-modelliert 10008376/art8/abs1/z4: Aufhebung des Arbeiterurlaubsgesetzes 1959
* @nicht-modelliert 10008376/art8/abs1/z5: Aufhebung eines Gesetzes von 1964
* @nicht-modelliert 10008376/art8/abs2: Verweise auf aufgehobene Vorschriften
* @nicht-modelliert 10008376/art8/abs3: Außerkrafttreten des § 1 Abs 3 mit Ablauf 2010
* @nicht-modelliert 10008376/art10/abs1: Inkrafttreten 1977 und 1978
* @nicht-modelliert 10008376/art10/abs1a/satz1: Inkrafttreten 1993
* @nicht-modelliert 10008376/art10/abs1a/satz2: Zusatzurlaub ab dem Urlaubsjahr mit dem 1. Jänner 1993
* @nicht-modelliert 10008376/art10/abs1b: Inkrafttreten 2001
* @nicht-modelliert 10008376/art10/abs2: Vollziehung
* @nicht-modelliert 10008376/art10/abs3/satz1: Ermächtigung zu Verordnungen
* @nicht-modelliert 10008376/art10/abs3/satz2: Frühestes Inkrafttreten der Verordnungen
* @nicht-modelliert 10008376/art79/abs1: Inkrafttreten anderer Gesetze (Sammelgesetz zum Partnerschaftsgesetz)
* @nicht-modelliert 10008376/art79/abs2/satz1: Übergang für Strafbestimmungen anderer Gesetze
* @nicht-modelliert 10008376/art79/abs2/satz2: Übergang für Strafverfahren

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 8, 13, 14, 15, 17, 18, Art. 9 UrlG | `bau_nur_pflege`, `bund_zwingender_urlaub`, `strafe_nie_neben_strengerer`

namespace AustrianLawLean.UrlG.Geltung1

open Grundlagen.Wertung

/-- Die Fallgruppen der Ausnahmen in § 1 Abs 2 und § 15 Abs 2. -/
inductive Gruppe where
  /-- keine der Ausnahmen -/
  | sonstige
  /-- Z 1: Land- und Forstarbeit im Sinn der Z 1 -/
  | landarbeit
  /-- Z 2: Heimarbeit nach dem Heimarbeitsgesetz -/
  | heimarbeit
  /-- Z 3: Land, Gemeindeverband oder Gemeinde -/
  | landOderGemeinde
  /-- Z 4: Bund; `urlaubZwingend` für § 1, `inhaltZwingend` für § 15 -/
  | bund (urlaubZwingend inhaltZwingend : Bool)
  /-- Z 5: Stiftung, Anstalt oder Fonds mit sinngemäß angewendetem Vertragsbedienstetengesetz -/
  | stiftungMitVbg
  /-- § 1 Abs 2 Z 6: Bauarbeiter-Urlaubsgesetz -/
  | bauarbeit
  /-- § 1 Abs 2 Z 7: Theaterarbeit -/
  | theater
  deriving DecidableEq, Repr

/-- § 1: Gelten die Regeln über den Erholungsurlaub?
@key 10008376/p1/abs1, 10008376/p1/abs2/z1, 10008376/p1/abs2/z2, 10008376/p1/abs2/z3, 10008376/p1/abs2/z4, 10008376/p1/abs2/z5, 10008376/p1/abs2/z6, 10008376/p1/abs2/z7 -/
def erholungsurlaubGilt (privatrechtlich : Bool) (g : Gruppe) : Bool :=
  privatrechtlich &&
    match g with
    | .sonstige => true
    | .bund urlaubZwingend _ => !urlaubZwingend
    | _ => false

/-- § 15: Gelten die Regeln über die Pflegefreistellung?
@key 10008376/p15/abs1, 10008376/p15/abs2/z1, 10008376/p15/abs2/z2, 10008376/p15/abs2/z3, 10008376/p15/abs2/z4, 10008376/p15/abs2/z5 -/
def pflegeGilt (privatrechtlich : Bool) (g : Gruppe) : Bool :=
  privatrechtlich &&
    match g with
    | .sonstige => true
    | .bauarbeit => true
    | .theater => true
    | .bund _ inhaltZwingend => !inhaltZwingend
    | _ => false

/-- Die vier Angaben nach § 8 Abs 1, in einer Aufzeichnung vorhanden oder nicht. -/
structure Angaben where
  eintrittDienstzeitenAusmass : Bool
  zeitDesUrlaubs : Bool
  entgeltUndAuszahlung : Bool
  /-- Angaben zur Umstellung des Urlaubsjahres (Z 4) -/
  umstellung : Bool
  deriving DecidableEq, Repr

/-- § 8: Sind die Aufzeichnungen vollständig? Eine Angabe zählt auch, wenn sie in Aufzeichnungen für andere Pflichten steht
(Abs 2). Die Angaben zur Umstellung braucht es nur, wenn das Urlaubsjahr nicht das Arbeitsjahr ist (Z 4).
@key 10008376/p8/abs1/satz1, 10008376/p8/abs1/z1, 10008376/p8/abs1/z2, 10008376/p8/abs1/z3, 10008376/p8/abs1/z4, 10008376/p8/abs2 -/
def aufzeichnungenVollstaendig (umgestellt : Bool) (urlaub andere : Angaben) : Bool :=
  (urlaub.eintrittDienstzeitenAusmass || andere.eintrittDienstzeitenAusmass) &&
  (urlaub.zeitDesUrlaubs || andere.zeitDesUrlaubs) &&
  (urlaub.entgeltUndAuszahlung || andere.entgeltUndAuszahlung) &&
  (!umgestellt || urlaub.umstellung || andere.umstellung)

/-- Höchstbetrag der Geldstrafe nach § 13, in Cent. -/
def strafeHoechstensCent : Nat := 21800

/-- § 13: Höchste Geldstrafe nach dem Urlaubsgesetz in Cent. Sind die Aufzeichnungen vollständig oder ist die Tat nach anderen
Vorschriften strenger strafbar, gibt es nach § 13 keine.
@key 10008376/p13/t1 -/
def strafeNachUrlGCent (vollstaendig strengereVorschrift : Bool) : Nat :=
  if !vollstaendig && !strengereVorschrift then strafeHoechstensCent else 0

/-- § 13 in der Fassung von 2001 gilt für Sachverhalte nach dem 31. Dezember 2001 (§ 19 Abs 8); für frühere ist hier nichts
gesagt.
@key 10008376/p19/abs8 -/
def strafFassungGilt (tatJahr : Nat) : Wertung := if 2002 ≤ tatJahr then .ja else .offen

/-- § 14 Abs 1: Eine beim Inkrafttreten bestehende günstigere Regelung bleibt. In Werktagen Urlaub ist das der höhere der beiden
Werte, nicht die Summe (RS0077334 zur Doppelanrechnung).
@key 10008376/p14/abs1 -/
def urlaubMitAltregel (gesetzWerktage altWerktage : Nat) (bestandBeiInkrafttreten : Bool) : Nat :=
  if bestandBeiInkrafttreten then max gesetzWerktage altWerktage else gesetzWerktage

/-- § 14 Abs 2: Ein bestehender Kollektivvertrag oder eine Betriebsvereinbarung gilt als Regelung nach § 2 Abs 4 oder § 6 Abs 5,
soweit sie diesen Bestimmungen entspricht.
@key 10008376/p14/abs2 -/
def giltAlsAbweichendeRegelung (bestandBeiInkrafttreten betrifftUmstellungOderEntgelt entspricht : Bool) : Wertung :=
  if bestandBeiInkrafttreten && betrifftUmstellungOderEntgelt then (if entspricht then .ja else .nein) else .offen

/-- §§ 17 und 18: Tage Pflegefreistellung, wenn eine andere Regelung `regelung` Tage vorsieht. Weniger als § 16 wirkt nicht,
mehr bleibt unberührt.
@key 10008376/p17/t1, 10008376/p18/t1 -/
def pflegeTage (nachGesetz regelung : Nat) : Nat := max nachGesetz regelung

/-- Art. 9: Verlängerung im Gastgewerbe in halben Werktagen. Nur wenn der Kollektivvertrag sie vorsieht; dann die Hälfte des im
laufenden Urlaubsjahr erworbenen Anspruchs, höchstens sieben Werktage (14 halbe). `erworben` sind ganze Werktage.
@key 10008376/art9/t1, 10008376/art9/t1/satz1, 10008376/art9/t1/satz2 -/
def verlaengerungHalbeTage (kvGastgewerbe kvSiehtVerlaengerungVor : Bool) (erworben : Nat) : Nat :=
  if kvGastgewerbe && kvSiehtVerlaengerungVor then min erworben 14 else 0

/-- Bauarbeiter und Theaterarbeit: kein Erholungsurlaub nach dem UrlG, aber Pflegefreistellung. -/
theorem bau_nur_pflege :
    (erholungsurlaubGilt true .bauarbeit = false ∧ pflegeGilt true .bauarbeit = true) ∧
    (erholungsurlaubGilt true .theater = false ∧ pflegeGilt true .theater = true) := by decide

/-- Beim Bund entscheiden zwei verschiedene Fragen: Regelt das Dienstrecht nur den Urlaub zwingend, gilt die
Pflegefreistellung weiter. -/
theorem bund_zwingender_urlaub :
    erholungsurlaubGilt true (.bund true false) = false ∧ pflegeGilt true (.bund true false) = true ∧
    erholungsurlaubGilt true (.bund false true) = true ∧ pflegeGilt true (.bund false true) = false := by decide

/-- Wer keinen privatrechtlichen Vertrag hat, fällt aus beiden Abschnitten. -/
theorem ohne_privatvertrag_nichts (g : Gruppe) :
    erholungsurlaubGilt false g = false ∧ pflegeGilt false g = false := by
  simp [erholungsurlaubGilt, pflegeGilt]

/-- Jede einzelne Ausnahme des Erholungsurlaubs. -/
theorem ausnahmen_erholungsurlaub :
    erholungsurlaubGilt true .landarbeit = false ∧ erholungsurlaubGilt true .heimarbeit = false ∧
    erholungsurlaubGilt true .landOderGemeinde = false ∧ erholungsurlaubGilt true .stiftungMitVbg = false ∧
    erholungsurlaubGilt true .sonstige = true := by decide

/-- Jede einzelne Ausnahme der Pflegefreistellung. -/
theorem ausnahmen_pflege :
    pflegeGilt true .landarbeit = false ∧ pflegeGilt true .heimarbeit = false ∧
    pflegeGilt true .landOderGemeinde = false ∧ pflegeGilt true .stiftungMitVbg = false ∧
    pflegeGilt true .sonstige = true := by decide

/-- Fehlt der Eintrag über den verbrauchten Urlaub überall, sind die Aufzeichnungen unvollständig. -/
theorem ohne_urlaubszeit_unvollstaendig (u : Bool) (a b : Angaben) (ha : a.zeitDesUrlaubs = false)
    (hb : b.zeitDesUrlaubs = false) : aufzeichnungenVollstaendig u a b = false := by
  simp [aufzeichnungenVollstaendig, ha, hb]

/-- Die Umstellung muss nur vermerkt sein, wenn umgestellt wurde. -/
theorem umstellung_nur_bei_umstellung :
    aufzeichnungenVollstaendig false ⟨true, true, true, false⟩ ⟨false, false, false, false⟩ = true ∧
    aufzeichnungenVollstaendig true ⟨true, true, true, false⟩ ⟨false, false, false, false⟩ = false := by decide

/-- Gibt es eine strengere Strafnorm, verhängt man nach § 13 keine Strafe. -/
theorem strafe_nie_neben_strengerer (v : Bool) : strafeNachUrlGCent v true = 0 := by
  cases v <;> rfl

theorem strafe_hoechstens_218 (v s : Bool) : strafeNachUrlGCent v s ≤ 21800 := by
  cases v <;> cases s <;> decide

theorem urlg_verlaengerung_beispiele :
    verlaengerungHalbeTage true true 9 = 9 ∧ verlaengerungHalbeTage true true 14 = 14 ∧
    verlaengerungHalbeTage true true 30 = 14 ∧ verlaengerungHalbeTage true false 30 = 0 := by decide

/-- Höchststrafe 218 Euro, nur bei unvollständigen Aufzeichnungen ohne strengere Vorschrift; die Fassung gilt ab 2002. -/
theorem strafe_grenzwerte :
    strafeNachUrlGCent false false = 21800 ∧ strafeNachUrlGCent true false = 0 ∧ strafeNachUrlGCent false true = 0 ∧
    strafFassungGilt 2001 = .offen ∧ strafFassungGilt 2002 = .ja := by decide

/-- Alte Regelungen: der höhere Wert, wenn sie beim Inkrafttreten bestanden; die Abweichung gilt nur, soweit sie entspricht. -/
theorem altregel_beispiele :
    urlaubMitAltregel 30 36 true = 36 ∧ urlaubMitAltregel 36 30 true = 36 ∧ urlaubMitAltregel 30 36 false = 30 ∧
    giltAlsAbweichendeRegelung true true true = .ja ∧ giltAlsAbweichendeRegelung true true false = .nein ∧
    giltAlsAbweichendeRegelung false true true = .offen ∧ giltAlsAbweichendeRegelung true false true = .offen ∧
    pflegeTage 5 10 = 10 ∧ pflegeTage 10 5 = 10 := by decide

/-- Die Angabe zur Umstellung darf auch aus anderen Aufzeichnungen kommen. -/
theorem umstellung_aus_anderen_aufzeichnungen :
    aufzeichnungenVollstaendig true ⟨true, true, true, false⟩ ⟨false, false, false, true⟩ = true ∧
    aufzeichnungenVollstaendig true ⟨true, true, true, true⟩ ⟨false, false, false, false⟩ = true := by decide

end AustrianLawLean.UrlG.Geltung1
