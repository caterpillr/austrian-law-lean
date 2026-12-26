import AustrianLawLean.StLSG.Strafrahmen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Steiermärkisches Landes-Sicherheitsgesetz: Anstand, Ehrenkränkung, Bettelei, Strafen, Jugendliche

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000211, Stand 25. Dezember 2026. § 1 `LST40033359`, § 2
`LST40011222`, § 3 `LST40011223`, § 3a `LST40034593` (seit 13. August 2025; davor `LST40003190`), § 4 `LST40034594` (davor
`LST40033361` und bis 25. November 2024 `LST40026863`), § 4a `LST40003196`. § 56 VStG: `NOR40147741`. CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 2 Abs 2** (Auszug): „Den öffentlichen Anstand verletzt, wer ein Verhalten setzt, das mit den allgemeinen Grundsätzen der
  Schicklichkeit nicht im Einklang steht und das einen groben Verstoß gegen die in der Öffentlichkeit zu beachtenden Pflichten
  darstellt, insbesondere wer“.
* **§ 3 Abs 1** (Auszug): „Wer vorsätzlich“ […] „begeht die Verwaltungsübertretung der Ehrenkränkung.“
* **§ 3a Abs 1** (Auszug): „Es ist verboten, an öffentlichen Orten oder im Umherziehen von Haus zu Haus oder von Wohnung zu
  Wohnung um Geld oder geldwerte Sachen wie folgt zu betteln: 1. in aufdringlicher oder aggressiver Weise, wie durch Anfassen,
  Beschimpfen, unaufgefordertes Begleiten oder unerwünschtes Betreten; 2. als Beteiligter einer organisierten Gruppe; 3. unter
  Mitführung einer unmündigen minderjährigen Person; 4. unter Mitnahme eines Tieres, mit Ausnahme von Assistenzhunden gemäß
  § 39a Bundesbehindertengesetz, um den Bettelertrag zu steigern.“
* **§ 3a Abs 2:** „Weiters ist es verboten, eine Person zum Betteln zu veranlassen oder sonst das Betteln durch eine Gruppe zu
  organisieren.“
* **§ 3a alt Abs 1** (`LST40003190`): „Wer in aufdringlicher Weise, wie durch Anfassen, unaufgefordertes Begleiten und
  Beschimpfen, um Geld oder geldwerte Sachen bettelt, begeht eine Verwaltungsübertretung.“
* **§ 4a Abs 1** (Auszug): „wobei das Ausmaß der sozialen Leistung insgesamt 24 Stunden und täglich sechs Stunden nicht
  übersteigen darf“.
* **§ 4a Abs 3** (Auszug): „so ist der/die Jugendliche mit einer Geldstrafe bis zu 218 Euro zu bestrafen.“
* **§ 56 Abs 1 VStG:** „Die Verwaltungsübertretung der Ehrenkränkung ist nur zu verfolgen und zu bestrafen, wenn der Verletzte
  binnen sechs Wochen von dem Zeitpunkt an, in dem er von der Verwaltungsübertretung und der Person des Täters Kenntnis erlangt
  hat, bei der zuständigen Behörde einen Strafantrag stellt (Privatankläger).“

## Geltungsbeginn

§§ 2, 3 und 4a ab dem 1. Jänner 2014 bzw. 7. Februar 2009 (§ 6a); § 3a neu ab dem 13. August 2025, die alte Fassung wird für
Tattage ab dem 1. Jänner 2014 gerechnet. Die Höchststrafe des § 4 war bis zum 25. November 2024 2 000 Euro (`LST40011224`
im Abruf zum 1. Jänner 2014, `LST40026863` im Abruf zum 1. Jänner 2024) und ist seit dem 26. November 2024 5 000 Euro; für
Tattage vor dem 1. Jänner 2014 gibt `hoechststrafe` `none`. `StLSG.Strafen.strafrahmen` nennt nur den heutigen Betrag.

## Rechtsprechung

* VfGH 6. 12. 2012, G64/11 (ECLI:AT:VFGH:2012:G64.2011): Das ausnahmslose Bettelverbot des § 3a idF LGBl 37/2011 wurde aufgehoben;
  die Fassung LGBl 88/2005 trat wieder in Kraft. Der Satz `stmk_stille_bettelei_keine` gilt für die alte und die neue Fassung.
* VfGH 5. 12. 2007, V41/07 (ECLI:AT:VFGH:2007:V41.2007): Eine Gemeindeverordnung gegen passives Betteln ohne örtlichen Missstand
  war gesetzwidrig. Die Voraussetzungen einer solchen Verordnung sind nicht modelliert.
* VfGH 24. 11. 2017, E716/2017 (ECLI:AT:VFGH:2017:E716.2017): zu §§ 1 und 2, Verfahren (mündliche Verhandlung), nicht modelliert.

* VwGH 24. 2. 2021, Ra 2020/03/0171, zu § 1 Abs 1: »Bei der Ungebührlichkeit der Lärmerregung ist nach der Rechtsprechung des VwGH entscheidend, dass die Lärmerregung nach einem objektiven Maßstab geeignet erscheint, von nicht beteiligten Personen als ungebührlich und störend empfunden zu werden.« (ECLI:AT:VWGH:2021:RA2020030171.L03).

## Befunde

* `stmk_stille_bettelei_keine`: Wer ruhig, ohne Gruppe, Kind oder Tier bettelt und dabei keine Verordnung der Gemeinde
  verletzt, verstößt weder alt noch neu gegen § 3a.
* `stmk_bettelei_verordnung`: Seit dem 13. August 2025 kann die Gemeinde durch Verordnung auch stilles Betteln an bestimmten
  öffentlichen Orten untersagen (§ 3a Abs 3); wer dagegen verstößt, begeht eine Übertretung (§ 4 Abs 2).
* `tiermitnahme_erst_seit_2025`: Mit Tier zu betteln, um mehr zu bekommen, war vor dem 13. August 2025 nicht verboten; seither
  ist es verboten, außer mit einem Assistenzhund.
* `gruppe_erst_seit_2025`: Ebenso die organisierte Gruppe.
* `jugend_offen_bei_nichterfuellung`: Hat der Jugendliche der sozialen Leistung zugestimmt und sie nicht erbracht, sagt § 4a
  nicht, ob der Höchstbetrag von 218 Euro gilt: Abs 3 nennt nur die fehlende Zustimmung und die fehlende Wirkung.

## Nicht modelliert

* § 22 Abs 1 VStG: Ist die Tat auch gerichtlich strafbar (etwa §§ 83, 107, 111, 115 StGB), ist sie nur dann eine
  Verwaltungsübertretung, wenn eine Verwaltungsvorschrift das bestimmt; die Funktionen nehmen an, dass das nicht der Fall ist.
* § 1 Abs 2 bis 4 (Alkohol- und Zeltverbote durch Gemeindeverordnung), § 2 Abs 3 bis 8 (Festnahme, gelindere Mittel, sichergestellte Sachen; die Frist: `Landespolizeistrafrecht.Tatbestaende`).
* § 3 Abs 2: die Voraussetzungen der einzelnen Einwendungen nach den §§ 111 Abs 3, 112, 114 und 115 Abs 3 StGB (Wertung
  `einwendung`).
* Die Frist des § 56 Abs 1 VStG: die Hemmung oder Fristen nach § 31 VStG; ob § 33 Abs 2 AVG das Ende verschiebt, ist *Lesart*
  über § 24 VStG.
* Ob eine Verordnung der Gemeinde nach § 3a Abs 3 gültig ist und welche Orte sie nennt (Eingabe `entgegenVerordnung`); § 4 Abs 6 (Tierverfall: `StLSG.Tierhaltung`), § 4b, § 5, §§ 6 bis 7.
* Die Jugendlichen nach § 3 des Jugendschutzgesetzes: Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 3a, 4, 4a StLSG mit § 56 VStG: Anstand, Ehrenkränkung, Bettelei samt Verordnung der Gemeinde, Höchststrafe nach Tattag, Jugendliche | `tiermitnahme_erst_seit_2025`, `stmk_bettelei_verordnung`, `jugend_offen_bei_nichterfuellung`

namespace AustrianLawLean.StLSG.Tatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
  AustrianLawLean.Grundlagen.Fristende

def seit {α : Type} (ab tat : Datum) (w : α) : Option α := if Datum.lt tat ab then none else some w

def giltAb2014 : Datum := ⟨2014, 1, 1⟩
def giltAbBettelNeu : Datum := ⟨2025, 8, 13⟩

/-- § 2 Abs 1 und 2: Nicht im Einklang mit der Schicklichkeit **und** grober Verstoß gegen die in der Öffentlichkeit zu beachtenden
Pflichten. Die Ziffern 1 bis 3 sind Beispiele („insbesondere“); erfüllt ein Beispiel, ist die
Verletzung zu bejahen (*Lesart*: das Beispiel ist ein Fall des Obersatzes).

@key 20000211/p2/abs1
@key 20000211/p2/abs2

@nicht-modelliert 20000211/p2/abs3: Anweisung und Absehen von der Festnahme (Befugnisse der Organe), kein Tatbestand
@nicht-modelliert 20000211/p2/abs4: gelindere Mittel (Befugnisse der Organe), kein Tatbestand
@nicht-modelliert 20000211/p2/abs8: Verständigung sozialer Einrichtungen ohne Folge für die Strafbarkeit -/
def anstandsverletzung (tat : Datum) (unschicklich groberVerstoss beispielErfuellt : Wertung) : Option Wertung :=
  seit giltAb2014 tat (oder beispielErfuellt (und unschicklich groberVerstoss))

/-- § 3 Abs 1 und 2: Vorsatz, eine der Ziffern 1 bis 3 erfüllt (Herabsetzung; Vorwurf einer erledigten gerichtlichen Strafe;
Beschimpfen, Verspotten, Misshandeln oder Drohen damit), keine gelungene Einwendung (Wahrheitsbeweis, guter Glaube, Rechtspflicht,
Nötigung, gerechtfertigte Entrüstung).

@key 20000211/p3/abs1
@key 20000211/p3/abs2 -/
def ehrenkraenkung (tat : Datum) (vorsatz zifferErfuellt einwendung : Wertung) : Option Wertung :=
  seit giltAb2014 tat (und vorsatz (und zifferErfuellt (nicht einwendung)))

/-- § 3 Abs 3 mit § 56 Abs 1 VStG: letzter Tag für den Strafantrag, sechs Wochen ab Kenntnis von Tat und Täter. `none` vor 2014
und, wenn die sechs Wochen in die Zeit vom 22. März bis 30. April 2020 reichen: Ob die Frist damals nach dem
Verwaltungsrechtlichen COVID-19-Begleitgesetz unterbrochen war, ist nicht modelliert.

@key 20000211/p3/abs3

@key 10005770/p56/abs1
@nicht-modelliert 10005770/p56/abs2: Parteistellung und Rücktritt des Privatanklägers im Verfahren nach dem Antrag sind nicht modelliert
@nicht-modelliert 10005770/p56/abs3: Beschwerde gegen die Einstellung (Rechtsmittel) ist nicht modelliert -/
def strafantragFrist (kenntnis : Datum) : Option Datum :=
  if Datum.le kenntnis ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Datum.plusTage kenntnis 42) then none
  else seit giltAb2014 kenntnis (fristendeAvg33 (Datum.plusTage kenntnis 42))

/-- Ohne rechtzeitigen Antrag keine Verfolgung (Privatanklagesache). Ein nicht gestellter Antrag gibt `some false`. -/
def verfolgbar (kenntnis : Datum) (antrag : Option Datum) : Option Bool :=
  (strafantragFrist kenntnis).map fun ende =>
    match antrag with
    | some a => Datum.le a ende
    | none => false

/-- § 3a: die Merkmale einer Bettelei. Annahme: Sachverhalt einer selbst bettelnden Person. -/
structure Bettelei where
  oeffentlichOderHausZuHaus : Bool
  /-- Aufdringlich (alt und neu). -/
  aufdringlich : Wertung
  /-- Aggressiv (nur im neuen Wortlaut genannt). -/
  aggressiv : Wertung
  organisierteGruppe : Wertung
  /-- Geburtsdatum einer mitgeführten Person; `none`: keine. -/
  mitgefuehrtGeboren : Option Datum
  tierMitgenommen : Bool
  assistenzhund : Bool
  umErtragZuSteigern : Wertung
  /-- § 3a Abs 2 neu: eine Person zum Betteln veranlasst oder das Betteln durch eine Gruppe organisiert. -/
  veranlasstOderOrganisiert : Bool
  /-- Alte Fassung Abs 2: eine unmündige Person zum Betteln veranlasst. -/
  unmuendigeVeranlasst : Bool
  /-- Neu (§ 3a Abs 3): Es wird an einem öffentlichen Ort gebettelt, an dem eine gültige Verordnung der Gemeinde das Betteln
  untersagt. Die alte Fassung kennt keine solche Ermächtigung. -/
  entgegenVerordnung : Wertung

def kind (tat : Datum) (geboren : Option Datum) : Bool :=
  match geboren with
  | none => false
  | some g => !Datum.vollendetAmAnfang g tat 14

/-- § 3a Abs 1 und 2 in der Fassung seit 13. August 2025.

@key 20000211/p3a/abs1
@key 20000211/p3a/abs2
@key 20000211/p3a/abs3 -/
def betteleiNeu (tat : Datum) (b : Bettelei) : Wertung :=
  oder (und (ofBool b.oeffentlichOderHausZuHaus)
      (oder (oder b.aufdringlich b.aggressiv) (oder b.organisierteGruppe
        (oder (ofBool (kind tat b.mitgefuehrtGeboren))
          (und (ofBool (b.tierMitgenommen && !b.assistenzhund)) b.umErtragZuSteigern)))))
    (oder (ofBool (b.veranlasstOderOrganisiert || b.unmuendigeVeranlasst)) b.entgegenVerordnung)

/-- § 3a alt (`LST40003190`): aufdringliches Betteln (Abs 1), Veranlassen oder Mitführen einer unmündigen Person (Abs 2). Der
alte Wortlaut nennt keinen Ort und nicht das aggressive Betteln; ob ein nur aggressives Betteln als aufdringlich zählte, ist offen. -/
def betteleiAlt (tat : Datum) (b : Bettelei) : Wertung :=
  oder (oder b.aufdringlich (und b.aggressiv .offen))
    (ofBool (kind tat b.mitgefuehrtGeboren || b.unmuendigeVeranlasst))

/-- Die am Tattag geltende Fassung. -/
def bettelei (tat : Datum) (b : Bettelei) : Option Wertung :=
  seit giltAb2014 tat (if Datum.lt tat giltAbBettelNeu then betteleiAlt tat b else betteleiNeu tat b)

/-- Ruhiges Betteln ohne Gruppe, Kind, Tier und ohne jemanden zu veranlassen und ohne Verstoß gegen eine Verordnung der
Gemeinde: keine Übertretung, für jeden Tattag ab 2014 (alt und neu). Der Sachverhalt beschreibt eine Person, die selbst
bettelt. -/
theorem stmk_stille_bettelei_keine (tat : Datum) (o a : Bool) (u : Wertung) (h : Datum.lt tat giltAb2014 = false) :
    bettelei tat ⟨o, .nein, .nein, .nein, none, false, a, u, false, false, .nein⟩ = some .nein := by
  cases o <;> cases u <;> cases hh : Datum.lt tat giltAbBettelNeu <;>
    simp [bettelei, seit, h, hh, betteleiAlt, betteleiNeu, kind, und, oder, ofBool]

/-- Stilles Betteln entgegen einer Verordnung der Gemeinde ist seit dem 13. August 2025 eine Übertretung; offen, wenn
offen ist, ob eine gültige Verordnung den Ort erfasst. Davor zählt die Verordnung nicht. -/
theorem stmk_bettelei_verordnung :
    bettelei ⟨2025, 8, 13⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, false, .ja⟩ = some .ja ∧
    bettelei ⟨2025, 8, 13⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, false, .offen⟩ = some .offen ∧
    bettelei ⟨2025, 8, 12⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, false, .ja⟩ = some .nein := by
  decide +kernel

/-- Am 12. August 2025 noch erlaubt, am 13. verboten (Tier zur Ertragssteigerung); mit Assistenzhund bleibt es erlaubt. -/
theorem tiermitnahme_erst_seit_2025 :
    bettelei ⟨2025, 8, 12⟩ ⟨true, .nein, .nein, .nein, none, true, false, .ja, false, false, .nein⟩ = some .nein ∧
    bettelei ⟨2025, 8, 13⟩ ⟨true, .nein, .nein, .nein, none, true, false, .ja, false, false, .nein⟩ = some .ja ∧
    bettelei ⟨2025, 8, 13⟩ ⟨true, .nein, .nein, .nein, none, true, true, .ja, false, false, .nein⟩ = some .nein := by decide +kernel

theorem gruppe_erst_seit_2025 :
    bettelei ⟨2025, 8, 12⟩ ⟨true, .nein, .nein, .ja, none, false, false, .nein, false, false, .nein⟩ = some .nein ∧
    bettelei ⟨2025, 8, 13⟩ ⟨true, .nein, .nein, .ja, none, false, false, .nein, false, false, .nein⟩ = some .ja := by decide +kernel

/-- Aufdringlich war schon vorher verboten, auch ohne öffentlichen Ort; nur aggressiv ist für die alte Fassung offen; eine
unmündige Person zu veranlassen ist alt und neu verboten; vor 2014 keine Aussage. -/
example : bettelei ⟨2020, 1, 2⟩ ⟨false, .ja, .nein, .nein, none, false, false, .nein, false, false, .nein⟩ = some .ja ∧
    bettelei ⟨2020, 1, 2⟩ ⟨true, .nein, .ja, .nein, none, false, false, .nein, false, false, .nein⟩ = some .offen ∧
    bettelei ⟨2026, 1, 2⟩ ⟨true, .nein, .ja, .nein, none, false, false, .nein, false, false, .nein⟩ = some .ja ∧
    bettelei ⟨2020, 1, 2⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, true, .nein⟩ = some .ja ∧
    bettelei ⟨2026, 1, 2⟩ ⟨true, .nein, .nein, .nein, none, false, false, .nein, false, true, .nein⟩ = some .ja ∧
    bettelei ⟨2013, 12, 31⟩ ⟨true, .ja, .nein, .nein, none, false, false, .nein, false, false, .nein⟩ = none := by decide +kernel

/-- § 1 Abs 1: störender Lärm, ungebührlicherweise erregt. Das Gesetz definiert beides nicht; nach VwGH Ra 2020/03/0171 gilt
für die Ungebührlichkeit ein objektiver Maßstab.

@key 20000211/p1/abs1

@nicht-modelliert 20000211/p1/abs2: Ermächtigung der Gemeinde zu einem Alkoholverbot durch Verordnung; Verordnungen sind nicht modelliert
@nicht-modelliert 20000211/p1/abs4: Entfernung von Zelten durch die Gemeinde (Vollstreckung), kein Tatbestand; nicht modelliert -/
def laerm (tat : Datum) (stoerend ungebuehrlich : Wertung) : Option Wertung := seit giltAb2014 tat (und stoerend ungebuehrlich)

example : laerm ⟨2026, 1, 2⟩ .ja .nein = some .nein ∧ laerm ⟨2026, 1, 2⟩ .ja .ja = some .ja ∧
    anstandsverletzung ⟨2026, 1, 2⟩ .ja .nein .nein = some .nein ∧ anstandsverletzung ⟨2026, 1, 2⟩ .nein .nein .ja = some .ja ∧
    ehrenkraenkung ⟨2026, 1, 2⟩ .ja .ja .nein = some .ja ∧ ehrenkraenkung ⟨2026, 1, 2⟩ .ja .ja .ja = some .nein ∧
    ehrenkraenkung ⟨2026, 1, 2⟩ .nein .ja .nein = some .nein := by decide +kernel

/-- Kenntnis am 2. Februar 2026: sechs Wochen enden Montag, 16. März 2026; am 16. noch verfolgbar, am 17. nicht. -/
example : strafantragFrist ⟨2026, 2, 2⟩ = some ⟨2026, 3, 16⟩ ∧ verfolgbar ⟨2026, 2, 2⟩ (some ⟨2026, 3, 16⟩) = some true ∧
    verfolgbar ⟨2026, 2, 2⟩ (some ⟨2026, 3, 17⟩) = some false ∧ verfolgbar ⟨2026, 2, 2⟩ none = some false := by decide +kernel

/-- Frist im Frühjahr 2020: keine Aussage. -/
example : strafantragFrist ⟨2020, 3, 1⟩ = none ∧ strafantragFrist ⟨2020, 5, 4⟩ ≠ none := by decide +kernel

/-- Sechs Wochen ab Samstag, 14. Februar 2026, enden rechnerisch am Samstag, 28. März: Montag, 30. März. -/
example : strafantragFrist ⟨2026, 2, 14⟩ = some ⟨2026, 3, 30⟩ := by decide +kernel

/-- § 4 Abs 1 bis 4: Höchstbetrag der Geldstrafe nach dem Tattag, in Euro (außer für Jugendliche nach § 4a Abs 3).

@key 20000211/p4/abs1
@key 20000211/p4/abs2
@key 20000211/p4/abs4 -/
def hoechststrafe (tat : Datum) : Option Nat :=
  if Datum.lt tat giltAb2014 then none
  else if Datum.lt tat ⟨2024, 11, 26⟩ then some 2000 else some 5000

/-- Am 25. November 2024 noch 2 000 Euro, am 26. schon 5 000. -/
example : hoechststrafe ⟨2024, 11, 25⟩ = some 2000 ∧ hoechststrafe ⟨2024, 11, 26⟩ = some 5000 ∧
    hoechststrafe ⟨2014, 1, 1⟩ = some 2000 ∧ hoechststrafe ⟨2013, 12, 31⟩ = none := by decide

/-- § 4a Abs 1: Soziale Leistung höchstens 24 Stunden insgesamt und 6 Stunden am Tag, mit Zustimmung des Jugendlichen und des
gesetzlichen Vertreters, wenn es pädagogisch zweckmäßig erscheint.

@key 20000211/p4a/abs1 -/
def sozialeLeistungZulaessig (jugendlich : Bool) (zweckmaessig : Wertung) (zustimmungBeide : Bool) (gesamtStunden
    groessterTagStunden : Nat) : Wertung :=
  und (ofBool (jugendlich && zustimmungBeide && decide (gesamtStunden ≤ 24) && decide (groessterTagStunden ≤ 6))) zweckmaessig

/-- Stand der sozialen Leistung beim Jugendlichen. -/
inductive Leistung where
  /-- Ohne Zustimmung (§ 4a Abs 3). -/
  | nichtZugestimmt
  /-- Sie erscheint nicht wirkungsvoll (§ 4a Abs 3). -/
  | nichtWirkungsvoll
  | vollstaendigErbracht
  /-- Zugestimmt und festgesetzt, aber nicht erbracht (§ 4a Abs 2 Satz 3). -/
  | nichtErbracht
  deriving DecidableEq, Repr

inductive Folge where
  /-- Von der Strafe ist abzusehen, das Verfahren einzustellen. -/
  | einstellung
  /-- Geldstrafe bis zu diesem Betrag, keine Ersatzfreiheitsstrafe. -/
  | geldstrafeBis (euro : Nat)
  /-- Verfahren wird fortgesetzt; welcher Höchstbetrag gilt, sagt das Gesetz nicht. -/
  | fortsetzungRahmenOffen
  deriving DecidableEq, Repr

/-- § 4a Abs 2 und 3, nur für Jugendliche.

@key 20000211/p4a/abs2
@key 20000211/p4a/abs3 -/
def jugendFolge (l : Leistung) : Folge :=
  match l with
  | .vollstaendigErbracht => .einstellung
  | .nichtZugestimmt => .geldstrafeBis 218
  | .nichtWirkungsvoll => .geldstrafeBis 218
  | .nichtErbracht => .fortsetzungRahmenOffen

theorem jugend_offen_bei_nichterfuellung : jugendFolge .nichtErbracht = .fortsetzungRahmenOffen ∧
    jugendFolge .nichtErbracht ≠ .geldstrafeBis 218 := by decide

example : sozialeLeistungZulaessig true .ja true 24 6 = .ja ∧ sozialeLeistungZulaessig true .ja true 25 6 = .nein ∧
    sozialeLeistungZulaessig true .ja true 24 7 = .nein ∧ sozialeLeistungZulaessig true .ja false 4 2 = .nein ∧
    sozialeLeistungZulaessig false .ja true 4 2 = .nein ∧ sozialeLeistungZulaessig true .offen true 4 2 = .offen ∧
    jugendFolge .vollstaendigErbracht = .einstellung := by decide

/-- § 3a Abs 3: Die Gemeinde kann durch Verordnung weiteres Betteln an bestimmten öffentlichen Orten untersagen. -/
def gemeindeDarfBettelnBeschraenken : Bool := true

/-- Eine Lärmverordnung der Gemeinde kommt im § 1 nicht vor. -/
def gemeindeDarfLaermBeschraenken : Bool := false

end AustrianLawLean.StLSG.Tatbestaende
