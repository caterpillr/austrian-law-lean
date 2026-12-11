import AustrianLawLean.EMRK.Absolut
import AustrianLawLean.EMRK.Garantien

/-!
# Recht auf Leben und Todesstrafe: Art 2 EMRK, 6. und 13. Zusatzprotokoll, Art 85 B-VG

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 2 (`NOR12016933`), § 0 (`NOR40233921`). 6. Zusatzprotokoll (BGBl. Nr. 138/1985, Gesetzesnummer 10000793): Art 1 (`NOR12016956`), Art 2 (`NOR12016957`), § 0 (`NOR11000795`, Verfassungsbestimmung). 13. Zusatzprotokoll (BGBl. III Nr. 22/2005, Gesetzesnummer 20003941): Art 1 (`NOR40062432`), Art 2 (`NOR40062433`), § 0 (`NOR40256924`, Verfassungsbestimmung). B-VG (Gesetzesnummer 10000138): Art 85 (`NOR12006853`).
Keine kundgemachte künftige Fassung.

Zitate:
* **Art 2 Abs 1 EMRK:** „Das Recht jedes Menschen auf das Leben wird gesetzlich geschützt. Abgesehen von der Vollstreckung eines Todesurteils, das von einem Gericht im Falle eines durch Gesetz mit der Todesstrafe bedrohten Verbrechens ausgesprochen worden ist, darf eine absichtliche Tötung nicht vorgenommen werden.“
* **Art 2 Abs 2 EMRK:** „Die Tötung wird nicht als Verletzung dieses Artikels betrachtet, wenn sie sich aus einer unbedingt erforderlichen Gewaltanwendung ergibt: a) um die Verteidigung eines Menschen gegenüber rechtswidriger Gewaltanwendung sicherzustellen; b) um eine ordnungsgemäße Festnahme durchzuführen oder das Entkommen einer ordnungsgemäß festgehaltenen Person zu verhindern; c) um im Rahmen der Gesetze einen Aufruhr oder einen Aufstand zu unterdrücken.“
* **Art 1 des 6. ZP:** „Die Todesstrafe ist abgeschafft. Niemand darf zu dieser Strafe verurteilt oder hingerichtet werden.“
* **Art 2 des 6. ZP:** „Ein Staat kann durch Gesetz die Todesstrafe für Taten vorsehen, welche in Kriegszeiten oder bei unmittelbarer Kriegsgefahr begangen werden; diese Strafe darf nur in den Fällen, die im Gesetz vorgesehen sind und in Übereinstimmung mit dessen Bestimmungen angewendet werden. Der Staat übermittelt dem Generalsekretär des Europarates die einschlägigen Rechtsvorschriften.“
* **Art 1 des 13. ZP:** „Die Todesstrafe ist abgeschafft. Niemand darf zu dieser Strafe verurteilt oder hingerichtet werden.“ (Das 13. ZP hat keine Ausnahme für Kriegszeiten.)
* **Art 2 des 13. ZP:** „Von diesem Protokoll darf nicht nach Artikel 15 der Konvention abgewichen werden.“
* **Art 85 B-VG:** „Die Todesstrafe ist abgeschafft.“

## Rechtsprechung

* **VfGH B1452/03** (29. 6. 2004, ECLI:AT:VFGH:2004:B1452.2003): „Die Wendung "unbedingt erforderlich" ist dabei im Sinne einer strengen Verhältnismäßigkeitsprüfung zu verstehen, die unter Berücksichtigung der konkreten Umstände des Einzelfalles vorzunehmen ist.“ (zu Art 2 Abs 2 lit a EMRK, Schusswaffengebrauch). Das Modell: `unbedingtErforderlich` ist eine Wertung ohne Schwelle.
* **VfGH B711/94** (14. 12. 1994, ECLI:AT:VFGH:1994:B711.1994, VfSlg 13981, RIS-Rechtssatz `JFR_10058786_94B00711_01`): „In Art85 B-VG kommt die Grundsatzentscheidung des Bundesverfassungsgesetzgebers zum Ausdruck, beim Verbot der Todesstrafe nicht zwischen Kriegs- und Friedenszeiten zu unterscheiden. Diese Bestimmung blieb auch nach Inkrafttreten des 6. ZP EMRK in sinngemäßer Beachtung des Günstigkeitsprinzips des Art60 EMRK "ungeändert erhalten" und steht daher "uneingeschränkt in Geltung".“ und: „…daß die österreichische Bundesverfassung das subjektive Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden, ausnahmslos garantiert.“
* Rechtsprechung des EGMR zu Art 2 (Schutzpflicht, wirksame Ermittlung, Maßstab der unbedingten Erforderlichkeit im Einzelnen) ist hier **nicht geprüft**. Zum 13. ZP Art 1 gibt es im RIS keine Entscheidung des VfGH (Abfrage `ris.py judikatur "EMRK 13. ZP Art1" --gericht Vfgh`: kein Treffer).

## Modell

* **Art 2 Abs 2 als Gesetzesvorbehalts-Schablone ohne Gesetz:** `Toetung` führt den Zweck des Abs 2 (lit a bis c), die Zielverfolgung und die unbedingte Erforderlichkeit als Wertungen. Die Prüfung `pruefeToetung` wertet den Schutzbereich zuerst, dann die zwei Voraussetzungen des Abs 2 als Katalog (`EMRK.Garantien`); das Ergebnis `nichtAlsVerletzungBetrachtet` ist der Wortlaut des Abs 2 („nicht als Verletzung dieses Artikels betrachtet“), **nicht „zulässig“ oder „rechtmäßig“.**
* **Todesstrafe:** `zp6Laesst` rechnet das 6. ZP allein (Art 1 verbietet; Art 2 lässt Gesetze für Kriegszeiten zu); `oesterreichTodesstrafe` ist die Wertung für Österreich: Durch Art 85 B-VG (ausnahmslos, VfGH B711/94) und das 13. ZP Art 1 ist sie unabhängig von Kriegszeit und Gesetz `nein` (`oesterreich_nie`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob eine Gewaltanwendung „unbedingt erforderlich“ war, ob sie dem genannten Zweck diente, ob ein Todesfall in den Schutzbereich fällt: Wertung des Gerichts.
* **Ein feststehender Mangel schlägt `offen`** (`mangel_schlaegt_offen`): Steht fest, dass keine der Voraussetzungen des Abs 2 vorliegt (kein Zweck genannt, Zielverfolgung `nein` oder nicht unbedingt erforderlich), ist das Ergebnis `verletzt`, gleich wie die anderen ausfallen. `offen` ist nie `nichtAlsVerletzungBetrachtet` (`offen_nie_gedeckt`).
* **`nichtAlsVerletzungBetrachtet` heißt nur:** Die Tötung wird nach Abs 2 nicht als Verletzung des Art 2 betrachtet; die Pflicht zur wirksamen Untersuchung und das innerstaatliche Recht (etwa die Rechtfertigung nach StGB) sind damit nicht beurteilt.
* **`zp6Laesst` ist eine Wertung** (`ja`: das 6. ZP verbietet sie in dieser Lage nicht; `nein`: es verbietet sie; `offen`) und hat **den eigenen Offen-Ausgang**: `offen` ist nie „erlaubt“.

## Befunde

* **Für Österreich gibt es keine Todesstrafe, auch nicht in Kriegszeiten (`oesterreich_nie`):** Das 6. ZP ließe sie bei Taten in Kriegszeiten per Gesetz zu (`zp6_kriegszeit_laesst_zu`), Art 85 B-VG und das 13. ZP Art 1 lassen das nicht zu; `oesterreichTodesstrafe` ist `nein` für jede Wertung von Kriegszeit und Gesetz.
* **Die Ausnahme „Vollstreckung eines Todesurteils“ in Art 2 Abs 1 Satz 2 EMRK hat für Österreich keinen Anwendungsfall:** Es gibt kein Urteil auf Todesstrafe (Befund aus `oesterreich_nie`; der Wortlaut des Art 2 Abs 1 EMRK selbst bleibt unverändert).
* **Art 2 EMRK kann nach Art 15 Abs 2 EMRK nur bei Todesfällen aus rechtmäßigen Kriegshandlungen außer Kraft gesetzt werden (`EMRK.Absolut.art2_nur_kriegshandlung`);** für das 13. ZP gilt Art 2 des 13. ZP (kein Abweichen nach Art 15).

## Nicht modelliert

* Die Schutzpflicht des Staates (Abs 1 Satz 1: „gesetzlich geschützt“), die Pflicht zur wirksamen amtlichen Untersuchung, Fälle der Gefährdung ohne Tod, Sterbehilfe (siehe VfGH G229/2023, nur Leitsatz gelesen), Schwangerschaftsabbruch.
* Der Wortlaut „absichtliche Tötung“ gegenüber der Tötung aus unbedingt erforderlicher Gewaltanwendung (Abs 1 gegen Abs 2): Das Modell prüft nur Abs 2.
* Der Begriff der „Kriegszeiten“ und der „unmittelbarer Kriegsgefahr“ im 6. ZP; die Mitteilungspflicht an den Generalsekretär.
* Auslieferung und Abschiebung bei drohender Todesstrafe: `EMRK.Ausweisung`.

## Spannungen

### Das 6. ZP lässt die Todesstrafe in Kriegszeiten zu, die Bundesverfassung kennt keine Ausnahme
**Art:** Einschränkung

**Wortlaut:** Art 2 des 6. ZP: „Ein Staat kann durch Gesetz die Todesstrafe für Taten vorsehen, welche in Kriegszeiten oder bei unmittelbarer Kriegsgefahr begangen werden“ (`NOR12016957`); Art 85 B-VG: „Die Todesstrafe ist abgeschafft.“ (`NOR12006853`)

**Rechtsprechung:** VfGH B711/94, 14. 12. 1994: Art 85 B-VG „steht daher "uneingeschränkt in Geltung"“; „…daß die österreichische Bundesverfassung das subjektive Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden, ausnahmslos garantiert.“

**Modell:** Das Modell folgt dem VfGH: Für Österreich ist die Todesstrafe auch in Kriegszeiten nicht zulässig (`oesterreich_nie`). Das 6. ZP allein ließe die Ausnahme zu (`zp6_kriegszeit_laesst_zu`); das 13. ZP Art 1 kennt sie nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Leben

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Garantien (Pruefung)

/-- Die drei Zwecke des Art 2 Abs 2 EMRK. -/
inductive Zweck where
  /-- lit a: Verteidigung eines Menschen gegenüber rechtswidriger Gewaltanwendung. -/
  | verteidigung
  /-- lit b: ordnungsgemäße Festnahme oder Verhinderung des Entkommens einer ordnungsgemäß festgehaltenen Person. -/
  | festnahme
  /-- lit c: Unterdrückung eines Aufruhrs oder Aufstands im Rahmen der Gesetze. -/
  | aufruhr
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des Abs 2, die geprüft werden. -/
inductive Voraussetzung where
  /-- Es ist ein Zweck des Abs 2 genannt. -/
  | zweckGenannt
  /-- Die Gewaltanwendung diente dem genannten Zweck. -/
  | zweckVerfolgt
  /-- Sie war „unbedingt erforderlich“. -/
  | unbedingtErforderlich
  deriving DecidableEq, Repr

/-- Eine Tötung durch Gewaltanwendung des Staates. -/
structure Toetung where
  /-- Schutzbereich: Ein Mensch ist durch staatliche Gewalt zu Tode gekommen (Wertung, etwa bei der Zurechnung). -/
  schutzbereich : Wertung := .offen
  /-- Der Zweck des Abs 2, auf den sich die Gewaltanwendung stützt (`none`: keiner genannt). -/
  zweck : Option Zweck
  /-- Diente die Gewaltanwendung diesem Zweck tatsächlich? -/
  zweckVerfolgt : Wertung := .offen
  /-- War sie „unbedingt erforderlich“ (strenge Verhältnismäßigkeitsprüfung nach VfGH B1452/03)? -/
  unbedingtErforderlich : Wertung := .offen

/-- Ergebnis der Prüfung von Art 2 Abs 2 EMRK. -/
inductive Ergebnis where
  /-- Art 2 ist nicht berührt. -/
  | nichtBetroffen
  /-- Ein feststehender Mangel bei der genannten Voraussetzung. -/
  | verletzt (v : Voraussetzung)
  /-- Alle Voraussetzungen des Abs 2 sind `ja`: Die Tötung wird nicht als Verletzung des Art 2 betrachtet (nicht: sie ist rechtmäßig). -/
  | nichtAlsVerletzungBetrachtet (z : Zweck)
  /-- Nicht entschieden, bei der genannten Voraussetzung. -/
  | offen (v : Voraussetzung)
  deriving DecidableEq, Repr

/-- Die Voraussetzungen als Liste: feste drei Einträge. `zweckGenannt` ist `ja`, wenn ein Zweck genannt ist, sonst `nein`. -/
def voraussetzungen (t : Toetung) : List (Voraussetzung × Wertung) :=
  [(.zweckGenannt, if t.zweck.isSome then .ja else .nein),
   (.zweckVerfolgt, t.zweckVerfolgt),
   (.unbedingtErforderlich, t.unbedingtErforderlich)]

/-- Prüfung von Art 2 Abs 2 EMRK. -/
def pruefeToetung (t : Toetung) : Ergebnis :=
  match t.schutzbereich with
  | .nein => .nichtBetroffen
  | .offen => .offen .zweckGenannt
  | .ja =>
    match Garantien.pruefe (voraussetzungen t) with
    | .verletzt v => .verletzt v
    | .offen v => .offen v
    | .gewahrt =>
      match t.zweck with
      | some z => .nichtAlsVerletzungBetrachtet z
      | none => .verletzt .zweckGenannt

/-- **Satz (nicht als Verletzung betrachtet genau dann, wenn alle Voraussetzungen stehen):** Schutzbereich `ja`, ein Zweck genannt, Zielverfolgung `ja`, unbedingt erforderlich `ja`. -/
theorem gedeckt_iff (t : Toetung) :
    (∃ z, pruefeToetung t = .nichtAlsVerletzungBetrachtet z) ↔
      (t.schutzbereich = .ja ∧ t.zweck.isSome = true ∧ t.zweckVerfolgt = .ja ∧ t.unbedingtErforderlich = .ja) := by
  unfold pruefeToetung
  obtain ⟨sb, zw, zv, ue⟩ := t
  cases sb <;> cases zw <;> cases zv <;> cases ue <;>
    simp [voraussetzungen, Garantien.pruefe, Garantien.mangel?, Garantien.erstOffen]

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist der Schutzbereich `ja` und steht fest, dass die Gewaltanwendung nicht unbedingt erforderlich war, ist das Ergebnis `verletzt`, gleich wie Zweck und Zielverfolgung ausfallen. -/
theorem mangel_schlaegt_offen (t : Toetung) (hs : t.schutzbereich = .ja) (h : t.unbedingtErforderlich = .nein) :
    ∃ v, pruefeToetung t = .verletzt v := by
  obtain ⟨v, hv⟩ := Garantien.mangel_geht_vor_offen (voraussetzungen t) (.unbedingtErforderlich, t.unbedingtErforderlich)
    (by simp [voraussetzungen]) h
  exact ⟨v, by simp [pruefeToetung, hs, hv]⟩

/-- **Satz (offen ist nie `nichtAlsVerletzungBetrachtet`):** Ist die Erforderlichkeit offen, ist das Ergebnis nie `nichtAlsVerletzungBetrachtet`. -/
theorem offen_nie_gedeckt (t : Toetung) (h : t.unbedingtErforderlich = .offen) :
    ∀ z, pruefeToetung t ≠ .nichtAlsVerletzungBetrachtet z := by
  intro z hz
  have := (gedeckt_iff t).1 ⟨z, hz⟩
  simp_all

/-- **Satz (die Voreinstellung ist offen):** Eine Tötung, über die nichts bestimmt ist, ist nicht `nichtAlsVerletzungBetrachtet`. -/
theorem voreinstellung_offen : pruefeToetung { zweck := some .verteidigung } = .offen .zweckGenannt := by decide

/-- **Grenzfall (Beispiel Festnahme):** Zweck genannt, verfolgt, unbedingt erforderlich `ja`: nicht als Verletzung betrachtet. -/
theorem beispiel_festnahme :
    pruefeToetung
      { schutzbereich := .ja, zweck := some .festnahme, zweckVerfolgt := .ja, unbedingtErforderlich := .ja } =
      .nichtAlsVerletzungBetrachtet .festnahme := by decide

/-- **Grenzfall (zweite Seite):** Ist die Gewaltanwendung nicht unbedingt erforderlich, ist sie verletzt, auch bei genanntem Zweck. -/
theorem beispiel_nicht_erforderlich :
    pruefeToetung
      { schutzbereich := .ja, zweck := some .festnahme, zweckVerfolgt := .ja, unbedingtErforderlich := .nein } =
      .verletzt .unbedingtErforderlich := by decide

/-! ### Todesstrafe -/

/-- Das 6. ZP allein: Art 1 verbietet die Todesstrafe, Art 2 lässt Gesetze für Taten in Kriegszeiten oder bei unmittelbarer Kriegsgefahr zu. `ja`: das 6. ZP verbietet die Todesstrafe in dieser Lage nicht; `nein`: es verbietet sie. `kriegszeit`: Die Tat wurde in Kriegszeiten oder bei unmittelbarer Kriegsgefahr begangen. `gesetz`: Ein Gesetz sieht die Strafe für diese Tat vor. -/
def zp6Laesst (kriegszeit gesetz : Wertung) : Wertung := Wertung.und kriegszeit gesetz

/-- Für Österreich: Ist die Verurteilung oder Hinrichtung zur Todesstrafe zulässig? Nach Art 85 B-VG (ausnahmslos, VfGH B711/94) und Art 1 des 13. ZP `nein`, unabhängig von Kriegszeit und Gesetz. **Das ist eine Setzung nach diesen Normen, kein Rechenergebnis:** die Parameter werden nicht ausgewertet und bleiben nur, um die Lage des 6. ZP daneben zu stellen; `oesterreich_nie` gilt daher per Definition (`rfl`) und beweist nichts über die Normen. -/
def oesterreichTodesstrafe (_kriegszeit _gesetz : Wertung) : Wertung := .nein

/-- **Satz (für Österreich nie):** Gleich was Kriegszeit und Gesetz sagen. -/
theorem oesterreich_nie (k g : Wertung) : oesterreichTodesstrafe k g = .nein := rfl

/-- **Satz (das 6. ZP allein ließe es zu):** Eine Tat in Kriegszeiten mit gesetzlicher Todesstrafe wird vom 6. ZP nicht verboten (Art 2). -/
theorem zp6_kriegszeit_laesst_zu : zp6Laesst .ja .ja = .ja := rfl

/-- **Satz (Friedenszeiten):** Eine Tat in Friedenszeiten (`nein`) verbietet das 6. ZP in jedem Fall (Art 1). -/
theorem zp6_frieden_verboten (g : Wertung) : zp6Laesst .nein g = .nein := by cases g <;> rfl

/-- **Satz (offen ist nie erlaubt):** Ist `kriegszeit` offen, ist `zp6Laesst` nie `ja`. -/
theorem zp6_offen_nie_erlaubt (g : Wertung) : zp6Laesst .offen g ≠ .ja := by cases g <;> simp [zp6Laesst, Wertung.und]

end AustrianLawLean.EMRK.Leben
