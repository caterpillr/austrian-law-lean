import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.OFG.Rentenfuersorge

/-!
# Anpassung der Versorgungsleistungen: § 11a und §§ 17e, 17g, 17l bis 17p OFG 1947

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 11a (`NOR40065060`, seit 1. 1. 2005), § 6 (`NOR40019734`), § 17e (`NOR40102108`), § 17g (`NOR40102110`), § 17l
(`NOR40198273`), § 17m (`NOR40209629`), § 17n (`NOR40218032`), § 17o (`NOR40227550`), § 17p (`NOR40239085`). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 11a Abs 1 OFG** (Auszug): „Der aus dem Ausgleichstaxfonds bereitgestellte Betrag (§ 6 Z 5), die Zulage (§ 11 Abs. 2)
  und das Sterbegeld (§ 12a) sind mit Wirkung vom 1. Jänner eines jeden Jahres mit diesem Anpassungsfaktor zu
  vervielfachen.“
* **§ 11a Abs 2 OFG** (Auszug): „Erfolgt eine derartige besondere Erhöhung des Richtsatzes, sind die Unterhaltsrenten gemäß
  § 11 Abs. 5 lit. a und b um den Betrag zu erhöhen, um den der Richtsatz gemäß § 293 Abs. 1 lit. a sublit. bb ASVG erhöht
  wird und die Unterhaltsrente gemäß § 11 Abs. 5 lit. c um den Betrag, um den der Richtsatz gemäß § 293 Abs. 1 lit. a
  sublit. aa ASVG erhöht wird.“
* **§ 11a Abs 3 OFG** (Auszug): „auf Beträge von vollen 10 Cent zu runden sind; hiebei sind Beträge unter 5 Cent zu
  vernachlässigen und Beträge von 5 Cent an auf 10 Cent zu ergänzen. Mit Wirkung vom 1. Jänner der folgenden Jahre ist der
  Erhöhung der für das jeweils vorangegangene Jahr ermittelte Betrag zugrunde zu legen.“
* **§ 17e OFG** (Auszug): „ist die Anpassung der Unterhaltsrenten gemäß § 11 Abs. 5 für das Jahr 2009 bereits mit
  Wirksamkeit ab 1. November 2008 vorzunehmen.“
* **§ 17g OFG:** „Abweichend von den Bestimmungen dieses Bundesgesetzes ist die Anpassung von Versorgungsleistungen für das
  Jahr 2009 mit dem Faktor 1,034 vorzunehmen.“
* **§ 17p OFG** (Auszug): „ist die Anpassung von Versorgungsleistungen und Beträgen für das Jahr 2022 mit dem Faktor 1,030“

## Geltungsbeginn

§ 19 Abs 8 Z 2 OFG setzt § 11a Abs 3 erster Satz (Eurobeträge, Rundung) mit 1. Jänner 2002 in Kraft. § 11a in der
modellierten Fassung gilt seit 1. Jänner 2005 (§ 19 Abs 9: Abs 5). Die Faktoren stehen für 2009 (§ 17g), 2018 bis 2022
(§§ 17l bis 17p) im Gesetz und für 2023 bis 2026 in der Anmerkung des RIS zu § 17p (Verordnungen BGBl. II Nr. 419/2022,
402/2023, 364/2024 und 247/2025). Für die anderen Jahre setzt eine Verordnung nach § 11a Abs 1 den Faktor fest; `faktorGesetz`
gibt dort `none`.

## Rechtsprechung

Abfragen vom 27. Dezember 2026, Rechtssätze: VwGH `OFG §11a` zwei Treffer, beide zu VwGH 98/09/0098 (18. 10. 2000), zur
Anrechnung von Einkommen (`ECLI:AT:VWGH:2000:1998090098.X03`, `…X04`), nicht zur Rundung oder zum Faktor. VwGH zu §§ 17e und 17g bis 17p: nicht abgefragt (reine Faktoren).

## Befunde

* **Rundung auf volle 10 Cent, nie mehr als 5 Cent daneben (`anpassen_vielfaches_von_zehn`, `anpassen_abstand`):** Die Rechnung
  ist zudem monoton (`anpassen_mono`).
* **Die Beträge des RIS folgen der Regel (`sterbegeld_reihe_2007_bis_2026`, `sterbegeld_deckel_reihe`):** Das volle
  Sterbegeld ab 2007, der Deckel ab 2002 und der Fondsbetrag des § 6 Z 5 (außer 2009 und 2010) sind aus dem Vorjahr mit einem
  einheitlichen Faktor nachgerechnet; 2009 und 2018 bis 2026 ist es der Faktor des Gesetzes oder der Anmerkung, für die anderen
  Jahre (auch 1,015 für 2005) ist er aus den Beträgen erschlossen.
* **Zwei Werte der Anmerkungen weichen ab (`sterbegeld_2005_weicht_ab`, `fonds_2009_weicht_ab`):** Nach der Rundungsregel
  wäre das volle Sterbegeld 2005 1 003,40 € und nicht 1 003,90 € wie in der Anmerkung des RIS zu § 12a; der Wert für 2006
  (1 028,50 €) baut auf 1 003,40 € auf. Der Fondsbetrag 2009 wäre 736 361,90 € und nicht 735 361,90 €; der Wert für 2010
  baut auf 736 361,90 € auf. Die Kundmachungen BGBl. II Nr. 504/2004 und 442/2008 sind nicht gelesen; ob der Fehler dort oder
  in der Anmerkung liegt, ist offen. `Rentenfuersorge.sterbegeld` führt für 2005 den Wert der Anmerkung.
* **Die Unterhaltsrenten folgen 2023 nicht dem Faktor (`unterhaltsrente_2023_besondere_erhoehung`):** 133 770 Cent mal 1,058
  sind 141 530 Cent, die Anmerkung nennt 141 750 Cent: eine besondere Erhöhung nach § 11a Abs 2 (Lesart: der Unterschied
  stammt aus ihr).

**Annahmen:** (1) Beträge in Cent, Faktor in Tausendstel. (2) Die Rundung wird jährlich auf den gerundeten Vorjahresbetrag
angewendet (§ 11a Abs 3 Satz 2).

## Nicht modelliert

* § 11a Abs 4 (Feststellung der Beträge durch Verordnung) und Abs 5 (Wertausgleich nach § 299a ASVG, „kann“).
* Die Faktoren 2002 bis 2008 und 2010 bis 2017 (Verordnungen nach § 11a Abs 1); `anpassen` nimmt jeden Faktor als Eingabe.
* Der Anpassungsfaktor des ASVG selbst und der Richtsatz nach § 293 ASVG (Höhe der besonderen Erhöhung ist Eingabe).

## Stellen ohne Modell

@nicht-modelliert 10008113/p11a/abs1/satz1: Verordnungsermächtigung für den Faktor; die Faktoren der Verordnungen sind Eingaben, soweit das Gesetz sie nicht selbst nennt
@nicht-modelliert 10008113/p11a/abs4: Feststellung der gerechneten Beträge durch Verordnung; kein eigener Rechengehalt
@nicht-modelliert 10008113/p11a/abs5: „kann gewährt werden“: Ermessen, und die Höhe folgt § 299a ASVG, der nicht im Modell ist

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11a, 17e, 17g, 17l bis 17p OFG | `anpassen_abstand`, `sterbegeld_reihe_2007_bis_2026`, `fonds_2009_weicht_ab`

namespace AustrianLawLean.OFG.Anpassung

open AustrianLawLean.Grundlagen (Datum)

/-- § 11a Abs 3 OFG: Betrag in Cent mal Faktor in Tausendstel, auf volle 10 Cent gerundet (unter 5 Cent vernachlässigt, ab
5 Cent ergänzt). Die Rechnung läuft in Tausendstelcent: `betragCent * faktor`.
@key 10008113/p11a/abs1/satz2 -/
def anpassen (betragCent faktor : Nat) : Nat := (betragCent * faktor + 5000) / 10000 * 10

/-- § 11a Abs 3 OFG: Ergebnis ist ein Vielfaches von 10 Cent. @key 10008113/p11a/abs3 -/
theorem anpassen_vielfaches_von_zehn (b f : Nat) : anpassen b f % 10 = 0 := by
  unfold anpassen; omega

/-- § 11a Abs 3 OFG: Das Ergebnis weicht vom genauen Produkt um höchstens 5 Cent ab (nach oben bis 5 Cent, nach unten unter
5 Cent). -/
theorem anpassen_abstand (b f : Nat) :
    b * f < anpassen b f * 1000 + 5000 ∧ anpassen b f * 1000 ≤ b * f + 5000 := by
  unfold anpassen; omega

example : anpassen 96335 1011 = 97390 := by decide
/-- Genau 5 Cent über dem vollen Zehner werden ergänzt, knapp darunter vernachlässigt. -/
theorem grenze_fuenf_cent : anpassen 1001 1005 = 1010 ∧ anpassen 1000 1005 = 1010 ∧ anpassen 999 1005 = 1000 := by decide

/-- § 11a Abs 1 und 3 OFG: höherer Betrag oder Faktor, nie ein niedrigeres Ergebnis. -/
theorem anpassen_mono {a b f g : Nat} (h : a ≤ b) (k : f ≤ g) : anpassen a f ≤ anpassen b g := by
  unfold anpassen
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul h k) 5000))

example : anpassen 100000 1000 ≤ anpassen 100000 1010 := anpassen_mono (Nat.le_refl _) (by decide)

/-- Die Faktoren in Tausendstel, die das OFG selbst (§§ 17g, 17l bis 17p) oder die Anmerkung zu § 17p nennt.
@key 10008113/p17g
@key 10008113/p17l
@key 10008113/p17m
@key 10008113/p17n
@key 10008113/p17o
@key 10008113/p17p -/
def faktorGesetz : Nat → Option Nat
  | 2009 => some 1034
  | 2018 => some 1022
  | 2019 => some 1026
  | 2020 => some 1036
  | 2021 => some 1035
  | 2022 => some 1030
  | 2023 => some 1058
  | 2024 => some 1097
  | 2025 => some 1046
  | 2026 => some 1027
  | _ => none

/-- Faktoren 2002 bis 2026, die die Beträge der RIS-Anmerkungen nachrechnen. Für 2002 bis 2008 und 2010 bis 2017 sind sie aus
den Beträgen **erschlossen**, nicht aus einer Quelle übernommen; sie dienen nur der Prüfung der Reihen. -/
def faktorRechnerisch : Nat → Option Nat
  | 2002 => some 1011 | 2003 => some 1005 | 2004 => some 1010 | 2005 => some 1015 | 2006 => some 1025
  | 2007 => some 1016 | 2008 => some 1017 | 2010 => some 1015 | 2011 => some 1012 | 2012 => some 1027
  | 2013 => some 1028 | 2014 => some 1024 | 2015 => some 1017 | 2016 => some 1012 | 2017 => some 1008
  | j => faktorGesetz j

/-- § 17e OFG: ab wann die Unterhaltsrenten für das Jahr `jahr` angepasst werden (§ 11a Abs 1: ab 1. Jänner; 2009 schon ab
1. November 2008).
@key 10008113/p17e -/
def unterhaltsrenteWirksamAb (jahr : Nat) : Datum :=
  if jahr = 2009 then ⟨2008, 11, 1⟩ else ⟨jahr, 1, 1⟩

theorem vorgezogen_2009 :
    unterhaltsrenteWirksamAb 2009 = ⟨2008, 11, 1⟩ ∧ unterhaltsrenteWirksamAb 2010 = ⟨2010, 1, 1⟩ := by decide

/-- § 11a Abs 2 OFG: Unterhaltsrente des neuen Jahres. `besondereErhoehung` ist `some betrag`, wenn der Richtsatz des § 293
ASVG über die Vervielfachung hinaus erhöht wird (dann der Erhöhungsbetrag: sublit bb für lit a und b, sublit aa für lit c),
sonst `none` (dann Vervielfachung nach Abs 3). Gerundet wird in beiden Fällen (Abs 3: ‚zu vervielfachen bzw. zu erhöhen
und … zu runden‘).
@key 10008113/p11a/abs2 -/
def unterhaltsrenteNeu (alt faktor : Nat) (besondereErhoehung : Option Nat) : Nat :=
  match besondereErhoehung with
  | some betrag => (alt + betrag + 5) / 10 * 10
  | none => anpassen alt faktor

theorem unterhaltsrente_besonders (alt f betrag : Nat) : unterhaltsrenteNeu alt f (some betrag) % 10 = 0 := by
  show (alt + betrag + 5) / 10 * 10 % 10 = 0; omega

example : unterhaltsrenteNeu 133770 1058 (some 7977) = 141750 ∧ unterhaltsrenteNeu 133770 1058 (some 7974) = 141740 := by decide

/-- Die Anmerkungen zu § 11 Abs 5 (lit a) folgen 2026 dem Faktor. -/
theorem unterhaltsrente_2026_nach_faktor : unterhaltsrenteNeu 162650 1027 none = 167040 := by decide

/-- **2023 nicht nach dem Faktor:** lit a 2022 133 770 Cent; mal 1,058 wären es 141 530, die Anmerkung nennt 141 750. -/
theorem unterhaltsrente_2023_besondere_erhoehung :
    anpassen 133770 1058 = 141530 ∧ unterhaltsrenteNeu 133770 1058 (some 7980) = 141750 ∧ (141750 : Nat) ≠ 141530 := by decide

/-- § 6 Z 5 OFG: der bereitgestellte Gesamtbetrag in Cent je Jahr nach der Anmerkung des RIS. 2001: 645 546,61 € (der
Gesetzesbetrag). Die Anmerkung steht im Text des RIS nach Z 6, daher der Schlüssel; inhaltlich gehört sie zu Z 5.
@key 10008113/p6/z6/satz3 -/
def fondsJahr : Nat → Option Nat
  | 2001 => some 64554661
  | 2002 => some 65264760 | 2003 => some 65591080 | 2004 => some 66246990 | 2005 => some 67240690
  | 2006 => some 68921710 | 2007 => some 70024460 | 2008 => some 71214880 | 2009 => some 73536190
  | 2010 => some 74740730 | 2011 => some 75637620 | 2012 => some 77679840 | 2013 => some 79854880
  | 2014 => some 81771400 | 2015 => some 83161510 | 2016 => some 84159450 | 2017 => some 84832730
  | 2018 => some 86699050 | 2019 => some 88953230 | 2020 => some 92155550 | 2021 => some 95380990
  | 2022 => some 98242420 | 2023 => some 103940480 | 2024 => some 114022710 | 2025 => some 119267750
  | 2026 => some 122487980
  | _ => none

/-- Stimmt der Betrag von `jahr` mit dem angepassten Betrag des Vorjahres? `none`, wenn ein Wert fehlt.
@key 10008113/p6/z5/satz2 -/
def folgtRegel (reihe : Nat → Option Nat) (jahr : Nat) : Option Bool :=
  match reihe (jahr - 1), reihe jahr, faktorRechnerisch jahr with
  | some vor, some nach, some f => some (decide (anpassen vor f = nach))
  | _, _, _ => none

/-- Volles Sterbegeld (§ 12a Abs 1) nach `Rentenfuersorge`, 2001 der Gesetzesbetrag 963,35 €. -/
def sterbegeldVoll (jahr : Nat) : Option Nat :=
  if jahr = 2001 then some 96335 else (Rentenfuersorge.sterbegeldJahr jahr).map (·.1)

/-- Anrechnungsdeckel (§ 12a Abs 1), 2001 der Gesetzesbetrag 385,75 €. -/
def sterbegeldDeckel (jahr : Nat) : Option Nat :=
  if jahr = 2001 then some 38575 else (Rentenfuersorge.sterbegeldJahr jahr).map (·.2)

/-- Der Deckel folgt der Regel in jedem Jahr von 2002 bis 2026. -/
theorem sterbegeld_deckel_reihe : ∀ j ∈ (List.range 25).map (· + 2002), folgtRegel sterbegeldDeckel j = some true := by
  decide

/-- Das volle Sterbegeld folgt der Regel von 2007 bis 2026. -/
theorem sterbegeld_reihe_2007_bis_2026 :
    ∀ j ∈ (List.range 20).map (· + 2007), folgtRegel sterbegeldVoll j = some true := by decide

/-- Das volle Sterbegeld folgt der Regel 2002 bis 2004. -/
theorem sterbegeld_reihe_2002_bis_2004 : ∀ j ∈ [2002, 2003, 2004], folgtRegel sterbegeldVoll j = some true := by decide

/-- **2005 weicht die Anmerkung ab:** nachgerechnet 100 340 Cent, angemerkt 100 390; 2006 schließt an 100 340 an. -/
theorem sterbegeld_2005_weicht_ab :
    anpassen 98860 1015 = 100340 ∧ sterbegeldVoll 2005 = some 100390 ∧ anpassen 100340 1025 = 102850 ∧
    anpassen 100390 1025 ≠ 102850 := by decide

/-- Der Fondsbetrag folgt der Regel in jedem Jahr von 2002 bis 2026 außer 2009 und 2010. -/
theorem fonds_reihe :
    ∀ j ∈ (List.range 25).map (· + 2002), j ≠ 2009 → j ≠ 2010 → folgtRegel fondsJahr j = some true := by decide

/-- **2009 weicht die Anmerkung ab:** nachgerechnet 73 636 190 Cent, angemerkt 73 536 190 (1 000 € weniger); 2010 schließt an
den nachgerechneten Wert an. @key 10008113/p6/z5/satz1 -/
theorem fonds_2009_weicht_ab :
    anpassen 71214880 1034 = 73636190 ∧ fondsJahr 2009 = some 73536190 ∧ anpassen 73636190 1015 = 74740730 ∧
    anpassen 73536190 1015 ≠ 74740730 := by decide

end AustrianLawLean.OFG.Anpassung
