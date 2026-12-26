import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berichtigung, Änderung und Aufhebung von Bescheiden (§§ 293 bis 295a BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 293 (`NOR40032042`), § 293a
(`NOR40145128`), § 293b (`NOR40032044`), § 294 (`NOR40145129`), § 295 (`NOR40246328`) – Abs 2a nach § 323
Abs 62 seit 1. September 2019 –, § 295a (`NOR40145152`), § 302 (`NOR40145133`) für die Zeitgrenze. Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 293 BAO:** „in einem Bescheid unterlaufene Schreib- und Rechenfehler oder andere offenbar auf einem
  ähnlichen Versehen beruhende tatsächliche oder ausschließlich auf dem Einsatz einer automationsunterstützten
  Datenverarbeitungsanlage beruhende Unrichtigkeiten berichtigen.“
* **§ 293b BAO:** „insoweit berichtigen, als seine Rechtswidrigkeit auf der Übernahme offensichtlicher
  Unrichtigkeiten aus Abgabenerklärungen beruht.“
* **§ 294 Abs 1 und 2 BAO:** „soweit nicht Widerruf oder Bedingungen vorbehalten sind“ „wenn der Bescheid
  durch wissentlich unwahre Angaben oder durch eine strafbare Handlung herbeigeführt worden ist.“
* **§ 295 Abs 1 und 4 BAO:** „ohne Rücksicht darauf, ob die Rechtskraft eingetreten ist,“ „von Amts wegen
  durch einen neuen Bescheid zu ersetzen“ „Der Antrag ist innerhalb eines Jahres ab Rechtskraft der
  Zurückweisung zu stellen.“
* **§ 295a Abs 1 BAO:** „als ein Ereignis eintritt, das abgabenrechtliche Wirkung für die Vergangenheit auf den
  Bestand oder Umfang eines Abgabenanspruches hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe: §293 257 Treffer, §293b 83,
§295 163, §295a 52. Nicht alle Treffer sind gelesen; angeführt sind die folgenden.
* **VwGH 2013/13/0090** (`ECLI:AT:VWGH:2016:2013130090.X01`, 21. September 2016): »Die Voraussetzungen des § 293b
  BAO sind nicht erfüllt, wenn die unrichtige Rechtsauffassung, auf der die Abgabenerklärung beruht, von der
  Abgabenbehörde (bewusst) geteilt wird.«
* **VwGH Ro 2014/15/0015** (`ECLI:AT:VWGH:2016:RO2014150015.J01`, 15. September 2016, Verweis auf den
  Stammrechtssatz 99/15/0255): ‚Offensichtlich‘ ist, was die Behörde bei ordnungsgemäßer Prüfung ohne weiteres
  Ermittlungsverfahren hätte erkennen müssen; das kann auch eine unzutreffende Rechtsauffassung sein.
* **VwGH Ro 2022/13/0017** (`ECLI:AT:VWGH:2024:RO2022130017.J01`, 16. April 2024): Begünstigungsbescheide können
  auch nach §§ 293 bis 293b, 299 und 303 geändert werden.
* **VwGH Ro 2025/15/0005** (`ECLI:AT:VWGH:2025:RO2025150005.J01`, 26. November 2025): § 295 Abs 1 ist eine
  Pflicht; bis zur Rechtskraft darf gewartet werden.
* **VwGH Ra 2021/13/0155** (`ECLI:AT:VWGH:2022:RA2021130155.L09`, 12. Mai 2022): § 295 Abs 4 gilt nicht für nur
  mittelbar abgeleitete Bescheide.
* **VwGH Ra 2020/15/0086** (`ECLI:AT:VWGH:2022:RA2020150086.L02`, 7. September 2022): Bei einem Nichtbescheid ist
  die Änderung nach § 295 Abs 1 rechtswidrig; der Weg ist der Antrag nach Abs 4.
* **VwGH Ro 2023/15/0016** (`ECLI:AT:VWGH:2024:RO2023150016.J04`, 20. März 2024) und **VwGH Ra 2022/15/0057**
  (`ECLI:AT:VWGH:2023:RA2022150057.L01`, 26. April 2023): § 295a erfasst nur Ereignisse nach dem Bescheid.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* § 295 Abs 4 Satz 4 wendet § 209a Abs 2 Satz 1 ‚sinngemäß‘ an, wenn gegen den ersetzenden Bescheid fristgerecht
  Beschwerde erhoben wird. `verjaehrungHindertNicht` liest das so, dass die fristgerechte Beschwerde genügt, wenn
  die Festsetzung von ihrer Erledigung abhängt (Lesart); § 209a Abs 2 verlangt an sich eine vor der Verjährung
  eingebrachte Beschwerde.

## Befunde

* **Die Rechtskraft schützt abgeleitete Bescheide nicht, die Verjährung meist schon
  (`bao293_abgeleiteter_ohne_rechtskraft`).** Nach Verjährung bleiben nur die Ausnahmen, etwa eine vorher erhobene
  Beschwerde oder ein vorher gestellter Antrag, von dem die Festsetzung abhängt.
* **Ein Rechtsirrtum wird nicht nach § 293 berichtigt, aus der Steuererklärung übernommene offensichtliche Irrtümer
  aber nach § 293b (`bao293_berichtigung_beispiele`).**
* **Eine Berichtigung nach § 293 ist auch nach der Verjährung noch ein Jahr ab Rechtskraft möglich
  (`bao293_zeitgrenze_beispiele`).**
* **§ 295a gilt nur für Ereignisse nach dem Bescheid (`bao293_rueckwirkung295a_beispiele`; VwGH).**

**Annahmen:** Die Art der Unrichtigkeit, ihre Offensichtlichkeit, die Zuständigkeit, das Vorliegen des Ereignisses,
das Ende der Verjährungsfrist (§§ 207 bis 209a, nicht Teil dieses Moduls) und andere Ausnahmen davon sind
Eingaben. Die Jahresfristen laufen nach `BAO.Fristen` (§§ 108 ff BAO).

## Nicht modelliert

@nicht-modelliert 10003940/p302/abs2/satz1: Einleitung der Aufzählung.
@nicht-modelliert 10003940/p302/abs2/litb/satz1: betrifft nur Aufhebungen nach § 299, nicht Teil dieses Moduls.
@nicht-modelliert 10003940/p302/abs2/litb/satz2: aufgehobene Buchstaben, ohne Inhalt.
@nicht-modelliert 10003940/p294/abs3: andere Abgabenvorschriften bleiben unberührt, Verweis ohne eigene Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 293 bis 295a BAO | `bao293_berichtigung_beispiele`, `bao293_zeitgrenze_beispiele`, `bao_beguenstigung_beispiele`, `bao293_abgeleiteter_ohne_rechtskraft`, `bao293_antrag295_4_beispiele`, `bao293_rueckwirkung295a_beispiele`, `bao_zustaendig_beispiele`

namespace AustrianLawLean.BAO.Berichtigung293

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zeitgrenze (§ 302) -/

/-- Lage zur Verjährung für eine Änderung, Berichtigung oder Aufhebung (§ 302 Abs 1, § 209a Abs 2). -/
structure Zeit302 where
  /-- Der Tag der Abänderung. -/
  handlung : Tag
  /-- Letzter Tag der Verjährungsfrist; `none`, wenn unbekannt. -/
  verjaehrungEnde : Option Tag
  /-- Tag der Beschwerde oder des Antrags, von dessen Erledigung die Festsetzung abhängt. -/
  antrag209a : Option Tag
  /-- Eine andere Ausnahme (§ 209a Abs 1, Abs 2 Satz 2 und weitere) greift. -/
  andereAusnahme : Wertung

/-- § 302 Abs 1 BAO mit § 209a Abs 2 Satz 1: innerhalb der Verjährungsfrist zulässig; danach nur, wenn die
    Festsetzung von einer vorher eingebrachten Beschwerde oder einem solchen Antrag abhängt (oder eine andere
    Ausnahme greift).
    * @key 10003940/p302/abs1 -/
def zeitgrenze302 (z : Zeit302) : Wertung :=
  match z.verjaehrungEnde with
  | none => .offen
  | some e =>
    if z.handlung ≤ e then .ja
    else if z.antrag209a.any (fun t => decide (t ≤ e)) then .ja
    else if z.andereAusnahme = .nein then .nein
    else .offen

/-- § 302 Abs 2 lit a BAO: Zeitgrenze für Berichtigungen nach § 293: ein Jahr ab Rechtskraft (auch wenn der Antrag
    in diesem Jahr gestellt wurde und danach erledigt wird), sonst bis zur Verjährung. `rechtskraft = none`: noch
    nicht rechtskräftig. Das Paket zu §§ 299 und 302 rechnet § 302 ebenfalls; beim Zusammenführen kann seine
    Rechnung diese ersetzen.
    * @key 10003940/p302/abs2/lita -/
def zeit293 (k : Kalender) (rechtskraft : Option Datum) (antrag293 : Option Tag) (z : Zeit302) : Wertung :=
  match rechtskraft with
  | none => zeitgrenze302 z
  | some r =>
    let e := fristEnde k (.jahre 1) r
    if decide (z.handlung ≤ e) || antrag293.any (fun t => decide (t ≤ e)) then .ja
    else zeitgrenze302 z

/-! ## Berichtigung (§§ 293 bis 293b) -/

/-- Art der Unrichtigkeit eines Bescheides. -/
inductive Fehlerart where
  | schreibOderRechenfehler
  /-- Ein offenbar auf ähnlichem Versehen beruhender tatsächlicher Fehler. -/
  | aehnlichesVersehen
  /-- Ausschließlich durch den Einsatz der Datenverarbeitung. -/
  | edv
  | rechtsirrtum
  deriving DecidableEq, Repr

/-- § 293 BAO: Ist die Berichtigung möglich (Ermessen, „kann“, auf Antrag oder von Amts wegen)? `zeit`:
    Zeitgrenze (`zeit293`). Für Rechtsirrtümer trägt § 293 nicht; das Gesetz sagt dazu nichts anderes.
    * @key 10003940/p293/t1 -/
def berichtigung293Moeglich (f : Fehlerart) (zeit : Wertung) : Wertung :=
  match f with
  | .rechtsirrtum => .nein
  | _ => zeit

/-- § 293a BAO: Berichtigung der Einkunftsart in der Begründung eines Abgabenbescheides auf Antrag, wenn sie
    rechtliche Interessen verletzt, auch wenn § 293 nicht greift. `zeit`: `zeitgrenze302`.
    * @key 10003940/p293a/t1 -/
def einkunftsartBerichtigen (abgabenbescheid verletztInteressen antrag : Bool) (zeit : Wertung) : Wertung :=
  if abgabenbescheid && verletztInteressen && antrag then zeit else .nein

/-- § 293b BAO: Berichtigung insoweit, als die Rechtswidrigkeit auf der Übernahme offensichtlicher
    Unrichtigkeiten aus Erklärungen beruht (Ermessen). Teilt die Behörde die Rechtsansicht, liegt keine
    Übernahme vor (VwGH 2013/13/0090). `zeit`: `zeitgrenze302`.
    * @key 10003940/p293b/t1 -/
def berichtigung293b (ausErklaerungUebernommen offensichtlich behoerdeTeiltRechtsansicht : Bool)
    (zeit : Wertung) : Wertung :=
  if ausErklaerungUebernommen && offensichtlich && !behoerdeTeiltRechtsansicht then zeit else .nein

/-- §§ 293 bis 293b: Beispiele.
    * @key 10003940/p293/t1
    * @key 10003940/p293a/t1
    * @key 10003940/p293b/t1 -/
theorem bao293_berichtigung_beispiele :
    berichtigung293Moeglich .schreibOderRechenfehler .ja = .ja ∧ berichtigung293Moeglich .edv .ja = .ja ∧
    berichtigung293Moeglich .aehnlichesVersehen .nein = .nein ∧ berichtigung293Moeglich .rechtsirrtum .ja = .nein ∧
    einkunftsartBerichtigen true true true .ja = .ja ∧ einkunftsartBerichtigen true true false .ja = .nein ∧
    einkunftsartBerichtigen true false true .ja = .nein ∧ einkunftsartBerichtigen true true true .offen = .offen ∧
    berichtigung293b true true false .ja = .ja ∧ berichtigung293b true true true .ja = .nein ∧
    berichtigung293b true false false .ja = .nein ∧ berichtigung293b false true false .ja = .nein ∧
    berichtigung293b true true false .nein = .nein := by decide

/-- §§ 302 und 209a: Verjährung am 3. März 2027 (Tag 0 als Beispielzahl): innerhalb zulässig, danach nur mit
    vorher gestelltem Antrag; die Jahresfrist der Berichtigung ab Rechtskraft 3. März 2027 endet am 3. März
    2028.
    * @key 10003940/p302/abs1
    * @key 10003940/p302/abs2/lita -/
theorem bao293_zeitgrenze_beispiele :
    zeitgrenze302 ⟨100, some 100, none, .nein⟩ = .ja ∧ zeitgrenze302 ⟨101, some 100, none, .nein⟩ = .nein ∧
    zeitgrenze302 ⟨101, some 100, some 100, .nein⟩ = .ja ∧ zeitgrenze302 ⟨101, some 100, some 101, .nein⟩ = .nein ∧
    zeitgrenze302 ⟨101, some 100, none, .offen⟩ = .offen ∧ zeitgrenze302 ⟨101, none, none, .nein⟩ = .offen ∧
    zeit293 kalender2026 (some ⟨2027, 3, 3⟩) none ⟨tagNr 2028 3 3, some 0, none, .nein⟩ = .ja ∧
    zeit293 kalender2026 (some ⟨2027, 3, 3⟩) none ⟨tagNr 2028 3 4, some 0, none, .nein⟩ = .nein ∧
    zeit293 kalender2026 (some ⟨2027, 3, 3⟩) (some (tagNr 2028 3 3)) ⟨tagNr 2028 6 1, some 0, none, .nein⟩ = .ja ∧
    zeit293 kalender2026 none none ⟨101, some 100, none, .nein⟩ = .nein := by decide +kernel

/-! ## Begünstigungsbescheide (§ 294) -/

/-- Lage bei Änderung oder Zurücknahme eines begünstigenden Bescheides. -/
structure Beguenstigung where
  widerrufOderBedingungVorbehalten : Bool
  /-- Die maßgeblichen Verhältnisse haben sich geändert (lit a). -/
  verhaeltnisseGeaendert : Bool
  /-- Sie wurden wegen unrichtiger oder irreführender Angaben zu Unrecht angenommen (lit b). -/
  unrichtigeAngaben : Bool

/-- § 294 Abs 1 BAO: Darf die Behörde ändern oder zurücknehmen? Lit a oder b genügen; ein Vorbehalt von Widerruf
    oder Bedingungen öffnet den Weg nur nach den Regeln des Vorbehalts (`offen`). `zeit`: `zeitgrenze302`.
    * @key 10003940/p294/abs1/satz1
    * @key 10003940/p294/abs1/lita
    * @key 10003940/p294/abs1/litb -/
def aenderungZulaessig294 (b : Beguenstigung) (zeit : Wertung) : Wertung :=
  (if b.verhaeltnisseGeaendert || b.unrichtigeAngaben then Wertung.ja
    else if b.widerrufOderBedingungVorbehalten then .offen else .nein).und zeit

/-- § 294 Abs 2 BAO: Darf rückwirkend ohne Zustimmung geändert werden? „Nur“ bei wissentlich unwahren Angaben oder
    Herbeiführung durch eine strafbare Handlung; `abs1`: die Änderung ist nach Abs 1 zulässig
    (`aenderungZulaessig294`).
    * @key 10003940/p294/abs2 -/
def rueckwirkendOhneZustimmung (abs1 : Wertung) (wissentlichUnwahr strafbareHandlung : Bool) : Wertung :=
  abs1.und (Wertung.ofBool (wissentlichUnwahr || strafbareHandlung))

/-- § 294 Abs 1 und 2.
    * @key 10003940/p294/abs1/satz1
    * @key 10003940/p294/abs2 -/
theorem bao_beguenstigung_beispiele :
    aenderungZulaessig294 ⟨false, false, false⟩ .ja = .nein ∧ aenderungZulaessig294 ⟨true, false, false⟩ .ja = .offen ∧
    aenderungZulaessig294 ⟨false, true, false⟩ .ja = .ja ∧ aenderungZulaessig294 ⟨false, false, true⟩ .ja = .ja ∧
    aenderungZulaessig294 ⟨true, true, false⟩ .ja = .ja ∧ aenderungZulaessig294 ⟨false, true, false⟩ .nein = .nein ∧
    rueckwirkendOhneZustimmung .ja false false = .nein ∧ rueckwirkendOhneZustimmung .ja true false = .ja ∧
    rueckwirkendOhneZustimmung .ja false true = .ja ∧ rueckwirkendOhneZustimmung .offen true false = .offen ∧
    rueckwirkendOhneZustimmung .nein true true = .nein := by decide

/-! ## Zuständigkeit (§§ 294 Abs 4, 295 Abs 5, 295a Abs 2) -/

/-- Zuständige Behörde. -/
inductive Behoerde where
  | erlassendeOderVorUebergangZustaendige
  | zuletztZustaendige
  deriving DecidableEq, Repr

/-- § 294 Abs 4, § 295 Abs 5 und § 295a Abs 2 BAO: die für den Bescheid zuständige (oder vor dem Übergang durch
    Bescheid- oder Säumnisbeschwerde zuständig gewesene) Behörde, bei Übergang auf eine andere die zuletzt
    zuständig gewordene.
    * @key 10003940/p294/abs4/satz1
    * @key 10003940/p294/abs4/satz2
    * @key 10003940/p295/abs5/satz1
    * @key 10003940/p295/abs5/satz2
    * @key 10003940/p295a/abs2/satz1
    * @key 10003940/p295a/abs2/satz2 -/
def zustaendigeBehoerde (zustaendigkeitUebergegangen : Bool) : Behoerde :=
  if zustaendigkeitUebergegangen then .zuletztZustaendige else .erlassendeOderVorUebergangZustaendige

/-- Die Zuständigkeit folgt dem Übergang.
    * @key 10003940/p295/abs5/satz2 -/
theorem bao_zustaendig_beispiele :
    zustaendigeBehoerde true = .zuletztZustaendige ∧
    zustaendigeBehoerde false = .erlassendeOderVorUebergangZustaendige := by decide

/-! ## Abgeleitete Bescheide (§ 295) -/

/-- Von welchem Bescheid der Bescheid abgeleitet ist oder sonst abhängt. -/
inductive Grundlage where
  | feststellungsbescheid
  | abgabenMessZerlegungsZuteilungsbescheid
  | bescheid48
  /-- Ein anderer Bescheid, dessen Änderung den Spruch geändert hätte (Abs 3). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was zu geschehen hat. -/
inductive Folge295 where
  | ersetzenOderAufheben
  | aufhebenOderInsoweitAendern
  | aendernOderAufheben
  /-- Die Zeitgrenze (Verjährung) lässt die Änderung nicht mehr zu. -/
  | verfristet
  | offen
  | nichts
  deriving DecidableEq, Repr

/-- § 295 Abs 1 bis 3 BAO: `grundlageGeaendert`: der Grundlagenbescheid wurde nachträglich erlassen, geändert oder
    aufgehoben. Die Rechtskraft des abgeleiteten Bescheides hindert nie; `zeit`: Zeitgrenze (`zeitgrenze302`),
    die nach Abs 2a unerheblich ist.
    * @key 10003940/p295/abs1/satz1
    * @key 10003940/p295/abs2
    * @key 10003940/p295/abs2a
    * @key 10003940/p295/abs3/satz1 -/
def folge295 (g : Grundlage) (grundlageGeaendert _rechtskraeftig : Bool) (zeit : Wertung) : Folge295 :=
  if !grundlageGeaendert then .nichts
  else match g, zeit with
    | .bescheid48, _ => .aufhebenOderInsoweitAendern
    | _, .nein => .verfristet
    | _, .offen => .offen
    | .feststellungsbescheid, .ja | .abgabenMessZerlegungsZuteilungsbescheid, .ja => .ersetzenOderAufheben
    | .sonstiger, .ja => .aendernOderAufheben

/-- § 295 Abs 1 Satz 2 und Abs 3 Satz 2 BAO: Die Behörde darf warten, bis der Grundlagenbescheid rechtskräftig
    ist (Ermessen; bei Abs 2a nicht vorgesehen).
    * @key 10003940/p295/abs1/satz2
    * @key 10003940/p295/abs3/satz2 -/
def wartenErlaubt (g : Grundlage) : Bool := g != .bescheid48

/-- § 295 Abs 1 bis 3: Die Rechtskraft ist unerheblich; die Verjährung nur bei Abs 2a.
    * @key 10003940/p295/abs1/satz1
    * @key 10003940/p295/abs2a -/
theorem bao293_abgeleiteter_ohne_rechtskraft :
    (∀ g geaendert zeit, folge295 g geaendert true zeit = folge295 g geaendert false zeit) ∧
    folge295 .feststellungsbescheid true true .ja = .ersetzenOderAufheben ∧
    folge295 .feststellungsbescheid true true .nein = .verfristet ∧
    folge295 .feststellungsbescheid true true .offen = .offen ∧
    folge295 .bescheid48 true true .nein = .aufhebenOderInsoweitAendern ∧
    folge295 .sonstiger true true .ja = .aendernOderAufheben ∧
    folge295 .abgabenMessZerlegungsZuteilungsbescheid true false .ja = .ersetzenOderAufheben ∧
    folge295 .feststellungsbescheid false true .ja = .nichts ∧ wartenErlaubt .bescheid48 = false ∧
    wartenErlaubt .feststellungsbescheid = true :=
  ⟨fun _ _ _ => rfl, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide⟩

/-- Angaben des Antrags nach § 295 Abs 4. -/
structure Antrag295 where
  bezeichnungDesBescheides : Bool
  bezeichnungDerZurueckweisung : Bool
  angabenZurRechtzeitigkeit : Bool

/-- § 295 Abs 4 Satz 1, 2 und 5 BAO: Lage nach Zurückweisung der Beschwerde gegen ein Dokument, das Form und Inhalt
    eines Feststellungsbescheides (oder eines Nichtfeststellungsbescheides) hat, aber kein Bescheid ist: Auf Antrag
    sind darauf gestützte Bescheide aufzuheben oder insoweit zu ändern, als sie sich darauf stützen; Antrag binnen
    eines Jahres ab Rechtskraft. Ein Antrag vor Rechtskraft ist nicht geregelt (`offen`).
    * @key 10003940/p295/abs4/satz1
    * @key 10003940/p295/abs4/strich1
    * @key 10003940/p295/abs4/strich2
    * @key 10003940/p295/abs4/satz2
    * @key 10003940/p295/abs4/satz5
    * @key 10003940/p295/abs4/z1
    * @key 10003940/p295/abs4/z2
    * @key 10003940/p295/abs4/z3 -/
def antrag295_4 (k : Kalender) (dokumentWarFeststellungsForm zurueckgewiesenWeilKeinBescheid stuetztSich : Bool)
    (rechtskraft : Datum) (antrag : Tag) (inhalt : Antrag295) : Wertung :=
  if !(dokumentWarFeststellungsForm && zurueckgewiesenWeilKeinBescheid && stuetztSich) then .nein
  else if antrag < tagNr rechtskraft.jahr rechtskraft.monat rechtskraft.tag then .offen
  else if fristEnde k (.jahre 1) rechtskraft < antrag then .nein
  else if inhalt.bezeichnungDesBescheides && inhalt.bezeichnungDerZurueckweisung && inhalt.angabenZurRechtzeitigkeit
    then .ja
  else .offen

/-- § 295 Abs 4 Satz 3 und 4 BAO: Steht der Verjährung eine dieser Ausnahmen entgegen? Satz 3: die neue
    Festsetzung übernimmt Feststellungen des ersetzenden Bescheides und ergeht binnen eines Jahres ab Aufhebung.
    Satz 4: gegen den ersetzenden Bescheid wurde fristgerecht Beschwerde erhoben und die Festsetzung hängt von ihr
    ab (Lesart zu ‚sinngemäß‘, siehe Kopf).
    * @key 10003940/p295/abs4/satz3
    * @key 10003940/p295/abs4/satz4 -/
def verjaehrungHindertNicht (k : Kalender) (uebernimmtFeststellungen : Bool) (aufhebung : Datum)
    (festsetzung : Tag) (fristgerechteBeschwerde haengtVonBeschwerdeAb : Bool) : Bool :=
  (uebernimmtFeststellungen && decide (festsetzung ≤ fristEnde k (.jahre 1) aufhebung)) ||
    (fristgerechteBeschwerde && haengtVonBeschwerdeAb)

/-- § 295 Abs 4: Rechtskraft am 3. März 2027: Antrag bis 3. März 2028. Ein unvollständiger Antrag bleibt offen
    (Mängelbehebung nach § 85).
    * @key 10003940/p295/abs4/satz2
    * @key 10003940/p295/abs4/satz3
    * @key 10003940/p295/abs4/satz4 -/
theorem bao293_antrag295_4_beispiele :
    antrag295_4 kalender2026 true true true ⟨2027, 3, 3⟩ (tagNr 2028 3 3) ⟨true, true, true⟩ = .ja ∧
    antrag295_4 kalender2026 true true true ⟨2027, 3, 3⟩ (tagNr 2028 3 4) ⟨true, true, true⟩ = .nein ∧
    antrag295_4 kalender2026 true true true ⟨2027, 3, 3⟩ (tagNr 2027 3 3) ⟨true, true, true⟩ = .ja ∧
    antrag295_4 kalender2026 true true true ⟨2027, 3, 20⟩ (tagNr 2027 4 1) ⟨true, true, true⟩ = .ja ∧
    antrag295_4 kalender2026 true true true ⟨2027, 3, 3⟩ (tagNr 2027 3 2) ⟨true, true, true⟩ = .offen ∧
    antrag295_4 kalender2026 true true true ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, false, true⟩ = .offen ∧
    antrag295_4 kalender2026 false true true ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, true, true⟩ = .nein ∧
    antrag295_4 kalender2026 true false true ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, true, true⟩ = .nein ∧
    antrag295_4 kalender2026 true true false ⟨2027, 3, 3⟩ (tagNr 2027 6 1) ⟨true, true, true⟩ = .nein ∧
    verjaehrungHindertNicht kalender2026 true ⟨2027, 3, 3⟩ (tagNr 2028 3 3) false false = true ∧
    verjaehrungHindertNicht kalender2026 true ⟨2027, 3, 3⟩ (tagNr 2028 3 4) false false = false ∧
    verjaehrungHindertNicht kalender2026 false ⟨2027, 3, 3⟩ (tagNr 2027 6 1) false false = false ∧
    verjaehrungHindertNicht kalender2026 false ⟨2027, 3, 3⟩ (tagNr 2030 6 1) true true = true ∧
    verjaehrungHindertNicht kalender2026 false ⟨2027, 3, 3⟩ (tagNr 2030 6 1) true false = false := by
  decide +kernel

/-! ## Rückwirkende Ereignisse (§ 295a) -/

/-- § 295a Abs 1 BAO: Ist die Änderung möglich (Ermessen, „kann“; auf Antrag oder von Amts wegen, insoweit)?
    Das Ereignis muss Wirkung für die Vergangenheit haben und nach dem Bescheid eintreten (VwGH Ro 2023/15/0016).
    `zeit`: `zeitgrenze302`.
    * @key 10003940/p295a/abs1 -/
def aenderung295aMoeglich (rueckwirkendesEreignis : Wertung) (bescheid ereignis : Tag) (zeit : Wertung) : Wertung :=
  if ereignis ≤ bescheid then .nein else rueckwirkendesEreignis.und zeit

/-- § 295a: Ein Ereignis vor oder am Tag des Bescheides genügt nicht.
    * @key 10003940/p295a/abs1 -/
theorem bao293_rueckwirkung295a_beispiele :
    aenderung295aMoeglich .ja 100 101 .ja = .ja ∧ aenderung295aMoeglich .ja 100 100 .ja = .nein ∧
    aenderung295aMoeglich .ja 100 99 .ja = .nein ∧ aenderung295aMoeglich .nein 100 101 .ja = .nein ∧
    aenderung295aMoeglich .offen 100 101 .ja = .offen ∧ aenderung295aMoeglich .ja 100 101 .nein = .nein := by decide

end AustrianLawLean.BAO.Berichtigung293
