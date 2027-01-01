import AustrianLawLean.GSVG.KvAnspruch
import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.GSVG.KvVorsorge

/-!
# BSVG: Krankenversicherung, Versicherungsfälle, Anspruch, Angehörige und Dauer (§§ 74 bis 79, 80a, 84)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 74 (`NOR40150974`),
§ 75 (`NOR40242784`), § 75a (`NOR40006097`), § 76 (`NOR40241535`), § 76a (`NOR40178515`), § 77 (`NOR40110713`),
§ 78 (`NOR40275090`), § 79 (`NOR40006101`), § 80a (`NOR40061346`), § 84 (`NOR40110716`).

Ergänzend gelesen: § 318 Abs 3 und § 425 BSVG, SVS-Satzung 2027 (AVSV Nr. 83/2026) § 36, GSVG § 83.

Zitate:
* **§ 77 Abs 1 BSVG:** „solange die Voraussetzungen für den Anspruch gegeben sind.“
* **§ 77 Abs 2 BSVG:** „die Erkrankung innerhalb von sechs Wochen nach dem Ende der Anspruchsberechtigung eintritt“.
* **§ 78 Abs 2 Z 1 lit a BSVG:** „sofern er/sie seinen/ihren Lebensunterhalt überwiegend aus dem Ertrag des
  land(forst)wirtschaftlichen Betriebes bestreitet“.
* **§ 84 Abs 1 BSVG:** „für die Dauer der Krankheit ohne zeitliche Begrenzung gewährt.“
* **§ 84 Abs 2 BSVG:** „längstens durch 26 Wochen zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Abweichungen vom GSVG

Kein Ende der Leistungen nach 13 Wochen: Nach dem BSVG läuft die Behandlung desselben Versicherungsfalls ohne
zeitliche Grenze weiter, die Höchstdauer von 26 Wochen gilt nur für die Erkrankung nach dem Ende der Berechtigung. Kein
Anspruch auf Unterstützungsleistung. Der Ehegatte eines Betriebsführers ist nur bei Lebensunterhalt aus dem Betrieb
angehörig. Die Satzung stellt Personen aus dem Betrieb gleich (§ 78 Abs 7 mit § 36 der Satzung). Die Einschränkung auf
keinen arbeitsfähigen Ehegatten im Haushalt steht nur in lit b des Abs 6a (beim Haushalt führen), nicht bei der
Kindererziehung.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: Justiz `BSVG §77`, `§78` je 0 Treffer in den Rechtssätzen; VwGH `BSVG §78` 9 Treffer,
alle gelesen. §§ 74 bis 76a und 84 nicht abgefragt (außer den bei `KvKostenanteil` genannten Sätzen zu §§ 74 und 80).

* VwGH 17. 11. 1992, 91/08/0091 (`ECLI:AT:VWGH:1992:1991080091.X02`): Nach §§ 77, 78 BSVG steht der Anspruch auf
  Leistungen für Angehörige »nur dem Versicherten für sich und seine Angehörigen« zu. Das Modell fragt nur, ob ein
  Anspruch besteht, nicht, wer ihn geltend macht.
* VwGH 19. 12. 2007, 2006/08/0038 (`ECLI:AT:VWGH:2007:2006080038.X01`): Ein Pflegeverhältnis (§ 78 Abs 2 Z 6) kann
  auch konkludent begründet werden; sich um ein Kind »kümmert« reicht ohne gemeinsamen Haushalt nicht. Das Merkmal ist
  Eingabe.

## Spannungen

**Unklarer Satzbau in § 78 Abs 2 Z 1 lit a.** „er/sie“ kann den Ehegatten oder den Pflichtversicherten meinen. Das
Modell fragt beide und gibt `offen`, wenn die Antworten auseinanderfallen.

**Lesart zu § 77 Abs 2 mit § 84 Abs 2 Satz 2:** Der Wortlaut sagt nicht, ab wann die 26 Wochen laufen. Bis 26 Wochen
nach dem Ende der Berechtigung ist die Antwort `ja`, darüber bis 26 Wochen nach Eintritt der Erkrankung `offen`.

**Lesart zu § 77 Abs 1 Satz 2:** Eine bei Versicherungsbeginn schon bestehende Krankheit zählt; für andere Fälle vor dem
Beginn (etwa Mutterschaft) sagt der Absatz nichts, das Ergebnis ist `offen`.

## Befunde

* Wer bei Versicherungsende schon krank ist, wird für dieselbe Krankheit ohne zeitliche Grenze weiterbehandelt
  (`bsvg_behandlung_ohne_grenze`).
* Eine Erkrankung, die erst nach dem Ende eintritt, zählt nur innerhalb von sechs Wochen und höchstens 26 Wochen
  (`bsvg_sechs_wochen`).

## Annahmen

* Die Altersgrenze der Kinder rechnet `GSVG.KvAnspruch.altersgrenze`; der Wortlaut des § 78 Abs 4 und 9 entspricht § 83
  Abs 4 und 9 GSVG. `alter` sind vollendete Jahre.
* Der Ausschluss nach § 78 Abs 8 wegen Pensionsbezugs gilt für am 31. Juli 2009 anspruchsberechtigte Angehörige nicht,
  solange sich der Sachverhalt nicht ändert (§ 318 Abs 3); wie im GSVG, VwGH Ra 2020/08/0178 ist eine **Analogie**.

## Nicht modelliert

@nicht-modelliert p74/abs1/satz1: Einleitung der Aufgabenliste; die Ziffern rechnet `aufgabeDerKrankenversicherung`
@nicht-modelliert p74/abs2/s1: Schlussteil ‚gewährt werden‘; die Folge rechnet `zusaetzlicheMittel`
@nicht-modelliert p74/abs3: Mittelverwendung für Einrichtungen und Niederlassungsförderung; keine Folge für Versicherte
@nicht-modelliert p74/abs4: Mittelverwendung für Forschung; keine Folge für Versicherte
@nicht-modelliert p75/t1/satz1: Einleitung der Leistungsliste; die Ziffern rechnet `leistungenBei`
@nicht-modelliert p75a/t1: Arbeitsunfall und Berufskrankheit schließen den Anspruch aus der Krankenversicherung nicht aus; keine Funktion fragt nach der Ursache
@nicht-modelliert p76/t1/satz1: Einleitung der Versicherungsfälle
@nicht-modelliert p76/z2/satz3: Aufhebungsanmerkung
@nicht-modelliert p78/abs2/satz1: Einleitung der Angehörigenliste; die Glieder rechnet `imKreis`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74 bis 79, 80a, 84 BSVG, SVS-Satzung § 36, VwGH 91/08/0091, 2006/08/0038 | `bsvg_behandlung_ohne_grenze`, `bsvg_sechs_wochen`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.KvAnspruch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG.KvAnspruch (Person NachAchtzehn Ausschlussgrund)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## §§ 74, 75: Aufgaben und Leistungen -/

/-- Aufgaben der Krankenversicherung nach § 74 Abs 1. -/
inductive Aufgabe where
  | frueherkennungUndVolksgesundheit
  | krankheitUndMutterschaft
  | zahnUndKoerperlicheGebrechen
  | medizinischeRehabilitation
  | gesundheitsfoerderungUndPraevention
  deriving DecidableEq, Repr

/-- § 74 Abs 1: die fünf Aufgaben, für die die Krankenversicherung Vorsorge trifft.
    @key p74/abs1/z1
    @key p74/abs1/z2
    @key p74/abs1/z3
    @key p74/abs1/z4
    @key p74/abs1/z5 -/
def aufgabeDerKrankenversicherung : List Aufgabe :=
  [.frueherkennungUndVolksgesundheit, .krankheitUndMutterschaft, .zahnUndKoerperlicheGebrechen,
    .medizinischeRehabilitation, .gesundheitsfoerderungUndPraevention]

/-- § 74 Abs 2: Zusätzlich können Mittel für Festigung der Gesundheit (§ 100) und Krankheitsverhütung (§ 101) gewährt
    werden; ein Anspruch folgt daraus nicht (`offen`), für anderes sagt der Absatz nichts.
    @key p74/abs2/satz1
    @key p74/abs2/z1
    @key p74/abs2/z2 -/
def zusaetzlicheMittel (festigungOderVerhuetung : Bool) : Wertung := if festigungOderVerhuetung then offen else nein

/-- § 74 Abs 5 Satz 1 und 2: Beim Tod eines Versicherten oder Angehörigen kann die Satzung einen Zuschuss zu den
    Bestattungskosten gewähren, höchstens 436,04 Euro (Cent). Ohne Satzungsbetrag `none` (ob die SVS ihn gewährt, ist
    nicht festgestellt).
    @key p74/abs5/satz1
    @key p74/abs5/satz2 -/
def bestattungszuschuss (satzungsbetrag : Option Nat) : Option Nat := satzungsbetrag.map (Nat.min · 43604)

theorem bsvg_bestattung_grenze : bestattungszuschuss (some 43605) = some 43604 ∧ bestattungszuschuss (some 43603) = some 43603 ∧
    bestattungszuschuss none = none := by decide

/-- Versicherungsfälle und Leistungen nach § 75. -/
inductive Leistungsart where
  | jugendlichenUndVorsorgeuntersuchung
  | krankenbehandlung
  | hauskrankenpflege
  | anstaltspflege
  | mutterschaftsleistungen
  deriving DecidableEq, Repr

inductive Grund where
  | frueherkennung
  | krankheit
  | mutterschaft
  deriving DecidableEq, Repr

/-- § 75 Z 1 bis 3: die Leistungen je Grund (Hospiz- und Palliativversorgung gehört zur Krankenbehandlung).
    @key p75/z1
    @key p75/z2
    @key p75/z3 -/
def leistungenBei : Grund → List Leistungsart
  | .frueherkennung => [.jugendlichenUndVorsorgeuntersuchung]
  | .krankheit => [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege]
  | .mutterschaft => [.mutterschaftsleistungen]

theorem bsvg_leistungen_je_grund : leistungenBei .krankheit = [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege] ∧
    leistungenBei .mutterschaft = [.mutterschaftsleistungen] ∧ leistungenBei .frueherkennung = [.jugendlichenUndVorsorgeuntersuchung] ∧
    aufgabeDerKrankenversicherung.length = 5 ∧ zusaetzlicheMittel true = offen ∧ zusaetzlicheMittel false = nein := by decide

/-! ## §§ 76, 76a: Versicherungsfälle -/

/-- § 76 Z 1: Krankheit ist der regelwidrige Körper- oder Geisteszustand, der die Krankenbehandlung notwendig macht; der
    Versicherungsfall tritt mit ihrem Beginn ein.
    @key p76/z1 -/
def istKrankheit (regelwidrigerZustand behandlungNoetig : Wertung) : Wertung := und regelwidrigerZustand behandlungNoetig

/-- § 76 Z 2 Satz 1: Eintritt der Mutterschaft mit dem Beginn der achten Woche vor der voraussichtlichen Entbindung (56
    Tage davor); liegt die Entbindung früher, mit ihr; ohne festgestellten Termin mit dem Beginn der achten Woche vor der
    Entbindung. `none` ohne beide Daten.
    @key p76/z2/satz1 -/
def eintrittMutterschaft (voraussichtlich entbindung : Option Datum) : Option Datum :=
  match voraussichtlich, entbindung with
  | some e, some g => let b := GSVG.KvGeld.tageDavor e 56; some (if g.lt b then g else b)
  | some e, none => some (GSVG.KvGeld.tageDavor e 56)
  | none, some g => some (GSVG.KvGeld.tageDavor g 56)
  | none, none => none

/-- § 76 Z 2 Satz 2: Zusätzlich gilt der Fall für die Zeit als eingetreten, in der ein fach- oder amtsärztliches Zeugnis
    eine Gefährdung von Mutter oder Kind nachweist.
    @key p76/z2/satz2 -/
def vorzeitigEingetreten (gefaehrdungBezeugt : Wertung) : Wertung := GSVG.KvGeld.vorzeitig gefaehrdungBezeugt

theorem bsvg_mutterschaft_eintritt :
    eintrittMutterschaft (some ⟨2027, 6, 26⟩) none = some ⟨2027, 5, 1⟩ ∧
    eintrittMutterschaft (some ⟨2027, 6, 26⟩) (some ⟨2027, 4, 30⟩) = some ⟨2027, 4, 30⟩ ∧
    eintrittMutterschaft (some ⟨2027, 6, 26⟩) (some ⟨2027, 5, 2⟩) = some ⟨2027, 5, 1⟩ ∧
    eintrittMutterschaft none (some ⟨2027, 6, 26⟩) = some ⟨2027, 5, 1⟩ ∧ eintrittMutterschaft none none = none ∧
    vorzeitigEingetreten ja = ja ∧ vorzeitigEingetreten nein = nein ∧
    istKrankheit ja ja = ja ∧ istKrankheit ja nein = nein ∧ istKrankheit offen ja = offen := by decide +kernel

/-- § 76a Abs 1 Satz 1 und 3: Die nicht auf Gewinn gerichtete Spende eines Körperteils ist einer Krankheit gleichzuhalten;
    der Fall umfasst auch die Nachkontrolle nach § 9 OTPG.
    @key p76a/abs1/satz1
    @key p76a/abs1/satz3 -/
def organspendeGleichKrankheit (spendeKoerperteil nichtAufGewinn nachkontrolle : Wertung) : Wertung :=
  oder (und spendeKoerperteil nichtAufGewinn) (und nachkontrolle (und spendeKoerperteil nichtAufGewinn))

/-- § 76a Abs 1 Satz 2: Eintritt mit der ersten ärztlichen Maßnahme vor der Entnahme.
    @key p76a/abs1/satz2 -/
def eintrittOrganspende (ersteMassnahme : Datum) : Datum := ersteMassnahme

/-- § 76a Abs 2: Im grenzüberschreitenden Fall ohne vorgesehene Erstattung durch den ausländischen Träger erbringt der
    Träger der Empfängerin oder des Empfängers die Sachleistungen für die spendende Person wie für eine eigene.
    @key p76a/abs2 -/
def spenderSachleistungVomEmpfaengerTraeger (grenzueberschreitend erstattungDurchAuslaendischenTraeger : Wertung) : Wertung :=
  und grenzueberschreitend (nicht erstattungDurchAuslaendischenTraeger)

theorem bsvg_organspende :
    organspendeGleichKrankheit ja ja nein = ja ∧ organspendeGleichKrankheit ja nein ja = nein ∧
    organspendeGleichKrankheit nein ja ja = nein ∧ eintrittOrganspende ⟨2027, 3, 4⟩ = ⟨2027, 3, 4⟩ ∧
    spenderSachleistungVomEmpfaengerTraeger ja nein = ja ∧ spenderSachleistungVomEmpfaengerTraeger ja ja = nein ∧
    spenderSachleistungVomEmpfaengerTraeger nein nein = nein := by decide +kernel

/-! ## §§ 77, 84: Anspruch und Dauer -/

/-- § 77 Abs 1: Anspruch für sich und die Angehörigen, wenn der Versicherungsfall während der Versicherung eingetreten
    ist, auch über deren Ende hinaus, solange die Voraussetzungen gegeben sind (`voraussetzungen`); eine bei Beginn der
    Versicherung schon bestehende Krankheit zählt. `beginn` und `ende` (letzter Versicherungstag) begrenzen die
    Versicherung, `fallTag` ist der Eintritt des Versicherungsfalls. Tritt ein anderer Fall vor dem Beginn ein: `offen`;
    tritt er nach dem Ende ein: nach Abs 1 nein (dazu `erkrankungNachEnde`).
    @key p77/abs1/satz1
    @key p77/abs1/satz2
    @key p77/abs1/satz3 -/
def anspruch (krankheit : Bool) (beginn : Datum) (ende : Option Datum) (fallTag tag : Datum) (voraussetzungen : Wertung) :
    Wertung :=
  if tag.lt fallTag || tag.lt beginn then nein
  else if ende.any (fun e => e.lt fallTag) then nein
  else if fallTag.lt beginn then (if krankheit then voraussetzungen else offen)
  else voraussetzungen

theorem bsvg_anspruch_grenzen :
    anspruch true ⟨2026, 1, 1⟩ (some ⟨2026, 12, 31⟩) ⟨2026, 12, 31⟩ ⟨2027, 6, 1⟩ ja = ja ∧
    anspruch true ⟨2026, 1, 1⟩ (some ⟨2026, 12, 31⟩) ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ ja = nein ∧
    anspruch true ⟨2026, 1, 1⟩ none ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ ja = ja ∧
    anspruch true ⟨2026, 1, 1⟩ none ⟨2025, 12, 1⟩ ⟨2025, 12, 31⟩ ja = nein ∧
    anspruch false ⟨2026, 1, 1⟩ none ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ ja = offen ∧
    anspruch true ⟨2026, 1, 1⟩ none ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ ja = nein ∧
    anspruch false ⟨2026, 1, 1⟩ none ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ nein = nein := by decide +kernel

/-- Lage, in der die Krankenbehandlung gewährt wird (§ 84 Abs 1 und 2). -/
inductive Lage where
  | waehrendVersicherung
  /-- Krankheit vor dem Ende, derselbe Versicherungsfall. -/
  | selberFallNachEnde
  /-- Erkrankung nach dem Ende innerhalb der Frist des § 77 Abs 2. -/
  | erkrankungNachEnde77Abs2
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 2 (sinngemäß auch für Anstaltspflege, § 89 Abs 1 Satz 2): höchste Dauer in Wochen; `none` heißt ohne
    zeitliche Begrenzung.
    @key p84/abs1
    @key p84/abs2/satz1
    @key p84/abs2/satz2
    @key p89/abs1/satz2 -/
def hoechstwochen : Lage → Option Nat
  | .waehrendVersicherung => none
  | .selberFallNachEnde => none
  | .erkrankungNachEnde77Abs2 => some 26

theorem bsvg_behandlung_ohne_grenze :
    hoechstwochen .selberFallNachEnde = none ∧ hoechstwochen .waehrendVersicherung = none ∧
    hoechstwochen .erkrankungNachEnde77Abs2 = some 26 := by decide

/-- Fälle, für die § 77 Abs 2 gilt: Krankheit und chirurgische oder konservierende Zahnbehandlung. -/
inductive NachEndeFall where
  | krankheit
  | zahn
  | sonstige
  deriving DecidableEq, Repr

/-- § 77 Abs 2 mit § 84 Abs 2 Satz 2: Versicherungsschutz aus Pflichtversicherung oder als Angehörige(r) bestand, die
    Erkrankung tritt innerhalb von sechs Wochen nach dem Ende ein und es gibt keinen anderen Anspruch bei einer
    gesetzlichen Krankenversicherung oder Krankenfürsorge. Höchstens 26 Wochen (Beginn offen, siehe Lesart).
    @key p77/abs2 -/
def erkrankungNachEnde (fall : NachEndeFall) (schutzAusPflichtOderAngehoerig andererAnspruch : Wertung)
    (ende erkrankung tag : Datum) : Wertung :=
  if (fall = .krankheit ∨ fall = .zahn) ∧ ende.lt erkrankung ∧ erkrankung.le (ende.plusTage 42) ∧ erkrankung.le tag then
    let zeit : Wertung := if tag.le (ende.plusTage 182) then ja else if tag.le (erkrankung.plusTage 182) then offen else nein
    alle [schutzAusPflichtOderAngehoerig, nicht andererAnspruch, zeit]
  else nein

theorem bsvg_sechs_wochen :
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 12⟩ ⟨2026, 3, 1⟩ = ja ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 13⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .zahn ja nein ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ ⟨2026, 7, 2⟩ = ja ∧
    erkrankungNachEnde .zahn ja nein ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ ⟨2026, 7, 3⟩ = offen ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 8, 3⟩ = nein ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .sonstige ja nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .krankheit nein nein ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = nein ∧
    erkrankungNachEnde .krankheit ja ja ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 3, 1⟩ = nein := by decide +kernel

/-- Wer für die Weiterbehandlung zuständig ist (§ 84 Abs 3). -/
inductive Traeger where
  | bisheriger
  | neuer
  deriving DecidableEq, Repr

/-- § 84 Abs 3: Wird während der Weiterbehandlung ein Träger nach einem anderen Bundesgesetz zuständig, geht die Zuständigkeit
    für den Versicherungsfall auf ihn über, mit dessen Vorschriften.
    @key p84/abs3 -/
def zustaendig (waehrendLeistung nachAnderemGesetzZustaendig : Bool) : Traeger :=
  if waehrendLeistung && nachAnderemGesetzZustaendig then .neuer else .bisheriger

theorem bsvg_traegerwechsel : zustaendig true true = .neuer ∧ zustaendig true false = .bisheriger ∧
    zustaendig false true = .bisheriger := by decide

/-! ## § 78: Angehörige -/

/-- § 78 Abs 1: gewöhnlicher Aufenthalt im Inland (bei Ausbildung im Ausland nach Abs 9 für Kinder und Enkel trotzdem),
    keine eigene Krankenversicherung oder Krankenfürsorge. Der Wortlaut entspricht § 83 Abs 1 GSVG.
    @key p78/abs1/satz1
    @key p78/abs1/z1
    @key p78/abs1/z2 -/
def grundvoraussetzungen (art : Person) (inland ausbildungImAusland eigeneVersicherung krankenfuersorge : Wertung) : Wertung :=
  GSVG.KvAnspruch.grundvoraussetzungen art inland ausbildungImAusland eigeneVersicherung krankenfuersorge

theorem bsvg_grundvoraussetzungen_wie_gsvg (art : Person) (i a e k : Wertung) :
    grundvoraussetzungen art i a e k = GSVG.KvAnspruch.grundvoraussetzungen art i a e k := rfl

/-- Die Versichertenstellung, aus der sich der Ehegatten-Anspruch ableitet. -/
inductive Versicherter where
  /-- Nach § 2 pflichtversichert. -/
  | pflichtNach2
  /-- Pensionist (§ 4 Z 1) oder Weiterversicherter (§ 8). -/
  | pensionistOderWeiter
  | andere
  deriving DecidableEq, Repr

/-- § 78 Abs 2 Z 1 lit a und b: Ehegatten und eingetragene Partner. Bei Pflichtversicherten nach § 2 nur bei Lebensunterhalt
    überwiegend aus dem Betriebsertrag (wessen, ist unklar: beide Lesarten, sonst `offen`), bei Pensionisten und
    Weiterversicherten ohne diese Bedingung; für andere Versicherte schweigt die Ziffer (`offen`). Abs 6 gilt zusätzlich.
    @key p78/abs2/z1/satz1
    @key p78/abs2/z1/lita
    @key p78/abs2/z1/litb -/
def ehegatteErfasst (versicherter : Versicherter) (partnerLebtVomBetrieb versicherterLebtVomBetrieb : Wertung) : Wertung :=
  match versicherter with
  | .pflichtNach2 => if partnerLebtVomBetrieb = versicherterLebtVomBetrieb then partnerLebtVomBetrieb else offen
  | .pensionistOderWeiter => ja
  | .andere => offen

/-- § 78 Abs 2 Z 2 bis 6 und Abs 10: Kinder und Wahlkinder, Stiefkinder und Enkel in Hausgemeinschaft, Pflegekinder; die
    Ehegatten über `ehegatteErfasst`. Haushaltsführende und Pflegende stehen in Abs 6a und 6b (`offen`).
    @key p78/abs2/z2
    @key p78/abs2/z5
    @key p78/abs2/z6
    @key p78/abs10/satz1
    @key p78/abs10/z1
    @key p78/abs10/z2 -/
def imKreis (art : Person) (ehegatte hausgemeinschaft unentgeltlichOderBewilligt verwandtBisDrittemGradImHaushalt : Wertung) :
    Wertung :=
  if art = .ehegatteOderPartner then ehegatte
  else GSVG.KvAnspruch.imKreis art hausgemeinschaft unentgeltlichOderBewilligt verwandtBisDrittemGradImHaushalt

/-- § 78 Abs 2 Schlussteil: fortbestehende Hausgemeinschaft wie nach § 83 Abs 2 GSVG.
    @key p78/abs2/s1 -/
def hausgemeinschaft (lebtImHaushalt voruebergehendAusbildungHeilbehandlung obsorgeDritter : Wertung) : Wertung :=
  GSVG.KvAnspruch.hausgemeinschaft lebtImHaushalt voruebergehendAusbildungHeilbehandlung obsorgeDritter

/-- § 78 Abs 3: Stiefkind wie nach § 83 Abs 3 GSVG.
    @key p78/abs3/satz1
    @key p78/abs3/satz2 -/
def stiefkind (leiblichesKindDesPartners abstammtVonVersichertem : Bool) : Bool :=
  GSVG.KvAnspruch.stiefkind leiblichesKindDesPartners abstammtVonVersichertem

/-- § 78 Abs 4 und 9: bis 18 ohne weiteres, danach Ausbildung bis 27 (Ausland nach Abs 9 zählt), erwerbsunfähig
    unbefristet, erwerbslos 24 Monate, EU-Programm bis 27.
    @key p78/abs4/satz1
    @key p78/abs4/satz2
    @key p78/abs4/z1/satz1
    @key p78/abs4/z1/lita
    @key p78/abs4/z1/litb
    @key p78/abs4/z2/satz1
    @key p78/abs4/z2/lita
    @key p78/abs4/z2/litb
    @key p78/abs4/z3
    @key p78/abs4/s1
    @key p78/abs9 -/
def altersgrenze (alter : Nat) (n : NachAchtzehn) : Wertung := GSVG.KvAnspruch.altersgrenze alter n

theorem bsvg_altersgrenze_wie_gsvg (alter : Nat) (n : NachAchtzehn) :
    altersgrenze alter n = GSVG.KvAnspruch.altersgrenze alter n := rfl

/-- § 78 Abs 5: Die Leistung wird nur einmal gewährt, vom Träger, bei dem sie zuerst in Anspruch genommen wird.
    @key p78/abs5/satz1
    @key p78/abs5/satz2 -/
def leistungspflichtig {α : Type} (inanspruchnahmen : List α) : Option α :=
  GSVG.KvAnspruch.leistungspflichtig inanspruchnahmen

/-- § 78 Abs 6: Ausschlussgründe für Ehegatten, Haushaltsführende und Pflegende (lit a bis f, wie § 83 Abs 6 GSVG).
    @key p78/abs6/satz1
    @key p78/abs6/lita
    @key p78/abs6/litb
    @key p78/abs6/litc
    @key p78/abs6/litd
    @key p78/abs6/lite
    @key p78/abs6/litf/satz1
    @key p78/abs6/litf/satz2 -/
def ausgeschlossenNachAbs6 (art : Person) (gruende : Ausschlussgrund → Wertung) : Wertung :=
  GSVG.KvAnspruch.ausgeschlossenNachAbs6 art gruende

/-- § 78 Abs 6a: Nicht verwandte Person seit mindestens zehn Monaten in Hausgemeinschaft, die Kinder nach Abs 4 erster Satz
    erzieht (lit a) oder seit dieser Zeit unentgeltlich den Haushalt führt, wenn kein arbeitsfähiger Ehegatte oder Partner
    dort lebt (lit b); nur eine Person. Wer deshalb angehörig war und es jetzt nicht mehr kann, bleibt es; lebt dann ein
    Ehegatte im Haushalt, ist die Antwort `offen`.
    @key p78/abs6a/satz1
    @key p78/abs6a/lita
    @key p78/abs6a/litb/satz1
    @key p78/abs6a/litb/satz2
    @key p78/abs6a/litb/satz3 -/
def haushaltsangehoerig (monate : Nat) (nichtVerwandt erziehtKind fuehrtHaushaltUnentgeltlich partnerImHaushalt
    andereSchonAngehoerig warAngehoerigJetztVerhindert : Wertung) : Wertung :=
  let neu := alle [nichtVerwandt, ofBool (decide (10 ≤ monate)),
    oder erziehtKind (und fuehrtHaushaltUnentgeltlich (nicht partnerImHaushalt))]
  let fort := und warAngehoerigJetztVerhindert (if partnerImHaushalt = nein then ja else offen)
  und (oder neu fort) (nicht andereSchonAngehoerig)

theorem bsvg_haushaltsperson :
    haushaltsangehoerig 10 ja ja nein ja nein nein = ja ∧ haushaltsangehoerig 10 ja nein ja ja nein nein = nein ∧
    haushaltsangehoerig 10 ja nein ja nein nein nein = ja ∧ haushaltsangehoerig 9 ja ja nein nein nein nein = nein ∧
    haushaltsangehoerig 10 nein ja nein nein nein nein = nein ∧ haushaltsangehoerig 10 ja ja nein nein ja nein = nein ∧
    haushaltsangehoerig 0 nein nein nein nein nein ja = ja ∧ haushaltsangehoerig 0 nein nein nein ja nein ja = offen := by decide

/-- § 78 Abs 6b: Pflege einer versicherten Person mit Pflegegeld ab Stufe 3, ganz überwiegend, nicht erwerbsmäßig, häuslich,
    durch eine Person aus dem Kreis des Satzes 2.
    @key p78/abs6b/satz1
    @key p78/abs6b/satz2 -/
def pflegendeAngehoerige (verhaeltnisImKreis : Wertung) (stufe : Nat) (ganzUeberwiegend nichtErwerbsmaessig haeuslich : Wertung) :
    Wertung :=
  GSVG.KvAnspruch.pflegendeAngehoerige verhaeltnisImKreis stufe ganzUeberwiegend nichtErwerbsmaessig haeuslich

/-- § 78 Abs 7 mit § 36 der SVS-Satzung 2027: Den Angehörigen gleichgestellt ist, wer den Lebensunterhalt überwiegend aus dem
    Betriebsertrag bestreitet und hauptberuflich keiner Beschäftigung außerhalb nachgeht, oder von einem Pensionisten (§ 4
    Z 1) überwiegend erhalten wird; kein Ausschlussgrund nach Abs 6 und 8 und die Voraussetzungen nach Abs 1.
    @key p78/abs7 -/
def satzungsAngehoerige (lebtVomBetrieb keineHauptberuflicheAussenbeschaeftigung vonPensionistErhalten voraussetzungen
    ausschlussAbs6 auslandsausschlussAbs8 : Wertung) : Wertung :=
  alle [oder (und lebtVomBetrieb keineHauptberuflicheAussenbeschaeftigung) vonPensionistErhalten, voraussetzungen,
    nicht ausschlussAbs6, nicht auslandsausschlussAbs8]

theorem bsvg_satzungsperson :
    satzungsAngehoerige ja ja nein ja nein nein = ja ∧ satzungsAngehoerige ja nein nein ja nein nein = nein ∧
    satzungsAngehoerige nein nein ja ja nein nein = ja ∧ satzungsAngehoerige nein ja nein ja nein nein = nein ∧
    satzungsAngehoerige ja ja nein nein nein nein = nein ∧ satzungsAngehoerige ja ja nein ja ja nein = nein ∧
    satzungsAngehoerige ja ja nein ja nein ja = nein ∧ satzungsAngehoerige nein nein offen ja nein nein = offen := by decide

/-- § 78 Abs 8 mit § 318 Abs 3: Erwerbstätigkeit im Ausland (die im Inland versicherungspflichtig wäre) oder Pension daraus,
    ebenso bei einer internationalen Organisation, schließt aus; `bestand2009` und `unveraendert` wie im GSVG.
    @key p78/abs8
    @key p318/abs3 -/
def auslandsausschluss (bestand2009 : Bool) (unveraendert erwerbAusland pensionAusland organisationBeschaeftigung
    organisationPension : Wertung) : Wertung :=
  GSVG.KvAnspruch.auslandsausschluss bestand2009 unveraendert erwerbAusland pensionAusland organisationBeschaeftigung
    organisationPension

/-- Alle Voraussetzungen eines Kindes, Ehegatten oder sonstigen Angehörigen nach § 78: Abs 1 (`voraussetzungen`), Kreis
    (`kreis`, Abs 2, 6a, 6b), Alter bei Kindern und Enkeln (Abs 4), Ausschluss nach Abs 6 und Abs 8. -/
def angehoerigenAnspruch (art : Person) (voraussetzungen kreis : Wertung) (alter : Nat) (n : NachAchtzehn)
    (gruende : Ausschlussgrund → Wertung) (auslandsausschlussAbs8 : Wertung) : Wertung :=
  let kind := art = .kindOderWahlkind ∨ art = .stiefkindOderEnkel ∨ art = .pflegekind
  alle [voraussetzungen, kreis, if kind then altersgrenze alter n else ja, nicht (ausgeschlossenNachAbs6 art gruende),
    nicht auslandsausschlussAbs8]

theorem bsvg_angehoerige_kreis :
    ehegatteErfasst .pflichtNach2 ja ja = ja ∧ ehegatteErfasst .pflichtNach2 nein nein = nein ∧
    ehegatteErfasst .pflichtNach2 ja nein = offen ∧ ehegatteErfasst .pensionistOderWeiter nein nein = ja ∧
    ehegatteErfasst .andere ja ja = offen ∧ imKreis .ehegatteOderPartner nein ja ja ja = nein ∧
    imKreis .kindOderWahlkind nein nein nein nein = ja ∧ imKreis .stiefkindOderEnkel nein ja nein nein = ja ∧
    imKreis .pflegekind nein nein nein ja = ja ∧ hausgemeinschaft nein ja nein = ja ∧ stiefkind true false = true ∧
    stiefkind true true = false ∧ leistungspflichtig [1, 2] = some 1 ∧
    ausgeschlossenNachAbs6 .ehegatteOderPartner (fun g => ofBool (g == .freiberufler)) = ja ∧
    pflegendeAngehoerige ja 3 ja ja ja = ja ∧ pflegendeAngehoerige ja 2 ja ja ja = nein := by decide

theorem bsvg_angehoerige_gesamt :
    angehoerigenAnspruch .kindOderWahlkind ja ja 17 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => ja) nein = ja ∧
    angehoerigenAnspruch .kindOderWahlkind ja ja 18 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => nein) nein = nein ∧
    angehoerigenAnspruch .ehegatteOderPartner ja ja 50 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => nein) nein = ja ∧
    angehoerigenAnspruch .ehegatteOderPartner ja ja 50 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => ja) nein = nein ∧
    angehoerigenAnspruch .ehegatteOderPartner ja ja 50 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => nein) ja = nein ∧
    angehoerigenAnspruch .ehegatteOderPartner nein ja 50 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => nein) nein = nein ∧
    angehoerigenAnspruch .kindOderWahlkind ja nein 10 ⟨nein, nein, nein, nein, nein, nein, 0, nein⟩ (fun _ => nein) nein = nein ∧
    auslandsausschluss false nein ja nein nein nein = ja ∧ auslandsausschluss false nein nein nein nein nein = nein := by decide

/-! ## § 79 und § 80a -/

/-- § 79: Unterbringung in einer Versorgungs- oder Sozialhilfeanstalt mit ärztlicher Hilfe und Heilmitteln schließt diese
    Leistungen für Pensionisten und ihre Angehörigen aus; wie § 84 GSVG.
    @key p79/t1 -/
def pensionistInAnstalt (pensionistOderAngehoeriger untergebrachtMitAerztlicherHilfe : Wertung) : Wertung :=
  GSVG.KvAnspruch.pensionistInAnstalt pensionistOderAngehoeriger untergebrachtMitAerztlicherHilfe

/-- § 80a Satz 1 und 2: Bei mehrfacher Versicherung Sachleistungen (auch Kostenerstattung) einmal, Barleistungen aus jeder.
    @key p80a/t1/satz1
    @key p80a/t1/satz2 -/
def anzahlLeistungen (sachleistungOderKostenerstattung : Bool) (versicherungen : Nat) : Nat :=
  GSVG.KvVorsorge.anzahlLeistungen sachleistungOderKostenerstattung versicherungen

theorem bsvg_pensionist_und_mehrfach :
    pensionistInAnstalt ja ja = nein ∧ pensionistInAnstalt nein ja = offen ∧ anzahlLeistungen true 3 = 1 ∧
    anzahlLeistungen false 3 = 3 := by decide

theorem bsvg_aufgaben_und_kreis_trennscharf :
    aufgabeDerKrankenversicherung = [.frueherkennungUndVolksgesundheit, .krankheitUndMutterschaft,
      .zahnUndKoerperlicheGebrechen, .medizinischeRehabilitation, .gesundheitsfoerderungUndPraevention] ∧
    imKreis .stiefkindOderEnkel nein nein ja nein = nein ∧ imKreis .stiefkindOderEnkel nein nein nein ja = nein ∧
    imKreis .pflegekind nein ja nein nein = nein ∧ imKreis .pflegekind nein nein ja nein = ja ∧
    imKreis .stiefkindOderEnkel ja nein nein nein = nein ∧
    auslandsausschluss true ja nein ja nein nein = nein ∧ auslandsausschluss true nein nein ja nein nein = ja ∧
    auslandsausschluss true offen nein ja nein nein = offen ∧ auslandsausschluss true ja ja nein nein nein = ja ∧ auslandsausschluss false nein nein ja nein nein = ja ∧
    auslandsausschluss false nein nein nein ja nein = ja ∧ auslandsausschluss false nein nein nein nein ja = ja ∧
    auslandsausschluss false ja nein nein nein nein = nein := by decide

end AustrianLawLean.BSVG.KvAnspruch
