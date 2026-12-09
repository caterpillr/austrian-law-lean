import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Anwendung
import AustrianLawLean.EAVG.Vorlage
import AustrianLawLean.EAVG.Anzeige

/-!
# Energieausweis: Verwaltungsstrafen (§ 9 EAVG 2012)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012): § 9
(`NOR40278046`, in Kraft ab 1. Juli 2026; abgelöste Stammfassung `NOR40138538`). Eine kundgemachte spätere Fassung gibt es
nicht; beide Fassungen sind modelliert (`Uebergang.Fassung`, § 10a Abs 1 und 2).

Zitate:
* **§ 9 Abs 1 EAVG (Fassung 2026):** „Ein Verkäufer, Bestandgeber oder Immobilienmakler, der es entgegen § 3 unterlässt, in
  der Verkaufs- oder In-Bestand-Gabe-Anzeige den Heizwärmebedarf und den Endenergiebedarf des Gebäudes oder des
  Nutzungsobjekts einschließlich der Gesamtenergieeffizienzklasse anzugeben, begeht, sofern die Tat nicht nach anderen
  Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist mit einer Geldstrafe
  bis zu 1 450 Euro zu bestrafen. Der Verstoß eines Immobilienmaklers gegen § 3 ist entschuldigt, wenn er seinen Auftraggeber
  über die Informationspflicht nach dieser Bestimmung aufgeklärt und ihn zur Bekanntgabe der beiden Werte beziehungsweise
  zur Einholung eines Energieausweises aufgefordert hat, der Auftraggeber dieser Aufforderung jedoch nicht nachgekommen
  ist.“
* **§ 9 Abs 2 EAVG (Fassung 2026):** „Ein Verkäufer oder Bestandgeber, der es entgegen § 4 unterlässt, 1. dem Käufer oder
  Bestandnehmer rechtzeitig einen höchstens zehn Jahre alten Energieausweis vorzulegen oder 2. dem Käufer oder Bestandnehmer
  nach Vertragsabschluss einen Energieausweis auszuhändigen, begeht, sofern die Tat nicht nach anderen
  Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist mit einer Geldstrafe
  bis zu 1 450 Euro zu bestrafen.“
* **§ 9 Abs 1 EAVG (Stammfassung, abgelöst), erster Satz:** „[…] begeht, sofern die Tat nicht den Tatbestand einer gerichtlich
  strafbaren Handlung erfüllt oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 1 450 Euro zu bestrafen.“ (Ebenso Abs 2.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §9"` (Justiz und Verwaltungsgerichtshof): 0 Treffer. Keine Entscheidung zu den
Strafbestimmungen des EAVG.

## Befunde

* **Der Strafrahmen ist 1 450 Euro, in beiden Fassungen (`hoechstgeldstrafe_beide_fassungen`):** Jede der drei
  Verwaltungsübertretungen (Anzeige ohne Angaben, Ausweis nicht rechtzeitig vorgelegt, Ausweis nicht ausgehändigt) wird
  mit einer Geldstrafe „bis zu 1 450 Euro“ bedroht. Die Freiheitsstrafe und die Ersatzfreiheitsstrafe regelt § 9 nicht.
* **Der Makler kann sich entschuldigen, der Verkäufer nicht (`verkaeufer_nie_entschuldigt`, `makler_entschuldigt_beispiele`):**
  Nur der Verstoß eines Immobilienmaklers gegen § 3 ist entschuldigt, und nur wenn er den Auftraggeber aufgeklärt und zur
  Bekanntgabe der Werte beziehungsweise zur Einholung eines Energieausweises aufgefordert hat und der Auftraggeber dem nicht
  nachgekommen ist. Fehlt eine der drei Voraussetzungen, bleibt der Makler strafbar (`entschuldigung_verlangt_alle_drei`).
  Der Verkäufer oder Bestandgeber bleibt strafbar, gleich was der Makler getan hat.
* **Ein Makler ist nicht Täter nach Abs 2 (`makler_nicht_taeter_nach_abs_2`):** Abs 2 nennt nur Verkäufer und Bestandgeber
  (Vorlage und Aushändigung sind deren Pflichten).
* **Eine gerichtlich strafbare Tat ist in beiden Fassungen keine Verwaltungsübertretung nach § 9
  (`gerichtlich_strafbar_beide_fassungen`):** Die Stammfassung nahm Taten aus, die den Tatbestand einer gerichtlich strafbaren
  Handlung erfüllen; die Fassung 2026 nennt nur noch die Tat, die „nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht“ ist.
  Das Ergebnis ändert sich dadurch nicht: § 22 Abs 1 VStG (`NOR40147707`, Fassung 9. 12. 2026) lautet „Soweit die Verwaltungsvorschriften nicht
  anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte
  fallenden strafbaren Handlung bildet.“ Die Fassung 2026 bestimmt nichts anderes. Die Erläuterungen zur Regierungsvorlage 476 der Beilagen
  XXVIII. GP (zu Z 5 und 6) sagen es ausdrücklich: „Es ist daher nicht mehr erforderlich, die Subsidiarität einer verwaltungsbehördlichen
  Strafbarkeit in den Verwaltungsvorschriften eigens anzuordnen. Die entsprechende Wortfolge in § 9 Abs. 1 und 2 kann daher entfallen.“ Das Modell
  lässt die gerichtlich strafbare Tat deshalb auch in der Fassung 2026 hinter die gerichtliche Strafbarkeit zurücktreten (die Stützung durch die
  Erläuterungen ist nur eine Bestätigung; der Wortlaut des § 22 Abs 1 VStG trägt das Ergebnis allein; eine Entscheidung zu § 9 EAVG gibt es nicht).
* **Der Text spricht auch nach der Novelle von „den beiden Werten“:** § 9 Abs 1 Satz 2 stammt aus der Zeit, als § 3 zwei Angaben
  verlangte (Heizwärmebedarf und Gesamtenergieeffizienz-Faktor); seit 1. Juli 2026 sind es Heizwärmebedarf, Endenergiebedarf
  und Gesamtenergieeffizienzklasse. Das Modell nimmt als Entschuldigungsgrund auch dann die Aufforderung, alle nach § 3
  erforderlichen Angaben bekanntzugeben.

**Annahmen:** Die Ergebnisse gelten für eine einzelne Übertretung; wie mehrere Verstöße zusammenwirken (Kumulation nach § 22
VStG), welche Behörde zuständig ist, die Verfolgungs- und Strafbarkeitsverjährung und die Höhe der Ersatzfreiheitsstrafe
sind nicht modelliert. Die Strafe selbst ist ein Rahmen („bis zu“); das Modell gibt keine Strafhöhe an. „Mit strengerer Strafe
bedroht“ ist eine Angabe des Aufrufers (`Konkurrenz`).

## Nicht modelliert

* Die Strafbemessung (Erschwerungs- und Milderungsgründe, Schuld, § 19 VStG), Verschulden (Fahrlässigkeit genügt nach
  § 5 VStG), Strafbarkeit des Ausweiserstellers und des Maklers nach anderen Normen (Maklerrecht, GewO).
* Die Zuständigkeit der Verwaltungsstrafbehörde (Bezirksverwaltungsbehörde) und das Verfahren (VStG, AVG).
* Die Aushändigung eines Ausweises, der nicht dem Verlangen auf Papier entspricht (`Vorlage.formGenuegt`): ob das „Unterlassen“
  im Sinn von § 9 Abs 2 Z 2 ist, ist nicht entschieden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Strafe

open Grundlagen
open Uebergang
open Vorlage
open Anzeige

/-- Die Verwaltungsübertretungen des § 9 EAVG. -/
inductive Uebertretung where
  /-- § 9 Abs 1: Anzeige ohne die nach § 3 erforderlichen Angaben. -/
  | anzeigeOhneAngaben
  /-- § 9 Abs 2 Z 1: Ausweis nicht rechtzeitig oder nicht höchstens zehn Jahre alt vorgelegt. -/
  | ausweisNichtRechtzeitigVorgelegt
  /-- § 9 Abs 2 Z 2: Ausweis nach Vertragsabschluss nicht ausgehändigt. -/
  | ausweisNichtAusgehaendigt
  deriving DecidableEq, Repr

/-- Wer die Tat begangen hat: Verkäufer oder Bestandgeber (§ 9 Abs 1 und 2) oder der von ihm beauftragte
    Immobilienmakler (nur § 9 Abs 1). -/
inductive Taeter where
  /-- Verkäufer oder Bestandgeber. -/
  | verkaeuferOderBestandgeber
  /-- Beauftragter Immobilienmakler. -/
  | immobilienmakler
  deriving DecidableEq, Repr

/-- Ob die Tat nach anderen Vorschriften schwerer bedroht oder gerichtlich strafbar ist (Subsidiarität des § 9; für die gerichtlich strafbare Tat
    in der Fassung 2026 nach § 22 Abs 1 VStG). -/
inductive Konkurrenz where
  /-- Keine andere Strafbestimmung greift. -/
  | keine
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung. -/
  | gerichtlichStrafbar
  /-- Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht. -/
  | strengereVerwaltungsstrafe
  deriving DecidableEq, Repr

/-- Was der Makler getan hat (§ 9 Abs 1 Satz 2). -/
structure Maklerhandeln where
  /-- Er hat seinen Auftraggeber über die Informationspflicht nach § 3 aufgeklärt. -/
  aufgeklaert : Bool := false
  /-- Er hat ihn zur Bekanntgabe der Werte beziehungsweise zur Einholung eines Energieausweises aufgefordert. -/
  aufgefordert : Bool := false
  /-- Der Auftraggeber ist der Aufforderung nachgekommen. -/
  auftraggeberNachgekommen : Bool := false
  deriving DecidableEq, Repr

/-- Der Makler ist entschuldigt (§ 9 Abs 1 Satz 2): aufgeklärt, aufgefordert und der Auftraggeber nicht nachgekommen. -/
def maklerEntschuldigt (m : Maklerhandeln) : Bool :=
  m.aufgeklaert && m.aufgefordert && !m.auftraggeberNachgekommen

/-- Der Strafrahmen: Geldstrafe bis zu 1 450 Euro, in Cent (§ 9 Abs 1 und 2 EAVG, beide Fassungen). -/
def hoechstgeldstrafeCent : Nat := 145000

/-- Ergebnis der Strafbarkeitsprüfung nach § 9 EAVG. Kein Ergebnis ist „erlaubt“. -/
inductive Strafbarkeit where
  /-- Die Person ist kein Täter der Norm (ein Makler bei Abs 2). -/
  | keinTaeterDerNorm
  /-- Der Verstoß des Maklers ist entschuldigt (Abs 1 Satz 2). -/
  | entschuldigt
  /-- Die Tat ist wegen einer gerichtlich strafbaren Handlung nicht nach § 9 zu bestrafen: in der Stammfassung nach deren Wortlaut, in der Fassung 2026
      nach § 22 Abs 1 VStG. -/
  | zuruecktrittGerichtlichStrafbar
  /-- Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht: Diese geht vor. -/
  | zuruecktrittStrengereVerwaltungsstrafe
  /-- Verwaltungsübertretung, Geldstrafe bis zum angegebenen Betrag in Cent. -/
  | strafbar (bisCent : Nat)
  deriving DecidableEq, Repr

/-- Strafbarkeit einer Übertretung nach § 9 EAVG (Stammfassung oder Fassung 2026). Die gerichtlich strafbare Tat tritt in beiden Fassungen zurück
    (Stammfassung: Wortlaut; Fassung 2026: § 22 Abs 1 VStG). -/
def strafbarkeit (_f : Fassung) (u : Uebertretung) (t : Taeter) (k : Konkurrenz) (m : Maklerhandeln) : Strafbarkeit :=
  if t = .immobilienmakler && u ≠ .anzeigeOhneAngaben then .keinTaeterDerNorm
  else if t = .immobilienmakler && maklerEntschuldigt m then .entschuldigt
  else match k with
    | .strengereVerwaltungsstrafe => .zuruecktrittStrengereVerwaltungsstrafe
    | .gerichtlichStrafbar => .zuruecktrittGerichtlichStrafbar
    | .keine => .strafbar hoechstgeldstrafeCent

/-- Die Übertretung, die ein Ergebnis der Anzeigeprüfung (`Anzeige.anzeigePruefung`) begründet. -/
def uebertretungAnzeige : Anzeigeergebnis → Option Uebertretung
  | .verletzt _ => some .anzeigeOhneAngaben
  | _ => none

/-- Die Übertretung, die ein Ergebnis der Vorlageprüfung (`Vorlage.vorlageErgebnis`) begründet (Abs 2 Z 1). Bei `offen`
    steht keine Übertretung fest: `none` heißt hier „nicht festgestellt“, nicht „erlaubt“. -/
def uebertretungVorlage : Vorlageergebnis → Option Uebertretung
  | .verletzt _ => some .ausweisNichtRechtzeitigVorgelegt
  | _ => none

/-- Die Übertretung, die der Stand der Aushändigung (`Vorlage.aushaendigungsstand`) begründet (Abs 2 Z 2). Läuft die Frist
    noch, steht keine Übertretung fest. -/
def uebertretungAushaendigung : Aushaendigungsstand → Option Uebertretung
  | .versaeumt => some .ausweisNichtAusgehaendigt
  | _ => none

/-- Befund: Der Strafrahmen beträgt in beiden Fassungen 1 450 Euro (145 000 Cent) und gilt für jede Übertretung, jeden
    Täter und jede Fassung, solange keine Subsidiaritäts-, Entschuldigungs- oder Täterklausel greift. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem hoechstgeldstrafe_beide_fassungen (f : Fassung) (u : Uebertretung) :
    strafbarkeit f u .verkaeuferOderBestandgeber .keine {} = .strafbar 145000 := by
  simp [strafbarkeit, hoechstgeldstrafeCent]

/-- Befund: Der Verkäufer oder Bestandgeber ist nie entschuldigt, gleich was der Makler getan hat. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verkaeufer_nie_entschuldigt (f : Fassung) (u : Uebertretung) (k : Konkurrenz) (m : Maklerhandeln) :
    strafbarkeit f u .verkaeuferOderBestandgeber k m ≠ .entschuldigt := by
  cases k <;> cases f <;> simp [strafbarkeit]

/-- Befund: Die Entschuldigung des Maklers verlangt alle drei Voraussetzungen: aufgeklärt, aufgefordert und der
    Auftraggeber nicht nachgekommen (§ 9 Abs 1 Satz 2). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem entschuldigung_verlangt_alle_drei (m : Maklerhandeln) :
    maklerEntschuldigt m = true ↔
      (m.aufgeklaert = true ∧ m.aufgefordert = true ∧ m.auftraggeberNachgekommen = false) := by
  simp [maklerEntschuldigt, and_assoc]

/-- Befund: Bei Abs 2 (Vorlage, Aushändigung) ist ein Makler kein Täter, selbst wenn er alles getan hat. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem makler_nicht_taeter_nach_abs_2 (f : Fassung) (u : Uebertretung) (hu : u ≠ .anzeigeOhneAngaben)
    (k : Konkurrenz) (m : Maklerhandeln) : strafbarkeit f u .immobilienmakler k m = .keinTaeterDerNorm := by
  simp [strafbarkeit, hu]

/-- Befund: Eine gerichtlich strafbare Tat ist in beiden Fassungen keine Verwaltungsübertretung nach § 9: Nach der Stammfassung steht das im Wortlaut,
    nach der Fassung 2026 folgt es aus § 22 Abs 1 VStG („Soweit die Verwaltungsvorschriften nicht anderes bestimmen …“; die Fassung 2026
    bestimmt nichts anderes). Bei strengerer Verwaltungsstrafe tritt § 9 ebenfalls in beiden Fassungen zurück (Wortlaut). -/
theorem gerichtlich_strafbar_beide_fassungen (u : Uebertretung) :
    strafbarkeit .alt2012 u .verkaeuferOderBestandgeber .gerichtlichStrafbar {}
      = .zuruecktrittGerichtlichStrafbar ∧
    strafbarkeit .neu2026 u .verkaeuferOderBestandgeber .gerichtlichStrafbar {} = .zuruecktrittGerichtlichStrafbar ∧
    strafbarkeit .alt2012 u .verkaeuferOderBestandgeber .strengereVerwaltungsstrafe {}
      = .zuruecktrittStrengereVerwaltungsstrafe ∧
    strafbarkeit .neu2026 u .verkaeuferOderBestandgeber .strengereVerwaltungsstrafe {}
      = .zuruecktrittStrengereVerwaltungsstrafe := by
  simp [strafbarkeit]

/-- Nicht-Leerheit: Alle Ausgänge werden erreicht: Makler aufgeklärt und aufgefordert, Auftraggeber nicht nachgekommen
    (entschuldigt); Makler nur aufgeklärt, nicht aufgefordert (strafbar bis 1 450 Euro); Makler nach Abs 2 (kein Täter);
    Auftraggeber ist nachgekommen und der Makler trotzdem ohne Angaben (strafbar). -/
theorem makler_entschuldigt_beispiele :
    strafbarkeit .neu2026 .anzeigeOhneAngaben .immobilienmakler .keine
      { aufgeklaert := true, aufgefordert := true } = .entschuldigt ∧
    strafbarkeit .neu2026 .anzeigeOhneAngaben .immobilienmakler .keine { aufgeklaert := true } = .strafbar 145000 ∧
    strafbarkeit .neu2026 .anzeigeOhneAngaben .immobilienmakler .keine
      { aufgeklaert := true, aufgefordert := true, auftraggeberNachgekommen := true } = .strafbar 145000 ∧
    strafbarkeit .neu2026 .ausweisNichtAusgehaendigt .immobilienmakler .keine
      { aufgeklaert := true, aufgefordert := true } = .keinTaeterDerNorm ∧
    strafbarkeit .neu2026 .anzeigeOhneAngaben .verkaeuferOderBestandgeber .keine
      { aufgeklaert := true, aufgefordert := true } = .strafbar 145000 := by
  decide

/-- Befund: Die Übertretungen folgen aus den Ergebnissen der Prüfungen: Anzeige ohne Angaben, nicht rechtzeitige Vorlage,
    versäumte Aushändigung; wo noch nichts feststeht (Frist läuft, Vorlage am Tag der Erklärung), keine. -/
theorem uebertretungen_aus_pruefungen :
    uebertretungAnzeige (.verletzt [.gesamtenergieeffizienzklasse]) = some .anzeigeOhneAngaben ∧
    uebertretungAnzeige .erfuellt = none ∧
    uebertretungVorlage (.verletzt [.zuAlt]) = some .ausweisNichtRechtzeitigVorgelegt ∧
    uebertretungVorlage (.offen [.vorlageAmTagDerErklaerung]) = none ∧
    uebertretungAushaendigung .versaeumt = some .ausweisNichtAusgehaendigt ∧
    uebertretungAushaendigung .fristLaeuft = none := by
  decide

end AustrianLawLean.EAVG.Strafe
