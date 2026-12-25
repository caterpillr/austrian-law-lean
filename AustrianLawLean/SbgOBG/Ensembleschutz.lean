import AustrianLawLean.SbgOBG.Bewilligung

/-!
# Salzburger Ortsbildschutzgesetz 1999: Ensembleschutz in der Stadt Salzburg

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 25. Dezember 2026. § 29 (`LSB40000211`), § 30
(`LSB40010340`), § 31 (`LSB40000213`), § 32 (`LSB40006177`), § 33 (`LSB40010341`), § 34 (`LSB40000216`).

Zitate:
* **§ 30 Abs 2 Sätze 1 und 4:** „Bauten im Ensembleschutzgebiet, für die gemäß § 59 Abs. 1 ROG 2009 ein Erhaltungsgebot gilt,
  gelten jedenfalls als charakteristische Bauten im Sinn des Abs. 1.“ „Bis zu der den Bau betreffenden Feststellung, längstens
  aber bis zum Ablauf der vorstehend bestimmten Frist gilt dieser als charakteristischer Bau“.
* **§ 30 Abs 3:** „Charakteristische Bauten und Bauteile, für die ein Erhaltungsgebot gemäß Abs. 1 gilt, dürfen nur beseitigt
  werden, wenn deren Instandhaltung nicht allgemein wirtschaftlich vertretbar erscheint. Nicht unter das Verbot fällt ein Abbruch
  solcher Bauten aus Gründen der Einsturzgefahr oder dann, wenn die Behebung der Baufälligkeit technisch unmöglich ist.“
* **§ 30 Abs 4:** „Änderungen an charakteristischen Bauten sind nur insoweit zulässig, als sie oder die von ihnen erfassten
  Bauteile oder Einzelheiten des Baues einschließlich der Bauhöhe und Proportionen für das charakteristische Gepräge des
  Orts- oder Stadtbildes ohne Bedeutung sind und sie sich in die äußere Gestalt des charakteristischen Baues und in das Orts- oder
  Stadtbild harmonisch einfügen.“
* **§ 31 Abs 1:** „sowie im Orts- oder Stadtbild wahrnehmbare Änderungen eines charakteristischen Baues einschließlich aller
  größeren Instandsetzungsmaßnahmen“.
* **§ 32 Abs 2:** „nur festgelegt und eine Baubewilligung nur erteilt werden, wenn sichergestellt erscheint, dass die Maßnahme dem
  Erfordernis des Abs. 1 entspricht.“
* **§ 34 Abs 2:** „ist abweichend von § 5 Abs. 1 erster Satz zu untersagen, wenn dadurch das geschützte Orts- oder Stadtbild
  beeinträchtigt oder seine Wahrnehmbarkeit erheblich vermindert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 30 Abs 2: Ist die dreijährige Frist ohne Feststellung abgelaufen, endet die Fiktion; ob der Bau dann charakteristisch ist, sagt
  die Bestimmung nicht (`offen`). Eine ergangene Feststellung gilt, auch wenn sie nach der Frist erging. Fällt das Fristende auf
  einen freien Tag, ist der Tag danach `offen`.
* § 30 Abs 3 Satz 2 nennt nur den Abbruch ‚solcher Bauten‘, nicht die Beseitigung einzelner Bauteile.

## Geltungsbeginn

Wie in `SbgOBG.Bewilligung` (`SbgOBG.Bewilligung.geltungsbeginn`, 1. August 2025), vorsichtshalber auch für die älteren
Fassungen dieses Abschnitts. Vor diesem Tag geben alle Funktionen `none`. Gelesen: §§ 39 bis 41 (Inkrafttreten und Übergang).

## Rechtsprechung

Abgefragt am 25. 12. 2026 bei `Vwgh`: `OrtsbildschutzG Slbg 1999 §30` 0 Treffer.

## Befunde

* **Das Erhaltungsgebot nach dem Raumordnungsgesetz schlägt die Bezeichnung als nicht charakteristisch**
  (`erhaltungsgebot_schlaegt_bezeichnung`).
* **Ohne Feststellung zählt ein nicht nach § 29 Abs 2 bezeichneter Bau drei Jahre lang als charakteristisch** (`bis_fristende_charakteristisch`).
* **Die Einsturzgefahr hilft nur beim Abbruch des Baues, nicht beim Entfernen eines Bauteils** (`bauteil_keine_einsturzausnahme`).

## Nicht modelliert

* § 29 Abs 1 (Erlassung der Verordnung durch den Gemeinderat) und die Wirkung außerhalb des Schutzgebiets.
* § 31 Abs 2 (Baugebrechen nach dem Baupolizeigesetz) und Abs 3 (Unterlassungs- und Behebungspflicht) sind Verweise auf das
  Baupolizeigesetz; § 33 letzter Satz (§ 8b BauPolG).
* § 34 Abs 1 (§ 15 Abs 1 bis 3 sinngemäß für Flächen und Anlagen), § 34 Abs 2 Satz 2 auch für Ankündigungsanlagen (dieselbe
  Voraussetzung), § 35 (Förderung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31, 32, 33, 34 Salzburger Ortsbildschutzgesetz 1999 | `erhaltungsgebot_schlaegt_bezeichnung`, `bauteil_keine_einsturzausnahme`

namespace AustrianLawLean.SbgOBG.Ensembleschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SbgOBG.Bewilligung (geltend geltungsbeginn)

/-- Was über einen Bau im Ensembleschutzgebiet bekannt ist (§ 29 Abs 2, § 30 Abs 2). -/
structure Bau where
  /-- Erhaltungsgebot nach § 59 Abs 1 ROG 2009. -/
  erhaltungsgebotRog : Bool
  /-- Die Verordnung erfasst nur diesen einen Bau. -/
  verordnungNurDieser : Bool
  /-- In der Verordnung nach § 29 Abs 2 als jedenfalls nicht charakteristisch bezeichnet. -/
  bezeichnetAlsNicht : Bool
  /-- Ergebnis der Feststellung der Baubehörde, `none`: noch keine. -/
  feststellung : Option Bool

/-- § 30 Abs 2: Gilt der Bau am Tag `heute` als charakteristisch? `verordnungSeit`: Inkrafttreten der Verordnung. `none`: `heute`
vor `geltungsbeginn` oder vor dem Inkrafttreten der Verordnung. -/
def charakteristisch (b : Bau) (verordnungSeit heute : Datum) : Option Wertung :=
  if Datum.lt heute verordnungSeit then none else geltend heute <|
    if b.erhaltungsgebotRog || b.verordnungNurDieser then .ja
    else if b.bezeichnetAlsNicht then .nein
    else match b.feststellung with
      | some f => Wertung.ofBool f
      | none =>
        match rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre verordnungSeit 3) heute with
        | .ja => .ja
        | _ => .offen

/-- **Jedenfalls:** Ein Erhaltungsgebot nach dem Raumordnungsgesetz macht den Bau charakteristisch, gleich was die Verordnung
bezeichnet oder die Baubehörde festgestellt hat. -/
theorem erhaltungsgebot_schlaegt_bezeichnung (b : Bau) (v h : Datum) (hr : b.erhaltungsgebotRog = true)
    (hv : ¬ Datum.lt h v = true) (hg : ¬ h.toTag < geltungsbeginn.toTag) : charakteristisch b v h = some .ja := by
  unfold charakteristisch geltend
  rw [ite_eq_right hv, ite_eq_right hg, hr]
  rfl

/-- **Drei Jahre Schonfrist:** Ohne Feststellung und ohne Bezeichnung nach § 29 Abs 2 gilt der Bau bis zum Fristende als charakteristisch. -/
theorem bis_fristende_charakteristisch (b : Bau) (v h : Datum) (hb : b.bezeichnetAlsNicht = false) (hf : b.feststellung = none)
    (hv : ¬ Datum.lt h v = true) (hg : ¬ h.toTag < geltungsbeginn.toTag)
    (hfr : rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre v 3) h = .ja) : charakteristisch b v h = some .ja := by
  unfold charakteristisch geltend
  rw [ite_eq_right hv, ite_eq_right hg, hb, hf, hfr]
  cases b.erhaltungsgebotRog <;> cases b.verordnungNurDieser <;> rfl

/-- § 30 Abs 1: Ist der Bauteil eines Baues im Ensembleschutzgebiet zu erhalten? Die äußere Gestalt charakteristischer Bauten;
nicht in Erscheinung tretende Teile, soweit es für die äußere Gestalt erforderlich ist. `none`: vor `geltungsbeginn`. -/
def erhaltungspflichtCharakteristisch (stichtag : Datum) (charakteristisch : Wertung) (sichtbar : Bool)
    (erforderlichFuerAeusseres : Wertung) : Option Wertung :=
  geltend stichtag (Wertung.und charakteristisch (if sichtbar then .ja else erforderlichFuerAeusseres))

/-- Was soll beseitigt werden? -/
inductive Beseitigung where
  /-- Der ganze Bau wird abgebrochen. -/
  | abbruchBau
  /-- Ein Bauteil, für den ein Erhaltungsgebot gilt. -/
  | bauteil
  deriving DecidableEq, Repr

/-- § 30 Abs 3: Fällt die Beseitigung eines charakteristischen Baues oder Bauteils nicht unter das Verbot (`ja` ersetzt die
Bewilligung nach § 31 Abs 1 nicht)? Nur wenn die Instandhaltung nicht allgemein
wirtschaftlich vertretbar erscheint; der Abbruch des Baues auch bei Einsturzgefahr oder technisch unbehebbarer Baufälligkeit.
`none`: vor `geltungsbeginn`. -/
def ausserhalbBeseitigungsverbot (stichtag : Datum) (was : Beseitigung) (instandhaltungUnvertretbar einsturzgefahr technischUnmoeglich : Wertung) :
    Option Wertung :=
  geltend stichtag <|
    match was with
    | .abbruchBau => Wertung.oder instandhaltungUnvertretbar (Wertung.oder einsturzgefahr technischUnmoeglich)
    | .bauteil => instandhaltungUnvertretbar

/-- **Bauteil ohne Einsturzausnahme:** Die Einsturzgefahr ändert beim einzelnen Bauteil nichts. -/
theorem bauteil_keine_einsturzausnahme (stichtag : Datum) (u e f t : Wertung) :
    ausserhalbBeseitigungsverbot stichtag .bauteil u e t = ausserhalbBeseitigungsverbot stichtag .bauteil u f t := rfl

/-- § 30 Abs 4: Ist die Änderung zulässig? Nur wenn ohne Bedeutung für das Gepräge **und** harmonisch eingefügt („nur insoweit …“:
notwendige Bedingung, `nein` oder `offen`). `none`: vor `geltungsbeginn`. -/
def aenderungZulaessig (stichtag : Datum) (ohneBedeutung fuegtSichEin : Wertung) : Option Wertung :=
  geltend stichtag (match Wertung.und ohneBedeutung fuegtSichEin with | .nein => .nein | _ => .offen)

/-- § 31 Abs 1: Bedarf es einer Bewilligung der Baubehörde? Beseitigung erhaltener Bauteile (auch Abbruch) und im Orts- oder
Stadtbild wahrnehmbare Änderungen eines charakteristischen Baues („jedenfalls“). `none`: vor `geltungsbeginn` oder § 31
sagt dazu nichts (nicht charakteristisch, oder weder Beseitigung noch wahrnehmbare Änderung). -/
def baubewilligungNoetig (stichtag : Datum) (charakteristisch beseitigt aenderungWahrnehmbar : Bool) : Option Bool :=
  geltend stichtag (if charakteristisch && (beseitigt || aenderungWahrnehmbar) then some true else none) |>.join

/-- § 32 Abs 2: Darf für Neubauten, Erneuerung, Zu- und Aufbauten bewilligt werden? Nur wenn die harmonische Einfügung
sichergestellt erscheint (notwendige Bedingung: `nein` oder `offen`). `none`: vor
`geltungsbeginn`. -/
def neubauBewilligen (stichtag : Datum) (sichergestellt : Wertung) : Option Wertung :=
  geltend stichtag (match sichergestellt with | .nein => .nein | _ => .offen)

/-- Muss die Baubehörde den Gestaltungsbeirat befassen? -/
inductive Beirat where
  | pflicht
  /-- Bei anderen baulichen Maßnahmen: „kann“. -/
  | darf
  | entfaellt
  deriving DecidableEq, Repr

/-- § 33: Ansuchen um Baubewilligung nach § 2 Abs 1 Z 1 BauPolG (`hauptfall`), das nicht nach § 8 Abs 1 BauPolG abzuweisen ist:
Pflicht; sonstige Maßnahmen: darf. `none`: vor `geltungsbeginn`. -/
def gestaltungsbeirat (stichtag : Datum) (hauptfall abzuweisen : Bool) : Option Beirat :=
  geltend stichtag (if hauptfall then (if abzuweisen then .entfaellt else .pflicht) else .darf)

/-- § 34 Abs 2: Ist die Ankündigung zu Reklamezwecken (auch eine nicht nur geringfügige Änderung) im Ensembleschutzgebiet zu
untersagen? `none`: vor `geltungsbeginn`. -/
def ankuendigungZuUntersagen (stichtag : Datum) (beeintraechtigt wahrnehmbarkeitErheblichVermindert : Wertung) : Option Wertung :=
  geltend stichtag (Wertung.oder beeintraechtigt wahrnehmbarkeitErheblichVermindert)

/-! ## Grenzfälle -/

/-- Bau ohne besonderes Merkmal in einer Verordnung, die seit dem 4. Jänner 2027 gilt: bis 4. Jänner 2030 charakteristisch, am
Montag, 7. Jänner 2030, ist der Ausgang offen. -/
example : let b : Bau := ⟨false, false, false, none⟩
    let v : Datum := ⟨2027, 1, 4⟩
    charakteristisch b v ⟨2030, 1, 4⟩ = some .ja ∧ charakteristisch b v ⟨2030, 1, 7⟩ = some .offen ∧
    charakteristisch { b with feststellung := some false } v ⟨2027, 6, 1⟩ = some .nein ∧
    charakteristisch { b with feststellung := some true } v ⟨2033, 6, 1⟩ = some .ja ∧
    charakteristisch { b with bezeichnetAlsNicht := true } v ⟨2027, 6, 1⟩ = some .nein ∧
    charakteristisch { b with verordnungNurDieser := true, bezeichnetAlsNicht := true } v ⟨2033, 6, 1⟩ = some .ja := by
  decide +kernel

example : charakteristisch ⟨true, false, true, some false⟩ ⟨2027, 1, 4⟩ ⟨2040, 1, 1⟩ = some .ja :=
  erhaltungsgebot_schlaegt_bezeichnung _ _ _ rfl (by decide +kernel) (by decide +kernel)

example : charakteristisch ⟨false, false, false, none⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = some .ja :=
  bis_fristende_charakteristisch _ _ _ rfl rfl (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- §§ 30 Abs 3 und 4 bis 34. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    ausserhalbBeseitigungsverbot t .abbruchBau .nein .ja .nein = some .ja ∧ ausserhalbBeseitigungsverbot t .bauteil .nein .ja .nein = some .nein ∧
    ausserhalbBeseitigungsverbot t .abbruchBau .nein .nein .ja = some .ja ∧ ausserhalbBeseitigungsverbot t .bauteil .ja .nein .nein = some .ja ∧
    ausserhalbBeseitigungsverbot t .abbruchBau .offen .nein .nein = some .offen ∧
    aenderungZulaessig t .ja .ja = some .offen ∧ aenderungZulaessig t .ja .nein = some .nein ∧
    aenderungZulaessig t .nein .ja = some .nein ∧
    baubewilligungNoetig t true false true = some true ∧ baubewilligungNoetig t true false false = none ∧
    baubewilligungNoetig t false true true = none ∧ erhaltungspflichtCharakteristisch t .ja true .nein = some .ja ∧
    erhaltungspflichtCharakteristisch t .ja false .nein = some .nein ∧
    neubauBewilligen t .offen = some .offen ∧ gestaltungsbeirat t true false = some .pflicht ∧
    gestaltungsbeirat t true true = some .entfaellt ∧ gestaltungsbeirat t false false = some .darf ∧
    ankuendigungZuUntersagen t .nein .ja = some .ja ∧ ankuendigungZuUntersagen t .nein .nein = some .nein := by decide +kernel

example : ausserhalbBeseitigungsverbot ⟨2027, 1, 4⟩ .bauteil .nein .ja .nein = ausserhalbBeseitigungsverbot ⟨2027, 1, 4⟩ .bauteil .nein .nein .nein :=
  bauteil_keine_einsturzausnahme _ _ _ _ _

/-- Grenztag des Geltungsbeginns. -/
theorem sbg_ensemble_vor_geltungsbeginn_keine_antwort :
    charakteristisch ⟨true, false, false, none⟩ ⟨2020, 1, 1⟩ ⟨2025, 7, 31⟩ = none ∧
    ausserhalbBeseitigungsverbot ⟨2025, 7, 31⟩ .abbruchBau .ja .ja .ja = none ∧ ankuendigungZuUntersagen ⟨2025, 7, 31⟩ .ja .ja = none ∧
    ankuendigungZuUntersagen ⟨2025, 8, 1⟩ .ja .ja = some .ja := by decide +kernel

end AustrianLawLean.SbgOBG.Ensembleschutz
