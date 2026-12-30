import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Veranlagung
import AustrianLawLean.UStG.Meldepflicht
import AustrianLawLean.UStG.Handelsfaelle

/-! # EU-Erwerb, Lieferung und Einfuhrumsatzsteuer

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 Art 19 (NOR40044041).

Art 19 Abs 2 Z 1 (Auszug): „für den innergemeinschaftlichen Erwerb im Sinne des Art. 1 Abs. 1 bis 6 mit Ausstellung der Rechnung, spätestens jedoch am 15. Tag des dem Erwerb folgenden Kalendermonates;“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UStG 1994 Art 1 (NOR40254357)
* UStG 1994 Art 3 (NOR40273706; ab 1. Jänner 2027 NOR40282582: Abs 6 fingiert den Verzicht bei Inanspruchnahme einer Sonderregelung; nicht modelliert)
* UStG 1994 Art 6 (NOR40263812)
* UStG 1994 Art 7 (NOR40219087)
* UStG 1994 Art 12 (NOR40263813)
* UStG 1994 Art 21 (NOR40278432)
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 20 (NOR40218715)
* UStG 1994 § 26 (NOR40254355)
* UStG 1994 § 28 (NOR40282579; Fassung mit BGBl. I Nr. 129/2026)
* BAO § 108 (NOR12043881)
* BAO § 210 (NOR40013957)
* NachweisVO ig Lieferung § 2 (NOR12055211)
* NachweisVO ig Lieferung § 5 (NOR12055214)
* NachweisVO ig Lieferung § 6 (NOR12055215)
* NachweisVO ig Lieferung § 9 (NOR40118649)

## Wiederverwendung

Die Zeit der Zusammenfassenden Meldung (Art 21 Abs 3, 7 und 8) rechnet Meldepflicht (Meldung und Berichtigung dort), nicht dieses Modul. Die Erwerbsschwelle (Art 1 Abs 4) rechnet Handelsfaelle (unterErwerbsschwelle); die Erwerbsbesteuerung hier ruft sie auf. Die Fälligkeit der Einfuhrumsatzsteuer nach § 26 Abs 5 lit a rechnet Einfuhrumsatzsteuer (faelligMonat), hier über den Einfuhrfall.

## Rechtsprechung

Der Stichtag zu § 26 Abs 3 Z 2 (BGBl. I Nr. 62/2026, Art. 31) stand in der Fassung bis 28. Dezember 2026 als zweiter Abs 70; seit BGBl. I Nr. 129/2026 steht er wortgleich in § 28 Abs 71. ErläutRV 523 BlgNR XXVIII. GP klären den Übergang zwischen Einfuhr und Schuldentstehung nicht. Keine abschließende Entscheidung belegt.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004929/art19/abs1/satz1, 10004929/art19/abs1/z1, 10004929/art19/abs1/z2, 10004929/art19/abs2/satz1, 10004929/art19/abs2/z2, 10004929/art19/abs2/z3: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art1/abs2/z2/litb, 10004929/art1/abs3: Nur Unternehmer als Erwerber (lit a). Juristische Personen ohne Unternehmen und das Verbringen sind nicht gerechnet.
@nicht-modelliert 10004929/art3/abs1-7: Lieferort, Verbringen und Konsignationslager sind nicht Gegenstand dieses Moduls.
@nicht-modelliert 10004929/art3/abs8/satz3: Die sinngemäße Geltung des § 16 im Falle des Nachweises ist nicht gerechnet.
@nicht-modelliert 10004929/art6/abs2: Ob eine Befreiung nach Art 6 Abs 2 besteht, ist eine Eingabe der Erwerbsprüfung und wird nicht gerechnet.
@nicht-modelliert 10004929/art6/abs3-5: Einfuhr vor einer ig Lieferung, Lieferung an den Gehilfen und neue Fahrzeuge sind nicht gerechnet.
@nicht-modelliert 10004929/art7/abs1/z1/satz2, 10004929/art7/abs1/z2/litb, 10004929/art7/abs1/z2/litc, 10004929/art7/abs1/s1, 10004929/art7/abs2, 10004929/art7/abs3/satz2, 10004929/art7/abs4: Konsignationslager, neue Fahrzeuge, Bearbeitung, Verbringen, die Ermächtigung selbst und der Vertrauensschutz sind nicht gerechnet.
@nicht-modelliert 10004929/art12/abs1/satz1, 10004929/art12/abs1/z2, 10004929/art12/abs2-3, 10004929/art12/abs5: Nur der Abzug der Erwerbsteuer nach Abs 1 Z 1 und Abs 4. Die übrigen Abzugsregeln sind vorgelagert zu prüfen.
@nicht-modelliert 10004873/p26/abs1-2, 10004873/p26/abs4, 10004873/p26/abs5/litb, 10004873/p26/abs5/litc, 10004873/p26/abs5/litd, 10004873/p26/abs5/lite/satz1, 10004873/p26/abs5/lite/satz2: Nur Zuständigkeit (Abs 3) und Fälligkeit (Abs 5 lit a). Die übrigen Regeln der Einfuhrumsatzsteuer sind nicht gerechnet.
@nicht-modelliert 10004873/p28/abs1-69, 10004873/p28/abs10a, 10004873/p28/abs10b, 10004873/p28/abs70, 10004873/p28/abs72: Nur der Stichtag des § 26 Abs 3 Z 2 (Abs 71). Die übrigen Inkrafttretensregeln sind nicht Gegenstand (Abs 70 betrifft Art 21, Abs 72 die Änderungen durch BGBl. I Nr. 129/2026).

## Befunde

* **Modellgrenze** (steuertag) — Art. 19 Binnenmarkt. Ein Beleg vor dem Erwerb liefert keinen festgelegten Steuertag. Die weitere Einordnung des Belegs bleibt offen.
* **Modellgrenze** (erwerbsbesteuerung) — Art 1 Abs 2 Z 2 lit b und Abs 3 sind nicht gerechnet. Die Prüfung ist die des Grundtatbestands mit Erwerbsschwelle (Art 1 Abs 4); ob eine Befreiung nach Art 6 Abs 2 besteht, ist eine Eingabe.
* **Modellgrenze** (konto) — Die Fälligkeit der Einfuhrumsatzsteuer ist nicht ein zweites Mal gerechnet: Es gibt nur diese Prüfung über den Einfuhrfall und die Hilfsfunktion der Einfuhrumsatzsteuer.

## Spannungen

* **Wortlautfrage** (konto) — § 28 Abs 71 und § 26 Abs 3 Z 2: Die Neufassung gilt „erstmals auf Umsätze und sonstige Sachverhalte im Zusammenhang mit Einfuhren anzuwenden, die nach dem 31. Dezember 2026 ausgeführt werden bzw. sich ereignen“. Der Relativsatz kann sich auf die Einfuhr beziehen (Stichtag ist der Tag der Einfuhr) oder auf die Umsätze und Sachverhalte (Stichtag ist der Tag der Schuldentstehung, ‚sich ereignen‘); für die Einfuhr spricht das Wort ‚ausgeführt‘ nicht eindeutig. Bei Einfuhr am 20. Dezember 2026 und Schuldentstehung am 10. Jänner 2027 mit einschlägigem Bescheid gehen beide Lesarten verschieden aus. Das Modell entscheidet nicht und weist den Übergang als offen aus; ErläutRV 523 BlgNR XXVIII. GP sind dazu nicht gelesen.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`, 20.12.2026): 141 Mutanten, 125 gültig, 120 getötet, 5 überlebt, 16 ungültig. Die Überlebenden sind gleichwertig: Tausch der Entgelte bisher und jetzt in der Erwerbsschwelle (die Summe ist symmetrisch), Tausch von Abholung und Erklärung (symmetrisches Und) und drei Datumsprüfungen in konto, die eine spätere Gesamtprüfung der Daten ohnehin mit demselben Ergebnis wiederholt.

## Nicht modelliert

* Quartals-ZM, Sonderfälle neuer Fahrzeuge, automatische Bewertung von Vorabbelegen und abschließende Feiertagsprüfung der Einfuhrabgaben.
-/
-- Modultabelle: EU-Erwerb, Lieferung und Einfuhrumsatzsteuer | `erwerbsbesteuerung_unter_schwelle`, `steuertag_spaetestens_15`, `fahrzeug_ohne_sperre_nicht_festgestellt`, `ohne_empfang_und_abholung_nicht_festgestellt`, `konto_uebergang_offen`, `konto_vor_2026_ungueltig`

/- Anhang zum UStG, RIS 10004929 Art. 1 Abs. 1–2 und 4, Art. 3 Abs. 8, Art. 6 Abs. 2, Art. 12 Abs. 1 Z 1 und Abs. 4,
   Art. 19 Abs. 2 Z 1. Unternehmerische Erwerber. Die Erwerbsschwelle kommt aus Handelsfaelle. Keine
   Fahrzeugeinzelbesteuerung. Satz 2 (abweichender UID-Staat) bei Warenende außerhalb Österreichs
   bleibt offen. § 12 Abs. 2 Z 1 einschließlich 10-%-Grenze vorab prüfen. -/
namespace AustrianLawLean.UStG.ErwerbEU
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen des Erwerbs nach Art 1 Abs 2 (Gegenstand gelangt aus einem anderen Mitgliedstaat nach Österreich, Erwerber ist
    ein Unternehmer, der für sein Unternehmen erwirbt, entgeltliche Lieferung durch einen Unternehmer, nicht steuerfrei
    wegen der Kleinunternehmerregelung des Lieferstaats). Alle Felder sind Pflichtfelder. -/
structure Kauf where
  ausAnderemMitgliedstaatNachAT : Bool
  tatsaechlichFuerUnternehmen : Bool
  unternehmerLieferungEntgeltlich : Bool
  liefererKleinunternehmerBefreit : Bool
  deriving DecidableEq, Repr

/-- Art 1 Abs 1 und 2: Ein innergemeinschaftlicher Erwerb gegen Entgelt liegt vor, wenn die drei Voraussetzungen der Ziffern
    1 bis 3 erfüllt sind (Z 2 nur als Unternehmer nach lit a). Die Erwerbsschwelle (Abs 4) ist davon getrennt.
    @key 10004929/art1/abs1, 10004929/art1/abs2/satz1, 10004929/art1/abs2/z1, 10004929/art1/abs2/z2/satz1, 10004929/art1/abs2/z2/lita, 10004929/art1/abs2/z3
    -/
def erwerbNachAbs2 (k : Kauf) : Bool :=
  k.ausAnderemMitgliedstaatNachAT && k.tatsaechlichFuerUnternehmen &&
    k.unternehmerLieferungEntgeltlich && !k.liefererKleinunternehmerBefreit

/-- Nur bestätigter Erwerb. none als Eingabe bedeutet keine maßgebliche
    Rechnung. Bei Vorabbeleg oder ungültigem Datum bleibt der Tag offen.

    Modellgrenze — Art. 19 Binnenmarkt. Ein Beleg vor dem Erwerb liefert keinen festgelegten
    Steuertag. Die weitere Einordnung des Belegs bleibt offen.
    @key 10004929/art19/abs2/z1 -/
def steuertag (d : Datum) (rechnung : Option Datum) : Option Datum :=
  if !d.gueltig then none else
    let ende := ({ d with tag := 15 } : Datum).plusMonate 1
    match rechnung with
    | none => some ende
    | some r => if r.gueltig && d.le r then some (if r.le ende then r else ende) else none

/-- Die Steuerschuld entsteht nie nach dem 15. Tag des dem Erwerb folgenden Kalendermonats. -/
theorem steuertag_spaetestens_15 (d : Datum) (r : Option Datum) (t : Datum) (h : steuertag d r = some t) :
    t.le (({ d with tag := 15 } : Datum).plusMonate 1) = true := by
  unfold steuertag at h
  split at h
  · exact absurd h (by simp)
  · cases r with
    | none => simp at h; subst h; simp [Datum.le]
    | some r =>
      simp only at h
      split at h
      · by_cases hr : r.le (({ d with tag := 15 } : Datum).plusMonate 1) = true
        · simp [hr] at h; subst h; exact hr
        · simp [hr] at h; subst h; simp [Datum.le]
      · exact absurd h (by simp)

/-- Ausschluss gemäß § 12 Abs. 2 Z 2 UStG hindert nicht die Erwerbsbesteuerung (Art 12 Abs 4), der Abzug der Erwerbsteuer
    entfällt dann (Art 12 Abs 1 Z 1 Satz 2). Weitere Ausschlüsse und die nach § 12 Abs. 4–5 ermittelte Quote sind
    vorgelagert zu prüfen. Exakte Bruchteile statt Rundungsannahme. Die Quote ist in Basispunkten angegeben (10 000 sind 100 %). -/
structure Abzug where
  ausschlussZ2 : Bool
  sonstGesperrt : Bool
  quoteBasispunkte : Option Nat
  deriving DecidableEq, Repr

/-- Eingaben zur Erwerbsschwelle (Art 1 Abs 4 bis 6): Ob der Erwerber zu den Personen der Z 1 gehört, ob wirksam verzichtet
    wurde, ob es sich um Sonderwaren handelt, und die bereinigten Entgelte in Cent (Vorjahr, bisher im laufenden Jahr, dieser
    Erwerb). -/
structure Schwellenlage where
  erwerberNachZ1 : Bool
  verzichtErklaert : Bool
  sonderware : Bool
  vorjahrCent : Nat
  bisherCent : Nat
  jetztCent : Nat
  deriving DecidableEq, Repr

/-- Der Erwerb liegt unter der Erwerbsschwelle (wiederverwendet aus Handelsfaelle). -/
def Schwellenlage.unter (s : Schwellenlage) : Bool :=
  Handelsfaelle.unterErwerbsschwelle s.erwerberNachZ1 s.verzichtErklaert s.sonderware s.vorjahrCent s.bisherCent s.jetztCent

inductive Ergebnis where
  | ungueltig
  /-- Der Gegenstand gelangt nicht nach Österreich (Art 1 Abs 2 Z 1 nicht erfüllt, es liegt kein Erwerb im Inland nach
      dieser Prüfung vor); ein Erwerb nach Art 3 Abs 8 Satz 2 wegen einer fremden UID bleibt offen. -/
  | warenNichtNachATOffen
  | vorabbeleg | keinErwerb
  /-- Art 1 Abs 4: unter der Erwerbsschwelle, kein innergemeinschaftlicher Erwerb. -/
  | unterErwerbsschwelle
  | befreiungOffen | steuerfrei
  | steuerpflichtig (tag : Datum) (steuerCent : Nat) (abzugZehntausendstelCent : Option Nat)
  deriving DecidableEq, Repr

/-- Grundtatbestand mit Erwerbsschwelle, Steuertag und Abzug. Erwerbsort nach Art 3 Abs 8 Satz 1 (Ende der Beförderung im
    Inland); die Eingabe befreitArt6 sagt, ob eine Befreiung nach Art 6 Abs 2 besteht (none: nicht entschieden).
    @key 10004929/art3/abs8/satz1, 10004929/art3/abs8/satz2, 10004929/art1/abs4/z2, 10004929/art12/abs1/z1/satz1, 10004929/art12/abs1/z1/satz2, 10004929/art12/abs4
    -/
def erwerbsbesteuerung (k : Kauf) (s : Schwellenlage) (d : Datum) (r : Option Datum) (befreitArt6 : Option Bool)
    (steuerCent : Nat) (a : Abzug) : Ergebnis :=
  if !d.gueltig || r.any (fun t => !t.gueltig) then .ungueltig
  else if a.quoteBasispunkte.any (fun q => 10000 < q) then .ungueltig
  else if !k.ausAnderemMitgliedstaatNachAT then .warenNichtNachATOffen
  else if !erwerbNachAbs2 k then .keinErwerb
  else if s.unter then .unterErwerbsschwelle
  else if befreitArt6.isNone then .befreiungOffen
  else if befreitArt6 == some true then .steuerfrei
  else match steuertag d r with
    | none => .vorabbeleg
    | some t =>
      if a.ausschlussZ2 || a.sonstGesperrt then .steuerpflichtig t steuerCent (some 0)
      else match a.quoteBasispunkte with
        | none => .steuerpflichtig t steuerCent none
        | some q => .steuerpflichtig t steuerCent (some (steuerCent * q))

private def standard : Kauf := ⟨true,true,true,false⟩
private def musterOhneSchwelle : Schwellenlage := ⟨false,false,false,0,0,0⟩
private def musterTest (a : Abzug) := erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,12,31⟩ none (some false) 2000 a

/-- Liegt der Erwerb eines Erwerbers nach Z 1 unter der Erwerbsschwelle, ist es kein innergemeinschaftlicher Erwerb
    (Art 1 Abs 4), auch wenn alle Voraussetzungen des Abs 2 erfüllt sind. Bei möglichen Eingaben. -/
theorem erwerbsbesteuerung_unter_schwelle (k : Kauf) (s : Schwellenlage) (d : Datum) (r : Option Datum)
    (b : Option Bool) (c : Nat) (a : Abzug) (hd : d.gueltig = true)
    (hr : r.any (fun t => !t.gueltig) = false) (hq : a.quoteBasispunkte.any (fun q => 10000 < q) = false)
    (hk : k.ausAnderemMitgliedstaatNachAT = true) (he : erwerbNachAbs2 k = true) (hs : s.unter = true) :
    erwerbsbesteuerung k s d r b c a = .unterErwerbsschwelle := by
  simp [erwerbsbesteuerung, hd, hr, hq, hk, he, hs]

example : musterTest ⟨true,false,some 10001⟩ = .ungueltig ∧
    erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,2,1⟩ (some ⟨2026,1,1⟩) (some false) 0 ⟨false,true,some 10001⟩ = .ungueltig ∧
    erwerbsbesteuerung { standard with ausAnderemMitgliedstaatNachAT := false } musterOhneSchwelle ⟨2026,2,1⟩ none
      none 0 ⟨false,false,none⟩ = .warenNichtNachATOffen := by decide

example : musterTest ⟨true,false,some 10000⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 (some 0) ∧
    musterTest ⟨false,false,some 5000⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 (some 10000000) ∧
    musterTest ⟨false,false,some 10001⟩ = .ungueltig ∧
    erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,1,1⟩ none (some true) 0 ⟨false,false,none⟩ = .steuerfrei := by decide

-- Erwerbsschwelle: genau 11 000 Euro bleiben darunter, ein Cent mehr unterliegt der Besteuerung.
example : erwerbsbesteuerung standard ⟨true,false,false,0,1000000,100000⟩ ⟨2026,12,31⟩ none (some false) 2000 ⟨false,false,none⟩ =
      .unterErwerbsschwelle ∧
    erwerbsbesteuerung standard ⟨true,false,false,0,1000000,100001⟩ ⟨2026,12,31⟩ none (some false) 2000 ⟨false,false,none⟩ =
      .steuerpflichtig ⟨2027,1,15⟩ 2000 none ∧
    erwerbsbesteuerung standard ⟨true,true,false,0,0,1⟩ ⟨2026,12,31⟩ none (some false) 2000 ⟨false,false,none⟩ =
      .steuerpflichtig ⟨2027,1,15⟩ 2000 none := by decide

/-- Art 1 Abs 2 Z 3 lit b: Ist die Lieferung im Lieferstaat als Kleinunternehmerumsatz befreit, liegt kein Erwerb vor. Das ist
    die Entfaltung von erwerbNachAbs2 an dieser Stelle. -/
theorem erwerb_kleinunternehmer_lieferung (k : Kauf) (h : k.liefererKleinunternehmerBefreit = true) :
    erwerbNachAbs2 k = false := by simp [erwerbNachAbs2, h]

example : steuertag ⟨2026,8,31⟩ (some ⟨2026,10,5⟩) = some ⟨2026,9,15⟩ ∧
    steuertag ⟨2026,12,31⟩ none = some ⟨2027,1,15⟩ ∧
    steuertag ⟨2026,9,10⟩ (some ⟨2026,8,25⟩) = none ∧
    musterTest ⟨false,false,none⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 none := by decide
-- Ungültige Eingaben einzeln, offene Befreiung und Vorabbeleg.
example : erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,13,1⟩ none (some false) 0 ⟨false,false,none⟩ = .ungueltig ∧
    erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,12,1⟩ (some ⟨2026,13,1⟩) (some false) 0 ⟨false,false,none⟩ = .ungueltig ∧
    erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,12,31⟩ none none 2000 ⟨false,false,none⟩ = .befreiungOffen ∧
    erwerbsbesteuerung standard musterOhneSchwelle ⟨2026,9,10⟩ (some ⟨2026,8,25⟩) (some false) 2000 ⟨false,false,none⟩ = .vorabbeleg := by decide

end AustrianLawLean.UStG.ErwerbEU

/- RIS 10004929 Art. 6 Abs. 1, Art. 7 Abs. 1 und 3 sowie VO BGBl. Nr. 401/1996 §§ 2, 5–6, 9.
   Die Zeit der Zusammenfassenden Meldung rechnet Meldepflicht (Art. 21 Abs. 3, 7, 8).
   Nur gewöhnliche B2B-Lieferungen ohne Verbringen, Bearbeitung, Gutglaubens-
   oder Neufahrzeugsonderfall. Getrennte Prüfung der Belege gemäß RIS 10005042. -/
namespace AustrianLawLean.UStG.LieferungEU
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

inductive Meldung where
  | erstattet | begruendungAkzeptiert | unbegruendetVersaeumt
  deriving DecidableEq

structure Vorgang where
  befoerderungInsUebrigeEuGebiet : Bool
  erwerbFuerUnternehmen : Bool
  erwerbAndernortsSteuerbar : Bool
  uidAndererMitgliedstaatMitgeteilt : Bool
  zm : Meldung
  /-- Art 6 Abs 1 Satz 2: Der Unternehmer wusste oder musste wissen, dass die Lieferung mit Umsatzsteuerhinterziehung
      zusammenhängt (unbestimmter Rechtsbegriff, daher eine Wertung). -/
  wussteOderMussteWissenFinanzvergehen : Wertung

/-- Die materiellen Voraussetzungen der steuerfreien innergemeinschaftlichen Lieferung stehen fest (wahr). Falsch heißt nur:
    nicht festgestellt, auch bei offener Wertung zum Wissen; kein Befund, dass die Lieferung steuerpflichtig ist.
    @key 10004929/art6/abs1/satz1, 10004929/art6/abs1/satz2, 10004929/art7/abs1/satz1, 10004929/art7/abs1/z1/satz1
    @key 10004929/art7/abs1/z2/satz1, 10004929/art7/abs1/z2/lita, 10004929/art7/abs1/z3, 10004929/art7/abs1/z4, 10004929/art7/abs1/z5
    -/
def materielleVoraussetzungenFestgestellt (v : Vorgang) : Bool :=
  v.befoerderungInsUebrigeEuGebiet && v.erwerbFuerUnternehmen &&
    v.erwerbAndernortsSteuerbar && v.uidAndererMitgliedstaatMitgeteilt &&
    v.zm != .unbegruendetVersaeumt && v.wussteOderMussteWissenFinanzvergehen == .nein

/-- Nur Standardbelegsatz für Beförderung nach § 2 der VO: Rechnungskopie, Beleg über den Bestimmungsort und Empfangs-
    bestätigung (bei Abholung stattdessen die Erklärung des Abnehmers). Andere Nachweise, Buchnachweis und Versendung
    werden hier nicht entschieden; falsch heißt nur nicht festgestellt.
    @key 10005042/p2/t1/satz1, 10005042/p2/z1, 10005042/p2/z2, 10005042/p2/z3
    -/
def standardbelegeFestgestellt (kopie zielbeleg empfang abholung erklaerung : Bool) : Bool :=
  kopie && zielbeleg && (empfang || (abholung && erklaerung))

/-- Ohne Empfangsbestätigung und ohne Abholung ersetzt eine Erklärung des Abnehmers die Bestätigung nicht: Der
    Standardbelegsatz ist nicht festgestellt. -/
theorem ohne_empfang_und_abholung_nicht_festgestellt (a b e : Bool) :
    standardbelegeFestgestellt a b false false e = false := by simp [standardbelegeFestgestellt]

/-- Buchnachweis §§ 5–6 VO, ohne Verarbeitung. Bei Istbesteuerung
    umfasst das Entgeltfeld auch den Tag der Vereinnahmung. -/
structure Nachweis where
  rechnungskopie : Bool
  zielbeleg : Bool
  empfang : Bool
  abholung : Bool
  erklaerung : Bool
  abnehmerNameAnschriftUid : Bool
  beauftragterFallsEingesetztErfasst : Bool
  bezeichnungMenge : Bool
  liefertag : Bool
  entgeltDaten : Bool
  transportErfasst : Bool
  bestimmungsortErfasst : Bool
  fahrzeugNachNoVAG : Bool
  datenbankSperre : Bool
  deriving DecidableEq, Repr

/-- Nur der bezeichnete Standardweg ist festgestellt (wahr). Falsch heißt: nicht festgestellt, keine abschließende
    Versagung der Steuerbefreiung. § 9 umfasst auch gebrauchte Fahrzeuge. Die Aufzeichnung von Art und Umfang einer
    Bearbeitung (§ 6 Z 6) ist nicht gerechnet.
    @key 10004929/art7/abs3/satz1, 10005042/p5/t1/satz1, 10005042/p5/t1/satz2, 10005042/p6/t1/satz1, 10005042/p6/z1, 10005042/p6/z2
    @key 10005042/p6/z3, 10005042/p6/z4, 10005042/p6/z5, 10005042/p6/z7, 10005042/p6/z8, 10005042/p9/t1
    @nicht-modelliert 10005042/p6/z6: Bearbeitung oder Verarbeitung vor der Beförderung ist nicht gerechnet.
    -/
def standardwegFestgestellt (v : Vorgang) (n : Nachweis) : Bool :=
  materielleVoraussetzungenFestgestellt v &&
  standardbelegeFestgestellt n.rechnungskopie n.zielbeleg n.empfang n.abholung n.erklaerung &&
  n.abnehmerNameAnschriftUid && (!n.abholung || n.beauftragterFallsEingesetztErfasst) &&
  n.bezeichnungMenge && n.liefertag && n.entgeltDaten && n.transportErfasst &&
  n.bestimmungsortErfasst && (!n.fahrzeugNachNoVAG || n.datenbankSperre)

/-- Bei einem Fahrzeug nach dem NoVAG ist ohne Sperre in der Genehmigungsdatenbank der Standardweg nicht festgestellt
    (§ 9 der VO). -/
theorem fahrzeug_ohne_sperre_nicht_festgestellt (v : Vorgang) (n : Nachweis) (h : n.fahrzeugNachNoVAG = true)
    (hs : n.datenbankSperre = false) : standardwegFestgestellt v n = false := by
  simp [standardwegFestgestellt, h, hs]

example : standardbelegeFestgestellt true true false true true = true ∧
    standardbelegeFestgestellt true true false true false = false := by decide
private def musterVorgang : Vorgang := ⟨true,true,true,true,.erstattet,.nein⟩
private def musterNachweis : Nachweis := ⟨true,true,true,false,false,true,false,true,true,true,true,true,false,false⟩

-- Jede Voraussetzung einzeln: Fehlt eine, ist der Standardweg nicht festgestellt.
example : materielleVoraussetzungenFestgestellt musterVorgang = true ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with zm := .begruendungAkzeptiert } = true ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with befoerderungInsUebrigeEuGebiet := false } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with erwerbFuerUnternehmen := false } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with erwerbAndernortsSteuerbar := false } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with uidAndererMitgliedstaatMitgeteilt := false } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with zm := .unbegruendetVersaeumt } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with wussteOderMussteWissenFinanzvergehen := .offen } = false ∧
    materielleVoraussetzungenFestgestellt { musterVorgang with wussteOderMussteWissenFinanzvergehen := .ja } = false := by decide

example : standardwegFestgestellt musterVorgang musterNachweis = true ∧
    standardwegFestgestellt musterVorgang { musterNachweis with abholung := true } = false ∧
    standardwegFestgestellt musterVorgang { musterNachweis with abholung := true, beauftragterFallsEingesetztErfasst := true } = true ∧
    standardwegFestgestellt musterVorgang { musterNachweis with fahrzeugNachNoVAG := true } = false ∧
    standardwegFestgestellt musterVorgang { musterNachweis with fahrzeugNachNoVAG := true, datenbankSperre := true } = true ∧
    standardwegFestgestellt musterVorgang { musterNachweis with abnehmerNameAnschriftUid := false } = false ∧
    standardwegFestgestellt musterVorgang { musterNachweis with bestimmungsortErfasst := false } = false := by decide

end AustrianLawLean.UStG.LieferungEU

/- UStG §§ 26 Abs. 3 und Abs. 5 lit. a, § 28 Abs. 71 (BGBl. I 62/2026) sowie § 12 Abs. 1 Z 2 und § 20 Abs. 2 Z 2 für den
   Abzug (dort gerechnet). Nur dem Grunde nach abzugsfähige EUSt.
   Keine Entscheidung über Wochenendverschiebung für Eingangsabgaben.
   Ab 2026. VA nach Schuldentstehung, nur monatlich oder Kalenderquartal. -/
namespace AustrianLawLean.UStG.EUStZeitraum
open AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer
open AustrianLawLean.UStG.Veranlagung
open AustrianLawLean.Grundlagen

inductive Ergebnis where
  | uebergangOffen | ungueltig | entrichtungOffen | verbuchungOffen
  | entrichtet (monat : Nat × Nat)
  | nominell (termin : Datum)
  | wirksam (abzugsmonat : Nat × Nat) (tag : Datum)
  deriving DecidableEq, Repr

structure Einfuhrfall where
  einfuhr : Datum
  schuld : Datum
  quartal : Bool
  voraussetzungen : Voraussetzungen
  /-- Nur tatsächlich erlassener, für diese Einfuhr einschlägiger Bescheid. -/
  bescheid : Option Bescheid
  verbuchung : Option Datum
  entrichtung : Option Datum
  /-- Tatsächliche Fälligkeit von außen bestätigt, keine Zahlungsfrist. -/
  bestaetigt : Option Datum

/-- Wortlautfrage — § 28 Abs 71 und § 26 Abs 3 Z 2. Bei Einfuhr am 20. Dezember 2026 und
    Schuldentstehung am 10. Jänner 2027 mit einschlägigem Sperrbescheid ist der maßgebliche
    Übergangsstichtag zu klären. Bei abweichender Zuständigkeit nach den beiden Fassungen bleibt der Übergang offen
    (BGBl. I Nr. 62/2026); beide Lesarten sind im Kopf begründet. Sonst Zuständigkeit nach § 26 Abs 3 und Fälligkeit nach
    § 26 Abs 5 lit a.
    @key 10004873/p26/abs3/z1, 10004873/p26/abs3/z2/satz1, 10004873/p26/abs3/z2/strich1, 10004873/p26/abs3/z2/strich2
    @key 10004873/p26/abs3/z2/strich3, 10004873/p26/abs5/satz1, 10004873/p26/abs5/lita, 10004873/p28/abs71
    -/
def konto (e : Einfuhrfall) : Ergebnis :=
  let d := e.schuld
  let f := if e.einfuhr.jahr < 2027 then Fassung.bis2026 else Fassung.ab2027
  let b := e.bescheid.getD ⟨false,0,0⟩
  if !d.gueltig || !e.einfuhr.gueltig || !e.einfuhr.le d || e.einfuhr.jahr < 2026 then .ungueltig
  else if [e.verbuchung, e.entrichtung, e.bestaetigt].any
      (fun t => t.any (fun x => !x.gueltig || !d.le x)) then .ungueltig
  else if e.einfuhr.jahr < 2027 && d.jahr ≥ 2027 &&
      zustaendig .bis2026 e.voraussetzungen b != zustaendig .ab2027 e.voraussetzungen b then .uebergangOffen
  else if zustaendig f e.voraussetzungen b = .zollamt then
    match e.entrichtung with
    | none => .entrichtungOffen
    | some t => if t.gueltig && d.le t then .entrichtet (t.jahr,t.monat) else .ungueltig
  else match e.verbuchung with
    | none => .verbuchungOffen
    | some v =>
      if !v.gueltig || !d.le v then .ungueltig else
      let ende := if e.quartal then ((d.monat + 2) / 3) * 3 else d.monat
      let m := ausMonatsnummer (faelligMonat (mz d.jahr ende) (mz v.jahr v.monat) - 1)
      let termin : Datum := ⟨m.1,m.2,15⟩
      match e.bestaetigt with
      | none => .nominell termin
      | some t =>
        if t.gueltig && termin.le t && (t.jahr,t.monat) == m then
          .wirksam (einfuhrumsatzsteuerMonat true (v.jahr,v.monat) m) t
        else .ungueltig

private def musterQ3 : Einfuhrfall :=
  { einfuhr := ⟨2026,7,2⟩, schuld := ⟨2026,7,2⟩, quartal := true, voraussetzungen := ⟨true,true,true⟩,
    verbuchung := some ⟨2026,7,3⟩, bescheid := none, entrichtung := none, bestaetigt := none }

private def musterWechsel : Einfuhrfall :=
  {musterQ3 with schuld := ⟨2027,1,10⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩}

/-- Ein Einfuhrfall vor 2026 ist nicht modelliert (die Fassung vor 2026 ist nicht gerechnet). -/
theorem konto_vor_2026_ungueltig (e : Einfuhrfall) (h : e.einfuhr.jahr < 2026) : konto e = .ungueltig := by
  simp [konto, h]

/-- Einfuhr im Jahr 2026, Schuldentstehung ab 2027 und nach beiden Fassungen verschiedene Zuständigkeit: Der Übergang
    bleibt offen, bei möglichen Daten und ohne weitere Angaben. -/
theorem konto_uebergang_offen (e : Einfuhrfall) (hd : e.schuld.gueltig = true) (he : e.einfuhr.gueltig = true)
    (hle : e.einfuhr.le e.schuld = true) (h26 : 2026 ≤ e.einfuhr.jahr) (h27 : e.einfuhr.jahr < 2027)
    (hs : 2027 ≤ e.schuld.jahr) (hv : e.verbuchung = none) (hn : e.entrichtung = none) (hb : e.bestaetigt = none)
    (hz : zustaendig .bis2026 e.voraussetzungen (e.bescheid.getD ⟨false,0,0⟩) ≠
      zustaendig .ab2027 e.voraussetzungen (e.bescheid.getD ⟨false,0,0⟩)) :
    konto e = .uebergangOffen := by
  have h1 : ¬ e.einfuhr.jahr < 2026 := by omega
  simp [konto, hd, he, hle, h1, h27, hs, hv, hn, hb, hz]

example : konto {musterWechsel with verbuchung := some ⟨2027,1,9⟩} = .ungueltig ∧
    konto {musterWechsel with entrichtung := some ⟨2027,2,29⟩} = .ungueltig ∧
    konto {musterWechsel with bestaetigt := some ⟨2027,0,1⟩} = .ungueltig ∧
    konto musterWechsel = .uebergangOffen := by decide

example : konto {musterQ3 with schuld := ⟨2027,1,10⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩} = .uebergangOffen := by decide
example : konto {musterQ3 with schuld := ⟨2026,10,1⟩, verbuchung := some ⟨2026,10,2⟩} = .nominell ⟨2027,2,15⟩ ∧
    konto {musterQ3 with schuld := ⟨2026,7,1⟩} = .ungueltig ∧
    konto musterQ3 = .nominell ⟨2026,11,15⟩ ∧
    konto { musterQ3 with bestaetigt := some ⟨2026,11,16⟩ } = .wirksam (2026,9) ⟨2026,11,16⟩ ∧
    konto { musterQ3 with verbuchung := some ⟨2026,6,30⟩ } = .ungueltig ∧
    konto { musterQ3 with bescheid := some ⟨true,24,1⟩ } = .nominell ⟨2026,11,15⟩ ∧
    konto { musterQ3 with einfuhr := ⟨2027,1,1⟩, schuld := ⟨2027,1,1⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩, entrichtung := some ⟨2027,2,2⟩ } = .entrichtet (2027,2) := by decide

-- Fälligkeit nach § 26 Abs 5 lit a: frühestens am 15. des zweitfolgenden Monats nach dem Voranmeldungszeitraum
-- (Quartal Juli bis September 2026: 15. November 2026), bei späterer Verbuchung am 15. des Folgemonats der Verbuchung.
example : konto { musterQ3 with verbuchung := some ⟨2026,9,30⟩ } = .nominell ⟨2026,11,15⟩ ∧
    konto { musterQ3 with verbuchung := some ⟨2026,10,1⟩ } = .nominell ⟨2026,11,15⟩ ∧
    konto { musterQ3 with verbuchung := some ⟨2026,11,1⟩ } = .nominell ⟨2026,12,15⟩ := by decide
-- Einzeln ungültige Daten, Quartalsende im dritten Monat und eine Bestätigung vor dem nominellen Termin.
example : konto { musterQ3 with schuld := ⟨2026,13,1⟩ } = .ungueltig ∧
    konto { musterQ3 with einfuhr := ⟨2026,13,1⟩ } = .ungueltig ∧
    konto { musterQ3 with einfuhr := ⟨2026,9,29⟩, schuld := ⟨2026,9,30⟩, verbuchung := some ⟨2026,10,1⟩ } = .nominell ⟨2026,11,15⟩ ∧
    konto { musterQ3 with bestaetigt := some ⟨2026,11,14⟩ } = .ungueltig ∧
    konto { musterQ3 with bestaetigt := some ⟨2026,11,15⟩ } = .wirksam (2026,9) ⟨2026,11,15⟩ := by decide

end AustrianLawLean.UStG.EUStZeitraum
