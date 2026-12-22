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

* **Rangfolge der Angehörigen:** Ehegatte bzw. eingetragener Partner (jeweils nur bei „aufrechter“ Ehe bzw. Partnerschaft,
  in der gelebt wurde, Abs 3 Satz 1), dann die volljährigen Nachkommen, dann die Vorfahren, dann die volljährigen Geschwister.
  Die Verwandten in gerader Linie gehen den Geschwistern vor. „Nach dem Grad der Verwandtschaft“ ist hier auf die Vorfahren
  bezogen (Lesart); es kann sich auch auf die Nachkommen beziehen.
  Innerhalb der Nachkommen (Verwandte in gerader Linie, dem Alter nach), der Vorfahren (nach dem Grad der Verwandtschaft) und der
  Geschwister (dem Alter nach) bildet das Modell die Feinreihung nicht ab (`nicht modelliert`).
* **Haushalt in Ermangelung:** Gibt es keine Angehörigen, trifft die Obsorge die Person, die im gemeinsamen Haushalt lebte.
  Angehörige sind nach Abs 3 Satz 1 auch minderjährige Verwandte und Geschwister.
* **Minderjährige (nicht geregelt):** Abs 3 Satz 2 reiht bei Nachkommen und Geschwistern nur die volljährigen. Gibt es weder
  Ehegatten bzw. Partner noch volljährige Nachkommen, aber minderjährige Nachkommen, oder nur minderjährige Geschwister, sagt das Modell
  `nichtGeregelt`. Dass Vorfahren und volljährige Geschwister bei minderjährigen Geschwistern zum Zug kommen, ist eine Lesart.
  Zwei Lesarten würden auch bei minderjährigen Nachkommen ein Ergebnis geben, das Modell entscheidet sich für keine: Erstens, weil Abs 3 Satz 2 nur die volljährigen Nachkommen vor die Vorfahren reiht, kämen neben
  minderjährigen Nachkommen die Vorfahren zum Zug (so liest das Modell den Satz bei den Geschwistern). Zweitens nennt Abs 2 die ‚nächsten Angehörigen‘, zu denen das Kind selbst gehört: Die Obsorge könnte beim Kind liegen,
  ausgeübt durch seine gesetzliche Vertretung.
* **Gemeinde als Auffang (Abs 4):** Ist niemand da, besorgt die Gemeinde die Bestattung. Die Zuständigkeit nach Hauptwohnsitz
  und Sterbeort (Abs 4 Sätze 1 und 2) wird nicht modelliert.
* **Tatsachen als Eingabe:** Welche Gruppen vorhanden sind, ist eine Pflichtangabe.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Der Ehegatte oder eingetragene Partner geht allen vor (`ehegatte_vor_allen`):** Ist er oder sie vorhanden, obliegt ihm oder
  ihr die Obsorge, gleichgültig, wer sonst da ist.
* **Der Haushalt greift nur ohne Angehörige (`haushalt_gdw`):** Die Person aus dem gemeinsamen Haushalt wird genau dann
  bestimmt, wenn sie vorhanden ist und es weder volljährige noch minderjährige Angehörige gibt.
* **Die Gemeinde ist die letzte Stufe (`niemand_da_gemeinde`).**

## Nicht modelliert

* Feinreihung innerhalb der Nachkommen (dem Alter nach), der Vorfahren (nach dem Grad) und der Geschwister (dem Alter nach,
  Abs 3 Satz 2 „nach dem Alter gereihten Geschwistern“).
* Wer bei nur minderjährigen Nachkommen oder Geschwistern sorgt (Ergebnis `nichtGeregelt`), etwa über deren gesetzliche Vertretung.
* Die Übergabe an ein anatomisches Universitätsinstitut anstelle der Bestattung durch die Gemeinde (Abs 4 Satz 3).
* Gemeinde bei tatsächlich untätigen Angehörigen (Abs 4 Satz 1 „Trägt niemand für die Bestattung Sorge“): das Modell setzt die Gemeinde nur,
  wenn keine Stufe vorhanden ist.
* Abs 5 (Rückgriff der Gemeinde), Kostentragung (§ 5 Abs 3 des Kärntner Pflege- und Betreuungsgesetzes).
* Die Wahl der Bestattungsart durch die Obsorgepflichtigen (§ 13 Abs 5, in `StmkLBG/Angehoerige.lean` ähnlich modelliert).
-/

-- Modultabelle: § 14 Abs 2 bis 4 K-BStG (Kärnten) | `ehegatte_vor_allen`, `haushalt_gdw`, `niemand_da_gemeinde`

namespace AustrianLawLean.KtnBStG.Angehoerige

/-- Die gereihten Angehörigen des § 14 Abs 3 K-BStG, in der Rangfolge des Gesetzes; die Haushaltsgemeinschaft gilt erst
in Ermangelung von Angehörigen (§ 14 Abs 2). -/
inductive Stufe where
  /-- Ehegatte oder eingetragener Partner, der in aufrechter Ehe bzw. Partnerschaft mit dem Verstorbenen gelebt hat. -/
  | ehegatteOderPartner
  | volljaehrigeNachkommen
  | vorfahren
  | volljaehrigeGeschwister
  | haushalt
  deriving DecidableEq, Repr

/-- Wer die Obsorge hat: eine Stufe; die Gemeinde, wenn niemand da ist (§ 14 Abs 4); oder `nichtGeregelt`, wenn Angehörige
da sind, die § 14 Abs 3 Satz 2 nicht reiht (Minderjährige). -/
inductive Obsorge where
  | stufe (s : Stufe)
  | gemeinde
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14 Abs 2 und 3 K-BStG. `vorhanden` nennt die vorhandenen Stufen (bei Nachkommen und Geschwistern die volljährigen);
`minderjaehrigeNachkommen` und `minderjaehrigeGeschwister` sind Tatsachen (Pflichtangaben): Auch sie sind Angehörige, werden
aber nicht gereiht. Ehegatte bzw. Partner und volljährige Nachkommen gehen vor; danach führen minderjährige Nachkommen zu
`nichtGeregelt`; dann Vorfahren und volljährige Geschwister; minderjährige Geschwister schließen den Haushalt aus. -/
def obsorge (vorhanden : Stufe → Bool) (minderjaehrigeNachkommen minderjaehrigeGeschwister : Bool) : Obsorge :=
  if vorhanden .ehegatteOderPartner then .stufe .ehegatteOderPartner
  else if vorhanden .volljaehrigeNachkommen then .stufe .volljaehrigeNachkommen
  else if minderjaehrigeNachkommen then .nichtGeregelt
  else if vorhanden .vorfahren then .stufe .vorfahren
  else if vorhanden .volljaehrigeGeschwister then .stufe .volljaehrigeGeschwister
  else if minderjaehrigeGeschwister then .nichtGeregelt
  else if vorhanden .haushalt then .stufe .haushalt
  else .gemeinde

/-- Ist der Ehegatte bzw. eingetragene Partner vorhanden, hat er die Obsorge, gleichgültig, wer sonst da ist. -/
theorem ehegatte_vor_allen (vorhanden : Stufe → Bool) (mn mg : Bool) (h : vorhanden .ehegatteOderPartner = true) :
    obsorge vorhanden mn mg = .stufe .ehegatteOderPartner := by
  simp [obsorge, h]

/-- Der Haushalt hat die Obsorge genau dann, wenn er vorhanden ist und es keine Angehörigen gibt, weder volljährige noch
minderjährige (§ 14 Abs 2 und 3). -/
theorem haushalt_gdw (vorhanden : Stufe → Bool) (mn mg : Bool) :
    obsorge vorhanden mn mg = .stufe .haushalt ↔
      vorhanden .haushalt = true ∧ vorhanden .ehegatteOderPartner = false ∧
        vorhanden .volljaehrigeNachkommen = false ∧ vorhanden .vorfahren = false ∧
        vorhanden .volljaehrigeGeschwister = false ∧ mn = false ∧ mg = false := by
  unfold obsorge
  cases vorhanden .ehegatteOderPartner <;> cases vorhanden .volljaehrigeNachkommen <;>
    cases vorhanden .vorfahren <;> cases vorhanden .volljaehrigeGeschwister <;>
    cases vorhanden .haushalt <;> cases mn <;> cases mg <;> simp

/-- Niemand da, auch keine Minderjährigen: die Gemeinde besorgt die Bestattung. -/
theorem niemand_da_gemeinde (vorhanden : Stufe → Bool) (h : ∀ s, vorhanden s = false) :
    obsorge vorhanden false false = .gemeinde := by
  simp [obsorge, h]

/-- Beispiel zu `ehegatte_vor_allen`: Ehegattin, Kinder und ein minderjähriges Kind. -/
example : obsorge (fun s => s == .ehegatteOderPartner || s == .volljaehrigeNachkommen) true false =
    .stufe .ehegatteOderPartner := by decide

/-- Ein minderjähriges Kind und eine Person im Haushalt: nicht der Haushalt, sondern nicht geregelt. -/
example : obsorge (fun s => s == .haushalt) true false = .nichtGeregelt := by decide

/-- Nur ein minderjähriger Bruder: nicht geregelt, nicht die Gemeinde. -/
example : obsorge (fun _ => false) false true = .nichtGeregelt := by decide

/-- Vorfahren neben minderjährigen Nachkommen: nicht geregelt; neben minderjährigen Geschwistern die Vorfahren (Lesart). -/
example : obsorge (fun s => s == .vorfahren) true false = .nichtGeregelt ∧
    obsorge (fun s => s == .vorfahren) false true = .stufe .vorfahren := by decide

/-- Die Nachkommen gehen den Vorfahren vor, die Vorfahren den Geschwistern (Rangfolge des Abs 3 Satz 2). -/
example : obsorge (fun s => s == .volljaehrigeNachkommen || s == .vorfahren) false false =
    .stufe .volljaehrigeNachkommen := by decide

example : obsorge (fun s => s == .vorfahren || s == .volljaehrigeGeschwister) false false =
    .stufe .vorfahren := by decide

/-- Beispiel: Nur volljährige Geschwister sind da: sie haben die Obsorge. -/
example : obsorge (fun s => s == .volljaehrigeGeschwister) false false = .stufe .volljaehrigeGeschwister := by decide

/-- Beispiel zu `haushalt_gdw`: Nur ein Lebensgefährte im gemeinsamen Haushalt, keine Angehörigen. -/
example : obsorge (fun s => s == .haushalt) false false = .stufe .haushalt := by decide

/-- Beispiel: Niemand: die Gemeinde. -/
example : obsorge (fun _ => false) false false = .gemeinde := by decide

end AustrianLawLean.KtnBStG.Angehoerige
