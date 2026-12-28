import AustrianLawLean.BgldRDG.Anerkennung

/-!
# Besonderer Rettungsdienst: Anerkennung und Widerruf (§§ 9 und 10 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20001447. Dokumentnummern: § 9 (`LBG40026278`),
§ 10 (`LBG40026279`).

Zitate:
* **§ 10 Abs 1:** „Juristische Personen, die Aufgaben gemäß § 9 besorgen und die die in Abs. 2 genannten Voraussetzungen erfüllen,
  sind auf ihren Antrag durch Verordnung der Landesregierung als Einrichtung des besonderen Rettungsdienstes anzuerkennen.“
* **§ 10 Abs 6:** „Auf Einrichtungen des besonderen Rettungsdienstes ist § 12 nicht anzuwenden. Das Land kann jedoch nach Maßgabe
  vorhandener Mittel die Erbringung von Leistungen des besonderen Rettungsdienstes fördern.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1); davor geben die Funktionen mit `stichtag` `nichtGeregelt`.

## Befunde

* **Beim besonderen Rettungsdienst besteht ein Anspruch:** Die Antragsteller „sind … anzuerkennen“ (§ 10 Abs 1):
  `besonderer_anspruch`. Beim allgemeinen Rettungsdienst ist das nicht so klar (§ 5 Abs 1 „kann“, Abs 4 „ist … auszusprechen“,
  siehe `BgldRDG/Anerkennung`).

## Lesarten

* § 10 Abs 3 Satz 2 ordnet an: „§ 5 Abs. 6 gilt sinngemäß.“ Welche Teile des § 5 Abs 6 passen (insbesondere die Jahresfrist für
  einen Vertrag mit einer Gemeinde nach § 6, den § 10 nicht vorsieht), sagt das Gesetz nicht: Das Modell rechnet nur die Gründe des
  § 10 Abs 1 Satz 2 und gibt für die Gründe, die nur § 5 Abs 6 nennt, `offen`.

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH; Suchworte ‚Rettungsbeitrag‘, ‚Rettungsorganisation Anerkennung Burgenland‘,
‚Rettungsgesetz Burgenland Entschädigung‘): in diesen Suchen keine Entscheidung zu den hier modellierten Bestimmungen des Gesetzes 2024.

## Nicht modelliert

* Die Verlautbarungen (§ 10 Abs 3 Satz 1, Abs 5), die in Abs 4 namentlich anerkannten Organisationen.
* Ob die Fähigkeit, Zuverlässigkeit und Ausrüstung vorliegen: Wertungen als Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 und 10 Bgld. RettungsG 2024 (besonderer Rettungsdienst: Anspruch auf Anerkennung, Widerruf, kein Rettungsbeitrag) | `besonderer_anspruch`, `kein_rettungsbeitrag`

namespace AustrianLawLean.BgldRDG.Besonderer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BgldRDG.Anerkennung

/-- § 10 Abs 1 und 2 Z 1 bis 7. -/
structure Antrag where
  juristischePerson : Bool
  /-- Abs 1: besorgt Aufgaben nach § 9. -/
  besorgtAufgaben : Bool
  antrag : Bool
  /-- Z 1: Sitz oder Einsatzstelle im Burgenland. -/
  sitzOderEinsatzstelle : Bool
  /-- Z 2: die Aufgaben nach § 9 Abs 1 als satzungsmäßiger Zweck. -/
  satzungszweck : Bool
  /-- Z 3: ordnungsgemäße Besorgung zumindest im Sprengel eines politischen Bezirkes. -/
  bezirk : Wertung
  /-- Z 4: Gewährleistung, dass die Tätigkeit nicht auf Gewinn gerichtet ist. -/
  nichtGewinn : Wertung
  /-- Z 5: Überprüfung der Einsatzkräfte auf Zuverlässigkeit. -/
  zuverlaessigkeitGeprueft : Wertung
  /-- Z 6: Ausrüstung und genügend ausgebildete aktive Mitglieder. -/
  ausruestung : Wertung
  /-- Z 7: Erreichbarkeit und genügend Einsatzstellen. -/
  erreichbar : Wertung

/-- Ergebnis des Antrags. Anders als § 5 Abs 1 gibt es bei Vorliegen der Voraussetzungen kein Ermessen. -/
inductive Ergebnis
  | anzuerkennen
  | voraussetzungFehlt
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

def Antrag.tatsachen (a : Antrag) : Bool :=
  a.juristischePerson && a.besorgtAufgaben && a.antrag && a.sitzOderEinsatzstelle && a.satzungszweck

def Antrag.wertungen (a : Antrag) : Wertung :=
  Wertung.und a.bezirk (Wertung.und a.nichtGewinn (Wertung.und a.zuverlaessigkeitGeprueft (Wertung.und a.ausruestung a.erreichbar)))

/-- § 10 Abs 1 und 2. -/
def Antrag.pruefen (a : Antrag) (stichtag : Datum) : Ergebnis :=
  if vorInkrafttreten stichtag then .nichtGeregelt
  else if !a.tatsachen then .voraussetzungFehlt
  else match a.wertungen with
    | .ja => .anzuerkennen
    | .nein => .voraussetzungFehlt
    | .offen => .offen

/-- § 10 Abs 1: Sind alle Voraussetzungen erfüllt, ist anzuerkennen. -/
theorem besonderer_anspruch (a : Antrag) (s : Datum) (hs : vorInkrafttreten s = false) (ht : a.tatsachen = true)
    (hw : a.wertungen = .ja) : a.pruefen s = .anzuerkennen := by
  unfold Antrag.pruefen
  simp [hs, ht, hw]

/-- Muster: ein Antrag, der alles erfüllt. -/
def musterAntrag : Antrag := ⟨true, true, true, true, true, .ja, .ja, .ja, .ja, .ja⟩

example : musterAntrag.pruefen ⟨2025, 3, 1⟩ = .anzuerkennen := besonderer_anspruch _ _ (by decide +kernel) rfl rfl
example : { musterAntrag with satzungszweck := false }.pruefen ⟨2025, 3, 1⟩ = .voraussetzungFehlt := by decide +kernel
example : { musterAntrag with nichtGewinn := .nein }.pruefen ⟨2025, 3, 1⟩ = .voraussetzungFehlt := by decide +kernel
example : { musterAntrag with erreichbar := .offen }.pruefen ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : musterAntrag.pruefen ⟨2024, 6, 30⟩ = .nichtGeregelt := by decide +kernel

/-! ## § 10 Abs 1 Satz 2: Widerruf -/

/-- Die drei Gründe des Satzes 2 und ein Grund, den nur § 5 Abs 6 nennt (dort: wiederholt nicht erfüllte Auflagen, Jahresfrist). -/
structure Widerrufslage where
  voraussetzungWeggefallen : Wertung
  /-- Dem § 14 Abs 3 wurde nicht entsprochen. -/
  anordnungNichtBefolgt : Wertung
  /-- Umstände, die die ordnungsgemäße Erfüllung der Aufgaben nach § 9 Abs 1 nicht mehr gewährleisten. -/
  sonstNichtMehrGewaehrleistet : Wertung
  /-- Ein Grund, der sich nur aus § 5 Abs 6 ergibt. -/
  grundNurAusParagraph5 : Bool
  /-- Die Anerkennung beruht unmittelbar auf § 10 Abs 4 („gelten als“). -/
  kraftGesetzes : Bool

/-- Ergebnis des Widerrufs. -/
def Widerrufslage.ergebnis (l : Widerrufslage) (stichtag : Datum) : Anerkennung.Widerruf :=
  if vorInkrafttreten stichtag then .nichtGeregelt
  else match Wertung.oder l.voraussetzungWeggefallen (Wertung.oder l.anordnungNichtBefolgt l.sonstNichtMehrGewaehrleistet) with
    | .ja => if l.kraftGesetzes then .offen else .zuWiderrufen
    | .offen => .offen
    | .nein => if l.grundNurAusParagraph5 then .offen else .keinGrund

/-- Wer eine Anordnung nach § 14 Abs 3 nicht befolgt, dem ist die Anerkennung zu widerrufen. -/
theorem anordnung_missachtet (l : Widerrufslage) (s : Datum) (hs : vorInkrafttreten s = false) (h : l.anordnungNichtBefolgt = .ja)
    (hk : l.kraftGesetzes = false) :
    l.ergebnis s = .zuWiderrufen := by
  unfold Widerrufslage.ergebnis
  simp only [hs, h, hk]
  cases l.voraussetzungWeggefallen <;> cases l.sonstNichtMehrGewaehrleistet <;> rfl

example : (Widerrufslage.mk .nein .ja .nein false false).ergebnis ⟨2025, 3, 1⟩ = .zuWiderrufen :=
  anordnung_missachtet _ _ (by decide +kernel) rfl rfl
example : (Widerrufslage.mk .nein .ja .nein false true).ergebnis ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : (Widerrufslage.mk .nein .nein .nein false false).ergebnis ⟨2025, 3, 1⟩ = .keinGrund := by decide +kernel
example : (Widerrufslage.mk .nein .nein .nein true false).ergebnis ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : (Widerrufslage.mk .nein .offen .nein false false).ergebnis ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : (Widerrufslage.mk .ja .nein .nein false false).ergebnis ⟨2024, 6, 30⟩ = .nichtGeregelt := by decide +kernel

/-! ## § 10 Abs 6: kein Rettungsbeitrag, Förderung -/

/-- Art der Organisation. -/
inductive Dienst
  | allgemein
  | besonders
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und § 10 Abs 6: Auf Einrichtungen des besonderen Rettungsdienstes ist § 12 nicht anzuwenden. Ob eine Organisation
    des allgemeinen Dienstes einen Beitrag erhält, richtet sich nach § 12 (nicht in diesem Modul). -/
def paragraph12Anwendbar (d : Dienst) : Bool :=
  match d with
  | .allgemein => true
  | .besonders => false

theorem kein_rettungsbeitrag : paragraph12Anwendbar .besonders = false := rfl

example : paragraph12Anwendbar .allgemein = true := rfl

/-- § 10 Abs 6 Satz 2: Das Land „kann“ Leistungen des besonderen Rettungsdienstes nach Maßgabe vorhandener Mittel fördern: eine
    Befugnis, kein Anspruch (`offen`, wenn Mittel vorhanden sind). -/
def anspruchAufFoerderung (mittelVorhanden : Bool) : Wertung := if mittelVorhanden then .offen else .nein

example : anspruchAufFoerderung true = .offen := rfl
example : anspruchAufFoerderung false = .nein := rfl

end AustrianLawLean.BgldRDG.Besonderer
