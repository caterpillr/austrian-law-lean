import AustrianLawLean.HEG.Entschaedigung

/-!
# Heeresentschädigungsgesetz: Dienstbeschädigung, Wege, Leistungen und Anmeldung (§§ 1, 2 HEG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20009440, CC BY 4.0. Dokumentnummern: § 1 `NOR40190437`,
§ 2 `NOR40190438` (beide seit dem Inkrafttreten am 1. Juli 2016).

Zitate (Wortlaut des RIS):
* **§ 1 Abs 1 Satz 1:** „Entschädigungsberechtigte Personen sind Soldaten, die infolge des Präsenz- oder Ausbildungsdienstes,
  einschließlich einer beruflichen Bildung im freiwillig verlängerten Grundwehrdienst oder im Wehrdienst als Zeitsoldat eine
  Gesundheitsschädigung erlitten haben.“
* **§ 1 Abs 2 Schlussteil:** „Das gleiche gilt auch für eine Gesundheitsschädigung, die eine Frau im Ausbildungsdienst bei einer
  Tätigkeit gemäß Z 5 erlitten hat.“
* **§ 1 Abs 3 Z 9 lit a (Ende):** „sofern der Arztbesuch der militärischen Dienststelle vorher bekanntgegeben wurde“.
* **§ 1 Abs 6:** „Hat das schädigende Ereignis den Tod verursacht, so sind die Hinterbliebenen entschädigungsberechtigt. Die
  Angehörigen der Verschollenen stehen den Hinterbliebenen gleich.“
* **§ 1 Abs 8 Satz 2:** „Für die Träger der Krankenversicherung ist ab der 27. Woche der Anstaltspflege wie bisher ein
  Kostenersatzanspruch gegen den Bund“.

## Geltungsbeginn

Das Gesetz gilt ab dem 1. Juli 2016 (§ 46 Abs 1). Für Schädigungen davor gilt das Heeresversorgungsgesetz (§ 13 Abs 1,
siehe `AustrianLawLean.HEG.Ueberleitung`): die Funktionen mit Stichtag liefern dafür `none`.

## Lesarten (nicht im Wortlaut entschieden)

* **ASVG-Kriterien als Wertung.** Die Anerkennung folgt „sinngemäß“ den Kriterien über Arbeitsunfälle und Berufskrankheiten
  (§ 1 Abs 1 Satz 2). Umweg, Unterbrechung und Kausalität stehen im ASVG: eine `Wertung`.
* **Was die Aufzählung nicht nennt.** Nennt § 1 Abs 2 oder 3 einen Anlass nicht (etwa eine Frau im Ausbildungsdienst bei der
  Meldung), ist es `offen`, nie `nein`: § 1 Abs 1, 4 und 5 und die ASVG-Regeln können den Fall erfassen.
* **27. Woche (§ 1 Abs 8).** Der erste Tag der Anstaltspflege ist Tag 1; die 27. Woche beginnt mit Tag 183. Ob der Aufnahmetag
  zählt und ob Unterbrechungen zusammengezählt werden, sagt der Text nicht.

## Nicht modelliert

* @nicht-modelliert 20009440/p1/abs1/satz3: Die Entschädigung selbst richtet sich nach dem ASVG; Art und Höhe der Leistung bleiben offen.
* @nicht-modelliert 20009440/p1/abs4/satz2: Verweis auf die Bestimmungen für Wehrpflichtige; ob ein Wehrpflichtiger nach Abs 4 erfasst ist, bleibt offen.
* @nicht-modelliert 20009440/p1/abs7/satz1: Ansprüche aus anderen Vorschriften bleiben; das Modell sagt zu ihnen nichts.
* @nicht-modelliert 20009440/p1/abs7/satz4: Gerechnet in HEG.Entschaedigung (Rentenbeginn).
* @nicht-modelliert 20009440/p1/abs7/satz5: Gesamtrenten nach § 210 ASVG: ob eine Gesamtrente zu bilden ist, bleibt offen.
* @nicht-modelliert 20009440/p1/abs7/satz6: Stützungen nach § 210 Abs 3 ASVG: ob Arbeitsunfälle mitzählen, wird nicht gerechnet.
* @nicht-modelliert 20009440/p1/abs9/satz1: Verweis ins ASVG; weitere Voraussetzungen und Leistungen bleiben offen.
* @nicht-modelliert 20009440/p1/abs9/satz2: Beitragsrecht außerhalb des Modells.
* @nicht-modelliert 20009440/p1/abs9/satz3: Regress der AUVA: betrifft Dritte, nicht den Anspruch.
* @nicht-modelliert 20009440/p2/abs1: Zuständigkeit und Weisungen; kein Ergebnis für die betroffene Person.
* @nicht-modelliert 20009440/p2/abs4/satz1: Belehrungspflicht der militärischen Dienststelle; unterbleibt sie, sagt der Text keine Folge.
* § 1 Abs 1 Satz 2: die Kriterien des ASVG selbst. § 1 Abs 8 Satz 1 und § 1 Abs 9: Verweise ins ASVG, HGG 2001 und HVG.
* § 2 Abs 1 (Entscheidungsträger ist die AUVA), § 2 Abs 2 letzter Halbsatz (Weiterleitung).

## Rechtsprechung

Zu §§ 1 und 2 HEG wurde kein Rechtssatz gefunden, der eine der modellierten Regeln entscheidet.
Suche am 31. Dezember 2026: RIS Justiz nach Norm ‚HEG §1‘ und ‚HEG‘ ohne Treffer; Volltext ‚Heeresentschädigungsgesetz‘ (Justiz) vier
Entscheidungen, keine zu diesen Regeln (etwa OLG Linz 12 Rs 78/25i: Wiedereinsetzung gegen eine Klagsfrist); Titelsuche bei VwGH,
LVwG und VfGH am 29. Dezember 2026 ohne Rechtssatz. Volltext bei VwGH (9 Entscheidungen) und BVwG (87, davon die zehn neuesten
durchsucht) am 31. Dezember 2026: keine legt eine hier modellierte Regel aus.

## Spannungen

Keine Spannung festgestellt; nicht vollständig geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2 HEG, Dienstbeschädigung, Wege, Ausschlüsse, Anmeldung | `frau_nur_erholung`, `arztbesuch_ankuendigen`, `anmeldung_gemeindeamt`

namespace AustrianLawLean.HEG.Dienstbeschaedigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HEG.Entschaedigung (inkrafttreten)

/-- Wer den Schaden erlitten hat. -/
inductive Person where
  | wehrpflichtiger
  | frauImAusbildungsdienst
  deriving DecidableEq, Repr

/-- Die Tätigkeiten des § 1 Abs 2 Z 1 bis 7. -/
inductive Taetigkeit where
  /-- Z 1: Meldung oder Stellung. -/
  | meldungStellung
  /-- Z 2: Inspektionen und Instruktionen. -/
  | inspektion
  /-- Z 3: Verwahrung von Bekleidungs- und Ausrüstungsgegenständen. -/
  | verwahrungAusruestung
  /-- Z 4: Milizstand als Organ des Bundes in militärischen Angelegenheiten. -/
  | milizOrgan
  /-- Z 5: beaufsichtigte Tätigkeiten im Einsatz während befohlener dienstlicher Erholungszeiten. -/
  | erholungImEinsatz
  /-- Z 6: militärmedizinische Untersuchung im Zusammenhang mit einem Auslandseinsatz. -/
  | untersuchungAuslandseinsatz
  /-- Z 7: Eignungsprüfung zur Personalauswahl. -/
  | eignungspruefung
  deriving DecidableEq, Repr

/-- Die Wege des § 1 Abs 3. Z 12 (Fahrgemeinschaft) ist ein eigenes Feld von `Weg`. -/
inductive WegArt where
  /-- Z 1: zum Antritt des Präsenz- oder Ausbildungsdienstes oder Heimweg nach dem Ausscheiden. -/
  | antrittOderAusscheiden
  /-- Z 2: zur oder von der Meldung oder Stellung. -/
  | meldungStellung
  /-- Z 3: zur Inspektion oder Instruktion oder Heimweg. -/
  | inspektion
  /-- Z 4: Übergabe von Bekleidungs- und Ausrüstungsgegenständen. -/
  | uebergabeAusruestung
  /-- Z 5: Dienstfreistellung, zum Ort des bewilligten Aufenthaltes oder zurück. -/
  | dienstfreistellung
  /-- Z 6: Ausgang, zwischen Wohnung und Ort der militärischen Dienstleistung. -/
  | ausgang
  /-- Z 7: Weg zum Geldinstitut zur Behebung unbar überwiesener Bezüge und zurück. -/
  | geldinstitut
  /-- Z 8: berufliche Bildung, zwischen Ausbildungsort und Dienstort, Wohnung oder bewilligtem Aufenthalt. -/
  | berufsbildung
  /-- Z 9 lit a: Zeitsoldat mit Krankenversicherung nach ASVG, zum Arzt, Zahnarzt oder zur Vorsorgeuntersuchung und zurück. -/
  | arzt (bekanntgegeben : Bool)
  /-- Z 9 lit b: Zeitsoldat mit Krankenversicherung nach ASVG, zu einer Untersuchung, der er sich auf Grund einer gesetzlichen
      Vorschrift oder Anordnung unterziehen muss, und zurück. -/
  | angeordneteUntersuchung (verpflichtet : Bool)
  /-- Z 10: zu einer Milizstandstätigkeit als Organ des Bundes oder Heimweg. -/
  | miliz
  /-- Z 11: Einsatz, zu beaufsichtigten Tätigkeiten in befohlenen Erholungszeiten oder zurück. -/
  | erholungImEinsatz
  /-- Z 13: Heimweg von der Untersuchung zum Auslandseinsatz, zur Wohnung oder Arbeitsstätte. -/
  | untersuchungHeimweg
  /-- Z 14: Weg zwischen Wohnung und Dienst- oder Ausbildungsort, um ein Kind zur Betreuung oder Schule zu bringen oder abzuholen. -/
  | kind (aufsichtspflicht : Bool)
  /-- Z 15: zur Eignungsprüfung oder Heimweg. -/
  | eignungspruefung
  deriving DecidableEq, Repr

/-- Ein Weg: seine Art, ob er in einer Fahrgemeinschaft zurückgelegt wird (Z 12), und für Z 9, ob ein Zeitsoldat mit
    Krankenversicherungsschutz nach dem ASVG unterwegs ist (Voraussetzung im Einleitungssatz). -/
structure Weg where
  art : WegArt
  fahrgemeinschaft : Bool
  zeitsoldatMitKrankenversicherung : Bool
  deriving DecidableEq, Repr

/-- Der Anlass der Schädigung: welcher Absatz des § 1 sie erfasst. -/
inductive Anlass where
  /-- Abs 1: Soldat, infolge des Präsenz- oder Ausbildungsdienstes (auch berufliche Bildung). -/
  | dienst
  /-- Abs 2: Tätigkeit der Aufzählung. -/
  | taetigkeit (t : Taetigkeit)
  /-- Abs 3: Weg der Aufzählung. -/
  | weg (w : Weg)
  /-- Abs 4: Miliztätigkeit gemäß § 39 WG 2001. -/
  | miliztaetigkeit39
  /-- Abs 5: Weg zu oder von oder bei der Eignungsprüfung gemäß § 37 WG 2001. -/
  | eignungspruefung37
  deriving DecidableEq, Repr

/-- Steht die Aufzählung für diesen Anlass und diese Person? `ja`: der Absatz erfasst ihn. `nein` nur, wo eine
    ausdrückliche Bedingung des Absatzes fehlt (Z 9: kein Zeitsoldat mit Krankenversicherung, Arztbesuch nicht vorher
    bekanntgegeben, keine Anordnung; Z 14: keine Aufsichtspflicht): dann erfasst diese Ziffer den Weg nicht. `offen`: die
    Aufzählung schweigt (siehe Kopf).
    @key 20009440/p1/abs1/satz1
    @key 20009440/p1/abs2/satz1
    @key 20009440/p1/abs2/z1
    @key 20009440/p1/abs2/z2
    @key 20009440/p1/abs2/z3
    @key 20009440/p1/abs2/z4
    @key 20009440/p1/abs2/z5
    @key 20009440/p1/abs2/z6
    @key 20009440/p1/abs2/z7
    @key 20009440/p1/abs2/s1
    @key 20009440/p1/abs3/satz1
    @key 20009440/p1/abs3/z1
    @key 20009440/p1/abs3/z2
    @key 20009440/p1/abs3/z3
    @key 20009440/p1/abs3/z4
    @key 20009440/p1/abs3/z5
    @key 20009440/p1/abs3/z6
    @key 20009440/p1/abs3/z7
    @key 20009440/p1/abs3/z8
    @key 20009440/p1/abs3/z9/satz1
    @key 20009440/p1/abs3/z9/lita
    @key 20009440/p1/abs3/z9/litb
    @key 20009440/p1/abs3/z10
    @key 20009440/p1/abs3/z11
    @key 20009440/p1/abs3/z12
    @key 20009440/p1/abs3/z13
    @key 20009440/p1/abs3/z14
    @key 20009440/p1/abs3/z15
    @key 20009440/p1/abs4/satz1
    @key 20009440/p1/abs5 -/
def erfasst (p : Person) : Anlass → Wertung
  | .dienst => .ja
  | .taetigkeit t =>
    match p with
    | .wehrpflichtiger => .ja
    | .frauImAusbildungsdienst => if t = .erholungImEinsatz then .ja else .offen
  | .weg w =>
    match w.art with
    | .arzt b => if w.zeitsoldatMitKrankenversicherung && b then .ja else .nein
    | .angeordneteUntersuchung a => if w.zeitsoldatMitKrankenversicherung && a then .ja else .nein
    | .kind a => if a then .ja else .nein
    | _ => .ja
  | .miliztaetigkeit39 =>
    match p with
    | .frauImAusbildungsdienst => .ja
    | .wehrpflichtiger => .offen
  | .eignungspruefung37 =>
    match p with
    | .frauImAusbildungsdienst => .ja
    | .wehrpflichtiger => .offen

/-- Ist die Gesundheitsschädigung als Dienstbeschädigung zu entschädigen? Der Anlass nach § 1 Abs 1 bis 5 und die
    Kriterien des ASVG (`kriterien`) müssen beide vorliegen. `nein` aus `erfasst` heißt: Diese Ziffer erfasst den Weg nicht;
    ein anderer Absatz oder das ASVG kann ihn erfassen, deshalb ist das Ergebnis dann `offen`. Ein Unfall vor dem 1. Juli
    2016: `none` (HVG).
    @key 20009440/p1/abs1/satz2 -/
def anerkennung (tag : Datum) (p : Person) (a : Anlass) (kriterien : Wertung) : Option Wertung :=
  if tag.lt inkrafttreten then none
  else some <|
    match erfasst p a, kriterien with
    | _, .nein => .nein
    | .ja, k => k
    | _, _ => .offen

/-- § 1 Abs 6: Wer ist berechtigt? Bei Tod durch das schädigende Ereignis (Satz 1) und bei Verschollenheit (Satz 2) die
    Hinterbliebenen bzw. Angehörigen. -/
inductive Berechtigte where
  | soldat
  | hinterbliebene
  deriving DecidableEq, Repr

/-- Ein Tod ohne Zusammenhang mit dem Ereignis ist in Abs 6 nicht geregelt: `none`.
    @key 20009440/p1/abs6/satz1
    @key 20009440/p1/abs6/satz2 -/
def berechtigt (tot todDurchEreignis verschollen : Bool) : Option Berechtigte :=
  if verschollen || (tot && todDurchEreignis) then some .hinterbliebene
  else if tot then none
  else some .soldat

/-- Geldleistungen des dritten Teils des ASVG, die § 1 Abs 7 Satz 2 nennt, und eine sonstige. -/
inductive Geldleistung where
  | integritaetsabgeltung
  | abfindungVersehrtenrente
  | familienOderTaggeld
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 7 Satz 2: Auf Integritätsabgeltung, Abfindung und Familien- oder Taggeld besteht kein Anspruch (`nein`). Für
    andere Geldleistungen sagt dieser Satz nichts Eigenes: `offen`.
    @key 20009440/p1/abs7/satz2 -/
def anspruchAsvgGeld : Geldleistung → Wertung
  | .integritaetsabgeltung => .nein
  | .abfindungVersehrtenrente => .nein
  | .familienOderTaggeld => .nein
  | .sonstige => .offen

/-- § 1 Abs 7 Satz 3: Die Versehrtenrente ruht bei Anstaltspflege nicht. Ergebnis: ruht die Rente wegen Anstaltspflege?
    @key 20009440/p1/abs7/satz3 -/
def ruhtBeiAnstaltspflege (tagBeginn : Datum) : Option Bool :=
  if tagBeginn.lt inkrafttreten then none else some false

/-- Wer führt die Heilbehandlung durch (§ 1 Abs 8 Satz 1)? -/
inductive Heilbehandlungstraeger where
  | krankenversicherung
  | anspruchNachHeeresgebuehrengesetz
  | unfallheilbehandlungAuva
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1 Abs 8 Satz 1: Die Heilbehandlung erfolgt bei Bestehen einer Krankenversicherung in der gesetzlichen Krankenversicherung,
    außer es besteht ein Anspruch nach dem HGG 2001 oder die AUVA führt Unfallheilbehandlung, Rehabilitation und Kur durch. Ohne
    Krankenversicherung sagt der Satz nichts.
    @key 20009440/p1/abs8/satz1 -/
def heilbehandlung (versichert hgg auva : Bool) : Heilbehandlungstraeger :=
  if !versichert then .nichtGeregelt
  else if hgg then .anspruchNachHeeresgebuehrengesetz
  else if auva then .unfallheilbehandlungAuva
  else .krankenversicherung

/-- § 1 Abs 8 Satz 2: Kostenersatz des Bundes an den Krankenversicherungsträger „ab der 27. Woche der Anstaltspflege“:
    vor Tag 183 `nein`; ab Tag 183 `offen`, weil der Anspruch außerdem „im Sinne des § 13“ HVG gegeben sein muss, das nicht
    modelliert ist.
    @key 20009440/p1/abs8/satz2 -/
def kostenersatzKrankenversicherung (pflegetag : Nat) : Wertung := if decide (183 ≤ pflegetag) then .offen else .nein

/-- Wo die Anmeldung eingebracht wird (§ 2 Abs 2 und 4). -/
inductive Stelle where
  | auva
  | unzustaendigeBehoerde
  | sozialversicherungstraeger
  | gemeindeamt
  | militaerischeDienststelle
  | niederschriftEntlassung
  | andere
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Der Anmeldung bei der AUVA wird auch durch Anmeldung bei den genannten Stellen oder durch Niederschrift
    entsprochen; sie gilt als ursprünglich richtig eingebracht. Andere Stellen nennt der Satz nicht: `offen`.
    @key 20009440/p2/abs2/satz1
    @key 20009440/p2/abs2/satz2 -/
def anmeldungWirksam : Stelle → Wertung
  | .andere => .offen
  | _ => .ja

/-- § 2 Abs 3: Das Militärkommando zeigt unverzüglich an, wenn ein Wehrpflichtiger im Präsenzdienst oder eine Frau im
    Ausbildungsdienst betroffen ist (`imDienst`), ein Militärarzt die Schädigung festgestellt hat und sie zumindest mit
    Wahrscheinlichkeit ursächlich mit dem Dienst zusammenhängt. Für andere sagt der Satz nichts: `offen`.
    @key 20009440/p2/abs3 -/
def anzeigepflichtMilitaerkommando (imDienst vomMilitaerarztFestgestellt : Bool) (wahrscheinlichUrsaechlich : Wertung) :
    Wertung :=
  if !imDienst then .offen else if vomMilitaerarztFestgestellt then wahrscheinlichUrsaechlich else .nein

/-- § 2 Abs 4 Satz 2: Eine Niederschrift ist aufzunehmen, wenn der Soldat nach der Belehrung Ansprüche geltend macht und der
    Militärarzt eine zumindest wahrscheinlich ursächliche Schädigung festgestellt hat.
    @key 20009440/p2/abs4/satz2 -/
def niederschriftPflicht (geltendGemacht vomMilitaerarztFestgestellt : Bool) (wahrscheinlichUrsaechlich : Wertung) : Wertung :=
  if geltendGemacht && vomMilitaerarztFestgestellt then wahrscheinlichUrsaechlich else .nein

/-! ## Sätze -/

/-- Eine Frau im Ausbildungsdienst ist nach § 1 Abs 2 nur bei der Erholung im Einsatz (Z 5) sicher erfasst; bei den anderen
    Tätigkeiten ist es `offen`, ein Wehrpflichtiger ist bei allen sieben erfasst. -/
theorem frau_nur_erholung (t : Taetigkeit) :
    erfasst .wehrpflichtiger (.taetigkeit t) = .ja ∧
    (erfasst .frauImAusbildungsdienst (.taetigkeit t) = .ja ↔ t = .erholungImEinsatz) := by
  cases t <;> decide

example : erfasst .frauImAusbildungsdienst (.taetigkeit .meldungStellung) = .offen := by decide

/-- Der Arztweg eines Zeitsoldaten ist nur erfasst, wenn der Besuch vorher bekanntgegeben war. -/
theorem arztbesuch_ankuendigen (p : Person) (f : Bool) :
    erfasst p (.weg ⟨.arzt false, f, true⟩) = .nein ∧ erfasst p (.weg ⟨.arzt true, f, true⟩) = .ja ∧
    erfasst p (.weg ⟨.arzt true, f, false⟩) = .nein := by
  cases p <;> cases f <;> decide

example : anerkennung ⟨2020, 5, 1⟩ .wehrpflichtiger (.weg ⟨.arzt false, false, true⟩) .ja = some .offen := by decide

/-- § 1 Abs 3 Z 12: Die Fahrgemeinschaft ändert für jeden Weg nichts an der Erfassung. -/
theorem fahrgemeinschaft_gleich (p : Person) (a : WegArt) (z : Bool) :
    erfasst p (.weg ⟨a, true, z⟩) = erfasst p (.weg ⟨a, false, z⟩) := rfl

example : erfasst .wehrpflichtiger (.weg ⟨.ausgang, true, false⟩) = .ja := by decide

/-- Steht fest, dass die Kriterien des ASVG nicht erfüllt sind, ist es keine Dienstbeschädigung, auf welchem Weg immer. -/
theorem ohne_kriterien_nein (tag : Datum) (p : Person) (a : Anlass) (h : tag.lt inkrafttreten = false) :
    anerkennung tag p a .nein = some .nein := by
  unfold anerkennung
  rw [h]
  cases erfasst p a <;> rfl

example : anerkennung ⟨2024, 1, 15⟩ .wehrpflichtiger .dienst .nein = some .nein := by decide

/-- Ein erfasster Anlass mit erfüllten Kriterien ist zu entschädigen; vor dem 1. Juli 2016 sagt das Modell nichts. -/
theorem heg_anerkennung_grenze :
    anerkennung ⟨2016, 7, 1⟩ .wehrpflichtiger (.weg ⟨.antrittOderAusscheiden, false, false⟩) .ja = some .ja ∧
    anerkennung ⟨2016, 6, 30⟩ .wehrpflichtiger (.weg ⟨.antrittOderAusscheiden, false, false⟩) .ja = none ∧
    anerkennung ⟨2024, 3, 4⟩ .frauImAusbildungsdienst .eignungspruefung37 .ja = some .ja ∧
    anerkennung ⟨2024, 3, 4⟩ .wehrpflichtiger .miliztaetigkeit39 .ja = some .offen ∧
    anerkennung ⟨2024, 3, 4⟩ .wehrpflichtiger (.weg ⟨.kind false, false, false⟩) .ja = some .offen ∧
    anerkennung ⟨2024, 3, 4⟩ .wehrpflichtiger (.weg ⟨.kind true, false, false⟩) .ja = some .ja ∧
    anerkennung ⟨2024, 3, 4⟩ .wehrpflichtiger .dienst .offen = some .offen := by decide

theorem berechtigte_grenze :
    berechtigt true true false = some .hinterbliebene ∧ berechtigt false false true = some .hinterbliebene ∧
    berechtigt false false false = some .soldat ∧ berechtigt true false false = none := by
  decide

/-- Kein Anspruch auf die drei Geldleistungen des § 1 Abs 7 Satz 2, keine Ruhen bei Anstaltspflege. -/
theorem ausschluesse_abs7 :
    anspruchAsvgGeld .integritaetsabgeltung = .nein ∧ anspruchAsvgGeld .abfindungVersehrtenrente = .nein ∧
    anspruchAsvgGeld .familienOderTaggeld = .nein ∧ anspruchAsvgGeld .sonstige = .offen ∧
    ruhtBeiAnstaltspflege ⟨2016, 7, 1⟩ = some false ∧ ruhtBeiAnstaltspflege ⟨2016, 6, 30⟩ = none := by
  decide

theorem heilbehandlung_grenze :
    heilbehandlung true false false = .krankenversicherung ∧ heilbehandlung true true false = .anspruchNachHeeresgebuehrengesetz ∧
    heilbehandlung true false true = .unfallheilbehandlungAuva ∧ heilbehandlung false true true = .nichtGeregelt ∧
    kostenersatzKrankenversicherung 182 = .nein ∧ kostenersatzKrankenversicherung 183 = .offen := by
  decide

/-- Die Anmeldung beim Gemeindeamt oder bei einer unzuständigen Behörde genügt. -/
theorem anmeldung_gemeindeamt :
    anmeldungWirksam .gemeindeamt = .ja ∧ anmeldungWirksam .unzustaendigeBehoerde = .ja ∧
    anmeldungWirksam .militaerischeDienststelle = .ja ∧ anmeldungWirksam .andere = .offen := by
  decide

theorem meldepflichten_militaer :
    anzeigepflichtMilitaerkommando true true .ja = .ja ∧ anzeigepflichtMilitaerkommando true false .ja = .nein ∧
    anzeigepflichtMilitaerkommando true true .nein = .nein ∧ anzeigepflichtMilitaerkommando false true .ja = .offen ∧
    niederschriftPflicht true true .ja = .ja ∧ niederschriftPflicht false true .ja = .nein ∧
    niederschriftPflicht true false .ja = .nein := by
  decide

end AustrianLawLean.HEG.Dienstbeschaedigung
