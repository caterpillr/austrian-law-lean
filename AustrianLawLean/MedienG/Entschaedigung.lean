/-!
# Entschädigung bei Persönlichkeitsverletzung in Medien (§§ 6, 8 MedienG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. MedienG § 6 (`NOR40229339`), § 8
(`NOR40229344`).

Zitate:
* **§ 6 Abs 1 MedienG:** „Wird in einem Medium der objektive Tatbestand der üblen Nachrede, der
  Beschimpfung, der Verspottung oder der Verleumdung hergestellt, so hat der Betroffene gegen den
  Medieninhaber Anspruch auf eine Entschädigung für die erlittene persönliche Beeinträchtigung (§ 8
  Abs. 1).“
* **§ 6 Abs 2 MedienG:** „Der Anspruch nach Abs. 1 besteht nicht, wenn 1. es sich um einen
  wahrheitsgetreuen Bericht über eine Verhandlung in einer öffentlichen Sitzung des Nationalrates, des
  Bundesrates, der Bundesversammlung, eines Landtages oder eines Ausschusses eines dieser allgemeinen
  Vertretungskörper handelt, 2. im Falle einer üblen Nachrede a) die Veröffentlichung wahr ist oder b)
  ein überwiegendes Interesse der Öffentlichkeit an der Veröffentlichung bestanden hat und auch bei
  Aufwendung der gebotenen journalistischen Sorgfalt hinreichende Gründe vorgelegen sind, die
  Behauptung für wahr zu halten, 3. es sich um eine unmittelbare Ausstrahlung im Rundfunk
  (Live-Sendung) handelt, ohne daß ein Mitarbeiter oder Beauftragter des Rundfunks die gebotene
  journalistische Sorgfalt außer acht gelassen hat, 3a. es sich um die Abrufbarkeit auf einer Website
  handelt, ohne dass der Medieninhaber oder einer seiner Mitarbeiter oder Beauftragten die gebotene
  Sorgfalt außer Acht gelassen hat, oder 4. es sich um eine wahrheitsgetreue Wiedergabe der Äußerung
  eines Dritten handelt und ein überwiegendes Interesse der Öffentlichkeit an der Kenntnis der
  zitierten Äußerung bestanden hat.“
* **§ 6 Abs 3 MedienG:** „Bezieht sich die Veröffentlichung auf den höchstpersönlichen Lebensbereich,
  so ist der Anspruch nach Abs. 1 nur aus dem Grunde des Abs. 2 Z 1, des Abs. 2 Z 2 lit. a, des
  Abs. 2 Z 3 oder des Abs. 2 Z 3a ausgeschlossen, im Falle des Abs. 2 Z 2 lit. a aber nur, wenn die
  veröffentlichten Tatsachen in unmittelbarem Zusammenhang mit dem öffentlichen Leben stehen.“
* **§ 8 Abs 1 MedienG (Auszug):** „Der Entschädigungsbetrag ist mit mindestens 100 Euro festzusetzen
  und darf den Betrag von 40 000 Euro, nach den §§ 6, 7 oder 7c bei besonders schwerwiegenden
  Auswirkungen der Veröffentlichung und grob fahrlässigem oder vorsätzlichem Verhalten des
  Medieninhabers oder seines Mitarbeiters jedoch den Betrag von 100 000 Euro nicht übersteigen.“
* **§ 8 Abs 3 MedienG** (Auszug): „Das Vorliegen der Ausschlußgründe nach § 6 Abs. 2, § 7 Abs. 2, § 7a
  Abs. 3 und § 7b Abs. 2 hat der Medieninhaber zu beweisen. Beweise darüber sind nur aufzunehmen, wenn
  sich der Medieninhaber auf einen solchen Ausschlußgrund beruft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "MedienG §6" --gericht Justiz` (60 Treffer, zehn gesichtet):
* **RS0111733** (zu § 6 Abs 2 Z 4, auch ABGB § 1330): Unter der Voraussetzung, dass „das bekämpfte
  Zitat in einer wahrheitsgetreuen Wiedergabe der Äußerung des Dritten besteht und keine Identifikation
  des Verbreiters mit der veröffentlichten Meinung des Zitierten stattfand“, sei zu prüfen, ob sich aus
  der gebotenen Interessenabwägung ein Rechtfertigungsgrund ergibt. Das Modell nimmt die
  Abwägung nicht vor: Der Aufrufer übergibt den Grund `Grund.zitatDritter` in `gruende`, wenn die
  Voraussetzungen (wahrheitsgetreue Wiedergabe, keine Identifikation, Interessenabwägung) vorliegen.
* **RS0115694** (zu § 6 Abs 2 Z 2): „Unwahr ist eine Äußerung dann, wenn ihr sachlicher Kern im
  Zeitpunkt der Äußerung nicht mit der Wirklichkeit übereinstimmt.“ Im Modell: Der Aufrufer
  übergibt `Grund.wahrheit` in `gruende`, wenn der Wahrheitsbeweis gelingt.

## Befunde

* **Im höchstpersönlichen Lebensbereich gibt es weniger Ausnahmen (`hoechstpersoenlich_weniger_gruende`):**
  Für die Veröffentlichung aus dem höchstpersönlichen Lebensbereich scheiden das überwiegende
  öffentliche Interesse (Abs 2 Z 2 lit b) und das Zitat Dritter (Z 4) als Ausschlussgründe aus; die
  Wahrheit (Z 2 lit a) schließt den Anspruch nur aus, wenn ein unmittelbarer Zusammenhang mit dem
  öffentlichen Leben besteht.
* **Ausnahme nur für üble Nachrede (`z2_nur_uebleNachrede`):** Wahrheit und Interessenabwägung (Abs 2 Z 2)
  sind nur bei der üblen Nachrede Ausschlussgründe, nicht bei Beschimpfung, Verspottung und
  Verleumdung.
* **Rahmen (`rahmen_100_bis_40000`, `rahmen_100000`):** Die Entschädigung beträgt 100 bis 40 000 Euro, bei
  besonders schwerwiegenden Auswirkungen und grober Fahrlässigkeit oder Vorsatz nach §§ 6, 7 oder 7c bis
  100 000 Euro. Die Obergrenze 100 000 Euro gilt nicht für §§ 7a und 7b.

## Nicht modelliert

* Die Höhe im Rahmen (Umfang, Veröffentlichungswert und Auswirkungen, Rücksicht auf die
  wirtschaftliche Existenz des Medieninhabers, § 8 Abs 1 Satz 1 bis 3), das Verfahren (§ 8 Abs 2, § 8a),
  die weiteren Entschädigungstatbestände §§ 7, 7a, 7b, 7c (nur im Rahmen berücksichtigt), der objektive
  Tatbestand der üblen Nachrede und anderer Delikte (§§ 111 ff StGB; Parameter), Beweisregeln (§ 8 Abs 3:
  den Ausschlussgrund hat der Medieninhaber zu beweisen; das Modell nimmt Ausschlussgründe als
  gegeben).
* Die Frage, wer als Medieninhaber haftet, und die Haftung des Nutzers für Hass im Netz (§ 16 ECG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MedienG.Entschaedigung

/-- Die Delikte des § 6 Abs 1. -/
inductive Delikt where
  | uebleNachrede
  | beschimpfung
  | verspottung
  | verleumdung
  deriving DecidableEq, Repr

/-- Die Ausschlussgründe des § 6 Abs 2. -/
inductive Grund where
  /-- Z 1: wahrheitsgetreuer Parlamentsbericht. -/
  | parlamentsbericht
  /-- Z 2 lit a: die Veröffentlichung ist wahr (nur üble Nachrede). -/
  | wahrheit
  /-- Z 2 lit b: überwiegendes öffentliches Interesse und hinreichende Gründe, die Behauptung für wahr
      zu halten (nur üble Nachrede). -/
  | oeffentlichesInteresse
  /-- Z 3: Live-Sendung ohne Sorgfaltsverstoß. -/
  | liveSendung
  /-- Z 3a: Abrufbarkeit auf einer Website ohne Sorgfaltsverstoß. -/
  | websiteOhneSorgfaltsverstoss
  /-- Z 4: wahrheitsgetreue Wiedergabe der Äußerung eines Dritten bei überwiegendem öffentlichem
      Interesse. -/
  | zitatDritter
  deriving DecidableEq, Repr

/-- Der Vorfall. -/
structure Vorfall where
  delikt : Delikt
  /-- Der objektive Tatbestand wird in dem Medium hergestellt (Parameter). -/
  tatbestandHergestellt : Bool
  /-- Bezieht sich auf den höchstpersönlichen Lebensbereich (§ 6 Abs 3). -/
  hoechstpersoenlich : Bool
  /-- Unmittelbarer Zusammenhang der Tatsachen mit dem öffentlichen Leben (§ 6 Abs 3 letzter
      Halbsatz). -/
  zusammenhangOeffentlichesLeben : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis zu § 6. -/
inductive Ergebnis where
  | anspruch
  | tatbestandNichtHergestellt
  | ausgeschlossen (grund : Grund)
  deriving DecidableEq, Repr

/-- Kommt der Grund für diesen Vorfall in Betracht (Z 2 nur bei übler Nachrede, § 6 Abs 3 im
    höchstpersönlichen Lebensbereich)? -/
def anwendbar (v : Vorfall) : Grund → Bool
  | .parlamentsbericht => true
  | .wahrheit =>
      v.delikt == .uebleNachrede && (!v.hoechstpersoenlich || v.zusammenhangOeffentlichesLeben)
  | .oeffentlichesInteresse => v.delikt == .uebleNachrede && !v.hoechstpersoenlich
  | .liveSendung => true
  | .websiteOhneSorgfaltsverstoss => true
  | .zitatDritter => !v.hoechstpersoenlich

/-- § 6 Abs 1 bis 3 MedienG. `gruende` sind die Ausschlussgründe, die der Medieninhaber nachweist
    (§ 8 Abs 3; Parameter). -/
def pruefe (v : Vorfall) (gruende : List Grund) : Ergebnis :=
  if !v.tatbestandHergestellt then .tatbestandNichtHergestellt
  else
    match gruende.find? (anwendbar v) with
    | some g => .ausgeschlossen g
    | none => .anspruch

/-- Im höchstpersönlichen Lebensbereich sind Z 2 lit b und Z 4 nie Ausschlussgründe. -/
theorem hoechstpersoenlich_weniger_gruende (v : Vorfall) (h : v.hoechstpersoenlich = true) :
    pruefe v [.oeffentlichesInteresse, .zitatDritter] =
      (if v.tatbestandHergestellt then .anspruch else .tatbestandNichtHergestellt) := by
  cases ht : v.tatbestandHergestellt <;> simp [pruefe, anwendbar, h, ht]

/-- Wahrheit und Interessenabwägung nach Z 2 gelten nur für die üble Nachrede. -/
theorem z2_nur_uebleNachrede (v : Vorfall) (h : v.delikt ≠ .uebleNachrede)
    (ht : v.tatbestandHergestellt = true) :
    pruefe v [.wahrheit, .oeffentlichesInteresse] = .anspruch := by
  cases hd : v.delikt <;> simp_all [pruefe, anwendbar]

/-- Ein Ausschlussgrund aus Z 1 schließt den Anspruch immer aus, wenn der Tatbestand hergestellt
    ist. -/
theorem parlamentsbericht_schliesst_aus (v : Vorfall) (ht : v.tatbestandHergestellt = true) :
    pruefe v [.parlamentsbericht] = .ausgeschlossen .parlamentsbericht := by
  simp [pruefe, anwendbar, ht]

/-- Üble Nachrede über das Privatleben eines Politikers (höchstpersönlich, kein Zusammenhang). -/
def privatleben : Vorfall :=
  { delikt := .uebleNachrede, tatbestandHergestellt := true, hoechstpersoenlich := true }

/-- Üble Nachrede im öffentlichen Bereich. -/
def oeffentlich : Vorfall :=
  { delikt := .uebleNachrede, tatbestandHergestellt := true, hoechstpersoenlich := false }

/-- Nicht-Leerheit: alle Ausgänge kommen vor. -/
example :
    pruefe oeffentlich [] = .anspruch ∧
    pruefe oeffentlich [.oeffentlichesInteresse] = .ausgeschlossen .oeffentlichesInteresse ∧
    pruefe privatleben [.oeffentlichesInteresse] = .anspruch ∧
    pruefe privatleben [.wahrheit] = .anspruch ∧
    pruefe { privatleben with zusammenhangOeffentlichesLeben := true } [.wahrheit]
      = .ausgeschlossen .wahrheit ∧
    pruefe { oeffentlich with tatbestandHergestellt := false } [.wahrheit]
      = .tatbestandNichtHergestellt := by
  decide

/-- Die Entschädigungstatbestände, für die § 8 Abs 1 gilt. -/
inductive Tatbestand where
  | p6
  | p7
  | p7a
  | p7b
  | p7c
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Obergrenze in Euro. 100 000 Euro nur nach §§ 6, 7 oder 7c bei besonders
    schwerwiegenden Auswirkungen und grob fahrlässigem oder vorsätzlichem Verhalten. -/
def hoechstbetrag (t : Tatbestand) (besondersSchwer grobOderVorsatz : Bool) : Nat :=
  if (t == .p6 || t == .p7 || t == .p7c) && besondersSchwer && grobOderVorsatz then 100000
  else 40000

/-- § 8 Abs 1: Untergrenze in Euro. -/
def mindestbetrag : Nat := 100

/-- Ein Betrag liegt im gesetzlichen Rahmen. -/
def imRahmen (t : Tatbestand) (besondersSchwer grobOderVorsatz : Bool) (euro : Nat) : Bool :=
  decide (mindestbetrag ≤ euro) && decide (euro ≤ hoechstbetrag t besondersSchwer grobOderVorsatz)

/-- Der Rahmen ist nie leer: Mindestbetrag ≤ Höchstbetrag. -/
theorem rahmen_nicht_leer (t : Tatbestand) (b g : Bool) :
    mindestbetrag ≤ hoechstbetrag t b g := by
  unfold hoechstbetrag mindestbetrag
  split <;> omega

/-- Ohne die Verschärfungen sind es höchstens 40 000 Euro. -/
theorem rahmen_100_bis_40000 (t : Tatbestand) :
    hoechstbetrag t false false = 40000 ∧ hoechstbetrag t true false = 40000 ∧
    hoechstbetrag t false true = 40000 := by
  cases t <;> decide

/-- 100 000 Euro gibt es nach §§ 6, 7 und 7c, nicht nach §§ 7a und 7b. -/
theorem rahmen_100000 :
    hoechstbetrag .p6 true true = 100000 ∧ hoechstbetrag .p7 true true = 100000 ∧
    hoechstbetrag .p7c true true = 100000 ∧ hoechstbetrag .p7a true true = 40000 ∧
    hoechstbetrag .p7b true true = 40000 := by
  decide

/-- Nicht-Leerheit: 50 000 Euro sind nur mit den Verschärfungen im Rahmen; 99 Euro nie. -/
example :
    imRahmen .p6 false false 50000 = false ∧ imRahmen .p6 true true 50000 = true ∧
    imRahmen .p6 false false 99 = false ∧ imRahmen .p7a true true 50000 = false := by
  decide

end AustrianLawLean.MedienG.Entschaedigung
