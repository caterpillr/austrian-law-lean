import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StmkHKanlG.Begriffe
import AustrianLawLean.StmkHKanlG.Ueberpruefung

/-!
# Steiermärkische Heizungs- und Klimaanlagenverordnung 2021 (StHKanlVO 2021): Überprüfungsintervalle und Inspektion

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkische Heizungs- und Klimaanlagenverordnung 2021 – StHKanlVO 2021
(Gesetzesnummer 20001306), in Kraft am 31. Dezember 2026. Abgerufen am 30. und 31. Dezember 2026. Fassung: § 11 (`LST40028449`),
§ 12 (`LST40028450`), § 13 (`LST40028451`), § 13a (`LST40028456`). Die Fassung seit 16. Oktober 2021 (LGBl. Nr. 95/2021, § 20a Abs 2) hat § 11 Abs 1 und 5, § 12 Abs 6, § 13 und § 13a geändert; die frühere Fassung vom 4. April 2019 bis 15. Oktober 2021 ist nicht gelesen.

## Geltungsbeginn

Die Funktionen `einfach`, `umfassend` und `inspektionsIntervall` geben für Tage vor dem 16. Oktober 2021 `none`. Die Stichjahre des § 17
(Anlagen vor dem 1. Juli 2016) und des § 17a (bestehende Anlagen) sind nicht modelliert: sie kommen aus Berichten der Anlage.

## Lesarten

* **Gasfeuerungen unter 26 kW mit fossilem oder standardisiertem Brennstoff: drei Jahre (§ 11 Abs 1 Z 1), nicht zwei (Z 2).** Z 2
  nennt „Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW“ mit standardisierten oder fossilen Brennstoffen. Ohne Vorrang
  der engeren Regel der Z 1 wäre es zwei Jahre. Das Modell folgt der Lesart, dass Z 1 vorgeht (Satz `gas_unter_26_drei_jahre`).
  Das ist eine Lesart, kein Wortlaut.
* **Gasfeuerungen unter 26 kW mit nicht standardisiertem Brennstoff: `offen`.** Z 1 nennt „Gasfeuerungsanlagen“ ohne
  Einschränkung nach dem Brennstoff (drei Jahre), Z 3 nennt Feuerungen unter 50 kW mit nicht standardisierten biogenen
  Brennstoffen (jährlich). Der Text sagt nicht, welche Ziffer vorgeht.
* **Warmwasserbereiter.** Wer Brennstoffe zur Warmwasserbereitung verbrennt, ist nach § 2 Z 18 StHKanlG auch eine
  Feuerungsanlage; die Verordnung nennt Warmwasserbereiter in Z 2 und Z 3 aber eigens „ab 26 kW“. Unter 26 kW ist deshalb
  `offen`, ob Z 1, Z 2 oder Z 3 über die Feuerungsanlage gilt oder kein Turnus. Ab 50 kW mit fossilem oder standardisiertem
  Brennstoff ist ebenfalls `offen`: Z 2 (Warmwasserbereiter, zwei Jahre) und Z 3 (Feuerungsanlagen „ab 50 kW“, jährlich) treffen
  beide zu. Mit nicht standardisiertem Brennstoff sagen ab 26 kW beide Striche der Z 3 jährlich. Ein Warmwasserbereiter ohne
  Verbrennung (etwa elektrisch) ist nicht erfasst.
* **Einfache Überprüfung zwischen 1 MW und 20 MW: `offen`.** § 12 Abs 2 sagt, dass in den Jahren der umfassenden Überprüfung eine
  einfache nicht nötig ist. Daraus lässt sich im Umkehrschluss folgern, dass in den Zwischenjahren einfach zu prüfen ist. § 11 Abs 1
  gilt aber nur, soweit „keine umfassende Überprüfung (§ 12) durchzuführen ist“, was man auch auf die ganze Anlage beziehen kann.
  Das Modell entscheidet das nicht. Über 20 MW ist jedes Jahr umfassend, dort gibt es keine einfache Überprüfung (`nichtHier`).
* **Grenzen.** „unter 50 kW“ und „ab 50 kW“ teilen die Feuerungen bei 50 kW; die Nennwärmeleistung (nicht die Brennstoffwärme)
  zählt. Die Umschaltung zwischen einfach und umfassend nach § 12 Abs 1 Z 1 lit b liegt bei „über 400 kW“ Nennleistung, die
  Kleinfeuerungsgrenze des Gesetzes (§ 2 Z 22) ist eingeschlossen.

## Nicht modelliert

* Die Prüfverfahren, Emissionsgrenzwerte und Abgasverluste (§§ 1 bis 3, 6 bis 9, § 11 Abs 2 und 3, § 12 Abs 3 und 4).
* Die Prüfprotokolle und Inspektionsberichte nach Anlage 2 und 3 (§ 11 Abs 4, § 12 Abs 5, § 13 Abs 6).
* Die erste Inspektion binnen eines Jahres (§ 13 Abs 3 und § 13a Abs 3): ihr Ende ist nicht berechnet.
* Die Verlängerung bei Einstufungen des § 17 und § 17a (Stichjahre) und die Übergangsfristen für Emissionsgrenzwerte (§ 17 Abs 2 bis 4).
* Die Ausnahmen des § 10 Abs 3 (Ausfallreserve, bis 250 Stunden, isolierte Lagen, Raumheizgeräte, Messöffnung) sind im Gesetz
  `StmkHKanlG.Ueberpruefung.verordnungsAusnahme` als Eingaben geführt, nicht hier. Die Ausnahmen nach § 3 Abs 2 sind nicht gelesen.
* Die Bestimmung, dass die Inspektion für Heizungs- und Klimaanlagen nur die zugänglichen Teile prüft (§ 13 Abs 2, § 13a Abs 2):
  Der Prüfumfang ist kein Ergebnis im Modell.

@key 20001306/p11/abs1/satz1
@key 20001306/p12/abs1/satz1
@nicht-modelliert 20001306/p12/abs1/z1: erste umfassende Überprüfung binnen vier Wochen; in Gesetz § 20 Abs 1 modelliert, die Frist nicht berechnet.
@nicht-modelliert 20001306/p11/abs2: Art der Messung und Grenzwerte bei der einfachen Überprüfung; Prüfmethode, keine Rechtsfolge im Modell.
@nicht-modelliert 20001306/p11/abs3: Grenzwertprüfung (Abgasverlust, CO, NOx) bei der einfachen Überprüfung; nicht modelliert.
@nicht-modelliert 20001306/p11/abs4: Prüfprotokoll nach Anlage 2; keine Frist im Modell.
@nicht-modelliert 20001306/p11/abs5: Hinweis auf eine bevorstehende Inspektion; keine Rechtsfolge im Modell.
@nicht-modelliert 20001306/p12/abs2: Entfall der einfachen Überprüfung in den Jahren der umfassenden; als Lesart unter „offen“ oben.
@nicht-modelliert 20001306/p12/abs3: Messung der umfassenden Überprüfung (Laststufen, Halbstundenmittelwerte); nicht modelliert.
@nicht-modelliert 20001306/p12/abs4: Einhaltung der Emissionsgrenzwerte bei der umfassenden Überprüfung; nicht modelliert.
@nicht-modelliert 20001306/p12/abs5: Prüfprotokoll; keine Frist im Modell.
@nicht-modelliert 20001306/p12/abs6: Hinweis auf die Inspektion; keine Rechtsfolge im Modell.
@key 20001306/p13/abs1/satz1
@key 20001306/p13a/abs1/satz1
@nicht-modelliert 20001306/p13/abs2: Prüfumfang bei der Inspektion (Überdimensionierung, Wirkungsgrad, Regelung); kein Ergebnis im Modell.
@nicht-modelliert 20001306/p13/abs3: erste Inspektion binnen eines Jahres ab Inkrafttreten; Frist nicht berechnet.
@nicht-modelliert 20001306/p13/abs4: Ausnahme für die Dimensionierungsprüfung ohne Änderungen; nicht modelliert.
@nicht-modelliert 20001306/p13/abs5: Lüftungsanlagen, die schon bei der Inspektion nach § 13a geprüft sind; nicht modelliert.
@nicht-modelliert 20001306/p13/abs6: Inspektionsbericht nach Anlage 3; keine Frist im Modell.
@nicht-modelliert 20001306/p13a/abs2: Prüfumfang bei der Klimaanlagen-Inspektion; kein Ergebnis im Modell.
@nicht-modelliert 20001306/p13a/abs3: erste Inspektion binnen eines Jahres ab Inkrafttreten; Frist nicht berechnet.
@nicht-modelliert 20001306/p13a/abs4: Ausnahme für die Dimensionierungsprüfung ohne Änderungen; nicht modelliert.
@nicht-modelliert 20001306/p13a/abs5: Lüftungsanlagen bei kombinierter Anlage; nicht modelliert.
@nicht-modelliert 20001306/p13a/abs6: Inspektionsbericht nach Anlage 3a; keine Frist im Modell.

## Rechtsprechung

Abfrage „Steiermärkische Heizungs- und Klimaanlagenverordnung“ im RIS (Vwgh, Lvwg, Vfgh) am 30. Dezember 2026: kein Rechtssatz
zu dieser Verordnung gefunden. Abfrage nach Norm am 31. Dezember 2026 (Vwgh, Lvwg Steiermark): § 11 ohne Treffer. Nicht abgefragt
sind § 12, § 13 und § 13a (offen). Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: §§ 11, 12, 13, 13a StHKanlVO 2021 (einfache und umfassende Überprüfung je Nennwärme und Brennstoff, Inspektion über 70 kW) | `gas_unter_26_drei_jahre`, `hkanl_einklang_umfassend`

namespace AustrianLawLean.StmkHKanlVO.Ueberpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkHKanlG.Begriffe

/-- Geltungsbeginn der modellierten Fassung der §§ 11 bis 13a: 16. Oktober 2021 (LGBl. Nr. 95/2021, § 20a Abs 2). -/
def giltAbVO : Datum := ⟨2021, 10, 16⟩

/-- Anlagenart nach § 11 Abs 1 (Feuerungsanlagen, Warmwasserbereiter nach § 2 Z 38, Blockheizkraftwerke, Gasturbinen). -/
inductive Anlage where
  | feuerung
  | warmwasserbereiter
  | bhkw
  | gasturbine
  deriving DecidableEq, Repr

/-- Intervall einer Überprüfung oder Inspektion. `nichtHier`: diese
Vorschrift gilt für den Fall nicht (der Fall fällt unter eine andere Vorschrift). `offen`: die Lesart ist offen. -/
inductive Intervall where
  | jaehrlich
  | zweiJahre
  | dreiJahre
  | fuenfJahre
  | nichtHier
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 1 bis 3 (wiederkehrende einfache Überprüfung, Intervall). Z 1: Gasfeuerungen unter 26 kW alle drei Jahre
(Lesart: vorrangig vor Z 2; mit nicht standardisiertem Brennstoff gegen Z 3 `offen`). Z 2: Feuerungen unter 50 kW und
Warmwasserbereiter ab 26 kW mit standardisierten oder fossilen Brennstoffen alle zwei Jahre. Z 3: jährlich bei nicht
standardisierten biogenen Brennstoffen (Feuerungen unter 50 kW, Warmwasserbereiter ab 26 kW), bei Feuerungen ab 50 kW,
Blockheizkraftwerken und Gasturbinen. Warmwasserbereiter unter 26 kW und ab 50 kW (dort nur mit fossilem oder
standardisiertem Brennstoff) `offen`. Zwischen 1 MW und 20 MW Brennstoffwärme `offen`; über 20 MW `nichtHier` (jedes Jahr
umfassend, § 12 Abs 2); Gründe im Kopf. Vor dem 16. Oktober 2021 `none`. Die Ausnahmen des § 10 Abs 3 sind hier nicht
geprüft. Nennwärme und Brennstoffwärme in kW, `gas` ist eine Tatsache.
@key 20001306/p11/abs1 -/
def einfach (tag : Datum) (anlage : Anlage) (gas : Bool) (nennKW bwlKW : Nat) (brennstoff : Brennstoff) : Option Intervall :=
  if Datum.lt tag giltAbVO then none
  else if 20000 < bwlKW then some .nichtHier
  else if 1000 ≤ bwlKW then some .offen
  else match anlage with
    | .bhkw => some .jaehrlich
    | .gasturbine => some .jaehrlich
    | .warmwasserbereiter =>
        if nennKW < 26 then some .offen
        else if brennstoff = .nichtStandardisiertBiogen then some .jaehrlich
        else if 50 ≤ nennKW then some .offen
        else some .zweiJahre
    | .feuerung =>
        if gas && nennKW < 26 then
          if brennstoff = .fossilOderStandardisiert then some .dreiJahre else some .offen
        else if 50 ≤ nennKW then some .jaehrlich
        else if brennstoff = .fossilOderStandardisiert then some .zweiJahre
        else some .jaehrlich

/-- § 12 Abs 1 Z 2 und 3 (wiederkehrende umfassende Überprüfung, Intervall): Feuerungsanlagen, Blockheizkraftwerke und Gasturbinen
mit 1 MW bis höchstens 20 MW Brennstoffwärme alle drei Jahre (Grenze 20 MW eingeschlossen), über 20 MW jährlich. Unter 1 MW gilt
diese Vorschrift nicht (`nichtHier`, dann § 11). Vor dem 16. Oktober 2021 `none`.
@key 20001306/p12/abs1 -/
def umfassend (tag : Datum) (bwlKW : Nat) : Option Intervall :=
  if Datum.lt tag giltAbVO then none
  else if bwlKW < 1000 then some .nichtHier
  else if bwlKW ≤ 20000 then some .dreiJahre
  else some .jaehrlich

/-- § 13 Abs 1 und § 13a Abs 1: regelmäßige Inspektion nach den Regeln der Technik alle fünf Jahre, bei Heizungsanlagen (und
kombinierten Heizungs- und Lüftungsanlagen) mit mehr als 70 kW Nennwärmeleistung und bei Klimaanlagen mit mehr als 70 kW
Nennkälteleistung. Die Grenze 70 kW ist nicht eingeschlossen. Unter oder gleich 70 kW: `nichtHier`. Vor dem 16. Oktober 2021
`none`: die Fassung ist nicht gelesen.
@key 20001306/p13/abs1 -/
def inspektionsIntervall (tag : Datum) (kw : Nat) : Option Intervall :=
  if Datum.lt tag giltAbVO then none
  else if 70 < kw then some .fuenfJahre
  else some .nichtHier

/-- **Satz (Gasfeuerung unter 26 kW):** Eine Gasfeuerung mit 20 kW braucht die einfache Überprüfung alle drei Jahre (Lesart,
siehe Kopf); ohne Gas (fossil, gleiche Leistung) sind es zwei Jahre. -/
theorem gas_unter_26_drei_jahre :
    einfach ⟨2026, 1, 1⟩ .feuerung true 20 300 .fossilOderStandardisiert = some .dreiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 20 300 .fossilOderStandardisiert = some .zweiJahre := by
  decide

/-- **Satz (Grenzen der Feuerungen):** 25 kW Gas: drei Jahre; 26 kW Gas: zwei Jahre (Gas, aber nicht unter 26 kW). 49 kW
fossil: zwei Jahre; 50 kW fossil: jährlich (Grenze eingeschlossen). -/
theorem feuerung_grenzen :
    einfach ⟨2026, 1, 1⟩ .feuerung true 25 300 .fossilOderStandardisiert = some .dreiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung true 26 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 49 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 50 300 .fossilOderStandardisiert = some .jaehrlich := by
  decide

/-- **Satz (nicht standardisierte Brennstoffe):** Stroh in einer Feuerung unter 50 kW ist jährlich zu prüfen (§ 11 Abs 1 Z 3 erster
Strich), ebenso in einem Warmwasserbereiter ab 26 kW. -/
theorem biogen_jaehrlich :
    einfach ⟨2026, 1, 1⟩ .feuerung false 40 300 .nichtStandardisiertBiogen = some .jaehrlich ∧
      einfach ⟨2026, 1, 1⟩ .warmwasserbereiter false 26 300 .nichtStandardisiertBiogen = some .jaehrlich := by
  decide

/-- **Satz (Warmwasserbereiter, Grenzen):** Unter 26 kW offen, von 26 bis unter 50 kW mit fossilem Brennstoff alle zwei Jahre,
ab 50 kW offen (Kopf). -/
theorem warmwasser_grenzen :
    einfach ⟨2026, 1, 1⟩ .warmwasserbereiter true 25 300 .fossilOderStandardisiert = some .offen ∧
      einfach ⟨2026, 1, 1⟩ .warmwasserbereiter true 26 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .warmwasserbereiter true 49 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .warmwasserbereiter true 50 300 .fossilOderStandardisiert = some .offen := by
  decide

/-- **Satz (Blockheizkraftwerk und Gasturbine):** Unter 1 MW jährlich (§ 11 Abs 1 Z 3 vierter und fünfter Strich). -/
theorem bhkw_jaehrlich :
    einfach ⟨2026, 1, 1⟩ .bhkw false 300 300 .fossilOderStandardisiert = some .jaehrlich ∧
      einfach ⟨2026, 1, 1⟩ .gasturbine false 300 300 .fossilOderStandardisiert = some .jaehrlich := by
  decide

/-- **Satz (ab 1 MW):** Die einfache Überprüfung zwischen den Jahren der umfassenden ist ab 1 MW offen (Lesart). -/
theorem ab_1mw_offen :
    einfach ⟨2026, 1, 1⟩ .feuerung false 500 1000 .fossilOderStandardisiert = some .offen ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 500 20001 .fossilOderStandardisiert = some .nichtHier := by
  decide

/-- **Satz (Gasfeuerung mit nicht standardisiertem Brennstoff):** Unter 26 kW treffen Z 1 (drei Jahre) und Z 3 (jährlich) zu; das
Modell entscheidet nicht (siehe Kopf). -/
theorem gas_nicht_standardisiert_offen :
    einfach ⟨2026, 1, 1⟩ .feuerung true 20 300 .nichtStandardisiertBiogen = some .offen := by
  decide

/-- **Satz (Geltungsbeginn):** An jedem Tag vor dem 16. Oktober 2021 gibt § 11 kein Ergebnis aus der modellierten Fassung. -/
theorem vor_geltungsbeginn_einfach (tag : Datum) (h : Datum.lt tag giltAbVO = true) (anlage : Anlage) (gas : Bool)
    (nennKW bwlKW : Nat) (b : Brennstoff) : einfach tag anlage gas nennKW bwlKW b = none := by
  simp [einfach, h]

example : Datum.lt ⟨2021, 10, 15⟩ giltAbVO = true := by decide

/-- **Satz (umfassend, Grenzen):** 999 kW: nicht hier (§ 11); 1 000 kW und 20 000 kW: alle drei Jahre; 20 001 kW: jährlich. -/
theorem hkanl_umfassend_grenzen :
    umfassend ⟨2026, 1, 1⟩ 999 = some .nichtHier ∧
      umfassend ⟨2026, 1, 1⟩ 1000 = some .dreiJahre ∧
      umfassend ⟨2026, 1, 1⟩ 20000 = some .dreiJahre ∧
      umfassend ⟨2026, 1, 1⟩ 20001 = some .jaehrlich := by
  decide

/-- **Satz (Inspektion, Grenze):** 70 kW sind nicht über 70 kW (keine Inspektion nach dieser Vorschrift); 71 kW sind es:
fünf Jahre. -/
theorem hkanl_inspektion_grenze :
    inspektionsIntervall ⟨2026, 1, 1⟩ 70 = some .nichtHier ∧ inspektionsIntervall ⟨2026, 1, 1⟩ 71 = some .fuenfJahre ∧
      inspektionsIntervall ⟨2021, 10, 15⟩ 71 = none := by
  decide

/-- **Satz (Gesetz und Verordnung, umfassend):** Für 1 MW bis unter 50 MW Brennstoffwärme verlangt das Gesetz die umfassende
Überprüfung (§ 21 Abs 1 Z 1 StHKanlG), und die Verordnung gibt dafür ein Intervall (§ 12 Abs 1 Z 2 und 3): bis 20 MW alle drei
Jahre, darüber jährlich. -/
theorem hkanl_einklang_umfassend (b : Nat) (h1 : 1000 ≤ b) (h2 : b < 50000) :
    AustrianLawLean.StmkHKanlG.Ueberpruefung.wiederkehrend ⟨2026, 1, 1⟩ true false b false = .art .umfassend ∧
      umfassend ⟨2026, 1, 1⟩ b = some (if b ≤ 20000 then .dreiJahre else .jaehrlich) := by
  have hg : Datum.lt ⟨2026, 1, 1⟩ AustrianLawLean.StmkHKanlG.Ueberpruefung.giltAb = false := by decide
  have hn : ¬ b < 1000 := by omega
  constructor
  · unfold AustrianLawLean.StmkHKanlG.Ueberpruefung.wiederkehrend
    simp [hg, AustrianLawLean.StmkHKanlG.Ueberpruefung.imAnwendungsbereich, hn, h2]
  · have hg2 : Datum.lt ⟨2026, 1, 1⟩ giltAbVO = false := by decide
    simp only [umfassend, hg2, hn, ite_false, Bool.false_eq_true]
    split <;> rfl

example : (1000 : Nat) ≤ 30000 ∧ (30000 : Nat) < 50000 := by decide

/-- **Nicht-Leerheit (Ergebnisse):** Jedes Ergebnis, das `einfach` ausgeben kann, kommt vor (jährlich, zwei, drei Jahre,
`nichtHier`, `offen`). -/
theorem alle_turnusse_bewohnt :
    einfach ⟨2026, 1, 1⟩ .bhkw false 300 300 .fossilOderStandardisiert = some .jaehrlich ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 20 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung true 20 300 .fossilOderStandardisiert = some .dreiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 500 20001 .fossilOderStandardisiert = some .nichtHier ∧
      einfach ⟨2026, 1, 1⟩ .warmwasserbereiter false 20 300 .fossilOderStandardisiert = some .offen := by
  decide

end AustrianLawLean.StmkHKanlVO.Ueberpruefung
