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
Daten vor dem 16. Juli 2014 gibt das Modell keine Antwort (`gelesenAb`): `none`, nie „kein Anspruch“.

Modelliert sind:

* § 10 Abs 4 (Bagatellgrenze: die Beitragspflicht entfällt, wenn die Summe der Beiträge fünf Euro nicht überschreitet),
  mit den Beiträgen aus `TGFVO.beitragCent`;
* § 13 Abs 1 (die sechs Voraussetzungen der Entschädigung, jede als Wertung);
* § 13 Abs 4 lit a und b (75 v. H. des Tierwertes abzüglich Fleischwert, um 30 v. H. niedriger bei erhöhtem Risiko) und der
  Schlussteil „Bei Vorliegen der Voraussetzungen für die Gewährung von Entschädigungen aus Landes-, Bundes- oder EU-Mitteln
  verringert sich insofern …“.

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
@nicht-modelliert 20000544/p7: Geschäftsführung und Geschäftsordnung (TGF-VO §§ 7 bis 11); Organisation.
@nicht-modelliert 20000544/p8: Aufsicht der Landesregierung über Gebarung, Fondsstrategie und Rechnungsabschluss; keine Rechtsfolge für Beitrag oder Entschädigung.
@nicht-modelliert 20000544/p9: Mittel des Fonds und Zweckbindung der Beiträge (§ 9 Abs 3) sowie Zuweisung nicht verbrauchter Einnahmen (§ 9 Abs 4); keine Zahl und keine Frist.
@nicht-modelliert 20000544/p10/abs1: Beitragspflicht der Tierhalter; die Beitragshöhe und die Zählung stehen in TGF-VO §§ 2 und 3 (`TGFVO.beitragFuer`).
@nicht-modelliert 20000544/p10/abs2: Erhebung der Tierzahl durch die Landesregierung; Verfahren, Eingabe.
@nicht-modelliert 20000544/p10/abs3: Verordnungsermächtigung für die Beitragshöhe; umgesetzt in TGF-VO § 3, nicht hier.
@nicht-modelliert 20000544/p11: Vorschreibung der Beiträge, Bescheid, Rückstandsausweis und Aufrechnung (§ 1438 ABGB); Verfahrensrecht, eigene Fragen.
@nicht-modelliert 20000544/p12: Übernahme der Kosten von Maßnahmen für die Gesundheit der Tiere; Ermessen („kann“), und der Ausschluss wegen Tierschutzstrafe (§ 12 Abs 2 letzter Satz) ist eine Tatsache, die hier nicht als Eingabe steht.
@nicht-modelliert 20000544/p13/abs2: Verordnung über Ausschlüsse bei verweigerter Gesundheitsmaßnahme; die Verordnung ist nicht gelesen, daher gibt es dafür keine Eingabe.
@nicht-modelliert 20000544/p13/abs3: Verordnung über das Mindestalter und das Gewicht (TGF-VO § 4, `TGFVO.entschaedigungsAltGenug`).
@nicht-modelliert 20000544/p13/abs5: Rechtsanspruch auf Entschädigungen im Ausmaß des Abs 4; eine Folgerung aus Abs 1 und 4, nicht eigene Rechtsfolge.
@nicht-modelliert 20000544/p14: Antrag bei der Bezirkshauptmannschaft und Bescheid; Voraussetzung lit f des § 13 Abs 1 ist Eingabe.
@nicht-modelliert 20000544/p15: Tiergesundheitsdienst und Personal; Organisation, Kosten trägt das Land.
@nicht-modelliert 20000544/p16: Gesundheitserhebung und -dokumentation; das erhöhte Risiko aus der Dokumentation (§ 16 Abs 4) ist Eingabe `erhoehtesRisiko` des § 13 Abs 4 lit b.
@nicht-modelliert 20000544/p17: Gesundheitsprogramme der Landesregierung; keine Zahl.
@nicht-modelliert 20000544/p19: Inkrafttreten (1. Juli 2001) und Übergang für anhängige Beitragsverfahren (Abs 7, Fassung vor LGBl. Nr. 37/2014); dieses Modul gilt für Daten ab 16. Juli 2014.
@nicht-modelliert 20000544/p20: Inkrafttreten der Novelle 2018 (Geschäftsordnung).
@nicht-modelliert 20000544/p22: Inkrafttreten der Novelle 2022 (§ 18 betreffend).

## Lesarten

* **Fleischwert.** „abzüglich eines allfälligen Fleischwertes“: ohne Fleischwert ist er 0. Übersteigt er den Tierwert, sagt
  der Text nichts: `none`.
* **„soweit die vorhandenen Mittel des Tiergesundheitsfonds ausreichen“** (§ 13 Abs 4): Die Höhe wird nur berechnet, wenn die Mittel reichen (Eingabe).
  Reichen sie nicht, ist die Höhe offen (`none`), nicht null.
* **Schlussteil** (§ 13 Abs 4, „zu allen Punkten davor“): Liegen Voraussetzungen für Landes-, Bundes- oder EU-Mittel vor, ist die
  Verringerung um einen Betrag, den das Modell nicht kennt. Dann `none`.
* **Keine Rundung:** Der Text rundet nicht. Die Höhe ist ein exakter Bruch (`Rat`), nie eine gerundete Cent-Zahl.
## Rechtsprechung

Keine. Die Suche im RIS nach „Tiergesundheitsfondsgesetz“ (Vwgh, Lvwg, Vfgh) ergab keine Rechtssätze zu diesem Gesetz (Abruf
1. Jänner 2027). Die Sätze dieses Moduls stützen sich auf den Wortlaut und die Lesarten unten.

## Befunde

* **Bagatellgrenze (§ 10 Abs 4):** Die Pflicht entfällt bei einer Summe bis fünf Euro einschließlich; fünf Euro und ein Cent lösen sie aus.
  Die Summe ist Eingabe, weil die Zahl der beitragspflichtigen Tiere eines Halters nach § 2 TGF-VO erhoben wird.
* **Die 30 v. H. (§ 13 Abs 4 lit b) als Lesart:** Gelesen als 30 v. H. der Entschädigung nach lit a (also 70 % davon, bei 75 % des
  Tierwertes 52,5 % des Tierwertes abzüglich Fleischwert). Die Gegenlesart (30 Prozentpunkte weniger, 45 %) ist nicht gewählt.
* **Schlussteil (§ 13 Abs 4):** Liegen Voraussetzungen für Landes-, Bundes- oder EU-Mittel vor, ist die Höhe nicht berechnet (`none`).
  Die Verringerung ist ein Betrag, den das Modell nicht kennt.
* **Die Voraussetzungen des § 13 Abs 1** sind Wertungen, weil etwa die Rechtswidrigkeit (lit d) und die Unverzüglichkeit (lit c) nach den
  Umständen zu beurteilen sind; das Modell fasst sie nur zusammen (`voraussetzungenAbs1`), beurteilt sie nicht.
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
§ 10 Abs 4: Entfällt die Beitragspflicht im Beitragsjahr? `true` heißt: die Summe überschreitet fünf Euro nicht, die
Beitragspflicht entfällt. `false` heißt: die Summe ist größer als fünf Euro, die Pflicht bleibt. Vor `gelesenAb` gibt es keine
Antwort (`none`). -/
def entfaelltBagatell (beitragsjahr : Datum) (summeCent : Nat) : Option Bool :=
  if Datum.le gelesenAb beitragsjahr then some (decide (summeCent ≤ bagatellgrenzeCent)) else none

/-- @key 20000544/p13/abs1
§ 13 Abs 1 lit a bis f: Eine Entschädigung setzt alle sechs Voraussetzungen voraus: a) Verlust aufgrund einer Tierkrankheit oder einer
behördlichen Maßnahme; b) zuletzt Haltung in einem Vorarlberger landwirtschaftlichen Betrieb; c) unverzügliche Meldung an den
Amtstierarzt; d) kein rechtswidriges Verhalten des Tierhalters (Glaubhaftmachung auf Verlangen); e) Gesundheitserhebung nicht verweigert;
f) Antrag (§ 14). Jede ist eine Wertung: `ja` nur, wenn sie feststeht; `offen` bleibt offen. Die Verknüpfung ist „und“: eine `nein`
macht alles `nein`, sonst ist es `offen`, solange eine Voraussetzung offen ist. -/
def voraussetzungenAbs1 (a b c d e f : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und a (Wertung.Wertung.und b (Wertung.Wertung.und c (Wertung.Wertung.und d (Wertung.Wertung.und e f))))

/-- @key 20000544/p13/abs4
§ 13 Abs 4 lit a und b: die Entschädigung in Cent als Bruch, zum Datum `stichtag` (vor `gelesenAb` `none`).
* lit a: 3/4 (75 v. H.) des geschätzten Tierwertes, abzüglich des Fleischwertes (0, wenn keiner ist).
* lit b: bei einem erhöhten Risiko aus der Gesundheitsdokumentation um 30 v. H. niedriger, also 7/10 von lit a.
Eingaben: `tierwert`, `fleischwert` (Cent, als Bruch), `erhoehtesRisiko`, `mittelReichen` (die vorhandenen Mittel des Fonds
reichen aus) und `andereMittel` (Voraussetzungen für Landes-, Bundes- oder EU-Mittel liegen vor, Schlussteil). `none`: die Höhe
ist offen (Mittel reichen nicht, andere Mittel, oder der Fleischwert übersteigt den Tierwert). -/
def entschaedigung (stichtag : Datum) (tierwert fleischwert : Rat) (erhoehtesRisiko mittelReichen andereMittel : Bool) :
    Option Rat :=
  if !(Datum.le gelesenAb stichtag) || andereMittel || !mittelReichen || tierwert < fleischwert then none
  else
    let grund : Rat := (3 / 4) * (tierwert - fleischwert)
    some (if erhoehtesRisiko then (7 / 10) * grund else grund)

/-! ## Beispiele und Sätze -/

/-- Beispiel Bagatellgrenze: Ein Tierhalter hat zehn Schafe ab zwölf Monaten (10 · 50 Cent = 500 Cent). Die Summe ist genau
fünf Euro, sie überschreitet sie nicht: die Beitragspflicht entfällt. Elf Schafe überschreiten sie. -/
example : entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 10)]) = some true ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ (beitragssummeCent [(.schaf, 11)]) = some false := by decide

/-- Gemischter Bestand: Zwei Rinder und drei Ziegen ergeben 2 · 180 + 3 · 80 = 600 Cent; das überschreitet fünf Euro. -/
example : beitragssummeCent [(.rind, 2), (.ziege, 3)] = 600 ∧
    entfaelltBagatell ⟨2027, 4, 1⟩ 600 = some false := by decide

/-- Vor der gelesenen Fassung (16. Juli 2014) gibt es keine Antwort, auch nicht für eine kleine Summe. -/
example : entfaelltBagatell ⟨2014, 7, 15⟩ 100 = none := by decide

/-- Satz zur Entschädigungshöhe: Ohne erhöhtes Risiko, mit ausreichenden Mitteln und ohne andere Mittel ist die Höhe 3/4 des
Tierwertes abzüglich des Fleischwertes. Beispiel: Tierwert 1 000 Euro, Fleischwert 200 Euro ergibt 3/4 von 800 Euro, also 600 Euro.
Die Bruchrechnung wird nicht ausgewertet (`Rat` lässt sich mit `decide` nicht prüfen), der Satz steht als Formel. -/
theorem entschaedigung_grund (tw fw : Rat) (h : fw ≤ tw) :
    entschaedigung ⟨2026, 1, 1⟩ tw fw false true false = some ((3 / 4) * (tw - fw)) := by
  have hz : Datum.le gelesenAb ⟨2026, 1, 1⟩ = true := by decide
  have hnicht : ¬ (tw < fw) := by
    intro hlt
    exact absurd h (Rat.not_le.mpr hlt)
  unfold entschaedigung
  simp [hz, hnicht]

/-- Satz: Ein erhöhtes Risiko verringert die Entschädigung genau um 30 v. H. gegenüber lit a, wenn beides berechnet werden kann
und keine anderen Mittel vorliegen. -/
theorem risiko_verringert_um_drei_zehntel (tw fw : Rat) (h : fw ≤ tw) :
    entschaedigung ⟨2026, 1, 1⟩ tw fw true true false =
      (entschaedigung ⟨2026, 1, 1⟩ tw fw false true false).map (fun x => (7 / 10) * x) := by
  have hz : Datum.le gelesenAb ⟨2026, 1, 1⟩ = true := by decide
  have hnicht : ¬ (tw < fw) := by
    intro hlt
    exact absurd h (Rat.not_le.mpr hlt)
  unfold entschaedigung
  simp [hz, hnicht]

/-- Satz: Liegen Voraussetzungen für andere Mittel vor, gibt es keine Höhe, egal was sonst gilt (Schlussteil des § 13 Abs 4). -/
theorem andere_mittel_offen (tw fw : Rat) (d : Datum) (r m : Bool) : entschaedigung d tw fw r m true = none := by
  unfold entschaedigung
  simp

/-- Nicht-Leerheit der Voraussetzungen: Eine `nein` unter den Voraussetzungen des § 13 Abs 1 macht die Entschädigung unmöglich,
auch wenn alles andere offen ist. -/
example : voraussetzungenAbs1 .ja .ja .ja .nein .offen .offen = .nein := by decide

end AustrianLawLean.TGFG
