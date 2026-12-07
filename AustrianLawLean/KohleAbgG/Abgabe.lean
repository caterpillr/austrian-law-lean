import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Kohleabgabe: Steuergegenstand, Befreiungen, Satz und Bagatellgrenze (§§ 1 bis 6 KohleAbgG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (unverändert gegenüber der Fassung vom 3. Jänner 2024), CC BY 4.0.
Kohleabgabegesetz (KohleAbgG, BGBl. I Nr. 71/2003, Art 53 des Budgetbegleitgesetzes 2003) § 1 (`NOR40043726`), § 2
(`NOR40054350`), § 3 (`NOR40043728`), § 4 (`NOR40043729`), § 5 (`NOR40043730`), § 6 (`NOR40258757`), § 8 (`NOR40258758`),
zuletzt geändert durch BGBl. I Nr. 201/2023.

## Zitate

* **§ 1 Abs 1 bis 3 KohleAbgG:** „Der Kohleabgabe unterliegen 1. Die Lieferung von Kohle im Steuergebiet, ausgenommen die Lieferung
  an Kohlehändler zur Weiterlieferung. 2. Der Verbrauch von Kohle durch Kohlehändler oder Kohleerzeuger und der Verbrauch von selbst
  in das Steuergebiet verbrachter Kohle im Steuergebiet.“ „Die Lieferung im Sinne des Abs. 1 Z 1 erfolgt an dem Ort, an dem der
  Empfänger über die Kohle verfügen kann.“ „Steuergebiet im Sinne dieses Bundesgesetzes ist das Bundesgebiet mit Ausnahme der
  Ortsgemeinden Jungholz (Tirol) und Mittelberg (Vorarlberg).“
* **§ 2 Abs 1 KohleAbgG:** „Kohle im Sinne dieses Bundesgesetzes sind Waren der Positionen - 2701 (Steinkohle; Steinkohlenbriketts
  und ähnlich aus Steinkohle gewonnene feste Brennstoffe), - 2702 (Braunkohle, auch agglomeriert, ausgenommen Gagat) - 2704 (Koks
  und Schwelkoks, aus Steinkohle, Braunkohle oder Torf, auch agglomeriert; Retortenkohle) - 2713 (Petrolkoks, Bitumen aus Erdöl und
  andere Rückstände aus Erdöl oder Öl aus bituminösen Mineralien) und - 2714 (Naturbitumen und Naturasphalt; bituminöse oder
  ölhaltige Schiefer und Sande; Asphaltite und Asphaltgestein) der Kombinierten Nomenklatur.“
* **§ 3 Abs 1 und 2 KohleAbgG:** „Von der Kohleabgabe befreit ist 1. Kohle, soweit sie zur Erzeugung von Koks verwendet wird.
  2. Kohle, soweit sie zur Erzeugung elektrischer Energie verwendet wird. 3. Kohle, die nicht zum Verheizen oder zur Herstellung
  einer Ware zum Verheizen oder als Treibstoff oder zur Herstellung von Treibstoffen verwendet wird.“ „Die Befreiungen gemäß Abs. 1
  Z 2 und 3 erfolgen im Wege einer Vergütung an denjenigen, der die Kohle verwendet. Für das Vergütungsverfahren sind die Regelungen
  des Energieabgabenvergütungsgesetzes sinngemäß anzuwenden, wobei die Vergütung auch monatlich erfolgen kann.“
* **§ 4 KohleAbgG:** „Abgabenschuldner ist 1. im Falle des § 1 Abs. 1 Z 1 der Lieferer der Kohle, 2. im Falle des § 1 Abs. 1 Z 2
  derjenige, der die Kohle verbraucht.“ „Wird die Kohle von einem ausländischen Lieferer direkt an einen inländischen Empfänger
  geliefert, dann haftet der inländische Empfänger für die Entrichtung der Kohleabgabe.“
* **§ 5 KohleAbgG:** „Bemessungsgrundlage der Kohleabgabe ist 1. im Falle des § 1 Abs. 1 Z 1 die gelieferte Menge an Kohle in kg,
  2. im Falle des § 1 Abs. 1 Z 2 die verbrauchte Menge an Kohle in kg.“ „Die Abgabe beträgt 0,05 Euro je kg.“
* **§ 6 Abs 1 und 2 KohleAbgG:** „Der Abgabenschuldner gemäß § 4 hat bis zum 15. des auf den Kalendermonat zweitfolgenden Monats
  (Fälligkeitstag) die Abgabe für die im Kalendermonat gelieferte oder verbrauchte Menge an Kohle selbst zu berechnen und zu
  entrichten. Beträge unter 50 Euro sind nicht zu entrichten.“ „Zum letzten Fälligkeitstag für jedes Kalenderjahr sind Abweichungen
  der selbst berechneten bzw. entrichteten Beträge von der tatsächlichen Jahresabgabenschuld auszugleichen.“
* **§ 8 Abs 1 KohleAbgG:** „Dieses Bundesgesetz ist auf Vorgänge nach dem 31. Dezember 2003 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KohleAbgG §1"` und `"KohleAbgG"` (Vwgh): je 0 Treffer, die Bezeichnung im RIS ist offenbar eine andere;
daher eine Volltextsuche (OGD-Schnittstelle, Rechtssätze des VwGH) nach „Kohleabgabegesetz“: keine Entscheidung zu Steuergegenstand,
Satz oder Befreiungen, soweit gefunden. Alles Weitere ist Wortlaut.

## Befunde

* **Der Satz ist seit 2004 unverändert 0,05 Euro je kg, auch 2022 bis 2025 (`satz_konstant`):** Die Absenkungen bei Elektrizität (§ 7
  Abs 11 ElAbgG) und Erdgas (§ 8 Abs 6 ErdgasAbgG) für 2022 bis 2024 gibt es im KohleAbgG nicht; § 8 kennt nur Abs 1 und 2. 0,05 Euro je
  kg sind 50 Euro je Tonne.
* **Die Steuergegenstände reichen über die Kohle im Alltagssinn hinaus (`steuergegenstand_positionen`):** § 2 Abs 1 nennt neben den
  Positionen 2701, 2702 und 2704 auch 2713 (Petrolkoks, Bitumen aus Erdöl) und 2714 (Naturbitumen, bituminöse Schiefer und Sande).
* **Eine Befreiung gilt unmittelbar, zwei im Wege der Vergütung (`weg_der_befreiung`):** Koks-Erzeugung (Z 1) ist unmittelbar befreit;
  Stromerzeugung (Z 2) und alles andere als Verheizen oder Treibstoff (Z 3) erfolgen im Wege einer Vergütung an den Verwender (Abs 2).
  Wer Kohle zum Heizen verwendet, hat keine Befreiung (`heizen_ohne_befreiung`).
* **Der Verbrauch von selbst Hergestelltem zählt nur beim Kohleerzeuger (`Gemeinsam.tatbestaende`):** Z 2 nennt den Verbrauch durch
  Kohlehändler oder Kohleerzeuger und den Verbrauch von „selbst in das Steuergebiet verbrachter“ Kohle; anders als bei Elektrizität und
  Erdgas nicht den Verbrauch von selbst hergestellter Kohle durch jedermann (anders gelesen: Der Kohleerzeuger wird durch die erste
  Alternative erfasst).
* **Die Bagatellgrenze liegt nach der Lesart je Kalendermonat bei „unter 50 Euro“ und betrifft die Entrichtung (`bagatelle_monat`, Annahme 4):** Beträge unter 50 Euro
  sind nicht zu entrichten; 50,00 Euro sind zu entrichten (Elektrizitätsabgabe: schon der Betrag von 50 Euro nicht erhoben, siehe
  `ElAbgG.Abgabe.bagatelle_freigrenze`). Ob der Ausgleich nach Abs 2 den nicht entrichteten Betrag in der Jahresabgabenschuld wieder
  erfasst, sagt der Wortlaut nicht (offen).

**Annahme 1 (Verweis auf das EnAbgVergG):** Für das Vergütungsverfahren (Abs 2) gelten die Regelungen des Energieabgabenvergütungsgesetzes
sinngemäß; das Modell bildet nur die Befreiungsgründe ab, nicht das Verfahren (Antragsfrist: siehe `Gemeinsam.antragRechtzeitig`
für ElAbgG und ErdgasAbgG; für die Kohle nicht aus dem Wortlaut des KohleAbgG, sondern nur über den Verweis).

**Annahme 2 (Steuergebiet):** wie bei der Elektrizitätsabgabe: „im Steuergebiet“ am Ende der Z 2 wird auf beide Alternativen bezogen.

**Annahme 3 (Z 3 neben Z 1 und Z 2):** Wörtlich trifft Z 3 jede Verwendung, die nicht Verheizen oder Treibstoff ist, also auch die
Koks- und Stromerzeugung (soweit sie nicht Verheizen sind). Das Modell zählt diese Fälle nur unter Z 1 und Z 2 (ein Zweck, eine
Befreiung); die Rechtsfolge unterscheidet sich nur im Weg (Z 1 unmittelbar, Z 3 Vergütung).

**Annahme 4 (Bagatellgrenze je Kalendermonat):** Der Satz „Beträge unter 50 Euro sind nicht zu entrichten“ steht in § 6 Abs 1 nach der
Pflicht, die Abgabe „für die im Kalendermonat gelieferte oder verbrauchte Menge“ zu berechnen. Das Modell bezieht die Grenze auf den
Betrag je Kalendermonat; der Wortlaut sagt nicht ausdrücklich, ob der Monatsbetrag, die Summe je Fälligkeitstag oder die Jahresschuld
gemeint ist. Das ist eine Lesart, keine gesicherte Rechtslage.

**Annahme 5 (Weiterlieferung):** Zur Ausnahme „zur Weiterlieferung“ in § 1 Abs 1 Z 1 siehe
`Energieabgaben.Gemeinsam.Vorgang.zurWeiterlieferung`: Das Modell kennt nur das Ganze oder nichts (Lesart).

## Nicht modelliert

* Die Kombinierte Nomenklatur im Einzelnen; „Kohlehändler“ und „Kohleerzeuger“ (das Gesetz definiert sie nicht).
* Die Erhebung (§ 6 Abs 3 bis 5: Festsetzung, Veranlagung, Jahresabgabenerklärung bis 30. Juni, Zuständigkeit), Aufzeichnungen (§ 7),
  das Vergütungsverfahren.
* Vorgänge vor dem 1. Jänner 2004.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KohleAbgG.Abgabe

open Energieabgaben.Gemeinsam

/-! ## Steuergegenstand (§ 2) -/

/-- Die Positionen der Kombinierten Nomenklatur nach § 2 Abs 1 KohleAbgG und „sonstige“ (alle anderen Waren). -/
inductive Position where
  /-- 2701: Steinkohle, Steinkohlenbriketts. -/
  | p2701
  /-- 2702: Braunkohle. -/
  | p2702
  /-- 2704: Koks und Schwelkoks, Retortenkohle. -/
  | p2704
  /-- 2713: Petrolkoks, Bitumen aus Erdöl und andere Rückstände aus Erdöl. -/
  | p2713
  /-- 2714: Naturbitumen, Naturasphalt, bituminöse Schiefer und Sande. -/
  | p2714
  /-- Jede andere Position der Kombinierten Nomenklatur. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Abs 1 KohleAbgG: Kohle ist, was zu den fünf genannten Positionen gehört. -/
def steuergegenstand : Position → Bool
  | .sonstige => false
  | _ => true

/-- § 1 Abs 1 KohleAbgG: die Tatbestände eines Vorgangs. Der Verbrauch von selbst Hergestelltem zählt nicht für sich
    (`selbstHergestelltZaehlt = false`); Verbrauch durch Kohlehändler oder Kohleerzeuger und Verbrauch von verbrachter Kohle
    zählen. -/
def tatbestaende (v : Vorgang) : List Tatbestand := Energieabgaben.Gemeinsam.tatbestaende false v

/-- § 4 Abs 2 KohleAbgG: Wird die Kohle von einem ausländischen Lieferer direkt an einen inländischen Empfänger geliefert, haftet der
    inländische Empfänger. -/
def haftender (auslaendischerLieferer direktAnInlaender : Bool) : Option Person :=
  if auslaendischerLieferer && direktAnInlaender then some .inlandsEmpfaenger else none

/-! ## Befreiungen (§ 3) -/

/-- Der Zweck, zu dem die Kohle verwendet wird, soweit § 3 Abs 1 daran anknüpft (ein Zweck je Verwendung; die Kohle wird verwendet,
    es gibt keinen „leeren“ Zweck). -/
inductive Zweck where
  /-- Z 1: Erzeugung von Koks. -/
  | koksErzeugung
  /-- Z 2: Erzeugung elektrischer Energie. -/
  | stromerzeugung
  /-- Verheizen oder Herstellung einer Ware zum Verheizen (Ausschluss in Z 3). -/
  | verheizen
  /-- Treibstoff oder Herstellung von Treibstoffen (Ausschluss in Z 3). -/
  | treibstoff
  /-- Jeder andere Zweck (etwa stofflich, als Reduktionsmittel): Z 3. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Befreiungen des § 3 Abs 1 KohleAbgG. -/
inductive Befreiung where
  /-- Z 1: Erzeugung von Koks. -/
  | koksErzeugung
  /-- Z 2: Erzeugung elektrischer Energie. -/
  | stromerzeugung
  /-- Z 3: Verwendung weder zum Verheizen noch als Treibstoff. -/
  | andereZwecke
  deriving DecidableEq, Repr

/-- Wie die Befreiung gewährt wird (§ 3 Abs 2). -/
inductive Weg where
  /-- Die Abgabe wird nicht erhoben. -/
  | unmittelbar
  /-- Im Wege einer Vergütung an den Verwender. -/
  | verguetung
  deriving DecidableEq, Repr

/-- § 3 Abs 1 KohleAbgG: die Befreiung, die für den Zweck zutrifft (Liste: leer, wenn keine). Z 3 gilt für jeden Zweck, der weder
    Verheizen noch Treibstoff ist; das Modell wendet Z 3 nur auf `andere` an und zählt Koks- und Stromerzeugung nicht doppelt
    (Annahme 3 im Kopf). -/
def befreiungen : Zweck → List Befreiung
  | .koksErzeugung => [.koksErzeugung]
  | .stromerzeugung => [.stromerzeugung]
  | .verheizen => []
  | .treibstoff => []
  | .andere => [.andereZwecke]

/-- § 3 Abs 2 KohleAbgG: Z 1 unmittelbar, Z 2 und 3 im Wege einer Vergütung. -/
def weg : Befreiung → Weg
  | .koksErzeugung => .unmittelbar
  | _ => .verguetung

/-! ## Satz und Bagatellgrenze (§ 5, § 6 Abs 1) -/

/-- § 5 Abs 2 KohleAbgG: 0,05 Euro je kg sind 5 000 Millicent (1 Millicent ist 0,00001 Euro). -/
def satz : Nat := 5000

/-- Die Abgabe in Millicent: Bemessungsgrundlage (gelieferte oder verbrauchte Menge in kg, § 5 Abs 1) mal Satz. -/
def abgabe (kg : Nat) : Millicent := kg * satz

/-- § 6 Abs 1 Satz 2 KohleAbgG: „Beträge unter 50 Euro sind nicht zu entrichten.“ Der Betrag für den Kalendermonat (in Cent) wird
    nur entrichtet, wenn er mindestens 50 Euro (5 000 Cent) erreicht. -/
def zuEntrichten (betragCent : Nat) : Nat := if betragCent < 5000 then 0 else betragCent

/-! ## Beispiele (jeder Ausgang) -/

/-- Die Positionen: jede genannte ist Steuergegenstand, jede andere nicht. -/
example :
    steuergegenstand .p2701 = true ∧ steuergegenstand .p2702 = true ∧ steuergegenstand .p2704 = true ∧
    steuergegenstand .p2713 = true ∧ steuergegenstand .p2714 = true ∧ steuergegenstand .sonstige = false := by
  decide

/-- Die Befreiungen: Koks, Strom, andere Zwecke je einzeln; Verheizen und Treibstoff haben keine. -/
example :
    befreiungen .koksErzeugung = [Befreiung.koksErzeugung] ∧ befreiungen .stromerzeugung = [Befreiung.stromerzeugung] ∧
    befreiungen .andere = [Befreiung.andereZwecke] ∧ befreiungen .treibstoff = [] ∧ befreiungen .verheizen = [] := by
  decide

/-- Die Haftung des inländischen Empfängers bei einer Direktlieferung eines ausländischen Lieferers. -/
example :
    haftender true true = some .inlandsEmpfaenger ∧ haftender true false = none ∧ haftender false true = none := by
  decide

/-- 2 000 kg Kohle: 100 Euro Abgabe (10 000 Cent); 500 kg: 25 Euro, unter 50 Euro nicht zu entrichten. -/
example :
    inCentGerundet (abgabe 2000) = 10000 ∧ zuEntrichten (inCentGerundet (abgabe 2000)) = 10000 ∧
    inCentGerundet (abgabe 500) = 2500 ∧ zuEntrichten (inCentGerundet (abgabe 500)) = 0 := by
  decide

/-! ## Sätze -/

/-- Befund: Der Satz beträgt 0,05 Euro je kg, auch für 2022 bis 2025; 1 000 kg (eine Tonne) kosten 50 Euro. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_konstant : satz = 5000 ∧ inCentGerundet (abgabe 1000) = 5000 := by decide

/-- Befund: § 2 Abs 1 erfasst auch Petrolkoks und Naturbitumen (2713, 2714), nicht nur Steinkohle, Braunkohle und Koks. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem steuergegenstand_positionen :
    steuergegenstand .p2713 = true ∧ steuergegenstand .p2714 = true ∧
    (∀ p : Position, steuergegenstand p = true ↔ p ≠ .sonstige) := by
  refine ⟨rfl, rfl, ?_⟩
  intro p
  cases p <;> decide

/-- Befund: Wer Kohle zum Heizen verwendet (Verheizen), hat weder eine Befreiung nach Z 1 oder Z 2 noch nach Z 3 (Z 3 nennt das
    Verheizen gerade als Ausschluss). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem heizen_ohne_befreiung : befreiungen .verheizen = [] := by
  decide

/-- Befund: Eine Befreiung gilt unmittelbar (Koks), zwei im Wege einer Vergütung (Strom, andere Zwecke). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem weg_der_befreiung :
    weg .koksErzeugung = .unmittelbar ∧ weg .stromerzeugung = .verguetung ∧ weg .andereZwecke = .verguetung := by
  decide

/-- Befund: Die Bagatellgrenze liegt bei „unter 50 Euro“: 4 999 Cent sind nicht zu entrichten, 5 000 Cent schon. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem bagatelle_monat : zuEntrichten 4999 = 0 ∧ zuEntrichten 5000 = 5000 ∧ zuEntrichten 5001 = 5001 := by decide

/-- Beim Verbrauch durch Kohlehändler oder -erzeuger entsteht die Abgabe, auch ohne Lieferung; Schuldner ist der Verbraucher. Der
    Verbrauch von selbst hergestellter Kohle durch einen anderen als diese zählt nicht für sich. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verbrauch_nur_durch_haendler_erzeuger :
    tatbestaende ⟨true, false, false, true, false, false⟩ = [Tatbestand.verbrauch] ∧
    tatbestaende ⟨true, false, false, false, true, false⟩ = [] ∧
    tatbestaende ⟨true, false, false, false, false, true⟩ = [Tatbestand.verbrauch] ∧
    schuldner Tatbestand.verbrauch = Person.verbraucher := by
  decide

/-- Befund: Die Lieferung an einen Haushalt (zum Verheizen) in Österreich ist steuerbar, Schuldner ist der Lieferer; die Lieferung an
    einen Kohlehändler zur Weiterlieferung nicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lieferung_an_haushalt :
    tatbestaende ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] ∧
    schuldner Tatbestand.lieferung = Person.lieferer ∧
    tatbestaende ⟨true, true, true, false, false, false⟩ = [] := by
  decide

/-- Die Abgabe wächst mit der Menge. -/
theorem abgabe_monoton {a b : Nat} (h : a ≤ b) : abgabe a ≤ abgabe b := by
  unfold abgabe
  exact Nat.mul_le_mul_right _ h

/-- Die Bagatellgrenze lässt nie mehr entfallen als 4 999 Cent: Der entrichtete Betrag ist 0 oder der volle Betrag. -/
theorem zuEntrichten_null_oder_voll (c : Nat) : zuEntrichten c = 0 ∨ zuEntrichten c = c := by
  unfold zuEntrichten
  split <;> simp

end AustrianLawLean.KohleAbgG.Abgabe
