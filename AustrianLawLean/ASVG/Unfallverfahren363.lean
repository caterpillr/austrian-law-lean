import AustrianLawLean.ASchG.Arbeitnehmerpflichten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Unfallmeldung, Erhebung und Mitwirkung (§§ 362a bis 366 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 362a (`NOR40151867`), § 363 (`NOR40264362`), § 364 (`NOR40049809`), § 365 (`NOR40264364`), § 366 (`NOR40191780`).

Wann ein Arbeitsunfall nach § 363 Abs 1 zu melden ist und bis wann, rechnet schon `ASchG.Arbeitnehmerpflichten`; dieses Modul verwendet das und
ergänzt die Meldung der Berufskrankheit, des Arztes, der Schulen und Kindergärten, die Form sowie die Erhebung und Mitwirkung.

Zitate:
* **§ 363 Abs 1 ASVG:** „haben jeden Arbeitsunfall, durch den eine unfallversicherte Person getötet oder mehr als drei Tage völlig oder teilweise arbeitsunfähig geworden ist, längstens binnen fünf Tagen dem zuständigen Träger der Unfallversicherung zu melden.“
* **§ 363 Abs 4 ASVG:** „durch den eine nach § 8 Abs. 1 Z 3 lit. h, i oder l unfallversicherte Person getötet oder körperlich geschädigt worden ist“
* **§ 366 Abs 2 ASVG:** „Dies darf jedoch nur geschehen, wenn die Anordnung unter Androhung der Säumnisfolgen und mit Setzung einer angemessenen Frist vorgenommen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz; § 363: 5 Treffer, § 366: 2, § 364 und § 365: 0 unter der Norm; § 362a: 0; VwGH und VfGH nicht abgefragt).
* OGH RS0083727 (`ECLI:AT:OGH0002:1994:RS0083727`): Unfallsanzeige im Sinn des § 86 Abs 4 ist jede Mitteilung, die ein Feststellungsverfahren ermöglicht.
* OGH RS0085511 (`ECLI:AT:OGH0002:1990:RS0085511`): § 366 ist eine Duldungspflicht, die nicht erzwungen werden kann, deren Verletzung aber die Leistung berühren kann.
* OGH RS0085509 (`ECLI:AT:OGH0002:1926:RS0085509`, zum alten Unfallversicherungsrecht, Analogie): Die Anzeigepflicht ist erst mit dem Einlangen erfüllt.

## Befunde

* **Schulen und Kindergärten melden schon jede Verletzung (`asvg_meldung_schule_jede_verletzung`):** Für Unfälle von Schülern, Studierenden und von Kindern im letzten Kindergartenjahr vor der Schulpflicht (ab 16 Stunden) gibt es keine Schwelle von mehr als drei Tagen wie beim Arbeitsunfall.

## Annahmen und Lesarten

* Der Beginn der fünf Tage bei Arzt, Berufskrankheit und Schulunfall ist Eingabe. Nach dem fünften Tag ist das Ergebnis offen, soweit ein Ende am freien
  Tag nicht sicher rückt, sonst verspätet.
* Ob der Verdacht einer Berufskrankheit begründet ist, ist Wertung.
* Wurde die Anordnung nicht befolgt, ohne dass Säumnisfolgen angedroht und eine angemessene Frist gesetzt wurde, darf der Träger nicht allein auf den
  festgestellten Sachverhalt entscheiden.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Geltung

Gerechnet ist die geltende Fassung. Laut RIS gilt: § 362a seit 1. Jänner 2014, § 363 seit 1. März 2024, § 364 seit 2004, § 365 seit 1. Juli 2021, § 366 seit 1. Jänner 2017. Frühere Fassungen sind nicht gelesen. `rechtzeitigGemeldet` antwortet für einen Beginn vor dem 1. März 2024 offen; die Funktionen ohne Datum rechnen die geltende Fassung.

## Nicht modelliert

* @nicht-modelliert 10008147/p364/t1: Ermittlungspflicht des Trägers nach der Meldung, ohne eigene Rechtsfolge im Text.
* @nicht-modelliert 10008147/p365/abs2/satz1: Ort und Eile der Erhebung.
* @nicht-modelliert 10008147/p365/abs2/satz2: Beiziehung der versehrten Person „nach Möglichkeit“.
* @nicht-modelliert 10008147/p365/abs2/satz5: Mitteilung des Ergebnisses „sobald wie möglich“.
* @nicht-modelliert 10008147/p365/abs3: Vorbehalt anderer Gesetze.
* @nicht-modelliert 10008147/p366/abs3/satz1: Ermessen, eine gutächtliche Äußerung einzuholen.
* @nicht-modelliert 10008147/p363/abs3/s1: Datenübermittlung auf automatisiertem Weg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 362a bis 366 ASVG, OGH RS0083727, RS0085511 | `asvg_meldung_schule_jede_verletzung`, `asvg_saeumnis_nur_mit_androhung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Unfallverfahren363

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## § 363 -/

/-- Was passiert ist. -/
inductive Ereignis where
  /-- Arbeitsunfall (Abs 1); Tage der Arbeitsunfähigkeit nach dem Unfalltag. -/
  | arbeitsunfall (gestorben : Bool) (tageArbeitsunfaehig : Nat)
  /-- Berufskrankheit (Abs 1 Satz 2). -/
  | berufskrankheit
  /-- Ärztlicher Befund, der den Verdacht einer Berufskrankheit rechtfertigt (Abs 2). -/
  | aerztlicherVerdacht (begruendet : Wertung)
  /-- Unfall eines Schülers, Studierenden oder Kindes (Abs 4) im Sinn des § 175 Abs 4 oder 5 bzw § 176 Abs 1 Z 11 oder 12. -/
  | schulunfall (getoetetOderGeschaedigt : Bool)
  /-- Berufskrankheit eines solchen Teilversicherten (Abs 4 Satz 2). -/
  | schulBerufskrankheit
  deriving DecidableEq, Repr

/-- § 363 Abs 1, 2 und 4: Ist zu melden? Beim Arbeitsunfall genau drei Tage offen.
    @key 10008147/p363/abs1/satz1
    @key 10008147/p363/abs1/satz2
    @key 10008147/p363/abs2/satz1
    @key 10008147/p363/abs4/satz1
    @key 10008147/p363/abs4/satz2 -/
def meldepflichtig : Ereignis → Wertung
  | .arbeitsunfall g t => ASchG.Arbeitnehmerpflichten.unfallVersicherungMelden g t
  | .berufskrankheit | .schulBerufskrankheit => ja
  | .aerztlicherVerdacht v => v
  | .schulunfall s => ofBool s

/-- Wer meldet. -/
inductive Meldender where
  | dienstgeber
  | beschaeftiger
  | arzt
  | schuleOderKindergarten
  deriving DecidableEq, Repr

/-- § 363 Abs 1 Satz 3: Wer meldet beim Dienstnehmer? Bei Arbeitskräfteüberlassung der Beschäftiger.
    @key 10008147/p363/abs1/satz3 -/
def meldenderDienst (ueberlassen : Bool) : Meldender := if ueberlassen then .beschaeftiger else .dienstgeber

/-- § 363: Wer meldet das Ereignis? -/
def meldender (e : Ereignis) (ueberlassen : Bool) : Meldender :=
  match e with
  | .arbeitsunfall _ _ | .berufskrankheit => meldenderDienst ueberlassen
  | .aerztlicherVerdacht _ => .arzt
  | .schulunfall _ | .schulBerufskrankheit => .schuleOderKindergarten

/-- § 363 Abs 1, 2 und 4: Rechtzeitig? Fünf Tage ab `beginn` (Unfall, Beginn der Krankheit, Feststellung des Arztes); beim Arbeitsunfall wie in
    `ASchG.Arbeitnehmerpflichten`. `none`, wenn die Meldung vor dem Beginn liegt; offen bei einem Beginn vor dem 1. März 2024 (Stand des § 363). -/
def rechtzeitigGemeldet (e : Ereignis) (beginn gemeldet : Datum) : Option Wertung :=
  if gemeldet.lt beginn then none else
  if beginn.lt ⟨2024, 3, 1⟩ then some offen else
  match e with
  | .arbeitsunfall _ _ => ASchG.Arbeitnehmerpflichten.unfallmeldungRechtzeitig beginn gemeldet
  | _ => some (rechtzeitigMitOderOhneVerschiebung (beginn.plusTage 5) gemeldet)

/-- § 363 Abs 2 Satz 2: Vergütung für den Arzt in Cent.
    @key 10008147/p363/abs2/satz2 -/
def arztVerguetungCent : Nat := 581

/-- § 363 Abs 2 Satz 3: Geldstrafe bis (Cent), Ersatzfreiheitsstrafe bis (Tage), wenn der Arzt nicht oder nicht rechtzeitig meldet; `none`, wenn er nach
    anderen Vorschriften strenger bestraft wird.
    @key 10008147/p363/abs2/satz3 -/
def arztStrafrahmen (nichtOderVerspaetet strengerStrafbar : Bool) : Option (Nat × Nat) :=
  if nichtOderVerspaetet && !strengerStrafbar then some (44000, 14) else none

/-- Die Stelle, an die der Träger weiterleitet. -/
inductive Aufsicht where
  | arbeitsinspektorat
  | landForstInspektion
  deriving DecidableEq, Repr

/-- § 363 Abs 3 Z 1 und 2: Weiterleitung der Meldung, wenn der Dienstnehmer eines Betriebs dem Wirkungsbereich einer Inspektion unterliegt; sonst
    nennt der Absatz niemanden.
    @key 10008147/p363/abs3/satz1
    @key 10008147/p363/abs3/z1
    @key 10008147/p363/abs3/z2 -/
def weiterleitenAn (arbeitsinspektionZustaendig landForstZustaendig : Bool) : List Aufsicht :=
  (if arbeitsinspektionZustaendig then [.arbeitsinspektorat] else []) ++ (if landForstZustaendig then [.landForstInspektion] else [])

/-- Wie gemeldet wird. -/
inductive Form where
  | elektronisch
  | schriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- § 363 Abs 5: Genügt die Form? Vorrangig elektronisch, jedenfalls schriftlich.
    @key 10008147/p363/abs5 -/
def formGenuegt : Form → Bool
  | .elektronisch | .schriftlich => true
  | .muendlich => false

/-! ## §§ 362a, 365: Vernehmung und behördliche Erhebung -/

/-- § 362a Abs 1 und 2: Der Träger kann vernehmen; folgt die Person der Ladung nicht oder verweigert sie die Aussage, kann er das Bezirksgericht
    ersuchen, das entsprechen muss. Ob das Gericht vernehmen muss, hängt am Ersuchen.
    @key 10008147/p362a/abs1/satz1
    @key 10008147/p362a/abs1/satz2
    @key 10008147/p362a/abs2 -/
def gerichtMussVernehmen (ladungNichtBefolgtOderAussageVerweigert ersuchtDasGericht : Bool) : Bool :=
  ladungNichtBefolgtOderAussageVerweigert && ersuchtDasGericht

/-- Wer den Unfall behördlich erhebt. -/
inductive Erhebungsbehoerde where
  | bezirksverwaltungsbehoerde
  | bundesministerWirtschaft
  deriving DecidableEq, Repr

/-- § 365 Abs 1: Behördlich erhoben wird nur auf Antrag des Unfallversicherungsträgers; bei Betrieben unter Aufsicht der Bergbehörde beim
    Bundesministerium.
    @key 10008147/p365/abs1 -/
def erhebungsbehoerde (antragDesTraegers bergbehoerde : Bool) : Option Erhebungsbehoerde :=
  if antragDesTraegers then
    some (if bergbehoerde then .bundesministerWirtschaft else .bezirksverwaltungsbehoerde)
  else none

/-- Wer von der Erhebung zu verständigen ist. -/
inductive Beteiligte where
  | unfallversicherungstraeger
  | inspektion
  | dienstgeber
  | betriebsrat
  deriving DecidableEq, Repr

/-- § 365 Abs 2: Verständigt werden Träger und Inspektion, bei einem Unfall eines Dienstnehmers auch Dienstgeber und Betriebsrat; sie können sich
    beteiligen.
    @key 10008147/p365/abs2/satz3
    @key 10008147/p365/abs2/satz4 -/
def zuVerstaendigen (dienstnehmerBetroffen : Bool) : List Beteiligte :=
  [.unfallversicherungstraeger, .inspektion] ++ (if dienstnehmerBetroffen then [.dienstgeber, .betriebsrat] else [])

/-! ## § 366: Mitwirkung -/

/-- Umstände um eine Anordnung zur Untersuchung. -/
structure Anordnung where
  /-- Die Anordnung wurde befolgt. -/
  befolgt : Bool
  /-- Säumnisfolgen wurden angedroht. -/
  angedroht : Bool
  /-- Eine angemessene Frist wurde gesetzt. -/
  fristAngemessen : Wertung := .offen
  /-- Glaubhaft gemacht: ohne Verschulden durch ein unvorhergesehenes oder unabwendbares Ereignis verhindert. -/
  unverschuldetVerhindert : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 366 Abs 2: Darf der Träger seiner Entscheidung den Sachverhalt, soweit festgestellt, zugrunde legen („kann“)? Nur bei Nichtbefolgung nach
    Androhung mit angemessener Frist; bei unverschuldeter Verhinderung ist die Anordnung aufzuheben.
    @key 10008147/p366/abs1
    @key 10008147/p366/abs2/satz1
    @key 10008147/p366/abs2/satz2
    @key 10008147/p366/abs2/satz3 -/
def darfNachAktenlage (a : Anordnung) : Wertung :=
  und (ofBool (!a.befolgt && a.angedroht)) (und a.fristAngemessen (nicht a.unverschuldetVerhindert))

/-- § 366 Abs 3 Satz 2: Dem Antrag des Arbeitsinspektionsarztes auf weitere Ermittlungen hat der Träger zu entsprechen.
    @key 10008147/p366/abs3/satz2 -/
def weitereErmittlungenPflicht (antragArbeitsinspektionsarzt : Bool) : Wertung :=
  if antragArbeitsinspektionsarzt then ja else offen

/-- § 366 Abs 4 Satz 1: Muss der Pensionsversicherungsträger eine berufskundliche Beurteilung durchführen? Zur Zumutbarkeit der beruflichen
    Rehabilitation, soweit die ärztliche Untersuchung sie nicht schon klärt.
    @key 10008147/p366/abs4/satz1 -/
def berufskundlicheBeurteilung (frageZumutbarkeit aerztlichGeklaert : Bool) : Bool := frageZumutbarkeit && !aerztlichGeklaert

/-- § 366 Abs 4 Satz 2: Können die Feststellungen nach § 367 Abs 4 Z 1 wegen mangelnder Mitwirkung nicht getroffen werden, gilt der Pensionsantrag
    als Antrag auf Feststellung der Invalidität oder Berufsunfähigkeit.
    @key 10008147/p366/abs4/satz2 -/
def giltAlsFeststellungsantrag (feststellungenUnmoeglichWegenMitwirkung : Bool) : Wertung :=
  if feststellungenUnmoeglichWegenMitwirkung then ja else nein

/-! ## Sätze -/

/-- Schulen melden jede körperliche Schädigung, Dienstgeber erst bei mehr als drei Tagen Arbeitsunfähigkeit. -/
theorem asvg_meldung_schule_jede_verletzung :
    meldepflichtig (.schulunfall true) = ja ∧ meldepflichtig (.arbeitsunfall false 2) = nein ∧
    meldepflichtig (.arbeitsunfall false 3) = offen ∧ meldepflichtig (.arbeitsunfall false 4) = ja ∧
    meldepflichtig (.arbeitsunfall true 0) = ja ∧ meldepflichtig .berufskrankheit = ja ∧ meldepflichtig .schulBerufskrankheit = ja ∧
    meldepflichtig (.schulunfall false) = nein ∧ meldepflichtig (.aerztlicherVerdacht offen) = offen ∧
    meldepflichtig (.aerztlicherVerdacht nein) = nein := by decide

/-- Ohne Androhung und angemessene Frist darf nicht nach Aktenlage entschieden werden; die unverschuldete Verhinderung hebt die Anordnung auf. -/
theorem asvg_saeumnis_nur_mit_androhung :
    darfNachAktenlage ⟨false, true, ja, nein⟩ = ja ∧ darfNachAktenlage ⟨false, false, ja, nein⟩ = nein ∧
    darfNachAktenlage ⟨true, true, ja, nein⟩ = nein ∧ darfNachAktenlage ⟨false, true, nein, nein⟩ = nein ∧
    darfNachAktenlage ⟨false, true, offen, nein⟩ = offen ∧ darfNachAktenlage ⟨false, true, ja, ja⟩ = nein ∧
    darfNachAktenlage ⟨false, true, ja, offen⟩ = offen := by decide

/-- Fünf Tage: Arzt ab der Feststellung, Arbeitsunfall wie in der Aufzeichnung der Meldung; die Vergütung und der Strafrahmen. -/
theorem asvg_meldung_frist :
    rechtzeitigGemeldet (.aerztlicherVerdacht ja) ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ = some ja ∧
    rechtzeitigGemeldet (.aerztlicherVerdacht ja) ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some nein ∧
    rechtzeitigGemeldet .berufskrankheit ⟨2027, 3, 8⟩ ⟨2027, 3, 15⟩ = some offen ∧
    rechtzeitigGemeldet (.arbeitsunfall true 0) ⟨2027, 3, 10⟩ ⟨2027, 3, 16⟩ = some offen ∧
    rechtzeitigGemeldet (.arbeitsunfall true 0) ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ = some ja ∧
    rechtzeitigGemeldet .schulBerufskrankheit ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none ∧
    arztVerguetungCent = 581 ∧ arztStrafrahmen true false = some (44000, 14) ∧ arztStrafrahmen true true = none ∧
    arztStrafrahmen false false = none := by decide +kernel

theorem asvg_unfallverfahren_weitere :
    meldender .berufskrankheit true = .beschaeftiger ∧ meldender (.arbeitsunfall true 0) false = .dienstgeber ∧
    meldender (.aerztlicherVerdacht ja) true = .arzt ∧ meldender (.schulunfall true) true = .schuleOderKindergarten ∧
    weiterleitenAn true false = [.arbeitsinspektorat] ∧ weiterleitenAn false true = [.landForstInspektion] ∧ weiterleitenAn false false = [] ∧
    formGenuegt .elektronisch = true ∧ formGenuegt .schriftlich = true ∧ formGenuegt .muendlich = false ∧
    gerichtMussVernehmen true true = true ∧ gerichtMussVernehmen true false = false ∧ gerichtMussVernehmen false true = false ∧
    erhebungsbehoerde true false = some .bezirksverwaltungsbehoerde ∧ erhebungsbehoerde true true = some .bundesministerWirtschaft ∧
    erhebungsbehoerde false false = none ∧ zuVerstaendigen true = [.unfallversicherungstraeger, .inspektion, .dienstgeber, .betriebsrat] ∧
    zuVerstaendigen false = [.unfallversicherungstraeger, .inspektion] ∧
    weitereErmittlungenPflicht true = ja ∧ weitereErmittlungenPflicht false = offen ∧ berufskundlicheBeurteilung true false = true ∧
    berufskundlicheBeurteilung true true = false ∧ berufskundlicheBeurteilung false false = false ∧
    giltAlsFeststellungsantrag true = ja ∧ giltAlsFeststellungsantrag false = nein := by decide

/-- Vor dem Stand des § 363 (1. März 2024) offen, ab dann gerechnet. -/
theorem asvg_meldung_stand :
    rechtzeitigGemeldet .berufskrankheit ⟨2024, 2, 29⟩ ⟨2024, 3, 1⟩ = some offen ∧
    rechtzeitigGemeldet .berufskrankheit ⟨2024, 3, 1⟩ ⟨2024, 3, 2⟩ = some ja := by decide +kernel

end AustrianLawLean.ASVG.Unfallverfahren363
