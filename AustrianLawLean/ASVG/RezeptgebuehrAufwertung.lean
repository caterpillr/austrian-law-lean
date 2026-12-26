import AustrianLawLean.ASVG.Rezeptgebuehr

/-!
# Rezeptgebühr: jährliche Aufwertung und Rundung auf fünf Cent (§ 136 Abs 3 ASVG, § 108 Abs 6 ASVG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Allgemeines Sozialversicherungsgesetz (ASVG, Gesetzesnummer 10008147):
§ 136 (`NOR40269464`), § 108 (`NOR40248131`), § 108a (`NOR40114513`), § 809 (`NOR40269470`).

Zitate:
* **§ 136 Abs 3 ASVG:** „An die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres der unter Bedachtnahme auf § 108 Abs. 6 mit
  der jeweiligen Aufwertungszahl (§ 108a Abs. 1) vervielfachte Betrag. Der vervielfachte Betrag ist auf fünf Cent zu runden.“
* **§ 108 Abs 6 ASVG:** „Zur Vervielfachung mit der Aufwertungszahl oder mit dem Anpassungsfaktor ist der am 31. Dezember des
  vorangegangenen Jahres geltende feste Betrag heranzuziehen; wird jedoch der feste Betrag mit 1. Jänner eines Jahres in Geltung
  gesetzt, so ist dieser Betrag zur Vervielfachung heranzuziehen. Der vervielfachte Betrag ist auf Cent zu runden.“
* **§ 108a Abs 1 ASVG:** „Die Aufwertungszahl ist auf drei Dezimalstellen zu runden; sie darf den Wert 1 nicht unterschreiten.“
* **§ 809 Abs 3 ASVG:** „Abweichend von § 136 Abs. 3 ist die Rezeptgebühr für das Jahr 2026 nicht zu vervielfachen.“
* **Anmerkung 1 zu § 136 ASVG** (kundgemachte Beträge): „gemäß BGBl. II Nr. 348/2019 für 2020: 6,30 € gemäß BGBl. II Nr. 576/2020 für 2021:
  6,50 € gemäß BGBl. II Nr. 590/2021 für 2022: 6,65 € gemäß BGBl. II Nr. 459/2022 für 2023: 6,85 € gemäß BGBl. II Nr. 407/2023 für 2024:
  7,10 € gemäß BGBl. II Nr. 417/2024 für 2025: 7,55 €“.
* **Anmerkung 1 zu § 108a ASVG** (Aufwertungszahlen): „gemäß BGBl. II Nr. 576/2020 für 2021: 1,033 gemäß BGBl. II Nr. 590/2021 für 2022: 1,021
  gemäß BGBl. II Nr. 459/2022 für 2023: 1,031 gemäß BGBl. II Nr. 407/2023 für 2024: 1,035 gemäß BGBl. II Nr. 417/2024 für 2025: 1,063 gemäß
  BGBl. II Nr. 263/2025 für 2026: 1,073“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Obergrenze und Service-Entgelt** (RIS, abgerufen am 26. Dezember 2026): § 809 Abs 4 ASVG (`NOR40269470`): „Abweichend
von § 30a Abs. 1 Z 15 ist die Obergrenze für die Entrichtung von Rezeptgebühren im Jahr 2026 mit 2%, im Jahr 2027 mit
1,875%, im Jahr 2028 mit 1,75% und im Jahr 2029 mit 1,625% am jährlichen Nettoeinkommen der versicherten Person ohne
Berücksichtigung der Sonderzahlungen zu bemessen.“ § 31c ASVG (`NOR40279628`): Abs 2 „Der vervielfachte Betrag ist auf fünf
Cent zu runden.“, Abs 3 „Das Service-Entgelt für ein Kalenderjahr ist jeweils am 15. November des vorangegangenen Jahres“
fällig.

## Rechtsprechung

Abgefragt (13. 12. 2026): OGH (Justiz) zu „ASVG § 108“, sechs Rechtssätze (RS0084436, RS0122212, RS0115810, RS0031664, RS0007902, RS0037288); keiner
betrifft die Aufwertung fester Beträge oder die Rundung der Rezeptgebühr. Zu „ASVG § 136“ fand die Abfrage für `ASVG.Rezeptgebuehr` (5. 12. 2026) nur
Rechtssätze zum Begriff des Heilmittels, keinen zur Höhe der Rezeptgebühr. Die Ergebnisse stützen sich daher allein auf Wortlaut und Kundmachungen.

## Befunde

* **Das Modell reproduziert die fünf kundgemachten Beträge 2021 bis 2025 (`kundgemacht_nachgerechnet`):** Aus dem Betrag des Vorjahres, der jeweiligen
  Aufwertungszahl und der Rundung auf fünf Cent ergeben sich 6,50 (2021), 6,65 (2022), 6,85 (2023), 7,10 (2024) und 7,55 Euro (2025) aus den
  Beträgen von 2020 bis 2024 (6,30 Euro für 2020 ist nur der Ausgangswert). Das stützt die Lesart der Rundung (`auf5Runden`, kaufmännisch) und die Reihenfolge (Betrag des Vorjahres, nicht
  Gesetzesbetrag 4,35 Euro, wird vervielfacht; § 108 Abs 6 Satz 1).
* **Ausgang von der gerundeten Vorjahreszahl (`fortschreibung`):** Gerechnet wird mit dem am 31. Dezember geltenden, bereits auf fünf Cent
  gerundeten Betrag, nicht mit einem ungerundeten Rechenwert (§ 108 Abs 6 Satz 1; `kundgemacht_nachgerechnet` zeigt, dass diese Lesart die
  Kundmachungen trifft).
* **Zwei Rundungen, ein Ergebnis (`auf5Runden_ueber_cent`, ∀):** § 108 Abs 6 Satz 2 verlangt die Rundung des vervielfachten Betrags auf Cent,
  § 136 Abs 3 Satz 3 die auf fünf Cent. Ob zuerst auf Cent und dann auf fünf Cent oder gleich auf fünf Cent gerundet wird, gibt für jedes Produkt
  dasselbe Ergebnis (beide Rundungen kaufmännisch gelesen); das Modell muss die Reihenfolge daher nicht entscheiden.
* **Für 2026 würde die Formel 8,10 Euro ergeben, das Gesetz bestimmt 7,55 Euro (`ohne_809_waere_2026_810`):** Erst § 809 Abs 3 ASVG hält die
  Aufwertung mit 1,073 für 2026 an.
* **Für alle Aufwertungszahlen und Vorjahresbeträge (∀):** Das Ergebnis ist ein Vielfaches von fünf Cent (`fortschreibung_vielfaches`), weicht vom
  genauen Produkt höchstens um 2,5 Cent ab (`fortschreibung_abweichung`), wird mit der Aufwertungszahl und mit dem Vorjahresbetrag nie kleiner
  (`fortschreibung_mono_az`, `fortschreibung_mono_betrag`) und liegt bei einer Aufwertungszahl von mindestens 1,000 nie unter dem Vorjahresbetrag
  (`fortschreibung_nie_unter_vorjahr`), sofern dieser ein Vielfaches von fünf Cent ist (für 7,52 Euro und 1,000 ergäbe die Rundung 7,50 Euro).
* **Schwelle für 2027 (`gebuehr2027_schwelle`):** Mit 7,55 Euro als Betrag vom 31. Dezember 2026 bleibt die Gebühr bei Aufwertungszahlen von 1,000
  bis 1,003 bei 7,55 Euro und steigt ab 1,004 auf mindestens 7,60 Euro (Annahme: die Aufwertungszahl 2027 ist 1,000 oder mehr, § 108a Abs 1 Satz 3;
  Fassung am 13. Dezember 2026, in der die Ausnahme des § 809 Abs 3 nur das Jahr 2026 betrifft).
  Kundgemacht (BGBl. II Nr. 386/2026 vom 23. Dezember 2026,
  https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html, abgerufen am
  26. Dezember 2026): Aufwertungszahl 2027 1,046, Rezeptgebühr ab 1. Jänner 2027 7,90 Euro; die Rechnung des
  Modells ergibt denselben Betrag (`kundgemacht_tabellen`).

**Annahmen:** Beträge in Cent, Aufwertungszahlen in Tausendsteln (1,073 ist 1073). **Lesart:** „Auf fünf Cent zu runden“ ist kaufmännisch (ab 2,5 Cent
auf, darunter ab) gelesen; der Wortlaut sagt nichts über den Halbfall. Der Halbfall (genau 2,5 Cent) tritt nur auf, wenn der Vorjahresbetrag mal
Aufwertungszahl durch 5000 einen Rest von genau 2500 lässt; die Kundmachungen 2021 bis 2025 enthalten keinen solchen Fall (`kundgemacht_nachgerechnet`
trifft sie unter dieser Lesart; sie widerlegt sie auch nicht), was die Lesart im Halbfall offenlässt.

## Nicht modelliert

* Die Aufwertungszahl selbst (§ 108a Abs 1 und 2: Verhältnis der durchschnittlichen Beitragsgrundlagen), die Berechnung und Kundmachung (§ 108 Abs 2 bis 5).
* Beträge vor 2020 und ab 2028 (noch nicht kundgemacht), die Obergrenze nach § 30a Abs 1 Z 15 (§ 809 Abs 4) und die Befreiungen
  (siehe `ASVG.Rezeptgebuehr`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 136 Abs 3, § 108 Abs 6 ASVG (Aufwertung, Rundung) | `kundgemacht_nachgerechnet`, `auf5Runden_ueber_cent`, `fortschreibung_mono_az`, `fortschreibung_nie_unter_vorjahr`, `gebuehr2027_schwelle`

namespace AustrianLawLean.ASVG.RezeptgebuehrAufwertung

/-- Rundung eines Cent-Betrags, gegeben als Tausendstel-Cent-Produkt `p` (= Betrag in Cent mal tausend), auf ein Vielfaches von fünf Cent
(**Lesart:** kaufmännisch, ab 2,5 Cent auf). Umgesetzt: § 136 Abs 3 Satz 3 ASVG „Der vervielfachte Betrag ist auf fünf Cent zu runden.“ -/
def auf5Runden (p : Nat) : Nat := (p + 2500) / 5000 * 5

/-- **Fortschreibung der Rezeptgebühr (§ 136 Abs 3 Satz 2 und 3, § 108 Abs 6 Satz 1):** Betrag in Cent vom 31. Dezember des Vorjahres mal Aufwertungszahl
(in Tausendsteln), gerundet auf fünf Cent. -/
def fortschreibung (vorjahr az : Nat) : Nat := auf5Runden (vorjahr * az)

/-- Kundgemachte Beträge in Cent nach der Anmerkung 1 zu § 136 ASVG (2020 bis 2025), für 2026 nach § 809 Abs 3 (Betrag von 2025) und für 2027 nach BGBl. II Nr. 386/2026. Andere Jahre: `none`
(nicht modelliert, nie „0“). -/
def kundgemacht : Nat → Option Nat
  | 2020 => some 630
  | 2021 => some 650
  | 2022 => some 665
  | 2023 => some 685
  | 2024 => some 710
  | 2025 => some 755
  | 2026 => some ASVG.Rezeptgebuehr.gebuehr2026
  | 2027 => some 790
  | _ => none

/-- § 809 Abs 4 ASVG: Obergrenze der Rezeptgebühren im Jahr, als Teil des jährlichen Nettoeinkommens ohne Sonderzahlungen, in
    Hunderttausendsteln (2 000 sind 2 %). Andere Jahre: `none`. -/
def obergrenzeHunderttausendstel : Nat → Option Nat
  | 2026 => some 2000
  | 2027 => some 1875
  | 2028 => some 1750
  | 2029 => some 1625
  | _ => none

/-- § 31c Abs 2 ASVG: Service-Entgelt für die e-card in Cent, das ab 1. Jänner des Jahres gilt (2026 nach BGBl. II Nr. 263/2025,
    2027 nach BGBl. II Nr. 386/2026). Nach Abs 3 wird es am 15. November für das folgende Kalenderjahr fällig (Lesart: mit dem
    an diesem Tag geltenden Betrag). Andere Jahre: `none`. -/
def serviceEntgeltCent : Nat → Option Nat
  | 2026 => some 2685
  | 2027 => some 2810
  | _ => none

/-- **Satz (Aufwertung des Service-Entgelts):** 26,85 € mal 1,046, auf fünf Cent gerundet, sind 28,10 € (§ 31c Abs 2 Satz 3 ASVG). -/
theorem serviceEntgelt_2027_nach_aufwertung :
    (serviceEntgeltCent 2026).map (fortschreibung · 1046) = serviceEntgeltCent 2027 ∧ serviceEntgeltCent 2028 = none := by decide

/-- **Satz (Obergrenze sinkt):** Von 2026 bis 2029 sinkt der Anteil jedes Jahr um ein Achtel Prozentpunkt. -/
theorem obergrenze_stufen :
    [2025, 2026, 2027, 2028, 2029, 2030].map obergrenzeHunderttausendstel =
      [none, some 2000, some 1875, some 1750, some 1625, none] := by decide

/-- Aufwertungszahlen in Tausendsteln nach der Anmerkung 1 zu § 108a ASVG (2021 bis 2026) und BGBl. II Nr. 386/2026 (2027); andere Jahre `none`. -/
def aufwertungszahl : Nat → Option Nat
  | 2021 => some 1033
  | 2022 => some 1021
  | 2023 => some 1031
  | 2024 => some 1035
  | 2025 => some 1063
  | 2026 => some 1073
  | 2027 => some 1046
  | _ => none

/-- **Gebühr für 2027** bei einer Aufwertungszahl `az` (Parameter; kundgemacht sind 1,046): Ausgangsbetrag ist der am 31. Dezember 2026 geltende Betrag,
7,55 Euro (§ 809 Abs 3, § 108 Abs 6 Satz 1), nicht der aufgewertete Rechenwert 8,10 Euro. -/
def gebuehr2027 (az : Nat) : Nat := fortschreibung ASVG.Rezeptgebuehr.gebuehr2026 az

/-- **Satz (Nachrechnung der Kundmachungen 2021 bis 2025):** Für die fünf Jahre 2021 bis 2025 (Zahlenpaare aus den Anmerkungen zu § 136 und § 108a ASVG, hier
von Hand eingesetzt; die Anbindung an die Tabellen folgt in `kundgemacht_tabellen`) stimmt `fortschreibung` mit der Kundmachung überein. Für 2026 gilt das
nicht (`ohne_809_waere_2026_810`). -/
theorem kundgemacht_nachgerechnet :
    fortschreibung 630 1033 = 650 ∧ fortschreibung 650 1021 = 665 ∧ fortschreibung 665 1031 = 685 ∧
    fortschreibung 685 1035 = 710 ∧ fortschreibung 710 1063 = 755 := by
  decide

/-- Stimmt die Fortschreibung für Jahr `j` mit der Kundmachung überein? `false` auch, wenn eine Tabelle das Jahr nicht kennt (nie stillschweigend wahr). -/
def jahrStimmt (j : Nat) : Bool :=
  match kundgemacht (j - 1), aufwertungszahl j, kundgemacht j with
  | some v, some a, some w => fortschreibung v a == w
  | _, _, _ => false

/-- Dieselbe Nachrechnung, aus den Tabellen `kundgemacht` und `aufwertungszahl` gelesen: die Jahre 2021 bis 2025 und 2027 stimmen. Für 2028 (keine Tabelle) ist
das Ergebnis `false`, nicht wahr. -/
theorem kundgemacht_tabellen :
    jahrStimmt 2021 = true ∧ jahrStimmt 2022 = true ∧ jahrStimmt 2023 = true ∧ jahrStimmt 2024 = true ∧ jahrStimmt 2025 = true ∧
    jahrStimmt 2027 = true ∧ jahrStimmt 2028 = false := by
  decide

/-- **Satz (ohne § 809 Abs 3 wären es 8,10 Euro):** Die Formel mit der Aufwertungszahl 1,073 angewandt auf 7,55 Euro gäbe für 2026 810 Cent; das Gesetz
bestimmt 755 (§ 809 Abs 3). Das Beispiel zeigt, dass diese Bestimmung die Höhe ändert. -/
theorem ohne_809_waere_2026_810 :
    fortschreibung 755 1073 = 810 ∧ kundgemacht 2026 = some 755 ∧ fortschreibung 755 1073 ≠ 755 := by
  decide

/-- **Satz (Rundung im Halbfall, beidseitig):** Unter 2,5 Cent (Produkt 2499 Tausendstel-Cent) wird auf 0 abgerundet, ab genau 2,5 Cent (2500) auf fünf Cent
aufgerundet; das ist die kaufmännische **Lesart**, der Wortlaut sagt zum Halbfall nichts. -/
theorem auf5Runden_halbfall : auf5Runden 2499 = 0 ∧ auf5Runden 2500 = 5 ∧ auf5Runden 7499 = 5 ∧ auf5Runden 7500 = 10 := by
  decide

/-- **Satz (erst auf Cent, dann auf fünf Cent: dasselbe, ∀):** § 108 Abs 6 Satz 2 ASVG „Der vervielfachte Betrag ist auf Cent zu runden.“ und § 136 Abs 3
Satz 3 „Der vervielfachte Betrag ist auf fünf Cent zu runden.“ Wird das Produkt `p` (Tausendstel-Cent) zuerst kaufmännisch auf ganze Cent gerundet
(`(p + 500) / 1000`) und dieser Cent-Betrag dann kaufmännisch auf fünf Cent (bei ganzen Cent: Rest 0 bis 2 ab, 3 und 4 auf, also `(c + 2) / 5 * 5`), ergibt
sich für jedes `p` dasselbe wie mit `auf5Runden`. Die doppelte Rundung verschiebt den Halbfall nicht: Ein Produkt ab 2,5 Cent über einem Vielfachen von
fünf Cent wird auf Cent gerundet mindestens 3 Cent darüber, eines darunter höchstens 2 Cent. -/
theorem auf5Runden_ueber_cent (p : Nat) : ((p + 500) / 1000 + 2) / 5 * 5 = auf5Runden p := by
  unfold auf5Runden
  omega

/-- Beispiele am Halbfall (Produkte in Tausendstel-Cent): 7,52499 Euro gibt auf Cent 7,52 Euro und dann auf fünf Cent 7,50 Euro, 7,52500 Euro auf Cent
7,53 Euro und dann 7,55 Euro; direkt auf fünf Cent gerundet ergibt sich jeweils dasselbe. 7,54999 Euro gibt 7,55 Euro. -/
example : auf5Runden 754999 = 755 ∧ auf5Runden 752499 = 750 ∧ auf5Runden 752500 = 755 ∧
    ((752499 + 500) / 1000 + 2) / 5 * 5 = 750 ∧ ((752500 + 500) / 1000 + 2) / 5 * 5 = 755 := by
  decide

/-- **Satz (Vielfaches von fünf Cent, ∀):** Jede Fortschreibung ist ein Vielfaches von fünf Cent. Das folgt schon aus der Form der Rundung
(`auf5Runden` endet mit „mal 5“); der Satz hält es fest, ist aber keine eigene Einsicht über das Gesetz. -/
theorem fortschreibung_vielfaches (v az : Nat) : fortschreibung v az % 5 = 0 := by
  unfold fortschreibung auf5Runden
  omega

/-- **Satz (höchstens 2,5 Cent Abweichung, ∀):** Das gerundete Ergebnis (in Tausendstel-Cent: mal tausend) weicht vom genauen Produkt um höchstens 2500
Tausendstel-Cent, also 2,5 Cent, ab. -/
theorem fortschreibung_abweichung (v az : Nat) :
    1000 * fortschreibung v az ≤ v * az + 2500 ∧ v * az ≤ 1000 * fortschreibung v az + 2500 := by
  unfold fortschreibung auf5Runden
  omega

/-- Angewandt auf 2025 (7,10 Euro mal 1,063 = 7,5473 Euro): 7,55 Euro liegt höchstens 2,5 Cent daneben, und es ist ein Vielfaches von fünf Cent. -/
example : 1000 * fortschreibung 710 1063 ≤ 710 * 1063 + 2500 ∧ 710 * 1063 ≤ 1000 * fortschreibung 710 1063 + 2500 ∧
    fortschreibung 710 1063 % 5 = 0 :=
  ⟨(fortschreibung_abweichung 710 1063).1, (fortschreibung_abweichung 710 1063).2, fortschreibung_vielfaches 710 1063⟩

/-- **Satz (Monotonie in der Aufwertungszahl, ∀):** Eine höhere Aufwertungszahl gibt nie eine niedrigere Gebühr. -/
theorem fortschreibung_mono_az (v a b : Nat) (h : a ≤ b) : fortschreibung v a ≤ fortschreibung v b := by
  unfold fortschreibung auf5Runden
  have : v * a ≤ v * b := Nat.mul_le_mul_left v h
  omega

/-- **Satz (Monotonie im Vorjahresbetrag, ∀):** Ein höherer Betrag vom 31. Dezember gibt nie eine niedrigere Gebühr. -/
theorem fortschreibung_mono_betrag (u v az : Nat) (h : u ≤ v) : fortschreibung u az ≤ fortschreibung v az := by
  unfold fortschreibung auf5Runden
  have : u * az ≤ v * az := Nat.mul_le_mul_right az h
  omega

/-- Angewandt: Auf 7,55 Euro gibt die Aufwertungszahl 1,063 (wie 2025) nicht mehr als 1,073 (wie 2026), und mit 1,073 gibt der Betrag 2024
(7,10 Euro) nicht mehr als der Betrag 2025 (7,55 Euro). -/
example : fortschreibung 755 1063 ≤ fortschreibung 755 1073 ∧ fortschreibung 710 1073 ≤ fortschreibung 755 1073 :=
  ⟨fortschreibung_mono_az 755 1063 1073 (by decide), fortschreibung_mono_betrag 710 755 1073 (by decide)⟩

/-- **Satz (nie unter dem Vorjahr, ∀):** Bei einer Aufwertungszahl von mindestens 1,000 (§ 108a Abs 1 Satz 3) und einem Vorjahresbetrag, der ein Vielfaches
von fünf Cent ist (so sind die Beträge, § 136 Abs 3 Satz 3), sinkt die Gebühr nie. -/
theorem fortschreibung_nie_unter_vorjahr (v az : Nat) (hv : v % 5 = 0) (ha : 1000 ≤ az) : v ≤ fortschreibung v az := by
  unfold fortschreibung auf5Runden
  have : v * 1000 ≤ v * az := Nat.mul_le_mul_left v ha
  omega

/-- Angewandt auf 2022 (6,50 Euro, Aufwertungszahl 1,021): Die Gebühr fällt nicht unter 6,50 Euro. Ohne die Voraussetzung „Vielfaches von fünf Cent“
ginge es nicht: 7,52 Euro mal 1,000 gibt 7,50 Euro. -/
example : 650 ≤ fortschreibung 650 1021 ∧ fortschreibung 752 1000 = 750 :=
  ⟨fortschreibung_nie_unter_vorjahr 650 1021 (by decide) (by decide), by decide⟩

/-- **Satz (Schwelle 2027, beidseitig, ∀):** Bei Aufwertungszahlen von 1,000 bis 1,003 bleibt die Gebühr 2027 bei 7,55 Euro; ab 1,004 ist sie
mindestens 7,60 Euro (Fassung am 13. Dezember 2026: § 809 Abs 3 nimmt nur 2026 von der Vervielfachung aus). -/
theorem gebuehr2027_schwelle (az : Nat) :
    (1000 ≤ az → az ≤ 1003 → gebuehr2027 az = 755) ∧ (1004 ≤ az → 760 ≤ gebuehr2027 az) := by
  unfold gebuehr2027 fortschreibung auf5Runden ASVG.Rezeptgebuehr.gebuehr2026 ASVG.Rezeptgebuehr.gebuehr2025
  constructor <;> intro h1 <;> intros <;> omega

/-- Beispiele für beide Seiten der Schwelle: 1,003 gibt 7,55 Euro, 1,004 gibt 7,60 Euro; eine Aufwertungszahl von 1,073 wie 2026 gäbe 8,10 Euro. -/
example : gebuehr2027 1003 = 755 ∧ gebuehr2027 1004 = 760 ∧ gebuehr2027 1000 = 755 ∧ gebuehr2027 1073 = 810 := by
  decide

end AustrianLawLean.ASVG.RezeptgebuehrAufwertung
