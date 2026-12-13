/-!
# Kärntner Bestattungsgesetz (K-BStG): Obsorge für die Bestattung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz - K-BStG, LGBl.Nr. 61/1971 (Gesetzesnummer 10000046), Fassung vom 13. Dezember 2026,
CC BY 4.0. **§ 14 Abs 2 und 3 K-BStG** (`LKT40017354`): Abs 2: „Die Obsorge für die Bestattung obliegt den nächsten
Angehörigen des Verstorbenen, in Ermangelung solcher jenen Personen, die mit dem Verstorbenen vor seinem Tod im gemeinsamen
Haushalt gelebt haben.“ Abs 3: „Angehörige im Sinne dieses Gesetzes sind der Ehegatte, der mit dem Verstorbenen in aufrechter
Ehe gelebt hat, der eingetragene Partner, der mit dem Verstorbenen in aufrechter Partnerschaft gelebt hat, die Verwandten des
Verstorbenen in gerader Linie und dessen Geschwister. Die den Angehörigen nach diesem Gesetz obliegenden Verpflichtungen haben
der Ehegatte, der mit dem Verstorbenen in aufrechter Ehe gelebt hat, oder der eingetragene Partner vor den Verwandten, die
volljährigen Nachkommen dem Alter nach vor den Vorfahren, und zwar nach dem Grad der Verwandtschaft, und die Verwandten in
gerader Linie vor den volljährigen nach dem Alter gereihten Geschwistern zu erfüllen.“
Abs 4 Satz 1: „Trägt niemand für die Bestattung Sorge, hat der Bürgermeister, an den die Todesfallanzeige zu erstatten war,
die Gemeinde […] zu verständigen, damit diese für die Bestattung Sorge trägt.“

## Rechnung (Lesart)

* **Rangfolge der Angehörigen:** Ehegatte bzw. eingetragener Partner, dann die volljährigen Nachkommen, dann die Vorfahren
  (Verwandte in gerader Linie), dann die volljährigen Geschwister. Die Verwandten in gerader Linie gehen den Geschwistern vor.
  Innerhalb der Nachkommen und der Vorfahren wirkt der Grad der Verwandtschaft bzw. das Alter; das Modell bildet diese Feinreihung
  nicht ab (`nicht modelliert`).
* **Haushalt in Ermangelung:** Gibt es keine Angehörigen, trifft die Obsorge die Person, die im gemeinsamen Haushalt lebte.
* **Gemeinde als Auffang (Abs 4):** Ist niemand da, besorgt die Gemeinde die Bestattung. Die Zuständigkeit nach Hauptwohnsitz
  und Sterbeort (Abs 4 Sätze 2 bis 3) wird nicht modelliert.
* **Tatsachen als Eingabe:** Welche Gruppen vorhanden sind, ist eine Pflichtangabe.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Der Ehegatte oder eingetragene Partner geht allen vor (`ehegatte_vor_allen`):** Ist er oder sie vorhanden, obliegt ihm oder
  ihr die Obsorge, gleichgültig, wer sonst da ist.
* **Der Haushalt greift nur ohne Angehörige (`haushalt_nur_ohne_angehoerige`):** Die Person aus dem gemeinsamen Haushalt wird erst
  bestimmt, wenn es keine Angehörigen gibt.
* **Die Gemeinde ist die letzte Stufe (`niemand_da_gemeinde`).**

## Nicht modelliert

* Feinreihung innerhalb der Nachkommen (dem Alter nach), der Vorfahren (nach dem Grad) und der Geschwister (dem Alter nach,
  Abs 3 Satz 2 „nach dem Alter gereihten Geschwistern“).
* Abs 5 (Rückgriff der Gemeinde), Kostentragung (§ 5 Abs 3 des Kärntner Pflege- und Betreuungsgesetzes).
* Die Wahl der Bestattungsart durch die Obsorgepflichtigen (§ 13 Abs 5, in `StmkLBG/Angehoerige.lean` ähnlich modelliert).
-/

namespace AustrianLawLean.KtnBStG.Angehoerige

/-- Die Angehörigen im Sinne des § 14 Abs 3 K-BStG, in der Rangfolge des Gesetzes; die Haushaltsgemeinschaft gilt erst
in Ermangelung von Angehörigen (§ 14 Abs 2). -/
inductive Stufe where
  | ehegatteOderPartner
  | volljaehrigeNachkommen
  | vorfahren
  | volljaehrigeGeschwister
  | haushalt
  deriving DecidableEq, Repr

/-- Wer die Obsorge hat: eine Stufe oder, wenn niemand da ist, die Gemeinde (§ 14 Abs 4). -/
inductive Obsorge where
  | stufe (s : Stufe)
  | gemeinde
  deriving DecidableEq, Repr

/-- Die Rangfolge der Angehörigen (§ 14 Abs 3 zweiter Satz) und dann der Haushalt (§ 14 Abs 2). -/
def rangfolge : List Stufe :=
  [.ehegatteOderPartner, .volljaehrigeNachkommen, .vorfahren, .volljaehrigeGeschwister, .haushalt]

/-- Die erste vorhandene Stufe in der Rangfolge; in der Rangfolge gibt es nur einen Haushalt in Ermangelung von
Angehörigen, deshalb wird er zuletzt geprüft. -/
def obsorge (vorhanden : Stufe → Bool) : Obsorge :=
  match rangfolge.find? vorhanden with
  | some s => .stufe s
  | none => .gemeinde

/-- Ist der Ehegatte bzw. eingetragene Partner vorhanden, hat er die Obsorge, gleichgültig, wer sonst da ist. -/
theorem ehegatte_vor_allen (vorhanden : Stufe → Bool) (h : vorhanden .ehegatteOderPartner = true) :
    obsorge vorhanden = .stufe .ehegatteOderPartner := by
  simp [obsorge, rangfolge, h]

/-- Der Haushalt greift nur ohne Angehörige: Ist eine Angehörigenstufe da, hat der Haushalt nie die Obsorge. -/
theorem haushalt_nur_ohne_angehoerige (vorhanden : Stufe → Bool) (s : Stufe)
    (hs : s ≠ .haushalt) (h : vorhanden s = true) :
    obsorge vorhanden ≠ .stufe .haushalt := by
  cases h1 : vorhanden .ehegatteOderPartner <;> cases h2 : vorhanden .volljaehrigeNachkommen <;>
    cases h3 : vorhanden .vorfahren <;> cases h4 : vorhanden .volljaehrigeGeschwister <;>
    cases h5 : vorhanden .haushalt <;> cases s <;> simp_all [obsorge, rangfolge]

/-- Niemand da: die Gemeinde besorgt die Bestattung. -/
theorem niemand_da_gemeinde (vorhanden : Stufe → Bool) (h : ∀ s, vorhanden s = false) :
    obsorge vorhanden = .gemeinde := by
  simp [obsorge, rangfolge, h]

/-- Die Nachkommen gehen den Vorfahren vor, die Vorfahren den Geschwistern (Rangfolge des Abs 3 Satz 2). -/
example : obsorge (fun s => s == .volljaehrigeNachkommen || s == .vorfahren) =
    .stufe .volljaehrigeNachkommen := by decide

example : obsorge (fun s => s == .vorfahren || s == .volljaehrigeGeschwister) =
    .stufe .vorfahren := by decide

/-- Beispiel: Ehegattin und Kinder sind da; die Ehegattin hat die Obsorge. -/
example : obsorge (fun s => s == .ehegatteOderPartner || s == .volljaehrigeNachkommen) =
    .stufe .ehegatteOderPartner := by decide

/-- Beispiel: Nur ein Lebensgefährte im gemeinsamen Haushalt, keine Angehörigen: er hat die Obsorge. -/
example : obsorge (fun s => s == .haushalt) = .stufe .haushalt := by decide

/-- Beispiel: Niemand: die Gemeinde. -/
example : obsorge (fun _ => false) = .gemeinde := by decide

end AustrianLawLean.KtnBStG.Angehoerige
