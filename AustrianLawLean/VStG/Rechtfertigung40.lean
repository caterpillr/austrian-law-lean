import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechtfertigung, Ladung, Verhandlung, Niederschrift (§§ 40 bis 44 VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 40 (`NOR40205641`), § 41
(`NOR40205642`), § 42 (`NOR40254638`), § 43 (`NOR40205643`), § 44 (`NOR40205669`). § 40 Abs 2 in der Fassung von BGBl. I Nr. 57/2018, § 41
Abs 2 und § 44 Abs 3 Z 1 seit 1. Jänner 2019 (§ 69 Abs 20 Z 2), § 43 Abs 2 seit 2013 (§ 69 Abs 19 Z 2), § 42 Abs 1 seit der Kundmachung von
BGBl. I Nr. 88/2023 (§ 69 Abs 22). Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 40 Abs 1 VStG:** „Sieht die Behörde nicht schon auf Grund der Anzeige oder der darüber gepflogenen Erhebungen von der Verfolgung ab (§ 45), so hat sie dem Beschuldigten Gelegenheit zu geben, sich zu rechtfertigen.“
* **§ 40 Abs 2 Satz 1 VStG:** „Die Behörde kann den Beschuldigten zu diesem Zweck zur Vernehmung laden oder ihn auffordern, nach seiner Wahl entweder zu einem bestimmten Zeitpunkt zu seiner Vernehmung zu erscheinen oder sich bis zu diesem Zeitpunkt schriftlich zu rechtfertigen.“
* **§ 40 Abs 2 Satz 2 VStG:** „Dabei ist der Beschuldigte auf sein Recht hinzuweisen, zur Vernehmung einen Verteidiger seiner Wahl beizuziehen.“
* **§ 40 Abs 3 VStG:** „Hält sich der Beschuldigte nicht in der Gemeinde auf, in der die Behörde ihren Sitz hat, so kann sie die Vernehmung des Beschuldigten durch die Gemeinde seines Aufenthaltsortes veranlassen.“
* **§ 41 Abs 1 Satz 1 VStG:** „Die Ladung (§ 19 AVG) hat zu enthalten:“
* **§ 41 Abs 1 Z 1 VStG:** „die deutliche Bezeichnung der dem Beschuldigten zur Last gelegten Tat sowie die in Betracht kommende Verwaltungsvorschrift;“
* **§ 41 Abs 1 Z 2 VStG:** „die Aufforderung, die der Verteidigung dienlichen Tatsachen vorzubringen und die der Verteidigung dienlichen Beweismittel mitzubringen oder der Behörde so rechtzeitig bekannt zu geben, dass sie zur Vernehmung noch herbeigeschafft werden können.“
* **§ 41 Abs 2 Satz 1 VStG:** „Die Ladung kann auch die Androhung enthalten, daß das Strafverfahren, wenn der Beschuldigte der Ladung ungerechtfertigt keine Folge leistet, ohne seine Anhörung durchgeführt werden kann.“
* **§ 41 Abs 2 Satz 2 VStG:** „Diese Rechtsfolge kann nur eintreten, wenn sie in der Ladung angedroht und wenn die Ladung dem Beschuldigten zu eigenen Handen zugestellt worden ist.“
* **§ 42 Abs 1 Satz 1 VStG:** „Die Aufforderung nach § 40 Abs. 2 hat zu enthalten:“
* **§ 42 Abs 1 Z 1 VStG:** „die deutliche Bezeichnung der dem Beschuldigten zur Last gelegten Tat sowie die in Betracht kommende Verwaltungsvorschrift;“
* **§ 42 Abs 1 Z 2 VStG:** „die Aufforderung, sich entweder binnen der gesetzten Frist schriftlich oder zu dem zur Vernehmung bestimmten Zeitpunkt mündlich zu rechtfertigen und die der Verteidigung dienlichen Tatsachen und Beweismittel der Behörde bekanntzugeben, widrigenfalls die Behörde das Strafverfahren ohne seine Anhörung durchführen werde.“
* **§ 42 Abs 1 Schlussteil VStG:** „In der Aufforderung (Z 2) kann es dem Beschuldigten auch freigestellt werden, nach seiner Wahl entweder persönlich zur Vernehmung zu erscheinen oder sich unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung vernehmen zu lassen.“
* **§ 42 Abs 2 VStG:** „Diese Aufforderung ist zu eigenen Handen zuzustellen.“
* **§ 43 Abs 1 VStG:** „Wird der Beschuldigte zur Vernehmung vor die erkennende Behörde geladen oder ihr vorgeführt, so ist das Strafverfahren in mündlicher Verhandlung durchzuführen und nach der Aufnahme der erforderlichen Beweise womöglich sogleich der Bescheid (Straferkenntnis oder Einstellung) zu verkünden.“
* **§ 43 Abs 2 VStG:** „Kann der Bescheid nicht sofort auf Grund der mündlichen Verhandlung erlassen werden, so ist dem Beschuldigten, der an der Verhandlung teilgenommen hat, sofern er nicht darauf verzichtet hat, vor der Erlassung des Straferkenntnisses Gelegenheit zu geben, sich zum Ergebnis der später vorgenommenen Erhebungen, wenn sie im Straferkenntnis berücksichtigt werden sollen, zu äußern.“
* **§ 43 Abs 3 VStG:** „Der Beschuldigte kann zur mündlichen Verhandlung eine an der Sache nicht beteiligte Person seines Vertrauens beiziehen.“
* **§ 43 Abs 4 Satz 1 VStG:** „Hat der Beschuldigte bei seiner Vernehmung einen Verteidiger beigezogen, so darf sich dieser an der Vernehmung beteiligen, indem er nach deren Abschluss oder nach thematisch zusammenhängenden Abschnitten ergänzende Fragen an den Beschuldigten richtet oder Erklärungen abgibt.“
* **§ 43 Abs 4 Satz 2 VStG:** „Während der Vernehmung darf sich der Beschuldigte nicht mit dem Verteidiger über die Beantwortung einzelner Fragen beraten.“
* **§ 44 Abs 1 Satz 1 VStG:** „Die Niederschrift über den Gang der mündlichen Verhandlung hat zu enthalten:“
* **§ 44 Abs 1 Z 1 VStG:** „die Behörde;“
* **§ 44 Abs 1 Z 2 VStG:** „den Vornamen und den Familiennamen, Tag und Ort der Geburt, die Staatsangehörigkeit, den Personenstand, die Beschäftigung und den Wohnort des Beschuldigten;“
* **§ 44 Abs 1 Z 3 VStG:** „den Namen eines allfälligen Verteidigers des Beschuldigten;“
* **§ 44 Abs 1 Z 4 VStG:** „die deutliche Bezeichnung der dem Beschuldigten zur Last gelegten Tat;“
* **§ 44 Abs 1 Z 5 VStG:** „die wesentlichen Aussagen der Zeugen und Sachverständigen und die sonstigen Beweisergebnisse;“
* **§ 44 Abs 1 Z 6 VStG:** „die Rechtfertigung oder das Geständnis des Beschuldigten;“
* **§ 44 Abs 1 Z 7 VStG:** „den Spruch;“
* **§ 44 Abs 1 Z 8 VStG:** „die Begründung (§ 60 AVG);“
* **§ 44 Abs 1 Z 9 VStG:** „die Rechtsmittelbelehrung;“
* **§ 44 Abs 1 Z 10 VStG:** „das Datum des Bescheides;“
* **§ 44 Abs 1 Z 11 VStG:** „das Datum der Verkündung.“
* **§ 44 Abs 2 Satz 1 VStG:** „Alle Angaben in der Niederschrift sind mit möglichster Kürze abzufassen.“
* **§ 44 Abs 2 Satz 2 VStG:** „Sind die in Abs. 1 Z 2 bis 5 bezeichneten Angaben bereits schriftlich in den Akten niedergelegt, so genügt in der Niederschrift ein kurzer Hinweis auf die bezüglichen Aktenstücke.“
* **§ 44 Abs 3 Satz 1 VStG:** „Von der Aufnahme der in Abs. 1 bezeichneten Niederschrift kann abgesehen werden,“
* **§ 44 Abs 3 Z 1 Satz 1 VStG:** „wenn der Beschuldigte einer nach § 41 Abs. 2 erfolgten Ladung oder einer nach § 42 Abs. 1 Z 2 ergangenen Aufforderung zur Rechtfertigung ungerechtfertigt keine Folge geleistet hat und das Verfahren ohne seine Anhörung durchgeführt wird.“
* **§ 44 Abs 3 Z 1 Satz 2 VStG:** „In diesem Fall ist ein Aktenvermerk über die Tatsache der erfolgten Ladung oder Aufforderung zur Rechtfertigung aufzunehmen;“
* **§ 44 Abs 3 Z 2 Satz 1 VStG:** „wenn der Beschuldigte vor der erkennenden oder ersuchten Behörde ein volles Geständnis ablegt und weitere Beweise nicht aufgenommen werden.“
* **§ 44 Abs 3 Z 2 Satz 2 VStG:** „In diesem Fall sind das Geständnis und der Verhandlungstag schriftlich festzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: VwGH (erste acht Treffer; § 40 206, § 41 96, § 42 39 Treffer) und OGH (§ 41 ein Treffer, sonst keine). §§ 43, 44: VwGH nicht abgefragt. Die Entscheidungen zu § 41 zählen die Säumnisfolge noch als § 41 Abs 3 (frühere Fassung).

* **VwGH 2003/09/0088** (`ECLI:AT:VWGH:2006:2003090088.X03`): »ein Verwaltungsstrafverfahren überhaupt nur dann ohne Anhörung der Partei durchgeführt werden darf, wenn dies unter Zustellung zu eigenen Handen vorher angedroht worden ist«. Einordnung: `ohneAnhoerung` auch bei der Aufforderung.
* **VwGH 2008/02/0088** (`ECLI:AT:VWGH:2011:2008020088.X01`): »die bloß telefonische Ladung entspricht nicht den gesetzlichen Vorschriften«. Einordnung: Schriftlichkeit der Ladung; das Modell prüft nur den Inhalt.

## Befunde

* **Befund:** Ohne Anhörung darf nur entschieden werden, wenn das angedroht wurde, die Ladung oder Aufforderung zu eigenen Handen zugestellt
  wurde und das Ausbleiben nicht gerechtfertigt ist.
* **Befund:** Die Niederschrift darf nur nach ungerechtfertigtem Ausbleiben oder nach vollem Geständnis ohne weitere Beweise entfallen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 42 Abs 1 Z 2 und § 41 Abs 2, „zu eigenen Handen“:** Für die Ladung nennt § 41 Abs 2 die Zustellung zu eigenen Handen als Voraussetzung
  der Säumnisfolge. Für die Aufforderung ordnet § 42 Abs 2 die Zustellung zu eigenen Handen an; das Modell verlangt sie auch dort.

## Nicht modelliert

* § 19 AVG (Ladung im Einzelnen), die Vernehmung durch die Gemeinde, § 44a (Spruch), § 45 (Einstellung), die Verkündung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41, 42, 43, 44 VStG, VwGH 2003/09/0088 | `rechtfertigung_vor_bestrafung`, `ohne_anhoerung_nur_mit_androhung`, `parteiengehoer_nach_verhandlung`, `niederschrift_entfaellt_nur_zweimal`

namespace AustrianLawLean.VStG.Rechtfertigung40

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Gelegenheit zur Rechtfertigung (§ 40) -/

/-- § 40 Abs 1: Sieht die Behörde nicht schon nach § 45 von der Verfolgung ab, muss sie Gelegenheit zur Rechtfertigung geben.
    * @key 10005770/p40/abs1 -/
def muessenGelegenheitGeben (abgesehenNach45 : Bool) : Bool := !abgesehenNach45

/-- Wie die Behörde dazu auffordert (§ 40 Abs 2 Satz 1). -/
inductive Weg where
  | ladung
  /-- Wahl: erscheinen oder bis zum Zeitpunkt schriftlich rechtfertigen. -/
  | aufforderung
  deriving DecidableEq, Repr

/-- § 40 Abs 2 Satz 2: Hinweis auf den Verteidiger bei jedem Weg.
    * @key 10005770/p40/abs2 -/
def verteidigerHinweisNoetig (_ : Weg) : Bool := true

/-- § 40 Abs 3: Vernehmung durch die Gemeinde möglich, wenn sich der Beschuldigte nicht am Sitz der Behörde aufhält.
    * @key 10005770/p40/abs3 -/
def gemeindeVernehmungErlaubt (amSitzDerBehoerde : Bool) : Bool := !amSitzDerBehoerde

/-- **§ 40:** Die Rechtfertigung ist Pflicht vor der Bestrafung; die Gemeinde kommt nur bei Abwesenheit vom Sitz in Betracht. -/
theorem rechtfertigung_vor_bestrafung :
    muessenGelegenheitGeben false = true ∧ muessenGelegenheitGeben true = false ∧ verteidigerHinweisNoetig .ladung = true ∧
    gemeindeVernehmungErlaubt true = false ∧ gemeindeVernehmungErlaubt false = true := by decide

/-! ## Ladung und Aufforderung (§§ 41, 42) -/

/-- Der Inhalt von Ladung oder Aufforderung. -/
structure Inhalt where
  tatBezeichnung : Bool
  verwaltungsvorschrift : Bool
  /-- Aufforderung zum Vorbringen von Tatsachen und Beweismitteln. -/
  beweisaufforderung : Bool
  androhung : Bool
  deriving DecidableEq, Repr

/-- § 41 Abs 1: Pflichtinhalt der Ladung (ohne Androhung, die Abs 2 freistellt).
    * @key 10005770/p41/abs1 -/
def ladungVollstaendig (i : Inhalt) : Bool := i.tatBezeichnung && i.verwaltungsvorschrift && i.beweisaufforderung

/-- § 42 Abs 1: Pflichtinhalt der Aufforderung zur Rechtfertigung samt Androhung.
    * @key 10005770/p42/abs1/satz1
    * @key 10005770/p42/abs1/z1
    * @key 10005770/p42/abs1/z2
    * @nicht-modelliert 10005770/p42/abs1/s1: Kann-Bestimmung zur Videovernehmung ohne eigene Voraussetzung -/
def aufforderungVollstaendig (i : Inhalt) : Bool := ladungVollstaendig i && i.androhung

/-- § 41 Abs 2 und § 42 Abs 1 Z 2, Abs 2: Darf das Verfahren ohne Anhörung durchgeführt werden? Angedroht, zu eigenen Handen zugestellt und
    ungerechtfertigt nicht befolgt.
    * @key 10005770/p41/abs2/satz1
    * @key 10005770/p41/abs2/satz2
    * @key 10005770/p42/abs2 -/
def ohneAnhoerung (angedroht eigeneHaende : Bool) (ungerechtfertigtNichtBefolgt : Wertung) : Wertung :=
  if angedroht && eigeneHaende then ungerechtfertigtNichtBefolgt else .nein

/-- **§§ 41, 42:** Ohne Androhung oder ohne Zustellung zu eigenen Handen nie; gerechtfertigtes Ausbleiben schadet nicht. -/
theorem ohne_anhoerung_nur_mit_androhung :
    ohneAnhoerung false true .ja = .nein ∧ ohneAnhoerung true false .ja = .nein ∧ ohneAnhoerung true true .ja = .ja ∧
    ohneAnhoerung true true .nein = .nein ∧ ohneAnhoerung true true .offen = .offen := by decide

/-! ## Mündliche Verhandlung (§ 43) -/

/-- § 43 Abs 1: Wird geladen oder vorgeführt, ist mündlich zu verhandeln (vor der erkennenden Behörde).
    * @key 10005770/p43/abs1 -/
def muendlicheVerhandlungPflicht (geladenOderVorgefuehrt vorErkennender : Bool) : Bool := geladenOderVorgefuehrt && vorErkennender

/-- § 43 Abs 2: Vor dem Straferkenntnis Gelegenheit zur Äußerung zu späteren Erhebungen, wenn der Bescheid nicht sofort erging, der Beschuldigte
    teilgenommen und nicht verzichtet hat und die Ergebnisse berücksichtigt werden sollen.
    * @key 10005770/p43/abs2 -/
def aeusserungsgelegenheitPflicht (sofortVerkuendet teilgenommen verzichtet spaetereErhebungenVerwertet : Bool) : Bool :=
  !sofortVerkuendet && teilgenommen && !verzichtet && spaetereErhebungenVerwertet

/-- **§ 43 Abs 2:** Alle vier Umstände müssen zusammenkommen. -/
theorem parteiengehoer_nach_verhandlung :
    aeusserungsgelegenheitPflicht false true false true = true ∧ aeusserungsgelegenheitPflicht true true false true = false ∧
    aeusserungsgelegenheitPflicht false false false true = false ∧ aeusserungsgelegenheitPflicht false true true true = false ∧
    aeusserungsgelegenheitPflicht false true false false = false ∧ muendlicheVerhandlungPflicht true true = true := by decide

/-- § 43 Abs 3 und 4: Vertrauensperson nur, wenn an der Sache nicht beteiligt; der Verteidiger darf ergänzend fragen, aber während der
    Vernehmung keine Beratung zu einzelnen Fragen.
    * @key 10005770/p43/abs3
    * @key 10005770/p43/abs4/satz1
    * @key 10005770/p43/abs4/satz2 -/
def vertrauenspersonZulaessig (anSacheBeteiligt : Bool) : Bool := !anSacheBeteiligt

/-- § 43 Abs 4 Satz 2: Darf der Verteidiger während der Vernehmung zu einzelnen Fragen beraten? -/
def beratungBeiFrageZulaessig (waehrendFrage : Bool) : Bool := !waehrendFrage

/-! ## Niederschrift (§ 44) -/

/-- Die elf Angaben des § 44 Abs 1. -/
inductive Angabe where
  | behoerde | personalien | verteidiger | tat | beweise | rechtfertigung | spruch | begruendung | rechtsmittelbelehrung
  | datumBescheid | datumVerkuendung
  deriving DecidableEq, Repr

/-- Alle Angaben des § 44 Abs 1. -/
def alleAngaben : List Angabe :=
  [.behoerde, .personalien, .verteidiger, .tat, .beweise, .rechtfertigung, .spruch, .begruendung, .rechtsmittelbelehrung,
   .datumBescheid, .datumVerkuendung]

/-- § 44 Abs 1 und Abs 2 Satz 2: Genügt die Niederschrift? Für die Angaben nach Z 2 bis 5 reicht ein Hinweis auf die Akten. Einen Verteidiger
    nennt man nur, wenn es einen gibt.
    * @key 10005770/p44/abs1
    * @key 10005770/p44/abs2/satz2
    * @nicht-modelliert 10005770/p44/abs2/satz1: Stilregel zur Kürze -/
def niederschriftVollstaendig (enthalten aktenHinweis : List Angabe) (hatVerteidiger : Bool) : Bool :=
  alleAngaben.all fun a =>
    enthalten.contains a ||
    ((a = .personalien || a = .verteidiger || a = .tat || a = .beweise) && aktenHinweis.contains a) ||
    (a = .verteidiger && !hatVerteidiger)

/-- **§ 44 Abs 1 und 2:** Für Z 2 bis 5 genügt ein Aktenhinweis, für die Rechtfertigung (Z 6) nicht. -/
theorem niederschrift_hinweis_nur_z2_bis_5 :
    niederschriftVollstaendig alleAngaben [] true = true ∧
    niederschriftVollstaendig (alleAngaben.erase .tat) [.tat] true = true ∧
    niederschriftVollstaendig (alleAngaben.erase .rechtfertigung) [.rechtfertigung] true = false ∧
    niederschriftVollstaendig (alleAngaben.erase .verteidiger) [] false = true ∧
    niederschriftVollstaendig (alleAngaben.erase .spruch) [] true = false := by decide

/-- § 44 Abs 3: Darf die Niederschrift entfallen? Z 1: nach ungerechtfertigtem Ausbleiben, das Verfahren wird ohne Anhörung geführt (dann
    Aktenvermerk). Z 2: volles Geständnis vor der erkennenden oder ersuchten Behörde und keine weiteren Beweise (dann Geständnis und
    Verhandlungstag schriftlich).
    * @key 10005770/p44/abs3/satz1
    * @key 10005770/p44/abs3/z1
    * @key 10005770/p44/abs3/z2 -/
def niederschriftEntbehrlich (ausbleibenUngerechtfertigt ohneAnhoerungDurchgefuehrt vollesGestaendnis weitereBeweise : Wertung) : Wertung :=
  oder (und ausbleibenUngerechtfertigt ohneAnhoerungDurchgefuehrt) (und vollesGestaendnis (nicht weitereBeweise))

/-- **§ 44 Abs 3:** Nur diese zwei Fälle; ein Geständnis mit weiteren Beweisen genügt nicht. -/
theorem niederschrift_entfaellt_nur_zweimal :
    niederschriftEntbehrlich .ja .ja .nein .nein = .ja ∧ niederschriftEntbehrlich .nein .nein .ja .nein = .ja ∧
    niederschriftEntbehrlich .nein .nein .ja .ja = .nein ∧ niederschriftEntbehrlich .ja .nein .nein .nein = .nein := by decide

/-- **§§ 41, 42:** Jede Angabe gehört zum Pflichtinhalt; die Aufforderung braucht dazu die Androhung. -/
theorem ladung_und_aufforderung_inhalt :
    ladungVollstaendig ⟨true, true, true, false⟩ = true ∧ ladungVollstaendig ⟨false, true, true, true⟩ = false ∧
    ladungVollstaendig ⟨true, false, true, true⟩ = false ∧ ladungVollstaendig ⟨true, true, false, true⟩ = false ∧
    aufforderungVollstaendig ⟨true, true, true, true⟩ = true ∧ aufforderungVollstaendig ⟨true, true, true, false⟩ = false ∧
    aufforderungVollstaendig ⟨false, true, true, true⟩ = false := by decide

/-- **§ 43 Abs 1, 3 und 4:** Verhandlungspflicht nur bei Ladung vor der erkennenden Behörde; Beteiligte sind als Vertrauensperson
    ausgeschlossen; keine Beratung zu einzelnen Fragen. -/
theorem verhandlung_beteiligte :
    muendlicheVerhandlungPflicht true false = false ∧ muendlicheVerhandlungPflicht false true = false ∧
    vertrauenspersonZulaessig true = false ∧ vertrauenspersonZulaessig false = true ∧
    beratungBeiFrageZulaessig true = false ∧ beratungBeiFrageZulaessig false = true := by decide

/-- **§ 44 Abs 1:** Jede der elf Angaben gehört dazu; der Aktenhinweis hilft auch bei den Personalien, der fehlende Verteidiger nur bei
    ihm selbst. -/
theorem niederschrift_angaben :
    (∀ a : Angabe, a ∈ alleAngaben) ∧ niederschriftVollstaendig (alleAngaben.erase .personalien) [.personalien] true = true ∧
    niederschriftVollstaendig (alleAngaben.erase .spruch) [] false = false := by
  refine ⟨fun a => by cases a <;> decide, by decide, by decide⟩

end AustrianLawLean.VStG.Rechtfertigung40
