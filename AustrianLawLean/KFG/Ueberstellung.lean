import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Überstellungsfahrten und grüne Kennzeichen (§ 46, § 49 Abs 1 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 46 (`NOR40251904`), § 49 (`NOR40277030`). Die Kosten rechnet `KFG.Zulassungskosten`.

* **Seit wann:** Die Regeln über Unterlagen, Gutachten und die Einfuhr gelten seit 6. November 2023 (§ 135 Abs 43 Z 3). Für frühere Anträge gibt das Modell kein Ergebnis.
* **Wozu:** ein nicht zugelassenes Fahrzeug an einen anderen Ort bringen, höchstens drei Wochen lang. Das geht auch für Privatpersonen.
* **Wo:** bei der Zulassungsstelle am Ort des Aufenthalts.
* **Aus dem Ausland nach Österreich** gibt es das Überstellungskennzeichen nur für Betriebe mit einem Zertifikat der Zollbehörde. Wer privat ein Auto im Ausland kauft, bekommt es dafür nicht.
* **Kaution:** Wer die Tafeln binnen eines Jahres zurückgibt, bekommt die Sicherstellung zurück.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §46` beim VwGH, OGH und VfGH, nur Rechtssätze): 3 Treffer beim VwGH, sonst keine.

* **VwGH 2004/11/0183, 27. 9. 2007** (`ECLI:AT:VWGH:2007:2004110183.X01`): § 46 versteht unter Überstellen »keine Beförderung von Kraftfahrzeugen, sondern ein Verwenden derselben«, also das Fahren auf eigener Achse.

## Zweifel

* **Nicht eingetragene Fahrzeuge (§ 46 Abs 1a):** Nach Satz 1 ist die Bewilligung „nur zulässig“, wenn das Fahrzeug eingetragen ist. Satz 2 lässt ohne Eintragung ein Gutachten genügen. Das Modell folgt Satz 2. Die Regierungsvorlage (1954 der Beilagen, XXVII. GP, zu Z 24) sagt das auch: »Ein solches Gutachten kann auch eine fehlende Eintragung in die Genehmigungsdatenbank oder in die Zulassungsevidenz ersetzen.«
* **Neufahrzeug:** Das Gesetz verlangt immer den Kaufvertrag. Was als „Neufahrzeug“ gilt, sagt § 46 nicht; die Angabe ist eine Eingabe.
* **Tag der Rückgabe:** Ob sich das Jahr für die Kaution verlängert, wenn es an einem freien Tag endet, ist nicht geregelt. Das Modell verlängert nicht. Geben Sie die Tafeln früher zurück.

## Nicht modelliert

* @nicht-modelliert 10011384/p46/abs2/satz2: Die Behörde bestimmt das Kennzeichen.
* @nicht-modelliert 10011384/p46/abs2/satz3: Es darf nur auf Überstellungsfahrten geführt werden.
* @nicht-modelliert 10011384/p46/abs2/satz5: Verweis auf die Regeln über Abmeldung und Aufhebung.
* @nicht-modelliert 10011384/p46/abs3/satz1: Übergroße oder zu schwere Fahrzeuge brauchen eine Bewilligung des Landeshauptmanns.
* @nicht-modelliert 10011384/p46/abs3/satz2: Sie gilt nur für bestimmte Strecken.
* @nicht-modelliert 10011384/p46/abs3/satz3: Anhörung der Straßenverwaltungen.
* @nicht-modelliert 10011384/p46/abs3/satz4: Verfahren wie bei der eingeschränkten Zulassung.
* @nicht-modelliert 10011384/p46/abs4/satz1: Überstellungsfahrtschein.
* @nicht-modelliert 10011384/p46/abs4/satz2: Für ihn gelten die Regeln über den Zulassungsschein.
* @nicht-modelliert 10011384/p46/abs5: Nach Ablauf sind Tafeln und Schein abzuliefern.
* @nicht-modelliert 10011384/p46/abs6/satz1: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p46/abs6/satz2: Heeresfahrzeuge.
* Einfuhr mit einem ausländischen Kennzeichen (§ 82).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 46, 49 Abs 1 KFG: Überstellungskennzeichen, nötige Unterlagen, Dauer, Einfuhr aus dem Ausland, Kaution | `einfuhr_nur_mit_zollzertifikat`, `ueberstellung_hoechstens_drei_wochen`, `ueberstellung_unterlagen`

namespace AustrianLawLean.KFG.Ueberstellung

open AustrianLawLean.Grundlagen (Datum)

/-- Von wo nach wo das Fahrzeug gebracht wird. -/
inductive Strecke where
  | imInland
  | insAusland
  | ausDemAusland
  deriving DecidableEq, Repr

/-- Das Fahrzeug. -/
structure Fahrzeug where
  neufahrzeug : Bool
  /-- Eingetragen in der Genehmigungsdatenbank oder in der Zulassungsevidenz. -/
  eingetragen : Bool
  /-- Derzeit zugelassen. -/
  zugelassen : Bool
  /-- Für das Fahrzeug ist ein Wechselkennzeichen zugewiesen. -/
  wechselkennzeichen : Bool
  /-- Kennzeichentafeln verloren oder gestohlen. -/
  tafelnVerloren : Bool
  /-- Das letzte Pickerl-Gutachten ist nicht mehr gültig; bei einem Fahrzeug aus dem Ausland: Eine technische Überprüfung ist schon fällig geworden. -/
  pruefungAbgelaufen : Bool
  deriving DecidableEq, Repr

/-- Unterlagen für den Antrag. -/
inductive Unterlage where
  /-- Zertifizierung der Zollbehörde als zugelassener Wirtschaftsbeteiligter. -/
  | zollzertifikat
  /-- Kaufvertrag mit Marke, Type, Fahrgestellnummer und Verkäufer. -/
  | kaufvertrag
  /-- Positives Gutachten nach § 57a; bei der Einfuhr eine gleichwertige Prüfbescheinigung. -/
  | pruefgutachten
  /-- Diebstahls- oder Verlustanzeige bei der Polizei. -/
  | verlustanzeige
  | versicherungsbestaetigung
  deriving DecidableEq, Repr

/-- § 46 Abs 1: Für welche Fahrzeuge es die Bewilligung gibt: nicht zugelassene, solche mit verlorenen Tafeln und solche mit Wechselkennzeichen.
    * @key 10011384/p46/abs1 -/
def moeglich (f : Fahrzeug) : Bool := !f.zugelassen || f.tafelnVerloren || f.wechselkennzeichen

/-- § 46 Abs 1a Satz 1 bis 3, Abs 1b Satz 2: Ist ein Nachweis über den technischen Zustand nötig? Bei Neufahrzeugen nie.
    * @key 10011384/p46/abs1a/satz1
    * @key 10011384/p46/abs1a/satz2
    * @key 10011384/p46/abs1a/satz3
    * @key 10011384/p46/abs1b/satz2 -/
def gutachtenNoetig (s : Strecke) (f : Fahrzeug) : Bool :=
  !f.neufahrzeug && match s with
    | .ausDemAusland => f.pruefungAbgelaufen
    | _ => !f.eingetragen || (!f.zugelassen && f.pruefungAbgelaufen)

/-- § 46 Abs 1a, 1b und 2: Alle Unterlagen für den Antrag.
    * @key 10011384/p46/abs1a/satz4
    * @key 10011384/p46/abs1a/satz5
    * @key 10011384/p46/abs1b/satz1
    * @key 10011384/p46/abs2/satz1 -/
def unterlagen (s : Strecke) (f : Fahrzeug) : List Unterlage :=
  (if s = .ausDemAusland then [.zollzertifikat] else []) ++
  (if f.neufahrzeug && s != .ausDemAusland then [.kaufvertrag] else []) ++
  (if gutachtenNoetig s f then [.pruefgutachten] else []) ++
  (if f.tafelnVerloren && s != .ausDemAusland then [.verlustanzeige] else []) ++
  (if !f.zugelassen || f.wechselkennzeichen then [.versicherungsbestaetigung] else [])

/-- § 46 Abs 1 bis 2: Ist die Bewilligung zu erteilen? `noetig`: Der Antragsteller macht glaubhaft, dass er das Fahrzeug an einen anderen Ort bringen muss oder die Tafeln verloren hat. `none`: Antrag vor dem 6. November 2023, damals galten andere Regeln. -/
def bewilligen (s : Strecke) (f : Fahrzeug) (noetig : Bool) (vorgelegt : List Unterlage) (antrag : Datum) : Option Bool :=
  if Datum.lt antrag ⟨2023, 11, 6⟩ then none else some (moeglich f && noetig && (unterlagen s f).all vorgelegt.contains)

/-- § 46 Abs 2 Satz 4: Für wie viele Tage die Bewilligung gilt: so lange wie beantragt, höchstens drei Wochen.
    * @key 10011384/p46/abs2/satz4 -/
def dauerTage (beantragt : Nat) : Nat := min beantragt 21

/-- § 49 Abs 1 Satz 5 und 6: Gibt es die Sicherstellung zurück? Ja, wenn die Tafel binnen eines Jahres nach der Ausgabe zurück ist, bei der Stelle, die sie ausgegeben hat.
    * @key 10011384/p49/abs1/satz5
    * @key 10011384/p49/abs1/satz6 -/
def kautionZurueck (ausgegeben zurueck : Datum) (gleicheStelle : Bool) : Grundlagen.Wertung.Wertung :=
  if !gleicheStelle then .nein else Fristenhemmung.mitHemmung ausgegeben (ausgegeben.plusJahre 1) zurueck (if Datum.le zurueck (ausgegeben.plusJahre 1) then .ja else .nein)

/-! ### Sätze -/

/-- Ein gebrauchtes, abgemeldetes Auto mit gültigem Gutachten, das in der Datenbank steht. -/
def gebrauchtwagen : Fahrzeug := ⟨false, true, false, false, false, false⟩

/-- **Einfuhr:** Ohne Zertifikat der Zollbehörde gibt es für die Fahrt aus dem Ausland nach Österreich keine Bewilligung, egal um welches Fahrzeug es geht. -/
theorem einfuhr_nur_mit_zollzertifikat (f : Fahrzeug) (n : Bool) (v : List Unterlage) (d : Datum) (h : bewilligen .ausDemAusland f n v d = some true) : v.contains .zollzertifikat = true := by
  unfold bewilligen at h
  split at h
  · cases h
  replace h := Option.some.inj h
  simp only [ unterlagen, Bool.and_eq_true, reduceIte, List.all_append, List.all_cons] at h
  exact h.2.1.1.1.1.1

/-- **Unterlagen:** Ein abgemeldeter Gebrauchtwagen braucht nur die Versicherungsbestätigung. Ist das Pickerl abgelaufen oder das Auto nicht in der Datenbank, kommt ein Gutachten dazu, beim Neuwagen der Kaufvertrag. -/
theorem ueberstellung_unterlagen :
    unterlagen .imInland gebrauchtwagen = [.versicherungsbestaetigung] ∧ unterlagen .insAusland { gebrauchtwagen with pruefungAbgelaufen := true } = [.pruefgutachten, .versicherungsbestaetigung] ∧
    unterlagen .imInland { gebrauchtwagen with eingetragen := false } = [.pruefgutachten, .versicherungsbestaetigung] ∧
    unterlagen .imInland { gebrauchtwagen with neufahrzeug := true, eingetragen := false } = [.kaufvertrag, .versicherungsbestaetigung] ∧
    unterlagen .ausDemAusland gebrauchtwagen = [.zollzertifikat, .versicherungsbestaetigung] ∧
    unterlagen .ausDemAusland { gebrauchtwagen with neufahrzeug := true, pruefungAbgelaufen := true } = [.zollzertifikat, .versicherungsbestaetigung] ∧
    unterlagen .ausDemAusland { gebrauchtwagen with pruefungAbgelaufen := true, tafelnVerloren := true } = [.zollzertifikat, .pruefgutachten, .versicherungsbestaetigung] := by decide

/-- **Gestohlene Tafeln:** Bei einem zugelassenen Auto genügt die Anzeige bei der Polizei, auch bei abgelaufenem Pickerl. Eine neue Versicherungsbestätigung braucht nur das Wechselkennzeichen. -/
theorem ueberstellung_gestohlene_tafeln :
    unterlagen .imInland ⟨false, true, true, false, true, true⟩ = [.verlustanzeige] ∧ bewilligen .imInland ⟨false, true, true, false, true, true⟩ true [.verlustanzeige] ⟨2027, 3, 1⟩ = some true ∧
    unterlagen .imInland ⟨false, true, true, true, false, false⟩ = [.versicherungsbestaetigung] := by decide

/-- **Bewilligung:** nur mit allen Unterlagen und einem glaubhaften Grund. Ein zugelassenes Auto mit seinen Tafeln braucht und bekommt keine. -/
theorem ueberstellung_bewilligung :
    bewilligen .imInland gebrauchtwagen true [.versicherungsbestaetigung] ⟨2023, 11, 6⟩ = some true ∧ bewilligen .imInland gebrauchtwagen true [.versicherungsbestaetigung] ⟨2023, 11, 5⟩ = none ∧
    bewilligen .imInland gebrauchtwagen true [] ⟨2027, 3, 1⟩ = some false ∧ bewilligen .imInland gebrauchtwagen false [.versicherungsbestaetigung] ⟨2027, 3, 1⟩ = some false ∧
    bewilligen .imInland ⟨false, true, true, false, false, false⟩ true [.versicherungsbestaetigung] ⟨2027, 3, 1⟩ = some false ∧ bewilligen .imInland ⟨false, true, true, true, false, false⟩ true [.versicherungsbestaetigung] ⟨2027, 3, 1⟩ = some true := by decide

/-- **Höchstens drei Wochen**, auch wenn mehr beantragt ist. -/
theorem ueberstellung_hoechstens_drei_wochen (n : Nat) : dauerTage n ≤ 21 ∧ (n ≤ 21 → dauerTage n = n) := by unfold dauerTage; omega

/-- **Kaution:** Tafeln vom 15. April 2027 müssen bis 15. April 2028 zurück sein, und zwar dort, wo es sie gab. -/
theorem kaution_ein_jahr :
    kautionZurueck ⟨2027, 4, 15⟩ ⟨2028, 4, 15⟩ true = .ja ∧ kautionZurueck ⟨2027, 4, 15⟩ ⟨2028, 4, 16⟩ true = .nein ∧ kautionZurueck ⟨2027, 4, 15⟩ ⟨2027, 4, 20⟩ false = .nein ∧ kautionZurueck ⟨2019, 4, 15⟩ ⟨2020, 5, 4⟩ true = .offen ∧ kautionZurueck ⟨2019, 3, 13⟩ ⟨2020, 3, 14⟩ true = .nein := by decide +kernel

end AustrianLawLean.KFG.Ueberstellung
