import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TGFVO.TGFVO

/-!
# Tiergesundheitsfondsgesetz (Vorarlberg): Bagatellgrenze, Entschädigungshöhe, Voraussetzungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000544, in Kraft seit dem 1. Juli 2001 (§ 19 Abs 1). Gelesen wurde der
Gesamttext in der Fassung vom 2. Jänner 2027.

## Geltungsbeginn

Die Paragraphen, die dieses Modul nutzt, sind in der Fassung seit dem 16. Juli 2014 gelesen: § 10 (`LVB40007047`, Fassung LGBl. Nr.
37/2014) und § 13 (`LVB40007049`, Fassung LGBl. Nr. 37/2014). Die frühere Fassung (2001 bis 15. Juli 2014) ist nicht gelesen. Für
Daten vor dem 16. Juli 2014 gibt das Modell keine Antwort (`gelesenAb`): `none`, nie „kein Anspruch“. Die Bagatellgrenze rechnet mit
den Beiträgen der TGF-VO, die seit 1. Jänner 2023 gelten (`TGFVO.geltungAb`); für Beitragsjahre davor antwortet sie ebenfalls nicht.

Modelliert sind:

* § 10 Abs 4 (Bagatellgrenze: die Beitragspflicht entfällt, wenn die Summe der Beiträge fünf Euro nicht überschreitet),
  mit den Beiträgen aus `TGFVO.beitragCent`;
* § 13 Abs 1 (die sechs Voraussetzungen der Entschädigung, jede als Wertung);
* § 13 Abs 4 lit a und b (75 v. H. des Tierwertes abzüglich Fleischwert, um 30 v. H. niedriger bei erhöhtem Risiko) und der
  Schlussteil „Bei Vorliegen der Voraussetzungen für die Gewährung von Entschädigungen aus Landes-, Bundes- oder EU-Mitteln
  verringert sich insofern …“;
* § 13 Abs 2 (TGF-VO § 5) und § 13 Abs 4 lit a zweiter Halbsatz (geringeres Ausmaß, TGF-VO § 6), beide als Eingabe `verordnungGreift`.

## Nicht modelliert

Mit Begründung:

@nicht-modelliert 20000544/p1: Zweck des Fonds (Kosten, Entschädigung) als Überschrift der Funktionen; keine eigene Rechtsfolge.
@nicht-modelliert 20000544/p2/abs1: Begriff der Tiere; Eingabe (Tierart, Betrieb), kein Betrag und keine Frist.
@nicht-modelliert 20000544/p2/abs2: Tierkrankheiten nach Bundesrecht und Verordnungsliste; die Liste der Landesverordnung steht in TGF-VO § 1 und ist nur Katalog.
@nicht-modelliert 20000544/p2/abs3: Geschlechtsneutrale Ausdrücke; ohne Rechtsfolge für Beitrag oder Entschädigung.
@nicht-modelliert 20000544/p3: Organe des Fonds (Kuratorium, Beirat, Vorsitz); Organisation.
@nicht-modelliert 20000544/p4: Zusammensetzung des Kuratoriums; Organisation.
@nicht-modelliert 20000544/p5: Tiergesundheitsbeirat und seine Anhörungspflichten; Organisation.
@nicht-modelliert 20000544/p6: Vorsitz und Vertretung nach außen; Organisation.
@nicht-modelliert 20000544/p7: Geschäftsführung und Geschäftsordnung (TGF-VO §§ 7 bis 10); Organisation.
@nicht-modelliert 20000544/p8: Aufsicht der Landesregierung über Gebarung, Fondsstrategie und Rechnungsabschluss; keine Rechtsfolge für Beitrag oder Entschädigung.
@nicht-modelliert 20000544/p9: Mittel des Fonds und Zweckbindung der Beiträge (§ 9 Abs 3) sowie Zuweisung nicht verbrauchter Einnahmen (§ 9 Abs 4); keine Zahl und keine Frist.
@nicht-modelliert 20000544/p10/abs1: Beitragspflicht der Tierhalter; die Beitragshöhe und die Zählung stehen in TGF-VO §§ 2 und 3 (`TGFVO.beitragFuer`).
@nicht-modelliert 20000544/p10/abs2: Erhebung der Tierzahl durch die Landesregierung; Verfahren, Eingabe.
@nicht-modelliert 20000544/p10/abs3: Verordnungsermächtigung für die Beitragshöhe; umgesetzt in TGF-VO § 3, nicht hier.
@nicht-modelliert 20000544/p11: Vorschreibung der Beiträge, Bescheid, Rückstandsausweis und Aufrechnung (§ 1438 ABGB); Verfahrensrecht. Die Zwei-Wochen-Frist mit der Anerkenntnisfiktion (§ 11 Abs 1 letzter Satz) ist eine Frist, noch nicht modelliert.
@nicht-modelliert 20000544/p12: Übernahme der Kosten von Maßnahmen für die Gesundheit der Tiere; noch nicht modelliert, auch nicht die Grenzen des Abs 2 (Mittel, Tragung durch den Tierhalter, Ausschluss nach einer Tierschutzstrafe).
@nicht-modelliert 20000544/p13/abs3: Verordnung über das Mindestalter und das Gewicht (TGF-VO § 4, `TGFVO.entschaedigungsAltGenug`).
@nicht-modelliert 20000544/p13/abs5: Rechtsanspruch auf Entschädigungen im Ausmaß des Abs 4; noch nicht als eigene Aussage modelliert.
@nicht-modelliert 20000544/p14: Antrag bei der Bezirkshauptmannschaft und Bescheid; Voraussetzung lit f des § 13 Abs 1 ist Eingabe.
@nicht-modelliert 20000544/p15: Tiergesundheitsdienst und Personal; Organisation, Kosten trägt das Land.
@nicht-modelliert 20000544/p16: Gesundheitserhebung und -dokumentation; das erhöhte Risiko aus der Dokumentation (§ 16 Abs 4) ist Eingabe `erhoehtesRisiko` des § 13 Abs 4 lit b.
@nicht-modelliert 20000544/p17: Gesundheitsprogramme der Landesregierung; keine Zahl.
@nicht-modelliert 20000544/p19: Inkrafttreten (1. Juli 2001) und Übergang für anhängige Beitragsverfahren (Abs 7, Fassung vor LGBl. Nr. 37/2014); dieses Modul gilt für Daten ab 16. Juli 2014.
@nicht-modelliert 20000544/p20: Inkrafttreten der Novelle 2018 (Geschäftsordnung).
@nicht-modelliert 20000544/p22: Inkrafttreten der Novelle 2022 (§ 18 betreffend).

## Lesarten

* **Klammerung (§ 13 Abs 4 lit a).** „in der Höhe von 75 v.H. des geschätzten Tierwertes abzüglich eines allfälligen Fleischwertes“
  gelesen als 3/4 · Tierwert − Fleischwert: der Abzug trifft den Betrag nach dem Prozentsatz. Die Gegenlesart 3/4 · (Tierwert − Fleischwert)
  ist nicht gewählt; bei 1 000 und 200 Euro ergäbe sie 600 statt 550 Euro.
* **Fleischwert.** „abzüglich eines allfälligen Fleischwertes“: ohne Fleischwert ist er 0. Ist 3/4 des Tierwertes kleiner als der
  Fleischwert, sagt der Text nichts: `none`.
* **„soweit die vorhandenen Mittel des Tiergesundheitsfonds ausreichen“** (§ 13 Abs 4): Die Höhe wird nur berechnet, wenn die Mittel reichen
  (Eingabe). Reichen sie nicht, ist die Höhe offen (`none`), nicht null.
* **Schlussteil** (§ 13 Abs 4, ‚zu allen Punkten davor‘): Liegen Voraussetzungen für Landes-, Bundes- oder EU-Mittel vor, ist die
  Verringerung um einen Betrag, den das Modell nicht kennt. Dann `none`.
* **Verordnungsvorbehalt** (§ 13 Abs 2 und Abs 4 lit a): Nach TGF-VO § 5 und § 6 kann eine Entschädigung ausgeschlossen oder anders bemessen sein. Das Modell
  nimmt das als Eingabe `verordnungGreift` auf; ist sie `true`, ist die Höhe `none`.
* **Keine Rundung:** Der Text rundet nicht. Die Höhe ist ein exakter Bruch (`Rat`), nie eine gerundete Cent-Zahl.

## Rechtsprechung

Keine. Die Suche im RIS nach „Tiergesundheitsfondsgesetz“ (Vwgh, Lvwg, Vfgh) ergab keine Rechtssätze zu diesem Gesetz (Abruf
1. Jänner 2027). Die Sätze dieses Moduls stützen sich auf den Wortlaut und die Lesarten oben.

## Befunde

* **Bagatellgrenze (§ 10 Abs 4):** Die Pflicht entfällt bei einer Summe bis fünf Euro einschließlich; fünf Euro und ein Cent lösen sie aus.
  Die Summe ist Eingabe, weil die Zahl der beitragspflichtigen Tiere eines Halters nach § 2 TGF-VO erhoben wird.
* **Die 30 v. H. (§ 13 Abs 4 lit b) als Lesart:** Gelesen als 30 v. H. der Entschädigung nach lit a, also 70 % davon. Die Gegenlesart
  (30 Prozentpunkte weniger des Tierwertes) ist nicht gewählt.
* **Die Voraussetzungen des § 13 Abs 1** sind Wertungen, weil etwa die Rechtswidrigkeit (lit d) und die Unverzüglichkeit (lit c) nach den
  Umständen zu beurteilen sind; das Modell fasst sie nur zusammen (`voraussetzungenAbs1`), beurteilt sie nicht. „Notwendig“: Sie
  sind Voraussetzungen, nicht hinreichend; Mindestalter, Gesundheitsprogramm und Mittel kommen hinzu.
-/
-- Modultabelle: Tiergesundheitsfondsgesetz § 10 Abs 4 (Bagatellgrenze), § 13 Abs 1 und 4 (Entschädigung) | `entfaelltBagatell`, `entschaedigung`

namespace AustrianLawLean.TGFG

open AustrianLawLean.Grundlagen AustrianLawLean.TGFVO

/-- Die Fassung von § 10 und § 13, die dieses Modul liest, gilt seit diesem Tag (LGBl. Nr. 37/2014). -/
def gelesenAb : Datum := ⟨2014, 7, 16⟩

/-- Die Summe der Beiträge eines Tierhalters in Cent: Tierzahl je Art mal Beitrag nach § 3 TGF-VO. Die Zahl ist Eingabe: nur die
Tiere, die nach dem Mindestalter beitragspflichtig sind. -/
def beitragssummeCent (tiere : List (Tierart × Nat)) : Nat :=
  tiere.foldl (fun acc p => acc + p.2 * beitragCent p.1) 0

/-- § 10 Abs 4: Fünf Euro in Cent. -/
def bagatellgrenzeCent : Nat := 500

/-- @key 20000544/p10/abs4
§ 10 Abs 4: Entfällt die Beitragspflicht im Beitragsjahr? `some true` heißt: die Summe überschreitet fünf Euro nicht, die
Beitragspflicht entfällt. `some false` heißt: die Summe ist größer als fünf Euro, die Pflicht bleibt. Vor `gelesenAb` und vor dem
Geltungsbeginn der TGF-VO (`geltungAb`) gibt es keine Antwort (`none`). -/
def entfaelltBagatell (beitragsjahr : Datum) (summeCent : Nat) : Option Bool :=
  if Datum.le gelesenAb beitragsjahr && Datum.le geltungAb beitragsjahr then some (decide (summeCent ≤ bagatellgrenzeCent)) else none

/-- @key 20000544/p13/abs1
§ 13 Abs 1 lit a bis f: Eine Entschädigung setzt alle sechs Voraussetzungen voraus: a) Verlust aufgrund einer Tierkrankheit oder einer
behördlich angeordneten oder in einem Gesundheitsprogramm festgelegten Maßnahme zur Bekämpfung einer Tierkrankheit; b) zuletzt Haltung in einem Vorarlberger
landwirtschaftlichen Betrieb; c) unverzügliche Meldung an den Amtstierarzt; d) kein rechtswidriges Verhalten des Tierhalters
(Glaubhaftmachung auf Verlangen); e) Gesundheitserhebung nicht verweigert; f) Antrag (§ 14). Jede ist eine Wertung: `ja` nur, wenn sie
feststeht; `offen` bleibt offen. Die Verknüpfung ist „und“: eine `nein` macht alles `nein`, sonst ist es `offen`, solange eine
Voraussetzung offen ist. Ein `ja` ist nur die Aussage über Abs 1, nicht über den Anspruch. -/
def voraussetzungenAbs1 (a b c d e f : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und a (Wertung.Wertung.und b (Wertung.Wertung.und c (Wertung.Wertung.und d (Wertung.Wertung.und e f))))

/-- @key 20000544/p13/abs2
@key 20000544/p13/abs4
§ 13 Abs 4 lit a und b: die Entschädigung in Cent als Bruch, zum Datum `stichtag` (vor `gelesenAb` `none`).
* lit a: 3/4 (75 v. H.) des geschätzten Tierwertes, abzüglich des Fleischwertes (0, wenn keiner ist); Lesart siehe Kopf.
* lit b: bei einem erhöhten Risiko aus der Gesundheitsdokumentation um 30 v. H. niedriger, also 7/10 von lit a.
Eingaben: `tierwert`, `fleischwert` (Cent, als Bruch), `erhoehtesRisiko` (für die eingetretene Krankheit), `mittelReichen` (die
vorhandenen Mittel des Fonds reichen aus), `andereMittel` (Voraussetzungen für Landes-, Bundes- oder EU-Mittel liegen vor, Schlussteil)
und `verordnungGreift` (eine Regel der TGF-VO greift, etwa § 5 nach § 13 Abs 2 oder § 6 nach Abs 4 lit a). `none`: die Höhe ist offen. Die
Voraussetzungen des Abs 1 und das Mindestalter (§ 13 Abs 3) sind nicht in dieser Funktion; der Aufrufer prüft sie vorher. -/
def entschaedigung (stichtag : Datum) (tierwert fleischwert : Rat) (erhoehtesRisiko mittelReichen andereMittel verordnungGreift : Bool) :
    Option Rat :=
  if !(Datum.le gelesenAb stichtag) || andereMittel || verordnungGreift || !mittelReichen || (3 / 4) * tierwert < fleischwert then none
  else
    let grund : Rat := (3 / 4) * tierwert - fleischwert
    some (if erhoehtesRisiko then (7 / 10) * grund else grund)

/-! ## Beispiele und Sätze -/

/-- Beispiel Bagatellgrenze: Ein Tierhalter hat zehn Schafe ab zwölf Monaten (10 · 50 Cent = 500 Cent). Die Summe ist genau
fünf Euro, sie überschreitet sie nicht: die Beitragspflicht entfällt. Elf Schafe überschreiten sie. -/
example : entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 10)]) = some true ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 11)]) = some false := by decide

/-- Gemischter Bestand: Zwei Rinder und drei Ziegen ergeben 2 · 180 + 3 · 80 = 600 Cent; das überschreitet fünf Euro. -/
example : beitragssummeCent [(.rind, 2), (.ziege, 3)] = 600 ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ 600 = some false := by decide

/-- Vor der gelesenen Fassung (16. Juli 2014) gibt es keine Antwort, auch nicht für eine kleine Summe; ebenso für Beitragsjahre
vor dem Geltungsbeginn der TGF-VO 2023 (hier 2020). -/
example : entfaelltBagatell ⟨2014, 7, 15⟩ 100 = none ∧ entfaelltBagatell ⟨2020, 4, 1⟩ 100 = none := by decide

/-- Satz zur Entschädigungshöhe: Ohne erhöhtes Risiko, mit ausreichenden Mitteln und ohne andere Mittel oder Verordnungsregel ist die
Höhe 3/4 des Tierwertes abzüglich des Fleischwertes. Beispiel: Tierwert 1 000 Euro, Fleischwert 200 Euro ergibt 750 − 200 = 550 Euro.
Der Satz ist für den Stichtag 1. Jänner 2026 bewiesen. -/
theorem entschaedigung_grund (tw fw : Rat) (h : fw ≤ (3 / 4) * tw) :
    entschaedigung ⟨2026, 1, 1⟩ tw fw false true false false = some ((3 / 4) * tw - fw) := by
  have hz : Datum.le gelesenAb ⟨2026, 1, 1⟩ = true := by decide
  have hnicht : ¬ ((3 / 4) * tw < fw) := by
    intro hlt
    exact absurd h (Rat.not_le.mpr hlt)
  unfold entschaedigung
  simp [hz, hnicht]

/-- Satz: Ein erhöhtes Risiko verringert die Entschädigung genau um 30 v. H. gegenüber lit a, wenn beides berechnet werden kann
und keine anderen Mittel oder Verordnungsregeln vorliegen (bewiesen für den Stichtag 1. Jänner 2026). -/
theorem risiko_verringert_um_drei_zehntel (tw fw : Rat) (h : fw ≤ (3 / 4) * tw) :
    entschaedigung ⟨2026, 1, 1⟩ tw fw true true false false =
      (entschaedigung ⟨2026, 1, 1⟩ tw fw false true false false).map (fun x => (7 / 10) * x) := by
  have hz : Datum.le gelesenAb ⟨2026, 1, 1⟩ = true := by decide
  have hnicht : ¬ ((3 / 4) * tw < fw) := by
    intro hlt
    exact absurd h (Rat.not_le.mpr hlt)
  unfold entschaedigung
  simp [hz, hnicht]

/-- Satz: Liegen Voraussetzungen für andere Mittel vor oder greift eine Verordnungsregel, gibt es keine Höhe, egal was sonst gilt. -/
theorem andere_mittel_offen (d : Datum) (tw fw : Rat) (r m v : Bool) : entschaedigung d tw fw r m true v = none := by
  unfold entschaedigung
  simp

/-- Satz: Greift eine Verordnungsregel, gibt es ebenfalls keine Höhe. -/
theorem verordnungsregel_offen (d : Datum) (tw fw : Rat) (r m a : Bool) : entschaedigung d tw fw r m a true = none := by
  unfold entschaedigung
  simp

/-- Die gewählte Klammerung an Zahlen: 1 000 Euro Tierwert und 200 Euro Fleischwert ergeben 550 Euro (nicht 600 wie bei der Gegenlesart),
mit erhöhtem Risiko 385 Euro. -/
example : entschaedigung ⟨2026, 1, 1⟩ 1000 200 false true false false = some 550 ∧
    entschaedigung ⟨2026, 1, 1⟩ 1000 200 true true false false = some 385 := by
  have h : (200 : Rat) ≤ (3 / 4) * 1000 := by grind
  refine ⟨?_, ?_⟩
  · rw [entschaedigung_grund 1000 200 h]; congr 1; grind
  · rw [risiko_verringert_um_drei_zehntel 1000 200 h, entschaedigung_grund 1000 200 h]; simp only [Option.map_some]; congr 1; grind

/-- Beispiel: Greift eine Regel der TGF-VO, etwa eine Paratuberkulose-Regel oder die Verweigerung nach § 5, bleibt die Höhe offen. -/
example : entschaedigung ⟨2026, 1, 1⟩ 1000 200 false true false true = none := by
  rfl

/-- Nicht-Leerheit der Voraussetzungen: Eine `nein` unter den Voraussetzungen des § 13 Abs 1 macht die Entschädigung unmöglich,
auch wenn die übrigen Voraussetzungen offen sind. -/
example : voraussetzungenAbs1 .ja .ja .ja .nein .offen .offen = .nein := by decide

end AustrianLawLean.TGFG
