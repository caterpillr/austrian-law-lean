import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kardiotechnikergesetz: Vertrauenswürdigkeit und Ausschlussgrund nach § 9 Abs 2

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Kardiotechnikergesetz (KTG), Gesetzesnummer 10011129, Fassung vom 28. Dezember 2026
(BGBl. I Nr. 96/1998, zuletzt geändert durch BGBl. I Nr. 50/2021 laut Kopf des RIS-Textes, Abruf 28. 12. 2026).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zitate mit Dokumentnummern (`NOR…`):

* **§ 9 Abs 1 Z 2 bis 5** (`NOR40204897`, Auszug): „2. die für die Erfüllung der Berufspflichten erforderliche gesundheitliche Eignung und
  Vertrauenswürdigkeit besitzen, […] 5. in die Kardiotechnikerliste eingetragen sind.“
* **§ 9 Abs 2** (`NOR40204897`): „Nicht vertrauenswürdig ist, 1. wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu
  einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist, und 2. wenn nach der Eigenart der
  strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder ähnlichen strafbaren Handlung bei Ausübung
  des kardiotechnischen Dienstes zu befürchten ist.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026. Abruf der Fassung vom 1. Jänner 2020 (RIS, `ris.py Kardiotechnikergesetz § 9 --datum 2020-01-01`):
dieselbe Dokumentnummer (`NOR40204897`), also unveränderter Wortlaut des § 9.

## Lesarten

* **„mit Vorsatz begangener strafbarer Handlungen“:** Die Verurteilung muss wegen einer vorsätzlichen Tat ergangen sein; das ist eine
  Tatsache (Eingabe `vorsaetzlich`). Fahrlässige Taten fallen nicht unter Z 1.
* **„und“ zwischen Z 1 und Z 2:** Beide Merkmale müssen erfüllt sein. Der Wortlaut verbindet sie mit „und“ und nicht mit „oder“.
* **„mehr als einjährig“:** Eine Freiheitsstrafe, die am Tag `von` beginnt, ist mehr als ein Jahr, wenn sie am Jahresanker (dem Tag des
  Folgejahres, der dem Beginn entspricht) oder später endet. Für den 29. Februar gilt der 1. März des Folgejahres (Lesart). Die Zählweise steht
  hier, nicht im Wortlaut.
* **Z 2 ist eine Wertung** („zu befürchten“) und trägt den Typ `Wertung`; `offen` bleibt offen.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `Kardiotechnikergesetz` bei Vwgh und Lvwg, Rechtssätze und Entscheidungstexte: 0 Treffer. Die Modelle
sind aus dem Wortlaut gebildet.

## Befunde

* **Ohne Befürchtung liegt der Ausschlussgrund nie vor (`ausschlussgrund_braucht_befuerchtung`).** Ist Z 1 erfüllt
  und Z 2 nicht, kommt der Ausschlussgrund des Abs 2 nicht zustande. Ob die Person als Berufsangehörige dennoch ungeeignet ist, folgt aus
  anderen Vorschriften und ist hier nicht beurteilt.
* **Eine getilgte Verurteilung begründet keinen Ausschlussgrund nach Abs 2 mehr (`getilgt_kein_ausschluss`):** Z 1 verlangt, dass die
  Verurteilung nicht getilgt ist.

## Nicht modelliert

* **§ 9 Abs 1 Z 1 (Handlungsfähigkeit), Z 3 (Qualifikationsnachweis, §§ 10 bis 12), Z 4 (Sprache):** nicht modelliert.
* **§ 9 Abs 1 Z 2 (gesundheitliche Eignung):** nicht modelliert.
* **Tätigkeit als Kardiotechniker (§ 35 Abs 1 zweite Alternative), Ausbildung im Inland und Inkrafttreten:** nicht modelliert.
* **Freiheitsstrafen, die am 29. Februar beginnen:** Der Wortlaut sagt nichts dazu; das Modell nimmt den 1. März des Folgejahres als
  Anker (Lesart). Eine Freiheitsstrafe bis zum 28. Februar des Folgejahres ist dann nicht mehr als einjährig.
* **§ 15 (Berufsausübung nur im Dienstverhältnis zu einer Krankenanstalt) und § 16 (Entziehung der Berufsberechtigung):** nicht modelliert.
* **§ 9 Abs 1 Z 5 (Eintragung in die Kardiotechnikerliste):** nicht modelliert; die Liste hängt an § 19.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KardioG.Berufsberechtigung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Kardiotechnikergesetzes: 1. Jänner 1999 (§ 36 Abs 1 KTG). Verurteilungen davor sind nach den
Übergangsbestimmungen zu beurteilen (§ 35, nicht modelliert). -/
def inkrafttreten : Datum := ⟨1999, 1, 1⟩

/-- Der Tag, an dem eine Freiheitsstrafe „mehr als einjährig“ wird (Lesart): der Tag, der dem Beginn im Folgejahr entspricht.
Gibt es ihn nicht (29. Februar), gilt der 1. März des Folgejahres. -/
def jahresanker (von : Datum) : Datum :=
  if von.monat = 2 ∧ von.tag = 29 then { jahr := von.jahr + 1, monat := 3, tag := 1 }
  else { jahr := von.jahr + 1, monat := von.monat, tag := von.tag }

/-- § 9 Abs 2 Z 1 (Lesart): „mehr als einjährig“ heißt, dass die Freiheitsstrafe am Tag `von` beginnt und am Jahresanker
oder später endet. Eingabe ist das ausgesprochene Strafausmaß (Beginn und Ende der Strafe), nicht der tatsächliche Vollzug;
der Vollzug ist nicht geregelt. -/
def mehrAlsEinJahr (von bis : Datum) : Bool :=
  Datum.le (jahresanker von) bis

/-- § 9 Abs 2: Ausschlussgrund der Nicht-Vertrauenswürdigkeit. Die Wertung sagt, ob der Ausschlussgrund vorliegt:
`ja` (Z 1 und Z 2 erfüllt), `nein` (Z 1 nicht erfüllt oder die Verurteilung getilgt), `offen` (Z 1 erfüllt, Z 2 offen).
Die Tatsachen sind Pflichtfelder: keine Voreinstellung. -/
def ausschlussgrundAbs2 (vorsaetzlich mehrAlsEinJahr' ungetilgt : Bool) (befuerchtung : Wertung.Wertung) :
    Wertung.Wertung :=
  if vorsaetzlich && mehrAlsEinJahr' && ungetilgt then befuerchtung else Wertung.Wertung.nein

/-- Ausschlussgrund ab dem Inkrafttreten: beginnt die Freiheitsstrafe vor dem 1. Jänner 1999, gibt es kein Ergebnis (`none`, offen);
ab dem Inkrafttreten gilt `ausschlussgrundAbs2`. -/
def ausschlussgrundAbs2Ab (von bis : Datum) (vorsaetzlich ungetilgt : Bool) (befuerchtung : Wertung.Wertung) :
    Option Wertung.Wertung :=
  if Datum.lt von inkrafttreten then none
  else some (ausschlussgrundAbs2 vorsaetzlich (mehrAlsEinJahr von bis) ungetilgt befuerchtung)

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Eine Freiheitsstrafe vom 1. Jänner 2027 bis zum 31. Dezember 2027 ist nicht mehr als einjährig. -/
example : mehrAlsEinJahr ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = false := by decide

/-- Bis zum 1. Jänner 2028 ist sie mehr als einjährig (erste Grenze). -/
example : mehrAlsEinJahr ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = true := by decide

/-- Lesart 29. Februar: vom 29. Februar 2028 bis zum 28. Februar 2029 ist sie nicht mehr als einjährig. -/
example : mehrAlsEinJahr ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = false := by decide

/-- Lesart 29. Februar: bis zum 1. März 2029 ist sie mehr als einjährig. -/
example : mehrAlsEinJahr ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ = true := by decide

/-- Ausschlussgrund: beide Merkmale, nicht getilgt, Befürchtung ja. -/
example : ausschlussgrundAbs2 true true true .ja = .ja := by decide

/-- Ausschlussgrund: Z 1 erfüllt, Befürchtung offen. -/
example : ausschlussgrundAbs2 true true true .offen = .offen := by decide

/-- Ausschlussgrund: Z 1 nicht erfüllt (keine Freiheitsstrafe über einem Jahr), auch wenn die Befürchtung ja wäre: nein. -/
example : ausschlussgrundAbs2 true false true .ja = .nein := by decide

/-- Ausschlussgrund: fahrlässige Tat, auch bei Befürchtung ja: nein (Z 1 verlangt Vorsatz). -/
example : ausschlussgrundAbs2 false true true .ja = .nein := by decide

/-- Ausschlussgrund: getilgt, auch bei Befürchtung ja: nein. -/
example : ausschlussgrundAbs2 true true false .ja = .nein := by decide

/-! ## Sätze -/

/-- Ohne Befürchtung (Z 2 nicht erfüllt) liegt der Ausschlussgrund nie vor (§ 9 Abs 2 „und“). -/
theorem ausschlussgrund_braucht_befuerchtung (v m u : Bool) :
    ausschlussgrundAbs2 v m u .nein = .nein := by
  unfold ausschlussgrundAbs2
  split <;> decide

/-- Ist die Verurteilung getilgt, ergibt die Funktion `nein`, wie auch die Befürchtung ausfällt (§ 9 Abs 2 Z 1 „solange … nicht getilgt“). -/
theorem getilgt_kein_ausschluss (v m : Bool) (b : Wertung.Wertung) :
    ausschlussgrundAbs2 v m false b = .nein := by
  simp [ausschlussgrundAbs2]

/-- Verurteilung mit Beginn vor dem Inkrafttreten: kein Ergebnis (`none`). -/
example : ausschlussgrundAbs2Ab ⟨1998, 12, 1⟩ ⟨1999, 12, 31⟩ true true .ja = none := by decide

/-- Verurteilung ab dem Inkrafttreten, mehr als einjährig, nicht getilgt, Befürchtung ja: `ja`. -/
example : ausschlussgrundAbs2Ab ⟨1999, 1, 1⟩ ⟨2000, 6, 1⟩ true true .ja = some .ja := by decide

end AustrianLawLean.KardioG.Berufsberechtigung
