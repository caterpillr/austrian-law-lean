import AustrianLawLean.Grundlagen.Fristende

/-!
# Geltendmachung der Zeugengebühr: 14 Tage bei sonstigem Verlust (§ 19 Abs 1 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 13. Dezember 2026. § 19 (`NOR12035039`, in Kraft seit 1. 8. 1989),
§ 16 (`NOR12030102`), § 20 Abs 4 (`NOR40214134`).

Zitate:
* **§ 19 Abs 1 Satz 1 GebAG:** „Der Zeuge hat den Anspruch auf seine Gebühr binnen 14 Tagen, im Fall des § 16 binnen vier Wochen nach Abschluß seiner
  Vernehmung, oder nachdem er zu Gericht gekommen, aber nicht vernommen worden ist, bei sonstigem Verlust schriftlich oder mündlich bei dem Gericht,
  vor dem die Beweisaufnahme stattgefunden hat oder stattfinden sollte, geltend zu machen.“
* **§ 19 Abs 3 Satz 1 GebAG:** „Auf seine Ansprüche und die allfällige Notwendigkeit des Beweises oder der Bescheinigung ist der Zeuge durch das
  Gericht in der Ladung aufmerksam zu machen.“
* **§ 20 Abs 4 GebAG:** „Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren das AVG und die §§ 89a bis 89i GOG
  anzuwenden.“
* **§ 16 GebAG (Einleitung):** „Beweist der Zeuge, der aus dem Ausland geladen wird, daß ihm höhere als die in den §§ 14 und 15 vorgesehenen Beträge
  erwachsen sind, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GebAG 1975 §19" --gericht Vwgh`: 41 Treffer, gezeigt und gelesen die ersten zehn; beim OGH
(`"GebAG §19"`) 0 Treffer). Alle Aussagen stehen im Wortlaut der Rechtssätze zu **VwGH Ro 2024/16/0023 (22. 5. 2025)**:

* **`ECLI:AT:VWGH:2025:RO2024160023.J06`:** „Der materiell-rechtliche Anspruch auf die Beteiligtengebühr nach § 26 Abs. 1 iVm § 26 Abs. 5 VwGVG hängt
  von der rechtzeitigen Geltendmachung innerhalb der Frist des § 19 Abs. 1 GebAG ab. Es ist zudem gesetzlich ausdrücklich angeordnet, dass der
  Antragsteller den Anspruch auf Gebührenersatz bei Versäumung der Frist verliert. Es handelt sich daher bei der Frist des § 19 Abs. 1 GebAG um eine
  materiell-rechtliche Frist.“
* **`ECLI:AT:VWGH:2025:RO2024160023.J05`:** „Die Bestimmungen über die Wiedereinsetzung in den vorigen Stand des § 71 Abs. 1 AVG sind auf § 19 Abs. 1 GebAG
  nicht anwendbar.“
* **`ECLI:AT:VWGH:2025:RO2024160023.J03`:** „Es handelt sich bei dem Gebührenanspruch der Zeugen nach dem GebAG um einen materiell-rechtlichen Anspruch.“
  (Die Entscheidung betrifft die Gebühr des Beteiligten im Verfahren vor dem Verwaltungsgericht nach § 26 VwGVG, die auf die §§ 3 bis 18 GebAG verweist; das
  Modell wendet den Satz auf den Zeugen des § 19 Abs 1 an, so wie der Rechtssatz selbst von „dem Gebührenanspruch der Zeugen“ spricht.)

## Spannungen

### Die 14 Tage des § 19 Abs 1 GebAG: Verschiebung auf einen Werktag nach Art 5 EuFrÜb oder nicht?
**Art:** Gerichte

**Wortlaut:** § 19 Abs 1 GebAG: „binnen 14 Tagen […] nach Abschluß seiner Vernehmung […] bei sonstigem Verlust“ (`NOR12035039`); § 20 Abs 4: „Soweit in diesem
Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren das AVG und die §§ 89a bis 89i GOG anzuwenden.“ (`NOR40214134`).

**Rechtsprechung:** VwGH Ro 2024/16/0023 (22. 5. 2025): „Es handelt sich daher bei der Frist des § 19 Abs. 1 GebAG um eine materiell-rechtliche Frist.“
und: „Die Bestimmungen über die Wiedereinsetzung in den vorigen Stand des § 71 Abs. 1 AVG sind auf § 19 Abs. 1 GebAG nicht anwendbar.“ Zur Frage, ob ein Fristende
an einem Samstag, Sonntag oder Feiertag verschoben wird, steht in den gelesenen Rechtssätzen nichts.

**Modell:** Das Modell rechnet das Ende nach `Grundlagen.Fristende.Regel.art5` (Fristen des Zivil- und Verwaltungsrechts, Art 5 des Europäischen Übereinkommens
über die Berechnung von Fristen); die Regel des § 33 Abs 2 AVG gilt für verfahrensrechtliche Fristen und wird hier nicht gewählt (Lesart: die Frist ist
materiell-rechtlich). Der Unterschied zeigt sich am 24. Dezember (`ende_regeln_unterscheiden`).

## Befunde

* **Wer am Freitag, 11. 12. 2026 (zwei Wochen vor Weihnachten), vernommen wird, hat bis Montag, 28. 12. 2026 (`beispiel_weihnachten`):** Der 14. Tag (Freitag, 25. 12.) ist Feiertag;
  nach `Regel.art5` rückt das Ende auf den Montag. Wer am Tag danach (Dienstag, 29. 12.) kommt, hat den Anspruch verloren (`rechtzeitig` = `nein`).
* **Die Grenze ist scharf (`frist_grenze_werktag`):** Am letzten Tag ist der Antrag rechtzeitig, am Tag danach nicht mehr (Vernehmung Montag, 7. 12. 2026:
  Montag, 21. 12. ja, Dienstag, 22. 12. nein). Für den Fall des § 16 (aus dem Ausland geladen) verdoppelt sich die Frist auf 28 Tage (`frist_vier_wochen`).
* **Nie früher als rechnerisch, nie später als nötig (`rechtzeitig_bis_rechnerisch`, `rechtzeitig_nach_spaetestem`):** Bis zum rechnerischen Ende (Vernehmung + 14 bzw. 28 Tage) ist der
  Antrag rechtzeitig, was auch der Kalender sagt; nach dem spätesten möglichen Ende nie.
* **Eine Wertung bleibt offen (`beispiel_karfreitag`):** Ob der Karfreitag nach Art 5 EuFrÜb noch als wie ein Feiertag behandelter Tag gilt (Issue #832 im Projekt),
  ist nicht entschieden; fällt das Ende auf einen Karfreitag, ist die Rechtzeitigkeit am Samstag bis zum Dienstag nach Ostern offen.
* **Keine Wiedereinsetzung (`rechtzeitig` hat keinen Parameter dafür):** Nach VwGH Ro 2024/16/0023 ist § 71 Abs 1 AVG nicht anwendbar; ein versäumter Tag ist verloren.

**Annahmen:** (1) Tage sind ganze Kalendertage; die Frist beginnt mit dem Tag nach der Vernehmung und endet 14 bzw. 28 Tage später (Art 2 bis 4 EuFrÜb; ein Tag
nach „nach Abschluß“ ist Lesart, die Frage ist nicht entschieden). (2) „Im Fall des § 16“ heißt: der Zeuge ist aus dem Ausland geladen und macht die Beträge des § 16
geltend (Pflichtfeld `fall16`). (3) Der Antrag zählt, wenn er am Tag bei Gericht einlangt (schriftlich oder mündlich); Postlauf (§ 33 Abs 3 AVG) ist nicht modelliert,
weil die Frist materiell-rechtlich ist. (4) Der Kalender (`Fristkalender`) kommt vom Aufrufer.

## Nicht modelliert

* Der Beginn bei „zu Gericht gekommen, aber nicht vernommen“ ist wie die Vernehmung gerechnet (Tag, an dem der Zeuge kommt), die Mitteilung in der Ladung (§ 19 Abs 3)
  und die Beiziehung zur Befundaufnahme durch den Sachverständigen (Satz 2 des Abs 1), die Bescheinigung (Abs 2), die Beteiligtengebühr nach § 26 VwGVG.
* Was geschieht, wenn der Zeuge im Zivilprozess von den Parteien sogleich bezahlt wird (§ 20 Abs 1 letzter Satz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GebAG.Frist

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- **Länge der Frist** in Tagen (§ 19 Abs 1 Satz 1): 14 Tage, im Fall des § 16 vier Wochen (28 Tage). -/
def fristTage (fall16 : Bool) : Nat := if fall16 then 28 else 14

/-- Das rechnerische Ende: der Tag der Vernehmung (oder des Kommens ohne Vernehmung) plus die Fristlänge (Annahme 1). -/
def rechnerischesEnde (vernehmung : Tag) (fall16 : Bool) : Tag := vernehmung + fristTage fall16

/-- **Letzter Tag der Frist** nach `Regel.art5` im Kalender `k` (Lesart, siehe „Spannungen“): rechnerisches Ende, bei einem freien Tag auf den nächsten Werktag verschoben;
    offen, solange die Wertung zum Karfreitag offen ist. -/
def ende (k : Fristkalender) (vernehmung : Tag) (fall16 : Bool) : Ende :=
  Regel.art5.ende k (rechnerischesEnde vernehmung fall16)

/-- **Rechtzeitig?** `ja` bis zum frühesten möglichen letzten Tag, `nein` nach dem spätesten, dazwischen `offen`. Es gibt keinen Parameter für eine Wiedereinsetzung
    (VwGH Ro 2024/16/0023: § 71 Abs 1 AVG nicht anwendbar). -/
def rechtzeitig (k : Fristkalender) (vernehmung : Tag) (fall16 : Bool) (eingelangt : Tag) : Wertung :=
  (ende k vernehmung fall16).rechtzeitig eingelangt

/-- Die Frist des Falls des § 16 ist die längere: vier Wochen statt 14 Tage. -/
theorem frist_vier_wochen : fristTage false = 14 ∧ fristTage true = 28 := by decide

/-- **Bis zum rechnerischen Ende immer rechtzeitig:** Ein Antrag, der spätestens am rechnerischen Ende einlangt, ist rechtzeitig, was auch der Kalender und die Wertung
    zum Karfreitag sagen (die Verschiebung macht die Frist nur länger). -/
theorem rechtzeitig_bis_rechnerisch (k : Fristkalender) (v : Tag) (f : Bool) (e : Tag) (h : e ≤ rechnerischesEnde v f) :
    rechtzeitig k v f e = .ja := by
  have h1 := ende_frueh_nie_frueher Regel.art5 k (rechnerischesEnde v f)
  unfold rechtzeitig ende
  generalize Regel.art5.ende k (rechnerischesEnde v f) = x at h1 ⊢
  cases x with
  | am t =>
    simp only [Ende.frueh] at h1
    have h2 : e ≤ t := Nat.le_trans h h1
    simp [Ende.rechtzeitig, Wertung.ofBool, h2]
  | offen a b =>
    simp only [Ende.frueh] at h1
    have h2 : e ≤ a := Nat.le_trans h h1
    simp [Ende.rechtzeitig, h2]

/-- **Nach dem spätesten Ende nie rechtzeitig:** Langt der Antrag nach dem spätesten möglichen letzten Tag ein, ist die Frist versäumt (`nein`); es gibt keine Rückkehr. -/
theorem rechtzeitig_nach_spaetestem (k : Fristkalender) (v : Tag) (f : Bool) (e : Tag) (h : (ende k v f).spaet < e) :
    rechtzeitig k v f e = .nein := by
  have h0 := ende_frueh_le_spaet Regel.art5 k (rechnerischesEnde v f)
  unfold rechtzeitig ende at *
  generalize Regel.art5.ende k (rechnerischesEnde v f) = x at h h0 ⊢
  cases x with
  | am t =>
    simp only [Ende.spaet] at h
    have h2 : ¬ e ≤ t := Nat.not_le.mpr h
    simp [Ende.rechtzeitig, Wertung.ofBool, h2]
  | offen a b =>
    simp only [Ende.spaet, Ende.frueh] at h h0
    have h1 : ¬ e ≤ a := Nat.not_le.mpr (Nat.lt_of_le_of_lt h0 h)
    simp [Ende.rechtzeitig, h1, h]

/-- **Länger ist nie kürzer:** Wer im Fall des § 16 geladen ist, hat nie ein früheres Fristende als ein Zeuge nach der 14-Tage-Regel. -/
theorem ende_fall16_nie_frueher (k : Fristkalender) (v : Tag) :
    (ende k v false).frueh ≤ (ende k v true).frueh ∧ (ende k v false).spaet ≤ (ende k v true).spaet := by
  unfold ende rechnerischesEnde fristTage
  exact ende_mono Regel.art5 k _ _ (by simp)

/-- Der Beispielkalender: 2026 und 2027 mit offener Notifikation des Karfreitags. -/
abbrev kal : Fristkalender := kalender2026

/-- **Grenze am Werktag:** Vernehmung am Montag, 7. 12. 2026: letzter Tag Montag, 21. 12. 2026; am 22. 12. zu spät. -/
theorem frist_grenze_werktag :
    ende kal (tagNr 2026 12 7) false = .am (tagNr 2026 12 21) ∧
    rechtzeitig kal (tagNr 2026 12 7) false (tagNr 2026 12 21) = .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) false (tagNr 2026 12 22) = .nein := by
  decide

/-- **Weihnachten 2026:** Vernehmung am Freitag, 11. 12. 2026: Der 14. Tag, Freitag, 25. 12. (Feiertag), rückt über Samstag (Stephanstag, 26. 12.) und Sonntag auf Montag, 28. 12. 2026. Am 28. 12. rechtzeitig, am 29. 12. nicht mehr. -/
theorem beispiel_weihnachten :
    ende kal (tagNr 2026 12 11) false = .am (tagNr 2026 12 28) ∧
    rechtzeitig kal (tagNr 2026 12 11) false (tagNr 2026 12 28) = .ja ∧
    rechtzeitig kal (tagNr 2026 12 11) false (tagNr 2026 12 29) = .nein := by
  decide

/-- **Fall des § 16 (aus dem Ausland geladen):** Vernehmung am Montag, 7. 12. 2026: vier Wochen später, Montag, 4. 1. 2027; am 5. 1. zu spät. -/
theorem beispiel_ausland :
    ende kal (tagNr 2026 12 7) true = .am (tagNr 2027 1 4) ∧
    rechtzeitig kal (tagNr 2026 12 7) true (tagNr 2027 1 4) = .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) true (tagNr 2027 1 5) = .nein := by
  decide

/-- **Karfreitag 2026 (3. April):** Vernehmung am Freitag, 20. 3. 2026: Der 14. Tag ist der Karfreitag. Bei offener Notifikation ist das Ende offen (3. April oder Dienstag, 7. April);
    am 3. April rechtzeitig, am 4. 4. bis 7. 4. offen, am 8. 4. versäumt. -/
theorem beispiel_karfreitag :
    ende kal (tagNr 2026 3 20) false = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    rechtzeitig kal (tagNr 2026 3 20) false (tagNr 2026 4 3) = .ja ∧
    rechtzeitig kal (tagNr 2026 3 20) false (tagNr 2026 4 4) = .offen ∧
    rechtzeitig kal (tagNr 2026 3 20) false (tagNr 2026 4 7) = .offen ∧
    rechtzeitig kal (tagNr 2026 3 20) false (tagNr 2026 4 8) = .nein := by
  decide

/-- **Der Unterschied der Regeln:** Vernehmung am Donnerstag, 10. 12. 2026: Der 14. Tag ist der 24. Dezember. Nach `Regel.art5` bleibt das Ende dort, nach der Regel des
    § 33 Abs 2 AVG (hier nicht gewählt) rückt es auf Montag, 28. 12. 2026. -/
theorem ende_regeln_unterscheiden :
    Regel.art5.ende kal (rechnerischesEnde (tagNr 2026 12 10) false) = .am (tagNr 2026 12 24) ∧
    Regel.avg33.ende kal (rechnerischesEnde (tagNr 2026 12 10) false) = .am (tagNr 2026 12 28) := by
  decide

end AustrianLawLean.GebAG.Frist
