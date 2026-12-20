import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.Grundlagen.Datum

/-! # Abgabenerhebung und Nachweiswege

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BAO § 238 (NOR40246314).

§ 238 Abs 1 Satz 1 (Auszug): „Das Recht eine fällige Abgabe einzuheben und zwangsweise einzubringen, verjährt binnen fünf Jahren nach Ablauf des Kalenderjahres, in welchem die Abgabe fällig geworden ist, keinesfalls jedoch früher als das Recht zur Festsetzung der Abgabe.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* GebG 1957 § 33 (NOR40273691)
* GebG 1957 § 37 (NOR40281471)
* AbgEO § 26 (NOR40246266)
* AbgEO § 51 (NOR40218081)
* DBA-Entlastungsverordnung § 2 (NOR40065885)
* DBA-Entlastungsverordnung § 3 (NOR40065886)
* DBA-Entlastungsverordnung § 4 (NOR40065887)

## Rechtsprechung

VwGH 96/16/0165 (ECLI:AT:VWGH:1999:1996160165.X04) stützt die Untergrenze der Festsetzungsverjährung. VwGH 82/16/0140 (ECLI:AT:VWGH:1984:1982160140.X03) betrifft die Unterbrechung. Ob im Zwischenraum wieder volle fünf Jahre beginnen, bleibt offen.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10003940/p238/abs1/satz2: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs2/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/lita: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/litb: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs3/litc: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs4/satz1: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs4/satz2: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs5: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.
@nicht-modelliert 10003940/p238/abs6: Nur der Jahresvergleich bei festem Jahresende. Hemmungen, Sonderverfahren und die Qualifikation der Handlung sind vorgelagert.

## Befunde

* **Annahme** (`transparent`) — DBA-EntlastungsVO §§ 3–4. Die Substanzprüfung wird je Beteiligtem getrennt übergeben. Ein Nachweis allein ist keine Entlastungsfreigabe.
* **Annahme** (`bescheide`) — AbgEO §§ 26 und 51. Verwendungsbescheid und noch festzusetzender Restbetrag sind getrennt. Gebührenhöhe und vorrangige Kosten müssen bereits geklärt sein.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`konsens`) — BAO § 238 Abs. 1–2. Unterbricht eine Amtshandlung auch während der Verlängerung bis zum Festsetzungsende? Fälligkeit 2024, Handlung 2030, Festsetzungsende 2031 ergeben je nach Lesart 2031 oder 2035. Bei Abweichung bleibt das Ergebnis offen.

## Nicht modelliert

* Unterjährige absolute Verjährungsgrenzen, Hemmungen, mehrstufige Beteiligungsketten und materielle Abkommensberechtigung.
-/
-- Modultabelle: Abgabenerhebung und Nachweiswege | `dokumentiert`, `anmeldungEntbehrlich`, `ohneWeisung`

namespace AustrianLawLean.Bestandgebuehr

/- GebG 10003882 § 33 TP 5 Abs. 5 Z 1 und 3. Nur 2026–2027 vor der Änderung
   nach § 37 Abs. 53 Z 5. Ausgenommen Z 2, Parteienvertreter (Z 4),
   laufende Bestandgeber nach § 3 Abs. 4a (Z 5) und Bestandnehmer (Z 6). Bereits selbst berechnete Gebühr
   durch Bestandgeber. Rechtzeitigkeit separat nach dem tatsächlichen
   Fälligkeitstag geprüft, kein Parteienvertreter. -/
structure Nachweis where
  vermerkAufUrkunde : Bool
  beilage : Bool
  selbstberechnung : Bool
  betrag : Bool
  datum : Bool
  unterschriftBestandgeber : Bool

def dokumentiert (elektronisch : Bool) (n : Nachweis) : Bool :=
  (if elektronisch then n.beilage else n.vermerkAufUrkunde) &&
  n.selbstberechnung && n.betrag && n.datum && n.unterschriftBestandgeber

def anmeldungEntbehrlich (finanzOnline weisung rechtzeitigBezahlt : Bool) :=
  finanzOnline && weisung && rechtzeitigBezahlt

theorem ohneWeisung (f r : Bool) : anmeldungEntbehrlich f false r = false := by
  simp [anmeldungEntbehrlich]
example : dokumentiert true ⟨true,false,true,true,true,true⟩ = false ∧
  dokumentiert false ⟨true,false,true,true,true,true⟩ = true ∧
  anmeldungEntbehrlich true true true = true := by decide
end AustrianLawLean.Bestandgebuehr

namespace AustrianLawLean.Einhebungsvergleich

open AustrianLawLean.BAO.Verjaehrung
/- BAO 10003940 § 238 Abs. 1–2. Transparenter Vergleich zweier Lesarten,
   nur Festsetzungsende am 31.12., ohne § 209a, § 238 Abs. 3–5 oder
   unterjährige Grenzen aus § 209 Abs. 3. Nur wirksame Unterbrechungshandlungen
   nach Eintritt der Fälligkeit. Keine automatische Vollstreckungsfreigabe. -/
def verlaengert (f : Nat) (u : List Nat) (fest : Nat) :=
  einhebungSchritt u (u.length + 1) (max (f+5) fest)

theorem einhebungUntergrenze (f : Nat) (u : List Nat) (fest : Nat) :
    max (f+5) fest ≤ verlaengert f u fest := einhebungSchritt_ge _ _ _

/-- Wortlautfrage — BAO § 238 Abs. 1–2. Unterbricht eine Amtshandlung auch während der Verlängerung
    bis zum Festsetzungsende? Fälligkeit 2024, Handlung 2030, Festsetzungsende 2031 ergeben je
    nach Lesart 2031 oder 2035. Bei Abweichung bleibt das Ergebnis offen.
    @key 10003940/p238/abs1/satz1, 10003940/p238/abs2/satz2 -/
def konsens (f : Nat) (u : List Nat) (fest : Nat) : Option Nat :=
  let v := verlaengert f u fest
  if v = einhebungEnde f u fest then some v else none

/-- VwGH 96/16/0165, ECLI:AT:VWGH:1999:1996160165.X04.
    Die Untergrenze gilt bei jedem gemeinsamen Ergebnis der beiden Lesarten.
    Das entscheidet nicht über Unterbrechungen im Verlängerungszeitraum. -/
theorem konsensNichtVorFestsetzung (f fest ende : Nat) (u : List Nat)
    (h : konsens f u fest = some ende) : fest ≤ ende := by
  simp only [konsens] at h
  split at h
  · have eq := Option.some.inj h
    exact eq ▸ (Nat.le_trans (Nat.le_max_right _ _) (einhebungUntergrenze f u fest))
  · contradiction

/- AbgEO 10003825 § 26 Abs. 5. Festsetzung bestehender Gebühren und
   Auslagen nach vorgelagerter Prüfung der §§ 26 Abs. 1–3 und 6. -/
structure Bescheide where
  verwendungNach51 : Bool
  festsetzungRestCent : Nat
  deriving DecidableEq, Repr

/-- Erlös nach vorrangigen Kosten. Auch bei voller Deckung ergeht
    ein Verwendungsbescheid nach § 51 Abs. 1–2. none = kein Verkauf.

    Annahme — AbgEO §§ 26 und 51. Verwendungsbescheid und noch festzusetzender Restbetrag sind
    getrennt. Gebührenhöhe und vorrangige Kosten müssen bereits geklärt sein. -/
def bescheide (gebuehrenUndAuslagen : Nat) (nettoErloes : Option Nat) : Bescheide :=
  ⟨nettoErloes.isSome,gebuehrenUndAuslagen - nettoErloes.getD 0⟩

example : konsens 2024 [2030] 2031 = none ∧ verlaengert 2024 [2030] 2031 = 2035 ∧
  konsens 2024 [2029,2034] 2028 = some 2039 ∧
  bescheide 1000 none = ⟨false,1000⟩ ∧ bescheide 1000 (some 600) = ⟨true,400⟩ ∧
  bescheide 1000 (some 1000) = ⟨true,0⟩ := by decide
end AustrianLawLean.Einhebungsvergleich

namespace AustrianLawLean.Entlastungsnachweis

/- DBA-EntlastungsVO 20004176 §§ 2–4. Nur Nachweiswege, keine Entscheidung
   über Quellensteuer, Staatsvertrag oder Ausschluss nach § 5. -/
/-- Gesellschaft nur juristische oder im Ausland so behandelte Person.
    Amtlicher Vordruck ausgestellt durch ausländische Steuerverwaltung.
    § 3 verlangt Erklärung über eigene Kräfte und Räume oder Nachweis
    der bewilligten Rückzahlung für Zahlungen desselben Schuldners. -/
inductive Empfaenger where | mensch | gesellschaft deriving DecidableEq, Repr
structure Nachweis where
  amtlichPassenderVordruck : Bool
  schriftlichNameArtHoehe : Bool
  keineWeitergabeKeineInlandsBetriebsstaetteDerEinkuenfte : Bool
  keinWohnsitzAT : Bool
  wohnsitzeUndMittelpunktUndErklaerung : Bool
  gruendungsstaatLeitungsadresse : Bool
  aktivitaetUeberVerwaltung : Bool
  eigeneArbeitskraefte : Bool
  eigeneRaeume : Bool
  erstattungGleicherSchuldnerLetzteDreiJahre : Bool

def dokumentation (art : Empfaenger) (jahresCent : Nat) (n : Nachweis) : Bool :=
  let einfach := jahresCent ≤ 1000000 && n.keinWohnsitzAT && n.schriftlichNameArtHoehe &&
    n.keineWeitergabeKeineInlandsBetriebsstaetteDerEinkuenfte &&
    (if art == .mensch then n.wohnsitzeUndMittelpunktUndErklaerung else n.gruendungsstaatLeitungsadresse)
  (n.amtlichPassenderVordruck || einfach) &&
    (art == .mensch || n.erstattungGleicherSchuldnerLetzteDreiJahre ||
      (n.aktivitaetUeberVerwaltung && n.eigeneArbeitskraefte && n.eigeneRaeume))

/-- Jahressumme pro Gesellschafter und Vergütungsschuldner. Ab § 6 Abs. 1.
    Amtlich bedeutet, dass der passende, vollständig bestätigte Vordruck
    ZS-QU1 oder ZS-QU2 mit Namen und Anschrift in Evidenz vorliegt.
    Die bloße Kenntnis einer Ansässigkeit genügt dafür nicht. -/
structure Anteil where
  jahresCent : Nat
  amtlicheAnsaessigkeitsbescheinigung : Bool
  nameAnschriftInEvidenz : Bool
  anderweitigGlaubhaft : Bool

/-- Annahme — DBA-EntlastungsVO §§ 3–4. Die Substanzprüfung wird je Beteiligtem getrennt übergeben. Ein Nachweis allein ist keine Entlastungsfreigabe. -/
def anteilsnachweise (firmaAdresse : Bool) (ps : List Anteil) :=
  firmaAdresse && !ps.isEmpty && ps.all fun a =>
    a.amtlicheAnsaessigkeitsbescheinigung ||
      (a.jahresCent ≤ 1000000 && (a.nameAnschriftInEvidenz || a.anderweitigGlaubhaft))

/-- Zusätzlicher Prüfschritt bei juristischen Gesellschaftern. Ohne Klärung
    der Anwendbarkeit von § 3 bleibt die Beurteilung offen. -/
inductive Substanz where
  | nichtEinschlaegig | belegt | fehlt | offen
  deriving DecidableEq, Repr

def transparent (firmaAdresse : Bool) (ps : List (Anteil × Substanz)) : Option Bool :=
  if !anteilsnachweise firmaAdresse (ps.map Prod.fst) || ps.any (·.2 == .fehlt) then some false
  else if ps.any (·.2 == .offen) then none else some true

example : transparent true [(⟨1000001,true,false,false⟩,.offen)] = none ∧
  transparent true [(⟨1000001,true,false,false⟩,.fehlt)] = some false := by decide

theorem ohneFirma (ps : List Anteil) : anteilsnachweise false ps = false := by simp [anteilsnachweise]
theorem amtlich (cent : Nat) : anteilsnachweise true [⟨cent,true,false,false⟩] = true := by
  simp [anteilsnachweise]

example : anteilsnachweise true [⟨1000000,true,false,false⟩] = true ∧
  anteilsnachweise true [⟨1000001,true,false,false⟩] = true ∧
  anteilsnachweise true [⟨1000000,false,false,false⟩] = false ∧
  anteilsnachweise true [⟨1000000,true,false,false⟩,⟨1000001,false,false,true⟩] = false ∧
  anteilsnachweise true [⟨1000000,false,true,false⟩] = true ∧
  anteilsnachweise true [⟨1000001,false,true,false⟩] = false := by decide

private def n : Nachweis := ⟨false,true,true,true,true,true,true,true,false,false⟩
example : dokumentation .mensch 1000000 n = true ∧ dokumentation .mensch 1000001 n = false ∧
  dokumentation .gesellschaft 1000000 n = false ∧
  dokumentation .gesellschaft 1000000 { n with erstattungGleicherSchuldnerLetzteDreiJahre := true } = true := by decide
end AustrianLawLean.Entlastungsnachweis
