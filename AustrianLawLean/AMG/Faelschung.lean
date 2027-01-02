import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittelfälschung: Strafen, Einziehung und Zoll (§§ 82b, 82c, 82d AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 82b (`NOR40256853`), § 82c (`NOR40148037`), § 82d (`NOR40203741`).

Zitate:
* **§ 82b Abs 1:** „Wer Arzneimittel, Wirkstoffe oder Hilfsstoffe mit dem Vorsatz fälscht (§ 1 Abs. 24 und 25), dass sie einem anderen überlassen werden, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 82b Abs 8:** „Wer einen anderen dazu verleitet oder sonst dazu beiträgt, dass dieser ihm oder einem Angehörigen (§ 72 StGB) gefälschte Arzneimittel verschafft, damit sie bei ihm oder dem Angehörigen
  angewendet werden, ist nach Abs. 1 bis 7 nicht zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit „AMG §N“ und „AMG 1983 §N“ bei Justiz, VwGH und VfGH, nur in den Rechtssätzen (nicht in den Entscheidungstexten). Für §§ 82b, 82c und 82d keine Treffer.

## Spannungen

### § 82b Abs 4: „Ebenso“ ohne ausdrückliche Bezugsstrafe

**Art:** Wortlaut. **Wortlaut:** Abs 4 „Ebenso ist zu bestrafen“ steht nach Abs 3 (fünf Jahre); Abs 2 verweist mit demselben Wort auf Abs 1 (drei Jahre). **Rechtsprechung:** keine gelesen. **Modell:** fünf Jahre
(Lesart: Bezug auf den unmittelbar vorangehenden Abs 3; sonst ginge Abs 4 ins Leere, weil Abs 1 und 2 ohnehin drei Jahre vorsehen).

## Annahmen

* **Vorsatz:** Ob der jeweils nötige Vorsatz vorliegt, wird eingegeben. Auf das Überlassen an einen anderen muss er sich beim Fälschen (Abs 1) und beim Vorrätighalten, Aus- und Einführen (Abs 2) richten; beim Anbieten, Verschaffen und
  Überlassen verlangt Abs 2 das nicht eigens, dort genügt der allgemeine Vorsatz des § 7 Abs 1 StGB. Ohne Vorsatz ist § 82b nicht erfüllt. Ob eine andere Vorschrift greift, sagt das Modell nicht.
* **Abs 8:** Er befreit nur, wenn die Beschaffung Arzneimittel zur Anwendung bei der Person selbst oder einem Angehörigen betrifft, nicht Wirkstoffe oder Hilfsstoffe, und nur für das Verleiten oder Beitragen. Wer daneben selbst fälscht oder an Dritte weitergibt, ist dafür eigens zu beurteilen.
* **Besondere Folge (Abs 6):** Dass der Täter die Folge wenigstens fahrlässig herbeigeführt hat (§ 7 Abs 2 StGB), setzt die Eingabe voraus.

## Nicht modelliert

* @nicht-modelliert p82c/abs2/satz1: Verfahren nach §§ 443 bis 446 StPO.
* @nicht-modelliert p82c/abs2/satz2: Behandlung als allgemein verbotene Gegenstände für die Anwendung der StPO.
* @nicht-modelliert p82d/abs1/satz2: Bericht der Zollorgane an die Staatsanwaltschaft; folgt unmittelbar auf jede Sicherstellung, ohne eigene Voraussetzung.
* @nicht-modelliert p82d/abs2: Datenverarbeitung der Zollbehörden; Ermächtigung ohne eigene Grenze außer der Erforderlichkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82b–82d AMG: Fälschung von Arzneimitteln (bis drei, fünf, zehn, fünfzehn Jahre), Selbstbeschaffung straffrei, Einziehung, Sicherstellung durch den Zoll | `amg_faelschung_strafrahmen`, `amg_selbstbeschaffung_straffrei`

namespace AustrianLawLean.AMG.Faelschung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Die Tathandlungen des § 82b. -/
inductive Handlung where
  /-- Abs 1: Arzneimittel, Wirkstoffe oder Hilfsstoffe fälschen. -/
  | faelschen
  /-- Abs 2: Gefälschte Ware anbieten, verschaffen, überlassen oder zum Überlassen vorrätig halten, aus- oder einführen. -/
  | handeln
  /-- Abs 7: Handelspackung oder Dokument fälschen oder verfälschen. -/
  | dokumentFaelschen
  deriving DecidableEq, Repr

/-- Strafe nach § 82b. -/
inductive Strafe where
  /-- Nach § 82b nicht zu bestrafen. -/
  | keineNach82b
  /-- Freiheitsstrafe bis zu so vielen Jahren. -/
  | bisJahre (jahre : Nat)
  /-- Freiheitsstrafe von bis. -/
  | vonBisJahre (von_ bis : Nat)
  deriving DecidableEq, Repr

/-- Umstände der Tat. -/
structure Umstaende where
  /-- Der für die Handlung nötige Vorsatz liegt vor (siehe Annahmen: nicht jede Handlung des Abs 2 verlangt den Vorsatz auf das Überlassen; bei Dokumenten deren Verwendung dafür). -/
  vorsatz : Bool
  /-- Der Täter ist Arzt, Zahnarzt, Tierarzt, Apotheker, Dentist oder Hebamme und begeht die Tat als solcher. -/
  heilberuf : Bool
  /-- Absicht, sich durch wiederkehrende Begehung eine fortlaufende Einnahme zu verschaffen. -/
  fortlaufendeEinnahme : Bool
  /-- Schon einmal wegen einer solchen Straftat verurteilt. -/
  vorverurteilt : Bool
  /-- Folge: Tod eines Menschen oder schwere Körperverletzungen einer größeren Zahl von Menschen. -/
  todOderVieleSchwerVerletzt : Bool
  /-- Abs 8: Die Tat besteht nur darin, dass die Person einen anderen dazu gebracht oder dabei unterstützt hat, ihr oder einem Angehörigen gefälschte Arzneimittel zu verschaffen, damit sie dort angewendet werden. -/
  fuerEigeneAnwendung : Bool
  deriving DecidableEq, Repr

/-- § 82b: Welcher Strafrahmen gilt? Abs 8 geht vor; Abs 6 ist der höchste Rahmen; Dokumentfälschung (Abs 7) bleibt bei einem Jahr.
    * @key p82b/abs1
    * @key p82b/abs2
    * @key p82b/abs3
    * @key p82b/abs4
    * @key p82b/abs5
    * @key p82b/abs6
    * @key p82b/abs7
    * @key p82b/abs8 -/
def strafe (h : Handlung) (u : Umstaende) : Strafe :=
  if u.fuerEigeneAnwendung then .keineNach82b
  else if !u.vorsatz then .keineNach82b
  else match h with
    | .dokumentFaelschen => .bisJahre 1
    | _ =>
      if u.todOderVieleSchwerVerletzt then .vonBisJahre 5 15
      else if u.fortlaufendeEinnahme && u.vorverurteilt then (if u.heilberuf then .bisJahre 10 else .bisJahre 5)
      else if u.heilberuf then .bisJahre 5
      else .bisJahre 3

/-- § 82c Abs 1: Sind gefälschte Gegenstände einzuziehen, wenn niemand verfolgt oder verurteilt werden kann? Ja, außer ein rechtmäßiger Verwendungszweck ist glaubhaft gemacht und es besteht Gewähr, dass nichts in Verkehr gebracht wird.
    Kann jemand verfolgt werden oder gilt schon § 26 StGB, ist dieser Absatz nicht der Weg.
    * @key p82c/abs1 -/
def einziehungOhneTaeter (verfolgbar stgbEinziehung : Bool) (zweckGlaubhaft gewaehrNichtInVerkehr : Wertung) : Wertung :=
  if verfolgbar || stgbEinziehung then .offen else Wertung.nicht (Wertung.und zweckGlaubhaft gewaehrNichtInVerkehr)

/-- Stand der Sicherstellung durch den Zoll. -/
inductive Zoll where
  /-- Nach § 82d besteht keine Befugnis erkennbar. -/
  | keineBefugnis
  /-- Sicherstellung; der Staatsanwaltschaft ist unverzüglich zu berichten. -/
  | sichergestellt
  /-- Die Staatsanwaltschaft verneint die Voraussetzungen: sogleich aufzuheben. -/
  | aufzuheben
  deriving DecidableEq, Repr

/-- § 82d Abs 1: Was gilt für die Sicherstellung durch Zollorgane? `staVerneintVoraussetzungen`: Die Staatsanwaltschaft hat erklärt, dass die Voraussetzungen des § 110 StPO fehlen.
    * @key p82d/abs1/satz1
    * @key p82d/abs1/satz3 -/
def zollSicherstellung (tatsachenFuerFaelschung befoerdertNachOderAusOesterreich staVerneintVoraussetzungen : Bool) : Zoll :=
  if !(tatsachenFuerFaelschung && befoerdertNachOderAusOesterreich) then .keineBefugnis
  else if staVerneintVoraussetzungen then .aufzuheben else .sichergestellt

private def nur (f : Umstaende → Umstaende) : Umstaende := f ⟨true, false, false, false, false, false⟩

/-- Die Rahmen: drei Jahre im Grundfall, fünf für Heilberufe und für Wiederholungstäter mit Erwerbsabsicht, zehn für beides, fünf bis fünfzehn bei Tod oder vielen Schwerverletzten, ein Jahr für Dokumente. -/
theorem amg_faelschung_strafrahmen :
    strafe .faelschen (nur id) = .bisJahre 3 ∧ strafe .handeln (nur id) = .bisJahre 3 ∧
    strafe .faelschen (nur (fun u => { u with heilberuf := true })) = .bisJahre 5 ∧
    strafe .handeln (nur (fun u => { u with fortlaufendeEinnahme := true, vorverurteilt := true })) = .bisJahre 5 ∧
    strafe .handeln (nur (fun u => { u with fortlaufendeEinnahme := true })) = .bisJahre 3 ∧
    strafe .handeln (nur (fun u => { u with vorverurteilt := true })) = .bisJahre 3 ∧
    strafe .handeln (nur (fun u => { u with fortlaufendeEinnahme := true, vorverurteilt := true, heilberuf := true })) = .bisJahre 10 ∧
    strafe .faelschen (nur (fun u => { u with todOderVieleSchwerVerletzt := true })) = .vonBisJahre 5 15 ∧
    strafe .dokumentFaelschen (nur (fun u => { u with heilberuf := true })) = .bisJahre 1 ∧
    strafe .faelschen (nur (fun u => { u with vorsatz := false })) = .keineNach82b := by decide

/-- Wer sich gefälschte Arzneimittel zur eigenen Anwendung verschaffen lässt, ist nach § 82b nicht zu bestrafen. -/
theorem amg_selbstbeschaffung_straffrei (h : Handlung) (v w x y z : Bool) : strafe h ⟨v, w, x, y, z, true⟩ = .keineNach82b := by
  cases h <;> simp [strafe]

/-- Einziehung und Zoll. -/
theorem amg_einziehung_und_zoll :
    einziehungOhneTaeter false false .ja .ja = .nein ∧ einziehungOhneTaeter false false .ja .nein = .ja ∧ einziehungOhneTaeter false false .nein .ja = .ja ∧
    einziehungOhneTaeter false false .ja .offen = .offen ∧ einziehungOhneTaeter true false .nein .nein = .offen ∧ einziehungOhneTaeter false true .nein .nein = .offen ∧
    zollSicherstellung true true false = .sichergestellt ∧ zollSicherstellung true true true = .aufzuheben ∧
    zollSicherstellung false true false = .keineBefugnis ∧ zollSicherstellung true false false = .keineBefugnis := by decide

end AustrianLawLean.AMG.Faelschung
