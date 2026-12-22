import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen

/-!
# Zustellung der Grundbuchsbeschlüsse (GBG §§ 118 bis 121)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 118 (`NOR12025633`), § 119 (`NOR40225238`), § 120 (`NOR40105960`), § 121 (`NOR12025636`).

Zitate:
* **§ 118 GBG:**
  * § 118 Satz 1: „In jedem Beschluß sind die Personen sowie die Amtsstellen zu bezeichnen, denen er zuzustellen ist.“
  * § 118 Satz 2: „Auch ist anzugeben, an wen mit dem Beschluß eine Urkunde zuzustellen ist.“
  * § 118 Satz 3: „Inwieweit hievon bei Anmerkungen im Exekutionsverfahren abgesehen werden kann, bestimmt die Geschäftsordnung.“
* **§ 119 GBG:**
  * § 119 Abs 1 Satz 1: „Von den Erledigungen der Grundbuchsgesuche sind der Vertreter des Antragstellers oder – wenn er nicht vertreten ist – der Antragsteller selbst sowie nachstehende Personen, soweit es sich dabei nicht um den Antragsteller handelt, von Amts wegen zu verständigen:“
  * § 119 Abs 1 Z 1: „Derjenige, auf dessen Eigentum ein bücherliches Recht erworben wird oder dessen bücherliche Rechte abgetreten, belastet, beschränkt oder aufgehoben werden oder gegen den eine grundbücherliche Anmerkung erfolgt.“
  * § 119 Abs 1 Z 2: „Wird die gänzliche oder teilweise Löschung einer Eintragung bewilligt, so ist der Beschluß auch allen zuzustellen, für die auf dem eingetragenen Recht weitere Einverleibungen oder Vormerkungen haften.“
  * § 119 Abs 1 Z 3: „Beschlüsse über eine Einverleibung oder Vormerkung, wodurch bereits eingetragene Rechte dritter Personen verpfändet oder abgetreten werden, sind auch dem Eigentümer des Gutes zuzustellen.“
  * § 119 Abs 1 Z 4: „Wird eine Eintragung gegen einen Machtgeber auf Ansuchen seines Machthabers erwirkt, so ist der Beschluß dem Machtgeber zuzustellen, es sei denn die Bevollmächtigung durch eine den Erfordernissen des § 31 entsprechende Vollmacht dargetan.“
  * § 119 Abs 1 Z 5 Satz 1: „Von Änderungen, welche die im Grenzkataster oder im Grundsteuerkataster enthaltenen Angaben berühren, ist das Vermessungsamt in Kenntnis zu setzen.“
  * § 119 Abs 2 Satz 1: „Die gemäß Abs. 1 zu verständigenden Personen können auf die Zustellung der dort genannten Beschlüsse verzichten.“
  * § 119 Abs 2 Satz 2: „Für die Urkunde, in der der Verzicht auf die Zustellung erklärt wird, gilt § 31 sinngemäß.“
  * § 119 Abs 2 Satz 3: „Der Beschluss gilt dem Verzichtenden mit jenem Tag als zugestellt, an dem das Gericht entschieden hat (§ 95 Abs. 1).“
* **§ 120 GBG:**
  * § 120 Abs 1: „Die Zustellung an die im § 119 Z 1 bis 4 bezeichneten Personen hat nach den für die Zustellung von Klagen geltenden Vorschriften zu geschehen.“
  * § 120 Abs 2: „Die Originalurkunden sind, insofern nicht in dem Gesuch eine andere Verfügung beantragt wird, dem zurückzustellen, der sie überreicht hat.“
  * § 120 Abs 3: „Die Grundbuchsgerichte sind verpflichtet, über die schnelle und richtige Zustellung der Beschlüsse in Grundbuchssachen zu wachen.“
* **§ 121 GBG:**
  * § 121 Satz 1: „Der Umstand, daß eine Zustellung ordnungswidrig oder gar nicht erfolgt ist, gibt keine Berechtigung, die Gültigkeit der bücherlichen Eintragung zu bestreiten.“
  * § 121 Satz 2: „Wer aus einer bücherlichen Eintragung für sich Rechte oder eine Befreiung von Verbindlichkeiten ableitet, ist nicht schuldig, den Beweis der Zustellung zu liefern.“

Frühere Fassungen (am RIS gelesen): § 119 lautete bis 30. April 2012 (`NOR40030069`) und bis 30. September 2020 (`NOR40138282`) dahin, dass „nebst dem Antragsteller“
die Personen der Ziffern 1 bis 5 zu verständigen sind; den Verzicht (Abs 2) gibt es erst in der zweiten dieser Fassungen. § 120 Abs 1 verwies bis 30. Juni 2009
(`NOR12025635`) auf die Zustellung zu eigenen Handen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 118 ein Treffer, § 119 fünfzehn (zehn gelesen), §§ 120 und 121 keine. VwGH (Rechtssätze zu §§ 118 bis 121): keine.
VfGH: zu § 119 ein Beschluss (G33/2021), sonst keine.

* § 119, OGH **RS0060571** (`ECLI:AT:OGH0002:1961:RS0060571`): Eine Zustellung an den Machtgeber trotz ausgewiesener Vollmacht ist wirkungslos (in `zustellungWirkt119`). »Handelt es sich um eine Eintragung gegen den Machtgeber und ist die den Erfordernissen des § 31 GBG entsprechende Vollmacht des Machthabers dargetan, dann hat die Zustellung des Grundbuchsbeschlusses an den Machthaber zu geschehen, gleichviel von wem um die grundbücherliche Eintragung angesucht wurde. Die Zustellung an den Machtgeber ist wirkungslos und vermag eine neuerliche Rechtsmittelfrist nicht in Lauf zu setzen.«
* § 119, OGH **RS0105990** (`ECLI:AT:OGH0002:1996:RS0105990`): Mangelt die Vollmacht, ist der Machtgeber persönlich zu verständigen (Z 4); zur Frist siehe `GBG.Rekursverfahren`. »Mangeln der Vollmacht des Machthabers die Erfordernisse des § 31 GBG, ist der durch die bücherliche Verfügung belastete Machtgeber stets persönlich zu verständigen. Wird die Verständigung unterlassen, beginnt die Frist für einen Rekurs des Machtgebers gegen die die Eintragung bewilligenden Beschluss (§ 123 Abs 1 GBG) nicht zu laufen.«
* § 119, OGH **RS0060925** (`ECLI:AT:OGH0002:1982:RS0060925`): Sonst Zustellung an den Machthaber, nur zitiert. »Liegt kein Fall des § 119 Z 4 GBG vor, so hat die Zustellung an den Machthaber zu erfolgen und läuft die Rechtsmittelfrist ab dieser Zustellung.«
* § 119, OGH **RS0060727** (`ECLI:AT:OGH0002:1968:RS0060727`): Wer nicht zu verständigen ist, hat keine eigene Frist (in `GBG.Rekursverfahren`). »Fällt der Rekurswerber nicht unter die gemäß § 119 GBG zu verständigenden Personen, weil er seine Rekurslegitimation nur auf § 9 AußStrG stützt, dann läuft für ihn keine eigene Rechtsmittelfrist, sondern er kann ein Rechtsmittel nur innerhalb der den Parteien offenstehenden Frist einbringen (so bereits 7 Ob 34/63 - GBRpfl 1964/651).«
* § 119, OGH **RS0060577** (`ECLI:AT:OGH0002:1992:RS0060577`): Fristbeginn erst mit der Zustellung an die Machtgeberin (in `GBG.Rekursverfahren`). »Die Rechtsmittelfrist des § 123 Abs 1 GBG beginnt mangels einer den Vorschriften des § 31 GBG entsprechenden Einschreitervollmacht nicht schon mit der Zustellung des angefochtenen Beschlusses an den Vertreter der Rechtsmittelwerberin, sondern erst mit der gemäß § 119 Z 4 GBG vorgenommenen Zustellung an die Machtgeberin zu laufen.«
* § 119, OGH **RS0060731** (`ECLI:AT:OGH0002:1981:RS0060731`): Zustellvorschriften begründen für sich keine Rekurslegitimation, nur zitiert. »Die Vorschriften darüber, wem die Beschlüsse des Grundbuchsgerichtes zuzustellen sind, besagen für sich allein über die Rekurslegitimation noch nichts; einerseits ist die Berechtigung zum Rekurs gegen eine grundbücherliche Eintragung nicht auf diejenigen Personen eingeschränkt, die von einem Grundbuchsbeschluss zu verständigen sind, andererseits begründen diese Vorschriften für sich allein noch keine Rekurslegitimation.«
* § 118, OGH **RS0087847** (`ECLI:AT:OGH0002:1988:RS0087847`): Mitwirkung des Einschreiters bei Zustellanständen, nur zitiert. »Aus § 84 GBG ist im Falle eines Zustellanstandes ableitbar, dass es weitere Pflicht (im Bereich des Zumutbaren) des Einschreiters ist, über Aufforderung die amtswegig vorzunehmende Zustellung von Beschlüssen in Grundbuchssachen durch Angabe der (aktuellen) richtigen Abgabestelle zu unterstützen. Die Auffassung, dass das Unterbleiben jeglicher Äußerung des Einschreiters ungeachtet vorgängiger gerichtlicher Aufforderung nach § 19 AußStrG geahndet werden kann, ist nicht offenbar gesetzwidrig.«

Nicht übernommen: RS0126207 (Agrarbehörde), RS0124150 (Insichgeschäft), RS0060734 (Exekution).

* § 119, VfGH G33/2021 (`ECLI:AT:VFGH:2021:G33.2021`): Ablehnung eines Parteiantrags zur Zustellung an den Vertreter nach § 119 Abs 1, nur zitiert.

## Spannungen

Keine.

## Befunde

* **Vertretener Antragsteller (`zuVerstaendigen119_vertreten`):** Seit 1. Oktober 2020 wird statt des vertretenen Antragstellers der Vertreter verständigt; auch wo der
  Antragsteller zugleich als Betroffener in Betracht käme, nennt ihn Z 1 bis 3 dann nicht („soweit es sich dabei nicht um den Antragsteller handelt“).

## Annahmen

* Eine Rolle (Betroffener, Machtgeber, …) wird je Person einzeln befragt. Vor dem 1. Oktober 2020 ist die Verständigung eines Vertreters als solchen nicht geregelt (`offen`).

## Nicht modelliert

Die Geschäftsordnung (§ 118 Satz 3) und die Überwachungspflicht der Gerichte (§ 120 Abs 3).


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118 bis 121 GBG, OGH RS0060571, RS0087847, VfGH G33/2021 | `zuVerstaendigen119_vertreten`, `verzicht119_beispiele`

namespace AustrianLawLean.GBG.Beschlusszustellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht)

/-! ## § 118 -/

/-- Fehlende Angaben eines Beschlusses. -/
inductive Angabe118 where
  | empfaenger
  | urkundenempfaenger
  deriving DecidableEq, Repr

/-- § 118 Satz 1 und 2: Welche Angaben fehlen? Die Personen und Amtsstellen, denen zuzustellen ist, und, wenn mit dem Beschluss eine Urkunde zuzustellen ist, an wen.
    @key 10001941/p118/t1/satz1
    @key 10001941/p118/t1/satz2
    @nicht-modelliert 10001941/p118/t1/satz3: Verweis auf die Geschäftsordnung, die hier nicht vorliegt. -/
def fehlendeAngaben118 (empfaengerBezeichnet urkundeZuzustellen urkundenempfaengerAngegeben : Bool) : List Angabe118 :=
  (if empfaengerBezeichnet then [] else [.empfaenger]) ++
  (if urkundeZuzustellen && !urkundenempfaengerAngegeben then [.urkundenempfaenger] else [])

/-! ## § 119 -/

/-- Die Rollen, in denen jemand nach § 119 Abs 1 in Betracht kommt. -/
inductive Person119 where
  | antragsteller (vertreten : Bool)
  | vertreterDesAntragstellers
  /-- Z 1: Eigentum, auf dem erworben wird; abgetretene, belastete, beschränkte oder aufgehobene Rechte; Gegner einer Anmerkung. -/
  | betroffenerZ1
  /-- Z 2: Berechtigter weiterer Eintragungen auf dem zu löschenden Recht. -/
  | haftenderZ2 (loeschungBewilligt : Bool)
  /-- Z 3: Eigentümer bei Verpfändung oder Abtretung eingetragener Rechte Dritter. -/
  | eigentuemerZ3 (eintragungVerpfaendetOderTrittAb : Bool)
  /-- Z 4: Machtgeber bei Eintragung gegen ihn auf Ansuchen des Machthabers; `vollmachtDargetan` meint die dem § 31 entsprechende Vollmacht. -/
  | machtgeberZ4 (eintragungGegenIhnAufAnsuchenDesMachthabers : Bool) (vollmachtDargetan : Wertung)
  /-- Z 5: Vermessungsamt. -/
  | vermessungsamtZ5 (beruehrtKatasterangaben : Bool)
  | dritter
  deriving DecidableEq, Repr

/-- Die Grundprüfung je Rolle ohne die Ausnahme für den Antragsteller. -/
private def rolle119 (p : Person119) (tag : Datum) : Wertung :=
  match p with
  | .antragsteller vertreten => if neuesRecht .oktober2020 tag then Wertung.ofBool (!vertreten) else .ja
  | .vertreterDesAntragstellers => if neuesRecht .oktober2020 tag then .ja else .offen
  | .betroffenerZ1 => .ja
  | .haftenderZ2 b => if b then .ja else .offen
  | .eigentuemerZ3 b => if b then .ja else .offen
  | .machtgeberZ4 gegenIhn vollmacht => if gegenIhn then vollmacht.nicht else .offen
  | .vermessungsamtZ5 b => if b then .ja else .offen
  | .dritter => .offen

/-- § 119 Abs 1: Ist die Person (nach ihrer Rolle) zu verständigen? Seit 1. Oktober 2020 der Vertreter oder der unvertretene Antragsteller, davor der Antragsteller; die
    Personen der Z 1 bis 4 nur, soweit es sich nicht um den Antragsteller handelt (`istAntragsteller`, dann `nein` in dieser Rolle). Ein Dritter ist durch § 119
    nicht erfasst (`offen`; die Rekursberechtigung folgt daraus nicht, RS0060731).
    @key 10001941/p119/abs1/satz1
    @key 10001941/p119/abs1/z1
    @key 10001941/p119/abs1/z2
    @key 10001941/p119/abs1/z3
    @key 10001941/p119/abs1/z4
    @key 10001941/p119/abs1/z5/satz1
    @nicht-modelliert 10001941/p119/abs1/z5/satz2: RIS-Anmerkung über die Aufhebung der Z 6, keine Rechtsvorschrift. -/
def zuVerstaendigen119 (p : Person119) (istAntragsteller : Bool) (tag : Datum) : Wertung :=
  match p with
  | .betroffenerZ1 | .haftenderZ2 _ | .eigentuemerZ3 _ | .machtgeberZ4 _ _ => if istAntragsteller then .nein else rolle119 p tag
  | _ => rolle119 p tag

/-- § 119 Abs 1 Z 4, RS0060571: Wirkt die Zustellung an den Machtgeber? Ist die Vollmacht dargetan, nicht; sonst ja.
    @key 10001941/p119/abs1/z4 -/
def zustellungWirkt119 (vollmachtDargetan : Wertung) : Wertung := vollmachtDargetan.nicht

/-- § 119 Abs 2 Satz 1 und 2: Ist der Verzicht auf die Zustellung wirksam? Ab 1. Mai 2012, wenn die Verzichtsurkunde dem § 31 entspricht; davor nicht geregelt.
    @key 10001941/p119/abs2/satz1
    @key 10001941/p119/abs2/satz2 -/
def verzichtWirksam119 (formDes31Erfuellt : Wertung) (entscheidung : Datum) : Wertung :=
  if !neuesRecht .mai2012 entscheidung then .offen else formDes31Erfuellt

/-- § 119 Abs 2 Satz 3: Der Tag, mit dem der Beschluss dem Verzichtenden als zugestellt gilt: der Tag der Entscheidung; `none`, wenn der Verzicht nicht wirksam ist.
    @key 10001941/p119/abs2/satz3 -/
def fiktiveZustellung119 (formDes31Erfuellt : Wertung) (entscheidung : Datum) : Option Datum :=
  if verzichtWirksam119 formDes31Erfuellt entscheidung == .ja then some entscheidung else none

/-! ## § 120 -/

/-- Wie zugestellt wird. -/
inductive Zustellart120 where
  | wieKlage
  | zuEigenenHanden
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 120 Abs 1: Die Zustellart für die Personen der Z 1 bis 4: seit 1. Juli 2009 wie bei Klagen, davor zu eigenen Handen. Für Antragsteller, Vertreter,
    Vermessungsamt und Dritte sagt Abs 1 nichts.
    @key 10001941/p120/abs1 -/
def zustellart120 (p : Person119) (tag : Datum) : Zustellart120 :=
  match p with
  | .betroffenerZ1 | .haftenderZ2 _ | .eigentuemerZ3 _ | .machtgeberZ4 _ _ =>
    if neuesRecht .juli2009 tag then .wieKlage else .zuEigenenHanden
  | _ => .nichtGeregelt

/-- § 120 Abs 2: Wem sind die Originalurkunden zurückzustellen? Dem, der sie überreicht hat, außer im Gesuch ist eine andere Verfügung beantragt (dann dem dort
    Genannten; Personen sind Nummern).
    @key 10001941/p120/abs2
    @nicht-modelliert 10001941/p120/abs3: Überwachungspflicht der Gerichte, kein Tatbestand mit Rechtsfolge im Einzelfall. -/
def rueckstellungAn120 (ueberreicher : Nat) (andereVerfuegungBeantragt : Option Nat) : Nat := andereVerfuegungBeantragt.getD ueberreicher

/-! ## § 121 -/

/-- § 121 Satz 1: Kann mit dem Zustellmangel die Gültigkeit der Eintragung bestritten werden? Nein; ohne Mangel sagt der Satz nichts.
    @key 10001941/p121/t1/satz1 -/
def bestreitenWegenZustellmangel121 (zustellungOrdnungswidrigOderUnterblieben : Bool) : Wertung :=
  if zustellungOrdnungswidrigOderUnterblieben then .nein else .offen

/-- § 121 Satz 2: Muss, wer aus der Eintragung Rechte oder eine Befreiung ableitet, die Zustellung beweisen? Nein.
    @key 10001941/p121/t1/satz2 -/
def zustellbeweisNoetig121 (leitetRechteOderBefreiungAb : Bool) : Wertung := if leitetRechteOderBefreiungAb then .nein else .offen

/-! ## Sätze -/

/-- § 118: die Urkunde nur, wenn eine zuzustellen ist. -/
theorem angaben118_beispiele :
    fehlendeAngaben118 false true false = [.empfaenger, .urkundenempfaenger] ∧ fehlendeAngaben118 true false false = [] ∧
      fehlendeAngaben118 true true false = [.urkundenempfaenger] ∧ fehlendeAngaben118 true true true = [] := by decide

/-- § 119: Seit 1. Oktober 2020 tritt der Vertreter an die Stelle des vertretenen Antragstellers; davor wurde dieser selbst verständigt. -/
theorem zuVerstaendigen119_vertreten :
    zuVerstaendigen119 (.antragsteller true) true ⟨2020, 9, 30⟩ = .ja ∧ zuVerstaendigen119 (.antragsteller true) true ⟨2020, 10, 1⟩ = .nein ∧
      zuVerstaendigen119 (.antragsteller false) true ⟨2020, 10, 1⟩ = .ja ∧ zuVerstaendigen119 .vertreterDesAntragstellers false ⟨2020, 10, 1⟩ = .ja ∧
      zuVerstaendigen119 .vertreterDesAntragstellers false ⟨2020, 9, 30⟩ = .offen ∧ zuVerstaendigen119 .betroffenerZ1 true ⟨2021, 1, 1⟩ = .nein ∧
      zuVerstaendigen119 .betroffenerZ1 false ⟨2021, 1, 1⟩ = .ja := by decide

/-- § 119 Z 2 bis 5 und Dritte. -/
theorem zuVerstaendigen119_ziffern :
    zuVerstaendigen119 (.haftenderZ2 true) false ⟨2021, 1, 1⟩ = .ja ∧ zuVerstaendigen119 (.haftenderZ2 false) false ⟨2021, 1, 1⟩ = .offen ∧
      zuVerstaendigen119 (.eigentuemerZ3 true) false ⟨2021, 1, 1⟩ = .ja ∧ zuVerstaendigen119 (.eigentuemerZ3 false) false ⟨2021, 1, 1⟩ = .offen ∧
      zuVerstaendigen119 (.machtgeberZ4 true .nein) false ⟨2021, 1, 1⟩ = .ja ∧ zuVerstaendigen119 (.machtgeberZ4 true .ja) false ⟨2021, 1, 1⟩ = .nein ∧
      zuVerstaendigen119 (.machtgeberZ4 true .offen) false ⟨2021, 1, 1⟩ = .offen ∧ zuVerstaendigen119 (.machtgeberZ4 false .nein) false ⟨2021, 1, 1⟩ = .offen ∧
      zuVerstaendigen119 (.vermessungsamtZ5 true) false ⟨2021, 1, 1⟩ = .ja ∧ zuVerstaendigen119 (.vermessungsamtZ5 false) false ⟨2021, 1, 1⟩ = .offen ∧
      zuVerstaendigen119 .dritter false ⟨2021, 1, 1⟩ = .offen ∧ zustellungWirkt119 .ja = .nein ∧ zustellungWirkt119 .nein = .ja := by decide

/-- § 119 Abs 2: der Verzicht ab 1. Mai 2012, mit Zustellfiktion am Entscheidungstag. -/
theorem verzicht119_beispiele :
    verzichtWirksam119 .ja ⟨2012, 4, 30⟩ = .offen ∧ verzichtWirksam119 .ja ⟨2012, 5, 1⟩ = .ja ∧ verzichtWirksam119 .nein ⟨2012, 5, 1⟩ = .nein ∧
      fiktiveZustellung119 .ja ⟨2012, 5, 1⟩ = some ⟨2012, 5, 1⟩ ∧ fiktiveZustellung119 .nein ⟨2012, 5, 1⟩ = none ∧
      fiktiveZustellung119 .offen ⟨2012, 5, 1⟩ = none ∧ fiktiveZustellung119 .ja ⟨2012, 4, 30⟩ = none := by decide

/-- § 120. -/
theorem zustellung120_beispiele :
    zustellart120 .betroffenerZ1 ⟨2009, 6, 30⟩ = .zuEigenenHanden ∧ zustellart120 .betroffenerZ1 ⟨2009, 7, 1⟩ = .wieKlage ∧
      zustellart120 (.antragsteller false) ⟨2021, 1, 1⟩ = .nichtGeregelt ∧ rueckstellungAn120 1 none = 1 ∧ rueckstellungAn120 1 (some 2) = 2 := by decide

/-- § 121. -/
theorem zustellmangel121_beispiele :
    bestreitenWegenZustellmangel121 true = .nein ∧ bestreitenWegenZustellmangel121 false = .offen ∧
      zustellbeweisNoetig121 true = .nein ∧ zustellbeweisNoetig121 false = .offen := by decide

end AustrianLawLean.GBG.Beschlusszustellung
