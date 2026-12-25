import AustrianLawLean.SbgOBG.Bewilligung
import AustrianLawLean.Ortsbild.Fristablauf

/-!
# Salzburger Ortsbildschutzgesetz 1999: Beeinträchtigungen, Verlängerung, Entfernung, Antennenfristen, Erhaltung

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 25. Dezember 2026. § 3 (`LSB40000185`), § 7
(`LSB40000189`), § 8 (`LSB40000190`), § 9 (`LSB40009891`), § 10 (`LSB40010705`), § 12 (`LSB40029692`), § 16 (`LSB40000198`).

Zitate:
* **§ 3 Abs 2:** „Für Bauten und sonstige bauliche Anlagen gilt Abs. 1 nur insoweit, als die Beeinträchtigung in einer
  Verwahrlosung besteht.“
* **§ 3 Abs 4 Sätze 2 und 3:** „Als solcher gilt auch der Eigentümer (Nutzungsberechtigte) des Grundstückes, wenn er um die
  Maßnahme gewusst und sie geduldet hat oder wenn er deren Behebung durch die Gemeinde nicht zustimmt. Kann ein Veranlasser nicht
  ermittelt werden, obliegt die Behebung der Beeinträchtigung der Gemeinde, welcher daraus ein Anspruch gegen den Veranlasser auf
  Ersatz des Aufwandes erwächst.“
* **§ 7 Abs 2 Satz 3:** „Bei Ankündigungsanlagen darf das Ansuchen nur abgewiesen werden, wenn die Anlage eine erhebliche
  Störung oder erhebliche Verunstaltung des Ortsbildes bewirkt.“
* **§ 8 Satz 3:** „Erfolgt dies nicht binnen einem Monat ab Zustellung der Aufforderung, erlöschen alle bisherigen Rechte an
  diesem Gegenstand.“
* **§ 9 Abs 3:** „§ 8 findet auf Ankündigungen im Sinn des Abs. 1 Z 2, 3, 5 und 6 keine Anwendung.“
* **§ 10 Abs 2:** „Vor der Entscheidung über die Erteilung der Bewilligung ist das Ansuchen vier Wochen lang ortsüblich
  kundzumachen.“ „Die Einzelbewilligung wird unwirksam, wenn die Errichtung oder Änderung der Anlage nicht binnen drei Jahren ab
  Zustellung des Bescheides vollendet worden ist.“
* **§ 12 Abs 1 Satz 1:** „soweit dies technisch möglich und wirtschaftlich zumutbar ist.“
* **§ 16 Abs 1 Satz 1:** „Die Gemeinde hat in höchstens dreijährigen Abständen eine Besichtigung des Ortsbildschutzgebietes
  durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 7 Abs 2: Für Ankündigungsanlagen geht Satz 3 (erhebliche Störung oder Verunstaltung) den Voraussetzungen der Erteilung
  nach Satz 2 vor; für Ankündigungen gilt § 5 (Störung oder Verunstaltung).
* § 8 Satz 3 und § 10 Abs 2: Fristen ab Zustellung; das Ende wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb gerechnet
  (`Grundlagen.Fristende.endeAvgOderArt5`), dazwischen `offen`.
* § 16 Abs 1 ist eine Höchstfrist der Behörde: ob sie an einem freien Tag weiterläuft, ist `offen`.

## Geltungsbeginn

Wie in `SbgOBG.Bewilligung` (`SbgOBG.Bewilligung.geltungsbeginn`, 1. August 2025). Vor diesem Tag geben alle Funktionen mit
Stichtag `none`; frühere Fassungen sind nicht modelliert. Gelesen: §§ 39 bis 41 (Inkrafttreten und Übergang).

## Rechtsprechung

Abgefragt am 25. 12. 2026 bei `Vwgh`: `OrtsbildschutzG Slbg 1999 §8` 3 Treffer, `§3` 1, `§12` 0.

* VwGH 31. 5. 2012, 2010/06/0203, ECLI:AT:VWGH:2012:2010060203.X03: § 8 ermächtigt die Gemeinde, sofort zu entfernen; sie muss
  den Eigentümer nicht vorher verständigen und keinen Bescheid erlassen. Das Modell verlangt für `entfernenDarf` weder
  Verständigung noch Bescheid.

## Befunde

* **Erheblich ist mehr als störend:** Bei der Verlängerung einer Ankündigungsanlage hilft eine bloße Störung nicht
  (`anlage_stoerung_allein_genuegt_nicht`).
* **Ein Eigentümer, der duldet, gilt als Veranlasser,** auch wenn kein anderer ermittelt werden kann
  (`duldender_eigentuemer_haftet`).
* **Ohne Zustellung der Aufforderung erlöschen keine Rechte** (`ohne_zustellung_kein_erloeschen`).

## Nicht modelliert

* § 3 Abs 1: was ‚grob‘ ist (Wertung) und die Art der Veranlassung; § 8: die Kostenhöhe.
* § 10 Abs 3 (§ 16 Abs 1 bis 5 Baupolizeigesetz bei Verstoß gegen Abs 1).
* § 12 Abs 2 ist in `SbgOBG.Bewilligung.bautenBewilligen`; § 13, § 14 (Neubauten, Stockwerkseigentum), § 16 Abs 2 nur als
  Verstoß in `SbgOBG.Strafen`; § 17 bis § 28 (Evidenz, Kommission, Förderung).
* Die Ensembleschutzbestimmungen stehen in `SbgOBG.Ensembleschutz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7 bis 10, 12, 16 Salzburger Ortsbildschutzgesetz 1999 | `duldender_eigentuemer_haftet`, `anlage_stoerung_allein_genuegt_nicht`

namespace AustrianLawLean.SbgOBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SbgOBG.Bewilligung (geltend geltungsbeginn)
open AustrianLawLean.Ortsbild.Fristablauf

/-! ## § 3: Grobe Beeinträchtigungen -/

/-- Wodurch wird das Ortsbild beeinträchtigt? -/
inductive Ursache where
  /-- Bau oder sonstige bauliche Anlage. -/
  | bau
  /-- Im öffentlichen Interesse auf Grund einer landesgesetzlichen Bewilligung bestehend oder nur bundesgesetzlich geregelt
  (Abs 3). -/
  | ausgenommeneAnlage
  | sonstiges
  deriving DecidableEq, Repr

/-- § 3 Abs 1 bis 3: Hat die Behörde die grobe Beeinträchtigung zu verhindern? Bei Bauten nur, soweit sie in Verwahrlosung
besteht. `none`: vor `geltungsbeginn`. -/
def zuVerhindern (stichtag : Datum) (u : Ursache) (grob verwahrlosung : Wertung) : Option Wertung :=
  geltend stichtag <|
    match u with
    | .ausgenommeneAnlage => .nein
    | .bau => Wertung.und grob verwahrlosung
    | .sonstiges => grob

/-- § 3 Abs 1: Die Abstellung nur im Rahmen des wirtschaftlich Zumutbaren. `none`: vor `geltungsbeginn`. -/
def zuBeseitigen (stichtag : Datum) (u : Ursache) (grob verwahrlosung zumutbar : Wertung) : Option Wertung :=
  (zuVerhindern stichtag u grob verwahrlosung).map (fun w => Wertung.und w zumutbar)

/-- **Beseitigen nie ohne Verhinderungspflicht** (§ 3 Abs 1): Was nicht zu verhindern ist, ist auch nicht zu beseitigen. -/
theorem beseitigen_nur_wenn_verhindern (stichtag : Datum) (u : Ursache) (g v z : Wertung)
    (h : zuVerhindern stichtag u g v = some .nein) : zuBeseitigen stichtag u g v z = some .nein := by
  simp [zuBeseitigen, h, Wertung.und]

/-- Wen trifft die Behebung (§ 3 Abs 4)? -/
inductive Behebung where
  | veranlasser
  /-- Der Eigentümer oder Nutzungsberechtigte des Grundstücks (er gilt als Veranlasser), allein oder neben ihm. -/
  | veranlasserUndEigentuemer
  | eigentuemer
  /-- Kein Veranlasser ermittelbar: die Gemeinde, mit Ersatzanspruch gegen den Veranlasser. -/
  | gemeinde
  deriving DecidableEq, Repr

/-- § 3 Abs 4: `ermittelt`: ein Veranlasser ist ermittelt; `gewusstUndGeduldet`, `zustimmungVerweigert`: beim Eigentümer. `none`:
vor `geltungsbeginn`. -/
def behebung (stichtag : Datum) (ermittelt gewusstUndGeduldet zustimmungVerweigert : Bool) : Option Behebung :=
  geltend stichtag <|
    match ermittelt, gewusstUndGeduldet || zustimmungVerweigert with
    | true, true => .veranlasserUndEigentuemer
    | true, false => .veranlasser
    | false, true => .eigentuemer
    | false, false => .gemeinde

/-- **Wer duldet, haftet:** Ein Eigentümer, der um die Maßnahme wusste und sie duldete, ist Veranlasser; die Gemeinde übernimmt
dann nicht an seiner Stelle. -/
theorem duldender_eigentuemer_haftet (stichtag : Datum) (e v : Bool) (h : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    behebung stichtag e true v ≠ some .gemeinde ∧ behebung stichtag e true v ≠ some .veranlasser := by
  unfold behebung geltend
  rw [ite_eq_right h]
  cases e <;> cases v <;> exact ⟨by decide, by decide⟩

/-! ## § 7 Abs 2: Verlängerung der Berechtigungsdauer -/

/-- Ergebnis eines Verlängerungsansuchens. -/
inductive Verlaengerung where
  | verlaengert (bisTag : Nat)
  | abzuweisen
  /-- Ansuchen erst nach Ablauf. -/
  | verspaetet
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Ansuchen am `ansuchenAm`, die Berechtigung endet am `ablauf`, begehrt bis `begehrtBis`, höchstens fünf Jahre ab
dem Ablauf. `anlage`: Ankündigungsanlage (Abweisung nur bei erheblicher Störung oder Verunstaltung), sonst Ankündigung (§ 5).
`besondererSchutz`: Ortsbildschutz- oder Ensembleschutzgebiet, wo die Erteilung strenger ist (§ 15 Abs 4, § 34 Abs 2); ob das
auch für die Verlängerung gilt, ist offen, sodass dort nur die Abweisung oder `offen` herauskommt. `none`: Ansuchen vor
`geltungsbeginn`. -/
def verlaengern (ansuchenAm ablauf begehrtBis : Datum) (anlage besondererSchutz : Bool)
    (stoert verunstaltet erheblich : Wertung) :
    Option Verlaengerung :=
  geltend ansuchenAm <|
    match rechtzeitigMitOderOhneVerschiebung ablauf ansuchenAm with
    | .nein => .verspaetet
    | frist =>
      let beeintraechtigt := Wertung.oder stoert verunstaltet
      let grund := if anlage then Wertung.und beeintraechtigt erheblich else beeintraechtigt
      match grund, frist with
      | .ja, .ja => .abzuweisen
      | .nein, .ja =>
        if besondererSchutz then .offen else if begehrtBis.jahr < 2000 then .offen else .verlaengert (min begehrtBis.toTag (Datum.plusJahre ablauf 5).toTag)
      | _, _ => .offen

/-- **Anlage: Störung allein genügt nicht.** Ohne Erheblichkeit ist bei rechtzeitigem Ansuchen (außerhalb der besonderen
Schutzgebiete) zu verlängern, gleich wie weit die begehrte Zeit reicht, höchstens aber fünf Jahre. -/
theorem anlage_stoerung_allein_genuegt_nicht (a ab bis_ : Datum) (s v : Wertung)
    (hb : ¬ bis_.jahr < 2000) (hg : ¬ a.toTag < geltungsbeginn.toTag) (hf : rechtzeitigMitOderOhneVerschiebung ab a = .ja) :
    verlaengern a ab bis_ true false s v .nein = some (.verlaengert (min bis_.toTag (Datum.plusJahre ab 5).toTag)) := by
  unfold verlaengern geltend
  rw [ite_eq_right hg, hf]
  cases s <;> cases v <;> exact congrArg some (ite_eq_right hb)

/-! ## § 8 und § 9 Abs 3: Entfernung -/

/-- Was die Gemeinde vorfindet (§ 8 Satz 1). -/
inductive Zustand where
  /-- Ankündigung nicht angezeigt oder untersagt. -/
  | ankuendigungOhneBerechtigung
  /-- Ankündigung oder Anlage von der Anzeige oder Bewilligung abweichend errichtet; `nichtGeringfuegig` ist die Wertung. -/
  | abweichend (anlage : Bool) (nichtGeringfuegig : Wertung)
  /-- Anlage ohne Bewilligung. -/
  | anlageOhneBewilligung
  /-- Berechtigungsdauer abgelaufen; `anlage`: Ankündigungsanlage, sonst Ankündigung. -/
  | abgelaufen (anlage : Bool)
  | berechtigt
  deriving DecidableEq, Repr

/-- § 8 Satz 1 und § 9 Abs 3: Darf die Gemeinde sofort entfernen (Befugnis, keine Pflicht)? `ausgenommenZ2356`: Ankündigung nach
§ 9 Abs 1 Z 2, 3, 5 oder 6, auf die § 8 nicht anzuwenden ist. Der Ausschluss nennt nur Ankündigungen: Für eine
Ankündigungsanlage, die solche Ankündigungen trägt, ist die Antwort `offen` (**Lesart**). `none`: vor `geltungsbeginn`. -/
def entfernenDarf (stichtag : Datum) (z : Zustand) (ausgenommenZ2356 : Bool) : Option Wertung :=
  geltend stichtag <|
    match z with
      | .ankuendigungOhneBerechtigung => if ausgenommenZ2356 then .nein else .ja
      | .anlageOhneBewilligung => if ausgenommenZ2356 then .offen else .ja
      | .abgelaufen anlage => if ausgenommenZ2356 then (if anlage then .offen else .nein) else .ja
      | .abweichend anlage w => if ausgenommenZ2356 then (if anlage then (match w with | .nein => .nein | _ => .offen) else .nein) else w
      | .berechtigt => .nein

/-- § 8 Satz 3: Sind die Rechte am Gegenstand am Tag `heute` erloschen? `zugestellt`: Zustellung der Aufforderung zur Übernahme,
`none`: noch nicht zugestellt; `uebernommenAm`: Übernahme. Bei Zustellung vor 2000 rechnet die Tageszählung nicht: `offen`. `none`: `heute` vor `geltungsbeginn`. -/
def rechteErloschen (zugestellt uebernommenAm : Option Datum) (heute : Datum) : Option Wertung :=
  geltend heute <|
    match zugestellt with
    | none => .nein
    | some z => if z.jahr < 2000 then .offen else versaeumt (endeAvgOderArt5 (Datum.plusMonate z 1)) uebernommenAm heute

/-- **Ohne Zustellung kein Erlöschen,** gleich wie lange der Gegenstand verwahrt wird. -/
theorem ohne_zustellung_kein_erloeschen (u : Option Datum) (heute : Datum) (h : ¬ heute.toTag < geltungsbeginn.toTag) :
    rechteErloschen none u heute = some .nein := by
  unfold rechteErloschen geltend
  rw [ite_eq_right h]

/-- § 8 Satz 5: Kein Anspruch auf Entschädigung für Schäden trotz gehöriger Sorgfalt; sonst sagt die Bestimmung nichts
(`offen`). `none`: vor `geltungsbeginn`. -/
def entschaedigung (stichtag : Datum) (gehoerigeSorgfalt : Wertung) : Option Wertung :=
  geltend stichtag (match gehoerigeSorgfalt with | .ja => .nein | _ => .offen)

/-! ## § 10 Abs 2: Einzelbewilligung für Antennenmasten -/

/-- § 10 Abs 2 Satz 1: Darf bewilligt werden („nur … wenn“: notwendige Bedingung, `nein` oder `offen`)? `stoert`: Das Orts-,
Straßen- oder Landschaftsbild wird gestört. Die Beilagen nach Satz 3 („anzuschließen“: Zustimmung, Lageplan, Ansichten) sind
ohne genannte Rechtsfolge und deshalb kein Ausschlussgrund. `none`: vor `geltungsbeginn`. -/
def einzelbewilligungErteilbar (stichtag : Datum) (stoert : Wertung) : Option Wertung :=
  geltend stichtag (match stoert with | .ja => .nein | _ => .offen)

/-- § 10 Abs 2 Satz 4: Darf über das am `kundgemachtAm` kundgemachte Ansuchen am `entscheidungAm` entschieden werden? Erst nach
Ablauf der vier Wochen. `none`: Kundmachung vor `geltungsbeginn`. -/
def entscheidungNachKundmachung (kundgemachtAm entscheidungAm : Datum) : Option Wertung :=
  geltend kundgemachtAm <|
    Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage kundgemachtAm 28) entscheidungAm)

/-- § 10 Abs 2 Sätze 5 und 6: Ist die Äußerung zu berücksichtigen? Schriftlich, von einer in der Umgebung wohnhaften Person, in
der Frist. `none`: Kundmachung vor `geltungsbeginn`. -/
def aeusserungEinzubeziehen (kundgemachtAm : Datum) (wohnhaftInUmgebung schriftlich : Bool) (abgegebenAm : Datum) :
    Option Wertung :=
  geltend kundgemachtAm <|
    Wertung.und (Wertung.ofBool (wohnhaftInUmgebung && schriftlich && Datum.le kundgemachtAm abgegebenAm))
      (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage kundgemachtAm 28) abgegebenAm)

/-- § 10 Abs 2 letzter Satz: Ist die Einzelbewilligung am `heute` unwirksam, weil die Anlage nicht binnen drei Jahren ab
Zustellung vollendet wurde? `none`: Zustellung vor `geltungsbeginn`. -/
def einzelbewilligungUnwirksam (zugestellt : Datum) (vollendetAm : Option Datum) (heute : Datum) : Option Wertung :=
  geltend zugestellt (versaeumt (endeAvgOderArt5 (Datum.plusJahre zugestellt 3)) vollendetAm heute)

/-! ## § 12 Abs 1 und 3, § 16 Abs 1: Erhaltung und Besichtigung -/

/-- § 12 Abs 1: Trifft den Eigentümer im Ortsbildschutzgebiet die Erhaltungspflicht am Bauteil? Äußere Gestalt und Ansehen: soweit
technisch möglich und wirtschaftlich zumutbar. Nicht in Erscheinung tretende Teile (`sichtbar = false`): nur, soweit für die äußere
Gestalt erforderlich (`erforderlichFuerAeusseres`). `none`: vor `geltungsbeginn`. -/
def erhaltungspflicht (stichtag : Datum) (imSchutzgebiet sichtbar : Bool) (erforderlichFuerAeusseres technischMoeglich zumutbar : Wertung) :
    Option Wertung :=
  geltend stichtag <|
    let erfasst : Wertung := if sichtbar then .ja else erforderlichFuerAeusseres
    Wertung.und (Wertung.ofBool imSchutzgebiet) (Wertung.und erfasst (Wertung.und technischMoeglich zumutbar))

/-- § 12 Abs 3: Hat die Behörde dem Eigentümer die Maßnahme unter angemessener Frist aufzutragen? Wenn sie zur Wahrung des
Ortsbildes notwendig ist und die Erhaltungspflicht nach Abs 1 trifft (`pflicht`, siehe `erhaltungspflicht`). `none`: vor
`geltungsbeginn`. -/
def erhaltungsauftrag (stichtag : Datum) (notwendig pflicht : Wertung) : Option Wertung :=
  geltend stichtag (Wertung.und notwendig pflicht)

/-- § 12 Abs 1 Sätze 3 und 4: Ist eine bauliche Änderung im Gebäudeinneren zulässig? Die Regel gilt für Bauten im
Ortsbildschutzgebiet (`imSchutzgebiet`); außerhalb sagt § 12 nichts (`offen`). Dort nur, wenn die Änderung weder das
Zusammenwirken mit der äußeren Gestalt noch den Ausdruck der Salzburger Bautradition beeinträchtigt; das ist nur eine
notwendige Bedingung, andere Vorschriften bleiben offen. `none`: vor `geltungsbeginn`. -/
def innenaenderungZulaessig (stichtag : Datum) (imSchutzgebiet : Bool) (beeintraechtigtZusammenwirken beeintraechtigtTradition : Wertung) :
    Option Wertung :=
  geltend stichtag <|
    if imSchutzgebiet then
      match Wertung.oder beeintraechtigtZusammenwirken beeintraechtigtTradition with
      | .ja => .nein
      | _ => .offen
    else .offen

/-- § 16 Abs 1 Satz 1: Ist die Besichtigung am `naechste` rechtzeitig, wenn die letzte am `letzte` war? Höchstens drei Jahre.
`none`: `letzte` vor `geltungsbeginn`. -/
def besichtigungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  geltend letzte (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) naechste)

/-! ## Grenzfälle -/

/-- Beispiele zu § 3. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    zuVerhindern t .bau .ja .nein = some .nein ∧ zuVerhindern t .bau .ja .ja = some .ja ∧
    zuVerhindern t .ausgenommeneAnlage .ja .ja = some .nein ∧ zuVerhindern t .sonstiges .ja .nein = some .ja ∧
    zuBeseitigen t .sonstiges .ja .nein .nein = some .nein ∧ zuBeseitigen t .sonstiges .ja .nein .offen = some .offen ∧
    behebung t true false false = some .veranlasser ∧ behebung t true false true = some .veranlasserUndEigentuemer ∧
    behebung t false true false = some .eigentuemer ∧ behebung t false false false = some .gemeinde := by decide +kernel

example : zuBeseitigen ⟨2027, 1, 4⟩ .bau .ja .nein .ja = some .nein :=
  beseitigen_nur_wenn_verhindern _ _ _ _ _ (by decide +kernel)

example : behebung ⟨2027, 1, 4⟩ false true false ≠ some .gemeinde :=
  (duldender_eigentuemer_haftet _ _ _ (by decide +kernel)).1

/-- § 7 Abs 2: Berechtigung bis Samstag, 9. Jänner 2027: Ansuchen an dem Tag rechtzeitig, am Montag offen, am Dienstag verspätet;
Störung allein weist bei der Anlage nicht ab, bei der Ankündigung schon; höchstens fünf Jahre. -/
example : let a : Datum := ⟨2027, 1, 9⟩
    verlaengern a a ⟨2040, 1, 1⟩ false false .nein .nein .nein = some (.verlaengert (Datum.plusJahre a 5).toTag) ∧
    verlaengern a a ⟨2028, 1, 1⟩ true false .ja .nein .nein = some (.verlaengert (Datum.toTag ⟨2028, 1, 1⟩)) ∧
    verlaengern a a ⟨2028, 1, 1⟩ true false .ja .nein .ja = some .abzuweisen ∧
    verlaengern a a ⟨2028, 1, 1⟩ false false .ja .nein .nein = some .abzuweisen ∧
    verlaengern ⟨2027, 1, 11⟩ a a false false .nein .nein .nein = some .offen ∧
    verlaengern ⟨2027, 1, 12⟩ a a false false .nein .nein .nein = some .verspaetet ∧
    verlaengern a a ⟨2028, 1, 1⟩ true true .nein .nein .nein = some .offen ∧
    verlaengern a a ⟨2028, 1, 1⟩ true true .ja .nein .ja = some .abzuweisen := by decide +kernel

example : verlaengern ⟨2027, 1, 9⟩ ⟨2027, 1, 9⟩ ⟨2029, 1, 9⟩ true false .ja .ja .nein
    = some (.verlaengert (min (Datum.toTag ⟨2029, 1, 9⟩) (Datum.plusJahre ⟨2027, 1, 9⟩ 5).toTag)) :=
  anlage_stoerung_allein_genuegt_nicht _ _ _ _ _ (by decide) (by decide +kernel) (by decide +kernel)

/-- § 8: Befugnis, Ausnahmen des § 9 Abs 3, Erlöschen der Rechte nach einem Monat (Zustellung Montag, 4. Jänner 2027). -/
example : let t : Datum := ⟨2027, 1, 4⟩
    entfernenDarf t (.abgelaufen false) false = some .ja ∧ entfernenDarf t (.abgelaufen false) true = some .nein ∧
    entfernenDarf t (.abgelaufen true) true = some .offen ∧ entfernenDarf t (.abgelaufen true) false = some .ja ∧
    entfernenDarf t (.abweichend false .ja) true = some .nein ∧ entfernenDarf t (.abweichend true .ja) true = some .offen ∧
    entfernenDarf t (.abweichend true .nein) true = some .nein ∧
    entfernenDarf t .anlageOhneBewilligung true = some .offen ∧
    rechteErloschen (some ⟨1999, 6, 1⟩) (some ⟨2000, 3, 1⟩) ⟨2027, 1, 1⟩ = some .offen ∧
    entfernenDarf t .berechtigt false = some .nein ∧ entfernenDarf t (.abweichend false .nein) false = some .nein ∧
    entfernenDarf t (.abweichend false .offen) false = some .offen ∧
    rechteErloschen (some t) none ⟨2027, 2, 4⟩ = some .nein ∧ rechteErloschen (some t) none ⟨2027, 2, 5⟩ = some .ja ∧
    rechteErloschen (some t) (some ⟨2027, 2, 4⟩) ⟨2027, 3, 1⟩ = some .nein ∧
    entschaedigung t .ja = some .nein ∧ entschaedigung t .nein = some .offen := by decide +kernel

example : rechteErloschen none none ⟨2030, 1, 1⟩ = some .nein :=
  ohne_zustellung_kein_erloeschen _ _ (by decide +kernel)

/-- Ankündigung ohne Anzeige: ohne Ausnahme entfernbar, ausgenommene Ankündigungen nicht; Anlage ohne Bewilligung entfernbar. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    entfernenDarf t .ankuendigungOhneBerechtigung false = some .ja ∧
    entfernenDarf t .ankuendigungOhneBerechtigung true = some .nein ∧
    entfernenDarf t .anlageOhneBewilligung false = some .ja := by decide +kernel

/-- § 10 Abs 2: Kundmachung Montag, 4. Jänner 2027: Entscheidung ab 2. Februar; Äußerung bis 1. Februar; Bewilligung zugestellt am
4. Jänner 2027: ohne Vollendung bis 4. Jänner 2030 nicht unwirksam, am 8. Jänner 2030 unwirksam. -/
example : let k : Datum := ⟨2027, 1, 4⟩
    entscheidungNachKundmachung k ⟨2027, 2, 1⟩ = some .nein ∧ entscheidungNachKundmachung k ⟨2027, 2, 2⟩ = some .ja ∧
    aeusserungEinzubeziehen k true true ⟨2027, 2, 1⟩ = some .ja ∧ aeusserungEinzubeziehen k true true ⟨2027, 2, 2⟩ = some .nein ∧
    aeusserungEinzubeziehen k false true ⟨2027, 1, 10⟩ = some .nein ∧
    aeusserungEinzubeziehen k true true ⟨2027, 1, 3⟩ = some .nein ∧ erhaltungsauftrag k .ja .ja = some .ja ∧
    erhaltungsauftrag k .nein .ja = some .nein ∧
    einzelbewilligungErteilbar k .nein = some .offen ∧
    einzelbewilligungErteilbar k .ja = some .nein ∧
    einzelbewilligungErteilbar k .offen = some .offen ∧
    einzelbewilligungUnwirksam k none ⟨2030, 1, 4⟩ = some .nein ∧
    einzelbewilligungUnwirksam k none ⟨2030, 1, 8⟩ = some .ja ∧
    einzelbewilligungUnwirksam k (some ⟨2029, 12, 1⟩) ⟨2031, 1, 1⟩ = some .nein := by decide +kernel

/-- §§ 12 und 16. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    erhaltungspflicht t true true .nein .ja .ja = some .ja ∧ erhaltungspflicht t true false .nein .ja .ja = some .nein ∧
    erhaltungspflicht t true false .ja .ja .ja = some .ja ∧ erhaltungspflicht t false true .ja .ja .ja = some .nein ∧
    erhaltungspflicht t true true .ja .ja .offen = some .offen ∧
    innenaenderungZulaessig t true .nein .nein = some .offen ∧ innenaenderungZulaessig t true .nein .ja = some .nein ∧
    innenaenderungZulaessig t false .ja .ja = some .offen ∧
    besichtigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein := by decide +kernel

/-- Grenztag des Geltungsbeginns: am 31. Juli 2025 nichts geregelt. -/
theorem sbg_verfahren_vor_geltungsbeginn_keine_antwort :
    zuVerhindern ⟨2025, 7, 31⟩ .sonstiges .ja .ja = none ∧ behebung ⟨2025, 7, 31⟩ true true true = none ∧
    verlaengern ⟨2025, 7, 31⟩ ⟨2025, 7, 31⟩ ⟨2026, 1, 1⟩ false false .nein .nein .nein = none ∧
    entfernenDarf ⟨2025, 7, 31⟩ (.abgelaufen false) false = none ∧
    einzelbewilligungUnwirksam ⟨2025, 7, 31⟩ none ⟨2030, 1, 1⟩ = none ∧
    entfernenDarf ⟨2025, 8, 1⟩ (.abgelaufen false) false = some .ja := by decide +kernel

end AustrianLawLean.SbgOBG.Verfahren
