import AustrianLawLean.Grundlagen.Fristende

/-!
# Geltendmachung der Zeugengebühr: 14 Tage bei sonstigem Verlust (§ 19 Abs 1 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 13. Dezember 2026. § 19 (`NOR12035039`, in Kraft seit 1. 8. 1989),
§ 16 (`NOR12030102`), § 20 Abs 4 (`NOR40214134`), § 67
(`NOR12030153`).

Zitate:
* **§ 19 Abs 1 Satz 1 GebAG:** „Der Zeuge hat den Anspruch auf seine Gebühr binnen 14 Tagen, im Fall des § 16 binnen vier Wochen nach Abschluß seiner
  Vernehmung, oder nachdem er zu Gericht gekommen, aber nicht vernommen worden ist, bei sonstigem Verlust schriftlich oder mündlich bei dem Gericht,
  vor dem die Beweisaufnahme stattgefunden hat oder stattfinden sollte, geltend zu machen.“
* **§ 19 Abs 3 Satz 1 GebAG:** „Auf seine Ansprüche und die allfällige Notwendigkeit des Beweises oder der Bescheinigung ist der Zeuge durch das
  Gericht in der Ladung aufmerksam zu machen.“
* **§ 67 GebAG:** „In die in diesem Bundesgesetz genannten Fristen sind die Tage des Postlaufs nicht einzurechnen, soweit sich dies nicht schon aus
  anderen Vorschriften ergibt.“
* **§ 20 Abs 4 GebAG:** „Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren das AVG und die §§ 89a bis 89i GOG
  anzuwenden.“
* **§ 16 GebAG (Einleitung):** „Beweist der Zeuge, der aus dem Ausland geladen wird, daß ihm höhere als die in den §§ 14 und 15 vorgesehenen Beträge
  erwachsen sind, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GebAG 1975 §19" --gericht Vwgh`: 41 Treffer, gezeigt und gelesen die ersten zehn; beim OGH
(`"GebAG §19"`) 0 Treffer). Alle Aussagen stehen im Wortlaut der Rechtssätze zu **VwGH Ro 2024/16/0023 (22. 5. 2025)**:

* **`ECLI:AT:VWGH:2025:RO2024160023.J06`:** »Der materiell-rechtliche Anspruch auf die Beteiligtengebühr nach § 26 Abs. 1 iVm § 26 Abs. 5 VwGVG hängt
  von der rechtzeitigen Geltendmachung innerhalb der Frist des § 19 Abs. 1 GebAG ab. Es ist zudem gesetzlich ausdrücklich angeordnet, dass der
  Antragsteller den Anspruch auf Gebührenersatz bei Versäumung der Frist verliert. Es handelt sich daher bei der Frist des § 19 Abs. 1 GebAG um eine
  materiell-rechtliche Frist.«
* **`ECLI:AT:VWGH:2025:RO2024160023.J05`:** »Die Bestimmungen über die Wiedereinsetzung in den vorigen Stand des § 71 Abs. 1 AVG sind auf § 19 Abs. 1 GebAG
  nicht anwendbar.«
* **`ECLI:AT:VWGH:2025:RO2024160023.J03`:** »Es handelt sich bei dem Gebührenanspruch der Zeugen nach dem GebAG um einen materiell-rechtlichen Anspruch.«
  (Die Entscheidung betrifft die Gebühr des Beteiligten im Verfahren vor dem Verwaltungsgericht nach § 26 VwGVG, die auf die §§ 3 bis 18 GebAG verweist; das
  Modell wendet den Satz auf den Zeugen des § 19 Abs 1 an, so wie der Rechtssatz selbst von »dem Gebührenanspruch der Zeugen« spricht.)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verschiebung des Fristendes:** § 19 Abs 1 nennt nur „binnen 14 Tagen […] bei sonstigem Verlust“ (`NOR12035039`); § 20 Abs 4 ordnet für das Verfahren
  AVG und GOG an. Ob ein Ende an einem Samstag, Sonntag, Feiertag oder dem 24. Dezember nach Art 5 EuFrÜb oder nach § 33 Abs 2 AVG verschoben wird, sagen
  weder der Wortlaut noch die gelesenen Rechtssätze (die Frist ist nach VwGH Ro 2024/16/0023 materiell-rechtlich, was beide Regeln nicht entscheidet). Das
  Modell rechnet beide Enden und gibt dazwischen `offen` (`ende_regeln_unterscheiden`, `rechtzeitig`).

## Befunde

* **Wer am Freitag, 11. 12. 2026 (zwei Wochen vor Weihnachten), vernommen wird, hat bis Montag, 28. 12. 2026 (`beispiel_weihnachten`):** Der 14. Tag (Freitag, 25. 12.) ist Feiertag;
  nach beiden Verschiebungsregeln rückt das Ende auf den Montag. Wer am Tag danach (Dienstag, 29. 12.) kommt, hat den Anspruch verloren (`rechtzeitig` = `nein`).
* **Die Grenze ist scharf (`frist_grenze_werktag`):** Am letzten Tag ist der Antrag rechtzeitig, am Tag danach nicht mehr (Vernehmung Montag, 7. 12. 2026:
  überreicht am Montag, 21. 12. ja, am Dienstag, 22. 12. nein). Für den Fall des § 16 (aus dem Ausland geladen) verdoppelt sich die Frist auf 28 Tage (`frist_vier_wochen_gebag`, ausgewiesen).
* **Bis zum rechnerischen Ende rechtzeitig, nach dem spätesten Ende nicht (`rechtzeitig_bis_rechnerisch`, `rechtzeitig_nach_spaetestem`):** Bis zum rechnerischen Ende (Vernehmung + 14 bzw. 28 Tage) ist der
  Antrag rechtzeitig, was auch der Kalender sagt; nach dem spätesten möglichen Ende nie.
* **Am 24. Dezember und am Karfreitag kann die Antwort offen sein (`ende_regeln_unterscheiden`, `beispiel_karfreitag`):** Die beiden Lesarten der Verschiebung
  gehen dort auseinander (Karfreitag nach Art 5 EuFrÜb: Issue #832 im Projekt).
* **Die Tage des Postlaufs zählen nicht (§ 67, `postlauf_zaehlt_nicht_gebag`):** Bei der Zusendung per Post entscheidet der Tag der Aufgabe. Wer am 21. 12. aufgibt, ist
  auch dann rechtzeitig, wenn der Brief erst am 23. 12. einlangt (`aufgabe_wahrt_frist`); eine persönliche Überreichung zählt am Tag des Einlangens.
* **Keine Wiedereinsetzung (`rechtzeitig` hat keinen Parameter dafür):** Nach VwGH Ro 2024/16/0023 ist § 71 Abs 1 AVG nicht anwendbar; ein versäumter Tag ist verloren.

**Annahmen:** (0) Das Fristende wird unter Art 5 EuFrÜb und unter § 33 Abs 2 AVG gerechnet; wo die beiden auseinandergehen, ist das Ende `offen` (Lesart). (1) Tage sind ganze Kalendertage; die Frist beginnt mit dem Tag nach der Vernehmung und endet 14 bzw. 28 Tage später (Art 2 bis 4 EuFrÜb; ein Tag
nach „nach Abschluß“ ist Lesart, die Frage ist nicht entschieden). (2) `fall16` = `true` heißt „Im Fall des § 16“ im Sinn von: der Zeuge ist aus dem Ausland geladen und macht die Beträge des § 16
geltend (Pflichtfeld `fall16`). (3) Persönlich überreicht oder mündlich vorgebracht zählt der Antrag am Tag des Einlangens; per Post (Aufgabe an das Gericht) zählen die Tage des
Postlaufs nach § 67 nicht, maßgeblich ist der Tag der Aufgabe. Andere Wege (etwa elektronische Eingaben) und die Frage, welche Zustellung als „Post“ gilt, sind nicht modelliert. (4) Der Kalender (`Fristkalender`) kommt vom Aufrufer.

## Nicht modelliert

* Der Beginn bei „zu Gericht gekommen, aber nicht vernommen“ ist wie die Vernehmung gerechnet (Tag, an dem der Zeuge kommt), die Mitteilung in der Ladung (§ 19 Abs 3)
  und die Beiziehung zur Befundaufnahme durch den Sachverständigen (Satz 2 des Abs 1), die Bescheinigung (Abs 2), die Beteiligtengebühr nach § 26 VwGVG.
* Was geschieht, wenn der Zeuge im Zivilprozess von den Parteien sogleich bezahlt wird (§ 20 Abs 1 letzter Satz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 Abs 1, 67 GebAG (Frist von 14 Tagen bzw. vier Wochen) | `rechtzeitig_bis_rechnerisch`, `rechtzeitig_nach_spaetestem`, `ende_regeln_unterscheiden`, `postlauf_zaehlt_nicht_gebag`

namespace AustrianLawLean.GebAG.Frist

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- **Länge der Frist** in Tagen (§ 19 Abs 1 Satz 1): 14 Tage, im Fall des § 16 vier Wochen (28 Tage). -/
def fristTage (fall16 : Bool) : Nat := if fall16 then 28 else 14

/-- Das rechnerische Ende: der Tag der Vernehmung (oder des Kommens ohne Vernehmung) plus die Fristlänge (Annahme 1). -/
def rechnerischesEnde (vernehmung : Tag) (fall16 : Bool) : Tag := vernehmung + fristTage fall16

/-- **Letzter Tag der Frist** (§ 19 Abs 1 GebAG) im Kalender `k`: das rechnerische Ende unter beiden Verschiebungsregeln (Art 5 EuFrÜb und § 33 Abs 2 AVG,
    Annahme 0); gehen sie auseinander, liegt das Ende offen zwischen dem früheren und dem späteren Tag. -/
def ende (k : Fristkalender) (vernehmung : Tag) (fall16 : Bool) : Ende :=
  let t := rechnerischesEnde vernehmung fall16
  Ende.aus (min (Regel.art5.ende k t).frueh (Regel.avg33.ende k t).frueh)
    (max (Regel.art5.ende k t).spaet (Regel.avg33.ende k t).spaet)

/-- Die Grenzen des Endes: nie vor dem rechnerischen Ende, früh nie nach spät. -/
theorem ende_grenzen (k : Fristkalender) (v : Tag) (f : Bool) :
    rechnerischesEnde v f ≤ (ende k v f).frueh ∧ (ende k v f).frueh ≤ (ende k v f).spaet := by
  have a1 := ende_frueh_nie_frueher Regel.art5 k (rechnerischesEnde v f)
  have a2 := ende_frueh_nie_frueher Regel.avg33 k (rechnerischesEnde v f)
  have b1 := ende_frueh_le_spaet Regel.art5 k (rechnerischesEnde v f)
  have b2 := ende_frueh_le_spaet Regel.avg33 k (rechnerischesEnde v f)
  dsimp only [ende]
  generalize Regel.art5.ende k (rechnerischesEnde v f) = x at a1 b1 ⊢
  generalize Regel.avg33.ende k (rechnerischesEnde v f) = y at a2 b2 ⊢
  unfold Ende.aus
  split
  · next h => exact ⟨Nat.le_min.mpr ⟨a1, a2⟩, Nat.le_refl _⟩
  · next h =>
      exact ⟨Nat.le_min.mpr ⟨a1, a2⟩,
        Nat.le_trans (Nat.min_le_left _ _) (Nat.le_trans b1 (Nat.le_max_left _ _))⟩

/-- Wie der Antrag zum Gericht kommt (§ 19 Abs 1 „schriftlich oder mündlich“; § 67 zum Postlauf). -/
inductive Einbringung where
  /-- Persönlich überreicht oder mündlich vorgebracht: Er langt am Tag der Handlung ein. -/
  | ueberreicht (eingelangt : Tag)
  /-- Per Post: am Tag `aufgegeben` aufgegeben, am Tag `eingelangt` bei Gericht eingelangt. -/
  | post (aufgegeben eingelangt : Tag)
  deriving DecidableEq, Repr

/-- **Der für die Frist maßgebliche Tag** (§ 67): bei der Post der Tag der Aufgabe (die Tage des Postlaufs zählen nicht), sonst der Tag des Einlangens.
    Eine Aufgabe nach dem Einlangen ist unmöglich und ergibt `none`. -/
def massgeblicherTag : Einbringung → Option Tag
  | .ueberreicht e => some e
  | .post a e => if a ≤ e then some a else none

/-- **Rechtzeitig?** (§ 19 Abs 1 mit § 67) `ja` bis zum frühesten möglichen letzten Tag, `nein` nach dem spätesten, dazwischen `offen`; `none` bei unmöglicher
    Eingabe. Es gibt keinen Parameter für eine Wiedereinsetzung (VwGH Ro 2024/16/0023: § 71 Abs 1 AVG nicht anwendbar). -/
def rechtzeitig (k : Fristkalender) (vernehmung : Tag) (fall16 : Bool) (einbringung : Einbringung) : Option Wertung :=
  (massgeblicherTag einbringung).map (ende k vernehmung fall16).rechtzeitig

/-- Die Frist des Falls des § 16 ist die längere: vier Wochen statt 14 Tage. -/
theorem frist_vier_wochen_gebag : fristTage false = 14 ∧ fristTage true = 28 := by decide

/-- **Bis zum rechnerischen Ende immer rechtzeitig:** Fällt der maßgebliche Tag (§ 67) spätestens auf das rechnerische Ende, ist der Antrag rechtzeitig, was auch
    der Kalender und die Lesarten der Verschiebung sagen (eine Verschiebung macht die Frist nur länger). -/
theorem rechtzeitig_bis_rechnerisch (k : Fristkalender) (v : Tag) (f : Bool) (x : Einbringung) (e : Tag) (hx : massgeblicherTag x = some e)
    (h : e ≤ rechnerischesEnde v f) : rechtzeitig k v f x = some .ja := by
  have g := ende_grenzen k v f
  unfold rechtzeitig
  rw [hx]
  generalize ende k v f = y at g ⊢
  cases y with
  | am t =>
    simp only [Ende.frueh] at g
    have h2 : e ≤ t := Nat.le_trans h g.1
    simp [Ende.rechtzeitig, Wertung.ofBool, h2]
  | offen a b =>
    simp only [Ende.frueh] at g
    have h2 : e ≤ a := Nat.le_trans h g.1
    simp [Ende.rechtzeitig, h2]

/-- **Nach dem spätesten Ende nie rechtzeitig:** Fällt der maßgebliche Tag nach den spätesten möglichen letzten Tag, ist die Frist versäumt (`nein`). -/
theorem rechtzeitig_nach_spaetestem (k : Fristkalender) (v : Tag) (f : Bool) (x : Einbringung) (e : Tag) (hx : massgeblicherTag x = some e)
    (h : (ende k v f).spaet < e) : rechtzeitig k v f x = some .nein := by
  have g := ende_grenzen k v f
  unfold rechtzeitig
  rw [hx]
  generalize ende k v f = y at h g ⊢
  cases y with
  | am t =>
    simp only [Ende.spaet] at h
    have h2 : ¬ e ≤ t := Nat.not_le.mpr h
    simp [Ende.rechtzeitig, Wertung.ofBool, h2]
  | offen a b =>
    simp only [Ende.spaet, Ende.frueh] at h g
    have h1 : ¬ e ≤ a := Nat.not_le.mpr (Nat.lt_of_le_of_lt g.2 h)
    simp [Ende.rechtzeitig, h1, h]

/-- **Postlauf (§ 67):** Ein am Tag `a` aufgegebener und später eingelangter Antrag wird wie ein am Tag `a` überreichter behandelt. -/
theorem postlauf_zaehlt_nicht_gebag (k : Fristkalender) (v : Tag) (f : Bool) (a e : Tag) (h : a ≤ e) :
    rechtzeitig k v f (.post a e) = rechtzeitig k v f (.ueberreicht a) := by
  simp [rechtzeitig, massgeblicherTag, h]

/-- Eine Aufgabe nach dem Einlangen gibt es nicht: kein Ergebnis. -/
theorem aufgabe_nach_einlangen (k : Fristkalender) (v : Tag) (f : Bool) (a e : Tag) (h : e < a) : rechtzeitig k v f (.post a e) = none := by
  simp [rechtzeitig, massgeblicherTag, Nat.not_le.mpr h]

/-- Der Beispielkalender: 2026 und 2027 mit offener Notifikation des Karfreitags. -/
abbrev kal : Fristkalender := kalender2026

/-- **„Im Fall des § 16“** (§ 19 Abs 1): Ein aus dem Ausland geladener Zeuge, der die höheren Beträge des § 16 verlangt, hat vier Wochen. Verlangt er sie
    nicht, lässt der Wortlaut offen, ob die vier Wochen trotzdem gelten: nach den 14 Tagen bis zum Ende der vier Wochen `offen`. -/
def rechtzeitigNach (k : Fristkalender) (vernehmung : Tag) (ausAusland verlangt16 : Bool) (einbringung : Einbringung) : Option Wertung :=
  if !ausAusland then rechtzeitig k vernehmung false einbringung
  else if verlangt16 then rechtzeitig k vernehmung true einbringung
  else do
    let kurz ← rechtzeitig k vernehmung false einbringung
    let lang ← rechtzeitig k vernehmung true einbringung
    pure (Wertung.oder kurz (Wertung.und lang .offen))

/-- Vernehmung am 7. 12. 2026, Antrag am 29. 12. überreicht: aus dem Inland zu spät, aus dem Ausland mit § 16 rechtzeitig, ohne § 16 offen. -/
theorem rechtzeitigNach_beispiel :
    rechtzeitigNach kal (tagNr 2026 12 7) false false (.ueberreicht (tagNr 2026 12 29)) = some .nein ∧
    rechtzeitigNach kal (tagNr 2026 12 7) true true (.ueberreicht (tagNr 2026 12 29)) = some .ja ∧
    rechtzeitigNach kal (tagNr 2026 12 7) true false (.ueberreicht (tagNr 2026 12 29)) = some .offen ∧
    rechtzeitigNach kal (tagNr 2026 12 7) true false (.ueberreicht (tagNr 2027 1 5)) = some .nein := by
  decide

/-- **Grenze am Werktag:** Vernehmung am Montag, 7. 12. 2026: letzter Tag Montag, 21. 12. 2026; am 22. 12. überreicht zu spät. -/
theorem frist_grenze_werktag :
    ende kal (tagNr 2026 12 7) false = .am (tagNr 2026 12 21) ∧
    rechtzeitig kal (tagNr 2026 12 7) false (.ueberreicht (tagNr 2026 12 21)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) false (.ueberreicht (tagNr 2026 12 22)) = some .nein := by
  decide

/-- **Aufgabe wahrt die Frist (§ 67):** Vernehmung am 7. 12. 2026, Antrag am 21. 12. zur Post, am 23. 12. eingelangt: rechtzeitig; am 22. 12. aufgegeben zu spät. -/
theorem aufgabe_wahrt_frist :
    rechtzeitig kal (tagNr 2026 12 7) false (.post (tagNr 2026 12 21) (tagNr 2026 12 23)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) false (.post (tagNr 2026 12 22) (tagNr 2026 12 23)) = some .nein := by
  decide

/-- **Weihnachten 2026:** Vernehmung am Freitag, 11. 12. 2026: Der 14. Tag, Freitag, 25. 12. (Feiertag), rückt über Samstag (Stephanstag, 26. 12.) und Sonntag auf Montag, 28. 12. 2026. Am 28. 12. rechtzeitig, am 29. 12. nicht mehr. -/
theorem beispiel_weihnachten :
    ende kal (tagNr 2026 12 11) false = .am (tagNr 2026 12 28) ∧
    rechtzeitig kal (tagNr 2026 12 11) false (.ueberreicht (tagNr 2026 12 28)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 12 11) false (.ueberreicht (tagNr 2026 12 29)) = some .nein := by
  decide

/-- **Fall des § 16 (aus dem Ausland geladen):** Vernehmung am Montag, 7. 12. 2026: vier Wochen später, Montag, 4. 1. 2027; am 5. 1. zu spät. -/
theorem beispiel_ausland :
    ende kal (tagNr 2026 12 7) true = .am (tagNr 2027 1 4) ∧
    rechtzeitig kal (tagNr 2026 12 7) true (.ueberreicht (tagNr 2027 1 4)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 12 7) true (.ueberreicht (tagNr 2027 1 5)) = some .nein := by
  decide

/-- **Karfreitag 2026 (3. April):** Vernehmung am Freitag, 20. 3. 2026: Der 14. Tag ist der Karfreitag. Bei offener Notifikation ist das Ende offen (3. April oder Dienstag, 7. April);
    am 3. April rechtzeitig, am 4. 4. bis 7. 4. offen, am 8. 4. versäumt. -/
theorem beispiel_karfreitag :
    ende kal (tagNr 2026 3 20) false = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    rechtzeitig kal (tagNr 2026 3 20) false (.ueberreicht (tagNr 2026 4 3)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 3 20) false (.ueberreicht (tagNr 2026 4 4)) = some .offen ∧
    rechtzeitig kal (tagNr 2026 3 20) false (.ueberreicht (tagNr 2026 4 7)) = some .offen ∧
    rechtzeitig kal (tagNr 2026 3 20) false (.ueberreicht (tagNr 2026 4 8)) = some .nein := by
  decide

/-- **Der Unterschied der Regeln:** Vernehmung am Donnerstag, 10. 12. 2026: Der 14. Tag ist der 24. Dezember. Nach Art 5 EuFrÜb bleibt das Ende dort, nach
    § 33 Abs 2 AVG rückt es auf Montag, 28. 12. 2026; das Modell lässt die Tage dazwischen offen. -/
theorem ende_regeln_unterscheiden :
    Regel.art5.ende kal (rechnerischesEnde (tagNr 2026 12 10) false) = .am (tagNr 2026 12 24) ∧
    Regel.avg33.ende kal (rechnerischesEnde (tagNr 2026 12 10) false) = .am (tagNr 2026 12 28) ∧
    ende kal (tagNr 2026 12 10) false = .offen (tagNr 2026 12 24) (tagNr 2026 12 28) ∧
    rechtzeitig kal (tagNr 2026 12 10) false (.ueberreicht (tagNr 2026 12 28)) = some .offen := by
  decide

end AustrianLawLean.GebAG.Frist
