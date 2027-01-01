import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.Grundlagen.Wertung

/-!
# Überweisungsbeträge und Beitragserstattung (§§ 308 bis 314a ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 308 (`NOR40180382`), § 309
(`NOR40034271`), § 310 (`NOR40027929`), § 311 (`NOR40180383`), § 311a (`NOR40181330`), § 312 (`NOR40180384`), § 313 (`NOR40121037`),
§ 314 (`NOR12093845`), § 314a (`NOR12093846`).

Zitate:
* **§ 308 Abs 1 ASVG:** „in der Höhe von je 22,8 % der Berechnungsgrundlage nach Abs. 6“ „und von je 3,25 % dieser Berechnungsgrundlage“
* **§ 308 Abs 1a ASVG:** „so hat der Versicherungsträger abweichend von Abs. 1 einen Überweisungsbetrag zu leisten“
* **§ 310 ASVG:** „alle Ansprüche und Berechtigungen aus der Pensionsversicherung, die aus den Versicherungsmonaten erfließen“
* **§ 311 Abs 3 ASVG:** „können innerhalb der im § 312 angegebenen Frist einen Erstattungsbetrag (§ 308 Abs. 3)“
* **§ 312 ASVG:** „binnen 18 Monaten nach dem Ausscheiden“ „so sind die Überweisungsbeträge unverzüglich zu leisten bzw. zurückzuzahlen“
* **§ 313 Abs 2 ASVG:** „erst ab dem 61. Kalendermonat nach dem Austritt aus dem pensionsversicherungsfreien Dienstverhältnis leistungswirksam“
* **§ 314 Abs 4 ASVG:** „7 vH der für Arbeiter in Betracht kommenden Berechnungsgrundlage nach § 308 Abs. 6.“
* **§ 314 Abs 5 ASVG:** „Der Überweisungsbetrag ist binnen 18 Monaten nach dem Ausscheiden nach Abs. 1 zu leisten“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz), ‚ASVG §308‘ (3 Treffer), ‚§310‘ (4 Treffer) abgefragt am 29. Dezember 2026; für die §§ 311 bis 314a nicht ausgewertet.
VwGH und VfGH nicht abgefragt.
* **OGH RS0125937** (`ECLI:AT:OGH0002:2010:RS0125937`): »Gegen die Regelung des § 308 Abs 1 ASVG bestehen keine verfassungsrechtlichen Bedenken.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Erstattung bei Abs 1a:** Abs 3 setzt einen Überweisungsbetrag nach Abs 1 voraus. Abs 3a wendet nur Abs 3 Z 1 auf Abs 1a an
  (Beiträge zur Höherversicherung an den Dienstgeber). Ob Beiträge für nachgekaufte Zeiten (Z 2) im Fall des Abs 1a an die
  Versicherten gehen, sagt der Text nicht; das Modell lässt es offen (wie bei § 172 GSVG und § 164 BSVG). Suche in den
  Entscheidungstexten nach ‚308 Abs 1a‘ am 1. Jänner 2027: Justiz, VwGH und VfGH 0 Treffer, BVwG 18 Treffer, davon keiner
  gelesen.
* **Höhe bei Abs 1a:** Abs 1a sagt, für welche Monate zu leisten ist, nennt aber keinen eigenen Hundertsatz; das Modell rechnet nur,
  ob Abs 1a gilt.

## Befunde

* **Überweisung (`asvg_ueberweisung_satz`):** Je angerechnetem Beitragsmonat 22,8 %, je Ersatzmonat 3,25 % der Berechnungsgrundlage.
* **Nach 2004 mit ASVG-Dienstrecht (`asvg_erstattung_bei_abs1a`):** Beiträge zur Höherversicherung gehen an den Dienstgeber,
  für nachgekaufte Zeiten ist die Erstattung offen.
* **Ansprüche erlöschen (`asvg_monate_erloschen`):** Für überwiesene oder erstattete Monate erlöschen die Pensionsansprüche.
* **Wirkung nach dem Ausscheiden (`asvg_leistungswirksam_61_monate`):** Überwiesene Monate zählen in der Regel erst ab dem 61. Monat.

## Annahmen und Lesarten

* Beträge in Cent; Ergebnisse in Bruchteilen eines Cents, nichts wird gerundet.
* ‚61. Kalendermonat nach dem Austritt‘: der erste Monat nach dem Austrittsmonat ist der erste.

## Mutation

Der Überlebende in `leistungswirksamAb` (‚vor‘ gegen ‚nicht nach‘) ist gleichwertig. `stichtag` verweist nur und hat keinen
Mutanten.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p308/abs1/lita: Aufzählung der Versicherungsmonate nach dem ASVG: Eingabe der Monatszahlen.
* @nicht-modelliert 10008147/p308/abs1/litb: Aufzählung der Versicherungsmonate nach dem GSVG: Eingabe.
* @nicht-modelliert 10008147/p308/abs1/litc: Aufzählung der Versicherungsmonate nach dem BSVG: Eingabe.
* @nicht-modelliert 10008147/p308/abs1/s1/satz2: Antragsrecht von Dienstgeber und Dienstnehmer.
* @nicht-modelliert 10008147/p308/abs2: Begriff des pensionsversicherungsfreien Dienstverhältnisses: Verweis auf §§ 5 und 7; Eingabe.
* @nicht-modelliert 10008147/p308/abs3/s1/satz2: Verweis auf § 107a.
* @nicht-modelliert 10008147/p308/abs5: Zuständigkeit zwischen den Versicherungsträgern.
* @nicht-modelliert 10008147/p309: Fälligkeit zwischen Versicherungsträger und Dienstgeber (Rahmen).
* @nicht-modelliert 10008147/p311: Außer Abs 3 Satz 2: Überweisung des früheren Dienstgebers an den Versicherungsträger (Verrechnung, Rahmen).
* @nicht-modelliert 10008147/p311a: Verweis auf § 311 beim Ende der Versicherungsfreiheit (Verrechnung, Rahmen).
* @nicht-modelliert 10008147/p312/abs1/satz2: Aufwertung bei verspäteter Zahlung.
* @nicht-modelliert 10008147/p313/abs1: Geltung der überwiesenen Monate als Versicherungsmonate: Eingabe der Wartezeit.
* @nicht-modelliert 10008147/p314/abs6: Geltung als Beitragsmonate: Eingabe der Wartezeit.
* @nicht-modelliert 10008147/p314a/t1: Aufgehoben (BGBl. Nr. 411/1996).
-/

-- Modultabelle: §§ 308 bis 314a ASVG | `asvg_ueberweisung_satz`, `asvg_erstattung_bei_abs1a`, `asvg_monate_erloschen`, `asvg_leistungswirksam_61_monate`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Ueberweisungsbetrag308

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 308 Abs 1: Überweisungsbetrag: je angerechnetem Beitragsmonat 22,8 %, je Ersatzmonat 3,25 % der Berechnungsgrundlage
    (Cent); Ergebnis in Zehntausendsteln eines Cents (nichts wird gerundet).
    @key 10008147/p308/abs1/satz1
    @key 10008147/p308/abs1/s1/satz1 -/
def ueberweisungsbetrag (grundlage beitragsmonate ersatzmonate : Nat) : Nat :=
  grundlage * (2280 * beitragsmonate + 325 * ersatzmonate)

theorem asvg_ueberweisung_satz :
    ueberweisungsbetrag 10000 1 0 = 2280 * 10000 ∧ ueberweisungsbetrag 10000 0 1 = 325 * 10000 ∧
    ueberweisungsbetrag 10000 12 4 = 28660 * 10000 ∧ ueberweisungsbetrag 10000 0 0 = 0 := by decide

/-- § 308 Abs 1a: Die neue Regel für alle Versicherungsmonate: Aufnahme nach 2004 mit ASVG- oder APG-Dienstrecht, oder Bund:
    nach 1975 Geborene vor 2005 oder nach § 136b BDG Aufgenommene. In Fällen des § 8 Abs 1a nie.
    @key 10008147/p308/abs1a -/
def nachAbs1a (aufnahme geburtstag : Datum) (dienstrechtAsvgOderApg bund bdg136b fallPara8Abs1a : Bool) : Bool :=
  !fallPara8Abs1a &&
    ((Datum.lt ⟨2004, 12, 31⟩ aufnahme && dienstrechtAsvgOderApg) ||
      (bund && ((Datum.lt ⟨1975, 12, 31⟩ geburtstag && Datum.lt aufnahme ⟨2005, 1, 1⟩) || bdg136b)))

theorem asvg_abs1a_stichtage :
    nachAbs1a ⟨2005, 1, 1⟩ ⟨1970, 1, 1⟩ true false false false = true ∧
    nachAbs1a ⟨2004, 12, 31⟩ ⟨1970, 1, 1⟩ true false false false = false ∧
    nachAbs1a ⟨2000, 1, 1⟩ ⟨1976, 1, 1⟩ false true false false = true ∧
    nachAbs1a ⟨2000, 1, 1⟩ ⟨1975, 12, 31⟩ false true false false = false ∧
    nachAbs1a ⟨2010, 1, 1⟩ ⟨1970, 1, 1⟩ false true true false = true ∧
    nachAbs1a ⟨2005, 1, 1⟩ ⟨1970, 1, 1⟩ true false false true = false ∧
    nachAbs1a ⟨2004, 12, 31⟩ ⟨1976, 1, 1⟩ false true false false = true ∧
    nachAbs1a ⟨2005, 1, 1⟩ ⟨1976, 1, 1⟩ false true false false = false := by decide +kernel

/-- Ob ein Überweisungsbetrag nach Abs 1 zu leisten ist, und wenn nicht, warum. -/
inductive Ueberweisungsstand where
  | zuLeisten
  /-- Keiner, weil der Dienstgeber keinen Versicherungsmonat anrechnet. -/
  | nichtsAngerechnet
  /-- Keiner aus einem anderen Grund; dazu sagt Abs 3 nichts. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 308 Abs 3 und Schlussteil Satz 1: Erstattung der Beiträge zur Höherversicherung und für nachgekaufte Zeiten auf Antrag,
    wenn ein Überweisungsbetrag nach Abs 1 zu leisten ist, und auch dann, wenn keiner zu leisten ist, weil nichts angerechnet
    wird. Fälle des Abs 1a beantwortet erstattungAnVersicherte.
    @key 10008147/p308/abs3/satz1
    @key 10008147/p308/abs3/s1/satz1 -/
def erstattungsPflicht (antrag : Bool) (stand : Ueberweisungsstand) : Wertung :=
  if !antrag then nein
  else match stand with
    | .andererGrund => offen
    | _ => ja

/-- Beitragsarten des § 308 Abs 3. -/
inductive Erstattungsbeitrag where
  /-- Höherversicherung (Z 1). -/
  | hoeherversicherung
  /-- Nachgekaufte Zeiten nach § 227 Abs 3 ASVG, § 116 GSVG oder § 107 BSVG (Z 2). -/
  | nachkauf
  deriving DecidableEq, Repr

/-- § 308 Abs 3 und 3a: Erhält die oder der Versicherte den Beitrag (nur Art und Bedingung, nicht die Zeit vor dem Stichtag)?
    Ohne Fall des Abs 1a wie Abs 3. Im Fall des Abs 1a gehen die Beiträge zur Höherversicherung nach Abs 3a an den Dienstgeber,
    nicht an die Versicherten. Für nachgekaufte Zeiten nennt Abs 3 nur den Überweisungsbetrag nach Abs 1, Abs 3a nur Z 1: offen.
    Steht nicht fest, ob Abs 1a gilt, ist die Antwort nur ohne Antrag sicher nein.
    @key 10008147/p308/abs3/satz1
    @key 10008147/p308/abs3a -/
def erstattungAnVersicherte (nachAbs1a : Wertung) (art : Erstattungsbeitrag) (antrag : Bool) (stand : Ueberweisungsstand) :
    Wertung :=
  match nachAbs1a with
  | .nein => erstattungsPflicht antrag stand
  | .ja => match art with
    | .hoeherversicherung => .nein
    | .nachkauf => if antrag then .offen else .nein
  | .offen => if antrag then .offen else .nein

theorem asvg_erstattung_bei_abs1a :
    erstattungAnVersicherte ja .hoeherversicherung true .zuLeisten = nein ∧
    erstattungAnVersicherte ja .nachkauf true .zuLeisten = offen ∧
    erstattungAnVersicherte ja .nachkauf false .zuLeisten = nein ∧
    erstattungAnVersicherte nein .nachkauf true .zuLeisten = ja ∧
    erstattungAnVersicherte nein .hoeherversicherung true .nichtsAngerechnet = ja ∧
    erstattungAnVersicherte nein .nachkauf false .zuLeisten = nein ∧
    erstattungAnVersicherte offen .hoeherversicherung true .zuLeisten = offen ∧
    erstattungAnVersicherte offen .nachkauf false .zuLeisten = nein := by decide

/-- § 308 Abs 3 Z 1 und 2: Erstattungsbetrag: die Beiträge (Cent), je aufgewertet mit dem Faktor ihres Entrichtungsjahres
    (in Tausendsteln); Ergebnis in Tausendsteln eines Cents.
    @key 10008147/p308/abs3/z1
    @key 10008147/p308/abs3/z2 -/
def erstattungsbetrag (beitraege : List (Nat × Nat)) : Nat := (beitraege.map (fun b => b.1 * b.2)).sum

theorem asvg_erstattung_auch_ohne_anrechnung :
    erstattungsPflicht true .nichtsAngerechnet = ja ∧ erstattungsPflicht true .zuLeisten = ja ∧
    erstattungsPflicht true .andererGrund = offen ∧ erstattungsPflicht false .nichtsAngerechnet = nein ∧
    erstattungsbetrag [(1000, 2000), (500, 1000)] = 2500000 ∧ erstattungsbetrag [] = 0 := by decide

/-- Empfänger der Höherversicherungsbeiträge. -/
inductive Empfaenger where
  | dienstgeber
  | versicherte
  deriving DecidableEq, Repr

/-- § 308 Abs 3a: Bei einem Überweisungsbetrag nach Abs 1a gehen die aufgewerteten Höherversicherungsbeiträge an den Dienstgeber.
    @key 10008147/p308/abs3a -/
def hoeherversicherungAn (nachAbs1aGeleistet : Bool) : Empfaenger := if nachAbs1aGeleistet then .dienstgeber else .versicherte

theorem asvg_hoeherversicherung_empfaenger :
    hoeherversicherungAn true = .dienstgeber ∧ hoeherversicherungAn false = .versicherte := by decide

/-- § 308 Abs 4: Das Ende einer Beurlaubung steht einer Aufnahme gleich, wenn das Dienstverhältnis weiterläuft oder mit dem Ende
    Übertritt oder Ruhestand erfolgt; ebenso der LVwG-Richter im zeitlichen Ruhestand, wenn das Verhältnis zum Land endet und der
    Bundesdienst weiterdauert oder der Bundesdienst durch Tod endet.
    @key 10008147/p308/abs4/satz1
    @key 10008147/p308/abs4/satz2
    @key 10008147/p308/abs4/z1
    @key 10008147/p308/abs4/z2 -/
def beurlaubungsendeWieAufnahme (endeOhneDienstverhaeltnisEnde uebertrittOderRuhestand richterZ1OderZ2 : Bool) : Bool :=
  endeOhneDienstverhaeltnisEnde || uebertrittOderRuhestand || richterZ1OderZ2

theorem asvg_beurlaubung :
    beurlaubungsendeWieAufnahme true false false = true ∧ beurlaubungsendeWieAufnahme false true false = true ∧
    beurlaubungsendeWieAufnahme false false true = true ∧ beurlaubungsendeWieAufnahme false false false = false := by decide

/-- Versicherungsträger der Tabelle des Abs 6. -/
inductive Pensionstraeger where
  | angestellte
  | arbeiter
  | knappschaft
  deriving DecidableEq, Repr

/-- § 308 Abs 6: Hundertsatz der Höchstbeitragsgrundlage als Berechnungsgrundlage; `none`, wo die Tabelle einen Strich hat.
    @key 10008147/p308/abs6 -/
def grundlageProzent (t : Pensionstraeger) (angestellt weiblich : Bool) : Option Nat :=
  match t, angestellt with
  | .angestellte, true => some (if weiblich then 40 else 55)
  | .angestellte, false => none
  | .arbeiter, false => some (if weiblich then 30 else 45)
  | .arbeiter, true => none
  | .knappschaft, true => some (if weiblich then 40 else 55)
  | .knappschaft, false => some (if weiblich then 30 else 45)

theorem asvg_grundlage_prozent :
    grundlageProzent .angestellte true false = some 55 ∧ grundlageProzent .angestellte true true = some 40 ∧
    grundlageProzent .arbeiter false false = some 45 ∧ grundlageProzent .arbeiter false true = some 30 ∧
    grundlageProzent .knappschaft true false = some 55 ∧ grundlageProzent .knappschaft false true = some 30 ∧
    grundlageProzent .angestellte false true = none ∧ grundlageProzent .arbeiter true false = none ∧
    grundlageProzent .knappschaft true true = some 40 ∧ grundlageProzent .knappschaft false false = some 45 := by decide

/-- § 308 Abs 7: Stichtag: der Aufnahmetag, wenn er ein Monatserster ist, sonst der folgende Monatserste.
    @key 10008147/p308/abs7 -/
def stichtag (aufnahme : Datum) : Datum := VersicherungsfallPension223.naechsterErster aufnahme

theorem asvg_stichtag_monatserster :
    stichtag ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ stichtag ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ := by decide +kernel

/-- Versicherungen, denen ein Monat zugeordnet wird. -/
inductive Versicherung where
  | asvg
  | gsvg
  | bsvg
  deriving DecidableEq, Repr

/-- § 308 Abs 8: Ein Monat, der in mehreren Versicherungen gilt, zählt einmal, in der Reihenfolge ASVG, GSVG, BSVG.
    @key 10008147/p308/abs8 -/
def zugeordnet (imAsvg imGsvg imBsvg : Bool) : Option Versicherung :=
  if imAsvg then some .asvg else if imGsvg then some .gsvg else if imBsvg then some .bsvg else none

theorem asvg_monat_einfach :
    zugeordnet true true true = some .asvg ∧ zugeordnet false true true = some .gsvg ∧ zugeordnet false false true = some .bsvg ∧
    zugeordnet false false false = none := by decide

/-- § 310: Für überwiesene oder erstattete Monate erlöschen Ansprüche (unbeschadet § 100 Abs 1 lit c); sonst bleibt es offen.
    @key 10008147/p310/t1 -/
def anspruecheAusMonat (ueberwiesenOderErstattet : Bool) : Wertung := if ueberwiesenOderErstattet then nein else offen

theorem asvg_monate_erloschen : anspruecheAusMonat true = nein ∧ anspruecheAusMonat false = offen := by decide

/-- Der erste Tag des 61. Kalendermonats nach dem Austrittsmonat. -/
def einundsechzigsterMonat (austritt : Datum) : Datum :=
  let m := austritt.monat - 1 + 61
  ⟨austritt.jahr + m / 12, m % 12 + 1, 1⟩

/-- § 313 Abs 2: Ab wann überwiesene Monate zählen: ab dem 61. Kalendermonat nach dem Austritt, spätestens ab dem Monatsersten
    nach dem Anfallsalter (dieser Tag selbst, wenn er Monatserster ist); ohne Wartezeit bei geminderter Arbeitsfähigkeit,
    Erwerbsunfähigkeit oder Tod ohne Versorgungsgenuss (`none`: keine Wartezeit).
    @key 10008147/p313/abs2/satz1
    @key 10008147/p313/abs2/satz2
    @key 10008147/p313/abs2/satz3 -/
def leistungswirksamAb (austritt anfallsalterTag : Datum) (ausgenommen : Bool) : Option Datum :=
  if ausgenommen then none
  else
    let spaet := einundsechzigsterMonat austritt
    let frueh := VersicherungsfallPension223.naechsterErster anfallsalterTag
    some (if Datum.lt frueh spaet then frueh else spaet)

theorem asvg_leistungswirksam_61_monate :
    leistungswirksamAb ⟨2027, 1, 15⟩ ⟨2099, 1, 1⟩ false = some ⟨2032, 2, 1⟩ ∧
    leistungswirksamAb ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ false = some ⟨2028, 6, 1⟩ ∧
    leistungswirksamAb ⟨2027, 1, 15⟩ ⟨2028, 6, 2⟩ false = some ⟨2028, 7, 1⟩ ∧
    leistungswirksamAb ⟨2027, 12, 1⟩ ⟨2099, 1, 1⟩ false = some ⟨2033, 1, 1⟩ ∧
    leistungswirksamAb ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ true = none ∧
    leistungswirksamAb ⟨2027, 7, 15⟩ ⟨2099, 1, 1⟩ false = some ⟨2032, 8, 1⟩ := by decide +kernel

/-- § 311 Abs 3 Satz 2: Wer (Dienstnehmer:in oder anspruchsberechtigte Hinterbliebene) bei der Aufnahme einen Erstattungsbetrag
    erhalten hat und für wen ein Überweisungsbetrag nach Abs 1 geleistet wird, kann ihn zurückzahlen.
    @key 10008147/p311/abs3/satz2 -/
def darfZurueckzahlen (ueberweisungGeleistet erstattungErhalten : Bool) : Wertung :=
  if ueberweisungGeleistet && erstattungErhalten then ja else nein

/-- Bis wann nach § 312 zurückzuzahlen ist. -/
inductive Rueckzahlungsfrist where
  /-- Bis die Monate leistungswirksam werden (erster Tag des 61. Monats). -/
  | bisLeistungswirksam (zeitpunkt : Datum)
  /-- Binnen 18 Monaten nach dem Ausscheiden, bis zu diesem Tag. -/
  | achtzehnMonate (ende : Datum)
  | unverzueglich
  /-- Pensionsantrag in einem Fall des Abs 2: welche Regel vorgeht, sagt der Text nicht sicher. -/
  | offen
  deriving DecidableEq, Repr

/-- § 312 Abs 1 und 2: Werden die Monate erst ab dem 61. Monat leistungswirksam (§ 313 Abs 2), läuft die Frist bis dahin; sonst
    18 Monate nach dem Ausscheiden, bei einem Pensionsantrag unverzüglich.
    @key 10008147/p312/abs1/satz1
    @key 10008147/p312/abs2 -/
def rueckzahlungsfrist (austritt anfallsalterTag : Datum) (ausgenommen pensionsantrag : Bool) : Rueckzahlungsfrist :=
  if leistungswirksamAb austritt anfallsalterTag ausgenommen = some (einundsechzigsterMonat austritt) then
    if pensionsantrag then .offen else .bisLeistungswirksam (einundsechzigsterMonat austritt)
  else if pensionsantrag then .unverzueglich else .achtzehnMonate (austritt.plusMonate 18)

/-- Befund: In der Regel bleibt für die Rückzahlung Zeit bis zum 61. Monat, sonst 18 Monate, bei Pensionsantrag unverzüglich. -/
theorem asvg_rueckzahlung_erstattung :
    darfZurueckzahlen true true = ja ∧ darfZurueckzahlen true false = nein ∧ darfZurueckzahlen false true = nein ∧
    rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2099, 1, 1⟩ false false = .bisLeistungswirksam ⟨2032, 2, 1⟩ ∧
    rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ false false = .achtzehnMonate ⟨2028, 7, 15⟩ ∧
    rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2099, 1, 1⟩ true false = .achtzehnMonate ⟨2028, 7, 15⟩ ∧
    rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ false true = .unverzueglich ∧
    rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2099, 1, 1⟩ false true = .offen := by decide +kernel

/-- § 314 Abs 1 bis 3: Überweisung für ausgeschiedene Geistliche und Ordensangehörige: nicht beim Ausscheiden durch Tod; bei
    widerruflicher oder befristeter Versorgung erst nach deren Wegfall.
    @key 10008147/p314/abs1
    @key 10008147/p314/abs2
    @key 10008147/p314/abs3 -/
def ueberweisungGeistlicheFaellig (durchTod versorgungLaeuft : Bool) : Wertung :=
  if durchTod || versorgungLaeuft then nein else ja

/-- § 314 Abs 4: Je Monat (ohne versicherungsfreie und anders gedeckte Zeiten, Abs 2) 7 vH der Arbeiter-Berechnungsgrundlage,
    abzüglich für diese Zeit entrichteter Beiträge; nie unter 0. Eingaben in Cent, Ergebnis in Hundertsteln eines Cents.
    @key 10008147/p314/abs4 -/
def ueberweisungGeistlicheBetrag (grundlageArbeiter monate entrichtet : Nat) : Nat :=
  grundlageArbeiter * monate * 7 - entrichtet * 100

/-- § 314 Abs 5: Zu leisten binnen 18 Monaten nach dem Ausscheiden.
    @key 10008147/p314/abs5 -/
def geistlicheZahlungsfrist (ausscheiden : Datum) : Datum := ausscheiden.plusMonate 18

theorem asvg_ueberweisung_geistliche :
    ueberweisungGeistlicheFaellig false false = ja ∧ ueberweisungGeistlicheFaellig true false = nein ∧
    ueberweisungGeistlicheFaellig false true = nein ∧ ueberweisungGeistlicheBetrag 10000 12 0 = 840000 ∧
    ueberweisungGeistlicheBetrag 10000 12 400 = 800000 ∧ ueberweisungGeistlicheBetrag 10000 1 800 = 0 ∧
    geistlicheZahlungsfrist ⟨2027, 1, 31⟩ = ⟨2028, 7, 31⟩ := by decide +kernel

end AustrianLawLean.ASVG.Ueberweisungsbetrag308
