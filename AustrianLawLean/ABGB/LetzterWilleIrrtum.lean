import AustrianLawLean.Grundlagen.Wertung

/-!
# Irrtum des Verstorbenen: wesentlicher Irrtum, falsche Bezeichnung, Motivirrtum (§§ 570, 571, 572 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 570 (`NOR40172849`, „Wesentlicher Irrtum“), § 571 (`NOR40172850`, „Falsche Bezeichnung“), § 572 (`NOR40172851`, „Motivirrtum“). Die übrigen Voraussetzungen der Gültigkeit (§§ 564, 565, 567, 575, 576, 601) stehen in `ABGB.LetzterWilleVoraussetzungen`, der Irrtum bei Verträgen in `ABGB.Irrtum`.

Zitate:
* **§ 570 ABGB:** „Ein wesentlicher Irrtum des Verstorbenen macht die Anordnung ungültig. Der Irrtum ist insbesondere wesentlich, wenn der Verstorbene die bedachte Person oder die zugewendete Sache verfehlt hat.“
* **§ 571 ABGB:** „Wenn sich zeigt, dass der Verstorbene die bedachte Person oder die zugewendete Sache nur unrichtig benannt oder beschrieben hat, ist die Verfügung gültig.“
* **§ 572 ABGB:** „Auch wenn sich der vom Verstorbenen angegebene Beweggrund als falsch herausstellt, bleibt die Verfügung gültig, es sei denn, dass sein Wille einzig und allein auf diesem irrigen Beweggrund beruht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 570 (2 Treffer) und § 571 (1 Treffer): alle gelesen; § 572 (20 Treffer): die ersten zehn gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 570, OGH RS0012431** (`ECLI:AT:OGH0002:1986:RS0012431`): »Ein im Irrtum vorgenommenes Rechtsgeschäft ist dann nicht mehr anfechtbar, wenn die irrig angenommenen Sachlage nachträglich doch noch rechtzeitig - im Falle letztwilliger Verfügungen also im Zeitpunkt des Todes des Erblasser - eingetreten ist.« Siehe Spannungen.
* **§§ 570, 571, OGH RS0015408** (`ECLI:AT:OGH0002:1964:RS0015408`, 1964): »Ein allein auf Gedächtnislücken des Erblassers beruhendes Verkennen des tatsächlichen Umfanges des frei verfügbaren Vermögens durch den Testator ist als ein Fall der irrtümlichen Bezeichnung ( falsa demonstratio ) im Sinne des § 571 ABGB anzusehen.« Das Modell führt es als Einordnung (`gedaechtnisluecke_ist_falsche_bezeichnung`).
* **§ 572, OGH RS0012445** (`ECLI:AT:OGH0002:1978:RS0012445`): »War der irrtümliche Beweggrund der einzige, so macht der Nachweis des Irrtums die letztwillige Verfügung ungültig. Der Nachweis des ursächlichen Zusammenhangs zwischen einer irrtümlichen Vorstellung des Erblassers und der letztwilligen Verfügung reicht hingegen nicht aus.« **RS0012420** (`ECLI:AT:OGH0002:1979:RS0012420`, 14 Entscheidungen, zuletzt 2026): Ein Irrtum im Beweggrund mache die Verfügung nur ungültig, wenn erweislich sei, dass der Wille des Erblassers »einzig und allein« darauf beruhte. **RS0012443** (`ECLI:AT:OGH0002:1968:RS0012443`): »Der das Testament bestreitende Kläger hat zu beweisen, dass einzig und allein das irrige Motiv für die Willensbildung des Erblassers maßgeblich war.« Das Modell führt es als Eingabe, ob die Ausschließlichkeit erwiesen ist.
* **§ 572, OGH RS0132880** (`ECLI:AT:OGH0002:2019:RS0132880`, 4 Entscheidungen, zuletzt 2026): »Zur Beachtlichkeit eines Motivirrtums iSd § 572 ABGB (sowohl idF vor dem ErbRÄG 2015 als auch idF ErbRÄG 2015) ist es nicht notwendig, dass der Erblasser (Verstorbene) seinen Beweggrund in der letztwilligen Verfügung ‚angegeben‘ hat.« Siehe Spannungen. **RS0012432** (`ECLI:AT:OGH0002:1984:RS0012432`): »Auch Motivirrtümer über Zukünftiges können erheblich sein.« **RS0153228** (`ECLI:AT:OGH0002:2026:RS0153228`, 2Ob111/26a, 15. 9. 2026): »Die Regeln über den Irrtum (§§ 570 bis 572 ABGB) sind auch auf den Widerruf einer letztwilligen Verfügung anzuwenden.« Hier nicht modelliert (Widerruf durch Vernichten: `ABGB.TestamentZerstoerung`).
* **§ 572, Schenkung (OGH RS0012441, RS0012446, RS0037212, RS0012439):** gelesen; sie betreffen die Anfechtung unentgeltlicher Rechtsgeschäfte unter Lebenden wegen Motivirrtums (§ 901). Nicht modelliert (siehe `ABGB.Irrtum`).

## Spannungen

### § 572: Der Wortlaut nennt den „angegebenen“ Beweggrund, die Rechtsprechung verlangt die Angabe nicht
**Art:** Ergänzung

**Wortlaut:** § 572 „Auch wenn sich der vom Verstorbenen angegebene Beweggrund als falsch herausstellt, bleibt die Verfügung gültig, es sei denn, dass sein Wille einzig und allein auf diesem irrigen Beweggrund beruht hat.“ (`NOR40172851`)

**Rechtsprechung:** OGH RS0132880 (2Ob41/19x u. a., zuletzt 2Ob111/26a, 15. 9. 2026): »Zur Beachtlichkeit eines Motivirrtums iSd § 572 ABGB (sowohl idF vor dem ErbRÄG 2015 als auch idF ErbRÄG 2015) ist es nicht notwendig, dass der Erblasser (Verstorbene) seinen Beweggrund in der letztwilligen Verfügung ‚angegeben‘ hat.«

**Modell:** `gueltigkeit` mit der Lesart Wortlaut der Angabe trifft für einen nicht angegebenen Beweggrund keine Aussage (none); mit der Lesart Rechtsprechung gilt die Regel auch ohne Angabe (`lesarten_angabe_weichen_nur_ab`).

### § 570: Der Wortlaut lässt den wesentlichen Irrtum zur Ungültigkeit führen, die Rechtsprechung lässt ihn mit späterem Eintritt der Sachlage entfallen
**Art:** Einschränkung

**Wortlaut:** § 570 „Ein wesentlicher Irrtum des Verstorbenen macht die Anordnung ungültig.“ (`NOR40172849`); dazu § 575 „Die Voraussetzungen der Gültigkeit einer letztwilligen Verfügung müssen bei deren Errichtung vorliegen.“ (`NOR40172852`)

**Rechtsprechung:** OGH RS0012431 (6Ob657/85, 8Ob91/22y, 7Ob31/24w, 17. 4. 2024): »Ein im Irrtum vorgenommenes Rechtsgeschäft ist dann nicht mehr anfechtbar, wenn die irrig angenommenen Sachlage nachträglich doch noch rechtzeitig - im Falle letztwilliger Verfügungen also im Zeitpunkt des Todes des Erblasser - eingetreten ist.«

**Modell:** `gueltigkeit` mit der Lesart Wortlaut der Zeit ignoriert eine später eingetretene Sachlage; mit der Lesart Rechtsprechung macht sie die Verfügung gültig (`lesarten_zeit_weichen_nur_ab`, `wortlaut_ignoriert_spaetere_sachlage`, `sachlage_heilt_irrtum`).

**Wortlautfragen, die das Modell offenlässt:**
* § 570 Satz 2 „insbesondere“: Die Verfehlung der Person oder der Sache ist nur ein Beispiel; welche weiteren Irrtümer wesentlich sind, sagt der Wortlaut nicht. Das Modell führt sie als Wertung (Eingabe `wesentlich`).
* §§ 570, 571: Wann eine Person oder Sache „verfehlt“ und wann „nur unrichtig benannt oder beschrieben“ ist, sagt der Wortlaut nicht; RS0015408 nennt einen Fall (Gedächtnislücken). Das Modell nimmt die Einordnung als Eingabe.
* § 571 „Wenn sich zeigt“: Wer das zeigen muss, sagt der Wortlaut nicht; das Modell nimmt das Ergebnis als Eingabe.
* § 572 „einzig und allein“: Die Beweislast regelt der Wortlaut nicht; RS0012443 legt sie dem Kläger auf. Das Modell nimmt als Eingabe, ob die Ausschließlichkeit erwiesen ist.
* § 572 „Beweggrund“: Ob ein Irrtum über die Zukunft ein Beweggrundirrtum ist, sagt der Wortlaut nicht; RS0012432 bejaht seine Erheblichkeit. Das Modell unterscheidet es nicht.

## Befunde

* **§ 570 Satz 2: Hat der Verstorbene die bedachte Person oder die zugewendete Sache verfehlt, ist die Anordnung ungültig, unabhängig von jeder Wertung (`verfehlt_ungueltig`).**
* **§ 571: Hat er sie nur unrichtig benannt oder beschrieben, ist die Verfügung gültig (`falsche_bezeichnung_gueltig`); das gilt nach RS0015408 für Gedächtnislücken beim Umfang des frei verfügbaren Vermögens (`gedaechtnisluecke_ist_falsche_bezeichnung`).**
* **§ 572: Ein falscher Beweggrund macht die Verfügung nur dann ungültig, wenn der Wille einzig und allein darauf beruht; Ursächlichkeit genügt nicht (`motivirrtum_gdw`, `kausalitaet_genuegt_nicht`).**
* **§ 570 Satz 1: Ob ein sonstiger Irrtum wesentlich ist, ist eine Wertung; das Ergebnis folgt ihr, auch wenn sie offen ist (`sonstiger_irrtum_folgt_wertung`).**
* **Lesarten: Die Lesarten der Angabe weichen nur bei einem nicht angegebenen Beweggrund ab (`lesarten_angabe_weichen_nur_ab`), die Lesarten der Zeit nur bei später eingetretener Sachlage und sonst ungültiger Verfügung (`lesarten_zeit_weichen_nur_ab`).**

**Annahmen:** (1) Die Einordnung des Irrtums (Verfehlen, nur unrichtige Bezeichnung, Beweggrund, sonstiger Irrtum), ob der Beweggrund angegeben wurde, ob die Ausschließlichkeit erwiesen ist und ob die irrig angenommene Sachlage bis zum Tod eingetreten ist, sind Tatsachen und Eingaben ohne Voreinstellung. (2) „Wesentlich“ (§ 570 Satz 1) ist eine Wertung (`ja`, `nein`, `offen`). (3) Nicht anwendbare Felder (etwa die Ausschließlichkeit beim Verfehlen der Person) ändern das Ergebnis nicht. (4) Das Ergebnis ist die Gültigkeit der Anordnung hinsichtlich des Irrtums: `some ja` gültig, `some nein` ungültig, `some offen` offen, `none`: Die Vorschrift trifft in der gewählten Lesart keine Aussage.

## Nicht modelliert

* Die Auslegung des Verstorbenen-Willens und die Anfechtung durch Berechtigte (Frist, Klage: nicht in diesem Paket).
* Drohung und List (§ 565: `ABGB.LetzterWilleVoraussetzungen`).
* Irrtum beim Widerruf (RS0153228; für das Vernichten der Urkunde in `ABGB.TestamentZerstoerung`) und bei Schenkung unter Lebenden (RS0012441, RS0012446, RS0037212, RS0012439).
* Der Beweis der Ausschließlichkeit im Einzelfall (RS0012443, RS0012420).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 570, 571, 572 ABGB, OGH RS0012431, RS0132880 | `motivirrtum_gdw`, `kausalitaet_genuegt_nicht`, `lesarten_angabe_weichen_nur_ab`, `lesarten_zeit_weichen_nur_ab`

namespace AustrianLawLean.ABGB.LetzterWilleIrrtum

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Worin der Verstorbene sich geirrt hat (§§ 570 bis 572). -/
inductive Abweichung where
  /-- Er hat die bedachte Person oder die zugewendete Sache verfehlt (§ 570 Satz 2). -/
  | personOderSacheVerfehlt
  /-- Er hat sie nur unrichtig benannt oder beschrieben (§ 571). -/
  | nurUnrichtigBenannt
  /-- Der angegebene Beweggrund war falsch (§ 572). -/
  | beweggrund
  /-- Ein anderer Irrtum (§ 570 Satz 1). -/
  | sonstigerIrrtum
  deriving DecidableEq, Repr

/-- Wie die Angabe des Beweggrundes bei § 572 gelesen wird (siehe Spannungen). -/
inductive LesartAngabe where
  /-- Wortlaut: „angegebenen“ Beweggrund. -/
  | wortlaut
  /-- Rechtsprechung (RS0132880): Angabe nicht notwendig. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Wie der Zeitpunkt des Irrtums bei § 570 gelesen wird (siehe Spannungen). -/
inductive LesartZeit where
  /-- Wortlaut: Ein wesentlicher Irrtum macht die Anordnung ungültig. -/
  | wortlaut
  /-- Rechtsprechung (RS0012431): Trat die irrig angenommene Sachlage bis zum Tod doch ein, entfällt die Anfechtbarkeit. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Der Irrtum des Verstorbenen. Keine Voreinstellungen. -/
structure Irrtum where
  abweichung : Abweichung
  /-- § 570 Satz 1: Ist der sonstige Irrtum wesentlich? (nur für den sonstigen Irrtum erheblich) -/
  wesentlich : Wertung
  /-- § 572: Der Wille beruhte einzig und allein auf dem irrigen Beweggrund (erwiesen). -/
  einzigUndAllein : Bool
  /-- § 572: Der Beweggrund wurde vom Verstorbenen angegeben. -/
  beweggrundAngegeben : Bool
  /-- Die irrig angenommene Sachlage ist bis zum Tod doch eingetreten (RS0012431). -/
  sachlageBisTodEingetreten : Bool
  deriving DecidableEq, Repr

/-- Gültigkeit der Anordnung nach §§ 570 bis 572 ohne den Zeitpunkt: `some ja` gültig, `some nein` ungültig, `none` keine Aussage. -/
def grund (la : LesartAngabe) (i : Irrtum) : Option Wertung :=
  match i.abweichung with
  | .personOderSacheVerfehlt => some nein
  | .nurUnrichtigBenannt => some ja
  | .sonstigerIrrtum => some (nicht i.wesentlich)
  | .beweggrund =>
    match la with
    | .wortlaut => if i.beweggrundAngegeben then some (if i.einzigUndAllein then nein else ja) else none
    | .mitRechtsprechung => some (if i.einzigUndAllein then nein else ja)

/-- Gültigkeit der Anordnung nach §§ 570 bis 572, mit der Lesart zum Zeitpunkt. -/
def gueltigkeit (lz : LesartZeit) (la : LesartAngabe) (i : Irrtum) : Option Wertung :=
  match lz with
  | .wortlaut => grund la i
  | .mitRechtsprechung => if i.sachlageBisTodEingetreten then some ja else grund la i

/-! ## Die Fälle der §§ 570 bis 572 -/

/-- **Befund (§ 570 Satz 2):** Wurde die bedachte Person oder die zugewendete Sache verfehlt, ist die Anordnung ungültig (nach dem Wortlaut). -/
theorem verfehlt_ungueltig (la : LesartAngabe) (i : Irrtum) (h : i.abweichung = .personOderSacheVerfehlt) :
    gueltigkeit .wortlaut la i = some nein := by
  simp [gueltigkeit, grund, h]

/-- **Befund (§ 571):** Wurde die Person oder Sache nur unrichtig benannt oder beschrieben, ist die Verfügung gültig, in jeder Lesart. -/
theorem falsche_bezeichnung_gueltig (lz : LesartZeit) (la : LesartAngabe) (i : Irrtum)
    (h : i.abweichung = .nurUnrichtigBenannt) : gueltigkeit lz la i = some ja := by
  cases lz <;> simp [gueltigkeit, grund, h]

/-- **Befund (§ 572):** Ein angegebener falscher Beweggrund macht die Verfügung genau dann ungültig, wenn der Wille einzig und allein
    darauf beruht (Wortlaut der Zeit, damit die spätere Sachlage keine Rolle spielt). Die Richtung „nur dann ungültig“ ist der Wortlaut „bleibt die Verfügung gültig, es sei denn“,
    die Richtung „dann ungültig“ gibt RS0012445 ausdrücklich an (»War der irrtümliche Beweggrund der einzige, so macht der Nachweis des Irrtums die letztwillige
    Verfügung ungültig«). -/
theorem motivirrtum_gdw (la : LesartAngabe) (i : Irrtum) (h : i.abweichung = .beweggrund)
    (hg : i.beweggrundAngegeben = true) :
    gueltigkeit .wortlaut la i = some nein ↔ i.einzigUndAllein = true := by
  cases la <;> cases hE : i.einzigUndAllein <;> simp [gueltigkeit, grund, h, hg, hE]

/-- **Rechtsprechung (OGH RS0012445, `ECLI:AT:OGH0002:1978:RS0012445`):** Der Nachweis des ursächlichen Zusammenhangs zwischen der irrtümlichen
    Vorstellung und der Verfügung reicht nicht aus: Beruht der Wille nicht einzig und allein auf dem irrigen Beweggrund, bleibt die Verfügung
    gültig. -/
theorem kausalitaet_genuegt_nicht (la : LesartAngabe) (i : Irrtum) (h : i.abweichung = .beweggrund)
    (hE : i.einzigUndAllein = false) (hg : la = .mitRechtsprechung ∨ i.beweggrundAngegeben = true) :
    gueltigkeit .wortlaut la i = some ja := by
  rcases hg with hg | hg <;> cases la <;> simp_all [gueltigkeit, grund]

/-- **Befund (§ 570 Satz 1):** Bei einem sonstigen Irrtum folgt das Ergebnis der Wertung „wesentlich“: wesentlich ist ungültig, nicht
    wesentlich gültig, offen bleibt offen. -/
theorem sonstiger_irrtum_folgt_wertung (la : LesartAngabe) (i : Irrtum) (h : i.abweichung = .sonstigerIrrtum) :
    gueltigkeit .wortlaut la i = some (nicht i.wesentlich) := by
  simp [gueltigkeit, grund, h]

/-- Anlass des Irrtums, soweit die Rechtsprechung ihn einordnet (OGH RS0015408). -/
inductive Anlass where
  /-- Gedächtnislücken des Testators über den Umfang des frei verfügbaren Vermögens. -/
  | gedaechtnisluecke
  /-- Jeder andere Anlass: die Einordnung steht fest. -/
  | andere (a : Abweichung)
  deriving DecidableEq, Repr

/-- Einordnung des Anlasses nach OGH RS0015408. -/
def Anlass.einordnung : Anlass → Abweichung
  | .gedaechtnisluecke => .nurUnrichtigBenannt
  | .andere a => a

/-- Der Irrtum zu einem Anlass: Die Einordnung folgt dem Anlass, die übrigen Felder sind frei. -/
def Irrtum.vonAnlass (a : Anlass) (wesentlich : Wertung) (einzigUndAllein beweggrundAngegeben sachlageBisTodEingetreten : Bool) : Irrtum :=
  ⟨a.einordnung, wesentlich, einzigUndAllein, beweggrundAngegeben, sachlageBisTodEingetreten⟩

/-- **Rechtsprechung (OGH RS0015408, `ECLI:AT:OGH0002:1964:RS0015408`):** Ein allein auf Gedächtnislücken beruhendes Verkennen des Umfangs des frei verfügbaren
    Vermögens ist ein Fall der irrtümlichen Bezeichnung (§ 571): Die Verfügung ist gültig, in jeder Lesart und gleich welche übrigen Angaben vorliegen. -/
theorem gedaechtnisluecke_ist_falsche_bezeichnung (lz : LesartZeit) (la : LesartAngabe) (w : Wertung) (e g s : Bool) :
    gueltigkeit lz la (Irrtum.vonAnlass .gedaechtnisluecke w e g s) = some ja :=
  falsche_bezeichnung_gueltig lz la _ rfl

/-- **Befund (RS0015408):** Jeder andere Anlass behält seine Einordnung. -/
theorem anderer_anlass_behaelt_einordnung (a : Abweichung) (w : Wertung) (e g s : Bool) :
    (Irrtum.vonAnlass (.andere a) w e g s).abweichung = a := rfl

/-! ## Lesarten (siehe Spannungen) -/

/-- **Befund (Lesarten der Angabe):** Die Lesarten weichen nur ab, wenn der Beweggrund nicht angegeben wurde. -/
theorem lesarten_angabe_weichen_nur_ab (i : Irrtum) :
    grund .wortlaut i ≠ grund .mitRechtsprechung i ↔ i.abweichung = .beweggrund ∧ i.beweggrundAngegeben = false := by
  cases hA : i.abweichung <;> cases hG : i.beweggrundAngegeben <;> cases hE : i.einzigUndAllein <;>
    simp [grund, hA, hG, hE]

/-- **Befund (Lesarten der Zeit):** Die Lesarten weichen nur ab, wenn die Sachlage bis zum Tod eingetreten ist und die Verfügung sonst nicht
    gültig wäre. -/
theorem lesarten_zeit_weichen_nur_ab (la : LesartAngabe) (i : Irrtum) :
    gueltigkeit .wortlaut la i ≠ gueltigkeit .mitRechtsprechung la i ↔
      i.sachlageBisTodEingetreten = true ∧ grund la i ≠ some ja := by
  cases hS : i.sachlageBisTodEingetreten <;> simp [gueltigkeit, hS]

/-- **Befund (Wortlaut der Zeit):** Eine später eingetretene Sachlage ändert nach dem Wortlaut nichts. -/
theorem wortlaut_ignoriert_spaetere_sachlage (la : LesartAngabe) (i : Irrtum) (b : Bool) :
    gueltigkeit .wortlaut la { i with sachlageBisTodEingetreten := b } = gueltigkeit .wortlaut la i := by
  simp [gueltigkeit, grund]

/-- **Rechtsprechung (OGH RS0012431, `ECLI:AT:OGH0002:1986:RS0012431`):** Ist die irrig angenommene Sachlage bis zum Tod eingetreten, ist
    die Verfügung nicht mehr anfechtbar (Lesart Rechtsprechung). -/
theorem sachlage_heilt_irrtum (la : LesartAngabe) (i : Irrtum) (h : i.sachlageBisTodEingetreten = true) :
    gueltigkeit .mitRechtsprechung la i = some ja := by
  simp [gueltigkeit, h]

/-! ## Nicht-Leerheit -/

/-- Die vier Ausgänge von `grund` werden erreicht, auch `offen` bei einem unentschiedenen sonstigen Irrtum. -/
theorem grund_beispiele :
    grund .wortlaut ⟨.personOderSacheVerfehlt, offen, false, false, false⟩ = some nein ∧
    grund .wortlaut ⟨.nurUnrichtigBenannt, offen, false, false, false⟩ = some ja ∧
    grund .wortlaut ⟨.beweggrund, offen, true, true, false⟩ = some nein ∧
    grund .wortlaut ⟨.beweggrund, offen, false, true, false⟩ = some ja ∧
    grund .wortlaut ⟨.sonstigerIrrtum, offen, false, false, false⟩ = some offen ∧
    grund .wortlaut ⟨.sonstigerIrrtum, ja, false, false, false⟩ = some nein ∧
    grund .wortlaut ⟨.sonstigerIrrtum, nein, false, false, false⟩ = some ja := by
  decide

/-- Grenzfall § 572 beidseitig: Nicht angegebener Beweggrund: Wortlaut keine Aussage, Rechtsprechung gültig oder ungültig je nach
    Ausschließlichkeit. -/
theorem nicht_angegeben_beispiele :
    grund .wortlaut ⟨.beweggrund, offen, true, false, false⟩ = none ∧
    grund .mitRechtsprechung ⟨.beweggrund, offen, true, false, false⟩ = some nein ∧
    grund .mitRechtsprechung ⟨.beweggrund, offen, false, false, false⟩ = some ja := by
  decide

/-- Grenzfall § 570 beidseitig: Dasselbe verfehlte Testament ist nach dem Wortlaut ungültig, nach der Rechtsprechung gültig, wenn die
    Sachlage bis zum Tod eintrat; trat sie nicht ein, bleibt es ungültig. -/
theorem sachlage_beispiele :
    gueltigkeit .wortlaut .wortlaut ⟨.personOderSacheVerfehlt, offen, false, true, true⟩ = some nein ∧
    gueltigkeit .mitRechtsprechung .wortlaut ⟨.personOderSacheVerfehlt, offen, false, true, true⟩ = some ja ∧
    gueltigkeit .mitRechtsprechung .wortlaut ⟨.personOderSacheVerfehlt, offen, false, true, false⟩ = some nein := by
  decide

end AustrianLawLean.ABGB.LetzterWilleIrrtum
