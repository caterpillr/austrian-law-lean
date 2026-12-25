import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NTG.Tarif

/-!
# Notariatstarifgesetz (NTG): Erhöhung und Ausnahmen (§§ 2, 3, 4a, 7, 8, 9)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267), Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 2 `NOR12029168`; § 3 `NOR12029169`; § 4a `NOR40022018`;
§ 7 `NOR12029173`; § 8 `NOR12029174`; § 9 `NOR12029175`.

Zitate:
* **§ 2 NTG:** „Die tarifmäßige Gebühr für die im § 1 genannten Tätigkeiten ist die Entlohnung für alle gewöhnlich
  damit verbundenen Verrichtungen in der Kanzlei des Notars.“
* **§ 3 Abs 1 NTG:** „Für eine Tätigkeit, die von ungewöhnlichem Umfang, besonderer Schwierigkeit,
  Verantwortlichkeit oder mit besonderem Zeitaufwand verbunden ist, hat der Notar Anspruch auf eine Wertgebühr in
  einem entsprechend höheren als dem tarifmäßigen Ausmaß, jedoch nicht mehr als auf das Doppelte der tarifmäßigen
  Gebühr.“
* **§ 3 Abs 2 NTG:** „Für Tätigkeiten die der Notar in der Zeit von 18 Uhr bis 8 Uhr oder an Samstagen, Sonntagen
  oder gesetzlichen Feiertagen aus gerechtfertigten Gründen vornehmen muß oder auf Verlangen der Partei vornimmt,
  erhöht sich die tarifmäßige Wert- oder Zeitgebühr um die Hälfte.“
* **§ 4a NTG:** „Ergibt sich bei sonst gleichen Voraussetzungen für die Erfüllung eines Auftrages aus der
  Behinderung einer Partei ein zusätzliches oder strengeres Beurkundungserfordernis, ist dieser Umstand bei
  Berechnung der tarifmäßigen Gebühr außer acht zu lassen.“
* **§ 7 NTG:** „Enthält eine Urkunde mehrere Rechtsgeschäfte derselben oder verschiedener Art, die nicht
  zusammenhängende Bestandteile des Hauptgeschäfts sind, so ist die Gebühr für jedes einzelne Rechtsgeschäft zu
  entrichten.“
* **§ 8 NTG:** „so hat der Notar Anspruch auf den Teil der tarifmäßigen Gebühr, der seiner bereits erbrachten
  Leistung entspricht, soweit ihn kein Verschulden an der Nichtvollendung trifft oder die erbrachte Leistung für den
  Zahlungspflichtigen (§ 12) verwertbar ist.“
* **§ 9 NTG:** „Für eine wegen Formgebrechen oder sonst aus Verschulden des Notars unwirksame Urkunde, für
  Ausfertigungen, Auszüge, Abschriften, Zeugnisse und Beurkundungen, die wegen eines Mangels unbrauchbar sind, ist
  keine Gebühr zu entrichten.“

## Geltungsbeginn

Die §§ 2, 3, 7, 8 und 9 stehen seit 1. Jänner 1974 unverändert (§ 36 NTG), § 4a in der Fassung BGBl. I Nr. 98/2001
(seit 1. Jänner 2002). `gebuehrBeiBehinderung` sagt nichts über Tätigkeiten davor. Feiertage nach § 7 Abs 2 ARG
gelten in der heutigen Fassung; frühere Fassungen der Feiertagsliste sind nicht nachgebildet.

## Lesarten

* **§ 3 Abs 2, Uhrzeit:** Die Zeit „von 18 Uhr bis 8 Uhr“ zählt von 18:00 (ausschließlich) bis 8:00
  (ausschließlich). Genau 18:00 und genau 8:00 sind offen (beide Lesarten sind vertretbar).
* **§ 3 Abs 2, Anlass:** Die Erhöhung setzt voraus, dass der Notar „aus gerechtfertigten Gründen vornehmen muß“
  oder „auf Verlangen der Partei vornimmt“.
* **§ 3 Abs 1 und Abs 2 nebeneinander:** Ob die Verdoppelungsgrenze des Abs 1 auch die Erhöhung des Abs 2 erfasst,
  sagt der Text nicht. Das Modell rechnet jede Erhöhung für sich und gibt die Summe nicht an (`kombiniert` nennt drei
  Lesarten).
* **§ 3 Abs 1:** Die konkrete Höhe zwischen der einfachen und der doppelten Gebühr ist Ermessen; das Modell prüft nur
  die Grenzen. Ob weniger als die tarifmäßige Gebühr verlangt werden darf, sagt § 3 nicht: offen.
* **§ 8:** „soweit ihn kein Verschulden … trifft oder die erbrachte Leistung … verwertbar ist“: Es genügt eine der
  beiden Voraussetzungen. Das „soweit“ gilt auch für die Verwertbarkeit: Bei Verschulden gebührt nur der verwertbare
  Teil. Erbrachter und verwertbarer Teil sind Eingaben in Hundertsteln der Gebühr.
* **§ 9:** „wegen Formgebrechen oder sonst aus Verschulden“: auch das Formgebrechen setzt Verschulden des Notars
  voraus („sonst“; so auch die Formulierung ‚verschuldetes Formgebrechen‘ in RS0070811).

## Rechtsprechung

Abfrage: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, 25. Dezember 2026).

* **RS0070800** (1 Ob 597/93 u. a., ECLI:AT:OGH0002:1993:RS0070800): »Der im § 3 NTG der Erhöhung der Wertgebühr vorausgesetzte "ungewöhnliche Umfang" bezieht sich nicht auf den Wert des Gegenstands, sondern auf die Weitläufigkeit der Tätigkeit«.
* **RS0070775** (1 Ob 597/93 u. a., ECLI:AT:OGH0002:1993:RS0070775): Verrichtungen, die zwar umfangreich oder schwierig sind, ihrer Art nach aber
  gewöhnlich mit der Urkunde verbunden sind, sind durch die Erhöhung nach § 3 Abs 1 abgegolten (keine eigene
  Vergütung).
* **RS0070807** (7 Ob 636/92, ECLI:AT:OGH0002:1992:RS0070807): Wird ein inhaltsgleicher Kaufvertrag zweimal abgeschlossen, können nicht zwei
  Urkunden völlig unabhängiger Geschäfte honoriert werden; in Analogie zu § 7 Satz 2 ist eine Erhöhung nach § 3
  vorgesehen.
* **RS0038401** (5 Ob 506/89, ECLI:AT:OGH0002:1989:RS0038401): »Hat das Unvollendetbleiben des Auftrags seinen Grund in der Pensionierung des Notars, liegt ein "Verschulden" desselben im Sinne des § 8 NTG nicht vor.«
* **RS0070811** (4 Ob 541/92, ECLI:AT:OGH0002:1992:RS0070811): Steht nicht fest, dass ein Entwurf als endgültige Urkunde beabsichtigt war und durch ein
  vom Verfasser verschuldetes Formgebrechen unwirksam geblieben ist, besteht Anspruch auf (anteilmäßige) Entlohnung.

## Nicht modelliert

* Ob eine Tätigkeit „ungewöhnlich“ umfangreich, schwierig, verantwortlich oder zeitaufwendig ist und ob ein Grund
  „gerechtfertigt“ ist: Wertungen.
* § 2: welche Verrichtungen „gewöhnlich“ verbunden sind (RS0070769, RS0070781).
* § 8: ein nur teilweises Verschulden an der Nichtvollendung; das Verschulden ist eine Tatsache mit ja oder nein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4a, 7, 8, 9 NTG (Erhöhung bis zum Doppelten, Nacht- und Wochenendzuschlag, mehrere Geschäfte, unvollendet, unwirksam) | `zuschlag_zeitfenster`, `behinderung_unerheblich`, `mehrere_geschaefte_ohne_eigene`

namespace AustrianLawLean.NTG.Zuschlaege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.NTG.Tarif

/-! ## § 3 Abs 1: höhere Wertgebühr bis zum Doppelten -/

/-- § 3 Abs 1 (nur Wertgebühr): Ist die verlangte Gebühr zulässig? `merkmal` ist die Wertung, ob die Tätigkeit
ungewöhnlich umfangreich, schwierig, verantwortlich oder zeitaufwendig ist. Die tarifmäßige Gebühr ja, mit Merkmal
bis zum Doppelten, darüber nie. Ob weniger als die tarifmäßige Gebühr verlangt werden darf, sagt § 3 Abs 1 nicht:
offen. -/
def erhoehungZulaessig (merkmal : Wertung) (tarif verlangt : Nat) : Wertung :=
  if verlangt < tarif then .offen
  else if verlangt = tarif then .ja
  else if 2 * tarif < verlangt then .nein
  else merkmal

/-! ## § 3 Abs 2: Nacht, Wochenende, Feiertag -/

/-- Ob die Uhrzeit (Minute des Tages) in die Zeit von 18 Uhr bis 8 Uhr fällt; die beiden Randminuten sind offen, ebenso Werte, die keine
Minute eines Tages sind. -/
def nachtzeit (minute : Nat) : Wertung :=
  if 1440 ≤ minute ∨ minute = 18 * 60 ∨ minute = 8 * 60 then .offen
  else if 18 * 60 < minute ∨ minute < 8 * 60 then .ja else .nein

/-- Samstag, Sonntag oder gesetzlicher Feiertag (§ 7 ARG). -/
def freierTag (d : Datum) : Bool :=
  d.wochentag == 5 || d.wochentag == 6 || AustrianLawLean.ARG.Feiertage.istFeiertag d

/-- Anlass der Vornahme zu dieser Zeit. -/
structure Anlass where
  /-- Der Notar muss „aus gerechtfertigten Gründen“ zu dieser Zeit tätig werden. -/
  gerechtfertigtNoetig : Wertung
  /-- Die Partei hat die Vornahme zu dieser Zeit verlangt. -/
  aufVerlangen : Bool

def Anlass.liegtVor (a : Anlass) : Wertung :=
  Wertung.oder a.gerechtfertigtNoetig (Wertung.ofBool a.aufVerlangen)

/-- Freier Tag als Wertung: Die Kalenderrechnung des Modells ist erst ab dem 1. Jänner 2000 verlässlich; davor
offen. -/
def freierTagW (d : Datum) : Wertung :=
  if Datum.lt d ⟨2000, 1, 1⟩ then .offen else Wertung.ofBool (freierTag d)

/-- § 3 Abs 2: Ob der Zuschlag um die Hälfte anfällt. `stichtag` ist der Tag der Vornahme; bei ungültigem Datum,
bei einer Uhrzeit, die keine Minute eines Tages ist, und vor dem Geltungsbeginn des NTG am 1. Jänner 1974 (§ 36) offen. Vor 2000 ist nur die Uhrzeit entscheidbar. -/
def zeitzuschlag (stichtag : Datum) (minute : Nat) (a : Anlass) : Wertung :=
  if ¬ stichtag.gueltig ∨ Datum.lt stichtag ⟨1974, 1, 1⟩ ∨ 1440 ≤ minute then .offen
  else Wertung.und (Wertung.oder (freierTagW stichtag) (nachtzeit minute)) a.liegtVor

/-- § 3 Abs 2 mit § 11: Wert- oder Zeitgebühr um die Hälfte erhöht, auf volle 10 Cent aufgerundet. -/
def mitZeitzuschlag (gebuehr : Nat) : Nat := aufrunden10 (gebuehr + (gebuehr + 1) / 2)

/-- § 3 Abs 1 und 2 nebeneinander, drei Lesarten: (Erhöhungen addiert bis höchstens
das Doppelte; Abs 2 erst auf die nach Abs 1 erhöhte Gebühr; Erhöhungen addiert ohne Grenze). -/
def kombiniert (tarif erhoeht : Nat) : Nat × Nat × Nat :=
  (aufrunden10 (min (erhoeht + (tarif + 1) / 2) (2 * tarif)), mitZeitzuschlag erhoeht,
    aufrunden10 (erhoeht + (tarif + 1) / 2))

/-! ## § 4a: Behinderung einer Partei -/

/-- § 4a: Die Gebühr rechnet ohne das zusätzliche Erfordernis, das aus der Behinderung folgt. -/
def gebuehrBeiBehinderung (ohneErfordernis _mitErfordernis : Nat) : Nat := ohneErfordernis

/-! ## § 7: mehrere Rechtsgeschäfte in einer Urkunde -/

/-- Ein in der Urkunde enthaltenes weiteres Rechtsgeschäft. -/
structure Geschaeft where
  /-- Die Gebühr, die für dieses Geschäft für sich zu entrichten wäre (Cent). -/
  gebuehr : Nat
  /-- Zusammenhängender Bestandteil des Hauptgeschäfts (Satz 1). -/
  bestandteil : Bool
  /-- Nebengeschäft oder Nebenverabredung zur Sicherung oder Erfüllung des Hauptgeschäfts, zwischen denselben
  Parteien, in der Urkunde über das Hauptgeschäft (Satz 2). -/
  sicherungOderErfuellung : Bool
  /-- Zweiter, inhaltsgleicher Abschluss desselben Geschäfts. *Lesart:* RS0070807 betrifft einen zweimal abgeschlossenen
  inhaltsgleichen Kaufvertrag (§ 7 Satz 2 analog, dafür Erhöhung nach § 3); die Übertragung auf dieses Merkmal ist eine
  Auslegung des Modells. -/
  inhaltsgleicheWiederholung : Bool

/-- § 7: Für dieses weitere Geschäft ist eine eigene Gebühr zu entrichten. -/
def Geschaeft.eigeneGebuehr (g : Geschaeft) : Bool :=
  !g.bestandteil && !g.sicherungOderErfuellung && !g.inhaltsgleicheWiederholung

/-- § 7: Gebühr der Urkunde: Hauptgeschäft und alle weiteren mit eigener Gebühr. -/
def urkundeGebuehr (haupt : Nat) (weitere : List Geschaeft) : Nat :=
  haupt + ((weitere.filter (·.eigeneGebuehr)).map (·.gebuehr)).foldr (· + ·) 0

/-! ## § 8: nicht vollendete Tätigkeiten, § 9: unwirksame Urkunden -/

/-- § 8: Anspruch bei unvollendeter Tätigkeit: Teil der Gebühr entsprechend der erbrachten Leistung (in
Hundertsteln), soweit den Notar kein Verschulden trifft oder die Leistung verwertbar ist. Bei Verschulden zählt nur
`verwertbarProzent`, der verwertbare Teil der erbrachten Leistung. `none`: mehr als die ganze Leistung erbracht oder
mehr verwertbar als erbracht (unmögliche Eingaben). -/
def unvollendet (gebuehr erbrachtProzent : Nat) (verschuldet : Bool) (verwertbarProzent : Nat) : Option Nat :=
  if 100 < erbrachtProzent ∨ erbrachtProzent < verwertbarProzent then none
  else some (aufrunden10 ((gebuehr * (if verschuldet then verwertbarProzent else erbrachtProzent) + 99) / 100))

/-- § 9 Fall 1: Die Urkunde ist unwirksam, und das liegt am Verschulden des Notars (auch Formgebrechen). -/
def keineGebuehrUnwirksam (unwirksam verschuldenNotar : Bool) : Bool := unwirksam && verschuldenNotar

/-- § 9 Fall 2: Ausfertigungen, Auszüge, Abschriften, Zeugnisse und Beurkundungen, die wegen eines Mangels
unbrauchbar sind: keine Gebühr (ohne Frage nach dem Verschulden). -/
def keineGebuehrUnbrauchbar (unbrauchbarWegenMangel : Bool) : Bool := unbrauchbarWegenMangel

/-- § 9: die geschuldete Gebühr. `urkunde`: es geht um die errichtete Urkunde selbst (Fall 1), sonst um eine
Ausfertigung, Abschrift, ein Zeugnis oder eine Beurkundung im Sinn des Falls 2; der Aufrufer ordnet zu. -/
def nachParagraph9 (gebuehr : Nat) (urkunde unwirksam verschuldenNotar unbrauchbar : Bool) : Nat :=
  if urkunde && keineGebuehrUnwirksam unwirksam verschuldenNotar then 0
  else if !urkunde && keineGebuehrUnbrauchbar unbrauchbar then 0
  else gebuehr

/-! ## Beispiele -/

/-- § 3 Abs 1: die tarifmäßige Gebühr ja, darunter offen, bis zum Doppelten nur mit Merkmal, darüber nie. -/
example : erhoehungZulaessig .nein 10000 9999 = .offen ∧ erhoehungZulaessig .nein 10000 10000 = .ja ∧ erhoehungZulaessig .nein 10000 10001 = .nein ∧
    erhoehungZulaessig .ja 10000 20000 = .ja ∧ erhoehungZulaessig .ja 10000 20001 = .nein ∧
    erhoehungZulaessig .offen 10000 15000 = .offen := by decide

/-- § 3 Abs 2: Samstag 26. Dezember 2026, Sonntag 27. Dezember, Feiertag 25. Dezember (Freitag), Werktag 28. -/
example : freierTag ⟨2026, 12, 26⟩ = true ∧ freierTag ⟨2026, 12, 27⟩ = true ∧ freierTag ⟨2026, 12, 25⟩ = true ∧
    freierTag ⟨2026, 12, 28⟩ = false := by decide

/-- Uhrzeiten an den Grenzen. -/
example : nachtzeit (18 * 60) = .offen ∧ nachtzeit (18 * 60 + 1) = .ja ∧ nachtzeit (18 * 60 - 1) = .nein ∧
    nachtzeit (8 * 60) = .offen ∧ nachtzeit (8 * 60 - 1) = .ja ∧ nachtzeit (8 * 60 + 1) = .nein ∧
    nachtzeit 0 = .ja := by decide

/-- § 3 Abs 1 und 2 nebeneinander: Die drei Lesarten gehen auseinander. -/
example : kombiniert 10000 18000 = (20000, 27000, 23000) := by decide

/-- § 8: der Teilbetrag wird nach § 11 aufgerundet. -/
example : unvollendet 17430 33 false 0 = some 5760 := by decide

/-- § 8: ohne Verschulden der erbrachte Teil, mit Verschulden nur der verwertbare; unmögliche Anteile. -/
example : unvollendet 10000 40 false 0 = some 4000 ∧ unvollendet 10000 40 true 40 = some 4000 ∧
    unvollendet 10000 40 true 25 = some 2500 ∧ unvollendet 10000 40 true 0 = some 0 ∧
    unvollendet 10000 150 false 0 = none ∧ unvollendet 10000 40 true 41 = none := by decide

/-- § 9: ohne Verschulden bleibt die unwirksame Urkunde gebührenpflichtig; die unbrauchbare Abschrift nie. -/
example : nachParagraph9 500 true true false false = 500 ∧ nachParagraph9 500 true true true false = 0 ∧
    nachParagraph9 500 false false false true = 0 ∧ nachParagraph9 500 false false false false = 500 := by decide

/-- § 7: Kaufvertrag mit Pfandbestellung zur Sicherung und zusätzlicher Vollmacht. -/
example : urkundeGebuehr 17430 [⟨1000, false, true, false⟩, ⟨860, false, false, false⟩] = 18290 := by decide

/-! ## Sätze -/

/-- § 3 Abs 2: Werktags zwischen 8 und 18 Uhr fällt kein Zuschlag an, egal aus welchem Anlass. -/
theorem zuschlag_zeitfenster (d : Datum) (m : Nat) (a : Anlass)
    (hd : ¬ (¬ d.gueltig ∨ Datum.lt d ⟨1974, 1, 1⟩)) (h : freierTagW d = .nein) (h1 : 8 * 60 < m) (h2 : m < 18 * 60) : zeitzuschlag d m a = .nein := by
  have hd' : ¬ (¬ d.gueltig ∨ Datum.lt d ⟨1974, 1, 1⟩ ∨ 1440 ≤ m) := by
    intro x
    rcases x with x | x | x
    · exact hd (Or.inl x)
    · exact hd (Or.inr x)
    · omega
  have hn : nachtzeit m = .nein := by
    unfold nachtzeit
    rw [ite_eq_right (by omega), ite_eq_right (by omega)]
  unfold zeitzuschlag
  rw [ite_eq_right hd', h, hn]
  cases a.liegtVor <;> rfl

example : zeitzuschlag ⟨2026, 12, 28⟩ (10 * 60) ⟨.ja, true⟩ = .nein := by decide

/-- § 3 Abs 2: Am freien Tag fällt der Zuschlag an, wenn die Partei die Zeit verlangt, zu jeder Uhrzeit. -/
theorem zuschlag_freier_tag (d : Datum) (m : Nat) (g : Wertung) (hd : ¬ (¬ d.gueltig ∨ Datum.lt d ⟨1974, 1, 1⟩))
    (hm : m < 1440) (h : freierTagW d = .ja) : zeitzuschlag d m ⟨g, true⟩ = .ja := by
  have hd' : ¬ (¬ d.gueltig ∨ Datum.lt d ⟨1974, 1, 1⟩ ∨ 1440 ≤ m) := by
    intro x
    rcases x with x | x | x
    · exact hd (Or.inl x)
    · exact hd (Or.inr x)
    · omega
  unfold zeitzuschlag Anlass.liegtVor
  rw [ite_eq_right hd', h]
  cases g <;> cases hn : nachtzeit m <;> rfl

example : zeitzuschlag ⟨2026, 12, 26⟩ (10 * 60) ⟨.nein, true⟩ = .ja ∧
    zeitzuschlag ⟨2026, 12, 26⟩ (10 * 60) ⟨.nein, false⟩ = .nein := by decide

/-- Vor dem 1. Jänner 1974 sagt das Modell nichts. -/
example : zeitzuschlag ⟨1973, 12, 31⟩ (20 * 60) ⟨.nein, true⟩ = .offen ∧
    zeitzuschlag ⟨1974, 1, 1⟩ (20 * 60) ⟨.nein, true⟩ = .ja ∧
    zeitzuschlag ⟨1980, 4, 9⟩ (10 * 60) ⟨.nein, true⟩ = .offen ∧
    zeitzuschlag ⟨2000, 1, 1⟩ (10 * 60) ⟨.nein, true⟩ = .ja ∧
    zeitzuschlag ⟨2026, 2, 30⟩ (20 * 60) ⟨.nein, true⟩ = .offen ∧
    zeitzuschlag ⟨2026, 12, 26⟩ 1440 ⟨.nein, true⟩ = .offen ∧
    zeitzuschlag ⟨2026, 12, 26⟩ 1439 ⟨.nein, true⟩ = .ja := by decide

/-- § 3 Abs 2 erhöht nie weniger als um die Hälfte (nach § 11 aufgerundet). -/
theorem zeitzuschlag_mindestens_haelfte (g : Nat) : g + g / 2 ≤ mitZeitzuschlag g := by
  unfold mitZeitzuschlag aufrunden10
  omega

example : mitZeitzuschlag 17430 = 26150 := by decide

/-- § 4a: Die Behinderung einer Partei ändert die Gebühr nie. -/
theorem behinderung_unerheblich (g m n : Nat) : gebuehrBeiBehinderung g m = gebuehrBeiBehinderung g n := rfl

example : gebuehrBeiBehinderung 5000 9000 = 5000 := by decide

/-- § 7: Ohne weitere eigenständige Geschäfte bleibt es bei der Gebühr des Hauptgeschäfts. -/
theorem mehrere_geschaefte_ohne_eigene (haupt : Nat) (weitere : List Geschaeft)
    (h : ∀ g ∈ weitere, g.eigeneGebuehr = false) : urkundeGebuehr haupt weitere = haupt := by
  unfold urkundeGebuehr
  rw [List.filter_eq_nil_iff.mpr (fun g hg => by simp [h g hg])]
  rfl

example : urkundeGebuehr 100 [⟨9, true, false, false⟩, ⟨7, false, true, false⟩, ⟨3, false, false, true⟩] = 100 := by
  decide

/-- § 8 (RS0038401): Die Pensionierung ist kein Verschulden: Der Anspruch besteht nach dem erbrachten Teil.
Ausgewiesen: entfaltet nur `unvollendet`. -/
theorem pensionierung_kein_verschulden (g p q : Nat) (hp : p ≤ 100) (hq : q ≤ p) :
    unvollendet g p false q = some (aufrunden10 ((g * p + 99) / 100)) := by
  have : ¬ (100 < p ∨ p < q) := by omega
  simp [unvollendet, this]

example : unvollendet 100000 75 false 0 = some 75000 := by decide

end AustrianLawLean.NTG.Zuschlaege
