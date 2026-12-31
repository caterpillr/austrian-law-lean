import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Straßengesetz 1999: Wintersperre und Tunnelüberwachung (§§ 8, 8a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791, Abruf am 31. Dezember 2026. Dokumentnummern:
§ 8 `LNO40014567` (seit 9. 6. 2015), § 8a `LNO40033056` (seit 25. 5. 2018), frühere Fassung `LNO40007534` (1. 1. 2015 bis
24. 5. 2018), § 4 `LNO40082840`.

Zitate:
* **§ 8 Abs 1:** „Die Wintersperre ist der Entfall des Winterdienstes (Schneeräumung und Streuung) für eine Straße.“
* **§ 8 Abs 2:** „Die Landesregierung darf für eine Landesstraße, der Bürgermeister für eine Gemeindestraße, die Wintersperre verfügen,
  wenn für diese Straße“ „kein Verkehrsbedürfnis (§ 4 Z 10) besteht oder eine Umleitung in zumutbarem Ausmaß besteht und“ „der
  Winterdienst unverhältnismäßige Kosten verursachen würde.“
* **§ 8a Abs 1:** „Der Straßenerhalter einer Landesstraße ist berechtigt, Tunnels und Galerien mittels bildverarbeitenden technischen
  Einrichtungen nach den Abs. 2 bis 8 zu überwachen (Videoüberwachung), wenn dies zur Erkennung, Beurteilung und Beseitigung von
  allfälligen Gefahrensituationen im Tunnel oder in der Galerie erforderlich ist.“
* **§ 8a Abs 3:** „so sind sie spätestens nach Ablauf von 72 Stunden, gerechnet vom Zeitpunkt der erstmaligen Aufzeichnung, zu löschen
  oder es sind die betroffenen Personen und das Fahrzeugkennzeichen unerkennbar zu machen. Der Abs. 6 bleibt unberührt.“
* **§ 8a Abs 4:** „Die aufgezeichneten personenbezogenen Daten darf er nur verarbeiten, wenn anzunehmen ist, dass eine
  Gefahrensituation im Tunnel oder in der Galerie besteht.“

## Geltungsbeginn

§ 8a gilt in der Fassung seit 25. 5. 2018; die frühere Fassung sagt in den hier gerechneten Regeln dasselbe (sie spricht von
‚Daten‘ und vom ‚Ermitteln‘ und ‚Verwenden‘ statt von ‚personenbezogenen Daten‘, ‚Erheben‘ und ‚Verarbeiten‘). § 8 sagt seit 1. 1. 2015
(frühere Fassung `LNO40007533` bis 8. 6. 2015, dort § 4 Z 9 statt Z 10) dasselbe. Die Funktionen mit Stichtag sagen vor
dem 1. 1. 2015 nichts (`none`); Zuständigkeit, Kennzeichnung, Verarbeitung, Übermittlung und Protokoll haben keinen Stichtag.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH und LVwG, Normen „LStG NÖ 1999 §8“ und „§8a“): je keine Rechtssätze; die Entscheidungstexte sind nicht
durchsucht. Die Befunde stützen sich auf den Wortlaut.

## Befunde

* **Teure Räumung allein genügt nicht (`noe_kosten_allein_genuegen_nicht`):** Die Wintersperre braucht unverhältnismäßige Kosten und
  dazu, dass kein Verkehrsbedürfnis oder eine zumutbare Umleitung besteht.
* **72 Stunden sind die Grenze (`noe_speicher_72_stunden`):** Nicht verarbeitete Aufzeichnungen dürfen bis zur 72. Stunde unverändert
  bleiben, danach nicht mehr. Lesart: „spätestens nach Ablauf von 72 Stunden“ schließt die 72. Stunde ein.
* **Verarbeitete Aufzeichnungen haben keine feste Frist (`noe_verarbeitet_nach_zweck`):** Sie dürfen so lange bleiben, wie es der
  Zweck verlangt.

## Nicht modelliert

* @nicht-modelliert 20000791/p8/abs1: Begriffsbestimmung der Wintersperre.
* @nicht-modelliert 20000791/p8a/abs2: Zweckbindung der Daten.
* @nicht-modelliert 20000791/p8a/abs7: Sicherung gegen Zugriff und Inhalt des Protokolls; nur die Protokollpflicht ist gerechnet
  (`protokollPflicht`). Im RIS-Text steht Abs 8 (die Überwachung ist erkennbar zu machen) im selben Absatz; auch er ist nicht
  gerechnet.
* @nicht-modelliert 20000791/p8a/abs9: Übertragung an Dritte.
* Datenschutzrecht außerhalb dieses Gesetzes (DSGVO, DSG).
-/

-- Modultabelle: §§ 8, 8a NÖ StraßenG 1999 (Wintersperre, Tunnelüberwachung, 72 Stunden) | `noe_kosten_allein_genuegen_nicht`, `noe_speicher_72_stunden`

namespace AustrianLawLean.NOeStrG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Vor diesem Tag sagt das Modul nichts (Erfassungsstichtag des RIS). -/
def geltungAb : Datum := ⟨2015, 1, 1⟩

/-! ## Wintersperre (§ 8) -/

/-- Art der Straße. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Wer die Wintersperre verfügt. -/
inductive Organ where
  | landesregierung
  | buergermeister
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Zuständig ist für die Landesstraße die Landesregierung, für die Gemeindestraße der Bürgermeister.

    @key 20000791/p8/abs2 -/
def zustaendig : Strasse → Organ
  | .landesstrasse => .landesregierung
  | .gemeindestrasse => .buergermeister

/-- § 8 Abs 2: Darf die Wintersperre verfügt werden? Kein Verkehrsbedürfnis oder zumutbare Umleitung, dazu unverhältnismäßige Kosten.

    @key 20000791/p8/abs2 -/
def wintersperreZulaessig (stichtag : Datum) (verkehrsbeduerfnis zumutbareUmleitung unverhaeltnismaessigeKosten : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (und (oder (nicht verkehrsbeduerfnis) zumutbareUmleitung) unverhaeltnismaessigeKosten)

/-- § 8 Abs 3: Kennzeichnung durch Tafeln am Beginn und am Ende.

    @key 20000791/p8/abs3 -/
def gekennzeichnet (tafelAmBeginn tafelAmEnde : Bool) : Bool :=
  tafelAmBeginn && tafelAmEnde

/-! ## Videoüberwachung (§ 8a) -/

/-- § 8a Abs 1: Darf überwacht werden? Der Straßenerhalter einer Landesstraße, in Tunnel oder Galerie, soweit erforderlich.
    `strassenerhalterLandesstrasse` ist auch wahr, wenn er die Durchführung nach Abs 9 Dritten übertragen hat (deren Gewähr prüft das
    Modell nicht).

    @key 20000791/p8a/abs1 -/
def ueberwachungZulaessig (stichtag : Datum) (strassenerhalterLandesstrasse tunnelOderGalerie : Bool) (erforderlich : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (und (ofBool (strassenerhalterLandesstrasse && tunnelOderGalerie)) erforderlich)

/-- Art der Verarbeitung. -/
inductive Verarbeitung where
  /-- Echtzeitüberwachung. -/
  | echtzeit
  /-- Verarbeiten der Aufzeichnung. -/
  | aufzeichnung
  deriving DecidableEq, Repr

/-- § 8a Abs 4: Echtzeit jederzeit; Aufzeichnungen nur, wenn eine Gefahrensituation anzunehmen ist.

    @key 20000791/p8a/abs4 -/
def verarbeitungZulaessig (gefahrAnzunehmen : Wertung) : Verarbeitung → Wertung
  | .echtzeit => ja
  | .aufzeichnung => gefahrAnzunehmen

/-- § 8a Abs 5: An die Einsatzdienste darf übermittelt werden, wenn eine Gefahrensituation besteht; dass sonst nicht übermittelt
    werden darf, folgt aus der Zweckbindung des Abs 2 (Lesart).

    @key 20000791/p8a/abs5 -/
def uebermittlungZulaessig (gefahrBesteht anEinsatzdienste : Bool) : Bool :=
  gefahrBesteht && anEinsatzdienste

/-- Die 72 Stunden des § 8a Abs 3. -/
def speicherStunden : Nat := 72

/-- Was mit einer Aufzeichnung zu geschehen hat. -/
inductive Aufzeichnung where
  | darfBleiben
  | loeschenOderUnkenntlich
  | loeschen
  | offen
  deriving DecidableEq, Repr

/-- § 8a Abs 3 und 6: angefangene Stunden (aufgerundet) seit der erstmaligen Aufzeichnung (am Tag `stichtag`; `none` vor 2015). Nach Abs 6 verarbeitete Daten bleiben, solange es der Zweck
    verlangt, und sind dann zu löschen. Nicht verarbeitete sind nach 72 Stunden zu löschen oder unkenntlich zu machen.

    @key 20000791/p8a/abs3
    @key 20000791/p8a/abs6 -/
def aufzeichnung (stichtag : Datum) (stunden : Nat) (verarbeitet : Bool) (zweckVerlangtNoch : Wertung) : Option Aufzeichnung :=
  if Datum.lt stichtag geltungAb then none
  else some (if verarbeitet then
    match zweckVerlangtNoch with
    | ja => .darfBleiben
    | nein => .loeschen
    | Wertung.offen => .offen
  else if stunden ≤ speicherStunden then .darfBleiben
  else .loeschenOderUnkenntlich)

/-- § 8a Abs 7 Satz 2: Protokolliert wird die Verarbeitung der Aufzeichnung (Abs 4 zweiter Satz) und die Übermittlung (Abs 5),
    nicht die Echtzeitüberwachung.

    @key 20000791/p8a/abs7/satz2 -/
def protokollPflicht (v : Verarbeitung) (uebermittlung : Bool) : Bool :=
  uebermittlung || v == .aufzeichnung

/-! ## Sätze -/

/-- **Kosten allein genügen nicht:** Besteht ein Verkehrsbedürfnis und gibt es keine zumutbare Umleitung, ist die Wintersperre
    unzulässig, auch bei unverhältnismäßigen Kosten. -/
theorem noe_kosten_allein_genuegen_nicht (k : Wertung) : wintersperreZulaessig ⟨2026, 1, 15⟩ ja nein k = some nein := by
  cases k <;> decide

/-- Ohne unverhältnismäßige Kosten nie. -/
theorem noe_ohne_kosten_keine_sperre (b u : Wertung) : wintersperreZulaessig ⟨2026, 1, 15⟩ b u nein = some nein := by
  cases b <;> cases u <;> decide

example : wintersperreZulaessig ⟨2015, 1, 1⟩ nein nein ja = some ja ∧ wintersperreZulaessig ⟨2026, 1, 15⟩ ja ja ja = some ja := by decide
example : wintersperreZulaessig ⟨2014, 12, 31⟩ nein nein ja = none := by decide
example : wintersperreZulaessig ⟨2026, 1, 15⟩ ja Wertung.offen ja = some Wertung.offen := by decide
example : zustaendig .landesstrasse = .landesregierung ∧ zustaendig .gemeindestrasse = .buergermeister := by decide
example : gekennzeichnet true true = true ∧ gekennzeichnet true false = false := by decide

example : ueberwachungZulaessig ⟨2026, 1, 1⟩ true true ja = some ja ∧ ueberwachungZulaessig ⟨2026, 1, 1⟩ false true ja = some nein
    ∧ ueberwachungZulaessig ⟨2026, 1, 1⟩ true false ja = some nein
    ∧ ueberwachungZulaessig ⟨2026, 1, 1⟩ true true Wertung.offen = some Wertung.offen
    ∧ ueberwachungZulaessig ⟨2014, 1, 1⟩ true true ja = none := by decide

/-- Die Echtzeitüberwachung ist jederzeit zulässig, die Aufzeichnung nur bei anzunehmender Gefahr. -/
theorem noe_echtzeit_immer (g : Wertung) :
    verarbeitungZulaessig g .echtzeit = ja ∧ verarbeitungZulaessig nein .aufzeichnung = nein := by
  cases g <;> decide

example : uebermittlungZulaessig true true = true ∧ uebermittlungZulaessig false true = false := by decide

/-- **72 Stunden:** In der 72. Stunde darf die Aufzeichnung noch unverändert bleiben, in der 73. nicht. -/
theorem noe_speicher_72_stunden :
    aufzeichnung ⟨2026, 1, 1⟩ 72 false nein = some .darfBleiben ∧
      aufzeichnung ⟨2026, 1, 1⟩ 73 false nein = some .loeschenOderUnkenntlich := by
  decide

/-- Für verarbeitete Aufzeichnungen zählt nicht die Stundenzahl, sondern der Zweck. -/
theorem noe_verarbeitet_nach_zweck (h : Nat) :
    aufzeichnung ⟨2026, 1, 1⟩ h true ja = some .darfBleiben ∧ aufzeichnung ⟨2026, 1, 1⟩ h true nein = some .loeschen := by
  have d : Datum.lt ⟨2026, 1, 1⟩ geltungAb = false := by decide
  simp [aufzeichnung, d]

example : aufzeichnung ⟨2026, 1, 1⟩ 1000 true Wertung.offen = some .offen := by decide
example : aufzeichnung ⟨2014, 1, 1⟩ 1000 false nein = none := by decide
example : protokollPflicht .echtzeit false = false ∧ protokollPflicht .aufzeichnung false = true
    ∧ protokollPflicht .echtzeit true = true := by decide

end AustrianLawLean.NOeStrG.Betrieb
