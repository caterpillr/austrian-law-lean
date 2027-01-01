import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Stellenbesetzungsgesetz (K-StBesG): Geltungsbereich, Besitzstand, Vertragsschablonen und Befristung (§§ 1 bis 3)

Quelle: RIS, Landesrecht Kärnten, K-StBesG, Gesetzesnummer `20000316`, Stand 1. Jänner 2027 (Abruf 31. Dezember 2026).
Dokumentnummern: § 1 `LKT40020669` (seit 1. 12. 2025; davor `LKT40012235`, 1. 5. 2018 bis 30. 11. 2025), § 2 `LKT40012236`
(1. 5. 2018), § 3 `LKT40012237` (1. 5. 2018), § 4 `LKT40012238` (1. 5. 2018).
Die frühere Fassung von § 1 (`LKT40012235`) gleicht der geltenden in Abs 1 bis 3; **Abs 4 (Besitzstand) steht erst seit 1. 12. 2025
(LGBl. Nr. 65/2025) im Gesetz.**

Fassung: § 1 (`LKT40020669`), § 2 (`LKT40012236`), § 3 (`LKT40012237`), § 4 (`LKT40012238`). Gesetzesnummer `20000316`.

Die Gesetzesbegriffe „Leitungsorgan“, „Rechnungshofkontrolle“ und „Gebietskörperschaft“ sind Tatsachen-Eingaben; die Beträge
(Gesamtjahresbezug, Obergrenze nach dem K-BG 1997, LGBl. Nr. 130/1997) sind hier nicht modelliert und daher Eingaben.

@nicht-modelliert 20000316/p1@LKT40020669/abs2: Unternehmungen weiterer Stufen (Art. 127 Abs. 3 B-VG): je Stufe gesondert; Eingabe je Stufe.
@nicht-modelliert 20000316/p1@LKT40020669/abs4/s1: Schlussteil zu Besitzstand: Berechnung der Differenz und der Zulagen (Beträge; nicht gerechnet).
@nicht-modelliert 20000316/p2@LKT40012236/abs2: Inhalt der Vertragsschablonen (alle zulässigen Elemente); Verordnung der Landesregierung, nicht als Rechenregel.
@nicht-modelliert 20000316/p2@LKT40012236/abs3/satz2: Abstufung innerhalb der Höchstgrenze nach Mitarbeiterzahl und Umsatz; Wertung.
@nicht-modelliert 20000316/p2@LKT40012236/abs3/satz3: Erfolgsabhängige Leistungen orientieren sich an Zielen und an wirtschaftlicher Betriebsführung; Wertung.
@nicht-modelliert 20000316/p2@LKT40012236/abs3/satz4: Variable Bezüge bei sonstigen Rechtsträgern: Prozentsatz, nach Kriterien des Organs festzulegen.
@nicht-modelliert 20000316/p2@LKT40012236/abs5: Pensionsregelung nach § 14 K-BG 1997; Beträge des K-BG.
@nicht-modelliert 20000316/p3@LKT40012237/abs2: Schriftliche Ausfertigung und Schriftformklausel; Vertragspflicht ohne Rechenregel.
@nicht-modelliert 20000316/p4@LKT40012238/abs2: Anwendung auf Verlängerungen; im Parameter `abschluss` (Abschluss oder Verlängerung).
@nicht-modelliert 20000316/p4@LKT40012238/abs3: Erlassung von Verordnungen vor Inkrafttreten.
@nicht-modelliert 20000316/p2@LKT40012236/abs1: Auftrag an die Landesregierung, Vertragsschablonen zu verordnen.
@nicht-modelliert 20000316/p2@LKT40012236/abs3/satz1: Gesamtjahresbezug samt Mehrarbeit und Überstunden; Inhalt der Schablone.
@nicht-modelliert 20000316/p3@LKT40012237/abs1: Verträge haben den Schablonen zu entsprechen; ein Vertragsvergleich ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. 5. 2018 (§ 4 Abs 1: dritter der Kundmachung folgender Monatserster; Tag laut RIS) und auch für Verlängerungen
früher geschlossener Verträge (§ 4 Abs 2). `geltung`, `befristungZulaessig` und `hoechstbezugGewahrt` nehmen den Tag des Abschlusses oder
der Verlängerung; davor `offen`. § 1 Abs 4 nimmt den Tag des Personalübereinkommens und antwortet vor dem 1. 12. 2025 `offen`.

## Rechtsprechung

Die Suche nach dem Titel des Kärntner Stellenbesetzungsgesetzes (Vwgh, Lvwg, Vfgh; RIS, Stand 31. 12. 2026) ergab keinen Rechtssatz. Eine Suche in den Entscheidungstexten der Justiz
am 1. 1. 2027 ergab keinen Treffer.

## Befunde

* Das Verschlechterungsverbot des § 1 Abs 4 gibt es erst seit 1. 12. 2025. Es gilt nur für zugewiesene Bedienstete und in den beiden
  genannten Fällen; sonst sagt der Text nichts, und das Ergebnis ist `offen` und nicht „nein“ (`besitzstandGreift`).
* Beim Höchstbezug zählen Gesamtjahresbezug und erfolgsabhängige Leistungen zusammen (`hoechstbezugGewahrt`). Für Anstalten und Fonds
  (§ 1 Abs 1 Z 2) gilt er immer, für die anderen Rechtsträger nur ohne überwiegenden Wettbewerb oder bei überwiegender Budgetfinanzierung.
* Die Befristung nach § 2 Abs 4 ist eine Vorgabe an die Vertragsschablone. Die gesetzliche Frist hat Vorrang vor der
  Fünf-Jahres-Grenze (`befristungZulaessig`).
* Der Vergleich der Beteiligungen („größer ist als die Summe der Beteiligungen anderer“) ist streng: Gleichstand erfüllt ihn nicht.

## Modell

Fristen in Monaten (Besitzstand, Befristung), Geld in Cent, Beteiligungen in einer gemeinsamen beliebigen Einheit.
-/

-- Modultabelle: §§ 1 bis 4 K-StBesG | `hoechstbezug_monoton`, `befristung_ohne_gesetz_le`

namespace AustrianLawLean.KrntStBesG.Vertraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 4 Abs 1 und 2: Abschluss oder Verlängerung seit Inkrafttreten am 1. 5. 2018.
@key 20000316/p4@LKT40012238/abs1 -/
def seitInkrafttreten (abschluss : Datum) : Bool :=
  Datum.le ⟨2018, 5, 1⟩ abschluss

/-- § 1 Abs 1 Z 1: Unternehmung mit eigener Rechtspersönlichkeit unter der Kontrolle des Rechnungshofes, bei der die Beteiligung
von Land, Kärntner Gemeinden oder Land gemeinsam mit Gemeinden größer ist als die Summe der Beteiligungen anderer
Gebietskörperschaften. `landUndGemeinden` und `andere` in derselben Einheit (z. B. Cent Nennkapital). Gleichstand genügt nicht.
@key 20000316/p1@LKT40020669/abs1/z1 -/
def z1Beteiligung (rhKontrolle : Bool) (landUndGemeinden andere : Nat) : Bool :=
  rhKontrolle && decide (andere < landUndGemeinden)

/-- § 1 Abs 1 Z 3: wie Z 1, aber die Beteiligung durch vom Kärntner Landesgesetzgeber eingerichtete Anstalten oder Fonds,
allein oder gemeinsam mit Land oder Gemeinden, gegenüber der Summe der Beteiligungen anderer Rechtsträger. `anstaltenUndFonds` ist
deren eigene Beteiligung, `landUndGemeinden` die mit ihnen zusammengerechnete (0, wenn allein). Ohne Beteiligung einer Anstalt oder
eines Fonds gilt Z 3 nicht.
@key 20000316/p1@LKT40020669/abs1/z3 -/
def z3Beteiligung (rhKontrolle : Bool) (anstaltenUndFonds landUndGemeinden andere : Nat) : Bool :=
  rhKontrolle && decide (0 < anstaltenUndFonds) && decide (andere < anstaltenUndFonds + landUndGemeinden)

/-- Rechtsträger nach § 1 Abs 1: Z 1 (Unternehmung von Land und Gemeinden), Z 2 (durch den Kärntner Landesgesetzgeber eingerichtete
Anstalt oder Fonds mit eigener Rechtspersönlichkeit; Tatsache) oder Z 3. `offen` vor dem 1. 5. 2018.
@key 20000316/p1@LKT40020669/abs1
@key 20000316/p1@LKT40020669/abs1/z2 -/
def geltung (abschluss : Datum) (z1 z2 z3 : Bool) : Wertung :=
  if !seitInkrafttreten abschluss then offen
  else if z1 || z2 || z3 then ja else nein

/-- **Beispiel:** Eine Anstalt nach Z 2 ist erfasst, auch ohne Beteiligungsmehrheit; am 30. 4. 2018 ist es offen. -/
theorem krntstbesg_beispiel_geltung :
    geltung ⟨2026, 3, 2⟩ false true false = ja ∧ geltung ⟨2026, 3, 2⟩ false false false = nein ∧
      geltung ⟨2018, 4, 30⟩ false true false = offen ∧ geltung ⟨2018, 5, 1⟩ true false false = ja := by
  decide

/-- **Beispiel:** Land und Gemeinden halten 60 Einheiten, die übrigen 40: Z 1 gilt; bei 50 gegen 50 nicht. -/
theorem beispiel_z1_grenze :
    z1Beteiligung true 60 40 = true ∧ z1Beteiligung true 50 50 = false := by
  decide

/-- **Beispiel:** Ohne Rechnungshofkontrolle gilt keine der beiden Ziffern, auch bei großem Vorsprung. Mit ihr gilt Z 3 bei 90 gegen 10. -/
theorem beispiel_rh_kontrolle :
    z1Beteiligung false 90 10 = false ∧ z3Beteiligung true 90 0 10 = true ∧ z3Beteiligung true 0 90 10 = false := by
  decide

/-- Besitzstand (§ 1 Abs 4, seit 1. 12. 2025): Bei der Zuweisung eines Bediensteten des Landes Kärnten oder einer Kärntner Gemeinde
(`zugewiesen`, Abs 3) darf die besoldungs- oder entgeltrechtliche Stellung nicht verschlechtert werden, wenn (Z 1) das Gehalt
mindestens zwölf Monate gebührt hat oder, bei einer Modellstelle, die Verwendung dort mindestens fünf Jahre (60 Monate) ausgeübt
wurde, oder (Z 2) in den letzten fünf Jahren Tätigkeiten mit Zulagen ausgeübt wurden. Sonst sagt der Text nichts: `offen`, nie
„nein“. Ob bei einer Modellstelle auch zwölf Monate Gehalt genügen, ist offen. `uebereinkommen` ist der Tag des Personalübereinkommens.
@key 20000316/p1@LKT40020669/abs4/satz1
@key 20000316/p1@LKT40020669/abs4/z1
@key 20000316/p1@LKT40020669/abs4/z2 -/
def besitzstandGreift (uebereinkommen : Datum) (zugewiesen : Bool) (gehaltMonate : Nat) (modellstelle : Bool)
    (modellMonate : Nat) (zulagenLetzteFuenfJahre : Bool) : Wertung :=
  if !Datum.le ⟨2025, 12, 1⟩ uebereinkommen || !zugewiesen then offen
  else if zulagenLetzteFuenfJahre || (if modellstelle then decide (60 ≤ modellMonate) else decide (12 ≤ gehaltMonate)) then ja
  else offen

/-- **Beispiel:** Elf Monate Gehalt ohne Modellstelle und Zulagen: offen; zwölf genügen, ebenso 60 Monate in einer Modellstelle
(59 nicht, auch wenn das Gehalt schon zwölf Monate gebührt). Am 30. 11. 2025 gab es das Verbot noch nicht. -/
theorem beispiel_besitzstand :
    besitzstandGreift ⟨2026, 3, 2⟩ true 11 false 0 false = offen ∧ besitzstandGreift ⟨2026, 3, 2⟩ true 12 false 0 false = ja ∧
      besitzstandGreift ⟨2026, 3, 2⟩ true 0 true 60 false = ja ∧ besitzstandGreift ⟨2026, 3, 2⟩ true 0 true 59 false = offen ∧
      besitzstandGreift ⟨2026, 3, 2⟩ true 24 true 59 false = offen ∧
      besitzstandGreift ⟨2025, 11, 30⟩ true 24 false 0 false = offen ∧ besitzstandGreift ⟨2025, 12, 1⟩ true 24 false 0 false = ja := by
  decide

/-- Befristung (§ 2 Abs 4): Die Vertragsschablone hat die Befristung vorzusehen. Ist in einem Gesetz für die Betrauung eine Frist
vorgesehen (`gesetzlich = some f`, Monate; als feste Frist verstanden, eine bloße Höchstfrist ist nicht gemeint), ist diese Frist zu
vereinbaren; sonst höchstens 60 Monate. `offen` vor dem 1. 5. 2018.
@key 20000316/p2@LKT40012236/abs4 -/
def befristungZulaessig (abschluss : Datum) (gesetzlich : Option Nat) (vertragsfristMonate : Nat) : Wertung :=
  if !seitInkrafttreten abschluss then offen
  else match gesetzlich with
    | some f => if vertragsfristMonate = f then ja else nein
    | none => if vertragsfristMonate ≤ 60 then ja else nein

/-- Ohne gesetzliche Frist ist keine zulässige Befristung länger als 60 Monate. -/
theorem befristung_ohne_gesetz_le (d : Datum) (n : Nat) (h : befristungZulaessig d none n = ja) : n ≤ 60 := by
  unfold befristungZulaessig at h
  cases hd : seitInkrafttreten d <;> simp [hd] at h
  exact h

/-- **Beispiel:** Ohne gesetzliche Frist sind 60 Monate zulässig, 61 nicht. Mit gesetzlicher Frist von 36 Monaten ist genau diese zu
vereinbaren. -/
theorem krntstbesg_beispiel_befristung :
    befristungZulaessig ⟨2026, 3, 2⟩ none 60 = ja ∧ befristungZulaessig ⟨2026, 3, 2⟩ none 61 = nein ∧
      befristungZulaessig ⟨2026, 3, 2⟩ (some 36) 36 = ja ∧ befristungZulaessig ⟨2026, 3, 2⟩ (some 36) 24 = nein ∧
      befristungZulaessig ⟨2018, 4, 30⟩ none 24 = offen := by
  decide

/-- Ob der Höchstbezug des K-BG 1997 für den Rechtsträger gilt (§ 2 Abs 3 Satz 2): immer für Anstalten und Fonds nach § 1 Abs 1 Z 2
(`z2`); für die anderen nur, wenn sie nicht überwiegend im Wettbewerb stehen (`imWettbewerb = nein`) oder überwiegend aus Budgetmitteln
finanziert werden (`ausBudget = ja`).
@key 20000316/p2@LKT40012236/abs3/satz2 -/
def hoechstbezugGilt (z2 : Bool) (imWettbewerb ausBudget : Wertung) : Wertung :=
  if z2 then ja else Wertung.oder (Wertung.nicht imWettbewerb) ausBudget

/-- § 2 Abs 3 Satz 2: Gesamtjahresbezug und erfolgsabhängige Leistungen dürfen **insgesamt** den höchsten Gesamtjahresbezug nach dem
K-BG 1997 nicht übersteigen (`grenzeCent`, Eingabe). `ja` heißt: Diese gesetzliche Grenze steht nicht entgegen; die Schablone kann
innerhalb von ihr niedriger abstufen. Dieselbe Obergrenze gilt nach § 1 Abs 3 Satz 2 für die Summe aller finanziellen Zuwendungen an
zugewiesene Bedienstete (`gilt = ja`, `bezugCent` = diese Summe, `erfolgCent = 0`); für sie geht aber das
Verschlechterungsverbot des § 1 Abs 4 vor, siehe `hoechstbezugZugewiesen`.
@key 20000316/p1@LKT40020669/abs3
@key 20000316/p2@LKT40012236/abs3/satz2 -/
def hoechstbezugGewahrt (abschluss : Datum) (gilt : Wertung) (bezugCent erfolgCent : Nat) (grenzeCent : Option Nat) : Wertung :=
  if !seitInkrafttreten abschluss then offen
  else match gilt, grenzeCent with
    | nein, _ => ja
    | ja, some g => if bezugCent + erfolgCent ≤ g then ja else nein
    | offen, some g => if bezugCent + erfolgCent ≤ g then ja else offen
    | _, none => offen

/-- Wie `hoechstbezugGewahrt` für zugewiesene Bedienstete, mit dem Vorbehalt des § 1 Abs 4: Greift der Besitzstand
(`besitzstand`, siehe `besitzstandGreift`) oder ist er offen und wäre die Grenze überschritten, bleibt es `offen`, weil der Text dann
die Verschlechterung verbietet. Vor dem 1. Dezember 2025 gab es das Verbot nicht. -/
def hoechstbezugZugewiesen (abschluss : Datum) (besitzstand : Wertung) (summeCent : Nat) (grenzeCent : Option Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt abschluss ⟨2025, 12, 1⟩ then hoechstbezugGewahrt abschluss ja summeCent 0 grenzeCent
  else match hoechstbezugGewahrt abschluss ja summeCent 0 grenzeCent, besitzstand with
  | nein, nein => nein
  | nein, _ => offen
  | w, _ => w

/-- **Beispiel:** 130 000 über einer Grenze von 120 000: mit Besitzstand offen, ohne ihn nein. -/
theorem beispiel_hoechstbezug_besitzstand :
    hoechstbezugZugewiesen ⟨2026, 3, 2⟩ ja 130000 (some 120000) = offen ∧
      hoechstbezugZugewiesen ⟨2026, 3, 2⟩ nein 130000 (some 120000) = nein ∧
      hoechstbezugZugewiesen ⟨2024, 3, 1⟩ offen 130000 (some 120000) = nein := by decide

/-- Wer mit höheren Leistungen innerhalb der Grenze bleibt, bleibt es auch mit niedrigeren. -/
theorem hoechstbezug_monoton (d : Datum) (w : Wertung) (a b a' b' g : Nat) (ha : a' ≤ a) (hb : b' ≤ b)
    (h : hoechstbezugGewahrt d w a b (some g) = ja) : hoechstbezugGewahrt d w a' b' (some g) = ja := by
  unfold hoechstbezugGewahrt at h ⊢
  cases hd : seitInkrafttreten d <;> simp [hd] at h ⊢
  have hle : a + b ≤ g → a' + b' ≤ g := by omega
  cases w <;> simp at h ⊢ <;> exact hle h

/-- **Beispiel:** Der Bezug allein liegt unter der Grenze, mit den Erfolgsleistungen darüber: nicht gewahrt. Im Wettbewerb und nicht aus
Budgetmitteln gilt die Grenze nicht. -/
theorem beispiel_hoechstbezug :
    hoechstbezugGewahrt ⟨2026, 3, 2⟩ (hoechstbezugGilt true ja nein) 100000 30000 (some 120000) = nein ∧
      hoechstbezugGewahrt ⟨2026, 3, 2⟩ (hoechstbezugGilt true ja nein) 100000 20000 (some 120000) = ja ∧
      hoechstbezugGewahrt ⟨2026, 3, 2⟩ (hoechstbezugGilt false ja nein) 130000 0 (some 120000) = ja ∧
      hoechstbezugGewahrt ⟨2026, 3, 2⟩ (hoechstbezugGilt false offen nein) 130000 0 (some 120000) = offen ∧
      hoechstbezugGewahrt ⟨2018, 4, 30⟩ ja 1 0 (some 120000) = offen := by
  decide

end AustrianLawLean.KrntStBesG.Vertraege
