import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Veranstaltungsgesetz 2003: Wer anmelden darf, Sicherheitskonzept, Ordnerdienst (§§ 5, 6a, 16, 18)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 5 LTI40052287 (in Kraft seit 24. Mai 2025, LGBl. Nr. 39/2025),
§ 6 LTI40052288 (seit 24. Mai 2025), § 6a LTI40049903 (seit 1. Jänner 2024), § 6b LTI40035859 (seit 31. Jänner 2014), § 16 LTI40049212
(seit 6. Mai 2023), § 18 LTI40034344 (seit 21. November 2012); abgerufen am 25. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 5 Abs 2: „Natürliche Personen müssen volljährig, im Hinblick auf die Durchführung einer Veranstaltung entscheidungsfähig sowie
verlässlich sein. Die Verlässlichkeit ist jedenfalls bei Personen nicht gegeben, die a) nach § 13 der Gewerbeordnung 1994 von der
Ausübung eines Gewerbes ausgeschlossen sind oder b) wenigstens dreimal wegen einer Übertretung“ (danach zwei Ziffern: Z 1 das
Landes-Polizeigesetz, Z 2 Vorschriften des Veranstaltungs- oder Kinowesens, des Jugendschutzes, des Glücksspielwesens, des
Arbeitnehmerschutzes, des Sozialversicherungswesens und bei Tieren des Tierschutzes) „bestraft worden sind.“

§ 5 Abs 3: „Die Voraussetzungen der Volljährigkeit und der Verlässlichkeit nach Abs. 2 gelten nicht für die Darbietung von
Straßenmusik.“

§ 5 Abs 4 (Satzteil): „so a) muss ihr Sitz im Inland oder in einem Staat, dessen Angehörigen Österreich aufgrund von Staatsverträgen
im Rahmen der Europäischen Integration die selben Rechte wie Inländern zu gewähren hat, liegen und b) müssen die zur Vertretung nach
außen befugten Personen (Geschäftsführer) volljährig, im Hinblick auf die Durchführung einer Veranstaltung entscheidungsfähig sowie
verlässlich im Sinne des Abs. 2 sein.“

§ 6a Abs 1: „Bei Veranstaltungen, zu denen mehr als 1.500 Besucher oder Teilnehmer gleichzeitig erwartet werden, ist der Anmeldung
ein sicherheits- und rettungstechnisches Konzept anzuschließen.“ § 6 Abs 3 lit f verlangt die Unterlagen des § 6a, „sofern nicht eine
mündliche Verhandlung nach § 6b durchgeführt wird.“

§ 16 Abs 1: „Der Veranstalter hat während der Veranstaltung im Bereich der Betriebsanlage anwesend zu sein oder für die Anwesenheit
einer volljährigen, entscheidungsfähigen, körperlich und geistig geeigneten, verlässlichen und mit dem Betrieb vertrauten
Aufsichtsperson zu sorgen.“

§ 18 Abs 2: „Die Behörde hat zur Sicherung des ordnungsgemäßen Ablaufes einer Veranstaltung mit Bescheid die Einrichtung eines nach
den berufsrechtlichen Vorschriften hiezu befugten Ordnerdienstes vorzuschreiben, wenn a) mehr als 3000 Besucher gleichzeitig erwartet
werden, b) mit Gewalttätigkeiten oder einem Fehlverhalten von Besuchern, insbesondere durch rivalisierende Anhängergruppen, zu
rechnen ist oder c) die Art der Veranstaltung eine erhebliche Gefährdung der Besucher erwarten lässt.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der gelesenen Fassung `none`. Die früheren Fassungen sind nur
bei § 5 gelesen (LTI40049901, Stand 23. Mai 2025): Dort gab es den Absatz über die Straßenmusik nicht, die Regel für juristische
Personen war Abs 3. Das Übergangsrecht (§ 33) betrifft Berechtigungen aus den Gesetzen von 1982 und 1986 und ist nicht modelliert.

## Rechtsprechung

Gesucht am 25. Dezember 2026 im RIS (Rechtssätze VwGH, Suchworte ‚Tiroler Veranstaltungsgesetz‘: 14 Treffer; LVwG, Suchworte ‚Tiroler Veranstaltungsgesetz 2003‘: 50 Treffer, nach
Normen gefiltert). Zu § 5 Abs 2 und § 16 Abs 1 gibt es nur VwGH 6. 7. 2005, AW 2005/05/0070 (ECLI:AT:VWGH:2005:AW2005050070.A01),
eine Entscheidung über die aufschiebende Wirkung ohne Aussage zum Inhalt der Verlässlichkeit. Zu §§ 6a und 18 kein Treffer.

## Annahmen und Lesarten

1. **Dreimal bestraft (§ 5 Abs 2 lit b):** Drei Bestrafungen nach Z 1 allein oder nach Z 2 allein genügen. Ob Bestrafungen aus Z 1
   und Z 2 zusammengezählt werden, sagt der Satzbau nicht sicher: dann `offen`, wenn die Behörde nicht ohnehin die Verlässlichkeit
   verneint. Gezählt werden die Bestrafungen, die der Aufrufer eingibt; Tilgung (§ 55 VStG) ist nicht gerechnet.
2. **Verlässlichkeit sonst** ist eine Wertung der Behörde (`verlaesslichSonst`): § 5 Abs 2 sagt nur, wann sie „jedenfalls“ fehlt.
3. **Straßenmusik einer juristischen Person:** Abs 3 nimmt die Voraussetzungen „nach Abs. 2“ aus; Abs 4 lit b verlangt sie vom
   Geschäftsführer eigens. Ob die Ausnahme auch dort gilt, ist `offen`, wenn es darauf ankommt.
4. **§ 6a und § 6b:** § 6a Abs 1 kennt keine Ausnahme, § 6 Abs 3 lit f schon. Das Modell liest lit f als die besondere Regel: Bei
   einer mündlichen Verhandlung (nur bei historisch gewachsenen Veranstaltungen) sind die Unterlagen nicht anzuschließen
   (**Lesart**; Gegenlesart: § 6a Abs 1 verlangt das Konzept trotzdem).

## Nicht modelliert

* Die Strafregisterauskunft und die Unterlagen nach § 5 Abs 5, der Wechsel des Geschäftsführers (Abs 6), die Anhörung der
  Landespolizeidirektion (Abs 7).
* Die Stellungnahme der Sicherheitsbehörde (§ 6a Abs 3) und die Anordnungen nach § 18 Abs 1 (Ermessen).
* §§ 1 bis 3 und § 6 Abs 1, 4 bis 6.
* § 16 Abs 2, 3, 5, 6 und 8 (Verbot) und § 33 Abs 8 stehen in `TirVAG.Pflichten` und `TirVAG.Begriffe`; § 16 Abs 4 und 7 sind
  dort nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6a, 16, 18 Tiroler Veranstaltungsgesetz 2003 | `dreimal_nie_verlaesslich`, `konzept_grenze`, `ordnerdienst_grenze`

namespace AustrianLawLean.TirVAG.Veranstalter

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung der §§ 5 und 6 (LGBl. Nr. 39/2025). -/
def fassung5 : Datum := { jahr := 2025, monat := 5, tag := 24 }

/-- Inkrafttreten der modellierten Fassung des § 16. -/
def fassung16 : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- Inkrafttreten der modellierten Fassung des § 6a. -/
def fassung6a : Datum := { jahr := 2024, monat := 1, tag := 1 }

/-- Inkrafttreten der modellierten Fassung des § 18. -/
def fassung18 : Datum := { jahr := 2012, monat := 11, tag := 21 }

/-- Eine natürliche Person, die eine Veranstaltung anmeldet oder leitet. -/
structure Person where
  volljaehrig : Bool
  /-- Entscheidungsfähig im Hinblick auf die Durchführung. -/
  entscheidungsfaehig : Wertung
  /-- Nach § 13 GewO 1994 von der Gewerbeausübung ausgeschlossen. -/
  gewerbeAusschluss : Bool
  /-- Bestrafungen wegen Übertretungen nach § 19 Abs 2 Landes-Polizeigesetz. -/
  strafenPolizeigesetz : Nat
  /-- Bestrafungen wegen Übertretungen der Vorschriften nach § 5 Abs 2 lit b Z 2, ohne Tierschutz. -/
  strafenVorschriften : Nat
  /-- Bestrafungen wegen Übertretungen des Tierschutzes. -/
  strafenTierschutz : Nat
  /-- Die Verlässlichkeit im Übrigen, Wertung der Behörde. -/
  verlaesslichSonst : Wertung
  deriving Repr

/-- § 5 Abs 2 lit b Z 2: die zählenden Bestrafungen; Tierschutz nur, wenn für die Veranstaltung Tiere verwendet werden sollen. -/
def strafenZ2 (p : Person) (tiere : Bool) : Nat := p.strafenVorschriften + (if tiere then p.strafenTierschutz else 0)

/-- § 5 Abs 2: Verlässlichkeit (Annahmen 1 und 2). -/
def verlaesslich (p : Person) (tiere : Bool) : Wertung :=
  if p.gewerbeAusschluss || decide (3 ≤ p.strafenPolizeigesetz) || decide (3 ≤ strafenZ2 p tiere) then .nein
  else if 3 ≤ p.strafenPolizeigesetz + strafenZ2 p tiere then Wertung.und .offen p.verlaesslichSonst
  else p.verlaesslichSonst

/-- §§ 5 Abs 2 und 3: Erfüllt die natürliche Person die persönlichen Voraussetzungen? Für Straßenmusik bleibt nur die
Entscheidungsfähigkeit. -/
def darfAnmelden (stichtag : Datum) (p : Person) (tiere strassenmusik : Bool) : Option Wertung :=
  if Datum.le fassung5 stichtag then
    some (if strassenmusik then p.entscheidungsfaehig
      else Wertung.und (Wertung.ofBool p.volljaehrig) (Wertung.und p.entscheidungsfaehig (verlaesslich p tiere)))
  else none

/-- Die Voraussetzungen eines einzelnen Geschäftsführers nach § 5 Abs 4 lit b. -/
def geschaeftsfuehrerGeeignet (p : Person) (tiere : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool p.volljaehrig) (Wertung.und p.entscheidungsfaehig (verlaesslich p tiere))

/-- Alle Geschäftsführer zusammen; ohne Geschäftsführer sagt der Text nichts (`offen`). -/
def alleGeeignet (tiere : Bool) : List Person → Wertung
  | [] => .offen
  | [p] => geschaeftsfuehrerGeeignet p tiere
  | p :: q :: rest => Wertung.und (geschaeftsfuehrerGeeignet p tiere) (alleGeeignet tiere (q :: rest))

/-- § 5 Abs 4: juristische Person oder eingetragene Personengesellschaft. Bei Straßenmusik ist offen, ob Volljährigkeit und
Verlässlichkeit vom Geschäftsführer verlangt sind (Annahme 3). -/
def juristischeDarfAnmelden (stichtag : Datum) (sitzZulaessig : Wertung) (gf : List Person) (tiere strassenmusik : Bool) :
    Option Wertung :=
  if Datum.le fassung5 stichtag then
    let voll := alleGeeignet tiere gf
    let ohne := gf.foldr (fun p w => Wertung.und p.entscheidungsfaehig w) (if gf.isEmpty then .offen else .ja)
    some (Wertung.und sitzZulaessig (if strassenmusik then (if voll = ohne then voll else .offen) else voll))
  else none

/-- § 6a Abs 1 und § 6 Abs 3 lit f: Ist der Anmeldung ein sicherheits- und rettungstechnisches Konzept anzuschließen?
`verhandlung`: Es wird eine mündliche Verhandlung nach § 6b durchgeführt (Annahme 4). -/
def konzeptAnzuschliessen (stichtag : Datum) (gleichzeitig : Nat) (historisch verhandlung : Bool) : Option Bool :=
  if Datum.le fassung6a stichtag && Datum.le fassung5 stichtag then
    some (decide (1500 < gleichzeitig) && !(historisch && verhandlung))
  else none

/-- § 6a Abs 2 lit a bis f: die sechs Bestandteile des Konzepts. -/
inductive Bestandteil where
  | sicherheit | rettung | stellungnahmeRettungsdienst | stellungnahmeFeuerwehr | ordnerdienst | notfallmassnahmen
  deriving DecidableEq, Repr

def pflichtbestandteile : List Bestandteil :=
  [.sicherheit, .rettung, .stellungnahmeRettungsdienst, .stellungnahmeFeuerwehr, .ordnerdienst, .notfallmassnahmen]

/-- § 6a Abs 2: die fehlenden Bestandteile eines vorgelegten Konzepts. -/
def fehlendeBestandteile (konzept : List Bestandteil) : List Bestandteil :=
  pflichtbestandteile.filter (fun b => !konzept.contains b)

/-- § 16 Abs 1: Ist die Pflicht zur Anwesenheit erfüllt? Die Aufsichtsperson muss volljährig, entscheidungsfähig, körperlich und
geistig geeignet, verlässlich und mit dem Betrieb vertraut sein. -/
def aufsichtErfuellt (stichtag : Datum) (veranstalterAnwesend aufsichtAnwesend volljaehrig : Bool)
    (entscheidungsfaehig geeignet verlaesslich vertraut : Wertung) : Option Wertung :=
  if Datum.le fassung16 stichtag then
    some (if veranstalterAnwesend then .ja
      else Wertung.und (Wertung.ofBool (aufsichtAnwesend && volljaehrig))
        (Wertung.und entscheidungsfaehig (Wertung.und geeignet (Wertung.und verlaesslich vertraut))))
  else none

/-- § 18 Abs 2: Muss die Behörde einen Ordnerdienst vorschreiben? (§ 8 Abs 4 und § 16 Abs 7 sind davon unabhängig.) -/
def ordnerdienstVorzuschreiben (stichtag : Datum) (gleichzeitig : Nat) (gewalt gefaehrdung : Wertung) : Option Wertung :=
  if Datum.le fassung18 stichtag then
    some (if 3000 < gleichzeitig then .ja else Wertung.oder gewalt gefaehrdung)
  else none

/-- Der Tag der Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Eine volljährige, entscheidungsfähige Person ohne Bestrafungen, die die Behörde für verlässlich hält. -/
def musterPerson : Person :=
  { volljaehrig := true, entscheidungsfaehig := .ja, gewerbeAusschluss := false, strafenPolizeigesetz := 0, strafenVorschriften := 0,
    strafenTierschutz := 0, verlaesslichSonst := .ja }

/-- § 5 Abs 2 lit b: Wer in einer der beiden Ziffern dreimal bestraft ist, ist nicht verlässlich, was immer die Behörde sonst meint. -/
theorem dreimal_nie_verlaesslich (p : Person) (tiere : Bool) (h : 3 ≤ p.strafenPolizeigesetz ∨ 3 ≤ strafenZ2 p tiere) :
    verlaesslich p tiere = .nein := by
  unfold verlaesslich
  rcases h with h | h <;> simp [h]

example : verlaesslich { musterPerson with strafenVorschriften := 3 } false = .nein :=
  dreimal_nie_verlaesslich _ _ (Or.inr (by decide))

/-- § 5 Abs 2 an Grenzfällen: zwei Strafen schaden nicht, drei aus beiden Ziffern zusammen sind offen, Tierschutz zählt nur mit
Tieren, der Gewerbeausschluss genügt allein, unter zwei Strafen entscheidet die Behörde. -/
theorem tirol_verlaesslich_grenzen :
    verlaesslich { musterPerson with strafenVorschriften := 2 } false = .ja ∧
    verlaesslich { musterPerson with strafenPolizeigesetz := 3 } false = .nein ∧
    verlaesslich { musterPerson with strafenPolizeigesetz := 2, strafenVorschriften := 1 } false = .offen ∧
    verlaesslich { musterPerson with strafenPolizeigesetz := 2, strafenVorschriften := 1, verlaesslichSonst := .nein } false = .nein ∧
    verlaesslich { musterPerson with strafenTierschutz := 3 } false = .ja ∧
    verlaesslich { musterPerson with strafenTierschutz := 3 } true = .nein ∧
    verlaesslich { musterPerson with gewerbeAusschluss := true } false = .nein ∧
    verlaesslich { musterPerson with verlaesslichSonst := .offen } false = .offen := by
  decide +kernel

/-- § 5 Abs 3: Für Straßenmusik schaden weder Minderjährigkeit noch Vorstrafen, wohl aber fehlende Entscheidungsfähigkeit. -/
theorem strassenmusik_ohne_alter (d : Datum) (p : Person) (tiere : Bool) (hd : Datum.le fassung5 d = true) :
    darfAnmelden d p tiere true = some p.entscheidungsfaehig := by
  simp [darfAnmelden, hd]

example : darfAnmelden beispielTag { musterPerson with volljaehrig := false, strafenVorschriften := 5 } false true = some .ja :=
  strassenmusik_ohne_alter _ _ _ (by decide +kernel)

/-- § 5 Abs 2 und der erste Tag der Fassung. -/
theorem anmelden_beispiele :
    darfAnmelden beispielTag musterPerson false false = some .ja ∧
    darfAnmelden beispielTag { musterPerson with volljaehrig := false } false false = some .nein ∧
    darfAnmelden beispielTag { musterPerson with entscheidungsfaehig := .offen } false false = some .offen ∧
    darfAnmelden beispielTag { musterPerson with entscheidungsfaehig := .nein } false true = some .nein ∧
    darfAnmelden { jahr := 2025, monat := 5, tag := 24 } musterPerson false false = some .ja ∧
    darfAnmelden { jahr := 2025, monat := 5, tag := 23 } musterPerson false false = none := by
  decide +kernel

/-- § 5 Abs 4: Ein einziger minderjähriger Geschäftsführer genügt für „nein“; bei Straßenmusik ist dieser Fall offen. -/
theorem juristische_beispiele :
    juristischeDarfAnmelden beispielTag .ja [musterPerson] false false = some .ja ∧
    juristischeDarfAnmelden beispielTag .ja [musterPerson, { musterPerson with volljaehrig := false }] false false = some .nein ∧
    juristischeDarfAnmelden beispielTag .ja [{ musterPerson with volljaehrig := false }] false true = some .offen ∧
    juristischeDarfAnmelden beispielTag .ja [musterPerson] false true = some .ja ∧
    juristischeDarfAnmelden beispielTag .ja [{ musterPerson with entscheidungsfaehig := .nein }] false true = some .nein ∧
    juristischeDarfAnmelden beispielTag .nein [musterPerson] false false = some .nein ∧
    juristischeDarfAnmelden beispielTag .ja [] false false = some .offen ∧
    juristischeDarfAnmelden { jahr := 2025, monat := 5, tag := 23 } .ja [musterPerson] false false = none := by
  decide +kernel

/-- § 6a Abs 1: „mehr als 1.500“: erst ab 1.501; die Verhandlung befreit nur eine historisch gewachsene Veranstaltung. -/
theorem konzept_grenze :
    konzeptAnzuschliessen beispielTag 1500 false false = some false ∧
    konzeptAnzuschliessen beispielTag 1501 false false = some true ∧
    konzeptAnzuschliessen beispielTag 1501 false true = some true ∧
    konzeptAnzuschliessen beispielTag 1501 true false = some true ∧
    konzeptAnzuschliessen beispielTag 1501 true true = some false ∧
    konzeptAnzuschliessen { jahr := 2025, monat := 5, tag := 23 } 1501 false false = none := by
  decide +kernel

/-- § 6a Abs 2: Ein Konzept ohne die Stellungnahme der Feuerwehr ist unvollständig. -/
theorem konzept_bestandteile :
    fehlendeBestandteile pflichtbestandteile = [] ∧
    fehlendeBestandteile [.sicherheit, .rettung, .stellungnahmeRettungsdienst, .ordnerdienst, .notfallmassnahmen]
      = [.stellungnahmeFeuerwehr] ∧
    fehlendeBestandteile [] = pflichtbestandteile := by
  decide +kernel

/-- § 16 Abs 1: Entweder der Veranstalter selbst oder eine taugliche Aufsichtsperson. -/
theorem tirol_aufsicht_beispiele :
    aufsichtErfuellt beispielTag true false false .nein .nein .nein .nein = some .ja ∧
    aufsichtErfuellt beispielTag false true true .ja .ja .ja .ja = some .ja ∧
    aufsichtErfuellt beispielTag false false true .ja .ja .ja .ja = some .nein ∧
    aufsichtErfuellt beispielTag false true false .ja .ja .ja .ja = some .nein ∧
    aufsichtErfuellt beispielTag false true true .nein .ja .ja .ja = some .nein ∧
    aufsichtErfuellt beispielTag false true true .ja .nein .ja .ja = some .nein ∧
    aufsichtErfuellt beispielTag false true true .ja .ja .nein .ja = some .nein ∧
    aufsichtErfuellt beispielTag false true true .ja .ja .ja .offen = some .offen ∧
    aufsichtErfuellt { jahr := 2023, monat := 5, tag := 5 } true true true .ja .ja .ja .ja = none := by
  decide +kernel

/-- § 18 Abs 2 lit a: Über 3000 gleichzeitig erwarteten Besuchern ist der Ordnerdienst zwingend, ohne jede Wertung. -/
theorem ordnerdienst_ueber_3000 (d : Datum) (n : Nat) (g f : Wertung) (hd : Datum.le fassung18 d = true) (hn : 3000 < n) :
    ordnerdienstVorzuschreiben d n g f = some .ja := by
  simp [ordnerdienstVorzuschreiben, hd, hn]

example : ordnerdienstVorzuschreiben beispielTag 3001 .nein .nein = some .ja :=
  ordnerdienst_ueber_3000 _ _ _ _ (by decide +kernel) (by decide)

/-- § 18 Abs 2 bei genau 3000: Es entscheiden Gewalt und Gefährdung. -/
theorem ordnerdienst_grenze :
    ordnerdienstVorzuschreiben beispielTag 3000 .nein .nein = some .nein ∧
    ordnerdienstVorzuschreiben beispielTag 3000 .ja .nein = some .ja ∧
    ordnerdienstVorzuschreiben beispielTag 3000 .nein .offen = some .offen ∧
    ordnerdienstVorzuschreiben { jahr := 2012, monat := 11, tag := 20 } 3001 .nein .nein = none ∧
    ordnerdienstVorzuschreiben { jahr := 2012, monat := 11, tag := 21 } 3001 .nein .nein = some .ja := by
  decide +kernel

end AustrianLawLean.TirVAG.Veranstalter
