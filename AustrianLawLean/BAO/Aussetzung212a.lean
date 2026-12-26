import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Verzinsung205a
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aussetzung der Einhebung und Nachfristen (§§ 212, 212a, 212b BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 212 (`NOR40254851`), § 212a (`NOR40246309`), § 212b (`NOR40161287`). CC BY 4.0.

**§ 212a Abs 1 Satz 1:** „Die Einhebung einer Abgabe, deren Höhe unmittelbar oder mittelbar von der Erledigung einer Bescheidbeschwerde
abhängt, ist auf Antrag des Abgabepflichtigen von der Abgabenbehörde insoweit auszusetzen, als eine Nachforderung unmittelbar oder
mittelbar auf einen Bescheid, der von einem Anbringen abweicht, oder auf einen Bescheid, dem kein Anbringen zugrunde liegt,
zurückzuführen ist, höchstens jedoch im Ausmaß der sich bei einer dem Begehren des Abgabepflichtigen Rechnung tragenden
Beschwerdeerledigung ergebenden Herabsetzung der Abgabenschuld.“

**§ 212a Abs 2:** „Die Aussetzung der Einhebung ist nicht zu bewilligen, a) soweit die Beschwerde nach Lage des Falles wenig
erfolgversprechend erscheint, oder b) soweit mit der Bescheidbeschwerde ein Bescheid in Punkten angefochten wird, in denen er nicht von
einem Anbringen des Abgabepflichtigen abweicht, oder c) wenn das Verhalten des Abgabepflichtigen auf eine Gefährdung der
Einbringlichkeit der Abgabe gerichtet ist.“

## Was das Modul rechnet

Ob und in welcher Höhe auszusetzen ist (`aussetzung`), wann der Antrag zurückzuweisen ist (`antragPruefen`), die Einbeziehung bereits
getilgter Beträge (`einbeziehbar`), die Fristen nach Ablauf oder Abweisung (`entrichtungsfristEnde`, `nachfristNachAbweisungEnde`), die
Nachfristen der Zahlungserleichterung (`zahlungsnachfrist`), die Aussetzungszinsen (`aussetzungszinsen`).

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text): `BAO §212a` (300 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2021/15/0012** (ECLI:AT:VWGH:2023:RA2021150012.L01): »Es ist nicht Aufgabe des Aussetzungsverfahrens gemäß § 212a BAO, die Beschwerdeentscheidung vorweg zu nehmen.« Die Erfolgsaussichten sind deshalb eine Eingabe (lit a).
* **VwGH Ra 2023/15/0064** (ECLI:AT:VWGH:2024:RA2023150064.L02): »Nach dem eindeutigen Gesetzeswortlaut bedarf der Ablauf der Aussetzung eines konstitutiven Aktes.« (`ablaufZuVerfuegen`)
* **VwGH Ra 2024/13/0126** (ECLI:AT:VWGH:2025:RA2024130126.L03): Die Einhebung von Aussetzungs- und Stundungszinsen ist auch bei langer Verfahrensdauer im Allgemeinen nicht unbillig (zu §§ 236, 212, 212a).
* **VwGH Ra 2020/15/0086** (ECLI:AT:VWGH:2022:RA2020150086.L03): »Aussetzungszinsen sind auch dann nicht als rechtswidrig anzusehen, wenn sich das Beschwerdeverfahren als unangemessen lang erweist.«

## Spannungen

**Wortlautfragen:**
- § 212a Abs 9 zählt die Zinsen „bis zu dessen Ab- oder Zurückweisung“ oder „bei Bewilligung für die Dauer des Zahlungsaufschubes“; ob bei
  Bewilligung zwischen Antrag und Bewilligung Zinsen laufen, sagt der Text nicht ausdrücklich. Das Modell zählt ab dem Einlangen des
  Antrags durchgehend bis zum Ende (‚ab dem Zeitpunkt des Einlangens‘).

## Befunde

* **Gerechnet** (`bao_aussetzung_hoechstens_herabsetzung`) — Ausgesetzt wird nie mehr als die Herabsetzung, die bei Stattgabe des
  Begehrens herauskäme, und nie mehr als die abweichende Nachforderung.
* **Annahme** (`einbeziehbar`) — lit c: ‚später als einen Monat vor der Fälligkeit festgesetzt‘ heißt, dass weniger als ein Monat
  zwischen Bekanntgabe und Fälligkeit liegt.

## Nicht modelliert

* Abs 4: Die Regeln gelten sinngemäß für Beschwerden gegen die Abweisung und für Vorlageanträge; der Aufrufer wendet sie dort an.
* Die Verfügung des Ablaufs selbst und der Widerruf nach § 294.
* § 212 Abs 1 (Voraussetzungen der Stundung) steht in `BAO/Saeumnis`, die Stundungszinsen in `BAO/Verzinsung205a`.

@nicht-modelliert 10003940/p212a/abs4: Sinngemäße Anwendung auf Beschwerden gegen die Abweisung; der Aufrufer wendet die Regeln an.
@nicht-modelliert 10003940/p212a/abs5/satz3: Die Verfügung des Ablaufs ist eine Handlung der Behörde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 212, 212a, 212b BAO, Aussetzung | `bao_aussetzung_hoechstens_herabsetzung`, `bao_aussetzung_nie_bei_gefaehrdung`, `bao_zurueckweisung_ohne_beschwerde`, `bao_nachfrist_monat`, `bao_aussetzungszinsen_ab_50_euro`

namespace AustrianLawLean.BAO.Aussetzung212a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 tagNr)
open BAO.Verzinsung205a (zinsCent tage Zinsen zinsenAus zinsenAus_ab_grenze abschnittsTage ueberAbschnitte mitAufschlag)

/-! ## Bewilligung (Abs 1 bis 2b) -/

/-- Der wenig erfolgversprechende Teil der Herabsetzung (lit a), ohne die Punkte nach lit b, nach seiner Lage aufgeteilt. -/
structure Wenig where
  /-- Davon steckt auch in der Nachforderung aus Abweichungen. -/
  inNachforderungCent : Nat
  /-- Davon steckt nicht in dieser Nachforderung. -/
  sonstCent : Nat
  deriving DecidableEq, Repr

/-- Die Lage des Antrags. Beträge in Cent. -/
structure Antragslage where
  /-- Eine Bescheidbeschwerde ist eingebracht (Höhe der Abgabe oder Inanspruchnahme dafür, Abs 1). -/
  beschwerde : Bool
  /-- Nachforderung, die auf einen abweichenden oder ohne Anbringen ergangenen Bescheid zurückgeht. -/
  nachforderungAbweichendCent : Nat
  /-- Herabsetzung, die sich bei einer dem Begehren Rechnung tragenden Erledigung ergäbe (das ganze Begehren, auch Punkte, die dem
      Anbringen folgen). -/
  herabsetzungBeiStattgabeCent : Nat
  /-- Teil der Herabsetzung, soweit die Beschwerde wenig erfolgversprechend erscheint (lit a); `none`: noch nicht beurteilt. -/
  wenigErfolgversprechend : Option Wenig
  /-- Teil der Herabsetzung aus Punkten, in denen der Bescheid nicht vom Anbringen abweicht (lit b); diese stecken nie in der
      Nachforderung aus Abweichungen. -/
  nichtAbweichendCent : Nat
  /-- Das Verhalten ist auf Gefährdung der Einbringlichkeit gerichtet (lit c). -/
  gefaehrdung : Wertung
  deriving Repr

/-- Das Ergebnis: auszusetzender Betrag (null: nichts) oder offen. -/
inductive Aussetzung where
  | cent (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 212a Abs 1 und 2: der auszusetzende Betrag aus einem Antrag mit Beschwerde. lit c schließt ganz aus, lit a und b nur soweit: Die
    ausgeschlossenen Teile werden zuerst von der Herabsetzung abgezogen (lit b stecken nur dort), dann wird mit der Nachforderung
    gedeckelt, gekürzt um den Teil nach lit a, der auch in ihr steckt. Abs 1 Satz 2 wendet dies auf die angefochtene Inanspruchnahme für
    eine Abgabe an.
    @key 10003940/p212a/abs1/satz1, 10003940/p212a/abs1/satz2, 10003940/p212a/abs2/satz1, 10003940/p212a/abs2/lita,
      @key 10003940/p212a/abs2/litb, 10003940/p212a/abs2/litc -/
def aussetzung (a : Antragslage) : Aussetzung :=
  if !a.beschwerde then .cent 0
  else
    match a.gefaehrdung with
    | .ja => .cent 0
    | g =>
      match a.wenigErfolgversprechend with
      | none =>
        if min a.nachforderungAbweichendCent (a.herabsetzungBeiStattgabeCent - a.nichtAbweichendCent) = 0 then .cent 0 else .offen
      | some w =>
        let rest := min (a.nachforderungAbweichendCent - w.inNachforderungCent)
          (a.herabsetzungBeiStattgabeCent - (w.inNachforderungCent + w.sonstCent + a.nichtAbweichendCent))
        if rest = 0 then .cent 0 else if g = .offen then .offen else .cent rest

/-- § 212a Abs 2a: Ungeachtet einer nicht erfolgten oder nicht zu bewilligenden Aussetzung ist auf Antrag die Einhebung in Höhe der Abgabe
    aus dem Bescheid gemäß § 48 Abs 1 auszusetzen; der Bescheid ist beizulegen.
    @key 10003940/p212a/abs2a/satz1, 10003940/p212a/abs2a/satz2 -/
def aussetzungNach48 (antrag bescheidBeigelegt : Bool) (abgabeAusBescheidCent : Nat) : Aussetzung :=
  if antrag && bescheidBeigelegt then .cent abgabeAusBescheidCent else .cent 0

/-- Ausgesetzt wird höchstens der Betrag der Herabsetzung bei Stattgabe und höchstens die abweichende Nachforderung. -/
theorem bao_aussetzung_hoechstens_herabsetzung (a : Antragslage) (n : Nat) (h : aussetzung a = .cent n) :
    n ≤ a.herabsetzungBeiStattgabeCent ∧ n ≤ a.nachforderungAbweichendCent := by
  unfold aussetzung at h
  dsimp only at h
  by_cases hb : (!a.beschwerde) = true
  · rw [ite_eq_left hb] at h
    cases h
    omega
  · rw [ite_eq_right hb] at h
    cases hg : a.gefaehrdung <;> cases he : a.wenigErfolgversprechend <;> simp only [hg, he] at h <;>
      (repeat' split at h) <;> cases h <;> omega

/-- Ist das Verhalten auf Gefährdung gerichtet, wird nichts ausgesetzt. -/
theorem bao_aussetzung_nie_bei_gefaehrdung (a : Antragslage) (h : a.gefaehrdung = .ja) : aussetzung a = .cent 0 := by
  unfold aussetzung
  split
  · rfl
  · rw [h]

/-- Wann der Antrag zurückzuweisen ist (Abs 2b). -/
inductive Antrag where
  | zulaessig | zurueckzuweisen
  deriving DecidableEq, Repr

/-- § 212a Abs 2b: Zurückweisung, wenn keine Beschwerde eingebracht wurde, der Bescheid keine Nachforderung im Sinn des Abs 1 ausweist, der
    Antrag nach Ergehen einer Entscheidung des Verwaltungsgerichts eingebracht wird oder ein Insolvenzverfahren anhängig ist (Z 1 bis 4,
    jede für sich). Abs 2b gilt seit 1. Jänner 2023 (§ 323 Abs 73 Satz 3); für frühere Anträge (`antragstag`, Lesart) sagt das Modell
    nichts (`none`).
    @key 10003940/p212a/abs2b/satz1, 10003940/p212a/abs2b/z1, 10003940/p212a/abs2b/z2, 10003940/p212a/abs2b/z3, 10003940/p212a/abs2b/z4 -/
def antragPruefen (antragstag : Datum) (beschwerde nachforderung nachErkenntnis insolvenz : Bool) : Option Antrag :=
  if antragstag.lt ⟨2023, 1, 1⟩ then none
  else if !beschwerde || !nachforderung || nachErkenntnis || insolvenz then some .zurueckzuweisen else some .zulaessig

/-- Ohne Beschwerde ist ein Antrag ab 2023 zurückzuweisen. -/
theorem bao_zurueckweisung_ohne_beschwerde (t : Datum) (n e i : Bool) (h : t.lt ⟨2023, 1, 1⟩ = false) :
    antragPruefen t false n e i = some .zurueckzuweisen := by
  simp [antragPruefen, h]

/-! ## Zeitpunkt und Inhalt (Abs 3) -/

/-- § 212a Abs 3: Antrag bis zur Entscheidung über die Bescheidbeschwerde, mit Darstellung der Ermittlung des Betrags; eine nicht
    wesentliche Abweichung des ermittelten Betrags schadet nicht (die Wesentlichkeit ist Wertung).
    @key 10003940/p212a/abs3/satz1, 10003940/p212a/abs3/satz2, 10003940/p212a/abs3/satz3 -/
def antragInOrdnung (vorEntscheidungUeberBeschwerde darstellungEnthalten betragStimmt : Bool) (wesentlicheAbweichung : Wertung) :
    Wertung :=
  Wertung.und (Wertung.ofBool (vorEntscheidungUeberBeschwerde && darstellungEnthalten))
    (Wertung.oder (Wertung.ofBool betragStimmt) (Wertung.nicht wesentlicheAbweichung))

/-! ## Wirkung, Ablauf, getilgte Beträge (Abs 5 bis 7) -/

/-- Der Grund des Zahlungsaufschubs (Abs 5 Satz 1 und Schlussteil Satz 3). -/
inductive Aufschub where
  | aussetzung | zahlungserleichterung | keiner
  deriving DecidableEq, Repr

/-- § 212a Abs 5: Die Aussetzung ist ein Zahlungsaufschub und endet mit Ablauf oder Widerruf; besteht daneben eine Zahlungserleichterung,
    geht bis dahin der Aufschub aus der Aussetzung vor.
    @key 10003940/p212a/abs5/satz1, 10003940/p212a/abs5/satz2, 10003940/p212a/abs5/s1/satz3 -/
def aufschub (aussetzungBewilligt ablaufOderWiderruf erleichterungBewilligt : Bool) : Aufschub :=
  if aussetzungBewilligt && !ablaufOderWiderruf then .aussetzung
  else if erleichterungBewilligt then .zahlungserleichterung
  else .keiner

/-- Die Erledigungen der Beschwerde, mit denen der Ablauf zu verfügen ist (Abs 5 Satz 3 lit a bis c). -/
inductive Erledigung where
  | beschwerdevorentscheidung | erkenntnis | andereAbschliessende
  | keine
  deriving DecidableEq, Repr

/-- § 212a Abs 5: Ob der Ablauf anlässlich der Erledigung zu verfügen ist; nach einer Beschwerdevorentscheidung mit Vorlageantrag darf
    neuerlich beantragt werden.
    @key 10003940/p212a/abs5/lita, 10003940/p212a/abs5/litb, 10003940/p212a/abs5/litc, 10003940/p212a/abs5/s1/satz1,
      @key 10003940/p212a/abs5/s1/satz2 -/
def ablaufZuVerfuegen : Erledigung → Bool
  | .keine => false
  | _ => true

/-- Bescheid im Verfahren nach § 48. -/
inductive Bescheid48 where
  | abs2 | abs3 | anderer
  deriving DecidableEq, Repr

/-- § 212a Abs 5a: Der Ablauf der nach Abs 2a bewilligten Aussetzung ist anlässlich des Bescheides nach § 48 Abs 2 oder 3 zu verfügen.
    @key 10003940/p212a/abs5a -/
def ablaufNach48ZuVerfuegen : Bescheid48 → Bool
  | .anderer => false
  | _ => true

/-- Ob nach dem Ablauf ein neuer Antrag möglich ist: bei Beschwerdevorentscheidung, wenn ein Vorlageantrag eingebracht wird. -/
def neuerAntragNachBve (e : Erledigung) (vorlageantrag : Bool) : Bool :=
  e == .beschwerdevorentscheidung && vorlageantrag

/-- Die Tage, die zählen, wenn eine Abgabe durch Gutschriften oder Guthaben getilgt wurde. -/
structure Tilgung where
  getilgtAm : Datum
  faelligkeit : Datum
  /-- Ende einer sonst nach § 210 Abs 2 zustehenden Frist. -/
  fristPar210Ende : Option Datum
  /-- Bekanntgabe des maßgeblichen Bescheides. -/
  bekanntgabe : Datum
  antragEingebracht : Datum
  /-- Ende der Frist nach Abs 7. -/
  fristAbs7Ende : Option Datum

/-- § 212a Abs 6: Auf Antrag sind getilgte Beträge in die Aussetzung einzubeziehen, wenn die Tilgung vor Fälligkeit, vor Ablauf einer Frist
    nach § 210 Abs 2, bei später als einen Monat vor der Fälligkeit festgesetzten Abgaben vor Ablauf eines Monats ab Bekanntgabe, nach
    Einbringen des Antrags auf Aussetzung oder innerhalb eines Monats vor Ablauf der Frist des Abs 7 erfolgte.
    @key 10003940/p212a/abs6/satz1, 10003940/p212a/abs6/lita, 10003940/p212a/abs6/litb, 10003940/p212a/abs6/litc,
      @key 10003940/p212a/abs6/litd, 10003940/p212a/abs6/lite, 10003940/p212a/abs6/s1 -/
def einbeziehbar (k : Kalender) (beantragt : Bool) (t : Tilgung) : Bool :=
  beantragt &&
  (t.getilgtAm.lt t.faelligkeit ||
   (match t.fristPar210Ende with | some f => Datum.le t.getilgtAm f | none => false) ||
   (t.faelligkeit.lt (t.bekanntgabe.plusMonate 1) &&
     decide (t.getilgtAm.toTag ≤ BAO.Fristen.fristEnde k (.monate 1) t.bekanntgabe)) ||
   Datum.le t.antragEingebracht t.getilgtAm ||
   (match t.fristAbs7Ende with
    | some f => Datum.le t.getilgtAm f && decide (f.toTag ≤ (t.getilgtAm.plusMonate 1).toTag)
    | none => false))

/-- § 212a Abs 7 Satz 1: Frist zur Entrichtung nach Ablauf der Aussetzung oder nach Widerruf: ein Monat ab Bekanntgabe des Bescheides.
    @key 10003940/p212a/abs7/satz1 -/
def entrichtungsfristEnde (k : Kalender) (bekanntgabe : Datum) : Nat := BAO.Fristen.fristEnde k (.monate 1) bekanntgabe

/-- § 212a Abs 7 Satz 2: Nachfrist von einem Monat, wenn dem rechtzeitig oder während eines Aufschubs eingebrachten Antrag nicht
    stattgegeben wird; sonst `none`.
    @key 10003940/p212a/abs7/satz2 -/
def nachfristNachAbweisungEnde (k : Kalender) (rechtzeitigOderWaehrendAufschub stattgegeben : Bool) (bekanntgabe : Datum) :
    Option Nat :=
  if rechtzeitigOderWaehrendAufschub && !stattgegeben then some (BAO.Fristen.fristEnde k (.monate 1) bekanntgabe) else none

/-- Die Fristen nach Abs 7 sind ein Monat ab Bekanntgabe: bei Bekanntgabe am 4. Dezember 2026 bis 4. Jänner 2027. -/
theorem bao_nachfrist_monat :
    entrichtungsfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 1 4 ∧
    nachfristNachAbweisungEnde kalender2026 true false ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) ∧
    nachfristNachAbweisungEnde kalender2026 true true ⟨2026, 12, 4⟩ = none ∧
    nachfristNachAbweisungEnde kalender2026 false false ⟨2026, 12, 4⟩ = none := by
  decide +kernel

/-! ## Zahlungen (Abs 8) -/

/-- Wie eine Zahlung, Gutschrift oder ein Guthaben bei ausgesetzten Schulden wirkt. -/
inductive Verwendung8 where
  /-- Ohne Verlangen nicht zu verwenden. -/
  | nicht
  /-- Zu verwenden, die Widmung nach § 214 Abs 4 gilt sinngemäß. -/
  | nachWidmung
  /-- Zu verwenden, ohne Bindung an den Verwendungszweck. -/
  | ohneWidmung
  deriving DecidableEq, Repr

/-- § 212a Abs 8: Zahlungen, Gutschriften und Guthaben werden auf ausgesetzte Schuldigkeiten nur auf Verlangen verwendet; § 214 Abs 4 gilt
    sinngemäß nur, wenn bei der Widmung auf die Aussetzung ausdrücklich hingewiesen wurde.
    @key 10003940/p212a/abs8/satz1, 10003940/p212a/abs8/satz2 -/
def verwendungAufAusgesetzte (verlangt hinweisAufAussetzung : Bool) : Verwendung8 :=
  if !verlangt then .nicht else if hinweisAufAussetzung then .nachWidmung else .ohneWidmung

/-! ## Nachfristen bei Zahlungserleichterungen (§ 212 Abs 3 und 4) -/

/-- Der Anlass einer Nachfrist. -/
inductive Anlass where
  /-- Widerruf der Zahlungserleichterung durch Abänderung oder Zurücknahme (§ 294). -/
  | widerruf
  /-- Ein vor Fristablauf oder während eines Aufschubs eingebrachtes Ansuchen wird nicht stattgegeben. -/
  | ansuchenAbgelehnt
  /-- Ein in der Nachfrist eingebrachtes Ansuchen. -/
  | ansuchenInNachfrist
  deriving DecidableEq, Repr

/-- § 212 Abs 3: Nachfrist von einem Monat bei Widerruf und bei Ablehnung eines rechtzeitigen Ansuchens; keine weitere für ein Ansuchen
    innerhalb einer solchen Nachfrist, ausgenommen die Fälle des Abs 4 (Beschwerden gegen die Abweisung, auf die die Vorschriften für
    Ansuchen anzuwenden sind).
    @key 10003940/p212/abs3/satz2, 10003940/p212/abs3/satz3, 10003940/p212/abs4 -/
def zahlungsnachfrist (k : Kalender) (a : Anlass) (fallDesAbs4 : Bool) (bekanntgabe : Datum) : Option Nat :=
  match a with
  | .widerruf | .ansuchenAbgelehnt => some (BAO.Fristen.fristEnde k (.monate 1) bekanntgabe)
  | .ansuchenInNachfrist => if fallDesAbs4 then some (BAO.Fristen.fristEnde k (.monate 1) bekanntgabe) else none

/-! ## Aussetzungszinsen (Abs 9, § 212b Z 3 und 4) -/

/-- Aussetzungszinsen: ab dem Einlangen des Antrags bis zur Ab- oder Zurückweisung oder für die Dauer des Aufschubs (`ende`); Bund 2 % über
    dem Basiszinssatz (`basis` in Abschnitten ab dem Einlangen, zusammen alle Tage) und ab 50 Euro (Abs 9), Länder und Gemeinden fest 3 %
    (ohne `basis`) und ab 10 Euro (§ 212b Z 3 und 4). Die Grenze gilt für die Summe. Eine Herabsetzung vor dem verfügten Ablauf wirkt
    zurück: `betragCent` ist dann der herabgesetzte Betrag.
    @key 10003940/p212a/abs9/satz1, 10003940/p212a/abs9/z1, 10003940/p212a/abs9/z2, 10003940/p212a/abs9/satz2,
      @key 10003940/p212a/abs9/satz3, 10003940/p212b/z3, 10003940/p212b/z4 -/
def aussetzungszinsen (landOderGemeinde : Bool) (betragCent : Nat) (einlangen ende : Datum) (basis : List (Nat × Int)) : Zinsen :=
  if betragCent = 0 ∨ tage einlangen ende = 0 then .keinAnspruch
  else if landOderGemeinde then
    let c := zinsCent betragCent 300 (tage einlangen ende)
    if c < 1000 then .nichtFestzusetzen else .betragCent c
  else if abschnittsTage basis ≠ tage einlangen ende then .offen
  else zinsenAus 5000 (ueberAbschnitte (mitAufschlag betragCent 200) 0 basis)

/-- Bei Bundesabgaben erreicht ein festgesetzter Betrag 50 Euro. -/
theorem bao_aussetzungszinsen_ab_50_euro (c n : Nat) (e x : Datum) (l : List (Nat × Int))
    (h : aussetzungszinsen false c e x l = .betragCent n) : 5000 ≤ n := by
  unfold aussetzungszinsen at h
  simp only [Bool.false_eq_true, ite_false] at h
  repeat' split at h
  all_goals first | (cases h; done) | exact zinsenAus_ab_grenze _ _ _ h

/-! ## Beispiele -/

/-- Aussetzung: die Höhe nach Abs 1, die Kürzungen nach Abs 2 lit a und b, lit c, offene Beurteilung, ohne Beschwerde. -/
example :
    let a : Antragslage := ⟨true, 100000, 80000, some ⟨0, 0⟩, 0, .nein⟩
    aussetzung a = .cent 80000 ∧
    aussetzung { a with beschwerde := false } = .cent 0 ∧
    aussetzung { a with wenigErfolgversprechend := some ⟨30000, 0⟩ } = .cent 50000 ∧
    aussetzung { a with nichtAbweichendCent := 10000 } = .cent 70000 ∧
    aussetzung { a with gefaehrdung := .ja } = .cent 0 ∧
    aussetzung { a with gefaehrdung := .offen } = .offen ∧
    aussetzung { a with wenigErfolgversprechend := none } = .offen ∧
    aussetzung { a with wenigErfolgversprechend := none, nichtAbweichendCent := 80000 } = .cent 0 ∧
    aussetzung { a with wenigErfolgversprechend := some ⟨80000, 0⟩, gefaehrdung := .offen } = .cent 0 ∧
    aussetzungNach48 true true 5000 = .cent 5000 ∧ aussetzungNach48 true false 5000 = .cent 0 ∧
    aussetzungNach48 false true 5000 = .cent 0 := by
  decide

/-- Nichtabweichende Punkte stecken nur in der Herabsetzung: Nachforderung 4 000 Euro, Herabsetzung 6 000, davon 2 000 in Punkten, die
    der Erklärung folgen: 4 000 Euro. Ein wenig erfolgversprechender Teil kürzt die Nachforderung nur, soweit er auch in ihr steckt. -/
example :
    let a : Antragslage := ⟨true, 400000, 600000, some ⟨0, 0⟩, 200000, .nein⟩
    aussetzung a = .cent 400000 ∧
    aussetzung { a with nichtAbweichendCent := 200001 } = .cent 399999 ∧
    aussetzung { a with wenigErfolgversprechend := some ⟨100000, 0⟩ } = .cent 300000 ∧
    aussetzung { a with wenigErfolgversprechend := some ⟨0, 100000⟩ } = .cent 300000 ∧
    aussetzung { a with herabsetzungBeiStattgabeCent := 700000, wenigErfolgversprechend := some ⟨0, 100000⟩ } = .cent 400000 ∧
    aussetzung { a with herabsetzungBeiStattgabeCent := 700000, wenigErfolgversprechend := some ⟨100000, 0⟩ } = .cent 300000 := by
  decide

/-- Zurückweisung: jede der vier Ziffern genügt; vor 2023 keine Antwort. -/
example : antragPruefen ⟨2023, 1, 1⟩ true true false false = some .zulaessig ∧
    antragPruefen ⟨2022, 12, 31⟩ true true false false = none ∧
    antragPruefen ⟨2026, 1, 1⟩ true false false false = some .zurueckzuweisen ∧
    antragPruefen ⟨2026, 1, 1⟩ true true true false = some .zurueckzuweisen ∧
    antragPruefen ⟨2026, 1, 1⟩ true true false true = some .zurueckzuweisen := by
  decide

/-- Inhalt nach Abs 3. -/
example : antragInOrdnung true true true .offen = .ja ∧ antragInOrdnung true true false .nein = .ja ∧
    antragInOrdnung true true false .ja = .nein ∧ antragInOrdnung true true false .offen = .offen ∧
    antragInOrdnung false true true .nein = .nein ∧ antragInOrdnung true false true .nein = .nein := by
  decide

/-- Aufschub und Ablauf. -/
example : aufschub true false true = .aussetzung ∧ aufschub true true true = .zahlungserleichterung ∧
    aufschub false false false = .keiner ∧ ablaufZuVerfuegen .erkenntnis = true ∧ ablaufZuVerfuegen .keine = false ∧
    neuerAntragNachBve .beschwerdevorentscheidung true = true ∧ neuerAntragNachBve .beschwerdevorentscheidung false = false ∧
    neuerAntragNachBve .erkenntnis true = false ∧ verwendungAufAusgesetzte false true = .nicht ∧
    verwendungAufAusgesetzte true false = .ohneWidmung ∧ verwendungAufAusgesetzte true true = .nachWidmung ∧
    ablaufNach48ZuVerfuegen .abs2 = true ∧ ablaufNach48ZuVerfuegen .abs3 = true ∧
    ablaufNach48ZuVerfuegen .anderer = false := by
  decide

/-- Einbeziehung getilgter Beträge: lit a bis e und ohne Antrag nichts. Bekanntgabe 1. Februar, Fälligkeit 10. März 2026. -/
example :
    let t : Tilgung := ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 10⟩, none, ⟨2026, 1, 1⟩, ⟨2026, 6, 1⟩, none⟩
    einbeziehbar kalender2026 true t = true ∧
    einbeziehbar kalender2026 false t = false ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 10⟩ } = false ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 15⟩, fristPar210Ende := some ⟨2026, 3, 16⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 15⟩, bekanntgabe := ⟨2026, 2, 16⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 6, 1⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 4, 20⟩, fristAbs7Ende := some ⟨2026, 5, 1⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 20⟩, fristAbs7Ende := some ⟨2026, 5, 1⟩ } = false := by
  decide +kernel

/-- Nachfristen nach § 212 Abs 3: Widerruf und Ablehnung ja, ein weiteres Ansuchen in der Nachfrist nur im Fall des Abs 4. -/
example : zahlungsnachfrist kalender2026 .widerruf false ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) ∧
    zahlungsnachfrist kalender2026 .ansuchenAbgelehnt false ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) ∧
    zahlungsnachfrist kalender2026 .ansuchenInNachfrist false ⟨2026, 12, 4⟩ = none ∧
    zahlungsnachfrist kalender2026 .ansuchenInNachfrist true ⟨2026, 12, 4⟩ = some (tagNr 2027 1 4) := by
  decide +kernel

/-- Aussetzungszinsen: ein Jahr, 10 000 Euro, Basis 1,53 %: 3,53 %; bei Ländern 3 %. Grenzen 50 und 10 Euro, ohne Betrag kein Anspruch;
    bei einem Wechsel des Basiszinssatzes die Summe. -/
example :
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .betragCent (zinsCent 1000000 353 365) ∧
    aussetzungszinsen true 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [] = .betragCent (zinsCent 1000000 300 365) ∧
    aussetzungszinsen false 100000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .nichtFestzusetzen ∧
    aussetzungszinsen true 100000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [] = .betragCent (zinsCent 100000 300 365) ∧
    aussetzungszinsen true 10000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [] = .nichtFestzusetzen ∧
    aussetzungszinsen false 0 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .keinAnspruch ∧
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ [] = .keinAnspruch ∧
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, -201)] = .offen ∧
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(364, 153)] = .offen ∧
    aussetzungszinsen false 250000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(70, 253), (91, 203), (204, 153)] =
      .betragCent ((250000 * (124 * 70 + 110 * 91 + 97 * 204) + 500000) / 1000000) := by
  decide +kernel

/-- § 212a Abs 6 an den Rändern: letzter Tag einer Frist nach § 210 Abs 2 und der Frist des Abs 7 zählt; lit c nur bei Festsetzung
    später als einen Monat vor Fälligkeit; lit e auch genau einen Monat vor Ablauf. -/
example :
    let t : Tilgung := ⟨⟨2026, 3, 10⟩, ⟨2026, 3, 10⟩, none, ⟨2026, 1, 1⟩, ⟨2026, 12, 1⟩, none⟩
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 16⟩, fristPar210Ende := some ⟨2026, 3, 16⟩ } = true ∧
    einbeziehbar kalender2026 true { t with bekanntgabe := ⟨2026, 2, 10⟩ } = false ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 16⟩, bekanntgabe := ⟨2026, 2, 16⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 3, 17⟩, bekanntgabe := ⟨2026, 2, 16⟩ } = false ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 5, 1⟩, fristAbs7Ende := some ⟨2026, 5, 1⟩ } = true ∧
    einbeziehbar kalender2026 true { t with getilgtAm := ⟨2026, 4, 1⟩, fristAbs7Ende := some ⟨2026, 5, 1⟩ } = true := by
  decide +kernel

/-- Aussetzungszinsen an den Grenzen: 50 Euro (Bund), 10 Euro (Länder und Gemeinden), Basiszinssatz −2 %. -/
example :
    aussetzungszinsen false 141209 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .betragCent 5000 ∧
    aussetzungszinsen false 141181 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 153)] = .nichtFestzusetzen ∧
    aussetzungszinsen true 33395 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [] = .betragCent 1000 ∧
    aussetzungszinsen true 33378 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [] = .nichtFestzusetzen ∧
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, -200)] = .nichtFestzusetzen ∧
    aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 156)] = .betragCent (zinsCent 1000000 356 365) := by
  decide +kernel

/-- Bei 1,55 % Basiszinssatz ändert ein Basispunkt den gerundeten Tageszinssatz. -/
example : aussetzungszinsen false 1000000 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ [(365, 155)] = .betragCent (zinsCent 1000000 355 365) := by
  decide +kernel

end AustrianLawLean.BAO.Aussetzung212a
