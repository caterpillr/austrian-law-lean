import AustrianLawLean.TirFischG.Revier

/-!
# Tiroler Fischereigesetz 2020: Bewirtschafter, Gemeinschaftsreviere, Pacht (§§ 10 bis 14)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 10 (`LTI40050111`), § 11 (`LTI40045317`), § 12 (`LTI40045318`),
§ 13 (`LTI40045319`), § 14 (`LTI40045320`), § 65 (`LTI40046291`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 10 Abs 4:** Nicht verlässlich sind Personen, „die in den letzten drei Jahren rechtskräftig wegen einer schwerwiegenden
  Übertretung oder wiederholter Übertretungen fischereirechtlicher Vorschriften bestraft wurden“ oder „denen gegenüber in den
  letzten drei Jahren eine Auflösung des Pachtvertrages nach § 14 rechtskräftig ausgesprochen wurde“.
* **§ 10 Abs 6:** „Erfolgt bis zum Ablauf von vier Wochen nach dem Einlangen der vollständigen Unterlagen bei der
  Bezirksverwaltungsbehörde keine Versagung, so gilt die Bestellung des Bewirtschafters als bestätigt.“
* **§ 12 Abs 2:** „Die Anzeige muss von so vielen Fischereiberechtigten unterfertigt sein, dass deren Anteile zumindest 75 v.H.
  der Anteile am Gemeinschaftsrevier entsprechen.“
* **§ 13 Abs 1:** „Ein Fischereirevier darf nur als Ganzes verpachtet werden. Die Pachtdauer hat zumindest fünf Jahre, bei
  Verlängerung des Pachtvertrages zumindest drei Jahre, zu betragen. Pachtverträge bedürfen der Schriftform. Eine
  Unterverpachtung ist nicht zulässig.“
* **§ 13 Abs 3:** Der Verpächter legt den Vertrag „binnen drei Wochen nach dem Vertragsabschluss“ vor.
* **§ 14 Abs 3:** „Der Pachtvertrag erlischt mit dem Tod des Einzelpächters.“
* **§ 65 Abs 4:** „Die zum Zeitpunkt des Inkrafttretens dieses Gesetzes laufenden Pachtverträge bleiben unberührt. Für die
  Neuverpachtung, die Verlängerung, die Änderung, die Ergänzung, die Auflösung und das Erlöschen von Pachtverträgen gilt jedoch
  dieses Gesetz.“

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 10 lautete bis 31. Dezember 2023 anders, aber nur bei den Beilagen der Anzeige (abgerufen zum
1. Juni 2023); Beilagen sind nicht modelliert.

## Rechtsprechung

* LVwG Tirol 9. 2. 2022, LVwG-2020/46/2445-6 (`ECLI:AT:LVWGTI:2022:LVwG.2020.46.2445.6`, zu § 10): Bestellung und Abberufung des
  Bewirtschafters sind zivilrechtlich; die Behörde bestätigt nur oder widerruft die Bestätigung. Ist unter Miteigentümern strittig,
  ob die Bestellung widerrufen ist, entscheiden die ordentlichen Gerichte; die Beschwerde wurde abgewiesen.
* Zu §§ 11 bis 14 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG, Justiz zu
  ‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Schweigen der Behörde erlaubt die Selbstbewirtschaftung auch bei Untersagungsgrund (`selbstbewirtschaftung_durch_schweigen`):**
  Ob unterfertigt genug ist, entscheidet nur über die Pflicht zur Untersagung; nach zwei Monaten darf begonnen werden.
* **Die Verhältnismäßigkeit nennt bei der Pacht lit b nicht (`keine_ausnahme_bei_lit_b`):** Fehlt bei juristischen Personen die
  Regelung über den Bewirtschafter, ist die Bestätigung zu versagen, auch wenn das außer Verhältnis stünde.
* **§ 14 Abs 1 ist eine Befugnis (`aufloesung`), Abs 2 eine Pflicht (`aufloesungGegenMitpaechter`):** Gegen den Einzelpächter
  steht auch bei Grund nicht fest, dass aufgelöst wird; gegen den einen von mehreren Mitpächtern ist aufzulösen.

## Annahmen und Lesarten

* **Drei Jahre (§ 10 Abs 4):** Die Bestrafung zählt bis zum Tag vor dem dritten Jahrestag der Rechtskraft; am Jahrestag selbst ist
  es offen.
* **Vier Wochen, zwei Monate (Schweigen):** Ob § 33 Abs 2 AVG das Ende verschiebt, ist offen: Zwischen rechnerischem Ende und dem
  nächsten Werktag ist die Fiktion `offen`.
* **Vollständige Anzeige (§ 12 Abs 2):** Auch eine Anzeige, die nicht genug Berechtigte unterfertigt haben, gilt hier als
  ‚vollständig‘ und löst die zwei Monate aus; der Befund zum Schweigen hängt an dieser Lesart.
* **‚Wiederholt‘** ist mindestens zweimal.
* **Widerruf bei Streit:** Ist der Widerruf der Bestellung unter den Berechtigten strittig, gibt `widerrufPflicht` `offen`
  (LVwG-2020/46/2445-6).

Die Funktionen ohne Datum (etwa `aufloesung`) beschreiben nur das geltende Recht.

## Nicht modelliert

* § 10 Abs 1 letzte Sätze (Auftrag, Versteigerung, Aufteilung des Erlöses), Abs 2, Abs 5 (Beilagen); § 11.
* § 12 Abs 3 (die Inhalte des Statuts sind eine einzige Wertung `statutGemaess`), Abs 4
  (Statutänderung); Abs 7 (Auftrag, Versteigerung).
* § 13 Abs 2 (Pächter nur, wer § 9 Abs 2 oder 3 erfüllt; sinngemäße Anwendung bei Mehrheiten), § 14 Abs 3 Satz 3 (Anzeige des Erlöschens).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 10, 12 bis 14, 65 Abs 4 (Bewirtschafter, Gemeinschaftsrevier, Pacht) | `selbstbewirtschaftung_durch_schweigen`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Stillschweigen der Behörde -/

/-- Ob die Fiktion der Zustimmung am `tag` eingetreten ist, wenn die Frist am `ende` abläuft (§ 10 Abs 6, § 12 Abs 2 und 4,
§ 13 Abs 3, § 40 Abs 1). Eine Versagung bis zum `ende` verhindert sie; eine bis zum nächsten Werktag lässt es offen (Lesart zu
§ 33 Abs 2 AVG). -/
def fiktion (ende : Datum) (versagung : Option Datum) (tag : Datum) : Wertung :=
  if Datum.le tag ende then nein
  else
    let naechster := Fristende.fristendeAvg33 ende
    match versagung with
    | some v =>
      if Datum.le v ende then nein
      else if Datum.le v naechster then offen
      else if Datum.le tag naechster then offen else ja
    | none => if Datum.le tag naechster then offen else ja

/-- § 10 Abs 6 letzter Satz: vier Wochen nach Einlangen der vollständigen Unterlagen. -/
def bewirtschafterGiltBestaetigt (vollstaendig : Datum) (versagung : Option Datum) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten vollstaendig then none else some (fiktion (vollstaendig.plusTage 28) versagung tag)

/-- Einlangen am Montag, 1. Juni 2026: Ende Montag, 29. Juni. -/
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 1⟩ none ⟨2026, 6, 29⟩ = some nein := by decide +kernel
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 1⟩ none ⟨2026, 6, 30⟩ = some ja := by decide +kernel
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 1⟩ (some ⟨2026, 6, 29⟩) ⟨2026, 7, 30⟩ = some nein := by decide +kernel
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 7, 30⟩ = some ja := by decide +kernel
/-- Eine spätere Versagung ändert am nächsten Werktag nichts am Offenen. -/
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 6⟩ (some ⟨2026, 7, 10⟩) ⟨2026, 7, 6⟩ = some offen := by decide +kernel
/-- Einlangen am Samstag, 6. Juni 2026: Ende Samstag, 4. Juli, nächster Werktag Montag, 6. Juli. -/
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 6⟩ none ⟨2026, 7, 6⟩ = some offen := by decide +kernel
example : bewirtschafterGiltBestaetigt ⟨2026, 6, 6⟩ none ⟨2026, 7, 7⟩ = some ja := by decide +kernel
example : bewirtschafterGiltBestaetigt ⟨2020, 6, 6⟩ none ⟨2026, 7, 7⟩ = none := by decide +kernel

/-! ## § 10: Bewirtschafter -/

/-- Die Lage im Revier nach § 10 Abs 1. -/
structure Revierlage where
  gemeinschaftsrevier : Bool
  verpachtet : Bool
  /-- der Berechtigte übt selbst aus und darf das auch (§ 9 Abs 2 oder 3). -/
  uebtSelbstAus : Bool
  /-- juristische Person oder Personenmehrheit. -/
  mehrheitOderJuristisch : Bool
  selbstbewirtschaftung : Bool
  /-- der Pächter ist eine juristische Person oder Personenmehrheit (§ 13 Abs 2 Satz 2). -/
  paechterMehrheitOderJuristisch : Bool

/-- § 10 Abs 1 lit a bis d, § 13 Abs 2 Satz 2 (bei Verpachtung an eine juristische Person oder Personenmehrheit gilt § 10 Abs 1
lit c sinngemäß): Ein Bewirtschafter ist zu bestellen. -/
def bewirtschafterNoetig (l : Revierlage) : Bool :=
  if l.verpachtet then l.paechterMehrheitOderJuristisch
  else if l.gemeinschaftsrevier then l.selbstbewirtschaftung
  else l.mehrheitOderJuristisch || !l.uebtSelbstAus

example : bewirtschafterNoetig ⟨false, false, false, false, false, false⟩ = true := by decide
example : bewirtschafterNoetig ⟨false, false, true, false, false, false⟩ = false := by decide
example : bewirtschafterNoetig ⟨false, false, true, true, false, false⟩ = true := by decide
example : bewirtschafterNoetig ⟨false, true, false, true, false, false⟩ = false := by decide
example : bewirtschafterNoetig ⟨true, false, true, false, true, false⟩ = true := by decide
example : bewirtschafterNoetig ⟨true, true, false, true, false, false⟩ = false := by decide
example : bewirtschafterNoetig ⟨false, true, false, false, false, true⟩ = true := by decide
example : bewirtschafterNoetig ⟨true, true, false, false, false, true⟩ = true := by decide

/-- Ein Verfahrensereignis mit Rechtskraftdatum liegt ‚in den letzten drei Jahren‘ vor dem `tag`; am dritten Jahrestag offen. -/
def inDreiJahren (rechtskraft tag : Datum) : Wertung :=
  if Datum.lt tag rechtskraft then nein
  else if Datum.lt tag (rechtskraft.plusJahre 3) then ja
  else if tag = rechtskraft.plusJahre 3 then offen
  else nein

/-- § 10 Abs 4 lit a: rechtskräftige Bestrafung wegen schwerwiegender oder wiederholter Übertretung. -/
structure Bestrafung where
  rechtskraft : Datum
  schwerwiegend : Wertung
  wiederholt : Bool

/-- § 10 Abs 4 lit a und b; `aufloesung` ist die Rechtskraft einer Auflösung nach § 14 gegen die Person. -/
def unzuverlaessig (strafe : Option Bestrafung) (aufloesung : Option Datum) (tag : Datum) : Wertung :=
  let litA := match strafe with
    | some s => (if s.wiederholt then ja else s.schwerwiegend).und (inDreiJahren s.rechtskraft tag)
    | none => nein
  let litB := match aufloesung with
    | some d => inDreiJahren d tag
    | none => nein
  litA.oder litB

example : unzuverlaessig none none ⟨2026, 1, 1⟩ = nein := by decide +kernel
/-- Eine erst später rechtskräftige Strafe zählt noch nicht. -/
example : unzuverlaessig (some ⟨⟨2027, 1, 1⟩, ja, false⟩) none ⟨2026, 1, 1⟩ = nein := by decide +kernel
example : unzuverlaessig (some ⟨⟨2023, 5, 10⟩, ja, false⟩) none ⟨2026, 5, 9⟩ = ja := by decide +kernel
example : unzuverlaessig (some ⟨⟨2023, 5, 10⟩, ja, false⟩) none ⟨2026, 5, 10⟩ = offen := by decide +kernel
example : unzuverlaessig (some ⟨⟨2023, 5, 10⟩, ja, false⟩) none ⟨2026, 5, 11⟩ = nein := by decide +kernel
example : unzuverlaessig (some ⟨⟨2025, 5, 10⟩, nein, false⟩) none ⟨2026, 1, 1⟩ = nein := by decide +kernel
example : unzuverlaessig (some ⟨⟨2025, 5, 10⟩, nein, true⟩) none ⟨2026, 1, 1⟩ = ja := by decide +kernel
example : unzuverlaessig none (some ⟨2025, 5, 10⟩) ⟨2026, 1, 1⟩ = ja := by decide +kernel

/-- § 10 Abs 6 Sätze 2 und 4: Die Versagung ist zulässig, wenn die Voraussetzungen nach § 9 fehlen, oder wegen
Unzuverlässigkeit, die nicht außer Verhältnis steht. -/
def versagungZulaessig (abs9Erfuellt unzuverl unverhaeltnis : Wertung) : Wertung :=
  abs9Erfuellt.nicht.oder (unzuverl.und unverhaeltnis.nicht)

theorem verlaesslich_und_geeignet_nie_versagt (u : Wertung) : versagungZulaessig ja nein u = nein := by
  cases u <;> rfl

theorem fehlende_eignung_trotz_unverhaeltnis (z u : Wertung) : versagungZulaessig nein z u = ja := by
  cases z <;> cases u <;> rfl

example : versagungZulaessig ja ja ja = nein := by decide
example : versagungZulaessig ja ja nein = ja := by decide
example : versagungZulaessig ja ja offen = offen := by decide

/-- § 10 Abs 7: Die Bestätigung ist zu widerrufen: lit a (Karte eingezogen oder ungültig), lit b (nachträglicher Umstand,
nicht außer Verhältnis), lit c (Bestellung widerrufen oder zurückgelegt; bei Streit offen). -/
def widerrufPflicht (karteWeg : Bool) (nachtraeglich unverhaeltnis bestellungWeg : Wertung) : Wertung :=
  (if karteWeg then ja else nein).oder ((nachtraeglich.und unverhaeltnis.nicht).oder bestellungWeg)

theorem karte_weg_widerruf (n u b : Wertung) : widerrufPflicht true n u b = ja := by
  cases n <;> cases u <;> cases b <;> rfl

example : widerrufPflicht false nein nein nein = nein := by decide
example : widerrufPflicht false ja ja nein = nein := by decide
example : widerrufPflicht false ja nein nein = ja := by decide
example : widerrufPflicht false nein nein offen = offen := by decide

/-! ## § 12: Gemeinschaftsreviere -/

/-- 75 v. H. der Anteile: `zustimmend` von `gesamt` gleich bemessenen Anteilseinheiten. -/
def dreiViertel (zustimmend gesamt : Nat) : Bool := decide (0 < gesamt) && decide (3 * gesamt ≤ 4 * zustimmend)

example : dreiViertel 75 100 = true := by decide
example : dreiViertel 74 100 = false := by decide
example : dreiViertel 3 4 = true := by decide
example : dreiViertel 0 0 = false := by decide

/-- § 12 Abs 2 Satz 4: Die Selbstbewirtschaftung ist zu untersagen, wenn nicht genug unterfertigt haben oder das Statut
Abs 3 widerspricht. -/
def untersagungPflicht (unterfertigt gesamt : Nat) (statutGemaess : Wertung) : Wertung :=
  (if dreiViertel unterfertigt gesamt then nein else ja).oder statutGemaess.nicht

example : untersagungPflicht 74 100 ja = ja := by decide
example : untersagungPflicht 75 100 ja = nein := by decide
example : untersagungPflicht 75 100 offen = offen := by decide

/-- § 12 Abs 2 letzter Satz: Aufnehmen darf, wem die Behörde ausdrücklich zugestimmt hat oder binnen zwei Monaten nicht
versagt hat. -/
def selbstbewirtschaftungAufnehmbar (vollstaendig : Datum) (zustimmung : Bool) (versagung : Option Datum) (tag : Datum) :
    Option Wertung :=
  if vorInkrafttreten vollstaendig then none
  else some (if zustimmung then ja else fiktion (vollstaendig.plusMonate 2) versagung tag)

/-- Nach zwei Monaten ohne Versagung darf begonnen werden, auch wenn die Behörde hätte untersagen müssen (§ 12 Abs 2). -/
theorem selbstbewirtschaftung_durch_schweigen :
    untersagungPflicht 10 100 ja = ja ∧ selbstbewirtschaftungAufnehmbar ⟨2026, 3, 2⟩ false none ⟨2026, 5, 5⟩ = some ja := by
  decide +kernel

example : selbstbewirtschaftungAufnehmbar ⟨2026, 3, 2⟩ false none ⟨2026, 5, 2⟩ = some nein := by decide +kernel
example : selbstbewirtschaftungAufnehmbar ⟨2026, 3, 2⟩ true none ⟨2026, 3, 3⟩ = some ja := by decide +kernel

/-- § 12 Abs 5: Untersagung auf Antrag von 75 v. H. oder wenn trotz nachweislicher Aufforderung kein Bewirtschafter bestellt
ist. -/
def weitereUntersagung (antragAnteile gesamt : Nat) (aufgefordertOhneBewirtschafter : Bool) : Bool :=
  dreiViertel antragAnteile gesamt || aufgefordertOhneBewirtschafter

example : weitereUntersagung 80 100 false = true := by decide
example : weitereUntersagung 0 100 true = true := by decide
example : weitereUntersagung 74 100 false = false := by decide

/-- § 12 Abs 6 Satz 2: Der Beschluss zum Abschluss oder zur Verlängerung der Pacht braucht 75 v. H.; `true` heißt nur, dass diese
Mehrheit erreicht ist, nicht dass der Vertrag wirksam ist (§ 13 Abs 3). -/
def pachtbeschlussMehrheit (zustimmend gesamt : Nat) : Bool := dreiViertel zustimmend gesamt

example : pachtbeschlussMehrheit 75 100 = true ∧ pachtbeschlussMehrheit 50 100 = false := by decide

/-! ## § 13: Verpachtung -/

/-- Die Eigenschaften eines Pachtvertrags nach § 13 Abs 1; `ende` ist der letzte Tag der Pachtdauer. -/
structure Pachtvertrag where
  ganzesRevier : Bool
  beginn : Datum
  ende : Datum
  schriftlich : Bool
  unterverpachtung : Bool
  verlaengerung : Bool

/-- § 13 Abs 1: Mindestdauer fünf Jahre, bei Verlängerung drei. -/
def mindestjahre (p : Pachtvertrag) : Nat := if p.verlaengerung then 3 else 5

/-- § 13 Abs 1: ganzes Revier, schriftlich, ohne Unterverpachtung, mindestens die Mindestdauer. -/
def vertragsform (p : Pachtvertrag) : Bool :=
  p.ganzesRevier && p.schriftlich && !p.unterverpachtung &&
    Datum.le (p.beginn.plusJahre (mindestjahre p)) (p.ende.plusTage 1)

def musterPacht : Pachtvertrag :=
  { ganzesRevier := true, beginn := ⟨2026, 1, 1⟩, ende := ⟨2030, 12, 31⟩, schriftlich := true, unterverpachtung := false,
    verlaengerung := false }

example : vertragsform musterPacht = true := by decide +kernel
example : vertragsform { musterPacht with ende := ⟨2030, 12, 30⟩ } = false := by decide +kernel
example : vertragsform { musterPacht with ende := ⟨2028, 12, 31⟩, verlaengerung := true } = true := by decide +kernel
example : vertragsform { musterPacht with ende := ⟨2028, 12, 30⟩, verlaengerung := true } = false := by decide +kernel
example : vertragsform { musterPacht with ganzesRevier := false } = false := by decide +kernel
example : vertragsform { musterPacht with unterverpachtung := true } = false := by decide +kernel
example : vertragsform { musterPacht with schriftlich := false } = false := by decide +kernel

/-- § 13 Abs 3 Satz 1: Vorlage binnen drei Wochen nach dem Abschluss. -/
def pachtvorlage (abschluss eingang : Datum) : Option Wertung :=
  if vorInkrafttreten abschluss then none else some (fristGewahrt (abschluss.plusTage 21) eingang)

example : pachtvorlage ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ = some ja := by decide +kernel
example : pachtvorlage ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ = some nein := by decide +kernel

/-- § 13 Abs 3 lit a bis c samt Verhältnismäßigkeit, die nur lit a und c nennt. -/
def pachtVersagungPflicht (widerspricht fehltBewirtschafterregel aufloesung3J unverhaeltnis : Wertung) : Wertung :=
  ((widerspricht.oder aufloesung3J).und unverhaeltnis.nicht).oder fehltBewirtschafterregel

/-- § 13 Abs 3: Die Ausnahme der Verhältnismäßigkeit gilt nicht für lit b. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem keine_ausnahme_bei_lit_b (w a u : Wertung) : pachtVersagungPflicht w ja a u = ja := by
  cases w <;> cases a <;> cases u <;> rfl

example : pachtVersagungPflicht ja nein nein ja = nein := by decide
example : pachtVersagungPflicht nein nein ja nein = ja := by decide
example : pachtVersagungPflicht nein nein nein nein = nein := by decide

/-- § 13 Abs 3 letzter Satz: Ohne Versagung gilt die Vorlage nach vier Wochen als bestätigt. -/
def pachtGiltBestaetigt (vollstaendig : Datum) (versagung : Option Datum) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten vollstaendig then none else some (fiktion (vollstaendig.plusTage 28) versagung tag)

example : pachtGiltBestaetigt ⟨2026, 6, 1⟩ none ⟨2026, 6, 30⟩ = some ja := by decide +kernel

/-! ## § 14: Auflösung und Erlöschen; § 65 Abs 4 -/

/-- § 14 Abs 1: Die Gründe lit a bis d und die Unverhältnismäßigkeit. -/
structure Aufloesungsfall where
  /-- lit a: erfüllt § 9 nicht und bestellt trotz Aufforderung und Frist keinen Bewirtschafter. -/
  litA : Bool
  /-- lit b: Zahl der Bestrafungen nach diesem Gesetz. -/
  bestrafungen : Nat
  /-- lit b: Zahl der nicht weidgerechten Ausübungen. -/
  unweidgerecht : Nat
  /-- lit c: juristische Person oder Mehrheit ohne neuen Bewirtschafter nach Widerruf und Frist. -/
  litC : Bool
  /-- lit d: Auftrag zum Aufsichtsorgan (§ 39 Abs 6) nicht fristgerecht befolgt. -/
  litD : Bool
  unverhaeltnis : Wertung

def aufloesungsgrund (f : Aufloesungsfall) : Bool :=
  f.litA || decide (2 ≤ f.bestrafungen) || decide (2 ≤ f.unweidgerecht) || f.litC || f.litD

/-- § 14 Abs 1: „kann“: `offen` ist die Befugnis mit Ermessen, `nein` die Unzulässigkeit. -/
def aufloesung (f : Aufloesungsfall) : Wertung :=
  if aufloesungsgrund f then f.unverhaeltnis.nicht.und offen else nein

theorem aufloesung_nie_zwingend (f : Aufloesungsfall) : aufloesung f ≠ ja := by
  unfold aufloesung; split
  · cases f.unverhaeltnis <;> decide
  · decide

def musterAufloesung : Aufloesungsfall :=
  { litA := false, bestrafungen := 2, unweidgerecht := 0, litC := false, litD := false, unverhaeltnis := nein }

example : aufloesung musterAufloesung = offen := by decide
example : aufloesung { musterAufloesung with bestrafungen := 1 } = nein := by decide
example : aufloesung { musterAufloesung with unverhaeltnis := ja } = nein := by decide
example : aufloesung { musterAufloesung with bestrafungen := 0, litD := true } = offen := by decide
example : aufloesung { musterAufloesung with bestrafungen := 0, unweidgerecht := 2 } = offen := by decide
example : aufloesung musterAufloesung ≠ ja := aufloesung_nie_zwingend _

/-- § 14 Abs 2: Verwirklicht von mehreren Mitpächtern nur einer einen Grund des Abs 1, ist der Vertrag ihm gegenüber
aufzulösen (‚hat‘); die Unverhältnismäßigkeit des Abs 1 bleibt (Lesart). `paechter` zählt alle Pächter, `mitGrund` jene, die
einen Grund verwirklichen; `f` beschreibt den Fall eines von ihnen. `nein` heißt: keine Pflicht nach Abs 2 (die Befugnis nach
Abs 1, `aufloesung`, bleibt). -/
def aufloesungGegenMitpaechter (paechter mitGrund : Nat) (f : Aufloesungsfall) : Wertung :=
  if decide (2 ≤ paechter) && decide (mitGrund = 1) && aufloesungsgrund f then f.unverhaeltnis.nicht else nein

example : aufloesungGegenMitpaechter 2 1 musterAufloesung = ja := by decide
example : aufloesungGegenMitpaechter 1 1 musterAufloesung = nein := by decide
example : aufloesungGegenMitpaechter 2 2 musterAufloesung = nein := by decide
example : aufloesungGegenMitpaechter 2 1 { musterAufloesung with bestrafungen := 1 } = nein := by decide
example : aufloesungGegenMitpaechter 2 1 { musterAufloesung with unverhaeltnis := ja } = nein := by decide

/-- § 14 Abs 3: Nach dem Tod eines Pächters besteht der Vertrag fort, wenn weitere Mitpächter da sind. -/
def pachtNachTod (paechterVorher : Nat) : Bool := decide (2 ≤ paechterVorher)

example : pachtNachTod 1 = false ∧ pachtNachTod 2 = true := by decide

/-- Vorgang an einem Pachtvertrag (§ 65 Abs 4). -/
inductive Vorgang where
  | bestand | neuverpachtung | verlaengerung | aenderung | ergaenzung | aufloesen | erloeschen
  deriving DecidableEq, Repr

/-- § 65 Abs 4: ob für den Vorgang an einem am `abschluss` geschlossenen Vertrag dieses Gesetz gilt; `none`, wenn der Vorgang
vor 2021 liegt. -/
def neuesRecht (abschluss vorgangTag : Datum) (v : Vorgang) : Option Bool :=
  if vorInkrafttreten vorgangTag then none
  else some (!(vorInkrafttreten abschluss && decide (v = .bestand)))

example : neuesRecht ⟨2019, 1, 1⟩ ⟨2026, 1, 1⟩ .bestand = some false := by decide +kernel
example : neuesRecht ⟨2019, 1, 1⟩ ⟨2026, 1, 1⟩ .verlaengerung = some true := by decide +kernel
example : neuesRecht ⟨2022, 1, 1⟩ ⟨2026, 1, 1⟩ .bestand = some true := by decide +kernel
example : neuesRecht ⟨2019, 1, 1⟩ ⟨2020, 1, 1⟩ .aenderung = none := by decide +kernel

end AustrianLawLean.TirFischG
