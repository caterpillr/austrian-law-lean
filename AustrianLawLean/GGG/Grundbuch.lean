import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GGG.Gebuehrenpflicht

/-!
# Eintragungs- und Abfragegebühren: wer zahlt, Erlöschen, Befreiung (Art. 1 §§ 25 und 26b GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 25 (`NOR40279823`), Art. 1 § 26b (`NOR40248542`). Übergang: Art. VI Z 61, 74 und 78. § 25 bis 29. Juli 2026: `NOR40243697`.

Zitate:
* **Art. 1 § 25 GGG:**
  * Art 1 § 25 Abs 1 Satz 1: „Für die Eintragungsgebühr sind zahlungspflichtig:“
  * Art 1 § 25 Abs 1 lit a: „derjenige, der den Antrag auf Eintragung (Hinterlegung, pfandweise Beschreibung, Einreihung) stellt,“
  * Art 1 § 25 Abs 1 lit b: „derjenige, dem die Eintragung zum Vorteil gereicht und“
  * Art 1 § 25 Abs 1 lit c: „bei Eintragungen im Wege der Zwangsvollstreckung auch der Verpflichtete, soweit die Eintragungsgebühr nicht nach § 75 EO dem Gläubiger zur Last fällt.“
  * Art 1 § 25 Abs 2 Satz 1: „Ist ein nach § 38 lit. c GBG 1955 vorgemerktes Pfandrecht nachträglich gelöscht worden, weil sich in der Folge auf Grund einer rechtskräftigen Entscheidung einer Behörde herausgestellt hat, daß die der Pfandrechtseintragung zugrunde liegende Forderung von Anfang an nicht bestanden hat, so erlischt die im Abs. 1 lit. a vorgesehene Zahlungspflicht.“
  * Art 1 § 25 Abs 2 Satz 2: „Bereits entrichtete Gerichtsgebühren sind zurückzuzahlen; bei teilweiser Löschung des nach § 38 lit. c GBG 1955 vorgemerkten Pfandrechtes sind entrichtete Gerichtsgebühren verhältnismäßig zurückzuzahlen.“
  * Art 1 § 25 Abs 3 Satz 1: „Die Zahlungspflicht für die Eintragungsgebühr erlischt, wenn die Grundbuchseintragung auf Grund eines Rekurses gegen den Bewilligungsbeschluß gelöscht wird.“
  * Art 1 § 25 Abs 3 Satz 2: „Bereits entrichtete Gerichtsgebühren sind zurückzuzahlen; bei teilweiser Löschung sind entrichtete Gerichtsgebühren verhältnismäßig zurückzuzahlen.“
  * Art 1 § 25 Abs 4 Satz 1: „Eintragungen zum Erwerb des Eigentumsrechts und des Baurechts durch Körperschaften, Körperschaften öffentlichen Rechtes, Personenvereinigungen oder Vermögensmassen, die der Förderung gemeinnütziger, mildtätiger oder kirchlicher Zwecke nach Maßgabe der §§ 34 bis 44 Abs. 1, 45, 46 und 47 BAO in der jeweils geltenden Fassung dienen, sind von der Eintragungsgebühr nach der Tarifpost 9 lit. b Z 1 bis 3 befreit, wenn der die Eintragungsgrundlage bildende Erwerb unentgeltlich ist.“
  * Art 1 § 25 Abs 4 Satz 2: „Ob ein unentgeltlicher Erwerb vorliegt, ist nach den Bestimmungen des Grunderwerbsteuergesetzes 1987 zu beurteilen.“
  * Art 1 § 25 Abs 5 Satz 1: „Die Gebührenbefreiung nach Abs. 4 tritt nur ein, wenn sie eingangs der Eingabe, spätestens aber anlässlich der Vorstellung gegen einen Zahlungsauftrag unter Hinweis auf die gesetzliche Grundlage in Anspruch genommen wird und die Voraussetzungen nach §§ 34 bis 44 Abs. 1, 45, 46 und 47 BAO von den Abgabenbehörden nachweislich anerkannt worden sind.“
  * Art 1 § 25 Abs 5 Satz 2: „Auf Verlangen der Vorschreibungsbehörde haben die die Befreiung in Anspruch nehmenden Parteien die Voraussetzungen zu bescheinigen.“
  * Art 1 § 25 Abs 6: „Schreitet im Fall des § 57a Abs. 4 GBG 1955 ein Treuhänder ein, so ist für die Eintragungsgebühr auf Grund seines Antrags nur der von ihm vertretene Antragsteller zahlungspflichtig.“
* **Art. 1 § 26b GGG:**
  * Art 1 § 26b Abs 1 Satz 1: „Für die Abfragegebühr nach Tarifpost 9 lit. e sind zahlungspflichtig:“
  * Art 1 § 26b Abs 1 Z 1: „die mit dem Zugang zur Grundbuchsdatenbank beauftragten Übermittlungs- und Verrechnungsstellen, die über Auftrag der Endnutzer Abfragen nach Tarifpost 9 lit. e Z 1 bis 16 durchführen;“
  * Art 1 § 26b Abs 1 Z 2: „die Bundesrechenzentrum GmbH für im Auftrag der Körperschaften öffentlichen Rechts durchgeführte Abfragen;“
  * Art 1 § 26b Abs 1 Z 3: „bei unmittelbaren elektronischen Abfragen die abfragende Person; die Information wird erst erteilt, wenn die Gebühr entrichtet ist.“
  * Art 1 § 26b Abs 2 Satz 1: „Für die Abfragegebühr nach Tarifpost 10 Z IV sind zahlungspflichtig:“
  * Art 1 § 26b Abs 2 Z 1: „die mit dem Zugang zur Firmenbuchdatenbank beauftragten Übermittlungs- und Verrechnungsstellen, die über Auftrag der Endnutzer Abfragen nach Tarifpost 10 Z IV durchführen;“
  * Art 1 § 26b Abs 2 Z 2: „bei unmittelbaren elektronischen Abfragen die abfragende Person; die Information wird erst erteilt, wenn die Gebühr entrichtet ist.“
  * Art 1 § 26b Abs 3: „Der Anspruch des Bundes auf die Gebühr wird mit der Abfrage begründet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 25 17 (VwGH).
* **VwGH Ro 2022/16/0016** und **Ro 2018/16/0015**: Eine spätere Förderung lässt die entstandene Gebühr nicht erlöschen (zur Wohnbauförderungsbefreiung).
* **VwGH Ro 2020/16/0012**: § 25 Abs 1 erfasst auch amtswegige Eintragungen über den Vorteil.

## Spannungen

### Löschung der Eintragung auf Rekurs: die Gebühr erlischt, obwohl sonst der spätere Wegfall der Grundlage nichts ändert
**Art:** Einschränkung

**Wortlaut:** § 25 Abs 3 GGG „Die Zahlungspflicht für die Eintragungsgebühr erlischt, wenn die Grundbuchseintragung auf Grund eines Rekurses gegen den Bewilligungsbeschluß gelöscht wird.“ (NOR40279823)

**Rechtsprechung:** VwGH Ra 2025/16/0073, 20. 4. 2026: »Hätte die Grundbuchseintragung nicht bewilligt werden dürfen oder fällt die Grundlage für die Eintragung auch mit Wirkung ex tunc weg, dann ändert dies nichts an dem bereits entstandenen Gebührenanspruch.«

**Modell:** § 25 Abs 3 ist die engere Sonderregel und führt zur Rückzahlung (`loeschungAufRekurs`), für andere Fälle des Wegfalls sagt das Modell nichts (`ggg25_loeschung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 25 Abs 4 nennt „Körperschaften öffentlichen Rechtes“ erst seit dem 30. Juli 2026; ob sie vorher als „Körperschaften“ befreit waren, ist offen (`ggg25_befreiung`).

## Befunde

* **Schreitet ein Treuhänder ein, schuldet die Eintragungsgebühr nur die vertretene Person** (`ggg25_schuldner`).
* **Die Abfragegebühr über eine beauftragte Stelle gibt es im Grundbuch nur für TP 9 lit e Z 1 bis 16** (`ggg26b_abfragen`).

**Annahmen:** Ob eine Löschung aus den genannten Gründen erfolgt, die Anerkennung der Gemeinnützigkeit, die Unentgeltlichkeit und der Weg der Abfrage sind Eingaben. Beträge in Cent.

## Nicht modelliert

* § 25 Abs 5 Satz 2, die Höhe nach TP 9 und 10, § 26 (im Modul `Eintragungsgebuehr`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26b GGG | `ggg25_loeschung`, `ggg26b_abfragen`

namespace AustrianLawLean.GGG.Grundbuch

open AustrianLawLean.Grundlagen (Datum)

/-- § 25 Abs 1 bis 3, 5 und 6 idF BGBl. I Nr. 61/2022 (Fassung bis 29. Juli 2026 gleich außer Abs 4). -/
def lesestand : Datum := ⟨2022, 5, 1⟩
/-- § 25 Abs 4 nennt seit dem 30. Juli 2026 auch „Körperschaften öffentlichen Rechtes“. -/
def koerAb : Datum := ⟨2026, 7, 30⟩
/-- § 26b idF BGBl. I Nr. 186/2022, seit dem 1. Dezember 2022. -/
def lesestand26b : Datum := ⟨2022, 12, 1⟩

inductive Person25 where
  | antragsteller
  | vorteilsnehmer
  | verpflichteter
  | gesicherterGlaeubiger
  | treuhaenderVertreter
  | treuhaender
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 6: Wer die Eintragungsgebühr schuldet. `c`: Verpflichteter bei Zwangsvollstreckung, außer die Gebühr fällt nach
    § 75 EO dem Gläubiger zur Last (`nach75EODemGlaeubiger`). Schreitet ein Treuhänder nach § 57a Abs 4 GBG ein, schuldet nur
    der vertretene Antragsteller (Abs 6). `none`: vor der gelesenen Fassung.
    @key 10002667/art1p25/abs1/satz1
    @key 10002667/art1p25/abs1/lita
    @key 10002667/art1p25/abs1/litb
    @key 10002667/art1p25/abs1/litc
    @key 10002667/art1p25/abs6 -/
def schuldner25 (zwangsvollstreckung nach75EODemGlaeubiger treuhaender57a : Bool) (tag : Datum) : Option (List Person25) :=
  if Datum.lt tag lesestand then none
  else if treuhaender57a then some [.treuhaenderVertreter]
  else some ([.antragsteller, .vorteilsnehmer] ++
    (if zwangsvollstreckung && !nach75EODemGlaeubiger then [.verpflichteter] else []))

inductive Rueckerstattung where
  | ganz
  | anteilig
  | keine
  deriving DecidableEq, Repr

structure Loeschungsfolge where
  zahlungspflichtErlischt : Bool
  rueckerstattung : Rueckerstattung
  deriving DecidableEq, Repr

/-- § 25 Abs 2: Ein nach § 38 lit c GBG vorgemerktes Pfandrecht wird gelöscht, weil sich aufgrund rechtskräftiger Entscheidung
    herausstellt, dass die Forderung von Anfang an nicht bestand: Die Pflicht nach Abs 1 lit a erlischt, Gezahltes ist
    zurückzuzahlen, bei Teillöschung verhältnismäßig. `none`: Tatbestand nicht erfüllt, dann sagt Abs 2 nichts.
    @key 10002667/art1p25/abs2/satz1
    @key 10002667/art1p25/abs2/satz2 -/
def loeschungVormerkung (vorgemerktNach38c geloescht nieBestanden teilweise : Bool) (tag : Datum) : Option Loeschungsfolge :=
  if Datum.lt tag lesestand then none
  else if vorgemerktNach38c && geloescht && nieBestanden then
    some ⟨true, if teilweise then .anteilig else .ganz⟩
  else none

/-- § 25 Abs 3: Wird die Eintragung aufgrund eines Rekurses gegen den Bewilligungsbeschluss gelöscht, erlischt die Zahlungspflicht;
    Gezahltes ist zurückzuzahlen, bei Teillöschung verhältnismäßig.
    @key 10002667/art1p25/abs3/satz1
    @key 10002667/art1p25/abs3/satz2 -/
def loeschungAufRekurs (aufRekursGegenBewilligung teilweise : Bool) (tag : Datum) : Option Loeschungsfolge :=
  if Datum.lt tag lesestand then none
  else if aufRekursGegenBewilligung then some ⟨true, if teilweise then .anteilig else .ganz⟩ else none

/-- Der verhältnismäßig zurückzuzahlende Betrag: Anteil des gelöschten Teils. `none` bei nicht aufgehender Teilung. -/
def anteilZurueck (entrichtet geloeschtZaehler nenner : Nat) : Option Nat :=
  if nenner = 0 ∨ nenner < geloeschtZaehler then none
  else if entrichtet * geloeschtZaehler % nenner = 0 then some (entrichtet * geloeschtZaehler / nenner) else none

inductive Traeger where
  | koerperschaft
  | koerperschaftOeffentlichenRechtes
  | personenvereinigungOderVermoegensmasse
  | andere
  deriving DecidableEq, Repr

inductive Befreiung25 where
  | befreit
  | nichtBefreit
  | offen
  deriving DecidableEq, Repr

structure Gemeinnuetzig where
  traeger : Traeger
  /-- Dient gemeinnützigen, mildtätigen oder kirchlichen Zwecken nach §§ 34 bis 47 BAO und ist von den Abgabenbehörden nachweislich
      anerkannt. -/
  anerkannt : Bool
  /-- Erwerb des Eigentums- oder Baurechts. -/
  eigentumOderBaurecht : Bool
  /-- Unentgeltlich nach dem GrEStG 1987. -/
  unentgeltlich : Bool
  /-- Eingangs der Eingabe oder spätestens in der Vorstellung, mit Grundlage, in Anspruch genommen. -/
  rechtzeitigBeansprucht : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 4 und 5: Befreiung von der Eintragungsgebühr nach TP 9 lit b Z 1 bis 3 für unentgeltliche Erwerbe gemeinnütziger
    Träger, „nur“ bei Inanspruchnahme (Abs 5) und Anerkennung. Körperschaften öffentlichen Rechts werden erst seit dem
    30. Juli 2026 genannt; davor `offen` (ob „Körperschaften“ sie schon erfasste, ist nicht gelesen).
    @key 10002667/art1p25/abs4/satz1
    @key 10002667/art1p25/abs4/satz2
    @key 10002667/art1p25/abs5/satz1
    @nicht-modelliert 10002667/art1p25/abs5/satz2: Bescheinigungspflicht auf Verlangen der Behörde, Verfahrenshandlung ohne eigene Rechtsfolge im Satz -/
def befreitVonEintragungsgebuehr (g : Gemeinnuetzig) (tag : Datum) : Befreiung25 :=
  if Datum.lt tag lesestand then .offen
  else if g.traeger = .andere then .nichtBefreit
  else if !(g.anerkannt && g.eigentumOderBaurecht && g.unentgeltlich && g.rechtzeitigBeansprucht) then .nichtBefreit
  else if g.traeger = .koerperschaftOeffentlichenRechtes ∧ Datum.lt tag koerAb then .offen
  else .befreit

/-! ## § 26b: Abfragegebühren -/

inductive Datenbank where
  /-- Grundbuch, `ziffer` ist die Ziffer der TP 9 lit e. -/
  | grundbuchTP9e (ziffer : Nat)
  | firmenbuchTP10IV
  deriving DecidableEq, Repr

inductive Abfrageweg where
  /-- Über eine beauftragte Übermittlungs- und Verrechnungsstelle für Endnutzer. -/
  | uebermittlungsstelle
  /-- Im Auftrag einer Körperschaft öffentlichen Rechts durch die BRZ (nur Grundbuch). -/
  | brzFuerKoerperschaft
  /-- Unmittelbar elektronisch. -/
  | unmittelbar
  deriving DecidableEq, Repr

inductive Schuldner26b where
  | uebermittlungsstelle
  | bundesrechenzentrum
  | abfragendePerson
  deriving DecidableEq, Repr

/-- § 26b Abs 1 und 2: Wer die Abfragegebühr schuldet. Die Übermittlungs- und Verrechnungsstellen zahlen beim Grundbuch nur für
    Abfragen „nach Tarifpost 9 lit. e Z 1 bis 16“. `none`: eine andere Ziffer (Z 17), die BRZ-Regel gibt es beim Firmenbuch nicht,
    oder vor der gelesenen Fassung.
    @key 10002667/art1p26b/abs1/satz1
    @key 10002667/art1p26b/abs1/z1
    @key 10002667/art1p26b/abs1/z2
    @key 10002667/art1p26b/abs1/z3
    @key 10002667/art1p26b/abs2/satz1
    @key 10002667/art1p26b/abs2/z1
    @key 10002667/art1p26b/abs2/z2 -/
def schuldner26b (d : Datenbank) (w : Abfrageweg) (tag : Datum) : Option Schuldner26b :=
  if Datum.lt tag lesestand26b then none
  else match d, w with
    | .grundbuchTP9e z, .uebermittlungsstelle => if 1 ≤ z ∧ z ≤ 16 then some .uebermittlungsstelle else none
    | .firmenbuchTP10IV, .uebermittlungsstelle => some .uebermittlungsstelle
    | .grundbuchTP9e _, .brzFuerKoerperschaft => some .bundesrechenzentrum
    | .firmenbuchTP10IV, .brzFuerKoerperschaft => none
    | _, .unmittelbar => some .abfragendePerson

/-- § 26b Abs 1 Z 3 und Abs 2 Z 2: Bei unmittelbarer Abfrage wird die Information erst erteilt, wenn die Gebühr entrichtet ist. Für
    andere Wege sagt das Gesetz dies nicht (`none`). -/
def informationErteilbar (w : Abfrageweg) (entrichtet : Bool) : Option Bool :=
  match w with
  | .unmittelbar => some entrichtet
  | _ => none

/-- § 26b Abs 3: Der Anspruch entsteht mit der Abfrage.
    @key 10002667/art1p26b/abs3 -/
def anspruchMitAbfrage (abfrageAm : Option Datum) : Option Datum :=
  AustrianLawLean.GGG.Gebuehrenpflicht.anspruchEntsteht .abfrage
    { AustrianLawLean.GGG.Gebuehrenpflicht.keine with abfrageTag := abfrageAm }

/-! ## Sätze -/

theorem ggg25_schuldner :
    schuldner25 false false false ⟨2026, 1, 2⟩ = some [.antragsteller, .vorteilsnehmer] ∧
      schuldner25 true false false ⟨2026, 1, 2⟩ = some [.antragsteller, .vorteilsnehmer, .verpflichteter] ∧
      schuldner25 true true false ⟨2026, 1, 2⟩ = some [.antragsteller, .vorteilsnehmer] ∧
      schuldner25 true false true ⟨2026, 1, 2⟩ = some [.treuhaenderVertreter] ∧
      schuldner25 false false false ⟨2022, 4, 30⟩ = none := by decide

theorem ggg25_loeschung :
    loeschungVormerkung true true true false ⟨2026, 1, 2⟩ = some ⟨true, .ganz⟩ ∧
      loeschungVormerkung true true true true ⟨2026, 1, 2⟩ = some ⟨true, .anteilig⟩ ∧
      loeschungVormerkung false true true false ⟨2026, 1, 2⟩ = none ∧ loeschungVormerkung true false true false ⟨2026, 1, 2⟩ = none ∧
      loeschungVormerkung true true false false ⟨2026, 1, 2⟩ = none ∧
      loeschungAufRekurs true false ⟨2026, 1, 2⟩ = some ⟨true, .ganz⟩ ∧ loeschungAufRekurs true true ⟨2026, 1, 2⟩ = some ⟨true, .anteilig⟩ ∧
      loeschungAufRekurs false false ⟨2026, 1, 2⟩ = none ∧
      anteilZurueck 1200 1 2 = some 600 ∧ anteilZurueck 1201 1 2 = none ∧ anteilZurueck 1200 3 2 = none ∧ anteilZurueck 1200 0 0 = none := by decide

private def g (t : Traeger) (a e u r : Bool) : Gemeinnuetzig := ⟨t, a, e, u, r⟩

theorem ggg25_befreiung :
    befreitVonEintragungsgebuehr (g .koerperschaft true true true true) ⟨2026, 1, 2⟩ = .befreit ∧
      befreitVonEintragungsgebuehr (g .personenvereinigungOderVermoegensmasse true true true true) ⟨2026, 1, 2⟩ = .befreit ∧
      befreitVonEintragungsgebuehr (g .koerperschaftOeffentlichenRechtes true true true true) ⟨2026, 7, 29⟩ = .offen ∧
      befreitVonEintragungsgebuehr (g .koerperschaftOeffentlichenRechtes true true true true) ⟨2026, 7, 30⟩ = .befreit ∧
      befreitVonEintragungsgebuehr (g .andere true true true true) ⟨2026, 8, 1⟩ = .nichtBefreit ∧
      befreitVonEintragungsgebuehr (g .koerperschaft false true true true) ⟨2026, 8, 1⟩ = .nichtBefreit ∧
      befreitVonEintragungsgebuehr (g .koerperschaft true false true true) ⟨2026, 8, 1⟩ = .nichtBefreit ∧
      befreitVonEintragungsgebuehr (g .koerperschaft true true false true) ⟨2026, 8, 1⟩ = .nichtBefreit ∧
      befreitVonEintragungsgebuehr (g .koerperschaft true true true false) ⟨2026, 8, 1⟩ = .nichtBefreit := by decide

theorem ggg26b_abfragen :
    schuldner26b (.grundbuchTP9e 1) .uebermittlungsstelle ⟨2026, 1, 2⟩ = some .uebermittlungsstelle ∧
      schuldner26b (.grundbuchTP9e 16) .uebermittlungsstelle ⟨2026, 1, 2⟩ = some .uebermittlungsstelle ∧
      schuldner26b (.grundbuchTP9e 17) .uebermittlungsstelle ⟨2026, 1, 2⟩ = none ∧
      schuldner26b (.grundbuchTP9e 0) .uebermittlungsstelle ⟨2026, 1, 2⟩ = none ∧
      schuldner26b .firmenbuchTP10IV .uebermittlungsstelle ⟨2026, 1, 2⟩ = some .uebermittlungsstelle ∧
      schuldner26b (.grundbuchTP9e 17) .brzFuerKoerperschaft ⟨2026, 1, 2⟩ = some .bundesrechenzentrum ∧
      schuldner26b .firmenbuchTP10IV .brzFuerKoerperschaft ⟨2026, 1, 2⟩ = none ∧
      schuldner26b .firmenbuchTP10IV .unmittelbar ⟨2026, 1, 2⟩ = some .abfragendePerson ∧
      schuldner26b (.grundbuchTP9e 17) .unmittelbar ⟨2022, 11, 30⟩ = none ∧
      informationErteilbar .unmittelbar false = some false ∧ informationErteilbar .unmittelbar true = some true ∧
      informationErteilbar .uebermittlungsstelle false = none ∧
      anspruchMitAbfrage (some ⟨2026, 12, 1⟩) = some ⟨2026, 12, 1⟩ ∧ anspruchMitAbfrage none = none := by decide

/-- Stichtage 1. Mai 2022 (§ 25) und 1. Dezember 2022 (§ 26b); der Anteil bei voller und bei teilweiser Löschung. -/
theorem ggg25_stichtage :
    schuldner25 false false false ⟨2022, 5, 1⟩ = some [.antragsteller, .vorteilsnehmer] ∧
      loeschungVormerkung true true true false ⟨2022, 5, 1⟩ = some ⟨true, .ganz⟩ ∧
      loeschungAufRekurs true false ⟨2022, 5, 1⟩ = some ⟨true, .ganz⟩ ∧
      befreitVonEintragungsgebuehr (g .koerperschaft true true true true) ⟨2022, 5, 1⟩ = .befreit ∧
      schuldner26b (.grundbuchTP9e 17) .unmittelbar ⟨2022, 12, 1⟩ = some .abfragendePerson ∧
      anteilZurueck 1200 1 1 = some 1200 ∧ anteilZurueck 10 2 4 = some 5 := by decide

end AustrianLawLean.GGG.Grundbuch
