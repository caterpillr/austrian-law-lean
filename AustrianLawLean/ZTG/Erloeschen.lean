import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Erlöschen, Aberkennung und Ruhen der Befugnis (§ 16 ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 17. Dezember 2026, CC BY 4.0. Dokumentnummern: § 16 (`NOR40213942`). In Kraft seit 1. Juli 2019 (§ 115 Abs 1).

Zitate (wörtlich, Auszug):
* **§ 16 Abs 1 ZTG** (Auszug): „Die Befugnis erlischt: 1. durch den dem Bundesminister für Digitalisierung und Wirtschaftsstandort
  bekanntgegebenen Verzicht oder […] 3. durch den Verlust der vollen Handlungsfähigkeit oder 4. durch die Eröffnung des Konkurses
  über das Vermögen des Ziviltechnikers, sofern nicht innerhalb eines Jahres ein Sanierungsplan oder ein Zahlungsplan bestätigt
  wurde, oder 5. wenn ein Insolvenzverfahren mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben wurde oder 6. durch
  die rechtskräftig verhängte Disziplinarstrafe des Verlustes der Befugnis oder 7. durch den Tod des Ziviltechnikers.“
* **§ 16 Abs 7 ZTG:** „Während des Ruhens der Befugnis sind Ziviltechniker nicht berechtigt: 1. öffentliche Urkunden gemäß § 3
  Abs. 3 zu errichten oder 2. Ziviltechnikerleistungen gemäß § 3 Abs. 1 und 2 zu erbringen oder anzubieten.“
* **§ 16 Abs 8 ZTG:** „Unbeschadet des Abs. 7 ist die Teilnahme an einem Architekturwettbewerb (Auslobungsverfahren) auch mit
  ruhender Befugnis zulässig.“
* **§ 16 Abs 10 ZTG:** „Der Verzicht auf die Befugnis wird mit dem vom Ziviltechniker in der Verzichtserklärung angegebenen Datum,
  frühestens jedoch mit dem Datum des Einlangens der Verzichtserklärung beim Bundesminister für Digitalisierung und
  Wirtschaftsstandort wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das ZTG 2019 gilt seit 1. Juli 2019 (§ 115 Abs 1). § 16 lautet in den RIS-Fassungen vom 1. Juli 2019, vom 27. Juli 2021 und in der
geltenden gleich. Die datierten Funktionen (`…Am`) geben für Ereignisse vor dem 1. Juli 2019 `none`; die Regeln ohne Datum beschreiben
den Text. Am 1. Juli 2019 anhängige Verfahren nach dem ZTG 1993 werden nach diesem fortgeführt (§ 117 Abs 11); `abzuerkennenAm`
fragt deshalb nach dem Beginn des Verfahrens.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 auf der RIS-Website: VwGH zu „ZTG 2019“, „ZTG 2019 § 12“ und „ZTG 1993“, VfGH und Justiz zu „ZTG 2019“: je
0 Treffer. VwGH zu „ZTKG“ (Vorgängergesetz, Disziplinarrecht): 39 Treffer; in den zehn neuesten Entscheidungstexten (2003 bis 2010)
kommt die Verjährung nicht vor. Die übrigen 29 sind nicht gelesen. Die Modelle folgen dem Wortlaut.

## Befunde

* **Verzicht nicht rückwirkend (`verzicht_nie_vor_einlangen`):** Wirksam wird der Verzicht am späteren der beiden Tage.
* **Konkurs erst nach einem Jahr (`konkurs_im_ersten_jahr_offen`, `konkurs_plan_rettet`):** Solange das Jahr läuft und kein Plan
  bestätigt ist, lässt das Modell das Erlöschen offen; ein innerhalb des Jahres bestätigter Plan verhindert es, ein später
  bestätigter nicht.
* **Ruhen erlaubt Wettbewerbe:** Mit ruhender Befugnis ist die Teilnahme an einem Architekturwettbewerb
  zulässig, Leistungen und Urkunden nicht.

**Annahmen (Lesarten):** (1) Die Jahresfrist des Abs 1 Z 4 läuft ab der Konkurseröffnung; der Jahrestag gehört noch dazu. (2) Das
Erlöschen nach Z 4 tritt erst mit Ablauf der Jahresfrist ein („sofern nicht innerhalb eines Jahres“); der Wortlaut sagt nicht,
ob es rückwirkt, daher `offen` während des Laufs. (3) Die Nachsicht („es sei denn, dass diese Rechtsfolge nachgesehen wurde“)
steht nach der letzten Fallgruppe der Z 2; ob sie auch die übrigen erfasst, ist offen. (4) Ob ein Erfordernis bei der Verleihung fehlte (Abs 2 Z 1) und ob
die Ausübung Mängel zeigt (Z 2), ist eine Eingabe.

**COVID-19 (§ 119):** § 119 ermächtigte für die Jahre 2020 bis 2022 dazu, durch Verordnung Fristen zu hemmen. Ob eine Verordnung
erging, ist nicht geprüft; die Antworten dieses Moduls nehmen für diesen Zeitraum an, dass keine die Frist gehemmt hat (die
Unterbrechung des Frühjahrs 2020 bei § 94 Abs 4 steht in `Disziplinar` gesondert).

## Nicht modelliert

* § 16 Abs 3 bis 5 (Feststellungsbescheid, Kenntnisbringung, Verlautbarung) und § 17 (Mitteilung der Strafgerichte).
* § 86 Abs 4 (mit Ruhen oder Erlöschen enden die Kammerfunktionen).
* § 16 Abs 9 (Wiederaufnahme vorher schriftlich anzeigen): die Anzeige steht in `Ausuebung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 ZTG 2019 (Erlöschen, Aberkennung, Ruhen, Verzicht) | `verzicht_nie_vor_einlangen`, `konkurs_im_ersten_jahr_offen`, `konkurs_plan_rettet`, `aberkennung_gdw`

namespace AustrianLawLean.ZTG.Erloeschen

open Grundlagen
open Grundlagen.Wertung

/-- § 115 Abs 1: Das ZTG 2019 gilt ab dem 1. Juli 2019. -/
def giltAm (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2019, 7, 1⟩

/-! ## Verzicht (§ 16 Abs 1 Z 1, Abs 10) -/

/-- § 16 Abs 10: Wirksamkeit am angegebenen Datum, frühestens am Tag des Einlangens. Ohne angegebenes Datum spricht der
    Text nicht (`none`). -/
def verzichtWirksam (angegeben : Option Datum) (einlangen : Datum) : Option Datum :=
  angegeben.map (fun a => if Datum.lt a einlangen then einlangen else a)

/-- Nie vor dem Einlangen. -/
theorem verzicht_nie_vor_einlangen (a e : Datum) :
    ∀ w, verzichtWirksam (some a) e = some w → Datum.lt w e = false := by
  intro w h
  by_cases hl : Datum.lt a e = true
  · simp [verzichtWirksam, hl] at h
    subst h
    exact Datum.lt_eq_false_of_le _ _ (by simp [Datum.le])
  · simp [verzichtWirksam, hl] at h
    subst h
    simpa using hl

example : Datum.lt ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = false :=
  verzicht_nie_vor_einlangen ⟨2026, 1, 1⟩ ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ (by decide)

/-- Rückdatiert: Einlangen zählt; vordatiert: das angegebene Datum; ohne Datum keine Aussage. -/
theorem verzicht_beispiele_zt :
    verzichtWirksam (some ⟨2026, 1, 1⟩) ⟨2026, 5, 4⟩ = some ⟨2026, 5, 4⟩ ∧
    verzichtWirksam (some ⟨2026, 7, 1⟩) ⟨2026, 5, 4⟩ = some ⟨2026, 7, 1⟩ ∧
    verzichtWirksam none ⟨2026, 5, 4⟩ = none := by decide

/-! ## Erlöschen durch Verurteilung (Z 2) -/

/-- Die Fallgruppen des § 16 Abs 1 Z 2. -/
inductive Verurteilung where
  /-- Eine mit Bereicherungsvorsatz begangene gerichtlich strafbare Handlung. -/
  | bereicherungsvorsatz
  /-- Betrügerische Krida, Schädigung fremder Gläubiger, Begünstigung eines Gläubigers, grob fahrlässige Beeinträchtigung
      von Gläubigerinteressen. -/
  | glaeubigerdelikt
  /-- Strafbare Handlung gegen die Zuverlässigkeit von Urkunden und Beweiszeichen. -/
  | urkundendelikt
  /-- Sonstige gerichtlich strafbare Handlung(en): `vorsatz` und die verhängte Freiheitsstrafe in Monaten (0: keine). -/
  | sonstige (vorsatz : Bool) (freiheitsstrafeMonate : Nat)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Z 2 ohne die Nachsicht: Fällt die rechtskräftige Verurteilung unter eine Fallgruppe? ‚Mehr als einjährig‘ heißt
    mehr als zwölf Monate. -/
def Verurteilung.erfasst : Verurteilung → Bool
  | .bereicherungsvorsatz => true
  | .glaeubigerdelikt => true
  | .urkundendelikt => true
  | .sonstige vorsatz monate => vorsatz && decide (12 < monate)

/-- § 16 Abs 1 Z 2: Erlischt die Befugnis durch die rechtskräftige Verurteilung? Bei Nachsicht der Rechtsfolge steht für die
    letzte Fallgruppe `nein`, für die übrigen `offen` (Annahme 3). -/
def erlischtDurchVerurteilung (v : Verurteilung) (nachgesehen : Bool) : Wertung :=
  if v.erfasst then
    if nachgesehen then
      match v with
      | .sonstige _ _ => .nein
      | _ => .offen
    else .ja
  else .nein

/-- Die Grenze der Freiheitsstrafe: genau zwölf Monate genügen nicht, dreizehn schon; Fahrlässigkeit nie. -/
theorem freiheitsstrafe_grenze :
    erlischtDurchVerurteilung (.sonstige true 12) false = .nein ∧ erlischtDurchVerurteilung (.sonstige true 13) false = .ja ∧
    erlischtDurchVerurteilung (.sonstige false 36) false = .nein := by decide

/-- Die drei ersten Fallgruppen brauchen keine Mindeststrafe; die Nachsicht wirkt auf die letzte sicher. -/
theorem verurteilung_nachsicht :
    erlischtDurchVerurteilung .bereicherungsvorsatz false = .ja ∧ erlischtDurchVerurteilung .urkundendelikt false = .ja ∧
    erlischtDurchVerurteilung .glaeubigerdelikt true = .offen ∧
    erlischtDurchVerurteilung (.sonstige true 24) true = .nein := by decide

/-! ## Konkurs (Z 4 und 5) -/

/-- § 16 Abs 1 Z 4: Konkurseröffnung am Tag `eroeffnet`; `planBestaetigt`: Tag der Bestätigung eines Sanierungs- oder
    Zahlungsplans, falls es eine gibt. Ist die Befugnis am Tag `heute` erloschen? Bei Eröffnung vor dem 1. Juli 2019 `offen`
    (altes Recht, § 117 Abs 11). Welcher Tag als Bestätigung zählt (Beschluss oder Rechtskraft), sagt die Eingabe. Fällt der
    Jahrestag auf einen freien Tag und wird am nächsten Werktag bestätigt, ist offen, ob das noch innerhalb des Jahres liegt. -/
def erlischtDurchKonkurs (eroeffnet : Datum) (planBestaetigt : Option Datum) (heute : Datum) : Wertung :=
  let jahrestag := Datum.plusJahre eroeffnet 1
  if Datum.lt eroeffnet ⟨2019, 7, 1⟩ then .offen else
  match planBestaetigt with
  | some p =>
      match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung jahrestag p with
      | .ja => .nein
      | .offen => .offen
      | .nein => if Datum.lt jahrestag heute then .ja else .offen
  | none => if Datum.lt jahrestag heute then .ja else .offen

/-- Bis einschließlich Jahrestag ohne Plan offen, ab dem Tag danach erloschen. -/
theorem konkurs_im_ersten_jahr_offen :
    erlischtDurchKonkurs ⟨2025, 3, 10⟩ none ⟨2026, 3, 10⟩ = .offen ∧
    erlischtDurchKonkurs ⟨2025, 3, 10⟩ none ⟨2026, 3, 11⟩ = .ja ∧
    erlischtDurchKonkurs ⟨2019, 6, 30⟩ none ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- Ein bis zum Jahrestag bestätigter Plan verhindert das Erlöschen, ein später bestätigter nicht. -/
theorem konkurs_plan_rettet :
    erlischtDurchKonkurs ⟨2025, 3, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2027, 1, 1⟩ = .nein ∧
    erlischtDurchKonkurs ⟨2025, 3, 10⟩ (some ⟨2026, 3, 11⟩) ⟨2027, 1, 1⟩ = .ja ∧
    erlischtDurchKonkurs ⟨2025, 3, 10⟩ (some ⟨2025, 9, 1⟩) ⟨2025, 10, 1⟩ = .nein := by decide +kernel

/-! ## Die übrigen Fälle -/

/-- Die Gründe des § 16 Abs 1 mit ihren Tatsachen. -/
inductive Grund where
  /-- Z 1, Abs 10: wirksamer Verzicht (Wirksamkeit: `verzichtWirksam`). -/
  | verzicht
  /-- Z 2. -/
  | verurteilung (v : Verurteilung) (nachgesehen : Bool)
  /-- Z 3. -/
  | handlungsunfaehigkeit
  /-- Z 4. -/
  | konkurs (eroeffnet : Datum) (planBestaetigt : Option Datum) (heute : Datum)
  /-- Z 5: nicht eröffnet oder aufgehoben mangels kostendeckenden Vermögens. -/
  | mangelsVermoegen
  /-- Z 6: rechtskräftig verhängte Disziplinarstrafe des Verlustes. -/
  | disziplinarverlust
  /-- Z 7. -/
  | tod
  deriving Repr

/-- § 16 Abs 1: Erlischt die Befugnis aus diesem Grund? -/
def erlischt : Grund → Wertung
  | .verzicht => .ja
  | .verurteilung v n => erlischtDurchVerurteilung v n
  | .handlungsunfaehigkeit => .ja
  | .konkurs e p h => erlischtDurchKonkurs e p h
  | .mangelsVermoegen => .ja
  | .disziplinarverlust => .ja
  | .tod => .ja

/-- Außer Verurteilung und Konkurs stehen alle Gründe fest. -/
theorem uebrige_gruende_ja :
    erlischt .verzicht = .ja ∧ erlischt .handlungsunfaehigkeit = .ja ∧ erlischt .mangelsVermoegen = .ja ∧
    erlischt .disziplinarverlust = .ja ∧ erlischt .tod = .ja := by decide

/-! ## Aberkennung (Abs 2) -/

/-- § 16 Abs 2: Die drei Fälle, in denen die Befugnis abzuerkennen ist. -/
structure Aberkennungslage where
  /-- Z 1: nachträglich festgestellt, dass bei der Verleihung ein Erfordernis nach § 4 fehlte. -/
  erfordernisFehlteBeiVerleihung : Bool
  /-- Z 2: Mängel bei der Ausübung, aus denen das Fehlen der fachlichen Eignung hervorgeht. -/
  eignungsmaengel : Bool
  /-- Z 3: Die Genehmigung der über ein Jahr dauernden Stellvertretung wurde nicht eingeholt. -/
  genehmigungUnterlassen : Bool
  /-- Z 3: Antrag der zuständigen Länderkammer. -/
  antragLaenderkammer : Bool
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Ist die Befugnis abzuerkennen? Z 3 nur auf Antrag der Länderkammer (auch § 21 Abs 4 Satz 3). -/
def abzuerkennen (l : Aberkennungslage) : Bool :=
  l.erfordernisFehlteBeiVerleihung || l.eignungsmaengel || (l.genehmigungUnterlassen && l.antragLaenderkammer)

/-- Die vollständige Liste. -/
theorem aberkennung_gdw (l : Aberkennungslage) :
    abzuerkennen l = true ↔
      l.erfordernisFehlteBeiVerleihung = true ∨ l.eignungsmaengel = true ∨
        (l.genehmigungUnterlassen = true ∧ l.antragLaenderkammer = true) := by
  simp [abzuerkennen, Bool.or_eq_true, Bool.and_eq_true, or_assoc]

example : abzuerkennen ⟨false, false, true, false⟩ = false ∧ abzuerkennen ⟨false, false, true, true⟩ = true ∧
    abzuerkennen ⟨true, false, false, false⟩ = true ∧ abzuerkennen ⟨false, true, false, false⟩ = true := by decide
example : abzuerkennen ⟨false, true, false, false⟩ = true := (aberkennung_gdw _).2 (Or.inr (Or.inl rfl))

/-! ## Ruhen (Abs 7 und 8) -/

/-- Eine Tätigkeit bei ruhender Befugnis. -/
inductive Taetigkeit where
  /-- Abs 7 Z 1: öffentliche Urkunden nach § 3 Abs 3. -/
  | urkunde
  /-- Abs 7 Z 2: Ziviltechnikerleistung erbringen oder anbieten. -/
  | leistung
  /-- Abs 8: Teilnahme an einem Architekturwettbewerb (Auslobungsverfahren). -/
  | wettbewerb
  deriving DecidableEq, Repr

/-- § 16 Abs 7 und 8: Ist die Tätigkeit während des Ruhens zulässig? Sonstige Tätigkeiten nennt das Gesetz nicht. -/
def imRuhenZulaessig : Taetigkeit → Bool
  | .urkunde => false
  | .leistung => false
  | .wettbewerb => true

/-- Ausgewiesen (entfaltet die Definition): Nur der Wettbewerb. -/
theorem ruhen_wettbewerb (t : Taetigkeit) : imRuhenZulaessig t = true ↔ t = .wettbewerb := by
  cases t <;> simp [imRuhenZulaessig]

example : imRuhenZulaessig .wettbewerb = true := (ruhen_wettbewerb _).2 rfl

/-! ## Datiert -/

/-- § 16 Abs 1 für ein Ereignis am `tag` (Einlangen, Rechtskraft, Eröffnung, Tod). -/
def erlischtAm (tag : Datum) (g : Grund) : Option Wertung := if giltAm tag then some (erlischt g) else none

/-- § 16 Abs 2 in einem am `verfahrensbeginn` eingeleiteten Aberkennungsverfahren; am 1. Juli 2019 anhängige Verfahren laufen nach
    dem ZTG 1993 weiter (§ 117 Abs 11): `none`. -/
def abzuerkennenAm (verfahrensbeginn : Datum) (l : Aberkennungslage) : Option Bool :=
  if giltAm verfahrensbeginn then some (abzuerkennen l) else none

/-- § 16 Abs 7 und 8 am Tag `tag`. -/
def imRuhenZulaessigAm (tag : Datum) (t : Taetigkeit) : Option Bool :=
  if giltAm tag then some (imRuhenZulaessig t) else none

/-- Der Tag vor dem Inkrafttreten und der erste Tag. -/
example : erlischtAm ⟨2019, 6, 30⟩ .tod = none ∧ erlischtAm ⟨2019, 7, 1⟩ .tod = some .ja ∧
    abzuerkennenAm ⟨2019, 6, 30⟩ ⟨true, false, false, false⟩ = none ∧
    abzuerkennenAm ⟨2019, 7, 1⟩ ⟨true, false, false, false⟩ = some true ∧
    imRuhenZulaessigAm ⟨2019, 6, 30⟩ .wettbewerb = none ∧ imRuhenZulaessigAm ⟨2019, 7, 1⟩ .wettbewerb = some true := by
  decide

end AustrianLawLean.ZTG.Erloeschen
