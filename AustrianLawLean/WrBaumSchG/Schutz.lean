import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Baumschutzgesetz: geschützter Baumbestand (§ 1) und verbotene Eingriffe (§ 3)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Dokumentnummern:
§ 1 `LWI40016878` (ab 15. 1. 2024), § 3 `LWI40005403` (ab 1. 1. 2014); § 2 (Erhaltungspflicht) `LWI40005402`.

Zitate:
* **§ 1 Abs 1:** „Zum geschützten Baumbestand im Sinne dieses Gesetzes gehören alle Bäume, das sind Laub- und
  Nadelhölzer mit einem Stammumfang von mindestens 40 cm, gemessen in 1 m Höhe vom Beginn der Wurzelverzweigung,
  einschließlich ihres ober- und unterirdischen pflanzlichen Lebensraumes.“
* **§ 1 Abs 2:** „Dieses Gesetz findet jedoch keine Anwendung auf 1. Wälder im Sinne der forstrechtlichen
  Bestimmungen; 2. Bäume, die in Baumschulen oder Gärtnereien der Erreichung des Betriebszweckes dienen; 3.
  Obstbäume, das sind: a) Echte Quitte ( Cydonia oblonga ), b) Kultur-Birne ( Pyrus communis ), c) Kultur-Apfel
  ( Malus domestica ), d) Walnuss ( Juglans regia ), e) Haselnuss ( Corylus avellana ), f) Marille ( Prunus
  armeniaca )“ […] „ausgenommen die Vogelkirsche ( Prunus avium subsp. avium ); 4. Bäume, die a) auf Grund von
  Anordnungen der Wasserrechtsbehörden zur Instandhaltung der Gewässer und des Überschwemmungsgebietes“ […]
  „entfernt werden; 5. Bäume, deren Entfernen durch die landwirtschaftlichen Produktionszwecke geboten ist; 6.
  Bäume, die in Kleingartenanlagen stocken.“
* **§ 3 Abs 1:** „Es ist verboten, 1. den in § 1 Abs. 1 bezeichneten pflanzlichen Lebensraum zum Nachteil des
  Baumbestandes für andere Zwecke zu verwenden; 2. Bäume zu fällen, auszugraben, auszuhauen, auszuziehen oder
  sonstwie zu entfernen, ausgenommen bei Vorliegen einer Bewilligung nach § 4; 3. Bäume durch chemische,
  mechanische oder andere Einwirkungen zu beschädigen, im Wuchs zu hemmen oder zum Absterben zu bringen.“
* **§ 3 Abs 2:** „Nicht verboten ist das Schneiden (Stutzen) von Bäumen, welches ohne Gefährdung ihres Bestandes
  lediglich Verschönerungs-, Veredelungs- oder Pflegezwecken dient oder aus zwingenden öffentlichen Interessen
  notwendig ist. Ebenso bleiben die Befugnisse des Nachbarn nach § 422 Allgemeines bürgerliches Gesetzbuch
  unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Rechtsprechung

Abgefragt am 25. 12. 2026 unter dem RIS-Normnamen: `ris.py judikatur "BaumschutzG Wr"` (`Vwgh` 76, `Vfgh` 4, `Lvwg` 43 nur
gezählt, `Justiz` 0 Treffer).

* VwGH 16. 6. 2026, Ra 2023/10/0421, ECLI:AT:VWGH:2026:RA2023100421.L01: Auch abgestorbene Bäume mit 40 cm Stammumfang sind
  geschützt. `geschuetzt` fragt nicht, ob der Baum lebt.
* VwGH 3. 9. 2001, 2000/10/0109, ECLI:AT:VWGH:2001:2000100109.X05: Auch exotische Bäume sind geschützt.
* VwGH 26. 6. 1989, 88/10/0154, ECLI:AT:VWGH:1989:1988100154.X01: Ob Wald vorliegt, hängt nicht davon ab, ob die Bäume eine
  besondere Funktion erfüllen oder gepflegt sind.

Zu § 3 Abs 2 mit den Worten „ohne Gefährdung ihres Bestandes“ wurde unter den gelesenen Rechtssätzen keine Antwort gefunden
(87/10/0113 erwähnt nur die Ergänzungsbedürftigkeit des Sachverhalts). § 1 Abs 2 lautete bis 14. 1. 2024 anders: siehe
`Verfahren.obstbaumAm`.

## Befunde

* **Die Schwelle liegt bei 40 cm, beidseitig (`schutz_grenze`):** 39 cm Stammumfang, gemessen in 1 m Höhe, sind
  nicht geschützt, 40 cm sind es, wenn weder Obstbaum noch ein Ausnahmegrund des Abs 2 vorliegt.
* **Feststehend schlägt offen (`zu_klein_nie_offen`, `obstbaum_nie_geschuetzt`):** Ein Bestandsbaum unter 40 cm oder ein
  Obstbaum der Liste ist nach § 1 nie geschützt (Ersatzbäume: siehe „Nicht modelliert“), auch wenn ein Ausnahmegrund (Wald, Baumschule, …) offen ist.
* **Wer größer ist, bleibt geschützt (`umfang_monoton`):** Bei gleicher Art und gleichen Ausnahmen ist ein Baum, der
  mit Umfang `u` geschützt ist, auch mit jedem größeren Umfang geschützt.
* **Die Vogelkirsche ist kein Obstbaum im Sinn des Gesetzes (`vogelkirsche_kann_geschuetzt_sein`):** Die Liste der
  Obstbäume nimmt sie ausdrücklich aus.
* **Offene Ausnahmegründe verfeinern monoton (`geschuetzt_monoton`):** Wer einen offenen Ausnahmegrund entscheidet,
  ändert kein schon entschiedenes Ergebnis.
* **Entfernen ohne Bewilligung ist verboten, mit Bewilligung nicht (`entfernen_ohne_bewilligung_verboten`,
  `entfernen_mit_bewilligung_nicht_verboten`);** ein ungeschützter Baum ist durch § 3 nie verboten
  (`ungeschuetzt_nie_verboten`).

**Annahmen und Lesarten:**
* *Lesart (Abs 2 Satz 1):* Die Worte „ohne Gefährdung ihres Bestandes“ gehören zur ersten Alternative („lediglich
  Verschönerungs-, Veredelungs- oder Pflegezwecken“); die zweite („aus zwingenden öffentlichen Interessen
  notwendig“) steht für sich. Der Wortlaut lässt beide Lesarten zu; keine Entscheidung dazu gefunden.
* *Lesart (Abs 1 Z 3 mit Abs 2):* Ein Schnitt, der nicht unter Abs 2 fällt, ist nur verboten, wenn er zugleich den
  Baum im Sinn der Z 3 beschädigt oder im Wuchs hemmt (`Eingriff.schneiden`); aus „nicht verboten“ in Abs 2 folgt
  nicht, dass jeder andere Schnitt verboten wäre.
* Ob ein Wald, eine Baumschule, eine Wasserrechtsanordnung, ein landwirtschaftlicher Zweck oder eine Kleingartenanlage
  vorliegt, ist eine Wertung (`Wertung`, Pflichtfelder von `Ausnahmen`, keine Voreinstellung); das Modell entscheidet
  sie nicht.
* Eingabe ist der Stammumfang in ganzen Zentimetern, gemessen in 1 m Höhe vom Beginn der Wurzelverzweigung.

## Nicht modelliert

* **§ 7 Abs 2** (`LWI40016882`; für Umpflanzungen nach § 8 Abs 2 sinngemäß): Bäume, die im Zuge von Ersatzpflanzungen gepflanzt
  wurden (16 bis 18 cm, § 6 Abs 2), „gelten als Baumbestand im Sinne des § 1“, auch unter 40 cm; `geschuetzt` beantwortet nur § 1 für einen Bestandsbaum und sagt über
  Ersatzbäume nichts.
* **§ 4 Abs 3 Satz 1:** Bäume, die nach dem Wiener Pflanzenschutzgesetz oder der Unionsliste invasiver Arten entfernt werden
  müssen, brauchen keine Bewilligung; `Eingriff.entfernen` kennt nur die Bewilligung nach § 4 als Bool (ein noch nicht
  rechtskräftiger oder erloschener Bescheid, § 5 Abs 5 und 6, ist darin nicht abgebildet, siehe `Bewilligung.lage`).
* Ob eine Pflanze ein „Laub- oder Nadelholz“ (Baum, nicht Strauch) ist; der geschützte „pflanzliche Lebensraum“ (Wurzel-
  raum) und seine Abgrenzung; die Fälle des Abs 1 Z 1 und 3 sind nur als Wertung der Beeinträchtigung eingegeben.
* § 2 (Erhaltungspflicht des Grundeigentümers oder Nutzungsberechtigten), die Befugnisse des Nachbarn nach § 422 ABGB
  (siehe `ABGB.Nachbarrecht`), § 18 (Naturschutzgesetz, Forstgesetz und Wasserrecht bleiben unberührt).
* Wälder, Obstbaumlisten über die Artenliste hinaus (Unterarten und Sorten sind im Konstruktor `Art` zusammengefasst).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 Wiener Baumschutzgesetz | `schutz_grenze`, `zu_klein_nie_offen`, `umfang_monoton`, `geschuetzt_monoton`

namespace AustrianLawLean.WrBaumSchG.Schutz

open Grundlagen.Wertung Grundlagen.WertungSchnittstelle

/-- Baumarten nach der Obstbaumliste des § 1 Abs 2 Z 3 (Buchstaben a bis k und die ausgenommene Vogelkirsche);
    jede andere Art ist `andere`. Unterarten, Variationen und Sorten gehören zur Art. -/
inductive Art where
  /-- Z 3 lit a: Echte Quitte. -/
  | quitte
  /-- Z 3 lit b: Kultur-Birne. -/
  | kulturBirne
  /-- Z 3 lit c: Kultur-Apfel. -/
  | kulturApfel
  /-- Z 3 lit d: Walnuss. -/
  | walnuss
  /-- Z 3 lit e: Haselnuss. -/
  | haselnuss
  /-- Z 3 lit f: Marille. -/
  | marille
  /-- Z 3 lit g und h: Kultur-Pfirsich und Nektarine. -/
  | pfirsichNektarine
  /-- Z 3 lit i: Kultur-Pflaume, Zwetschke, Haferschlehe, Ringlotte, Mirabelle. -/
  | pflaume
  /-- Z 3 lit j: Süß-Kirsche. -/
  | suesskirsche
  /-- Z 3 lit k: Kultur-Weichsel, Sauerkirsche. -/
  | sauerkirsche
  /-- Die Vogelkirsche (Prunus avium subsp. avium), die Z 3 ausdrücklich ausnimmt. -/
  | vogelkirsche
  /-- Jede andere Baumart. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 3: Ob die Art ein Obstbaum der Liste ist (die Vogelkirsche ausdrücklich nicht). -/
def Art.obstbaum : Art → Bool
  | .vogelkirsche | .andere => false
  | _ => true

/-- Die Ausnahmegründe des § 1 Abs 2 Z 1, 2, 4, 5 und 6 als Wertungen (Z 3, die Obstbäume, steht in
    `Art.obstbaum`). Alle Felder sind Pflichtfelder: Das Modell nimmt keinen Ausnahmegrund still an oder aus. -/
structure Ausnahmen where
  /-- Z 1: Wald im Sinne der forstrechtlichen Bestimmungen. -/
  wald : Wertung
  /-- Z 2: Baum, der in einer Baumschule oder Gärtnerei der Erreichung des Betriebszweckes dient. -/
  baumschule : Wertung
  /-- Z 4: Baum, der aufgrund einer wasserrechtlichen Anordnung, zum Schutz von Wasserversorgungsanlagen oder im Zuge
      eines bewilligten Wasserbauvorhabens entfernt wird. -/
  wasserrecht : Wertung
  /-- Z 5: Baum, dessen Entfernen durch die landwirtschaftlichen Produktionszwecke geboten ist. -/
  landwirtschaft : Wertung
  /-- Z 6: Baum, der in einer Kleingartenanlage stockt. -/
  kleingarten : Wertung
  deriving DecidableEq, Repr

/-- Kein Ausnahmegrund trifft zu (alle `nein`): der Normalfall in einem Wiener Hausgarten. -/
def Ausnahmen.keine : Ausnahmen := ⟨.nein, .nein, .nein, .nein, .nein⟩

/-- Verfeinerung feldweise: wer einen offenen Ausnahmegrund entscheidet, ändert kein entschiedenes Feld. -/
instance : Verfeinerbar Ausnahmen :=
  ⟨fun a b => Wertung.Verfeinert a.wald b.wald ∧ Wertung.Verfeinert a.baumschule b.baumschule ∧
      Wertung.Verfeinert a.wasserrecht b.wasserrecht ∧ Wertung.Verfeinert a.landwirtschaft b.landwirtschaft ∧
      Wertung.Verfeinert a.kleingarten b.kleingarten,
   fun a => a.wald ≠ .offen ∧ a.baumschule ≠ .offen ∧ a.wasserrecht ≠ .offen ∧ a.landwirtschaft ≠ .offen ∧
      a.kleingarten ≠ .offen⟩

/-- § 1 Abs 2 Z 1, 2, 4, 5, 6: Trifft kein Ausnahmegrund zu? `ja` nur, wenn alle fünf `nein` sind; `nein`, sobald einer
    `ja` ist (feststehend schlägt offen); sonst `offen`. -/
def keinAusnahmegrund (a : Ausnahmen) : Wertung :=
  Wertung.nicht (Wertung.oder a.wald (Wertung.oder a.baumschule
    (Wertung.oder a.wasserrecht (Wertung.oder a.landwirtschaft a.kleingarten))))

/-- § 1 Abs 1 mit Abs 2: Gehört der Baum zum geschützten Baumbestand? Verlangt wird ein Stammumfang von mindestens
    40 cm (gemessen in 1 m Höhe vom Beginn der Wurzelverzweigung), kein Obstbaum der Liste (Z 3) und kein Ausnahmegrund
    der Z 1, 2, 4, 5, 6. Zu klein oder Obstbaum ergibt `nein`, auch wenn ein Ausnahmegrund offen ist. -/
def geschuetzt (umfangCm : Nat) (art : Art) (a : Ausnahmen) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (40 ≤ umfangCm)))
    (Wertung.und (Wertung.ofBool (!art.obstbaum)) (keinAusnahmegrund a))

/-- Befund: Die Schwelle von 40 cm, beidseitig. 39 cm (kein Obstbaum, kein Ausnahmegrund) sind nicht geschützt, 40 cm
    sind es. -/
theorem schutz_grenze :
    geschuetzt 39 .andere Ausnahmen.keine = .nein ∧ geschuetzt 40 .andere Ausnahmen.keine = .ja := by
  decide

/-- Befund: Ein Baum unter 40 cm ist nie geschützt, für jede Art und jede Lage der Ausnahmegründe, auch wenn sie
    offen sind (feststehend schlägt offen). -/
theorem zu_klein_nie_offen (u : Nat) (h : u < 40) (art : Art) (a : Ausnahmen) :
    geschuetzt u art a = .nein := by
  have : decide (40 ≤ u) = false := by simp; omega
  simp [geschuetzt, this, Wertung.ofBool, Wertung.und]

/-- Befund: Ein Obstbaum der Liste ist nie geschützt, für jeden Umfang und jede Lage der Ausnahmegründe. -/
theorem obstbaum_nie_geschuetzt (u : Nat) (art : Art) (h : art.obstbaum = true) (a : Ausnahmen) :
    geschuetzt u art a = .nein := by
  unfold geschuetzt
  rw [h]
  cases decide (40 ≤ u) <;> cases keinAusnahmegrund a <;> decide

/-- Befund: Die Vogelkirsche ist kein Obstbaum im Sinn des § 1 Abs 2 Z 3: Mit 40 cm und ohne Ausnahmegrund ist sie
    geschützt, die Süß-Kirsche mit denselben Werten nicht. -/
theorem vogelkirsche_kann_geschuetzt_sein :
    geschuetzt 40 .vogelkirsche Ausnahmen.keine = .ja ∧ geschuetzt 40 .suesskirsche Ausnahmen.keine = .nein := by
  decide

/-- Befund: Wer größer ist, bleibt geschützt. Bei gleicher Art und gleichen Ausnahmen folgt aus „geschützt“ bei Umfang
    `u` „geschützt“ bei jedem Umfang `u' ≥ u`. -/
theorem umfang_monoton (u u' : Nat) (h : u ≤ u') (art : Art) (a : Ausnahmen)
    (hg : geschuetzt u art a = .ja) : geschuetzt u' art a = .ja := by
  have h40 : decide (40 ≤ u) = true := by
    cases hd : decide (40 ≤ u)
    · simp [geschuetzt, hd, Wertung.ofBool, Wertung.und] at hg
    · rfl
  have h40' : decide (40 ≤ u') = true := by
    simp at h40 ⊢; omega
  simpa [geschuetzt, h40, h40'] using hg

/-- Befund: Die Entscheidung `geschuetzt` ist monoton in den Ausnahmegründen: Wer einen offenen Ausnahmegrund
    entscheidet, ändert kein entschiedenes Ergebnis (Schnittstelle `WertungSchnittstelle.Monoton`). -/
theorem geschuetzt_monoton (u : Nat) (art : Art) : Monoton (geschuetzt u art) := by
  intro a b ⟨h1, h2, h3, h4, h5⟩
  unfold geschuetzt keinAusnahmegrund
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.nicht_mono (Wertung.oder_mono h1 (Wertung.oder_mono h2 (Wertung.oder_mono h3
      (Wertung.oder_mono h4 h5))))))

/-- Nicht-Leerheit: Ein offener Ausnahmegrund macht einen sonst geschützten Baum `offen`; wird er entschieden, ist das
    Ergebnis `ja` (kein Ausnahmegrund) oder `nein` (Kleingartenanlage). -/
example :
    geschuetzt 80 .andere { Ausnahmen.keine with kleingarten := .offen } = .offen ∧
    geschuetzt 80 .andere { Ausnahmen.keine with kleingarten := .nein } = .ja ∧
    geschuetzt 80 .andere { Ausnahmen.keine with kleingarten := .ja } = .nein := by
  decide

/-! ## § 3: Verbotene Eingriffe -/

/-- Die Voraussetzungen des Abs 2 Satz 1 für den Schnitt (Stutzen) eines Baumes, jeweils als Wertung. -/
structure Schnitt where
  /-- Der Schnitt gefährdet den Bestand des Baumes nicht. -/
  ohneGefaehrdung : Wertung
  /-- Der Schnitt dient lediglich Verschönerungs-, Veredelungs- oder Pflegezwecken. -/
  nurPflegezweck : Wertung
  /-- Der Schnitt ist aus zwingenden öffentlichen Interessen notwendig. -/
  zwingendOeffentlich : Wertung
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Satz 1, **Lesart** (siehe Dateikopf): Der Schnitt ist nicht verboten, wenn er ohne Gefährdung des
    Bestandes lediglich Pflegezwecken dient, oder wenn er aus zwingenden öffentlichen Interessen notwendig ist. -/
def schnittNichtVerboten (s : Schnitt) : Wertung :=
  Wertung.oder (Wertung.und s.ohneGefaehrdung s.nurPflegezweck) s.zwingendOeffentlich

/-- Die Eingriffe des Abs 1 und Abs 2. -/
inductive Eingriff where
  /-- Abs 1 Z 1: Verwendung des Lebensraumes zu anderen Zwecken; Eingabe: zum Nachteil des Baumbestandes? -/
  | lebensraum (nachteilig : Wertung)
  /-- Abs 1 Z 2: Fällen, Ausgraben, Aushauen, Ausziehen oder sonstiges Entfernen; Eingabe: liegt eine Bewilligung
      nach § 4 vor? -/
  | entfernen (bewilligung : Bool)
  /-- Abs 1 Z 3: Beschädigen, im Wuchs hemmen, zum Absterben bringen; Eingabe: trifft das zu? -/
  | beschaedigen (trifft : Wertung)
  /-- Abs 2: Schneiden (Stutzen); Eingabe: die Voraussetzungen des Abs 2 und ob der Schnitt den Baum im Sinn der
      Z 3 beschädigt oder im Wuchs hemmt. -/
  | schneiden (s : Schnitt) (beschaedigt : Wertung)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Ist der Eingriff an einem Baum verboten? `geschuetzt` ist die Wertung aus `geschuetzt` (§ 1);
    ein Eingriff an einem ungeschützten Baum ist nicht verboten, ein feststehender Ausschluss gilt vor offenen Werten.
    Entfernen ist ohne Bewilligung verboten, mit Bewilligung nicht (Z 2). -/
def verboten (geschuetzt : Wertung) : Eingriff → Wertung
  | .lebensraum n => Wertung.und geschuetzt n
  | .entfernen b => Wertung.und geschuetzt (Wertung.ofBool (!b))
  | .beschaedigen t => Wertung.und geschuetzt t
  | .schneiden s b =>
      Wertung.und geschuetzt (Wertung.und (Wertung.nicht (schnittNichtVerboten s)) b)

/-- Befund: An einem ungeschützten Baum ist kein Eingriff durch § 3 verboten. -/
theorem ungeschuetzt_nie_verboten (e : Eingriff) : verboten .nein e = .nein := by
  cases e <;> simp [verboten, Wertung.und]

/-- Befund: Entfernen eines geschützten Baumes ohne Bewilligung ist verboten. -/
theorem entfernen_ohne_bewilligung_verboten : verboten .ja (.entfernen false) = .ja := by decide

/-- Befund: Mit Bewilligung nach § 4 ist das Entfernen nicht verboten (Abs 1 Z 2, Ausnahme). -/
theorem entfernen_mit_bewilligung_nicht_verboten (g : Wertung) : verboten g (.entfernen true) = .nein := by
  cases g <;> decide

/-- Befund: Die Entscheidung über den Schutz verfeinert das Verbot monoton: Ist der Baum als geschützt entschieden, ändert
    das kein schon entschiedenes Ergebnis. -/
theorem verboten_monoton (g g' : Wertung) (h : Wertung.Verfeinert g g') (e : Eingriff) :
    Wertung.Verfeinert (verboten g e) (verboten g' e) := by
  cases e <;> simp only [verboten]
  · exact Wertung.und_mono h (Wertung.verfeinert_refl _)
  · exact Wertung.und_mono h (Wertung.verfeinert_refl _)
  · exact Wertung.und_mono h (Wertung.verfeinert_refl _)
  · exact Wertung.und_mono h (Wertung.verfeinert_refl _)

/-- Beispiele, die jeden Ausgang erreichen: Ein reiner Pflegeschnitt ist nicht verboten, auch wenn die Beschädigung offen
    ist; ein Schnitt ohne Pflegezweck und ohne öffentliches Interesse, der den Baum beschädigt, ist verboten; ein
    Schnitt mit offenem Pflegezweck, der den Baum beschädigt, ist `offen`. -/
example :
    verboten .ja (.schneiden ⟨.ja, .ja, .nein⟩ .offen) = .nein ∧
    verboten .ja (.schneiden ⟨.ja, .nein, .nein⟩ .ja) = .ja ∧
    verboten .ja (.schneiden ⟨.ja, .offen, .nein⟩ .ja) = .offen := by
  decide

/-- Weitere Zweige: Die zweite Alternative des Abs 2 (zwingendes öffentliches Interesse) macht den Schnitt nicht verboten;
    ohne Gefährdungsfreiheit ist ein bloßer Pflegeschnitt, der beschädigt, verboten; die Eingriffe nach Z 1 und Z 3 sind bei
    geschütztem Baum und zutreffendem Tatbestand verboten. -/
example :
    verboten .ja (.schneiden ⟨.nein, .nein, .ja⟩ .ja) = .nein ∧
    verboten .ja (.schneiden ⟨.nein, .ja, .nein⟩ .ja) = .ja ∧
    verboten .ja (.lebensraum .ja) = .ja ∧
    verboten .ja (.beschaedigen .ja) = .ja := by
  decide

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948)

Das sind Aussagen über das Modell, nicht über das Recht. -/

/-- Ist bei allen fünf Ausnahmegründen entschieden, ob sie zutreffen, ändert keine Verfeinerung die Lage
    (`Grundlagen.WertungSchnittstelle.EntschiedenMaximal`). -/
theorem ausnahmen_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Ausnahmen := by
  refine ⟨fun x => ?_, fun x y hx hxy => ?_⟩
  · exact ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩
  obtain ⟨x0, x1, x2, x3, x4⟩ := x
  obtain ⟨y0, y1, y2, y3, y4⟩ := y
  obtain ⟨d0, d1, d2, d3, d4⟩ := hx
  obtain ⟨h0, h1, h2, h3, h4⟩ := hxy
  obtain rfl : y0 = x0 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d0 h0
  obtain rfl : y1 = x1 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d1 h1
  obtain rfl : y2 = x2 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d2 h2
  obtain rfl : y3 = x3 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d3 h3
  obtain rfl : y4 = x4 := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ d4 h4
  rfl

/-- Die Umkehrung dazu: Entschieden ist `Ausnahmen` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem ausnahmen_entschieden_gdw (x : Ausnahmen) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => ausnahmen_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h ⟨(Grundlagen.WertungSchnittstelle.entscheideWertung x.wald .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.baumschule .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.wasserrecht .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.landwirtschaft .ja),
      (Grundlagen.WertungSchnittstelle.entscheideWertung x.kleingarten .ja)⟩
    ⟨Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ⟨ne (congrArg Ausnahmen.wald he), ne (congrArg Ausnahmen.baumschule he), ne (congrArg Ausnahmen.wasserrecht he),
    ne (congrArg Ausnahmen.landwirtschaft he), ne (congrArg Ausnahmen.kleingarten he)⟩

/-- Sind alle fünf Ausnahmegründe entschieden, ist auch entschieden, ob keiner zutrifft (§ 1 Abs 2 Z 1, 2, 4, 5, 6). -/
theorem keinAusnahmegrund_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig keinAusnahmegrund := by
  rintro ⟨a, b, c, d, e⟩ ⟨ha, hb, hc, hd, he⟩
  show keinAusnahmegrund ⟨a, b, c, d, e⟩ ≠ .offen
  simp only at ha hb hc hd he
  revert ha hb hc hd he
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Nicht-Leerheit: Die Lage ohne Ausnahmegrund ist entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden Ausnahmen.keine :=
  ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : Ausnahmen) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    Ausnahmen.keine y) :
    y = Ausnahmen.keine :=
  (ausnahmen_entschieden_gdw _).1 ⟨by decide, by decide, by decide, by decide, by decide⟩ y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (keinAusnahmegrund
    Ausnahmen.keine) :=
  keinAusnahmegrund_vollstaendig _ ⟨by decide, by decide, by decide, by decide, by decide⟩

end AustrianLawLean.WrBaumSchG.Schutz
