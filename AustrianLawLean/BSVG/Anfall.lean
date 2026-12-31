import AustrianLawLean.GSVG.Leistungsrecht
import AustrianLawLean.ASVG.Verwirkung88

/-!
# BSVG: Entstehen, Anfall, Verschollenheit und Verwirkung der Leistungen (§§ 50 bis 53)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 50 (`NOR40006069`), § 51
(`NOR40261489`), § 52 (`NOR40006071`), § 53 (`NOR40006072`).

Zitate:
* **§ 50 BSVG:** „entstehen in dem Zeitpunkt, in dem die hiefür vorgesehenen Voraussetzungen erfüllt werden.“
* **§ 51 Abs 2 Z 1 BSVG:** „wenn der Antrag binnen sechs Monaten nach Eintritt des Versicherungsfalles gestellt wird.“
* **§ 51 Abs 2 Z 2 BSVG:** „sofern die Pension binnen einem Monat nach Erfüllung der Voraussetzungen beantragt wird.“
* **§ 51 Abs 4 BSVG:** „wenn innerhalb von zwei Jahren nach Eintritt des Versicherungsfalles weder der Anspruch von Amts wegen
  festgestellt noch ein Antrag auf Feststellung des Anspruches gestellt wurde“.
* **§ 53 Abs 1 BSVG:** „Ein Anspruch auf Geldleistungen der Unfall- und Pensionsversicherung steht nicht zu:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 51 Abs 2 Z 1 und Z 2 erster und zweiter Satz, Abs 5 und 6 sowie § 52 sind wortgleich mit dem GSVG, die Rechnung steht in
`GSVG.Leistungsrecht`. § 51 Abs 3 und 4 (Unfallversicherung) folgen § 86 Abs 2 und 4 ASVG (`ASVG.Verwirkung88`); das GSVG
kennt sie nicht. **Abweichung zu § 57 GSVG:** Das BSVG-Modell verlangt auch dann, wenn kein Strafurteil ergehen kann, dass die
Strafe ein Jahr überstiegen hätte (`ASVG.Verwirkung88.strafeReicht`); siehe `verwirkt`.

## Rechtsprechung

* **OGH RS0083687** (`ECLI:AT:OGH0002:1992:RS0083687`): »Ein Pensionsantrag kann auch bereits vor Entstehung des
  Leistungsanspruches gestellt werden. Die Pension fällt in diesem Fall mit der Erfüllung der Anspruchsvoraussetzungen für die
  Leistung an.« (§ 51 Abs 2 BSVG, § 86 Abs 3 ASVG). `anfallPension` behandelt einen Antrag vor der Erfüllung wie einen
  rechtzeitigen: Anfall zum Monatsersten ab der Erfüllung (`bsvg_antrag_vor_erfuellung`).
* **OGH RS0109056** (`ECLI:AT:OGH0002:1997:RS0109056`): § 86 Abs 3 Z 1 ASVG »ist nicht analog auf alle Pensionsansprüche,
  insbesondere auch solche von geistig behinderten Erwachsenen, anzuwenden.« (für § 51 Abs 2 Z 1 BSVG als Norm genannt)
* **OGH RS0109057** (`ECLI:AT:OGH0002:1997:RS0109057`): Die rückwirkende Antragstellung nach § 86 Abs 3 Z 1 ASVG ist »auch
  möglich, wenn der Minderjährige gesetzlich vertreten ist.« `volljaehrigAb` ist deshalb nicht vom Vertreter abhängig.

Abgefragt am 31. Dezember 2026 (OGH, Rechtssätze): „BSVG §51“ 3 Treffer (alle gelesen), „§50“, „§52“, „§53“ je 0. VwGH, VfGH,
BVwG nicht abgefragt.

## Annahmen und Lesarten

* Fristenden an freien Tagen sind offen (`Grundlagen.MaterielleFrist`), wie bei den aufgerufenen Funktionen.
* § 51 Abs 2 Z 1 Satz 4: Die Verlängerung um das Vaterschaftsverfahren gilt nur für Waisenpensionsberechtigte.
* § 51 Abs 4 Satz 2 fällt die Leistung mit der Unfallmeldung an, frühestens mit dem Entstehen (`ASVG.Verwirkung88.unfallAnfall`,
  Lesart des ASVG-Moduls).
* § 53 Abs 2: In der Unfallversicherung ist der Tod als Folge eines Arbeitsunfalls anzunehmen; das steht in der Eingabe der
  Hinterbliebenenrente.

Mutationstest: 30 Mutanten, 21 gültig, alle getötet.

## Nicht modelliert

@nicht-modelliert p50/t1: Wann die Voraussetzungen erfüllt sind, ist Eingabe; Folge ist, dass der Anspruch dann entsteht
@nicht-modelliert p51/abs2/satz1: Einleitungssatz
@nicht-modelliert p51/abs2/z1/satz6: Antrag für doppelt Verwaiste wirkt für beide Elternteile und alle Träger; Folge ist, dass kein zweiter Antrag nötig ist
@nicht-modelliert p51/abs4/satz3: Wie Z 1 Satz 6 für Waisenrenten der Unfallversicherung; Folge ist, dass kein zweiter Antrag nötig ist
@nicht-modelliert p53/abs1/satz1: Einleitungssatz, die Ausnahme der Krankenversicherung prüft `verwirkt`
@nicht-modelliert p53/abs2/satz2: Die Ansprüche der Hinterbliebenen nach dem Ableben bleiben unberührt, ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50 bis 53 BSVG (Anfall der Leistungen und Antragsfristen, Verschollenheit, Verwirkung), OGH RS0083687, RS0109056, RS0109057 | `bsvg_anfall_beispiele`, `bsvg_unfall_zwei_jahre`, `bsvg_verwirkung_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Anfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 51: Anfall -/

/-- § 51 Abs 1: Leistungen fallen mit dem Entstehen des Anspruchs (§ 50) an, wenn nichts anderes bestimmt ist.
    @key p51/abs1 -/
def anfallAllgemein (entstanden : Datum) (andere : Option Datum) : Datum := GSVG.Leistungsrecht.anfallAllgemein entstanden andere

/-- § 51 Abs 2 Z 1: Hinterbliebenenpensionen: am Tag nach dem Versicherungsfall, wenn der Antrag binnen sechs Monaten gestellt
    wird (Ende hinausgeschoben bei Minderjährigen oder eingeschränkt Geschäftsfähigen, bei Waisen um die Dauer eines
    Vaterschaftsverfahrens, beginnend bei nachträglich festgestelltem Todestag mit der Feststellung), sonst am Antragstag.
    `none`, wenn die Frist wegen eines freien Tages offen ist.
    @key p51/abs2/z1/satz1
    @key p51/abs2/z1/satz2
    @key p51/abs2/z1/satz3
    @key p51/abs2/z1/satz4
    @key p51/abs2/z1/satz5 -/
def anfallHinterbliebene (versicherungsfall antrag : Datum) (volljaehrigAb todFestgestellt : Option Datum) (waise : Bool)
    (vaterschaftsTage : Nat) : Option Datum :=
  GSVG.Leistungsrecht.anfallHinterbliebene versicherungsfall antrag volljaehrigAb todFestgestellt (if waise then vaterschaftsTage else 0)

/-- § 51 Abs 2 Z 2 Satz 1 und 2: Übrige Pensionen: mit der Erfüllung, wenn sie auf einen Monatsersten fällt, sonst mit dem
    folgenden Monatsersten, bei Antrag binnen eines Monats nach Erfüllung; sonst mit dem Stichtag.
    @key p51/abs2/z2/satz1
    @key p51/abs2/z2/satz2 -/
def anfallPension (erfuellt antrag stichtag : Datum) : Option Datum := GSVG.Leistungsrecht.anfallPension erfuellt antrag stichtag

/-- § 51 Abs 2 Z 2 Satz 3 und 4: Erwerbsunfähigkeitspension: Aufgabe der die Pflichtversicherung nach dem BSVG begründenden
    Tätigkeit, außer Pflegegeld ab Stufe 3; bei zumutbarer gewährter Rehabilitation erst, wenn sie die Wiedereingliederung nicht
    bewirken kann.
    @key p51/abs2/z2/satz3
    @key p51/abs2/z2/satz4 -/
def erwerbsunfaehigkeitFaelltAn (aufgegeben pflegegeldAbStufe3 rehaZumutbarGewaehrt rehaGescheitert : Wertung) : Wertung :=
  GSVG.Leistungsrecht.erwerbsunfaehigkeitFaelltAn aufgegeben pflegegeldAbStufe3 rehaZumutbarGewaehrt rehaGescheitert

/-- § 51 Abs 2 Z 2 im Ganzen: Anfall der Alters- und der Erwerbsunfähigkeitspension. Bei Erwerbsunfähigkeit nur, wenn Satz 3 und 4
    erfüllt sind; läuft eine zumutbare Rehabilitation, nennt der Text kein Datum (`none`). Sonst `none`, wenn nicht anfallend
    oder offen.
    @key p51/abs2/z2/satz4 -/
def anfallUebrigePension (erwerbsunfaehigkeit : Bool) (erfuellt antrag stichtag : Datum)
    (aufgegeben pflegegeldAbStufe3 rehaZumutbarGewaehrt rehaGescheitert : Wertung) : Option Datum :=
  if erwerbsunfaehigkeit then
    match erwerbsunfaehigkeitFaelltAn aufgegeben pflegegeldAbStufe3 rehaZumutbarGewaehrt rehaGescheitert, rehaZumutbarGewaehrt with
    | ja, nein => anfallPension erfuellt antrag stichtag
    | _, _ => none
  else anfallPension erfuellt antrag stichtag

/-- § 51 Abs 3: Nach dem Tod eines Betriebsrentners fallen Hinterbliebenenrenten der Unfallversicherung am Folgetag an.
    @key p51/abs3 -/
def hinterbliebeneNachBetriebsrente (tod : Datum) : Datum := ASVG.Verwirkung88.hinterbliebenenNachRentner tod

/-- § 51 Abs 4 Satz 1 und 2: Unfallversicherung: Wurde binnen zwei Jahren weder von Amts wegen festgestellt noch beantragt, fällt
    die Leistung erst mit dem späteren Antrag oder der Einleitung an; eine rechtzeitige Unfallmeldung gilt als Einleitung, wenn
    dann noch ein Rentenanspruch besteht. `none`, wenn offen.
    @key p51/abs4/satz1
    @key p51/abs4/satz2 -/
def unfallAnfall (versicherungsfall entstanden einleitung : Datum) (unfallmeldung : Option Datum) (nochRentenanspruch : Wertung) :
    Option Datum :=
  ASVG.Verwirkung88.unfallAnfall versicherungsfall entstanden einleitung unfallmeldung nochRentenanspruch

/-- § 51 Abs 5: Entfällt die Wartezeit nach § 111 Abs 2 lit c, frühestens mit der Entlassung aus dem Präsenz- oder
    Ausbildungsdienst.
    @key p51/abs5 -/
def anfallNachWehrdienst (wartezeitEntfaellt : Bool) (regulaer entlassung : Datum) : Datum :=
  GSVG.Leistungsrecht.anfallNachWehrdienst wartezeitEntfaellt regulaer entlassung

/-- § 51 Abs 6: Nach Entziehung des Rehabilitationsgelds nach § 99 Abs 3 Z 1 lit b sublit dd ASVG (`entzogenNachSublitDd`) fällt die
    Erwerbsunfähigkeitsleistung ohne Antrag mit dem Tag nach der Wirksamkeit an, wenn Abs 2 Z 2 Satz 3 und 4 erfüllt sind. Ohne
    diesen Entziehungsgrund regelt Abs 6 nichts (`none`).
    @key p51/abs6 -/
def anfallNachEntziehung (entzogenNachSublitDd : Bool) (entziehungWirksam : Datum)
    (aufgegeben pflegegeldAbStufe3 rehaZumutbar rehaGescheitert : Wertung) : Option Datum :=
  if entzogenNachSublitDd then
    GSVG.Leistungsrecht.anfallNachEntziehung entziehungWirksam aufgegeben pflegegeldAbStufe3 rehaZumutbar rehaGescheitert
  else none

/-- Ausgewiesen: § 51 Abs 2 Z 1 rechnet für Waisen wie § 55 Abs 2 Z 1 GSVG. -/
theorem hinterbliebene_wie_gsvg (vf antrag : Datum) (vj tf : Option Datum) (tage : Nat) :
    anfallHinterbliebene vf antrag vj tf true tage = GSVG.Leistungsrecht.anfallHinterbliebene vf antrag vj tf tage := rfl

/-- Ausgewiesen: § 51 Abs 2 Z 2 Satz 1 und 2 sind die Rechnung des § 55 Abs 2 Z 2 GSVG. -/
theorem pension_wie_gsvg (e a s : Datum) : anfallPension e a s = GSVG.Leistungsrecht.anfallPension e a s := rfl

theorem bsvg_anfall_beispiele :
    anfallAllgemein ⟨2026, 3, 1⟩ none = ⟨2026, 3, 1⟩ ∧ anfallAllgemein ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 4, 1⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none none false 0 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none none false 0 = some ⟨2026, 7, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 8, 4⟩ none none true 20 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 8, 4⟩ none none false 20 = some ⟨2026, 8, 4⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 3, 1⟩) none false 0 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ none (some ⟨2026, 3, 1⟩) false 0 = some ⟨2026, 1, 16⟩ ∧
    anfallPension ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    anfallPension ⟨2026, 3, 16⟩ ⟨2026, 4, 17⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 5, 1⟩ ∧
    anfallUebrigePension false ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ nein nein nein nein = some ⟨2026, 4, 1⟩ ∧
    anfallUebrigePension true ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ ja nein nein nein = some ⟨2026, 4, 1⟩ ∧
    anfallUebrigePension true ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ nein ja nein nein = some ⟨2026, 4, 1⟩ ∧
    anfallUebrigePension true ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ nein nein nein nein = none ∧
    anfallUebrigePension true ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ ja nein ja ja = none ∧
    erwerbsunfaehigkeitFaelltAn ja nein nein nein = ja ∧ erwerbsunfaehigkeitFaelltAn nein nein nein nein = nein ∧
    erwerbsunfaehigkeitFaelltAn nein ja nein nein = ja ∧ erwerbsunfaehigkeitFaelltAn ja nein ja nein = nein := by decide +kernel

theorem bsvg_antrag_vor_erfuellung : anfallPension ⟨2026, 3, 16⟩ ⟨2026, 1, 2⟩ ⟨2026, 2, 1⟩ = some ⟨2026, 4, 1⟩ := by decide +kernel

theorem bsvg_anfall_weitere :
    hinterbliebeneNachBetriebsrente ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧
    anfallNachWehrdienst true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    anfallNachWehrdienst false ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 1, 1⟩ ∧
    anfallNachEntziehung true ⟨2026, 6, 30⟩ ja nein nein nein = some ⟨2026, 7, 1⟩ ∧
    anfallNachEntziehung false ⟨2026, 6, 30⟩ ja nein nein nein = none ∧
    anfallNachEntziehung true ⟨2026, 6, 30⟩ nein nein nein nein = none ∧
    anfallNachEntziehung true ⟨2026, 6, 30⟩ ja nein nein ja = some ⟨2026, 7, 1⟩ ∧
    anfallUebrigePension true ⟨2026, 3, 15⟩ ⟨2026, 4, 10⟩ ⟨2026, 5, 1⟩ ja nein nein ja = some ⟨2026, 4, 1⟩ := by decide +kernel

theorem bsvg_unfall_zwei_jahre :
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ ⟨2029, 5, 3⟩ none ja = some ⟨2027, 5, 3⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ ⟨2029, 5, 4⟩ none ja = some ⟨2029, 5, 4⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ ⟨2030, 1, 8⟩ (some ⟨2027, 6, 1⟩) ja = some ⟨2027, 6, 1⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ ⟨2030, 1, 8⟩ (some ⟨2027, 6, 1⟩) nein = some ⟨2030, 1, 8⟩ := by decide +kernel

/-! ## § 52: Verschollenheit -/

/-- § 52 Abs 1: Verschollen ist, wessen Aufenthalt länger als ein Jahr ohne Nachricht unbekannt ist, bei ernstlichen Zweifeln
    am Fortleben, nicht bei unzweifelhaftem Tod; sie steht dem Tod gleich.
    @key p52/abs1/satz1
    @key p52/abs1/satz2
    @key p52/abs1/satz3 -/
def verschollen (letzteNachricht tag : Datum) (ernstlicheZweifel todUnzweifelhaft : Wertung) : Wertung :=
  GSVG.Leistungsrecht.verschollen letzteNachricht tag ernstlicheZweifel todUnzweifelhaft

/-- § 52 Abs 2 und 3: Todestag: der wahrscheinlich nicht überlebte Tag, spätestens der erste Tag nach dem Jahr ohne Nachricht;
    ein früherer gerichtlich festgestellter Zeitpunkt geht vor.
    @key p52/abs2
    @key p52/abs3 -/
def todestag (letzteNachricht wahrscheinlich : Datum) (gerichtlich : Option Datum) : Datum :=
  GSVG.Leistungsrecht.todestag letzteNachricht wahrscheinlich gerichtlich

theorem bsvg_verschollen_beispiele :
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja nein = ja ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ ja nein = nein ∧
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja ja = nein ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ offen nein = offen ∧
    todestag ⟨2025, 6, 1⟩ ⟨2027, 1, 1⟩ none = ⟨2026, 6, 2⟩ ∧ todestag ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ (some ⟨2025, 7, 1⟩) = ⟨2025, 7, 1⟩ := by
  decide +kernel

/-! ## § 53: Verwirkung -/

/-- Versicherungszweig. -/
inductive Zweig where
  | krankenversicherung
  | unfallversicherung
  | pensionsversicherung
  deriving DecidableEq, Repr

/-- § 53 Abs 1 und 3: Ist der Anspruch nach § 53 verwirkt? Nur Geldleistungen der Unfall- und Pensionsversicherung (für die
    Krankenversicherung und für Sachleistungen ordnet § 53 nichts an). Z 1: vorsätzliche Selbstbeschädigung eines Versicherten.
    Z 2: durch eine vorsätzliche gerichtlich strafbare Handlung veranlasst, mit mehr als einjähriger Freiheitsstrafe; ohne mögliches
    Urteil (Abs 3) entscheidet, ob die Strafe ein Jahr überstiegen hätte. `zurechnungsunfaehig` ist das Merkmal der
    Rechtsprechung zum ASVG (`ASVG.Verwirkung88.straftatVerwirkt`), als eigene Eingabe neben dem Wortlaut.
    @key p53/abs1/z1
    @key p53/abs1/z2
    @key p53/abs3 -/
def verwirkt (zweig : Zweig) (geldleistung versicherter : Bool) (selbstbeschaedigungVorsaetzlich vorsatzTat veranlasst
    zurechnungsunfaehig : Wertung) (urteil : ASVG.Verwirkung88.Urteil) : Wertung :=
  if zweig == .krankenversicherung || !geldleistung then nein
  else oder (ASVG.Verwirkung88.selbstbeschaedigt versicherter selbstbeschaedigungVorsaetzlich)
    (ASVG.Verwirkung88.straftatVerwirkt vorsatzTat veranlasst zurechnungsunfaehig urteil)

/-- § 53 Abs 2 Satz 1: Trotz Verwirkung bekommen bedürftige, im Inland wohnende Angehörige, deren Unterhalt vorwiegend vom
    Versicherten bestritten wurde, die Hinterbliebenenpensionen (-renten), wenn ihre Beteiligung nicht festgestellt ist und die
    übrigen Voraussetzungen vorliegen. Die Feststellung im Fall der Z 2 verlangt ein rechtskräftiges Strafurteil (oder Abs 3).
    @key p53/abs2/satz1 -/
def angehoerigeBekommen (imInland beduerftig vorwiegendVomVersicherten beteiligungFestgestellt uebrigeVoraussetzungen : Wertung) :
    Wertung :=
  GSVG.Leistungsrecht.hinterbliebenenPensionTrotzVerwirkung imInland beduerftig vorwiegendVomVersicherten beteiligungFestgestellt
    uebrigeVoraussetzungen

/-- § 53 Abs 2 Satz 1 am Ende: Solange der Versehrte lebt, darf die Hinterbliebenenrente der Unfallversicherung die verwirkte
    Leistung nach Zeit und Höhe nicht übersteigen.
    @key p53/abs2/satz1 -/
def renteZuLebzeiten (verwirkungLaeuft : Bool) (hinterbliebenenrente verwirkt : Nat) : Nat :=
  ASVG.Verwirkung88.renteZuLebzeiten verwirkungLaeuft hinterbliebenenrente verwirkt

theorem bsvg_verwirkung_beispiele :
    verwirkt .pensionsversicherung true true ja nein nein nein .keines = ja ∧
    verwirkt .pensionsversicherung true false ja nein nein nein .keines = nein ∧
    verwirkt .unfallversicherung true true nein ja ja nein (.rechtskraeftig 13) = ja ∧
    verwirkt .unfallversicherung true true nein ja ja nein (.rechtskraeftig 12) = nein ∧
    verwirkt .unfallversicherung true true nein ja ja ja (.rechtskraeftig 13) = nein ∧
    verwirkt .unfallversicherung true true nein ja ja nein (.unmoeglich ja) = ja ∧
    verwirkt .unfallversicherung true true nein ja ja nein (.unmoeglich nein) = nein ∧
    verwirkt .unfallversicherung true true nein ja nein nein (.rechtskraeftig 13) = nein ∧
    verwirkt .krankenversicherung true true ja nein nein nein .keines = nein ∧
    verwirkt .pensionsversicherung false true ja nein nein nein .keines = nein ∧
    angehoerigeBekommen ja ja ja nein ja = ja ∧ angehoerigeBekommen ja ja ja ja ja = nein ∧
    angehoerigeBekommen ja ja ja nein offen = offen ∧ renteZuLebzeiten true 500 300 = 300 ∧ renteZuLebzeiten true 200 300 = 200 ∧
    renteZuLebzeiten false 200 300 = 0 := by decide

end AustrianLawLean.BSVG.Anfall
