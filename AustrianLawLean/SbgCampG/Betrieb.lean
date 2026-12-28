import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Campingplatzgesetz: Betriebsaufnahme, Rechte an Stellplätzen, Platzordnung, Instandhaltung und Aufsicht (§§ 8, 8a, 9, 10, 11 Abs 2, 5 und 6 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 28. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`): § 8 (`LSB40031102`, ab 1. August 2026; Vorfassung `LSB40014883`, Abs 1 gleichlautend), § 8a (`LSB40026106`, ab 1. Oktober 2022), § 9 (`LSB40014884`, seit 1. Juli 2013), § 10 (`LSB40031103`, ab 1. August 2026; Vorfassung `LSB40014885`, erster Absatz gleichlautend), § 11 (`LSB40031104`, ab 1. August 2026).

Zitate:
* **§ 8 Abs 1 S.CampG:** „Mit der Fertigstellung der Errichtung des Campingplatzes, der den Bestimmungen dieses Gesetzes und der Errichtungsbewilligung entspricht, kann der Betrieb des Campingplatzes aufgenommen werden.“
* **§ 8a Abs 1 S.CampG:** „An einem oder auch mehreren einzelnen Stellplätzen dürfen lediglich Bestandrechte zu ausschließlich touristischen Zwecken eingeräumt werden.“
* **§ 8a Abs 1 S.CampG:** „Dies gilt nicht für Eigentümer, die fünf oder weniger Stellplätze des Campingplatzes in ihrem Eigentum haben.“
* **§ 9 Abs 1 S.CampG:** „diese in deutscher und zumindest auch in englischer Sprache deutlich sichtbar anzuschlagen.“
* **§ 11 Abs 5 S.CampG:** „hat die Behörde dem Campingplatzinhaber oder, wenn dieser nicht feststeht, dem Grundeigentümer die Herstellung des ursprünglichen Zustands innerhalb angemessener Frist aufzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juli 2013 (§ 16 Abs 1); für damals anhängige Verfahren und für ältere Sachverhalte (Gesetz LGBl Nr 66/1966) ist nichts gerechnet. § 8a und § 11 Abs 2 gelten in dieser Fassung seit 1. Oktober 2022 (§ 16 Abs 5), § 8 Abs 2 seit 1. August 2026 (§ 16 Abs 10); diese Funktionen nehmen einen Stichtag und geben davor `none`. Die Funktionen ohne Stichtag (§ 8 Abs 1, § 9, § 10 Satz 1, § 11 Abs 5 und 6) rechnen die heutige Fassung (ältere nicht in jedem Punkt verglichen) und sind höchstens auf Sachverhalte ab 1. Juli 2013 anzuwenden.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. VwGH, Suche ‚Campingplatzgesetz 8a‘: kein Treffer. Zu den §§ 8 bis 11 keine gelesene Entscheidung; die Treffer des LVwG Salzburg sind nur zum Teil gelesen.

## Befunde

* **Wer mehr als fünf Stellplätze im Eigentum hat, darf, außer von Todes wegen, an ihnen nur Bestandrechte zu ausschließlich touristischen Zwecken einräumen (`eigentum_bis_fuenf`).**
* **Wer höchstens fünf Stellplätze hat, ist von Abs 1 ausgenommen; ob auch die Nichtigkeit des Abs 2 dann nicht gilt, führt das Modell als offen (`nichtigkeit_bei_ausnahme`).**
* **Die Platzordnung braucht Deutsch und Englisch und die Notrufnummern von Feuerwehr, Polizei und Rettung (`platzordnung_ohne_englisch`).**

## Nicht modelliert

* § 9 Abs 4 letzter Satz (Ansuchen um Unterstützung der Sicherheitsorgane).
* § 10 zweiter Satz (Beseitigung von Mängeln auch ohne Auftrag): eine Tatsache, eine Folge.
* § 11 Abs 1 (Betreten durch Behörde, Naturschutzbeauftragte, Berg- und Naturwacht), Abs 2 zweiter und dritter Satz (Wiederherstellung nach § 46 NSchG, Baupolizeigesetz) und Abs 4 (Maßnahmen bei Gefahr in Verzug); § 11 Abs 3 steht in `SbgCampG.Verfahren`.
* § 10 Abs 2 in der bis 31. Juli 2026 geltenden Fassung (Überprüfung alle fünf Jahre) ist aufgehoben und nicht gerechnet.
* § 12 Abs 2 erster Satz (Herstellen eines hygienischen Zustands), Strafen in `SbgCampG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 8a, 9, 10, 11 Abs 2, 5 und 6 S.CampG | `eigentum_bis_fuenf`, `nichtigkeit_bei_ausnahme`, `platzordnung_ohne_englisch`, `betrieb_erst_nach_fertigstellung`

namespace AustrianLawLean.SbgCampG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 16 Abs 5: § 8a seit 1. Oktober 2022. -/
def seit2022 : Datum := ⟨2022, 10, 1⟩

/-- § 16 Abs 10: § 8 Abs 2 in dieser Fassung seit 1. August 2026. -/
def seit2026 : Datum := ⟨2026, 8, 1⟩

/-! ## Betriebsaufnahme (§ 8) -/

/-- § 8 Abs 1: Darf der Betrieb aufgenommen werden? `fertig` ist die Fertigstellung, `konform` die Übereinstimmung mit Gesetz und Errichtungsbewilligung. Ob auch die Anzeige nach Abs 2 Bedingung ist, sagt der Text nicht. Nicht für Wohnmobil-Campingplätze (§ 12a Abs 1). -/
def betriebDarfBeginnen (fertig : Bool) (konform : Wertung) : Wertung :=
  if fertig then konform else .nein

/-- § 8 Abs 2: Unterlagen der Fertigstellungsanzeige: die aufgetragenen Nachweise und eine Bestätigung über die konsensgemäße Errichtung. `true` heißt, nichts fehlt. `none` vor dem 1. August 2026. -/
def anzeigeVollstaendig (stichtag : Datum) (nachweise bestaetigungVonBefugten : Bool) : Option Bool :=
  if Datum.lt stichtag seit2026 then none else some (nachweise && bestaetigungVonBefugten)

/-- **Satz:** Ohne Fertigstellung beginnt der Betrieb nicht, gleich wie konform der Plan ist; zur Anzeige gehören beide Unterlagen. -/
theorem betrieb_erst_nach_fertigstellung :
    betriebDarfBeginnen false .ja = .nein ∧ betriebDarfBeginnen true .ja = .ja ∧ betriebDarfBeginnen true .offen = .offen ∧
      anzeigeVollstaendig ⟨2026, 9, 1⟩ true false = some false ∧ anzeigeVollstaendig ⟨2026, 9, 1⟩ true true = some true ∧
      anzeigeVollstaendig ⟨2026, 7, 31⟩ true true = none := by
  decide

/-! ## Rechte an Stellplätzen (§ 8a) -/

/-- Ein Recht, das an einzelnen Stellplätzen eingeräumt wird. -/
structure Recht where
  istBestandrecht : Bool
  ausschliesslichTouristisch : Bool
  vonTodesWegen : Bool
  stellplaetzeDesEigentuemers : Nat

/-- § 8a Abs 1: Gilt die Beschränkung für diesen Eigentümer und dieses Geschäft? Nicht bei höchstens fünf eigenen Stellplätzen und nicht bei Rechtsgeschäften von Todes wegen. -/
def beschraenkt (r : Recht) : Bool := decide (5 < r.stellplaetzeDesEigentuemers) && !r.vonTodesWegen

/-- § 8a Abs 1: Darf das Recht eingeräumt werden, soweit dieser Paragraph betroffen ist? `none` vor dem 1. Oktober 2022. -/
def einraeumungZulaessig (stichtag : Datum) (r : Recht) : Option Bool :=
  if Datum.lt stichtag seit2022 then none
  else some (!beschraenkt r || (r.istBestandrecht && r.ausschliesslichTouristisch))

/-- § 8a Abs 2: Ist ein Rechtsgeschäft, das der Einräumung eines anderen Rechts dient, nichtig? Greift die Beschränkung des Abs 1 und geht es nicht um Bestandrechte zu touristischen Zwecken, ja; sind höchstens fünf Stellplätze betroffen, führt das Modell die Frage als offen; bei Todesfällen ist es nach Abs 1 letzter Satz nein. -/
def nichtig (stichtag : Datum) (r : Recht) : Option Wertung :=
  if Datum.lt stichtag seit2022 then none
  else some (
    if r.vonTodesWegen || (r.istBestandrecht && r.ausschliesslichTouristisch) then .nein
    else if 5 < r.stellplaetzeDesEigentuemers then .ja else .offen)

/-- **Satz (Grenze):** Bei sechs Stellplätzen darf nur touristisch verpachtet werden, bei fünf gilt die Beschränkung nicht. -/
theorem eigentum_bis_fuenf :
    einraeumungZulaessig ⟨2026, 9, 1⟩ ⟨false, true, false, 6⟩ = some false ∧ einraeumungZulaessig ⟨2026, 9, 1⟩ ⟨false, true, false, 5⟩ = some true ∧
      einraeumungZulaessig ⟨2026, 9, 1⟩ ⟨true, false, false, 6⟩ = some false ∧ einraeumungZulaessig ⟨2026, 9, 1⟩ ⟨true, true, false, 6⟩ = some true ∧
      einraeumungZulaessig ⟨2026, 9, 1⟩ ⟨false, false, true, 6⟩ = some true ∧ einraeumungZulaessig ⟨2022, 9, 30⟩ ⟨false, true, false, 6⟩ = none := by
  decide

/-- **Satz:** Für fremde Rechte über fünf Stellplätzen folgt Nichtigkeit, für höchstens fünf bleibt sie offen (Lesart). -/
theorem nichtigkeit_bei_ausnahme :
    nichtig ⟨2026, 9, 1⟩ ⟨false, true, false, 6⟩ = some .ja ∧ nichtig ⟨2026, 9, 1⟩ ⟨false, true, false, 5⟩ = some .offen ∧
      nichtig ⟨2026, 9, 1⟩ ⟨false, true, true, 6⟩ = some .nein ∧ nichtig ⟨2026, 9, 1⟩ ⟨true, true, false, 6⟩ = some .nein ∧
      nichtig ⟨2022, 9, 30⟩ ⟨false, true, false, 6⟩ = none := by
  decide

/-! ## Platzordnung und Erreichbarkeit (§ 9) -/

/-- Inhalt der Campingplatzordnung. -/
structure Ordnung where
  deutsch : Bool
  englisch : Bool
  angeschlagen : Bool
  nameAnschriftTelefon : Bool
  notrufFeuerwehrPolizeiRettung : Bool

/-- § 9 Abs 1: Erfüllt die Platzordnung die genannten Angaben? Sie ist zu erlassen, in Deutsch und zumindest auch Englisch sichtbar anzuschlagen und enthält Name, Aufenthaltsort, Telefon des Inhabers oder Verantwortlichen und die Notrufnummern. -/
def ordnungGenuegt (o : Ordnung) : Bool :=
  o.deutsch && o.englisch && o.angeschlagen && o.nameAnschriftTelefon && o.notrufFeuerwehrPolizeiRettung

theorem platzordnung_ohne_englisch :
    ordnungGenuegt ⟨true, false, true, true, true⟩ = false ∧ ordnungGenuegt ⟨false, true, true, true, true⟩ = false ∧
      ordnungGenuegt ⟨true, true, false, true, true⟩ = false ∧ ordnungGenuegt ⟨true, true, true, false, true⟩ = false ∧
      ordnungGenuegt ⟨true, true, true, true, false⟩ = false ∧ ordnungGenuegt ⟨true, true, true, true, true⟩ = true := by
  decide

/-- § 9 Abs 2: Der Inhaber ist selbst erreichbar, oder eine verlässliche, für den geordneten Betrieb verantwortliche Person ist es; die Verlässlichkeit ist eine Wertung. -/
def erreichbar (inhaberErreichbar verantwortlicherErreichbar : Bool) (verantwortlicherVerlaesslich : Wertung) : Wertung :=
  if inhaberErreichbar then .ja else if verantwortlicherErreichbar then verantwortlicherVerlaesslich else .nein

theorem erreichbar_faelle :
    erreichbar true false .nein = .ja ∧ erreichbar false true .ja = .ja ∧ erreichbar false true .nein = .nein ∧
      erreichbar false true .offen = .offen ∧ erreichbar false false .ja = .nein := by
  decide

/-- § 9 Abs 3: Die Einrichtungen sind betriebsbereit und sauber zu halten, die Abfallbehälter regelmäßig zu entleeren. -/
def einrichtungenInOrdnung (betriebsbereit sauber abfallRegelmaessigEntleert : Wertung) : Wertung :=
  Wertung.und betriebsbereit (Wertung.und sauber abfallRegelmaessigEntleert)

theorem einrichtungen_faelle :
    einrichtungenInOrdnung .ja .ja .ja = .ja ∧ einrichtungenInOrdnung .nein .ja .ja = .nein ∧
      einrichtungenInOrdnung .ja .nein .ja = .nein ∧ einrichtungenInOrdnung .ja .ja .offen = .offen := by
  decide

/-- § 9 Abs 4 (eine Befugnis; `nein` heißt nur ‚nicht nach § 9 Abs 4‘): Darf der Inhaber oder Verantwortliche den Zutritt verbieten oder den weiteren Aufenthalt verwehren? `erwartbarStoerend`: bekannt oder mit großer Wahrscheinlichkeit zu erwarten (vor dem Zutritt); `stoert`: Trunkenheit oder Verhalten stört Ruhe und Ordnung oder erregt berechtigtes Ärgernis (Gäste). -/
def zutrittVerbieten (gast : Bool) (erwartbarStoerend stoert : Wertung) : Wertung :=
  if gast then stoert else erwartbarStoerend

theorem zutritt_faelle :
    zutrittVerbieten false .ja .nein = .ja ∧ zutrittVerbieten true .ja .nein = .nein ∧ zutrittVerbieten true .nein .offen = .offen := by
  decide

/-! ## Instandhaltung und Aufsicht (§§ 10, 11) -/

/-- § 10 erster Satz und § 11 Abs 2 erster Satz: Entspricht der Platz dem Gesetz, den nach § 6 mitangewendeten Vorschriften und der Bewilligung? -/
def platzEntspricht (gesetz mitangewendet bewilligung : Wertung) : Wertung :=
  Wertung.und gesetz (Wertung.und mitangewendet bewilligung)

/-- § 11 Abs 2 erster Satz: Hat die Behörde die Behebung der Mängel mit Bescheid aufzutragen? Ja, wenn festgestellt wird, dass nicht entsprochen wird. `none` vor dem 1. Oktober 2022. -/
def maengelauftragZuErteilen (stichtag : Datum) (gesetz mitangewendet bewilligung : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2022 then none
  else some (match platzEntspricht gesetz mitangewendet bewilligung with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen)

theorem maengelauftrag_faelle :
    maengelauftragZuErteilen ⟨2026, 9, 1⟩ .ja .ja .ja = some .nein ∧ maengelauftragZuErteilen ⟨2026, 9, 1⟩ .nein .ja .ja = some .ja ∧
      maengelauftragZuErteilen ⟨2026, 9, 1⟩ .ja .nein .ja = some .ja ∧ maengelauftragZuErteilen ⟨2026, 9, 1⟩ .ja .ja .nein = some .ja ∧
      maengelauftragZuErteilen ⟨2026, 9, 1⟩ .ja .offen .ja = some .offen ∧ maengelauftragZuErteilen ⟨2022, 9, 30⟩ .nein .ja .ja = none := by
  decide

/-- § 11 Abs 5: An wen geht der Auftrag zur Herstellung des ursprünglichen Zustands, wenn ohne Bewilligung errichtet oder wesentlich geändert wird? An den Inhaber, wenn er feststeht, sonst an den Grundeigentümer; ohne Verstoß an niemanden. -/
inductive Adressat where
  | inhaber
  | grundeigentuemer
  | niemand
  deriving DecidableEq, Repr

def rueckbauAdressat (ohneBewilligung inhaberSteht : Bool) : Adressat :=
  if !ohneBewilligung then .niemand else if inhaberSteht then .inhaber else .grundeigentuemer

theorem rueckbau_adressat :
    rueckbauAdressat true true = .inhaber ∧ rueckbauAdressat true false = .grundeigentuemer ∧
      rueckbauAdressat false true = .niemand := by
  decide

/-- § 11 Abs 6: Nachträgliche Auflagen sind zulässig („kann“), wenn der Platz trotz Einhaltung aller Bestimmungen und der Bewilligung nicht ausreichend gegen Gefahren und Schäden gesichert ist. -/
def auflagenZulaessig (alleEingehalten : Bool) (nichtAusreichendGesichert : Wertung) : Wertung :=
  if alleEingehalten then nichtAusreichendGesichert else .nein

theorem auflagen_nur_bei_einhaltung :
    auflagenZulaessig false .ja = .nein ∧ auflagenZulaessig true .ja = .ja ∧ auflagenZulaessig true .nein = .nein := by
  decide

end AustrianLawLean.SbgCampG.Betrieb
