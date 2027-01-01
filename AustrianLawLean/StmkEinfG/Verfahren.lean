import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.VStG.Jugendliche58

/-!
# Steiermark, Einforstungs-Landesgesetz 1983: Bestand, Rückübertragung, UVP bei Trennung von Wald und Weide, Strafen

Steiermärkisches Einforstungs-Landesgesetz 1983 (Gesetzesnummer `20000917`), Wortlaut aus dem RIS (abgerufen am 30. und 31. Dezember 2026).

Fassungen: § 2 `LST40013588` (seit 22. Jänner 1983), § 3 `LST40013589` (seit 1. September 2007), § 24a `LST40013610` (seit 2. Dezember 2006),
§ 24b `LST40015478` (seit 1. Jänner 2014), § 67 `LST40015485` (seit 1. Jänner 2014), § 68 Abs 3 (Übergang).

Wortlaut (Auszug):

* § 2 Abs 1: „Nutzungsrechte können nicht ersessen werden. Die Verjährung derartiger Rechte durch Nichtausübung findet nicht statt.“
* § 3 Abs 2: „Ausgenommen hievon sind Übertragungen, die bereits vor einem Zeitraum von mehr als 50 Jahren, von der Einbringung des
  Antrages an gerechnet, verbüchert wurden.“
* § 24a Abs 2: „… bei Rodungen mit einer zusammenhängenden Fläche von mehr als 20 ha zur Schaffung reiner Weide eine UVP nach den
  folgenden Bestimmungen durchzuführen.“
* § 24b Abs 4 Satz 2: „Diese sind bei der Gemeinde mindestens sechs Wochen lang zur öffentlichen Einsicht aufzulegen.“
* § 24b Abs 7: „Der Bescheid (Plan) zur Trennung von Wald und Weide ist in der Standortgemeinde mindestens zwei Wochen zur öffentlichen
  Einsicht aufzulegen.“
* § 24b Abs 10 Satz 1: „Eine Umweltorganisation gemäß Abs. 8 ist berechtigt, die Einhaltung von Umweltschutzvorschriften im Verfahren geltend
  zu machen, soweit sie während der Auflagefrist“ (gemäß § 24b Abs 4) schriftlich Einwendungen erhoben hat.
* § 67: „… begeht eine Verwaltungsübertretung und ist von der Agrarbehörde mit Geldstrafe bis zu EUR 2.200,– zu bestrafen.“

## Geltungsbeginn

§ 2 ab 22. Jänner 1983, § 3 ab 1. September 2007 (Antragstag), § 24a ab 2. Dezember 2006, § 24b ab 1. Jänner 2014, § 67 ab 1. Jänner 2014
(Tattag); davor `none`. Zuvor galt für § 67 derselbe Betrag (`LST40013653`, 2002 bis 2013); ältere Fassungen sind nicht modelliert.

## Rechtsprechung

Gesucht am 31. Dezember 2026 (RIS, nach Norm): zu § 2 acht Rechtssätze des VwGH, keiner des LVwG. Gelesen: VwGH Ra 2019/07/0065
(19. Mai 2022, ECLI:AT:VWGH:2022:RA2019070065.L07): Ein Verzicht auf Einforstungsrechte ist selbst genehmigungspflichtig, nicht erst die
Löschung im Grundbuch: »Die Aufzählungen der bewilligungspflichtigen Änderungen bzw. Rechtsgeschäfte ist jeweils demonstrativ.« Zu §§ 3, 24a,
24b und 67 wurde nicht gesucht.

## Annahmen

* § 2 Abs 2 und 3: Die Genehmigung darf erst erteilt werden, wenn das Recht bestimmt ist; das Modell führt beides als Eingaben. Beide Sätze
  nennen nur notwendige Bedingungen (‚nur‘, ‚darf erst‘): auch wenn alle vorliegen, ist die Antwort `offen` (Genehmigung ist Sache der Behörde).
* § 3 Abs 2: „Mehr als 50 Jahren“ wird vom Tag der Verbücherung an vorwärts gerechnet: ausgenommen ist eine Verbücherung, auf die der Antrag erst
  nach dem fünfzigsten Jahrestag folgt (Lesart; am Jahrestag selbst ist nichts ausgenommen).
* § 24a Abs 2: Die Fläche ist die zusammenhängende Rodungsfläche in Quadratmetern (1 ha = 10 000 m²).
* § 24b: Die Stellungnahmefrist des Umweltanwalts (sechs Wochen) läuft ab Zugang der Erklärung (Lesart).

## Befunde

* **Nichtausübung lässt das Recht nicht verjähren** (§ 2 Abs 1), auch Vereinigung beider Güter löscht es nicht.
* **Rückübertragung: nach mehr als 50 Jahren ausgeschlossen** (`rueckuebertragung_nach_50_nein`).
* **UVP nur über 20 ha zusammenhängend** (`uvp_bis_20ha_nein`), und nicht für Verfahren mit am 16. November 2001 schon vorliegendem Rodungsbescheid (§ 68 Abs 3).
* **Umweltorganisationen nur mit Einwendungen während der Auflage** (§ 24b Abs 10).

## Nicht modelliert

* § 2 Abs 3 Näheres zu den Rechtsgeschäften (Teil II des Gesetzes).
* § 3 Abs 1: der Ersatz des gemeinen Wertes (Betrag).
* § 24a Abs 1, 3, 5: Aufgabe und Ablauf, Behörden.
* § 24b Abs 1, 2, 5, 6, 8, 9, 11: Inhalt, Parteien, Rücksichten.
* § 67 lit a und b im Einzelnen (Tatbestände sind Eingaben); Verjährung nach § 31 VStG (`VStG.Verjaehrung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 24a, 24b, 67 Steiermärkisches Einforstungs-Landesgesetz 1983: Ersitzung, Neubegründung, Rückübertragung, UVP, Fristen, Strafen | `rueckuebertragungVoraussetzungen`, `uvpErforderlich`

namespace AustrianLawLean.StmkEinfG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

def modellBeginnBestand : Datum := ⟨1983, 1, 22⟩
def modellBeginnRueckuebertragung : Datum := ⟨2007, 9, 1⟩
def modellBeginnUvp : Datum := ⟨2006, 12, 2⟩
def modellBeginnVerfahren : Datum := ⟨2014, 1, 1⟩

/-! ## Bestand (§ 2) -/

/-- § 2 Abs 1 Satz 2: Die Verjährung durch Nichtausübung findet nicht statt. Die Dauer der Nichtausübung ist unerheblich.
    @key p2@LST40013588/abs1/satz2 -/
def verjaehrtDurchNichtausuebung (stichtag : Datum) (_jahre : Nat) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then some .nein else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem stmkeinfg_verjaehrung_nie (s : Datum) (a b : Nat) (hs : Datum.le modellBeginnBestand s = true) :
    verjaehrtDurchNichtausuebung s a = some .nein ∧ verjaehrtDurchNichtausuebung s a = verjaehrtDurchNichtausuebung s b := by
  simp [verjaehrtDurchNichtausuebung, hs]

example : verjaehrtDurchNichtausuebung ⟨2026, 1, 1⟩ 30 = some .nein := (stmkeinfg_verjaehrung_nie _ 30 1 (by decide)).1

/-- § 2 Abs 2 und 3: Neubegründung durch Rechtsgeschäft kann „nur“ bei Vereinbarkeit mit der Landeskultur und Genehmigung erfolgen; diese darf erst
bei eindeutiger Festlegung von Gegenstand und Umfang erteilt werden. Das sind notwendige Bedingungen: `nein`, wenn eine fehlt, sonst `offen`,
nie `ja`.
    @key p2@LST40013588/abs2
    @key p2@LST40013588/abs3 -/
def neubegruendungMoeglich (stichtag : Datum) (vereinbar genehmigt bestimmt : Wertung) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then
    if vereinbar = .nein ∨ genehmigt = .nein ∨ bestimmt = .nein then some .nein
    else some .offen
  else none

example : neubegruendungMoeglich ⟨2026, 1, 1⟩ .ja .ja .ja = some .offen ∧ neubegruendungMoeglich ⟨2026, 1, 1⟩ .ja .nein .ja = some .nein
    ∧ neubegruendungMoeglich ⟨2026, 1, 1⟩ .nein .ja .ja = some .nein ∧ neubegruendungMoeglich ⟨2026, 1, 1⟩ .ja .ja .nein = some .nein
    ∧ neubegruendungMoeglich ⟨2026, 1, 1⟩ .ja .ja .offen = some .offen ∧ neubegruendungMoeglich ⟨1983, 1, 22⟩ .nein .ja .ja = some .nein
    ∧ neubegruendungMoeglich ⟨1983, 1, 21⟩ .ja .ja .ja = none := by decide

/-- § 2 Abs 1 Satz 1: Nutzungsrechte können nicht ersessen werden, wie lange sie auch ausgeübt wurden.
    @key p2@LST40013588/abs1/satz1 -/
def nutzungsrechtErsitzbar (stichtag : Datum) (_jahre : Nat) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then some .nein else none

/-- § 2 Abs 1 Satz 3: Kein Erlöschen durch Vereinigung beider Güter in einer Hand.
    @key p2@LST40013588/abs1/satz3 -/
def erlischtDurchVereinigung (stichtag : Datum) (_jahreVereint : Nat) : Option Wertung :=
  if Datum.le modellBeginnBestand stichtag then some .nein else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem stmkeinfg_vereinigung_loescht_nie (s : Datum) (a b : Nat) (hs : Datum.le modellBeginnBestand s = true) :
    erlischtDurchVereinigung s a = some .nein ∧ erlischtDurchVereinigung s a = erlischtDurchVereinigung s b := by
  simp [erlischtDurchVereinigung, hs]

example : erlischtDurchVereinigung ⟨2026, 1, 1⟩ 30 = some .nein := (stmkeinfg_vereinigung_loescht_nie _ 30 1 (by decide)).1
example : nutzungsrechtErsitzbar ⟨2026, 1, 1⟩ 100 = some .nein ∧ nutzungsrechtErsitzbar ⟨1983, 1, 21⟩ 1 = none := by decide

/-! ## Rückübertragung abgetrennter Rechte (§ 3) -/

/-- § 3 Abs 2: Liegt der Antrag mehr als 50 Jahre nach der Verbücherung? -/
def laengerAls50Jahre (verbuechert antrag : Datum) : Bool := Datum.lt (Datum.plusJahre verbuechert 50) antrag

/-- § 3: Ohne Bewilligung abgetrennte Rechte können auf Antrag des Eigentümers der ehemals berechtigten Liegenschaft gegen Ersatz wieder
vereinigt werden, „sofern sie für das Gut, dem sie durch Abtrennung zugewachsen sind, entbehrlich sind“. `ja`: die Voraussetzungen liegen vor.
`verbuechert = none`: nicht verbüchert, die Ausnahme greift nicht.
    @key p3@LST40013589/abs1
    @key p3@LST40013589/abs2 -/
def rueckuebertragungVoraussetzungen (antrag : Datum) (verbuechert : Option Datum) (ohneBewilligung eigentuemerAntrag entbehrlich : Wertung) : Option Wertung :=
  if Datum.le modellBeginnRueckuebertragung antrag then
    let alt := match verbuechert with | some v => laengerAls50Jahre v antrag | none => false
    if alt = true ∨ ohneBewilligung = .nein ∨ eigentuemerAntrag = .nein ∨ entbehrlich = .nein then some .nein
    else if ohneBewilligung = .ja ∧ eigentuemerAntrag = .ja ∧ entbehrlich = .ja then some .ja else some .offen
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem rueckuebertragung_nach_50_nein (a v : Datum) (o e b : Wertung) (h : laengerAls50Jahre v a = true)
    (ha : Datum.le modellBeginnRueckuebertragung a = true) : rueckuebertragungVoraussetzungen a (some v) o e b = some .nein := by
  unfold rueckuebertragungVoraussetzungen
  simp [ha, h]

example : rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ (some ⟨1976, 3, 1⟩) .ja .ja .ja = some .nein :=
  rueckuebertragung_nach_50_nein _ _ _ _ _ (by decide +kernel) (by decide)

/-- Genau 50 Jahre: noch nicht „mehr als“. -/
example : rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ (some ⟨1976, 3, 2⟩) .ja .ja .ja = some .ja
    ∧ rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ none .ja .ja .nein = some .nein
    ∧ rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ none .ja .ja .offen = some .offen
    ∧ rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ none .nein .ja .ja = some .nein
    ∧ rueckuebertragungVoraussetzungen ⟨2026, 3, 2⟩ none .ja .nein .ja = some .nein
    ∧ rueckuebertragungVoraussetzungen ⟨2007, 9, 1⟩ none .ja .ja .ja = some .ja
    ∧ rueckuebertragungVoraussetzungen ⟨2007, 8, 31⟩ none .ja .ja .ja = none := by decide +kernel

/-! ## Umweltverträglichkeitsprüfung bei Trennung von Wald und Weide (§§ 24a, 24b, 68 Abs 3) -/

/-- § 24a Abs 2 (und Abs 6 für die Reinweide nach § 29): UVP vor dem Bescheid bei Rodung von mehr als 20 ha zusammenhängend zur Schaffung
reiner Weide in Neuregulierungs- und Regulierungsverfahren (`regulierung`) oder in einem Verfahren nach § 29 (`verfahren29`). § 68 Abs 3: nicht bei einem am 16. November 2001 vorliegenden Rodungsbescheid.
    @key p24a@LST40013610/abs2
    @key p24a@LST40013610/abs6
    @key p68@LST40015487/abs3
    @nicht-modelliert p24a@LST40013610/abs1: Aufgabe der UVP
    @nicht-modelliert p24a@LST40013610/abs3: Ablauf der UVP
    @nicht-modelliert p24a@LST40013610/abs5: mitwirkende Behörden
    @nicht-modelliert p68@LST40015487/abs1: Inkrafttreten der Neufassung des § 67 (2002)
    @nicht-modelliert p68@LST40015487/abs2: Inkrafttreten der Novelle 2001
    @nicht-modelliert p68@LST40015487/abs4: Inkrafttreten der Novelle 2006
    @nicht-modelliert p68@LST40015487/abs5: Inkrafttreten der Novelle 2007
    @nicht-modelliert p68@LST40015487/abs6: Inkrafttreten der Novelle 2008
    @nicht-modelliert p68@LST40015487/abs7: Inkrafttreten der Novelle 2013 -/
def uvpErforderlich (stichtag : Datum) (rodungsbescheid2001 : Bool) (reineWeide regulierung verfahren29 : Wertung) (quadratmeter : Nat) :
    Option Wertung :=
  if Datum.le modellBeginnUvp stichtag then
    let verfahren := Wertung.oder regulierung verfahren29
    if rodungsbescheid2001 = true ∨ quadratmeter ≤ 200000 ∨ reineWeide = .nein ∨ verfahren = .nein then some .nein
    else if reineWeide = .ja ∧ verfahren = .ja then some .ja else some .offen
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem uvp_bis_20ha_nein (s : Datum) (r : Bool) (w g a : Wertung) (q : Nat) (hq : q ≤ 200000)
    (hs : Datum.le modellBeginnUvp s = true) : uvpErforderlich s r w g a q = some .nein := by
  unfold uvpErforderlich
  simp [hs, hq]

example : uvpErforderlich ⟨2026, 1, 1⟩ false .ja .ja .nein 200000 = some .nein := uvp_bis_20ha_nein _ _ _ _ _ _ (by decide) (by decide)
example : uvpErforderlich ⟨2026, 1, 1⟩ false .ja .ja .nein 200001 = some .ja ∧ uvpErforderlich ⟨2026, 1, 1⟩ false .ja .nein .ja 250000 = some .ja
    ∧ uvpErforderlich ⟨2026, 1, 1⟩ false .ja .nein .nein 250000 = some .nein ∧ uvpErforderlich ⟨2026, 1, 1⟩ true .ja .ja .nein 300000 = some .nein
    ∧ uvpErforderlich ⟨2026, 1, 1⟩ false .nein .ja .nein 300000 = some .nein ∧ uvpErforderlich ⟨2006, 12, 2⟩ false .offen .ja .nein 300000 = some .offen
    ∧ uvpErforderlich ⟨2006, 12, 1⟩ false .ja .ja .nein 300000 = none := by decide

/-- § 24a Abs 4 Satz 2: Der Umweltanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen (Frist samt Frühjahr 2020).
    @key p24a@LST40013610/abs4/satz2
    @nicht-modelliert p24a@LST40013610/abs4/satz1: Information der Beteiligten
    @nicht-modelliert p24a@LST40013610/abs4/satz3-5: Parteistellung, Entscheidung binnen drei Monaten, Kundmachung -/
def feststellungsantragRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  if Datum.le modellBeginnUvp zustellung then some (antragsfrist zustellung (Datum.plusTage zustellung 42) tag) else none

example : feststellungsantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja
    ∧ feststellungsantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel

/-- § 24b Abs 3: Umweltanwalt und Standortgemeinde nehmen innerhalb von sechs Wochen Stellung.
    @key p24b@LST40015478/abs3
    @nicht-modelliert p24b@LST40015478/abs1: Inhalt der Erklärung
    @nicht-modelliert p24b@LST40015478/abs2: Übermittlung an Behörden
    @nicht-modelliert p24b@LST40015478/abs5: Rücksichten beim Bescheid
    @nicht-modelliert p24b@LST40015478/abs6: Berücksichtigung der Ergebnisse
    @nicht-modelliert p24b@LST40015478/abs8: Parteistellung
    @nicht-modelliert p24b@LST40015478/abs9: Rechte des Umweltanwalts
    @nicht-modelliert p24b@LST40015478/abs11: sinngemäße Geltung im Verfahren nach § 29 -/
def stellungnahmeRechtzeitig (zugang tag : Datum) : Option Wertung :=
  if Datum.le modellBeginnVerfahren zugang then some (antragsfrist zugang (Datum.plusTage zugang 42) tag) else none

example : stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja
    ∧ stellungnahmeRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 10⟩ = none := by decide +kernel

/-- § 24b Abs 4 und 7: Mindestdauer der Auflage (Erklärung samt Planentwurf sechs Wochen, Bescheid zwei Wochen), in Tagen gerechnet.
    @key p24b@LST40015478/abs4/satz2
    @key p24b@LST40015478/abs7
    @nicht-modelliert p24b@LST40015478/abs4/satz1: Übermittlung an die Gemeinde
    @nicht-modelliert p24b@LST40015478/abs4/satz3-4: Abschriften, Stellungnahmen und Kundmachung -/
def auflageAusreichend (stichtag : Datum) (bescheid : Bool) (tage : Nat) : Option Bool :=
  if Datum.le modellBeginnVerfahren stichtag then some (decide ((if bescheid then 14 else 42) ≤ tage)) else none

example : auflageAusreichend ⟨2026, 1, 1⟩ false 42 = some true ∧ auflageAusreichend ⟨2026, 1, 1⟩ false 41 = some false
    ∧ auflageAusreichend ⟨2026, 1, 1⟩ true 14 = some true ∧ auflageAusreichend ⟨2026, 1, 1⟩ true 13 = some false
    ∧ auflageAusreichend ⟨2013, 12, 31⟩ true 14 = none := by decide

/-- § 24b Abs 10: Eine Umweltorganisation gemäß Abs 8 (`nachAbs8`) kann die Einhaltung der Umweltschutzvorschriften geltend machen, soweit sie während der
Auflagefrist schriftlich Einwendungen erhoben hat.
    @key p24b@LST40015478/abs10/satz1
    @nicht-modelliert p24b@LST40015478/abs10/satz2: Revision an den Verwaltungsgerichtshof -/
def organisationKannGeltendMachen (stichtag : Datum) (nachAbs8 schriftlicheEinwendung waehrendAuflage : Wertung) : Option Wertung :=
  if Datum.le modellBeginnVerfahren stichtag then
    if nachAbs8 = .nein ∨ schriftlicheEinwendung = .nein ∨ waehrendAuflage = .nein then some .nein
    else if nachAbs8 = .ja ∧ schriftlicheEinwendung = .ja ∧ waehrendAuflage = .ja then some .ja else some .offen
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem organisation_ohne_einwendung_nein (s : Datum) (w : Wertung) (hs : Datum.le modellBeginnVerfahren s = true) :
    organisationKannGeltendMachen s .ja .nein w = some .nein := by
  unfold organisationKannGeltendMachen
  simp [hs]

example : organisationKannGeltendMachen ⟨2026, 1, 1⟩ .ja .nein .ja = some .nein := organisation_ohne_einwendung_nein _ _ (by decide)
example : organisationKannGeltendMachen ⟨2026, 1, 1⟩ .ja .ja .ja = some .ja ∧ organisationKannGeltendMachen ⟨2026, 1, 1⟩ .nein .ja .ja = some .nein
    ∧ organisationKannGeltendMachen ⟨2026, 1, 1⟩ .offen .ja .ja = some .offen
    ∧ organisationKannGeltendMachen ⟨2026, 1, 1⟩ .ja .ja .nein = some .nein ∧ organisationKannGeltendMachen ⟨2014, 1, 1⟩ .ja .ja .ja = some .ja := by decide

/-! ## Strafen (§ 67) -/

/-- Höchststrafe des § 67 in Euro (seit 2002). -/
def hoechststrafeEuro : Nat := 2200

/-- § 67: Ist eine Geldstrafe in Euro `betrag` im Rahmen? Ohne Tatbestand (lit a oder b) keine Strafe. Mindestens 7 Euro
(§ 13 VStG, `NOR40024044`; Organstrafverfügungen ausgenommen und hier nicht gemeint). Wer zur Tatzeit unmündig ist (unter 14), ist nach
§ 4 Abs 1 VStG nicht strafbar (`alter`, `VStG.Jugendliche58.Stufe`). `tattag` vor dem 1. Jänner 2014: `none`.
    @key p67@LST40015485 -/
def geldstrafeImRahmen (tattag : Datum) (alter : AustrianLawLean.VStG.Jugendliche58.Stufe) (zuwiderhandlung vermessungszeichen : Wertung)
    (betrag : Nat) : Option Wertung :=
  if Datum.le modellBeginnVerfahren tattag then
    if alter = .unmuendig then some .nein
    else if (zuwiderhandlung = .nein ∧ vermessungszeichen = .nein) ∨ hoechststrafeEuro < betrag ∨ betrag < 7 then some .nein
    else if zuwiderhandlung = .ja ∨ vermessungszeichen = .ja then some .ja else some .offen
  else none

/-- Ausgewiesen (entfaltet die Definition). -/
theorem strafe_nie_ueber_rahmen (t : Datum) (a : AustrianLawLean.VStG.Jugendliche58.Stufe) (z v : Wertung) (b : Nat) (h : 2200 < b)
    (ht : Datum.le modellBeginnVerfahren t = true) : geldstrafeImRahmen t a z v b = some .nein := by
  unfold geldstrafeImRahmen
  cases a <;> simp [ht, hoechststrafeEuro, h]

/-- Unter 14 ist keine Geldstrafe im Rahmen, gleich was sonst feststeht. -/
theorem stmkeinfg_unmuendig_nie_strafbar (t : Datum) (z v : Wertung) (b : Nat) (ht : Datum.le modellBeginnVerfahren t = true) :
    geldstrafeImRahmen t .unmuendig z v b = some .nein := by
  unfold geldstrafeImRahmen
  simp [ht]

example : geldstrafeImRahmen ⟨2026, 1, 1⟩ .erwachsen .ja .nein 2201 = some .nein := strafe_nie_ueber_rahmen _ _ _ _ _ (by decide) (by decide)
example : geldstrafeImRahmen ⟨2026, 1, 1⟩ .unmuendig .ja .ja 100 = some .nein := stmkeinfg_unmuendig_nie_strafbar _ _ _ _ (by decide)
example : geldstrafeImRahmen ⟨2026, 1, 1⟩ .erwachsen .nein .ja 2200 = some .ja ∧ geldstrafeImRahmen ⟨2026, 1, 1⟩ .unter16 .nein .nein 100 = some .nein
    ∧ geldstrafeImRahmen ⟨2026, 1, 1⟩ .ab16 .ja .nein 6 = some .nein ∧ geldstrafeImRahmen ⟨2026, 1, 1⟩ .erwachsen .ja .nein 7 = some .ja
    ∧ geldstrafeImRahmen ⟨2014, 1, 1⟩ .erwachsen .offen .nein 100 = some .offen ∧ geldstrafeImRahmen ⟨2013, 12, 31⟩ .erwachsen .ja .nein 100 = none := by decide

/-- Ersatzfreiheitsstrafe: § 67 nennt keine; nach § 16 Abs 2 VStG höchstens zwei Wochen. -/
def ersatzfreiheitHoechstTage : Nat := AustrianLawLean.VStG.Strafverfahren.ersatzfreiheitsstrafeHoechstTage none none

theorem ersatzfreiheit_stmk_vierzehn : ersatzfreiheitHoechstTage = 14 := by decide

end AustrianLawLean.StmkEinfG.Verfahren
