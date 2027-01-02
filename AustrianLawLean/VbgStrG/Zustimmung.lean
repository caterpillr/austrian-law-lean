import AustrianLawLean.VbgStrG.Wegefreiheit

/-!
# Vorarlberger Straßengesetz: Widerruf und Wirkung der Zustimmung, Ausnahmen am Bodensee, Verlegung von Wanderwegen (§§ 5, 6, 33, 36, 37)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 5 `LVB40009669` und § 6
`LVB40009670` (gültig ab 1. 1. 2013), § 33 `LVB40041432` (ab 18. 2. 2021), § 36 `LVB40009718` (ab 1. 1. 2014), § 37 `LVB40041434`
(ab 18. 2. 2021).
Zitate (RIS):
* **§ 5 Abs 2 Satz 3:** „Die Zustimmung kann aus wichtigen Gründen, insbesondere bei Wegfall der ursprünglichen Voraussetzungen, widerrufen werden.“ (gleichlautend § 6 Abs 1 Satz 4)
* **§ 6 Abs 1 Satz 5:** „Die Gebrauchserlaubnis hat dingliche Wirkung.“
* **§ 6 Abs 3:** „Der Straßenerhalter kann die Beseitigung oder Änderung eines ohne seine Zustimmung herbeigeführten Zustandes auf Kosten des Betroffenen verlangen.“
* **§ 33 Abs 3:** „Wird ein Wanderweg durch eine Straße, die dem Verkehr von Fahrzeugen dient, durchschnitten, muss der Straßenerhalter die Straßenböschung an der Schnittstelle für Fußgänger, die diesen Wanderweg nutzen, leicht begehbar gestalten; durch Wegweiser oder Markierungszeichen ist der weitere Verlauf des Wanderweges zu kennzeichnen.“
* **§ 33 Abs 5 Satz 1:** „Ist ein Wanderweg durch Naturereignisse, wie Vermurungen, Rutschungen u.dgl., zerstört worden, so kann er im betroffenen Abschnitt von der Gemeinde oder einer Organisation, die die Erhaltung nach Abs. 1 übernommen hat, nach Maßgabe des Abs. 6 verlegt werden, soweit dies zum Lückenschluss notwendig ist.“
* **§ 33 Abs 6 Sätze 2 und 3:** „Im Weiteren und unter Anschluss der Niederschrift sind die Eigentümer mindestens sechs Wochen vor der beabsichtigten Verlegung über diese schriftlich zu verständigen. Wird die Verlegung innerhalb dieser Frist schriftlich verweigert, hat die Behörde auf Antrag über die Notwendigkeit und den Umfang der Verlegung mit Bescheid zu entscheiden.“
* **§ 36 Abs 2:** „Ausnahmen von den Vorschriften des Abs. 1 kann die Behörde mit Bescheid bewilligen, soweit dies aus Gründen der öffentlichen Sicherheit, der Zollaufsicht, des Verkehrswesens, der Kultur, des Naturschutzes, des Sports oder zur Ausübung der Berufsfischerei oder eines Gewerbes erforderlich ist.“
* **§ 37 Abs 1:** „Soweit dies aus Gründen der öffentlichen Sicherheit, der Kultur, der Wirtschaft oder des Sports erforderlich ist, kann die Gemeindevertretung durch Verordnung Beschränkungen der Wegefreiheit nach den §§ 34 und 35 verfügen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 27. 12. 2026: `LStG Vlbg 2013` §§ 5, 6, 36 und 37 je 0 Treffer. § 33: ein Treffer (Ra 2017/06/0198
vom 21. 1. 2020): Wanderweg ist nur eine bauliche Anlage; ein bloß ausgetretener Pfad fällt nicht darunter. Für Pfade gilt seit der
Fassung LGBl. Nr. 10/2021 § 33 Abs 8 sinngemäß; die Funktionen hier gelten für Pfade nur, soweit Abs 8 reicht. OGH (Suchworte zu Widerruf der
Gebrauchserlaubnis und zum Uferstreifen) 0 Treffer.

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: §§ 5 und 6 ab 1. 1. 2013, § 36 ab 1. 1. 2014, §§ 33 und 37 ab 18. 2. 2021.
Frühere Fassungen sind nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 33 Abs 6 Satz 3 („innerhalb dieser Frist“):** Das sind die sechs Wochen. Sie können ab der Verständigung gezählt sein oder bis zur
  beabsichtigten Verlegung reichen. Wurde früher als sechs Wochen davor verständigt, liegen die beiden Enden auseinander;
  `verweigerungRechtzeitig` antwortet dazwischen `offen`.
* **§ 6 Abs 1 Satz 5 („dingliche Wirkung“):** Das Modell liest, dass die Gebrauchserlaubnis auch für den Rechtsnachfolger am Grundstück
  gilt (**Lesart**). Für die Zustimmung zum Sondergebrauch nach § 5 sagt der Text dazu nichts; dort ist die Antwort `offen`.

## Befunde

* **Die Zufahrtserlaubnis geht auf den neuen Eigentümer über (Lesart der dinglichen Wirkung), für den Sondergebrauch sagt das
  Gesetz dazu nichts (`giltFuerNachfolger`).**

## Nicht modelliert

* § 5 Abs 2 Satz 2 und § 6 Abs 1 Satz 3 (Bedingungen und Befristung ohne Maß); § 5 Abs 4 und § 6 Abs 4 Satz 3 (Höhe, Vorschüsse,
  Rechtsweg); § 6 Abs 4 Sätze 1 und 2 (wer die Kosten trägt, ohne Bedingung); § 36 Abs 1 Satz 2 (Wasserstand: die Eingabe `abstandCm` in
  `VbgStrG.Wegefreiheit.bodenseeufer` ist der Abstand beim jeweiligen Wasserstand).
* § 33 Abs 6 Satz 1 (Einvernehmen und Niederschrift, ohne genannte Folge), § 33 Abs 7 Sätze 1 und 3 (Höhe und Form; die Frist rechnet
  `VbgStrG.Wegefreiheit.entschaedigungsantragRechtzeitig`); § 37 Abs 2 und 3 (Ersichtlichmachung, Pfade).
-/

-- Modultabelle: §§ 5, 6, 33, 36, 37 Vorarlberger Straßengesetz (Widerruf und Nachfolge bei Zufahrten, Wanderwege verlegen, Ausnahmen am Bodensee) | `giltFuerNachfolger`, `verweigerung_nach_frist_und_verlegung_zu_spaet`

namespace AustrianLawLean.VbgStrG.Zustimmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.NOeStrG.Enteignung (fristWahrt beispielKalender)

/-- Inkrafttreten der Neukundmachung (§§ 5 und 6). -/
def ab2013 : Datum := ⟨2013, 1, 1⟩
/-- Inkrafttreten der Fassung des § 36. -/
def ab2014 : Datum := ⟨2014, 1, 1⟩
/-- Inkrafttreten der Fassungen der §§ 33 und 37 (LGBl. Nr. 10/2021). -/
def ab2021 : Datum := ⟨2021, 2, 18⟩

/-- Wert nur ab dem Geltungsbeginn `ab`, sonst `none`. -/
def seit {α : Type} (ab tag : Datum) (x : α) : Option α := if tag.lt ab then none else some x

/-! ## Zustimmung (§§ 5 und 6) -/

/-- **§ 5 Abs 2 Satz 3, § 6 Abs 1 Satz 4**: Kann die Zustimmung widerrufen werden? Aus wichtigen Gründen; der Wegfall der
    ursprünglichen Voraussetzungen ist ein genannter Fall. `ja` heißt: sie kann widerrufen werden, nicht: sie muss.
    @key 20000752/p5@LVB40009669/abs2/satz3
    @key 20000752/p6@LVB40009670/abs1/satz4 -/
def widerrufbar (tag : Datum) (voraussetzungenWeggefallen : Bool) (wichtigerGrund : Wertung) : Option Wertung :=
  seit ab2013 tag (Wertung.oder (Wertung.ofBool voraussetzungenWeggefallen) wichtigerGrund)

/-- Worauf sich die Zustimmung bezieht. -/
inductive Art where
  /-- Gebrauchserlaubnis für Anschluss, Zu- oder Abfahrt (§ 6). -/
  | zufahrt
  /-- Zustimmung zum Sondergebrauch (§ 5). -/
  | sondergebrauch
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1 Satz 5**: Gilt eine dem Rechtsvorgänger erteilte, noch aufrechte Zustimmung für den neuen Eigentümer? Bei der
    Gebrauchserlaubnis ja (**Lesart** der dinglichen Wirkung); für § 5 sagt der Text nichts.
    @key 20000752/p6@LVB40009670/abs1/satz5 -/
def giltFuerNachfolger (tag : Datum) (a : Art) : Option Wertung :=
  seit ab2013 tag (match a with | .zufahrt => .ja | .sondergebrauch => .offen)

/-- **§ 6 Abs 3**: Kann der Straßenerhalter Beseitigung oder Änderung auf Kosten des Betroffenen verlangen? Bei einem ohne seine
    Zustimmung herbeigeführten Zustand. Wurde der Zustand mit Zustimmung hergestellt und diese später widerrufen, sagt Abs 3 nichts
    (`some none`). Die Abänderung nach § 5 Abs 3 bleibt daneben (`VbgStrG.Benuetzung.abaenderungVerlangbar`).
    @key 20000752/p6@LVB40009670/abs3 -/
def beseitigungVerlangbar (tag : Datum) (ohneZustimmungHergestellt spaeterWiderrufen : Bool) : Option (Option Bool) :=
  seit ab2013 tag (
    if ohneZustimmungHergestellt then some true else if spaeterWiderrufen then none else some false)

/-! ## Wanderwege (§ 33) -/

/-- **§ 33 Abs 3**: Muss der Straßenerhalter die Böschung leicht begehbar gestalten und den Verlauf kennzeichnen? Wenn eine Straße für
    Fahrzeuge einen Wanderweg durchschneidet.
    @key 20000752/p33/abs3 -/
def querungspflicht (tag : Datum) (fuerFahrzeuge durchschneidetWanderweg : Bool) : Option Bool :=
  seit ab2021 tag (fuerFahrzeuge && durchschneidetWanderweg)

/-- **§ 33 Abs 5 Satz 1**: Darf ein Wanderweg verlegt werden? Nur nach Zerstörung durch Naturereignisse, nur von der Gemeinde oder
    Organisation, die die Erhaltung übernommen hat (`erhaltendeStelle`), und soweit zum Lückenschluss notwendig. Nach Maßgabe des Abs 6:
    `ja` heißt nur, dass Abs 5 Satz 1 nicht entgegensteht; Verständigung, Verweigerung und Bescheid prüft diese Funktion nicht.
    @key 20000752/p33/abs5/satz1
    @nicht-modelliert 20000752/p33/abs5/satz2: Erhaltungs- und Duldungspflicht am verlegten Abschnitt folgen allein aus der Verlegung. -/
def verlegbar (tag : Datum) (naturereignis erhaltendeStelle : Bool) (notwendig : Wertung) : Option Wertung :=
  seit ab2021 tag (if naturereignis && erhaltendeStelle then notwendig else .nein)

/-- **§ 33 Abs 6 Satz 3**: Ist die schriftliche Verweigerung am `tag` noch innerhalb der Frist? Bis sechs Wochen nach der Verständigung
    ja (Ende an freien Tagen wie `NOeStrG.Enteignung.fristWahrt`), nach dem Tag der Verlegung nein, dazwischen offen (zwei Lesarten).
    `none` vor dem 18. 2. 2021 und wenn nicht mindestens sechs Wochen vor der Verlegung verständigt wurde (dann ist Satz 2 verletzt).
    @key 20000752/p33/abs6/satz3 -/
def verweigerungRechtzeitig (k : Fristkalender) (verstaendigung verlegung tag : Datum) : Option Wertung :=
  if verstaendigung.lt ab2021 ∨ verlegung.lt (verstaendigung.plusTage 42) then none
  else some (match fristWahrt k verstaendigung (verstaendigung.plusTage 42) tag with
    | .ja => .ja
    | x => if tag.le verlegung then .offen else x)

/-- **§ 33 Abs 6 Satz 3**: Hat die Behörde über Notwendigkeit und Umfang zu entscheiden? Bei rechtzeitiger schriftlicher Verweigerung
    und auf Antrag. `verweigert` ist die Wertung ‚innerhalb der Frist schriftlich verweigert‘.
    @key 20000752/p33/abs6/satz3 -/
def behoerdeEntscheidet (tag : Datum) (verweigert : Wertung) (antrag : Bool) : Option Wertung :=
  seit ab2021 tag (if antrag then verweigert else .nein)

/-! ## Bodensee und Beschränkungen (§§ 36 und 37) -/

/-- Gründe, aus denen eine Ausnahme oder Beschränkung beantragt oder verfügt werden soll. -/
inductive Grund where
  | oeffentlicheSicherheit
  | zollaufsicht
  | verkehrswesen
  | kultur
  | naturschutz
  | sport
  | berufsfischerei
  | gewerbe
  | wirtschaft
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 36 Abs 2**: Kann die Behörde eine Ausnahme vom freien Uferstreifen bewilligen? Nur aus den genannten Gründen und soweit
    erforderlich. Die Wirtschaft ist kein genannter Grund (anders § 37 Abs 1).
    @key 20000752/p36/abs2 -/
def uferausnahmeBewilligbar (tag : Datum) (g : Grund) (erforderlich : Wertung) : Option Wertung :=
  seit ab2014 tag (match g with
    | .wirtschaft => .nein
    | .sonstige => .nein
    | _ => erforderlich)

/-- **§ 37 Abs 1**: Kann die Gemeindevertretung die Wegefreiheit nach dem Paragraphen `paragraph` durch Verordnung beschränken? Nur die
    §§ 34 und 35, nur aus Gründen der öffentlichen Sicherheit, Kultur, Wirtschaft oder des Sports, soweit erforderlich.
    @key 20000752/p37/abs1 -/
def beschraenkungVerfuegbar (tag : Datum) (paragraph : Nat) (g : Grund) (erforderlich : Wertung) : Option Wertung :=
  seit ab2021 tag (
    if paragraph == 34 || paragraph == 35 then
      match g with
      | .oeffentlicheSicherheit | .kultur | .wirtschaft | .sport => erforderlich
      | _ => .nein
    else .nein)

/-! ## Sätze -/

/-- **Die Gebrauchserlaubnis für die Zufahrt wirkt für den Nachfolger, für die Zustimmung zum Sondergebrauch ist das offen.**
    Ausgewiesen: entfaltet nur die Definition. -/
theorem nachfolger_zufahrt_und_sondergebrauch (tag : Datum) (h : tag.lt ab2013 = false) :
    giltFuerNachfolger tag .zufahrt = some .ja ∧ giltFuerNachfolger tag .sondergebrauch = some .offen := by
  simp [giltFuerNachfolger, seit, h]

/-- **Ist die Frist ab Verständigung abgelaufen und der Tag der Verlegung vorbei, ist die Verweigerung verspätet.** -/
theorem verweigerung_nach_frist_und_verlegung_zu_spaet (k : Fristkalender) (v l t : Datum) (hv : v.lt ab2021 = false)
    (hl : l.lt (v.plusTage 42) = false) (ht : t.le l = false)
    (hf : fristWahrt k v (v.plusTage 42) t = .nein) : verweigerungRechtzeitig k v l t = some .nein := by
  simp [verweigerungRechtzeitig, hv, hl, ht, hf]

/-- **Die Wirtschaft als solche ist kein Grund für eine Ausnahme am Bodenseeufer** (die Ausübung eines Gewerbes schon), wohl aber für eine
    Beschränkung der Wegefreiheit nach § 34. Ausgewiesen: entfaltet nur die Definitionen. -/
theorem wirtschaft_nur_bei_beschraenkung (tag : Datum) (h : tag.lt ab2021 = false) (h' : tag.lt ab2014 = false) (w : Wertung) :
    uferausnahmeBewilligbar tag .wirtschaft w = some .nein ∧ beschraenkungVerfuegbar tag 34 .wirtschaft w = some w := by
  simp [uferausnahmeBewilligbar, beschraenkungVerfuegbar, seit, h, h']

example : widerrufbar ⟨2026, 1, 1⟩ true .nein = some .ja ∧ widerrufbar ⟨2026, 1, 1⟩ false .nein = some .nein ∧
    widerrufbar ⟨2026, 1, 1⟩ false .offen = some .offen ∧ widerrufbar ⟨2012, 12, 31⟩ true .ja = none := by decide
example : beseitigungVerlangbar ⟨2026, 1, 1⟩ true false = some (some true) ∧ beseitigungVerlangbar ⟨2026, 1, 1⟩ false true = some none ∧
    beseitigungVerlangbar ⟨2026, 1, 1⟩ false false = some (some false) := by decide
example : querungspflicht ⟨2026, 1, 1⟩ true true = some true ∧ querungspflicht ⟨2026, 1, 1⟩ false true = some false ∧
    verlegbar ⟨2026, 1, 1⟩ true true .ja = some .ja ∧ verlegbar ⟨2026, 1, 1⟩ false true .ja = some .nein ∧
    verlegbar ⟨2026, 1, 1⟩ true false .ja = some .nein ∧ verlegbar ⟨2021, 2, 17⟩ true true .ja = none := by decide
-- Verständigung Montag, 2. 3. 2026; 42 Tage: Montag, 13. 4. 2026. Verlegung am 11. 5. 2026.
example : verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 11⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 11⟩ ⟨2026, 4, 14⟩ = some .offen ∧
    verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 11⟩ ⟨2026, 5, 11⟩ = some .offen ∧
    verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 11⟩ ⟨2026, 5, 12⟩ = some .nein ∧
    verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 4, 12⟩ ⟨2026, 3, 9⟩ = none := by decide +kernel
example : verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 14⟩ = some .nein :=
  verweigerung_nach_frist_und_verlegung_zu_spaet _ _ _ _ (by decide) (by decide +kernel) (by decide) (by decide +kernel)
example : behoerdeEntscheidet ⟨2026, 1, 1⟩ .ja true = some .ja ∧ behoerdeEntscheidet ⟨2026, 1, 1⟩ .ja false = some .nein := by decide
example : uferausnahmeBewilligbar ⟨2026, 1, 1⟩ .berufsfischerei .ja = some .ja ∧
    uferausnahmeBewilligbar ⟨2026, 1, 1⟩ .sonstige .ja = some .nein ∧
    beschraenkungVerfuegbar ⟨2026, 1, 1⟩ 35 .sport .offen = some .offen ∧
    beschraenkungVerfuegbar ⟨2026, 1, 1⟩ 36 .sport .ja = some .nein ∧
    beschraenkungVerfuegbar ⟨2026, 1, 1⟩ 34 .naturschutz .ja = some .nein := by decide
example : giltFuerNachfolger ⟨2026, 3, 1⟩ .zufahrt = some .ja := (nachfolger_zufahrt_und_sondergebrauch _ (by decide)).1
example : uferausnahmeBewilligbar ⟨2026, 3, 1⟩ .wirtschaft .ja = some .nein :=
  (wirtschaft_nur_bei_beschraenkung _ (by decide) (by decide) .ja).1

end AustrianLawLean.VbgStrG.Zustimmung
