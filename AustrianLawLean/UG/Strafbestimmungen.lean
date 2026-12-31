import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Unberechtigte Titel und Ghostwriting (§§ 116, 116a UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 116 (`NOR40261584`), § 116a (`NOR40232399`).

Zitate:
* **§ 116 UG:**
  * § 116 Abs 1 Satz 1: „Wer vorsätzlich“
  * § 116 Abs 1 Z 1: „eine dem inländischen oder ausländischen Hochschulwesen eigentümliche Bezeichnung oder“
  * § 116 Abs 1 Z 2: „einen oder mehrere inländische akademische Grade oder“
  * § 116 Abs 1 Z 3: „eine den inländischen oder ausländischen akademischen Graden oder Titeln gleiche oder ähnliche Bezeichnung“
  * § 116 Abs 1 Schlussteil: „unberechtigt verleiht, vermittelt oder führt, begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung, die von der örtlich zuständigen Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 15 000 Euro zu bestrafen ist.“
  * § 116 Abs 2 Satz 1: „Unberechtigt ist die Verleihung, Vermittlung oder Führung insbesondere dann, wenn der akademische Grad oder die gleiche oder ähnliche Bezeichnung“
  * § 116 Abs 2 Z 1: „von einer Einrichtung stammt, die einer postsekundären Bildungseinrichtung nicht gleichrangig ist;“
  * § 116 Abs 2 Z 2: „von einer Einrichtung stammt, die vom Sitzstaat nicht als postsekundäre Bildungseinrichtung anerkannt ist;“
  * § 116 Abs 2 Z 3: „nicht auf Grund entsprechender Studien- und Prüfungsleistungen oder wissenschaftlicher oder künstlerischer Leistungen erworben wurde;“
  * § 116 Abs 2 Z 4: „nicht auf Grund des wegen wissenschaftlicher oder künstlerischer Leistungen hohen Ansehens in Fachkreisen oder wegen hervorragender Verdienste für die wissenschaftlichen oder kulturellen Aufgaben der postsekundären Bildungseinrichtung ehrenhalber verliehen wurde.“
  * § 116 Abs 3: „Unberechtigt ist die Führung insbesondere dann, wenn der akademische Grad oder die gleiche oder ähnliche Bezeichnung nicht auf Grund entsprechender Studien- und Prüfungsleistungen oder wissenschaftlicher oder künstlerischer Leistungen, sondern aufgrund eines Plagiates erlangt wurde.“
* **§ 116a UG:**
  * § 116a Abs 1: „Wer entgeltlich oder unentgeltlich ein Werk für eine andere Person herstellt oder einer anderen Person zur Verfügung stellt, ist, wenn sie oder er weiß oder nach den Umständen annehmen kann, dass dieses Werk in der Folge teilweise oder zur Gänze als Seminar-, Prüfungs-, oder Abschlussarbeit (Bachelorarbeit, wissenschaftliche oder künstlerische Arbeit) zum Nachweis nicht erbrachter eigenständiger Leistungen verwendet werden soll, mit Geldstrafe bis zu 25.000 Euro zu bestrafen.“
  * § 116a Abs 2: „Nicht zu bestrafen sind unentgeltliche Hilfestellungen, welche die gedankliche und fachliche Eigenständigkeit der Seminar-, Prüfungs-, oder Abschlussarbeit (Bachelorarbeit, wissenschaftliche oder künstlerische Arbeit) der ausgewiesenen Verfasserin oder des ausgewiesenen Verfassers nicht beeinträchtigen.“
  * § 116a Abs 3: „Ebenso ist zu bestrafen, wer unter den in Abs. 1 genannten Umständen öffentlich anbietet, ein solches Werk für eine andere Person herzustellen oder einer anderen Person zur Verfügung zu stellen.“
  * § 116a Abs 4 Satz 1: „Handelt die Täterin oder der Täter mit dem Vorsatz, sich durch die wiederkehrende Begehung solcher Taten laufende Einkünfte zu verschaffen, so ist sie oder er mit Geldstrafe bis zu 60.000 Euro zu bestrafen.“
  * § 116a Abs 4 Satz 2: „Im Wiederholungsfall kann auf Freiheitsstrafe bis zu vier Wochen erkannt werden.“
  * § 116a Abs 5 Satz 1: „Das empfangene Entgelt oder eine sonstige Zuwendung, die die Täterin oder der Täter empfangen hat, ist für verfallen zu erklären (§ 17 VStG).“
  * § 116a Abs 5 Satz 2: „Handelt es sich beim Entgelt oder bei der Zuwendung nicht um eine körperliche Sache oder besitzt die Täterin oder der Täter das Entgelt oder die Zuwendung nicht mehr, so ist sie oder er mit der Zahlung eines weiteren Geldbetrages zu bestrafen, der dem Wert des Entgelts oder der Zuwendung entspricht (Verfallsersatzstrafe).“
  * § 116a Abs 6 Satz 1: „Die Strafbarkeit erlischt durch Verjährung.“
  * § 116a Abs 6 Satz 2: „Die Verjährungsfrist beträgt 30 Jahre und beginnt mit dem Zeitpunkt, in dem die strafbare Handlung abgeschlossen wurde oder das strafbare Verhalten aufgehört hat.“
  * § 116a Abs 6 Satz 3: „Ist der zum Tatbestand gehörende Erfolg erst später eingetreten, läuft die Frist erst von diesem Zeitpunkt an.“
  * § 116a Abs 7: „Wer eine Tat gemäß Abs. 1, 3 oder 4 ausführt, begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung, die von der örtlich zuständigen Bezirksverwaltungsbehörde zu bestrafen ist.“

* **§ 7 VStG** (`NOR12063089`): „Wer vorsätzlich veranlaßt, daß ein anderer eine Verwaltungsübertretung begeht, oder wer vorsätzlich einem anderen die Begehung einer Verwaltungsübertretung erleichtert, unterliegt der auf diese Übertretung gesetzten Strafe, und zwar auch dann, wenn der unmittelbare Täter selbst nicht strafbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Materialien** (RV 662 dB XXVII. GP, Erläuterungen zu Z 158): ‚Auch Auftraggeberinnen und Auftraggeber sind gem. § 7 Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991, von dieser Verwaltungsstrafbestimmung mitumfasst.‘ Zur Verfolgungsverjährung sagen die Erläuterungen nichts; Abs 6 ‚normiert eine Verjährungsfrist von dreißig Jahren‘.

**Geltung:** § 116 Abs 1 in der heutigen Fassung seit 1. Mai 2024 (§ 143 Abs 95), § 116 Abs 3 und § 116a seit 1. Oktober 2021 (§ 143 Abs 61). Frühere Taten `offen`.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH, VfGH mit `UniversitätsG 2002 §116` und `§116a`, Justiz mit `UG 2002 §116`.

* VwGH 24. 10. 2018, Ra 2017/10/0114 (Volltext, zu § 116 Abs 1 Z 1, Stammfassung): „Eigentümlich“ heißt universitätstypisch. „Professor“ allein ist keine solche Bezeichnung, „emeritierter Professor“ kann eine sein. Ob Z 3 greift, hat der VwGH dort nicht entschieden.
* VwGH 25. 5. 2018, Ra 2018/10/0067 (Volltext, Zurückweisung): Das unberechtigte Führen eines Grades ist ein Dauerdelikt; die Verfolgungsverjährung (§ 31 Abs 1 VStG) beginnt erst mit dem Ende des Führens.
* VwGH 28. 4. 2006, 2005/10/0156 (Volltext; Privatuniversität, Universitäts-Akkreditierungsgesetz): Die Verleihung eines Ehrendoktorats ohne Verleihungsrecht ist unberechtigt, obwohl § 116 Abs 2 den Fall nicht nennt.

## Spannungen

### § 116 Abs 2 Z 3 und Z 4
**Art:** Wortlaut

**Wortlaut:** Z 3 und Z 4 nennen nach dem Aufbau der Aufzählung je für sich, dass der Grad weder durch Leistung noch ehrenhalber erworben wurde.

**Modell:** Beides zusammen wird verlangt; trifft nur eines zu, ist es `offen`.

### Verfolgungsverjährung beim Ghostwriting
**Art:** Wortlaut

**Wortlaut:** „Die Strafbarkeit erlischt durch Verjährung. Die Verjährungsfrist beträgt 30 Jahre“ (§ 116a Abs 6). Das ist der Wortlaut der Strafbarkeitsverjährung (§ 31 Abs 2 VStG). Zur Verfolgungsverjährung (§ 31 Abs 1 VStG, ein Jahr ohne Verfolgungshandlung) schweigt § 116a.

**Modell:** `strafbarkeitVerjaehrt` rechnet nur die 30 Jahre der Strafbarkeit; ein `nein` heißt nicht, dass noch verfolgt werden darf (`VStG/Verjaehrung`).

## Befunde

* **Auch unentgeltliche Hilfe kann Ghostwriting sein (`uni_ghostwriting`),** wenn sie die Eigenständigkeit der Arbeit beeinträchtigt.
* **Auch wer eine Arbeit bestellt, kann nach § 7 VStG bestraft werden (`uni_ghostwriting_auftraggeber`),** wenn er die Übertretung vorsätzlich veranlasst.
* **Die Strafbarkeit von Ghostwriting verjährt erst nach 30 Jahren (`uni_ghostwriting_verjaehrung`);** die Verfolgungsfrist des VStG nennt § 116a nicht.

## Annahmen

* `unberechtigt` rechnet die Beispiele des Gesetzes („insbesondere“); ein Nein gibt es daraus nie.
* Bei `strafbarkeitVerjaehrt` hängt `ja` davon ab, dass keine nach § 31 VStG nicht einzurechnenden Zeiten liegen (Eingabe). Fällt der letzte Tag auf ein Wochenende, wird nicht verschoben.
* Die Freiheitsstrafe nach § 116a Abs 4 Satz 2 wird an die gewerbsmäßige Begehung gebunden (Aufbau des Absatzes, Lesart).

## Nicht modelliert

* Alle Stellen sind gerechnet. Die Verjährung zu § 116 folgt § 31 VStG (dort gerechnet).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 116, 116a UG: unberechtigte Grade, Ghostwriting, Strafen, Verfall, Verjährung | `uni_grad_uebertretung`, `uni_ghostwriting`, `uni_ghostwriting_auftraggeber`, `uni_ghostwriting_strafe`, `uni_ghostwriting_verfall`, `uni_ghostwriting_verjaehrung`, `uni_grad_verjaehrung`

set_option autoImplicit false

namespace AustrianLawLean.UG.Strafbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 143 Abs 95: § 116 Abs 1 in der heutigen Fassung seit Mai 2024; die Funktionen rechnen für frühere Taten `offen`. -/
def graduierungAb : Datum := ⟨2024, 5, 1⟩

/-- § 143 Abs 61: § 116a und § 116 Abs 3 gelten seit 1. Oktober 2021. -/
def ghostwritingAb : Datum := ⟨2021, 10, 1⟩

/-- Die Gegenstände des § 116 Abs 1. -/
inductive Bezeichnung where
  /-- Eine dem in- oder ausländischen Hochschulwesen eigentümliche Bezeichnung (Z 1). -/
  | hochschulbezeichnung
  /-- Ein inländischer akademischer Grad (Z 2). -/
  | inlaendischerGrad
  /-- Eine den akademischen Graden oder Titeln gleiche oder ähnliche Bezeichnung (Z 3). -/
  | aehnlich
  /-- Etwas, das keiner der drei Gegenstände sicher ist, etwa ein Titel, der auch außerhalb der Universität üblich ist
      (»Professor«, VwGH Ra 2017/10/0114). -/
  | anderes
  deriving DecidableEq, Repr

/-- Warum eine Verleihung, Vermittlung oder Führung unberechtigt sein kann (§ 116 Abs 2 und 3). -/
structure Herkunft where
  /-- Z 1: Die Einrichtung ist einer postsekundären Bildungseinrichtung nicht gleichrangig. -/
  nichtGleichrangig : Bool
  /-- Z 2: Die Einrichtung ist im Sitzstaat nicht als postsekundäre Bildungseinrichtung anerkannt. -/
  nichtAnerkannt : Bool
  /-- Z 3: nicht durch entsprechende Studien-, Prüfungs-, wissenschaftliche oder künstlerische Leistungen erworben. -/
  nichtDurchLeistung : Bool
  /-- Z 4: nicht wegen hohen Ansehens oder hervorragender Verdienste ehrenhalber verliehen. -/
  nichtEhrenhalber : Bool
  /-- Abs 3: statt durch Leistungen durch ein Plagiat erlangt. -/
  plagiat : Bool
  deriving DecidableEq, Repr

/-- Die Herkunft ohne jeden Mangel. -/
def ohneMangel : Herkunft := ⟨false, false, false, false, false⟩

/-- Was mit der Bezeichnung geschieht. -/
inductive Handlung where
  | verleihen
  | vermitteln
  | fuehren
  deriving DecidableEq, Repr

/-- § 116 Abs 2 und 3: Ist die Handlung unberechtigt? Die Fälle sind Beispiele („insbesondere“): Trifft keiner zu, ist
    es `offen`; so ist etwa ein Ehrendoktorat ohne Verleihungsrecht unberechtigt, obwohl nicht genannt (VwGH 2005/10/0156).
    Z 3 und Z 4 werden gemeinsam verlangt (Lesart: sonst wäre jeder erarbeitete Grad nach Z 4 und jeder
    Ehrengrad nach Z 3 unberechtigt); trifft nur eines zu, ist es `offen`. Das Plagiat macht nur die Führung
    unberechtigt, seit 1. Oktober 2021.
    * @key 20002128/p116/abs2/satz1
    * @key 20002128/p116/abs2/z1
    * @key 20002128/p116/abs2/z2
    * @key 20002128/p116/abs2/z3
    * @key 20002128/p116/abs2/z4
    * @key 20002128/p116/abs3 -/
def unberechtigt (tat : Datum) (h : Handlung) (q : Herkunft) : Wertung :=
  if q.nichtGleichrangig || q.nichtAnerkannt || (q.nichtDurchLeistung && q.nichtEhrenhalber) then .ja
  else if h == .fuehren && q.plagiat && ghostwritingAb.le tat then .ja
  else .offen

/-- § 116 Abs 1: Verwaltungsübertretung nach dieser Bestimmung? `vorsatz`, `bez`, Handlung und `unberechtigtFest` (ob
    die Handlung unberechtigt ist, siehe `unberechtigt`). `nein`, wenn kein Vorsatz besteht oder die Tat in die
    Zuständigkeit der Gerichte fällt oder anderswo strenger bedroht ist; bei `.anderes` `offen`. Zur Verjährung siehe
    § 31 VStG (`VStG/Verjaehrung`), das Führen ist ein Dauerdelikt (VwGH Ra 2018/10/0067).
    * @key 20002128/p116/abs1/satz1
    * @key 20002128/p116/abs1/z1
    * @key 20002128/p116/abs1/z2
    * @key 20002128/p116/abs1/z3
    * @key 20002128/p116/abs1/s1 -/
def uebertretung116 (tat : Datum) (vorsatz : Wertung) (bez : Bezeichnung) (unberechtigtFest gerichtOderStrenger : Wertung) : Wertung :=
  if !graduierungAb.le tat then .offen
  else if bez == .anderes then .offen
  else und vorsatz (und unberechtigtFest gerichtOderStrenger.nicht)

/-- § 116 Abs 1: Höchststrafe in Cent (bis 15 000 Euro). -/
def hoechststrafe116 : Nat := 1500000

/-- Wie ein Werk weitergegeben oder angeboten wird. -/
inductive Ghostwriting where
  /-- Ein Werk für eine andere Person herstellen oder ihr zur Verfügung stellen. -/
  | herstellenOderBereitstellen
  /-- Öffentlich anbieten, so ein Werk herzustellen oder bereitzustellen (§ 116a Abs 3). -/
  | oeffentlichAnbieten
  deriving DecidableEq, Repr

/-- § 116a Abs 1 bis 3, 7: Ist das eine Verwaltungsübertretung? `weissOderAnnehmenKann`: Die Person weiß oder kann nach
    den Umständen annehmen, dass das Werk ganz oder teilweise als Seminar-, Prüfungs- oder Abschlussarbeit zum Nachweis
    nicht erbrachter Leistungen verwendet werden soll. `entgeltlich`; `eigenstaendigkeitBeeintraechtigt`: Die Hilfe
    nimmt der Arbeit die gedankliche und fachliche Eigenständigkeit. Unentgeltliche Hilfe, die das nicht tut, ist straffrei
    (Abs 2). Abs 2 nennt Hilfestellungen, nicht das öffentliche Anbieten: ein unentgeltliches, unschädliches Angebot ist
    `offen`. `gerichtOderStrenger`: Gerichtszuständigkeit oder strengere andere Verwaltungsstrafe.
    * @key 20002128/p116a/abs1
    * @key 20002128/p116a/abs2
    * @key 20002128/p116a/abs3
    * @key 20002128/p116a/abs7 -/
def uebertretung116a (tat : Datum) (art : Ghostwriting) (weissOderAnnehmenKann : Wertung) (entgeltlich : Bool)
    (eigenstaendigkeitBeeintraechtigt gerichtOderStrenger : Wertung) : Wertung :=
  if !ghostwritingAb.le tat then .offen
  else
    let hilfeStraffrei : Wertung :=
      if art == .herstellenOderBereitstellen && !entgeltlich then eigenstaendigkeitBeeintraechtigt.nicht else .nein
    let ergebnis := und weissOderAnnehmenKann (und hilfeStraffrei.nicht gerichtOderStrenger.nicht)
    -- Abs 2 spricht von Hilfestellungen, nicht vom Anbieten: für unentgeltliche, unschädliche Angebote offen
    if art == .oeffentlichAnbieten && !entgeltlich && eigenstaendigkeitBeeintraechtigt == .nein && ergebnis == .ja then .offen
    else ergebnis

/-- § 116a Abs 1, 3 und 4 Satz 1: Höchstbetrag der Geldstrafe in Cent: 25 000 Euro, bei Vorsatz, sich durch
    wiederkehrende Begehung laufende Einkünfte zu verschaffen, 60 000 Euro.
    * @key 20002128/p116a/abs1
    * @key 20002128/p116a/abs3
    * @key 20002128/p116a/abs4/satz1 -/
def hoechststrafe116a (gewerbsmaessig : Bool) : Nat := if gewerbsmaessig then 6000000 else 2500000

/-- § 116a Abs 4 Satz 2: Im Wiederholungsfall kann auf Freiheitsstrafe bis zu vier Wochen erkannt werden. Nach dem Aufbau
    des Absatzes gehört der Satz zur wiederkehrenden Begehung zum Erwerb (Lesart); wiederholt ohne diesen Vorsatz ist
    es `offen`.
    * @key 20002128/p116a/abs4/satz2 -/
def freiheitsstrafeMoeglich (gewerbsmaessig wiederholt : Bool) : Wertung :=
  if !wiederholt then .nein else if gewerbsmaessig then .ja else .offen

/-- Höchstdauer der Freiheitsstrafe nach § 116a Abs 4 Satz 2 in Tagen. -/
def freiheitsstrafeHoechstTage : Nat := 28

/-- Was mit dem Entgelt geschieht. -/
inductive Verfall where
  /-- Das empfangene Entgelt wird für verfallen erklärt (§ 17 VStG). -/
  | entgeltVerfallen
  /-- Ein weiterer Geldbetrag in Höhe des Werts (Verfallsersatzstrafe). -/
  | ersatzstrafe (cent : Nat)
  /-- Es wurde nichts empfangen. -/
  | keinEntgelt
  deriving DecidableEq, Repr

/-- § 116a Abs 5: Verfall. `wertCent`: Wert des Empfangenen; `koerperlich`: eine körperliche Sache; `nochBesitz`.
    * @key 20002128/p116a/abs5/satz1
    * @key 20002128/p116a/abs5/satz2 -/
def verfall (wertCent : Nat) (koerperlich nochBesitz : Bool) : Verfall :=
  if wertCent == 0 then .keinEntgelt
  else if koerperlich && nochBesitz then .entgeltVerfallen
  else .ersatzstrafe wertCent

/-- § 7 VStG (Anstiftung und Beihilfe) zu § 116a, nach den Erläuterungen auch für Auftraggeberinnen und Auftraggeber.
    `vorsatzVeranlasstOderErleichtert`: Die Person veranlasst oder erleichtert die Übertretung vorsätzlich;
    `haupttat`: Das Herstellen, Bereitstellen oder Anbieten ist eine Übertretung (`uebertretung116a`). Ohne Vorsatz `nein`;
    ist die Haupttat nicht sicher, bleibt es `offen`, weil § 7 auch bei nicht strafbarem unmittelbarem Täter greift.
    * @key 10005770/p7 -/
def auftraggeber116a (vorsatzVeranlasstOderErleichtert haupttat : Wertung) : Wertung :=
  if vorsatzVeranlasstOderErleichtert == .nein then .nein
  else if vorsatzVeranlasstOderErleichtert == .ja && haupttat == .ja then .ja
  else .offen

/-- § 116a Abs 6: Ist die Strafbarkeit verjährt (nicht: die Verfolgung, § 31 Abs 1 VStG)? 30 Jahre ab Abschluss der Handlung, oder ab dem späteren Eintritt des
    Erfolgs. `hemmungAusgeschlossen`: keine Zeiten, die nach § 31 VStG nicht einzurechnen sind.
    * @key 20002128/p116a/abs6/satz1
    * @key 20002128/p116a/abs6/satz2
    * @key 20002128/p116a/abs6/satz3 -/
def strafbarkeitVerjaehrt (abgeschlossen : Datum) (erfolg : Option Datum) (heute : Datum) (hemmungAusgeschlossen : Bool) : Wertung :=
  let beginn := match erfolg with
    | some e => if abgeschlossen.le e then e else abgeschlossen
    | none => abgeschlossen
  if !ghostwritingAb.le abgeschlossen then .offen
  else if (beginn.plusJahre 30).lt heute then (if hemmungAusgeschlossen then .ja else .offen)
  else .nein

/-- **Unberechtigt** sind die genannten Fälle; ohne einen von ihnen offen. -/
theorem uni_grad_unberechtigt :
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with nichtGleichrangig := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .verleihen { ohneMangel with nichtAnerkannt := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .vermitteln { ohneMangel with nichtDurchLeistung := true, nichtEhrenhalber := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with nichtDurchLeistung := true } = .offen ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with nichtEhrenhalber := true } = .offen ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with plagiat := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .verleihen { ohneMangel with plagiat := true } = .offen ∧
    unberechtigt ⟨2021, 9, 30⟩ .fuehren { ohneMangel with plagiat := true } = .offen ∧
    unberechtigt ⟨2021, 10, 1⟩ .fuehren { ohneMangel with plagiat := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren ohneMangel = .offen := by decide

/-- **Falscher Titel:** Verwaltungsübertretung nur bei Vorsatz und ohne strengere Strafe anderswo. -/
theorem uni_grad_uebertretung :
    uebertretung116 ⟨2027, 1, 1⟩ .ja .inlaendischerGrad .ja .nein = .ja ∧
    uebertretung116 ⟨2027, 1, 1⟩ .nein .inlaendischerGrad .ja .nein = .nein ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .hochschulbezeichnung .ja .ja = .nein ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .aehnlich .offen .nein = .offen ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .anderes .ja .nein = .offen ∧
    uebertretung116 ⟨2024, 4, 30⟩ .ja .inlaendischerGrad .ja .nein = .offen ∧
    uebertretung116 ⟨2024, 5, 1⟩ .ja .inlaendischerGrad .ja .nein = .ja ∧
    hoechststrafe116 = 1500000 := by decide

/-- **Ghostwriting** ist auch unentgeltlich strafbar, unschädliche unentgeltliche Hilfe nicht. -/
theorem uni_ghostwriting :
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .ja .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .nein .nein = .nein ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .offen .nein = .offen ∧
    uebertretung116a ⟨2027, 1, 1⟩ .oeffentlichAnbieten .ja false .nein .nein = .offen ∧
    uebertretung116a ⟨2027, 1, 1⟩ .oeffentlichAnbieten .ja true .nein .nein = .ja ∧ uebertretung116a ⟨2027, 1, 1⟩ .oeffentlichAnbieten .ja false .ja .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .oeffentlichAnbieten .nein true .nein .nein = .nein ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .ja = .nein ∧
    uebertretung116a ⟨2021, 9, 30⟩ .herstellenOderBereitstellen .ja true .nein .nein = .offen ∧
    uebertretung116a ⟨2021, 10, 1⟩ .herstellenOderBereitstellen .ja true .nein .nein = .ja := by decide

/-- **Auftraggeber:** bei Vorsatz mit strafbarer Haupttat `ja`, ohne Vorsatz `nein` (§ 7 VStG). -/
theorem uni_ghostwriting_auftraggeber :
    auftraggeber116a .ja .ja = .ja ∧ auftraggeber116a .ja .nein = .offen ∧ auftraggeber116a .ja .offen = .offen ∧
    auftraggeber116a .nein .ja = .nein ∧ auftraggeber116a .nein .nein = .nein ∧ auftraggeber116a .offen .ja = .offen := by decide

/-- **Strafhöhe und Haft.** -/
theorem uni_ghostwriting_strafe :
    hoechststrafe116a false = 2500000 ∧ hoechststrafe116a true = 6000000 ∧
    freiheitsstrafeMoeglich true true = .ja ∧ freiheitsstrafeMoeglich true false = .nein ∧
    freiheitsstrafeMoeglich false true = .offen ∧ freiheitsstrafeHoechstTage = 28 := by decide

/-- **Verfall:** Sache im Besitz verfällt, sonst Ersatzbetrag. -/
theorem uni_ghostwriting_verfall :
    verfall 50000 true true = .entgeltVerfallen ∧ verfall 50000 false true = .ersatzstrafe 50000 ∧
    verfall 50000 true false = .ersatzstrafe 50000 ∧ verfall 0 false false = .keinEntgelt := by decide

/-- **Verjährung** nach 30 Jahren, ab späterem Erfolg erst von diesem an. -/
theorem uni_ghostwriting_verjaehrung :
    strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ none ⟨2057, 3, 1⟩ true = .nein ∧ strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ none ⟨2057, 3, 2⟩ true = .ja ∧
    strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ none ⟨2057, 3, 2⟩ false = .offen ∧
    strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 3, 1⟩) ⟨2058, 3, 1⟩ true = .nein ∧
    strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 3, 1⟩) ⟨2058, 3, 2⟩ true = .ja ∧
    strafbarkeitVerjaehrt ⟨2027, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2057, 3, 2⟩ true = .ja ∧
    strafbarkeitVerjaehrt ⟨2021, 9, 30⟩ none ⟨2060, 1, 1⟩ true = .offen := by decide +kernel

/-- **Verjährung** rechnet schon für Taten vor Mai 2024. -/
theorem uni_ghostwriting_verjaehrung_2022 : strafbarkeitVerjaehrt ⟨2022, 1, 1⟩ none ⟨2027, 1, 1⟩ false = .nein := by decide +kernel

/-- **Verjährung beim falschen Titel:** Das Führen ist ein Dauerdelikt; ein Jahr (Verfolgung) und drei Jahre
    (Strafbarkeit) laufen erst ab dem Ende des Führens (§ 31 VStG, `VStG/Verjaehrung`). -/
theorem uni_grad_verjaehrung :
    AustrianLawLean.VStG.Verjaehrung.verfolgungsfristEnde none { abgeschlossen := ⟨2027, 3, 1⟩ } = (⟨2028, 3, 1⟩ : Datum).toTag ∧
    AustrianLawLean.VStG.Verjaehrung.strafbarkeitsfristEnde { abgeschlossen := ⟨2027, 3, 1⟩ } 0 = (⟨2030, 3, 1⟩ : Datum).toTag := by
  decide +kernel

end AustrianLawLean.UG.Strafbestimmungen
