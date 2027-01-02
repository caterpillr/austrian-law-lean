import AustrianLawLean.Grundlagen.Wertung

/-!
# Handelspackung, Freistellung vom Apothekenvorbehalt und Regeln des Versands (§§ 59 Abs 5 und 6, 59a Abs 3, 5, 5a, 6, 61 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 59 (`NOR40256829`), § 59a (`NOR40256830`), § 61 (`NOR40256831`), § 60 (`NOR40215328`).

* **§ 59 Abs 5:** Arzneispezialitäten mit ausschließlich Wirkstoffen einer Verordnung nach Abs 3 dürfen wie diese abgegeben werden, „es sei denn, das Bundesamt … bestimmt durch Bescheid, daß
  diese … im Kleinverkauf den Apotheken vorbehalten ist“; Abs 6: Ausnahme durch Bescheid auf Antrag des Zulassungsinhabers, Widerruf, wenn die Voraussetzungen nicht gegeben sind.
* **§ 59a Abs 3:** Angaben auf der Webseite; Abs 5: nur übliche Bedarfsmenge, qualitätssichernd, „nachweislich der Person auszufolgen“, die mitgeteilt wurde; Abs 5a: Hinterlegung nur in unmittelbar
  angeschlossenen Räumen oder Behältnissen; Abs 6: Beratung auch über Wechselwirkungen.
* **§ 61:** Abgabe nur in vorgesehenen Handelspackungen; Ausnahmen Z 1 bis 5.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 59a und 61: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **„besondere Anordnung“:** Die Ausnahme des § 61 Abs 1 Z 1 setzt eine Anordnung eines Arztes, Zahnarztes oder Tierarztes voraus; Z 4 eine Anordnung eines Arztes oder einen Auftrag des Patienten.

## Nicht modelliert

* @nicht-modelliert p59a/abs6/satz2: Verordnungsermächtigung zur Einbeziehung in die e-Medikation.
* @nicht-modelliert p60: Einrichtung, Zusammensetzung, Bestellung und Arbeit der Abgrenzungskommission, die nur berät; ohne Rechtsfolge für eine Abgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59 Abs 5 und 6, 59a Abs 3–6, 61 AMG: Handelspackung, Versandpflichten, Freistellung | `amg_handelspackung_ausnahmen`, `amg_versand_ausfolgung`

namespace AustrianLawLean.AMG.Handelspackung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 59 Abs 5 und 6: Ist die Arzneispezialität wie die Arzneimittel der Verordnung nach Abs 3 für Drogisten freigegeben? `nurFreigestellteWirkstoffe`: ausschließlich solche Wirkstoffe;
    `vorbehaltsBescheid`: Bescheid nach Abs 5; `ausnahmeBescheid`: Ausnahme nach Abs 6 (nicht widerrufen).
    * @key p59/abs5 -/
def drogistenfreigabe (nurFreigestellteWirkstoffe vorbehaltsBescheid ausnahmeBescheid : Bool) : Bool :=
  if nurFreigestellteWirkstoffe then !vorbehaltsBescheid else ausnahmeBescheid

/-- Stand des Ausnahmebescheids nach § 59 Abs 6. -/
inductive Ausnahmestand where
  /-- Die Ausnahme kann gewährt werden (Ermessen). -/
  | gewaehrbar
  /-- Ein erteilter Bescheid ist zu widerrufen. -/
  | zuWiderrufen
  /-- Die Voraussetzungen fehlen. -/
  | nichtGewaehrbar
  | offen
  deriving DecidableEq, Repr

/-- § 59 Abs 6: Antrag des Zulassungsinhabers; `gefaehrdungBesorgen`: Gefährdung auf Grund der Zusammensetzung oder Indikation zu besorgen; `nachtraeglichBekannt`: nachträglich bekannt, dass die
    Voraussetzungen fehlen.
    * @key p59/abs6/satz1
    * @key p59/abs6/satz2 -/
def ausnahmeStand (antragInhaber : Bool) (gefaehrdungBesorgen : Wertung) (nachtraeglichBekannt : Bool) : Ausnahmestand :=
  if nachtraeglichBekannt then .zuWiderrufen
  else if !antragInhaber then .nichtGewaehrbar
  else match gefaehrdungBesorgen with
    | .nein => .gewaehrbar
    | .ja => .nichtGewaehrbar
    | .offen => .offen

/-- Die Angaben auf der Webseite der Versandapotheke. -/
structure Webseite where
  /-- Adresse und Kontaktdaten des Bundesamts. -/
  bundesamt : Bool
  /-- Das EU-Logo auf jeder Angebotsseite, mit Verbindung zur Liste der Apotheken. -/
  logo : Bool
  /-- Verbindung zum Internetportal des Bundesamts. -/
  portal : Bool

/-- § 59a Abs 3: Erfüllt die Webseite die Mindestanforderungen?
    * @key p59a/abs3/satz1
    * @key p59a/abs3/z1
    * @key p59a/abs3/z2
    * @key p59a/abs3/z3 -/
def webseiteGenuegt (w : Webseite) : Bool := w.bundesamt && w.logo && w.portal

/-- Wie die Ware beim Versand abgegeben wird. -/
inductive Auslieferung where
  /-- Zustellung an die mitgeteilte Person, nachweislich. -/
  | anMitgeteiltePerson
  /-- Hinterlegung in unmittelbar angeschlossenen Räumen oder Behältnissen der Apotheke. -/
  | hinterlegungAngeschlossen
  /-- Hinterlegung anderswo. -/
  | hinterlegungAnderswo
  /-- An eine andere Person. -/
  | anDritte
  deriving DecidableEq, Repr

/-- Ein Fehler beim Versand. -/
inductive Versandfehler where
  | mengeUeberBedarf
  | qualitaetBeeintraechtigt
  | nichtNachweislichAusgefolgt
  | hinterlegungNichtAngeschlossen
  | ohneBeratung
  | eMedikationNichtGenutzt
  deriving DecidableEq, Repr

/-- § 59a Abs 5, 5a und 6 Satz 1: Welche Pflichten sind verletzt? `uebersteigtBedarf`: mehr als der übliche persönliche Bedarf; `qualitaetGewahrt`: Verpackung, Transport, Lieferung und Hinterlegung
    beeinträchtigen Qualität und Wirksamkeit nicht; `beratung`: Beratung beim Bestellen, auch über Wechselwirkungen; `eMedikationVerfuegbar` und `genutzt`.
    * @key p59a/abs5/satz1
    * @key p59a/abs5/z1
    * @key p59a/abs5/z2
    * @key p59a/abs5a
    * @key p59a/abs6/satz1 -/
def versandfehler (uebersteigtBedarf qualitaetGewahrt : Bool) (a : Auslieferung) (beratung eMedikationVerfuegbar eMedikationGenutzt : Bool) : List Versandfehler :=
  (if uebersteigtBedarf then [.mengeUeberBedarf] else []) ++ (if !qualitaetGewahrt then [.qualitaetBeeintraechtigt] else []) ++
  (if a = .anDritte then [.nichtNachweislichAusgefolgt] else []) ++ (if a = .hinterlegungAnderswo then [.hinterlegungNichtAngeschlossen] else []) ++
  (if !beratung then [.ohneBeratung] else []) ++ (if eMedikationVerfuegbar && !eMedikationGenutzt then [.eMedikationNichtGenutzt] else [])

/-- Wie die Abgabe außerhalb der Handelspackung begründet wird. -/
inductive Anlass where
  /-- Besondere Anordnung durch Arzt, Zahnarzt oder Tierarzt (Z 1). -/
  | aerztlicheAnordnung
  /-- Anstaltsapotheke für die eigene Krankenanstalt (Z 2). -/
  | anstaltsapothekeEigeneAnstalt
  /-- Medizinische Gase (Z 3). -/
  | medizinischesGas
  /-- Neuverblisterung in der Apotheke auf Anordnung eines Arztes oder Auftrag des Patienten (Z 4). -/
  | neuverblisterung (anordnungOderAuftrag : Bool)
  /-- Abgabe durch Einrichtungen nach § 15 SMG (Z 5). -/
  | suchthilfe
  /-- Ohne eine dieser Ausnahmen. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 61 Abs 1: Darf die Arzneispezialität außerhalb der vorgesehenen Handelspackung abgegeben werden? Nur die Ausnahmen Z 1 bis 5 befreien. -/
def ausnahmeGreift : Anlass → Bool
  | .aerztlicheAnordnung | .anstaltsapothekeEigeneAnstalt | .medizinischesGas | .suchthilfe => true
  | .neuverblisterung a => a
  | .keiner => false

/-- Ergebnis der Abgabe außerhalb der Handelspackung. -/
inductive Packungsergebnis where
  | zulaessig
  /-- Keine Ausnahme: nur in der Handelspackung. -/
  | nurHandelspackung
  /-- Art und Menge sind nicht jederzeit feststellbar (Abs 2). -/
  | dokumentationFehlt
  /-- Das Begleitpapier für das Gas fehlt oder ist unvollständig (Abs 3). -/
  | begleitpapierFehlt
  deriving DecidableEq, Repr

/-- § 61 Abs 1 bis 3: `artMengeFeststellbar` zählt bei der ärztlichen Anordnung, `kennzeichnung` und `gebrauchsinformation` im Begleitpapier beim Gas.
    * @key p61/abs1/satz1
    * @key p61/abs1/satz2
    * @key p61/abs1/z1
    * @key p61/abs1/z2
    * @key p61/abs1/z3
    * @key p61/abs1/z4
    * @key p61/abs1/z5
    * @key p61/abs2
    * @key p61/abs3 -/
def ausserhalbHandelspackung (anlass : Anlass) (artMengeFeststellbar kennzeichnung gebrauchsinformation : Bool) : Packungsergebnis :=
  if !ausnahmeGreift anlass then .nurHandelspackung
  else if anlass = .aerztlicheAnordnung && !artMengeFeststellbar then .dokumentationFehlt
  else if anlass = .medizinischesGas && !(kennzeichnung && gebrauchsinformation) then .begleitpapierFehlt
  else .zulaessig

/-- Nur die genannten Anlässe erlauben die Abgabe außerhalb der Handelspackung; auf ärztliche Anordnung muss feststellbar sein, was abgegeben wurde, beim Gas gehört ein vollständiges
    Begleitpapier dazu. -/
theorem amg_handelspackung_ausnahmen :
    ausserhalbHandelspackung .keiner true true true = .nurHandelspackung ∧ ausserhalbHandelspackung .aerztlicheAnordnung true false false = .zulaessig ∧
    ausserhalbHandelspackung .aerztlicheAnordnung false true true = .dokumentationFehlt ∧ ausserhalbHandelspackung .anstaltsapothekeEigeneAnstalt false false false = .zulaessig ∧
    ausserhalbHandelspackung .medizinischesGas false true true = .zulaessig ∧ ausserhalbHandelspackung .medizinischesGas true false true = .begleitpapierFehlt ∧
    ausserhalbHandelspackung .medizinischesGas true true false = .begleitpapierFehlt ∧ ausserhalbHandelspackung (.neuverblisterung true) false false false = .zulaessig ∧
    ausserhalbHandelspackung (.neuverblisterung false) true true true = .nurHandelspackung ∧ ausserhalbHandelspackung .suchthilfe false false false = .zulaessig := by
  decide

/-- Beim Versand gelten Bedarfsmenge, Qualität, Ausfolgung an die mitgeteilte Person, Hinterlegung nur an der Apotheke, Beratung und e-Medikation; die Webseite braucht alle drei Angaben. -/
theorem amg_versand_ausfolgung :
    versandfehler false true .anMitgeteiltePerson true true true = [] ∧ versandfehler false true .hinterlegungAngeschlossen true false false = [] ∧
    versandfehler true false .anDritte false true false =
      [.mengeUeberBedarf, .qualitaetBeeintraechtigt, .nichtNachweislichAusgefolgt, .ohneBeratung, .eMedikationNichtGenutzt] ∧
    versandfehler false true .hinterlegungAnderswo true false true = [.hinterlegungNichtAngeschlossen] ∧
    webseiteGenuegt ⟨true, true, true⟩ = true ∧ webseiteGenuegt ⟨false, true, true⟩ = false ∧ webseiteGenuegt ⟨true, false, true⟩ = false ∧
    webseiteGenuegt ⟨true, true, false⟩ = false := by
  decide

/-- Die Freigabe: mit nur freigestellten Wirkstoffen außer bei Vorbehaltsbescheid, sonst nur durch Ausnahmebescheid; die Ausnahme ist nur ohne Gefährdung gewährbar und wird widerrufen, wenn die
    Voraussetzungen fehlten. -/
theorem amg_drogistenfreigabe :
    drogistenfreigabe true false false = true ∧ drogistenfreigabe true true true = false ∧ drogistenfreigabe false false false = false ∧ drogistenfreigabe false false true = true ∧
    ausnahmeStand true .nein false = .gewaehrbar ∧ ausnahmeStand true .ja false = .nichtGewaehrbar ∧ ausnahmeStand true .offen false = .offen ∧
    ausnahmeStand false .nein false = .nichtGewaehrbar ∧ ausnahmeStand true .nein true = .zuWiderrufen := by
  decide

end AustrianLawLean.AMG.Handelspackung
