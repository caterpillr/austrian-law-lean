import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Gewaltschutzeinrichtungsgesetz – StGschEG (Hilfe in Frauenschutzeinrichtungen, §§ 1, 3, 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000065, abgerufen am 28. Dezember 2026.
Dokumentnummern (LST…): § 1 LST40000873 und § 3 LST40000875 (beide ab 1. April 2005), § 4 LST40025986 (ab 1. Jänner 2023
laut RIS; Anmerkung: Fassung LGBl. Nr. 35/2020).
Nicht modelliert: der zweite Abschnitt (Kinderschutz,
§§ 10, 11: „sollen“ ohne Rechtsfolge), die Kostentragung (§ 9 nach dem StSPFLG), die Tagsätze
(§ 7: Verordnung) und Gebührenbefreiung (§ 5).

§ 1 StGschEG (Wortlaut): „Das Land gewährt Frauen und Minderjährigen, die mit diesen im gemeinsamen
Haushalt leben, Hilfe in Frauenschutzeinrichtungen, wenn sie Gewalt (§ 3 Abs. 1 Z 2) durch einen nahen
Angehörigen im Sinne des § 382b Abs. 3 Exekutionsordnung […] ausgesetzt sind.“

§ 3 Abs 1 StGschEG (Wortlaut): „Anspruch auf Hilfe haben die in § 1 genannten Personen, wenn sie 1. ihren
gewöhnlichen Aufenthalt im Land Steiermark haben, 2. akuter physischer, psychischer oder sexueller -Gewalt
von nahen Angehörigen ausgesetzt sind, 3. zur Bewältigung der Gewaltsituation und zu ihrem Schutz einen
Aufenthalt in einer sicheren Umgebung anstreben und 4. Hilfe in einer Einrichtung in Anspruch nehmen, mit
der das Land eine Vereinbarung gemäß § 13 abgeschlossen hat oder welche das Land selbst -anbietet.“ (Schreibweise
wie im RIS, mit Bindestrich vor dem Wort.)

§ 3 Abs 2 StGschEG (Wortlaut, Auszug): „Die Leitung der Frauenschutzeinrichtung hat die Landesregierung
innerhalb von drei Tagen von der Aufnahme zu verständigen. […] Wenn die Landesregierung innerhalb von
14 Tagen feststellt, dass die Voraussetzungen für eine Unterbringung nicht vorliegen, werden ab
Verständigung der Frauenschutzeinrichtung keine Tagsätze mehr bezahlt.“

§ 4 Abs 1 bis 3 StGschEG (Wortlaut, Auszug): „(1) Die Hilfe ist […] bis zur Beendigung des Aufenthalts,
längstens jedoch für zwei Monate zu gewähren. (2) […] ist auf Antrag eine Verlängerung der Hilfeleistung
für zwei weitere Monate zu bewilligen. (3) Aus besonders berücksichtigungswürdigen Gründen kann auf Antrag
eine weitere Verlängerung der Hilfeleistung um bis zu zwei Monate bewilligt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Modell gibt die Fassung vom 28. Dezember 2026 wieder. § 1 und § 3 gelten laut RIS seit 1. April 2005, § 4 seit
1. Jänner 2023. Frühere Fassungen sind nicht geprüft.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (Landesverwaltungsgericht Steiermark): ‚Frauenschutzeinrichtung‘ (72 Treffer, 10 gesehen),
‚Frauenschutzeinrichtung UND Verlängerung‘ (4, alle gesehen), ‚Gewaltschutzeinrichtungsgesetz‘ (78, 10 gesehen). Keine der
gesehenen Entscheidungen zitiert das StGschEG; sie betreffen das SUG, das MSG und die Grundversorgung. Zur Verlängerung
nach § 4 Abs 4, zu den Tagsätzen nach § 3 Abs 2 und zum Personenkreis des § 1 ist damit nichts gefunden. Die nicht
gesehenen Treffer sind offen; Verwaltungsgerichtshof: ‚Gewaltschutzeinrichtungsgesetz‘ (0).

## Befunde

* **Erwachsene Männer sind nach dem Wortlaut nicht erfasst.** § 1 nennt Frauen und Minderjährige, die mit diesen im
  Haushalt leben; ein minderjähriger Sohn fällt darunter. Ein gewaltbetroffener erwachsener Mann hat nach diesem
  Gesetz keinen Anspruch auf Hilfe in einer Frauenschutzeinrichtung (`anspruch_nur_frau_oder_minderjaehrig`).
* **Die Höchstdauer ist sechs Monate, aber nur mit einer Ermessensentscheidung.** Der dritte Schritt
  nach § 4 Abs 3 ist eine Ermessensentscheidung; ohne ihn sind es vier Monate
  (`obergrenze_grenzen`, `hoechstens_sechs`).
* **Der Verlängerungsantrag ist spätestens zwei Wochen vor Fristablauf zu stellen** (§ 4 Abs 4, ‚längstens zwei
  Wochen vor Fristablauf‘, gelesen als ‚spätestens‘): 14 Tage davor sind rechtzeitig (`antrag_grenze_14`). Fällt
  dieser Tag auf einen arbeitsfreien Tag, sagt der Text nicht, ob der nächste Werktag noch genügt: bis dahin offen, danach nicht.
* **Die Tagsätze enden nur bei einer Feststellung innerhalb von 14 Tagen.** Stellt das Land später fest,
  dass die Voraussetzungen fehlen, schweigt der Text; das Ergebnis ist dann offen
  (`tagsatz_nach_14_tagen_offen`). Ab wann die 14 Tage laufen, sagt der Text nicht.

## Nicht modelliert

* **Kosten bis zur Rechtskraft** der Entscheidung über die Verlängerung (§ 4 Abs 4 zweiter Satz, § 9): kein Betrag
  im Modell.
* **Verlängerungen nach § 4 Abs 2 und 3:** die Voraussetzungen nach § 3 Abs 1 Z 3 für Abs 2 sind eine Eingabe.
* **Glaubhaftmachung bei der Aufnahme** (§ 3 Abs 3): die Voraussetzungen der Ziffern 1 bis 3 sind glaubhaft zu machen;
  das Modell nimmt sie als festgestellt an (Eingabe).
* **Täterbezogene Intervention** (3. Abschnitt, § 12) und die gemeinsamen Bestimmungen (4. Abschnitt): nicht modelliert.
* **Tagsätze** (§ 7, Verordnung): kein Betrag im Modell.
* **Kinderschutzeinrichtungen** (§§ 10, 11): „sollen“, ohne Rechtsfolge für den Einzelfall.
* **Verständigung über Aufnahme**: die Frist von drei Tagen wird als Differenz zwischen Aufnahmetag und
  Verständigungstag gerechnet (Lesart; ein Tag als Aufnahmetag zählt nicht mit). Ob die Frist auf einen Werktag
  verschoben wird, regelt der Text nicht; das Modell verschiebt nicht (Lesart).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGschEG.Hilfe

open AustrianLawLean.Grundlagen.Wertung

/-- § 1: Personenkreis. `frau` und `minderjaehrigMitFrau` (Minderjährige, die mit der Frau im
gemeinsamen Haushalt leben) fallen unter § 1; `andere` (etwa ein erwachsener Mann) nicht. -/
inductive Person where
  | frau
  | minderjaehrigMitFrau
  | andere
  deriving DecidableEq

/-- § 3 Abs 1: die Tatsachen der vier Ziffern. Pflichtangaben, keine Voreinstellung. -/
structure Tatsachen where
  /-- § 3 Abs 1 Z 1: gewöhnlicher Aufenthalt in der Steiermark. -/
  gewoehnlicherAufenthaltSteiermark : Bool
  /-- § 3 Abs 1 Z 2: akute Gewalt durch einen nahen Angehörigen. -/
  akuteGewalt : Bool
  /-- § 3 Abs 1 Z 3: Aufenthalt in einer sicheren Umgebung wird angestrebt. -/
  sicherAufenthaltAngestrebt : Bool
  /-- § 3 Abs 1 Z 4: Einrichtung mit Vereinbarung nach § 13 oder vom Land selbst angeboten. -/
  einrichtungVereinbart : Bool

/-- § 1 und § 3 Abs 1: der Anspruch auf Hilfe steht fest, wenn die Person unter § 1 fällt und alle vier
Ziffern erfüllt sind. -/
def anspruchFestgestellt (p : Person) (t : Tatsachen) : Bool :=
  p != .andere && t.gewoehnlicherAufenthaltSteiermark && t.akuteGewalt && t.sicherAufenthaltAngestrebt
    && t.einrichtungVereinbart

/-- § 4 Abs 1 bis 3: höchstens Monate der Hilfe. `v2`: Verlängerung nach Abs 2 bewilligt; `v3`:
weitere Verlängerung nach Abs 3 bewilligt (Ermessen). Lesart: Abs 3 setzt Abs 2 voraus, ohne `v2`
gilt zwei Monate, auch wenn `v3` gesetzt ist. -/
def obergrenzeMonate (v2 v3 : Bool) : Nat :=
  if v2 then (if v3 then 6 else 4) else 2

/-- § 3 Abs 2 erster Satz: Verständigung innerhalb von drei Tagen (Tagesdifferenz zum Aufnahmetag). Lesart ohne
Verschiebung: ob eine Frist an einem Wochenende oder Feiertag auf den nächsten Werktag rutscht, regelt der Text
nicht und dieses Modell rechnet es nicht nach. -/
def verstaendigungRechtzeitig (tageNachAufnahme : Nat) : Bool := decide (tageNachAufnahme ≤ 3)

/-- § 3 Abs 2 zweiter Satz: Tagsätze enden mit der Verständigung, wenn das Land innerhalb von 14 Tagen
feststellt, dass die Voraussetzungen fehlen. `feststellung`: Tage bis zur Feststellung, gezählt ab einem Zeitpunkt,
den der Text nicht nennt (`none`: keine Feststellung). Ohne Feststellung oder nach 14 Tagen schweigt der Text: `offen`. -/
def tagsatzStopp (feststellung : Option Nat) (voraussetzungenFehlen : Bool) : Wertung :=
  match feststellung with
  | none => .offen
  | some tage =>
    if voraussetzungenFehlen then (if tage ≤ 14 then .ja else .offen) else .nein

/-- § 4 Abs 4: der Antrag auf Verlängerung ist spätestens zwei Wochen vor Fristablauf einzubringen (Lesart zu
‚längstens‘). `verschiebung`: Ist der 14. Tag davor arbeitsfrei, die Tage bis zum nächsten Werktag, sonst 0. Ein Antrag,
der nur durch die Verschiebung noch rechtzeitig wäre, ist `offen`, weil der Text sie nicht regelt; später ist er verspätet. -/
def antragRechtzeitig (tageVorFristablauf verschiebung : Nat) : Wertung :=
  if 14 ≤ tageVorFristablauf then .ja else if 14 ≤ tageVorFristablauf + verschiebung then .offen else .nein

/-- Datum als Zahl Jahr·10000 + Monat·100 + Tag, für den Vergleich mit dem Inkrafttreten. -/
def datumKey (jahr monat tag : Nat) : Nat := jahr * 10000 + monat * 100 + tag

/-- Stichtag: die Fassung von § 4 gilt laut RIS ab 1. Jänner 2023; davor keine Aussage. -/
def obergrenzeAm (stichtag : Nat) (v2 v3 : Bool) : Option Nat :=
  if stichtag < datumKey 2023 1 1 then none else some (obergrenzeMonate v2 v3)

/-! ## Sätze und Beispiele -/

/-- § 1: eine Person außerhalb des Personenkreises hat keinen Anspruch, auch bei allen Tatsachen. -/
theorem anspruch_nur_frau_oder_minderjaehrig (t : Tatsachen) :
    anspruchFestgestellt .andere t = false := by
  unfold anspruchFestgestellt
  simp

/-- Beispiel: eine Frau mit allen vier Ziffern erfüllt. -/
example : anspruchFestgestellt .frau ⟨true, true, true, true⟩ = true := by decide

/-- Beispiel: Minderjährige im Haushalt mit einer Frau, die Ziffer 4 nicht erfüllt (keine Vereinbarung):
kein Anspruch. -/
example : anspruchFestgestellt .minderjaehrigMitFrau ⟨true, true, true, false⟩ = false := by decide

/-- § 4 Abs 1 bis 3: 2, 4 und 6 Monate sind die Stufen der Obergrenze. -/
theorem obergrenze_grenzen : obergrenzeMonate false false = 2 ∧ obergrenzeMonate true false = 4 ∧
    obergrenzeMonate true true = 6 := by decide

/-- § 4: über alle Eingaben bleibt die Hilfe höchstens sechs Monate. -/
theorem hoechstens_sechs : ∀ v2 v3 : Bool, obergrenzeMonate v2 v3 ≤ 6 := by decide

/-- § 3 Abs 2: der dritte Tag nach der Aufnahme ist noch rechtzeitig, der vierte nicht. -/
theorem verstaendigung_grenze : verstaendigungRechtzeitig 3 = true ∧
    verstaendigungRechtzeitig 4 = false := by decide

/-- § 3 Abs 2: Feststellung am 14. Tag mit fehlenden Voraussetzungen beendet die Tagsätze. -/
theorem tagsatz_am_14_tag : tagsatzStopp (some 14) true = .ja := by decide

/-- § 3 Abs 2: Feststellung nach 14 Tagen, der Text schweigt: offen. -/
theorem tagsatz_nach_14_tagen_offen : tagsatzStopp (some 15) true = .offen := by decide

/-- § 3 Abs 2: ohne Feststellung ist nichts entschieden. -/
example : tagsatzStopp none true = .offen := by decide

/-- § 3 Abs 2: liegen die Voraussetzungen vor, enden die Tagsätze nicht (nein). -/
example : tagsatzStopp (some 5) false = .nein := by decide

/-- Stichtag: vor dem 1. Jänner 2023 keine Aussage, danach sechs Monate mit beiden Verlängerungen. -/
theorem obergrenze_stichtag : obergrenzeAm (datumKey 2022 12 31) true true = none ∧
    obergrenzeAm (datumKey 2023 1 1) true true = some 6 := by decide

/-- § 4 Abs 4: 14 Tage vor Fristablauf sind rechtzeitig, 13 nicht. Ist der 14. Tag davor ein Sonntag (ein Tag Verschiebung),
ist der 13. offen, der 12. verspätet. -/
theorem antrag_grenze_14 : antragRechtzeitig 14 0 = .ja ∧ antragRechtzeitig 13 0 = .nein ∧
    antragRechtzeitig 13 1 = .offen ∧ antragRechtzeitig 12 1 = .nein := by decide

end AustrianLawLean.StGschEG.Hilfe

-- Modultabelle: § 1, § 3 Abs 1 und 2, § 4 Abs 1 bis 3 StGschEG | `anspruchFestgestellt`, `obergrenzeMonate`, `tagsatzStopp`
