import AustrianLawLean.TilgG.Tilgungsfrist
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.WaffG.Verlaesslichkeit

/-!
# Folgen der Tilgung: Anschluss an Gewerbeausschluss und Waffenverlässlichkeit (§ 1 TilgG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. Tilgungsgesetz 1972 § 1 (`NOR40270719`),
Gesetzesnummer 10002226. Die Normen, an die angeschlossen wird, stehen mit Wortlaut in
`GewO/Gewerbe.lean` (§ 13 Abs 1 Z 1 und 2 GewO: „… 2. die Verurteilung nicht getilgt ist“) und
`WaffG/Verlaesslichkeit.lean` (§ 8 Abs 3 und 4 WaffG 1996).

Zitate:
* **§ 1 Abs 2 bis 4 TilgG:** „(2) Mit der Tilgung einer Verurteilung erlöschen alle nachteiligen
  Folgen, die kraft Gesetzes mit der Verurteilung verbunden sind, soweit sie nicht in dem Verlust
  besonderer auf Wahl, Verleihung oder Ernennung beruhender Rechte bestehen. (3) Rechte dritter
  Personen, die sich auf die Verurteilung gründen, werden durch die Tilgung nicht berührt. (4) Ist
  eine Verurteilung getilgt, so gilt der Verurteilte fortan als gerichtlich unbescholten, soweit dem
  nicht eine andere noch ungetilgte Verurteilung entgegensteht. Er ist nicht verpflichtet, die
  getilgte Verurteilung anzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TilgG §1"` bei `Vwgh` (17 Treffer, 10 gezeigt). Im Wortlaut der Rechtssätze:
* VwGH 27.6.2023, Ra 2020/04/0083 (ECLI:AT:VWGH:2023:RA2020040083.L03): »Der Begriff der "nachteiligen
  Folgen" in § 1 Abs. 2 TilgG 1972 ist dahingehend zu interpretieren, dass die Bestimmung das
  Erlöschen jener Rechtsfolgen anordnet, die ex lege mit Rechtskraft eines strafgerichtlichen Urteils
  eintreten.«
* VwGH 30.4.2021, Ra 2021/21/0071 (ECLI:AT:VWGH:2021:RA2021210071.L02): »Es geht bei der
  Gefährdungsprognose nicht um die Frage der formellen Unbescholtenheit, sondern um das Gesamtverhalten
  des Fremden. Zur Begründung einer Gefährdung öffentlicher Interessen darf auch das einer getilgten
  Verurteilung zugrunde liegende Verhalten berücksichtigt werden […]« (ebenso Ra 2020/21/0363,
  ECLI:AT:VWGH:2021:RA2020210363.L03).
* VwGH 13.10.2000, 2000/18/0092 (ECLI:AT:VWGH:2000:2000180092.X03): Bei der Prognose zum Staatsbürgerschaftsverleihungshindernis und zum Aufenthaltsverbot dürfe das getilgten Verurteilungen zugrunde liegende Fehlverhalten berücksichtigt werden, weil diese Bestimmungen »nicht auf eine
  formelle Prüfung des Vorliegens bestimmter Verurteilungen abstellen, sondern eine materielle Prüfung
  des Gesamtverhaltens der Partei verlangen«; für den Passversagungsgrund nach § 14 Abs 1 Z 3 lit f
  PassG 1992 gelte ebenfalls eine solche materielle Prüfung.
* VwGH 18.11.2008, 2006/11/0100 (ECLI:AT:VWGH:2008:2006110100.X03): Da das OÖ JWG 1991 auf getilgte Verurteilungen nicht Bezug nehme, sei davon auszugehen, dass an § 1 TilgG 1972 angeknüpft werde und »eine getilgte Verurteilung nicht für die Versagung einer Tagespflegebewilligung […] herangezogen
  werden darf« (mit Hinweisen auf Staatsbürgerschaftsgesetz und Waffengesetz 1996).
Die Unterscheidung `Pruefung.formell` und `Pruefung.materiell` unten ist die Zusammenfassung dieser
Rechtssätze (Anwendung), nicht ihr Wortlaut; welche Bestimmung formell oder materiell prüft, ist im
Einzelfall Auslegung und steht nicht im Modell.

## Befunde

* **Getilgt schließt nicht mehr aus (`getilgt_schliesst_nicht_aus`):** Ist eine Verurteilung
  getilgt, schließt sie nicht mehr nach § 13 Abs 1 GewO von der Gewerbeausübung aus.
* **Fünf Jahre (`gewerbeausschluss_endet_nach_fuenf_jahren`):** Bei einer einzigen Verurteilung mit
  bis zu einem Jahr Freiheitsstrafe (360 Tage) endet der Ausschluss spätestens fünf Jahre (60 Monate)
  nach Beginn der Tilgungsfrist, wenn weder Untilgbarkeit noch Verlängerung (§§ 4a, 5) vorliegen.
* **Waffenverlässlichkeit (`getilgt_ohne_waffenrechtliche_wirkung`,
  `waffen_vermutung_endet_mit_tilgung`):** Eine getilgte Verurteilung löst die Vermutung des § 8 Abs 3
  WaffG nicht mehr aus.
* **Rechtsprechung: nur die formelle Prüfung endet (`formell_getilgt_unverwertbar`,
  `materiell_bleibt_verwertbar`):** Nach den zitierten Rechtssätzen darf das einer getilgten
  Verurteilung zugrunde liegende Verhalten bei einer materiellen Prüfung des Gesamtverhaltens
  berücksichtigt werden, nicht aber die Verurteilung selbst als Tatbestand.

**Annahmen:** Die Übersetzung in die Typen von `GewO.Gewerbe` und `WaffG.Verlaesslichkeit` bildet nur
Strafmaß und Tilgungsstand ab; Gewerbe: Ersatzfreiheitsstrafe nur zusammen mit einer Geldstrafe, das
Listendelikt und Tagessatzzahl sind Parameter; Waffen: Freiheitsstrafe in Monaten und Tagen mit 30 Tagen
je Monat, Geldstrafe in Tagessätzen; verhängt eine Verurteilung Freiheits- und Geldstrafe nebeneinander,
übersetzt `zuWaffG` nur die Freiheitsstrafe (die Geldstrafe über 120 Tagessätze neben ihr geht verloren).

## Nicht modelliert

* Alle anderen nachteiligen Folgen (Staatsbürgerschaft § 10 StbG, Passversagung, Fremdenrecht,
  Jagd, Dienstrecht), der Fall des § 1 Abs 2 letzter Halbsatz (Verlust von auf Wahl, Verleihung oder
  Ernennung beruhenden Rechten, VwGH Ra 2017/12/0138) und § 1 Abs 3 (Rechte Dritter).
* Der Unterschied zwischen Tilgung und der Bestrafung durch eine Finanzstrafbehörde (§ 13 Abs 2
  GewO hat eine eigene Fünfjahresfrist; keine Tilgung im Sinn des TilgG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 TilgG 1972 mit § 13 GewO und § 8 WaffG, VwGH Ra 2021/21/0071, Ra 2020/04/0083 | `getilgt_schliesst_nicht_aus`, `gewerbeausschluss_endet_nach_fuenf_jahren`, `getilgt_ohne_waffenrechtliche_wirkung`

namespace AustrianLawLean.TilgG.Anschluss

open Tilgungsfrist

/-- Übersetzung für § 13 Abs 1 GewO: Strafmaß aus dem Tilgungsmodell, `listendelikt` (Z 1 lit a) als
    Parameter, `getilgt` aus der Tilgungsrechnung (Z 2). -/
def zuGewerbe (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung) (listendelikt : Bool) :
    GewO.Gewerbe.Verurteilung :=
  { listendelikt := listendelikt
    freiheitsstrafeTage := v.freiheitTage
    geldstrafe :=
      if 0 < v.tagessaetze then .inTagessaetzen v.tagessaetze v.ersatzTage
      else if 0 < v.ersatzTage then .nichtInTagessaetzen v.ersatzTage
      else .keine
    getilgt := getilgt jetzt vs v }

/-- Übersetzung für § 8 Abs 3 WaffG: Strafe aus dem Tilgungsmodell (Freiheitsstrafe, sonst
    Tagessätze; bei Freiheits- und Geldstrafe nebeneinander geht die Geldstrafe verloren), Delikt und Nachsicht als Parameter, `getilgt` aus der Tilgungsrechnung. -/
def zuWaffG (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung)
    (delikt : WaffG.Verlaesslichkeit.Delikt) (nachsicht : WaffG.Verlaesslichkeit.Nachsicht) :
    WaffG.Verlaesslichkeit.Verurteilung :=
  { delikt := delikt
    strafe :=
      if 0 < v.freiheitTage then .freiheit ⟨v.freiheitTage / 30, v.freiheitTage % 30⟩
      else .geld v.tagessaetze
    nachsicht := nachsicht
    getilgt := getilgt jetzt vs v }

/-- Art der Prüfung, an der eine Behörde die Verurteilung berücksichtigen will (Zusammenfassung der
    zitierten Rechtssätze). -/
inductive Pruefung where
  /-- Die Bestimmung stellt auf das Vorliegen bestimmter Verurteilungen ab (etwa § 13 Abs 1 Z 2 GewO,
      § 10 Abs 1 Z 2 StbG 1985). -/
  | formell
  /-- Die Bestimmung verlangt eine Prognose über das Gesamtverhalten. -/
  | materiell
  deriving DecidableEq, Repr

/-- Darf die Verurteilung bzw. das ihr zugrunde liegende Verhalten bei dieser Prüfung berücksichtigt
    werden? (Rechtsprechung zu § 1 Abs 4 und 5 TilgG; `getilgt` ist der Stand nach `getilgt`.) -/
def verwertbar (p : Pruefung) (getilgt : Bool) : Bool :=
  match p with
  | .formell => !getilgt
  | .materiell => true

/-- § 13 Abs 1 Z 2 GewO mit § 1 Abs 2 TilgG: Eine getilgte Verurteilung schließt nicht mehr von der
    Gewerbeausübung aus. -/
theorem getilgt_schliesst_nicht_aus (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung)
    (l : Bool) (h : getilgt jetzt vs v = true) :
    GewO.Gewerbe.schliesstAus (zuGewerbe jetzt vs v l) = false := by
  simp [GewO.Gewerbe.schliesstAus, zuGewerbe, h]

/-- Befund: Eine einzige Verurteilung mit höchstens 360 Tagen Freiheitsstrafe (ohne Unterbringung,
    Untilgbarkeit, Verlängerung oder Jugendstufe) schließt höchstens bis fünf Jahre nach Beginn der
    Tilgungsfrist von der Gewerbeausübung aus. -/
theorem gewerbeausschluss_endet_nach_fuenf_jahren (v : Verurteilung) (b jetzt : Nat) (l : Bool)
    (hb : beginn v = some b) (hl : v.lebenslang = false) (hg : v.gruppe = .sonstige)
    (hu : v.unterbringung = false) (hj : v.jugendAbsehenOderVorbehalt = false)
    (hs : strafmass v ≤ 360) (ht : b + 60 ≤ jetzt) :
    GewO.Gewerbe.schliesstAus (zuGewerbe jetzt [v] v l) = false := by
  apply getilgt_schliesst_nicht_aus
  have hv : verlaengerungAktiv v = false := by simp [verlaengerungAktiv, hg]
  have he : eigenstaendig v = false := by simp [eigenstaendig, hu, hv]
  have hun : untilgbar v = false := by simp [untilgbar, hl, hg]
  have hb5 : basisJahre v.jugendAbsehenOderVorbehalt v.unterbringung (strafmass v) = 5 := by
    unfold basisJahre
    have h1 : ¬ (1080 < strafmass v) := by omega
    have h2 : ¬ (360 < strafmass v) := by omega
    simp [hj, hu, h1, h2]
  have hg5 : grundfristJahre v = 5 := by
    unfold grundfristJahre
    split
    · rfl
    · exact hb5
  have hf : einzelfristMonate v = 60 := by
    simp [einzelfristMonate, hv, hg5]
  have hend : tilgungsende [v] v = .am (b + 60) := by
    simp only [tilgungsende, he, Bool.false_eq_true, ite_false]
    have hfl : [v].filter (fun w => !eigenstaendig w) = [v] := by simp [he]
    rw [hfl]
    unfold gemeinsamesEnde
    cases hgf : geringfuegig v <;>
      simp [hun, hb, hgf, beginnMax, fristLange, hf]
  unfold getilgt
  rw [hend]
  simpa using ht

/-- § 1 Abs 2 TilgG mit § 8 Abs 3 und 4 WaffG: Eine getilgte Verurteilung löst die Vermutung der
    mangelnden Verlässlichkeit nicht aus. -/
theorem getilgt_ohne_waffenrechtliche_wirkung (jetzt : Nat) (vs : List Verurteilung)
    (v : Verurteilung) (d : WaffG.Verlaesslichkeit.Delikt) (n : WaffG.Verlaesslichkeit.Nachsicht)
    (h : getilgt jetzt vs v = true) :
    WaffG.Verlaesslichkeit.loestAus (zuWaffG jetzt vs v d n) = false :=
  WaffG.Verlaesslichkeit.getilgt_loest_nicht_aus _ (by simp [zuWaffG, h])

/-- Sind alle Verurteilungen getilgt, greift § 8 Abs 3 WaffG nicht (§ 8 Abs 4 Satz 1 WaffG, § 1 Abs 4
    TilgG). -/
theorem waffen_vermutung_endet_mit_tilgung (jetzt : Nat) (vs : List Verurteilung)
    (ds : Verurteilung → WaffG.Verlaesslichkeit.Delikt)
    (ns : Verurteilung → WaffG.Verlaesslichkeit.Nachsicht)
    (h : ∀ v ∈ vs, getilgt jetzt vs v = true) :
    WaffG.Verlaesslichkeit.abs3 (vs.map fun v => zuWaffG jetzt vs v (ds v) (ns v)) = false := by
  apply WaffG.Verlaesslichkeit.getilgte_verurteilungen_ohne_wirkung
  intro w hw
  simp only [List.mem_map] at hw
  obtain ⟨v, hv, rfl⟩ := hw
  simp [zuWaffG, h v hv]

/-- Bei einer formellen Prüfung ist die getilgte Verurteilung nicht verwertbar (§ 1 Abs 4 und 5
    TilgG, Rechtsprechung). -/
theorem formell_getilgt_unverwertbar : verwertbar .formell true = false := by decide

/-- Bei einer materiellen Prüfung bleibt das zugrunde liegende Verhalten verwertbar, getilgt oder
    nicht (Rechtsprechung, Anwendung). -/
theorem materiell_bleibt_verwertbar (g : Bool) : verwertbar .materiell g = true := rfl

/-! ## Beispiele -/

/-- Beispiel: Ein Gewerbeausschluss (vier Monate unbedingt, 120 Tage, Beginn im Monat 4, Frist bis
    Monat 64) endet mit dem Monat 64; ebenso die Waffenvermutung nach § 8 Abs 3 Z 1 (Gewalt, mehr als
    zwei Monate) und für 63 gilt beides noch. -/
example :
    let v : Verurteilung := { rechtskraft := 0, freiheitTage := 120, unbedingt := true,
                              vollzug := .beendetIm 4 }
    GewO.Gewerbe.schliesstAus (zuGewerbe 63 [v] v false) = true ∧
    GewO.Gewerbe.schliesstAus (zuGewerbe 64 [v] v false) = false ∧
    WaffG.Verlaesslichkeit.loestAus (zuWaffG 63 [v] v .gewalt .keine) = true ∧
    WaffG.Verlaesslichkeit.loestAus (zuWaffG 64 [v] v .gewalt .keine) = false := by
  decide

/-- Beispiel: Ein anderes Strafmaß im Gewerbemodell: 200 Tagessätze lösen den Ausschluss aus (mehr
    als 180), 150 nicht. -/
example :
    let v : Verurteilung := { rechtskraft := 0, tagessaetze := 200, ersatzTage := 100 }
    GewO.Gewerbe.schliesstAus (zuGewerbe 10 [v] v false) = true ∧
    GewO.Gewerbe.schliesstAus (zuGewerbe 10 [{ v with tagessaetze := 150 }]
      { v with tagessaetze := 150 } false) = false := by
  decide

end AustrianLawLean.TilgG.Anschluss
