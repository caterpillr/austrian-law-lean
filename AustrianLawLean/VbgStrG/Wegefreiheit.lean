import AustrianLawLean.VbgStrG.Enteignung

/-!
# Vorarlberger Straßengesetz: Wanderwege und Wegefreiheit (§§ 33 bis 37)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 25. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 33 `LVB40041432`, § 34
`LVB40041433` und § 37 `LVB40041434` (gültig ab 18. 2. 2021), § 35 `LVB40009695` (ab 1. 1. 2013), § 36 `LVB40009718` (ab 1. 1. 2014).
Zitate (RIS):
* **§ 33 Abs 1:** „Die Eigentümer von öffentlichen Privatstraßen, die nach ihrer Art nur für den Verkehr von Fußgängern oder Tieren benützbar sind und vorwiegend dem Wandern dienen (Wanderwege), haben zu dulden, dass Gemeinden oder in Vorarlberg tätige Organisationen, deren satzungsgemäßer Zweck auch die Förderung des Wanderns ist, diese Wege im bisherigen Umfang erhalten und an solchen Wegen Wegweiser und Markierungszeichen anbringen.“
* **§ 33 Abs 2:** „Wenn es die übliche land- oder forstwirtschaftliche Nutzung erfordert, darf der Gemeingebrauch von Wanderwegen vom Straßenerhalter vorübergehend ganz oder teilweise beschränkt werden. Wenn es zur Vermeidung oder Behebung von Schäden am Weg oder zur Vermeidung von Gefahren für die Wegebenützer notwendig ist, darf der Gemeingebrauch von Wanderwegen überdies auch von der Gemeinde oder Organisation, die die Erhaltung nach Abs. 1 übernommen hat, vorübergehend ganz oder teilweise beschränkt werden.“
* **§ 33 Abs 4:** „Soweit eine Straße, die dem Verkehr von Kraftfahrzeugen dient, auf einer Länge von mehr als 300 m auf Wanderwegen gebaut wird, hat der Straßenerhalter dafür zu sorgen, dass auf oder neben dieser Straße ein für Fußgänger geeigneter Weg (Verkehrsfläche) zur Verfügung steht. Dieser Weg sollte nach Möglichkeit mit keinem Belag versehen sein; er darf jedenfalls keinen Hartbelag aufweisen.“
* **§ 33 Abs 6:** „Im Weiteren und unter Anschluss der Niederschrift sind die Eigentümer mindestens sechs Wochen vor der beabsichtigten Verlegung über diese schriftlich zu verständigen. Wird die Verlegung innerhalb dieser Frist schriftlich verweigert, hat die Behörde auf Antrag über die Notwendigkeit und den Umfang der Verlegung mit Bescheid zu entscheiden.“
* **§ 33 Abs 7:** „Kommt eine Einigung über die Entschädigung nicht zustande, so kann der Eigentümer bei sonstigem Verlust des Anspruchs spätestens drei Jahre nach der Verlegung des Wanderweges die Festsetzung der Entschädigung bei der Bezirkshauptmannschaft beantragen.“
* **§ 34 Abs 1:** „Unproduktive Grundstücke, ausgenommen Bauwerke, dürfen von Fußgängern auch ohne Einverständnis des Grundeigentümers jederzeit betreten und zum Schifahren oder Rodeln benützt werden, soweit sie nicht eingefriedet oder nicht durch Aufschriften oder ähnliche Vorkehrungen als abgesperrt bezeichnet sind. Eine solche Einfriedung oder Absperrung ist nur zulässig, soweit sie wirtschaftlich notwendig ist.“
* **§ 35 Abs 1:** „Land- oder forstwirtschaftliche Grundstücke, ausgenommen Bauwerke, Äcker, Wiesen und Weingärten, dürfen von Fußgängern auch ohne Einverständnis des Grundeigentümers betreten und zum Schifahren oder Rodeln benützt werden, soweit sie nicht eingefriedet oder nicht durch Aufschriften oder ähnliche Vorkehrungen als abgesperrt bezeichnet sind. Während der Zeit einer Schneedecke dürfen Äcker und Wiesen jedoch unter den vorgenannten Voraussetzungen zum Schifahren oder Rodeln benützt werden. Eine Absperrung ist nur zulässig, soweit sie aus land- oder forstwirtschaftlichen Gründen notwendig ist.“
* **§ 35 Abs 2:** „Beim Betreten von im Abs. 1 genannten Grundstücken darf kein Schaden verursacht und das Vieh nicht belästigt werden.“
* **§ 36 Abs 1:** „Ein 10 m breiter Streifen am Ufer des Bodensees, ausgenommen Bauwerke, darf von Fußgängern auch ohne Einverständnis des Grundeigentümers jederzeit betreten werden, soweit es sich nicht um nach Abs. 2 bewilligte Einfriedungen handelt.“
* **§ 37 Abs 1:** „Soweit dies aus Gründen der öffentlichen Sicherheit, der Kultur, der Wirtschaft oder des Sports erforderlich ist, kann die Gemeindevertretung durch Verordnung Beschränkungen der Wegefreiheit nach den §§ 34 und 35 verfügen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 25. 12. 2026: `LStG Vlbg 2013` §§ 34, 35 und 36 je 0 Treffer; § 33 ein Treffer (Ra 2017/06/0198,
21. 1. 2020, ECLI:AT:VWGH:2020:RA2017060198.L03): Er gibt den Bericht zur Regierungsvorlage des Vorgängergesetzes wieder, wonach nur
baulich angelegte Wege Wanderwege sind; § 33 Abs 8 erstreckt die Abs 1 bis 7 heute auch auf sichtbare Pfade. § 37 nicht abgefragt. OGH ohne
Treffer mit den Suchworten ‚Vorarlberg Straßengesetz Wegefreiheit‘.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: §§ 33, 34, 37 ab 18. 2. 2021, § 35 ab 1. 1. 2013, § 36 ab 1. 1. 2014.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Eine nicht notwendige Einfriedung (§ 34 Abs 1, § 35 Abs 1):** Das Betretungsrecht besteht, „soweit“ nicht eingefriedet ist; die
  Einfriedung ist aber nur „soweit“ notwendig zulässig. Ob eine unzulässige Einfriedung das Recht trotzdem ausschließt, sagt der Wortlaut
  nicht. Das Modell antwortet dann `offen`.
* **Schneedecke (§ 35 Abs 1 Satz 2):** Er nennt nur Schifahren und Rodeln. Das Betreten eines verschneiten Ackers zu Fuß ohne Ski ist
  damit nicht erfasst.

## Befunde

* **Am Uferstreifen des Bodensees ist das Gehen bis 10 m gedeckt; das Modell wendet die Beschränkung nach § 37 dort nicht an (`bodensee_zu_fuss_gedeckt`).**
* **Radfahren ist von keiner der drei Wegefreiheiten gedeckt (`radfahren_nicht_gedeckt`).**

## Nicht modelliert

* § 33 Abs 3 (Böschung, Markierung an der Schnittstelle), Abs 5 (Verlegung nach Naturereignissen: nur die Fristen der Abs 6 und 7),
  Abs 8 (Pfade: die sinngemäße Anwendung ist im Feld `wanderweg` enthalten, ein Pfad nach Abs 8 zählt als Wanderweg).
* § 36 Abs 2 (Ausnahmebewilligung: nur als Tatsache `bewilligteAusnahme`); die Lage des Streifens nach dem Wasserstand.
* § 37 Abs 2 und 3 (Kundmachung; Pfade); ob eine Verordnung nach § 37 wirksam erlassen ist, ist die Tatsache `beschraenkt`.
* Jagd-, Forst- und Naturschutzrecht, die daneben gelten; insbesondere das Betretungsrecht des Waldes nach § 33 ForstG 1975.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000752/p33/abs1/satz2: Verordnungsermächtigung zur Gestaltung der Zeichen
* @nicht-modelliert 20000752/p34/abs2/satz2: Verordnungsermächtigung zur Gestaltung der Zeichen
* @nicht-modelliert 20000752/p34/abs2/satz3: Verordnungsermächtigung zur Gestaltung der Zeichen
* @nicht-modelliert 20000752/p33/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p33/abs5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p33/abs6/satz1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p33/abs6/satz3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p33/abs7/satz1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p33/abs7/satz3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p34/abs2/satz1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p36/abs1/satz2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p36/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p37/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000752/p37/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
-/

-- Modultabelle: §§ 33 bis 37 Vorarlberger Straßengesetz (Wanderwege, Wegefreiheit in unproduktivem und land- und forstwirtschaftlichem Gebiet und am Bodenseeufer) | `bodensee_zu_fuss_gedeckt`, `radfahren_nicht_gedeckt`

namespace AustrianLawLean.VbgStrG.Wegefreiheit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion Ende)
open AustrianLawLean.NOeStrG.Enteignung (fristWahrt)

/-- Inkrafttreten §§ 33, 34 und 37 (LGBl. Nr. 10/2021). -/
def ab2021 : Datum := ⟨2021, 2, 18⟩
/-- Inkrafttreten § 35. -/
def ab2013 : Datum := ⟨2013, 1, 1⟩
/-- Inkrafttreten § 36 (LGBl. Nr. 44/2013). -/
def ab2014 : Datum := ⟨2014, 1, 1⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-- Was jemand tun will. -/
inductive Taetigkeit where
  /-- Zu Fuß betreten. -/
  | gehen
  | schifahren
  | rodeln
  /-- Radfahren, Reiten, Zelten und alles Übrige. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Antwort der Wegefreiheit. `nichtGedeckt` heißt nicht „verboten“: Andere Rechtsgründe (Zustimmung, Gemeingebrauch, Forstgesetz)
    prüft das Modell nicht. -/
inductive Befugnis where
  /-- Die Wegefreiheit deckt die Tätigkeit ohne Zustimmung des Eigentümers. -/
  | gedeckt
  /-- Die Wegefreiheit deckt sie nicht. -/
  | nichtGedeckt
  /-- Der Wortlaut entscheidet es nicht (Einfriedung ohne Notwendigkeit). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Antwort für eingefriedete oder als abgesperrt bezeichnete Grundstücke: Ist die Absperrung notwendig, sperrt sie; sonst offen. -/
def hinterSperre (gesperrt : Bool) (notwendig : Wertung) : Befugnis :=
  if !gesperrt then .gedeckt else match notwendig with
    | .ja => .nichtGedeckt
    | _ => .offen

/-- **§ 34 Abs 1 mit § 37 Abs 1**: Unproduktive Grundstücke. `bauwerk`: es handelt sich um ein Bauwerk; `gesperrt`: eingefriedet oder als
    abgesperrt bezeichnet; `notwendig`: wirtschaftlich notwendig; `beschraenkt`: eine Verordnung der Gemeindevertretung nach § 37 erfasst
    die Tätigkeit.
    @key 20000752/p34/abs1
    @key 20000752/p37/abs1 -/
def unproduktiv (tag : Datum) (t : Taetigkeit) (bauwerk gesperrt : Bool) (notwendig : Wertung) (beschraenkt : Bool) : Option Befugnis :=
  seit ab2021 tag (
    if t = .andere ∨ bauwerk ∨ beschraenkt then .nichtGedeckt else hinterSperre gesperrt notwendig)

/-- Die Art eines land- oder forstwirtschaftlichen Grundstücks, soweit § 35 sie unterscheidet. -/
inductive Flaeche where
  /-- Acker oder Wiese. -/
  | ackerOderWiese
  | weingarten
  | bauwerk
  /-- Jedes andere land- oder forstwirtschaftliche Grundstück, etwa ein Wald. Eine Weide kann als Wiese gelten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 mit § 37 Abs 1**: Land- und forstwirtschaftliche Grundstücke. Bauwerke, Äcker, Wiesen und Weingärten sind ausgenommen;
    während einer Schneedecke (`schnee`) dürfen Äcker und Wiesen zum Schifahren oder Rodeln benützt werden (nicht zum Gehen).
    `notwendig`: die Absperrung ist aus land- oder forstwirtschaftlichen Gründen notwendig. `beschraenkt` setzt eine Verordnung
    nach § 37 voraus, die erst seit 18. 2. 2021 in dieser Fassung gilt.
    @key 20000752/p35/abs1 -/
def landwirtschaftlich (tag : Datum) (t : Taetigkeit) (f : Flaeche) (schnee gesperrt : Bool) (notwendig : Wertung) (beschraenkt : Bool) :
    Option Befugnis :=
  seit ab2013 tag (
    if t = .andere ∨ beschraenkt then .nichtGedeckt
    else match f with
      | .bauwerk => .nichtGedeckt
      | .weingarten => .nichtGedeckt
      | .ackerOderWiese =>
        if schnee ∧ (t = .schifahren ∨ t = .rodeln) then hinterSperre gesperrt notwendig else .nichtGedeckt
      | .sonstige => hinterSperre gesperrt notwendig)

/-- **§ 35 Abs 2**: Beim Betreten darf kein Schaden verursacht und das Vieh nicht belästigt werden. `true` = die Pflicht ist eingehalten.
    @key 20000752/p35/abs2 -/
def schonendBetreten (tag : Datum) (schaden viehBelaestigt : Bool) : Option Bool := seit ab2013 tag (!schaden && !viehBelaestigt)

/-- **§ 36 Abs 1**: Der 10 m breite Uferstreifen am Bodensee. `abstandCm`: Abstand vom Ufer (je nach Wasserstand); `bewilligteAusnahme`:
    eine nach Abs 2 mit Bescheid bewilligte Ausnahme (Einfriedung oder andere). Die Gemeinde kann nach § 37 nur die §§ 34 und 35 beschränken, nicht § 36.
    Wer weiter als 10 m vom Ufer steht, ist von § 36 nicht erfasst.
    @key 20000752/p36/abs1/satz1 -/
def bodenseeufer (tag : Datum) (t : Taetigkeit) (abstandCm : Nat) (bauwerk bewilligteAusnahme : Bool) : Option Befugnis :=
  seit ab2014 tag (
    if t = .gehen ∧ abstandCm ≤ 1000 ∧ ¬ bauwerk ∧ ¬ bewilligteAusnahme then .gedeckt else .nichtGedeckt)

/-- **§ 36 Abs 1 Satz 3**: Ist eine Sperre des Zugangs zum See im Uferstreifen untersagt? Nicht für bewilligte Einfriedungen.
    @key 20000752/p36/abs1/satz3 -/
def zugangssperreUntersagt (tag : Datum) (abstandCm : Nat) (behindertZugang bewilligt : Bool) : Option Bool :=
  seit ab2014 tag (decide (abstandCm ≤ 1000) && behindertZugang && !bewilligt)

/-- **§ 33 Abs 1 mit Abs 8**: Muss der Eigentümer die Erhaltung des Wegs durch diese Stelle dulden? `wanderweg`: öffentliche
    Privatstraße nur für Fußgänger oder Tiere, vorwiegend zum Wandern (oder Pfad nach Abs 8); `traeger`: Gemeinde oder in Vorarlberg tätige
    Organisation mit dem Satzungszweck der Wanderförderung; `imBisherigenUmfang`: die Erhaltung geht nicht darüber hinaus.
    @key 20000752/p33/abs1/satz1
    @key 20000752/p33/abs8 -/
def duldungErhaltung (tag : Datum) (wanderweg traeger imBisherigenUmfang : Bool) : Option Bool :=
  seit ab2021 tag (wanderweg && traeger && imBisherigenUmfang)

/-- Wer den Wanderweg beschränkt. -/
inductive Beschraenker where
  | strassenerhalter
  /-- Gemeinde oder Organisation, die die Erhaltung nach Abs 1 übernommen hat. -/
  | erhaltendeStelle
  | sonst
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2**: Darf der Gemeingebrauch eines Wanderwegs beschränkt werden? Der Straßenerhalter vorübergehend wegen der üblichen land-
    oder forstwirtschaftlichen Nutzung (`nutzung`); die erhaltende Stelle vorübergehend wegen Schäden am Weg oder Gefahren (`gefahr`). Für
    den Straßenerhalter schließt das andere Gründe nicht aus: Dafür gilt § 4 Abs 2 (`VbgStrG.Benuetzung.beschraenkungNichtAusgeschlossen`), den diese
    Funktion nicht fragt, darum dort `offen`.
    @key 20000752/p33/abs2 -/
def wanderwegBeschraenkbar (tag : Datum) (wer : Beschraenker) (vorübergehend : Bool) (nutzung gefahr : Wertung) : Option Wertung :=
  seit ab2021 tag (match wer with
    | .strassenerhalter => if vorübergehend ∧ nutzung = .ja then .ja else .offen
    | .erhaltendeStelle => if vorübergehend then gefahr else .nein
    | .sonst => .nein)

/-- **§ 33 Abs 4**: Braucht es beim Bau einer Straße für Kraftfahrzeuge auf Wanderwegen einen Fußweg? Nur bei mehr als 300 m.
    @key 20000752/p33/abs4/satz1 -/
def ersatzwegNoetig (tag : Datum) (fuerKraftfahrzeuge : Bool) (laengeAufWanderwegM : Nat) : Option Bool :=
  seit ab2021 tag (fuerKraftfahrzeuge && decide (300 < laengeAufWanderwegM))

/-- **§ 33 Abs 4 Satz 2**: Ein Hartbelag ist auf dem Ersatzweg jedenfalls unzulässig. `true` = dieser Satz verbietet ihn nicht.
    @key 20000752/p33/abs4/satz2 -/
def ersatzwegBelagNichtVerboten (tag : Datum) (hartbelag : Bool) : Option Bool := seit ab2021 tag (!hartbelag)

/-- **§ 33 Abs 6 Satz 2**: Sind die Eigentümer mindestens sechs Wochen (42 Tage) vor der beabsichtigten Verlegung verständigt worden?
    Zurückberechnete Frist: Ist der letzte Tag ein freier Tag, ist offen, ob schon der Werktag davor nötig ist.
    @key 20000752/p33/abs6/satz2 -/
def verlegungRechtzeitigAngekuendigt (k : Fristkalender) (verstaendigung verlegung : Datum) : Option Wertung :=
  if verstaendigung.lt ab2021 ∨ verlegung.lt ab2021 then none
  else some ((Fristfunktion.rueckwaerts.ende k (verlegung.toTag - 42)).rechtzeitig verstaendigung.toTag)

/-- **§ 33 Abs 7**: Antrag auf Festsetzung der Entschädigung bei der Bezirkshauptmannschaft spätestens drei Jahre nach der Verlegung
    (Ende an freien Tagen wie `NOeStrG.Enteignung.fristWahrt`).
    @key 20000752/p33/abs7/satz2 -/
def entschaedigungsantragRechtzeitig (k : Fristkalender) (verlegung tag : Datum) : Option Wertung :=
  if verlegung.lt ab2021 then none else some (fristWahrt k verlegung (verlegung.plusJahre 3) tag)

/-- **Am Uferstreifen wirkt eine Beschränkung nach § 37 nicht: die Funktion hat dafür keine Eingabe, und zu Fuß ist jeder Punkt bis 10 m
    gedeckt** (ohne Bauwerk und bewilligte Ausnahme). -/
theorem bodensee_zu_fuss_gedeckt (tag : Datum) (h : tag.lt ab2014 = false) (a : Nat) (ha : a ≤ 1000) :
    bodenseeufer tag .gehen a false false = some .gedeckt := by
  simp [bodenseeufer, seit, h, ha]

/-- **Radfahren, Reiten oder Zelten ist von keiner der drei Wegefreiheiten gedeckt**, auch ohne Sperre und Beschränkung. -/
theorem radfahren_nicht_gedeckt (tag : Datum) (h : tag.lt ab2021 = false) (h' : tag.lt ab2013 = false) (h'' : tag.lt ab2014 = false)
    (f : Flaeche) (s g b : Bool) (n : Wertung) (a : Nat) :
    unproduktiv tag .andere false g n b = some .nichtGedeckt ∧ landwirtschaftlich tag .andere f s g n b = some .nichtGedeckt ∧
      bodenseeufer tag .andere a false false = some .nichtGedeckt := by
  simp [unproduktiv, landwirtschaftlich, bodenseeufer, seit, h, h', h'']

example : unproduktiv ⟨2026, 7, 1⟩ .gehen false false .offen false = some .gedeckt ∧
    unproduktiv ⟨2026, 7, 1⟩ .gehen false true .ja false = some .nichtGedeckt ∧
    unproduktiv ⟨2026, 7, 1⟩ .gehen false true .nein false = some .offen ∧
    unproduktiv ⟨2026, 7, 1⟩ .rodeln true false .offen false = some .nichtGedeckt ∧
    unproduktiv ⟨2026, 7, 1⟩ .schifahren false false .offen true = some .nichtGedeckt ∧
    unproduktiv ⟨2021, 2, 17⟩ .gehen false false .offen false = none := by decide
example : landwirtschaftlich ⟨2026, 7, 1⟩ .gehen .sonstige false false .offen false = some .gedeckt ∧
    landwirtschaftlich ⟨2026, 7, 1⟩ .gehen .ackerOderWiese false false .offen false = some .nichtGedeckt ∧
    landwirtschaftlich ⟨2027, 1, 10⟩ .gehen .ackerOderWiese true false .offen false = some .nichtGedeckt ∧
    landwirtschaftlich ⟨2027, 1, 10⟩ .schifahren .ackerOderWiese true false .offen false = some .gedeckt ∧
    landwirtschaftlich ⟨2027, 1, 10⟩ .rodeln .weingarten true false .offen false = some .nichtGedeckt ∧
    landwirtschaftlich ⟨2027, 1, 10⟩ .rodeln .ackerOderWiese true true .ja false = some .nichtGedeckt ∧
    landwirtschaftlich ⟨2026, 7, 1⟩ .gehen .bauwerk false false .offen false = some .nichtGedeckt ∧
    schonendBetreten ⟨2026, 7, 1⟩ false false = some true ∧ schonendBetreten ⟨2026, 7, 1⟩ false true = some false := by decide
example : bodenseeufer ⟨2026, 7, 1⟩ .gehen 1000 false false = some .gedeckt ∧ bodenseeufer ⟨2026, 7, 1⟩ .gehen 1001 false false = some .nichtGedeckt ∧
    bodenseeufer ⟨2026, 7, 1⟩ .gehen 0 false true = some .nichtGedeckt ∧ bodenseeufer ⟨2013, 12, 31⟩ .gehen 0 false false = none ∧
    zugangssperreUntersagt ⟨2026, 7, 1⟩ 500 true false = some true ∧ zugangssperreUntersagt ⟨2026, 7, 1⟩ 500 true true = some false ∧
    zugangssperreUntersagt ⟨2026, 7, 1⟩ 1001 true false = some false := by decide
example : duldungErhaltung ⟨2026, 7, 1⟩ true true true = some true ∧ duldungErhaltung ⟨2026, 7, 1⟩ true true false = some false ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .strassenerhalter true .ja .nein = some .ja ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .erhaltendeStelle true .ja .nein = some .nein ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .erhaltendeStelle true .nein .ja = some .ja ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .strassenerhalter false .ja .ja = some .offen ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .strassenerhalter true .nein .ja = some .offen ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .erhaltendeStelle false .ja .ja = some .nein ∧
    wanderwegBeschraenkbar ⟨2026, 7, 1⟩ .sonst true .ja .ja = some .nein := by decide
example : ersatzwegNoetig ⟨2026, 7, 1⟩ true 300 = some false ∧ ersatzwegNoetig ⟨2026, 7, 1⟩ true 301 = some true ∧
    ersatzwegNoetig ⟨2026, 7, 1⟩ false 5000 = some false ∧ ersatzwegBelagNichtVerboten ⟨2026, 7, 1⟩ true = some false := by decide
-- Verlegung am Montag, 15. 6. 2026: 42 Tage davor ist Montag, der 4. 5. 2026.
example : verlegungRechtzeitigAngekuendigt {} ⟨2026, 5, 4⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    verlegungRechtzeitigAngekuendigt {} ⟨2026, 5, 5⟩ ⟨2026, 6, 15⟩ = some .nein := by decide +kernel
-- Verlegung am 10. 3. 2025: Fristende Freitag, 10. 3. 2028.
example : entschaedigungsantragRechtzeitig {} ⟨2025, 3, 10⟩ ⟨2028, 3, 10⟩ = some .ja ∧
    entschaedigungsantragRechtzeitig {} ⟨2025, 3, 10⟩ ⟨2028, 3, 11⟩ = some .nein ∧
    entschaedigungsantragRechtzeitig {} ⟨2021, 2, 17⟩ ⟨2024, 1, 1⟩ = none := by decide +kernel
example : bodenseeufer ⟨2026, 8, 1⟩ .gehen 999 false false = some .gedeckt := bodensee_zu_fuss_gedeckt _ (by decide) 999 (by decide)
example : unproduktiv ⟨2026, 8, 1⟩ .andere false false .offen false = some .nichtGedeckt :=
  (radfahren_nicht_gedeckt _ (by decide) (by decide) (by decide) .sonstige false false false .offen 0).1

end AustrianLawLean.VbgStrG.Wegefreiheit
