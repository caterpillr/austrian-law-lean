import AustrianLawLean.AVG.Fristen
import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorladung, Erledigungen und Bescheid (§§ 91 bis 96 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`):
§ 91 (`NOR40246287`), § 92 (`NOR12043865`), § 93 (`NOR12043866`), § 93a (`NOR40146295`), § 94 (`NOR12043867`),
§ 95 (`NOR40217476`), § 96 (`NOR40218802`).

Zitate:
* **§ 91 Abs 2 BAO:** „In der Vorladung ist außer Ort und Zeit der Amtshandlung auch anzugeben, was den Gegenstand der Amtshandlung bildet, in welcher Eigenschaft der Vorgeladene vor der Abgabenbehörde erscheinen soll (Abgabepflichtiger, Zeuge, Sachverständiger und so weiter) und welche Behelfe und Beweismittel mitzubringen sind.“ „In der Vorladung ist ferner bekanntzugeben, ob der Vorgeladene persönlich zu erscheinen hat oder ob die Entsendung eines Vertreters genügt und welche Folgen an ein Ausbleiben geknüpft sind.“ „In der Vorladung von Zeugen ist weiters auf die gesetzlichen Bestimmungen über Zeugengebühren (§ 176) hinzuweisen“.
* **§ 91 Abs 3 und 4 BAO:** „Wer nicht durch Krankheit, Gebrechlichkeit oder sonstige begründete Hindernisse vom Erscheinen abgehalten ist, hat die Verpflichtung, der Vorladung Folge zu leisten und kann zur Erfüllung dieser Pflicht durch Zwangsstrafen verhalten werden.“ „Die Verhängung dieser Zwangsstrafen ist nur zulässig, wenn sie in der Vorladung angedroht und die Vorladung zu eigenen Handen zugestellt war.“ „Gegen die Vorladung ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 111 Abs 4 BAO** (`NOR40263544`): „Gegen die Androhung einer Zwangsstrafe ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 92 BAO:** „Erledigungen einer Abgabenbehörde sind als Bescheide zu erlassen, wenn sie für einzelne Personen“ „Rechte oder Pflichten begründen, abändern oder aufheben, oder“ „abgabenrechtlich bedeutsame Tatsachen feststellen, oder“ „über das Bestehen oder Nichtbestehen eines Rechtsverhältnisses absprechen.“ „Bescheide bedürfen der Schriftform, wenn nicht die Abgabenvorschriften die mündliche Form vorschreiben oder gestatten.“
* **§ 93 Abs 1 bis 3 BAO:** „Für schriftliche Bescheide gelten außer den ihren Inhalt betreffenden besonderen Vorschriften die Bestimmungen der Abs. 2 bis 6, wenn nicht nach gesetzlicher Anordnung die öffentliche Bekanntmachung oder die Auflegung von Listen genügt.“ „Jeder Bescheid ist ausdrücklich als solcher zu bezeichnen, er hat den Spruch zu enthalten und in diesem die Person (Personenvereinigung, Personengemeinschaft) zu nennen, an die er ergeht.“ „eine Begründung, wenn ihm ein Anbringen (§ 85 Abs. 1 oder 3) zugrunde liegt, dem nicht vollinhaltlich Rechnung getragen wird, oder wenn er von Amts wegen erlassen wird;“ „eine Belehrung, ob ein Rechtsmittel zulässig ist, innerhalb welcher Frist und bei welcher Behörde das Rechtsmittel einzubringen ist, ferner, daß das Rechtsmittel begründet werden muß und daß ihm eine aufschiebende Wirkung nicht zukommt (§ 254).“
* **§ 93 Abs 4 BAO:** „Enthält der Bescheid keine Rechtsmittelbelehrung oder keine Angabe über die Rechtsmittelfrist oder erklärt er zu Unrecht ein Rechtsmittel für unzulässig, so wird die Rechtsmittelfrist nicht in Lauf gesetzt.“
* **§ 93 Abs 5 BAO:** „Ist in dem Bescheid eine kürzere oder längere als die gesetzliche Frist angegeben, so gilt das innerhalb der gesetzlichen oder der angegebenen längeren Frist eingebrachte Rechtsmittel als rechtzeitig erhoben.“
* **§ 93 Abs 6 BAO:** „Enthält der Bescheid keine oder eine unrichtige Angabe über die Abgabenbehörde, bei welcher das Rechtsmittel einzubringen ist, so ist das Rechtsmittel richtig eingebracht, wenn es bei der Abgabenbehörde, die den Bescheid ausgefertigt hat, oder bei der angegebenen Abgabenbehörde eingebracht wurde.“
* **§ 93a BAO:** „Die für Bescheide geltenden Bestimmungen (insbesondere die §§ 198 Abs. 2, 200 Abs. 2, 210, 295, 295a, 303) sind, soweit nicht anderes angeordnet ist, sinngemäß auf Erkenntnisse und Beschlüsse der Verwaltungsgerichte sowie auf in der Sache selbst ergangene Entscheidungen des Verwaltungsgerichtshofs anzuwenden.“ „Maßnahmen gemäß den §§ 200 Abs. 2, 294, 295, 295a und 303 obliegen auch dann der Abgabenbehörde, wenn sie solche Erkenntnisse, Beschlüsse oder Entscheidungen betreffen.“
* **§ 94 BAO:** „Verfügungen, die nur das Verfahren betreffen, können schriftlich oder mündlich erlassen werden.“
* **§ 95 BAO:** „Sonstige Erledigungen einer Abgabenbehörde können mündlich ergehen, soweit nicht die Partei eine schriftliche Erledigung verlangt.“ „Der Inhalt mündlicher Erledigungen – mit Ausnahme solcher des Zollamtes Österreich im Reiseverkehr und kleinen Grenzverkehr – ist in Aktenvermerken festzuhalten.“
* **§ 96 Abs 1 BAO:** „Alle schriftlichen Ausfertigungen der Abgabenbehörden müssen die Bezeichnung der Behörde enthalten sowie mit Datum und mit der Unterschrift dessen versehen sein, der die Erledigung genehmigt hat.“ „An die Stelle der Unterschrift des Genehmigenden kann, soweit nicht in Abgabenvorschriften die eigenhändige Unterfertigung angeordnet ist, die Beglaubigung treten“.
* **§ 96 Abs 2 BAO:** „Ausfertigungen, die mittels automationsunterstützter Datenverarbeitung erstellt werden, wozu jedenfalls auch Ausfertigungen in Form von mit einer Amtssignatur gemäß § 19 E-Government-Gesetz versehenen elektronischen Dokumenten zählen, bedürfen weder einer Unterschrift noch einer Beglaubigung und gelten, wenn sie weder eine Unterschrift noch eine Beglaubigung aufweisen, als durch den Leiter der auf der Ausfertigung bezeichneten Abgabenbehörde genehmigt.“ „Ausfertigungen in Form von Ausdrucken von mit einer Amtssignatur versehenen elektronischen Dokumenten oder von Kopien solcher Ausdrucke brauchen keine weiteren Voraussetzungen erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt über die RIS-API (Vwgh, Norm `BAO §93 Abs2`, `BAO §93 Abs4`, `BAO §96`) am 26. Dezember 2026; bei §93 Abs 4 wurden
zehn der 16 Treffer gelesen, sonst jeweils die ersten zehn. Zu §§ 91, 92, 94, 95 und 93a wurde nichts eigens abgefragt
(die Abfrage zu `BAO §92` lieferte keine Treffer im Zwischenspeicher).

* VwGH Ra 2023/15/0040 (ECLI:AT:VWGH:2024:RA2023150040.L02): »Die Mindestanforderungen an einen Bescheid bestehen darin, dass eine an eine bestimmte Person gerichtete Erledigung die Bezeichnung der Behörde, den Spruch und die Unterschrift bzw. Beglaubigung enthält«.
* VwGH 2004/17/0179 (ECLI:AT:VWGH:2005:2004170179.X02): Zur burgenländischen Abgabenordnung: »ist die Rechtsmittelbelehrung kein essentielles Bescheidmerkmal, dessen Fehlen das Zustandekommen eines Bescheides im Rechtssinn hindern würde«.
* VwGH 97/17/0401 (ECLI:AT:VWGH:1998:1997170401.X02): »Allerdings wurde mangels einer Rechtsmittelbelehrung die Rechtsmittelfrist nicht in Lauf gesetzt.«
* VwGH 91/13/0132 (ECLI:AT:VWGH:1991:1991130132.X02): »Damit ist auch nach Ablauf der gesetzlichen Rechtsmittelfrist die Einbringung eines Rechtsmittels an die Berufungsbehörde zulässig.«
* VwGH 1663/65 (ECLI:AT:VWGH:1966:1965001663.X01): »Das Fehlen einer Rechtsmittelbelehrung ist für den Bescheidcharakter einer Erledigung unerheblich.«
* VwGH 2210/79 (ECLI:AT:VWGH:1980:1979002210.X01): »Enthält der Bescheid zu Unrecht eine positive Rechtsmittelbelehrung, so wird dadurch keine (im Gesetz nicht vorgesehene) Berechtigung zur Erhebung eines Rechtsmittels geschaffen«.
* VwGH Ra 2025/15/0002 (ECLI:AT:VWGH:2025:RA2025150002.L08): »Eine telefonische Mitteilung stellt keinen für eine Bescheiderlassung hinreichenden Formalakt dar«.
* VwGH Ra 2026/13/0036 (ECLI:AT:VWGH:2026:RA2026130036.L03): »auch das Vorliegen einer überprüfbaren Amtssignatur ist für ihre Wirksamkeit keine Voraussetzung«.
* VwGH Ra 2024/13/0081 (ECLI:AT:VWGH:2025:RA2024130081.L08): »die sinngemäße Anwendbarkeit des § 96 BAO sollte gänzlich entfallen« (für Erkenntnisse und Beschlüsse der Verwaltungsgerichte; § 280 BAO regelt sie abschließend).

## Befunde

* **Fehlt die Rechtsmittelbelehrung, bleibt es ein Bescheid, aber die Rechtsmittelfrist beginnt nicht zu laufen (`bao_rmb_fehlt_frist`, `bao_bescheid_ohne_belehrung`).**
* **Nennt der Bescheid eine falsche Frist, zählt immer die längere (`bao_laengere_frist_zaehlt`).**

## Annahmen und Lesarten

* Was fehlen darf, ohne dass es ein Bescheid ist, ergibt sich aus der Rechtsprechung: Behörde, Spruch, Adressat und Unterschrift
  oder Beglaubigung (soweit nicht entbehrlich). Ob das Wort ‚Bescheid‘ fehlen darf, ist nicht modelliert.
* Ob jemand ‚durch begründete Hindernisse‘ abgehalten ist, ist eine Wertung.
* Die gesetzliche und die angegebene Frist gehen als Tag ihres Endes ein. Ob eine dieser Fristen 2020 durch § 323c BAO
  unterbrochen war, rechnet dieses Modul nicht; der Tag ist Eingabe.

## Nicht modelliert

@nicht-modelliert p91/abs1/satz1: Befugnis, Personen vorzuladen, deren Erscheinen nötig ist (Ermessen, keine Folge)
@nicht-modelliert p91/abs1/satz2: Angebot der Übertragung nach § 48j statt des Erscheinens (Ermessen)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 92, 93, 93a, 94, 95, 96 BAO (Vorladung, Bescheidpflicht, Bescheidinhalt, Rechtsmittelbelehrung und Frist, mündliche Erledigungen, Unterschrift) | `bao_rmb_fehlt_frist`, `bao_laengere_frist_zaehlt`, `bao_bescheid_ohne_belehrung`, `bao_automatisiert_ohne_unterschrift`

namespace AustrianLawLean.BAO.Bescheid91

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## Vorladung (§ 91) -/

/-- Was eine Vorladung nach § 91 Abs 2 angibt. -/
structure Vorladung where
  ortUndZeit : Bool
  gegenstand : Bool
  eigenschaft : Bool
  behelfe : Bool
  persoenlichOderVertreter : Bool
  folgenDesAusbleibens : Bool
  /-- Hinweis auf die Zeugengebühren (§ 176). -/
  zeugengebuehren : Bool
  deriving DecidableEq, Repr

/-- § 91 Abs 2: Ist die Vorladung vollständig? Bei Zeugen (und gebührenberechtigten Auskunftspersonen) kommt der Hinweis auf die
    Gebühren dazu.
    @key 10003940/p91/abs2/satz1
    @key 10003940/p91/abs2/satz2
    @key 10003940/p91/abs2/satz3 -/
def vorladungVollstaendig (zeugeOderGebuehrenberechtigt : Bool) (v : Vorladung) : Bool :=
  v.ortUndZeit && v.gegenstand && v.eigenschaft && v.behelfe && v.persoenlichOderVertreter && v.folgenDesAusbleibens &&
    (!zeugeOderGebuehrenberechtigt || v.zeugengebuehren)

/-- § 91 Abs 3 Satz 1: Muss der Vorladung Folge geleistet werden? Außer bei Krankheit, Gebrechlichkeit oder sonst begründetem
    Hindernis (Wertung).
    @key 10003940/p91/abs3/satz1 -/
def verpflichtetZuFolgen (verhindert : Wertung) : Wertung := Wertung.nicht verhindert

/-- Verfahrensschritte, zu deren Anfechtbarkeit der Text etwas sagt. -/
inductive Schritt where
  | vorladung
  /-- Androhung einer Zwangsstrafe (§ 111 Abs 4). -/
  | zwangsstrafenAndrohung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 91 Abs 4, § 111 Abs 4: Ist der Schritt abgesondert anfechtbar? Für die Vorladung und die Androhung einer Zwangsstrafe
    nein; sonst sagt keiner der Sätze etwas.
    @key 10003940/p91/abs4
    @key 10003940/p111/abs4 -/
def abgesondertAnfechtbar : Schritt → Option Bool
  | .vorladung | .zwangsstrafenAndrohung => some false
  | .sonstiges => none

theorem bao_vorladung_beispiele :
    vorladungVollstaendig false ⟨true, true, true, true, true, true, false⟩ = true ∧
    vorladungVollstaendig true ⟨true, true, true, true, true, true, false⟩ = false ∧
    vorladungVollstaendig true ⟨true, true, true, true, true, true, true⟩ = true ∧
    vorladungVollstaendig false ⟨false, true, true, true, true, true, true⟩ = false ∧
    vorladungVollstaendig false ⟨true, false, true, true, true, true, true⟩ = false ∧
    vorladungVollstaendig false ⟨true, true, false, true, true, true, true⟩ = false ∧
    vorladungVollstaendig false ⟨true, true, true, false, true, true, true⟩ = false ∧
    vorladungVollstaendig false ⟨true, true, true, true, false, true, true⟩ = false ∧
    vorladungVollstaendig false ⟨true, true, true, true, true, false, true⟩ = false ∧
    verpflichtetZuFolgen .ja = .nein ∧ verpflichtetZuFolgen .nein = .ja ∧ verpflichtetZuFolgen .offen = .offen ∧
    abgesondertAnfechtbar .vorladung = some false ∧
    abgesondertAnfechtbar .zwangsstrafenAndrohung = some false ∧ abgesondertAnfechtbar .sonstiges = none := by
  decide

/-- § 91 Abs 3: Zwangsstrafe wegen Ausbleibens, gerechnet in `FinStrG.Zeugen.zwangsstrafe`: nur bei Verpflichtung, Androhung in
    der Vorladung und Zustellung zu eigenen Handen. Eine Androhung ohne Betrag und ein höherer als der angedrohte Betrag bleiben
    offen (VwGH 90/09/0181).
    @key 10003940/p91/abs3/satz2 -/
theorem bao_zwangsstrafe_ausbleiben :
    let z := AustrianLawLean.FinStrG.Zeugen.zwangsstrafe
    z .nein (.mitBetrag 500) true 500 = .ja ∧ z .ja (.mitBetrag 500) true 500 = .nein ∧ z .nein .keine true 500 = .nein ∧
    z .nein (.mitBetrag 500) false 500 = .nein ∧ z .nein .ohneBetrag true 500 = .offen := by
  decide

/-! ## Wann ein Bescheid zu ergehen hat (§ 92) -/

/-- § 92 Abs 1: Ist die Erledigung als Bescheid zu erlassen? Ja, wenn sie für einzelne Personen Rechte oder Pflichten gestaltet,
    Tatsachen feststellt oder über ein Rechtsverhältnis abspricht. Sonst sagt der Satz nichts.
    @key 10003940/p92/abs1/satz1
    @key 10003940/p92/abs1/lita
    @key 10003940/p92/abs1/litb
    @key 10003940/p92/abs1/litc -/
def bescheidPflicht (fuerEinzelne gestaltet stelltFest sprichtAb : Bool) : Option Bool :=
  if fuerEinzelne && (gestaltet || stelltFest || sprichtAb) then some true else none

/-- § 92 Abs 2: Braucht der Bescheid die Schriftform? Außer die Abgabenvorschriften schreiben die mündliche Form vor oder
    gestatten sie.
    @key 10003940/p92/abs2 -/
def schriftformNoetig (muendlichVorgeschriebenOderGestattet : Bool) : Bool := !muendlichVorgeschriebenOderGestattet

theorem bao_bescheidpflicht_beispiele :
    bescheidPflicht true true false false = some true ∧ bescheidPflicht true false true false = some true ∧
    bescheidPflicht true false false true = some true ∧ bescheidPflicht true false false false = none ∧
    bescheidPflicht false true true true = none ∧ schriftformNoetig false = true ∧ schriftformNoetig true = false := by
  decide

/-! ## Inhalt des Bescheids (§ 93 Abs 1 bis 3) -/

/-- § 93 Abs 1: Gelten die Abs 2 bis 6? Für schriftliche Bescheide, außer die öffentliche Bekanntmachung oder Listen genügen.
    @key 10003940/p93/abs1 -/
def formvorschriftenGelten (schriftlich bekanntmachungGenuegt : Bool) : Bool := schriftlich && !bekanntmachungGenuegt

/-- Die Rechtsmittelbelehrung nach § 93 Abs 3 lit b. -/
structure Belehrung where
  zulaessigkeit : Bool
  frist : Bool
  behoerde : Bool
  begruendungspflicht : Bool
  keineAufschiebendeWirkung : Bool
  deriving DecidableEq, Repr

/-- Die Belehrung ist vollständig. -/
def Belehrung.vollstaendig (b : Belehrung) : Bool :=
  b.zulaessigkeit && b.frist && b.behoerde && b.begruendungspflicht && b.keineAufschiebendeWirkung

/-- Inhalt eines schriftlichen Bescheids. -/
structure Bescheid where
  behoerde : Bool
  bezeichnetAlsBescheid : Bool
  spruch : Bool
  adressatGenannt : Bool
  /-- Unterschrift oder Beglaubigung, oder sie ist entbehrlich (§ 96 Abs 2). -/
  unterfertigt : Bool
  begruendung : Bool
  belehrung : Option Belehrung
  deriving DecidableEq, Repr

/-- § 93 Abs 3 lit a: Ist eine Begründung nötig? Bei Anbringen, denen nicht voll stattgegeben wird, und bei Bescheiden von Amts
    wegen.
    @key 10003940/p93/abs3/lita -/
def begruendungNoetig (aufAnbringen vollStattgegeben vonAmtsWegen : Bool) : Bool :=
  (aufAnbringen && !vollStattgegeben) || vonAmtsWegen

/-- § 93 Abs 2 und 3: Hat der Bescheid alles, was er enthalten muss? Bezeichnung, Spruch mit Adressat, nötigenfalls Begründung
    und die vollständige Rechtsmittelbelehrung.
    @key 10003940/p93/abs2
    @key 10003940/p93/abs3/satz1
    @key 10003940/p93/abs3/litb -/
def inhaltVollstaendig (begruendungErforderlich : Bool) (b : Bescheid) : Bool :=
  b.bezeichnetAlsBescheid && b.spruch && b.adressatGenannt && (!begruendungErforderlich || b.begruendung) &&
    (match b.belehrung with | some r => r.vollstaendig | none => false)

/-- Mindestanforderungen, ohne die kein Bescheid vorliegt (VwGH Ra 2023/15/0040): Behörde, Spruch, Adressat, Unterschrift oder
    Beglaubigung. Die Rechtsmittelbelehrung gehört nicht dazu (VwGH 1663/65). -/
def istBescheid (b : Bescheid) : Bool := b.behoerde && b.spruch && b.adressatGenannt && b.unterfertigt

/-- Ein fehlerfreier Bescheid. -/
def musterBescheid : Bescheid := ⟨true, true, true, true, true, true, some ⟨true, true, true, true, true⟩⟩

theorem bao_bescheidinhalt_beispiele :
    formvorschriftenGelten true false = true ∧ formvorschriftenGelten true true = false ∧
    formvorschriftenGelten false false = false ∧
    begruendungNoetig true false false = true ∧ begruendungNoetig true true false = false ∧
    begruendungNoetig false false true = true ∧ begruendungNoetig false false false = false ∧
    inhaltVollstaendig true musterBescheid = true ∧
    inhaltVollstaendig true { musterBescheid with begruendung := false } = false ∧
    inhaltVollstaendig false { musterBescheid with begruendung := false } = true ∧
    inhaltVollstaendig false { musterBescheid with bezeichnetAlsBescheid := false } = false ∧
    inhaltVollstaendig false { musterBescheid with spruch := false } = false ∧
    inhaltVollstaendig false { musterBescheid with adressatGenannt := false } = false ∧
    inhaltVollstaendig false { musterBescheid with belehrung := none } = false ∧
    inhaltVollstaendig false { musterBescheid with belehrung := some ⟨true, true, false, true, true⟩ } = false ∧
    istBescheid musterBescheid = true ∧ istBescheid { musterBescheid with behoerde := false } = false ∧
    istBescheid { musterBescheid with spruch := false } = false ∧
    istBescheid { musterBescheid with adressatGenannt := false } = false ∧
    istBescheid { musterBescheid with unterfertigt := false } = false := by
  decide

/-- **Befund (VwGH 1663/65):** Ohne Rechtsmittelbelehrung bleibt es ein Bescheid, nur der Inhalt ist unvollständig. -/
theorem bao_bescheid_ohne_belehrung (b : Bescheid) (h : istBescheid b = true) :
    istBescheid { b with belehrung := none } = true ∧ inhaltVollstaendig false { b with belehrung := none } = false := by
  refine ⟨h, ?_⟩
  simp [inhaltVollstaendig]

/-! ## Rechtsmittelbelehrung und Frist (§ 93 Abs 4 bis 6) -/

/-- Was die Belehrung zur Frist und zur Zulässigkeit sagt. -/
inductive Angabe where
  /-- Keine Rechtsmittelbelehrung. -/
  | keine
  /-- Belehrung vorhanden; `fristAngegeben`, und ob das Rechtsmittel zu Unrecht für unzulässig erklärt wird. -/
  | belehrt (fristAngegeben unzulaessigZuUnrecht : Bool)
  deriving DecidableEq, Repr

/-- § 93 Abs 4: Wird die Rechtsmittelfrist nicht in Lauf gesetzt? Ohne Belehrung, ohne Fristangabe oder bei zu Unrecht
    erklärter Unzulässigkeit.
    @key 10003940/p93/abs4 -/
def fristLaeuftNicht : Angabe → Bool
  | .keine => true
  | .belehrt frist unrecht => !frist || unrecht

/-- **Befund:** Die drei Fehler halten die Frist auf, eine richtige Belehrung nicht. -/
theorem bao_rmb_fehlt_frist :
    fristLaeuftNicht .keine = true ∧ fristLaeuftNicht (.belehrt false false) = true ∧
    fristLaeuftNicht (.belehrt true true) = true ∧ fristLaeuftNicht (.belehrt true false) = false := by
  decide

/-- § 93 Abs 5: Rechtzeitig ist das Rechtsmittel innerhalb der gesetzlichen oder der angegebenen längeren Frist.
    @key 10003940/p93/abs5 -/
def rechtzeitigBeiFalscherFrist (gesetzEnde angegebenesEnde eingebracht : Tag) : Bool :=
  decide (eingebracht ≤ Nat.max gesetzEnde angegebenesEnde)

/-- **Befund (§ 93 Abs 5):** Was in der gesetzlichen oder in der angegebenen Frist liegt, ist rechtzeitig. -/
theorem bao_laengere_frist_zaehlt (g a t : Tag) (h : t ≤ g ∨ t ≤ a) : rechtzeitigBeiFalscherFrist g a t = true := by
  refine decide_eq_true ?_
  rcases h with h | h
  · exact Nat.le_trans h (Nat.le_max_left _ _)
  · exact Nat.le_trans h (Nat.le_max_right _ _)

theorem bao_frist_beispiele :
    rechtzeitigBeiFalscherFrist (tagNr 2026 12 18) (tagNr 2026 12 11) (tagNr 2026 12 18) = true ∧
    rechtzeitigBeiFalscherFrist (tagNr 2026 12 18) (tagNr 2026 12 11) (tagNr 2026 12 19) = false ∧
    rechtzeitigBeiFalscherFrist (tagNr 2026 12 18) (tagNr 2026 12 30) (tagNr 2026 12 30) = true ∧
    rechtzeitigBeiFalscherFrist (tagNr 2026 12 18) (tagNr 2026 12 30) (tagNr 2026 12 31) = false := by
  decide

/-- Bei welcher Behörde eingebracht wurde. -/
inductive Einbringungsort where
  | ausfertigende
  | angegebene
  | andere
  deriving DecidableEq, Repr

/-- § 93 Abs 6: Richtig eingebracht bei fehlender oder unrichtiger Behördenangabe? Bei der ausfertigenden oder der angegebenen
    Behörde. Ist die Angabe richtig oder die Behörde eine andere, sagt der Satz nichts.
    @key 10003940/p93/abs6 -/
def richtigEingebracht (angabeFehltOderFalsch : Bool) (ort : Einbringungsort) : Option Bool :=
  if angabeFehltOderFalsch then
    match ort with
    | .ausfertigende | .angegebene => some true
    | .andere => none
  else none

theorem bao_einbringungsort_beispiele :
    richtigEingebracht true .ausfertigende = some true ∧ richtigEingebracht true .angegebene = some true ∧
    richtigEingebracht true .andere = none ∧ richtigEingebracht false .ausfertigende = none := by
  decide

/-! ## Entscheidungen der Gerichte (§ 93a) -/

/-- Wessen Entscheidung. -/
inductive Gerichtsentscheidung where
  /-- Erkenntnis oder Beschluss eines Verwaltungsgerichts. -/
  | verwaltungsgericht
  /-- Entscheidung des VwGH in der Sache selbst. -/
  | vwghInDerSache
  /-- Andere, etwa eine Kassation des VwGH. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 93a Satz 1: Gelten die Bescheidregeln sinngemäß? Für Verwaltungsgerichte und Sachentscheidungen des VwGH, soweit nicht
    anderes angeordnet ist (etwa § 280 statt § 96, VwGH Ra 2024/13/0081).
    @key 10003940/p93a/t1/satz1 -/
def bescheidregelnSinngemaess (e : Gerichtsentscheidung) (anderesAngeordnet : Bool) : Option Bool :=
  match e with
  | .verwaltungsgericht | .vwghInDerSache => some (!anderesAngeordnet)
  | .sonstige => none

/-- Maßnahmen nach § 93a Satz 2. -/
inductive Massnahme where
  | p200
  | p294
  | p295
  | p295a
  | p303
  /-- Eine andere Maßnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- § 93a Satz 2: Obliegt die Maßnahme auch bei gerichtlichen Entscheidungen der Abgabenbehörde? Für §§ 200 Abs 2, 294, 295,
    295a, 303 ja; sonst sagt der Satz nichts.
    @key 10003940/p93a/t1/satz2 -/
def obliegtAbgabenbehoerde : Massnahme → Option Bool
  | .andere => none
  | _ => some true

theorem bao_gerichtsentscheidung_beispiele :
    bescheidregelnSinngemaess .verwaltungsgericht false = some true ∧ bescheidregelnSinngemaess .verwaltungsgericht true = some false ∧
    bescheidregelnSinngemaess .vwghInDerSache false = some true ∧ bescheidregelnSinngemaess .sonstige false = none ∧
    obliegtAbgabenbehoerde .p200 = some true ∧ obliegtAbgabenbehoerde .p294 = some true ∧
    obliegtAbgabenbehoerde .p295 = some true ∧ obliegtAbgabenbehoerde .p295a = some true ∧
    obliegtAbgabenbehoerde .p303 = some true ∧ obliegtAbgabenbehoerde .andere = none := by
  decide

/-! ## Mündlich oder schriftlich (§§ 94, 95) -/

/-- Art der Erledigung. -/
inductive Art where
  | bescheid
  /-- Verfügung, die nur das Verfahren betrifft. -/
  | verfahrensverfuegung
  | sonstige
  deriving DecidableEq, Repr

/-- Form der Bekanntgabe. -/
inductive Form where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- §§ 92 Abs 2, 94, 95: Ist diese Form zulässig? Bescheide mündlich nur, wenn gestattet; Verfahrensverfügungen schriftlich
    oder mündlich; sonstige Erledigungen mündlich, solange die Partei nichts Schriftliches verlangt. Ein Telefonat ist kein
    Formalakt (VwGH Ra 2025/15/0002).
    @key 10003940/p94/t1
    @key 10003940/p95/t1/satz1 -/
def formZulaessig (a : Art) (f : Form) (muendlichGestattet parteiVerlangtSchrift : Bool) : Bool :=
  match f with
  | .schriftlich => true
  | .telefonisch => false
  | .muendlich =>
    match a with
    | .bescheid => !schriftformNoetig muendlichGestattet
    | .verfahrensverfuegung => true
    | .sonstige => !parteiVerlangtSchrift

/-- § 95 Satz 2: Ist der Inhalt einer mündlichen Erledigung im Aktenvermerk festzuhalten? Außer beim Zollamt im Reiseverkehr und
    kleinen Grenzverkehr.
    @key 10003940/p95/t1/satz2 -/
def inhaltInAktenvermerk (zollReiseverkehr : Bool) : Bool := !zollReiseverkehr

theorem bao_form_beispiele :
    formZulaessig .bescheid .muendlich false false = false ∧ formZulaessig .bescheid .muendlich true false = true ∧
    formZulaessig .bescheid .schriftlich false false = true ∧ formZulaessig .verfahrensverfuegung .muendlich false true = true ∧
    formZulaessig .sonstige .muendlich false false = true ∧ formZulaessig .sonstige .muendlich false true = false ∧
    formZulaessig .verfahrensverfuegung .telefonisch true false = false ∧
    inhaltInAktenvermerk false = true ∧ inhaltInAktenvermerk true = false := by
  decide

/-! ## Unterschrift und Amtssignatur (§ 96) -/

/-- Eine schriftliche Ausfertigung. -/
structure Ausfertigung where
  behoerde : Bool
  datum : Bool
  unterschrift : Bool
  beglaubigung : Bool
  /-- Die Abgabenvorschriften ordnen die eigenhändige Unterfertigung an. -/
  eigenhaendigAngeordnet : Bool
  /-- Mittels automationsunterstützter Datenverarbeitung erstellt (auch mit Amtssignatur). -/
  automatisiert : Bool
  /-- Ausdruck oder Kopie eines amtssignierten elektronischen Dokuments. -/
  ausdruckAmtssigniert : Bool
  deriving DecidableEq, Repr

/-- § 96 Abs 1 und 2: Ist die Ausfertigung ordnungsgemäß? Behörde, Datum und Unterschrift (oder Beglaubigung, wo erlaubt);
    automatisierte Ausfertigungen brauchen keine Unterschrift; amtssignierte Ausdrucke brauchen nichts Weiteres.
    @key 10003940/p96/abs1/satz1
    @key 10003940/p96/abs1/satz2
    @key 10003940/p96/abs2/satz2 -/
def ausfertigungOrdnungsgemaess (a : Ausfertigung) : Bool :=
  a.ausdruckAmtssigniert ||
    (a.behoerde && a.datum &&
      (a.automatisiert || a.unterschrift || (a.beglaubigung && !a.eigenhaendigAngeordnet)))

/-- § 96 Abs 2 Satz 1: Gilt die Erledigung als vom Leiter genehmigt? Automatisiert erstellt, ohne Unterschrift und
    Beglaubigung.
    @key 10003940/p96/abs2/satz1 -/
def vomLeiterGenehmigt (a : Ausfertigung) : Option Bool :=
  if a.automatisiert && !a.unterschrift && !a.beglaubigung then some true else none

/-- Ein von Hand unterschriebener Brief mit Behörde und Datum. -/
def musterAusfertigung : Ausfertigung := ⟨true, true, true, false, false, false, false⟩

theorem bao_ausfertigung_beispiele :
    ausfertigungOrdnungsgemaess musterAusfertigung = true ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with behoerde := false } = false ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with datum := false } = false ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with unterschrift := false } = false ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with unterschrift := false, beglaubigung := true } = true ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with unterschrift := false, beglaubigung := true, eigenhaendigAngeordnet := true } = false ∧
    ausfertigungOrdnungsgemaess { musterAusfertigung with behoerde := false, ausdruckAmtssigniert := true } = true ∧
    vomLeiterGenehmigt musterAusfertigung = none ∧
    vomLeiterGenehmigt { musterAusfertigung with automatisiert := true, unterschrift := false } = some true ∧
    vomLeiterGenehmigt { musterAusfertigung with automatisiert := true, beglaubigung := true, unterschrift := false } = none := by
  decide

/-- **Befund (§ 96 Abs 2):** Automationsunterstützt erstellte Ausfertigungen mit Behörde und Datum brauchen weder Unterschrift
    noch Beglaubigung. -/
theorem bao_automatisiert_ohne_unterschrift (a : Ausfertigung) (h : a.automatisiert = true) (hb : a.behoerde = true)
    (hd : a.datum = true) : ausfertigungOrdnungsgemaess a = true := by
  simp [ausfertigungOrdnungsgemaess, h, hb, hd]

end AustrianLawLean.BAO.Bescheid91
