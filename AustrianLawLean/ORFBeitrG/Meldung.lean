import AustrianLawLean.Grundlagen.Meldefrist

/-!
# ORF-Beitrag: Meldung im privaten Bereich (§ 9 Abs 1 und 5 ORF-Beitrags-Gesetz 2024)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. ORF-Beitrags-Gesetz 2024 § 9 (`NOR40271878`). Gesetzesnummer `20012352`.

Zitate:
* **§ 9 Abs 1 ORFBeitrG** (`NOR40271878`): „Der Beginn der Beitragspflicht (Anmeldung) und das Ende der Beitragspflicht
  (Abmeldung) sowie eine Änderung der persönlichen Daten nach Abs. 2 sind vom Beitragsschuldner dem mit der Einbringung der
  Beiträge betrauten Rechtsträger (§ 10 Abs. 1) in der von diesem festgelegten Form zu melden. Die Meldung durch einen
  Gesamtschuldner im Sinne des § 3 Abs. 2 befreit alle übrigen Beitragsschuldner von der Meldepflicht.“
* **§ 9 Abs 5 Satz 1 ORFBeitrG** (`NOR40271878`): „Die An- und Abmeldung bzw. eine Änderung der persönlichen Daten nach Abs. 2
  hat im privaten Bereich unverzüglich zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "ORF-Beitrags-Gesetz 2024 §9" --gericht Vwgh` (0 Treffer in den Rechtssätzen).

## Befunde

* **Befund:** Meldet ein anderer Gesamtschuldner derselben Adresse, entfällt die eigene Meldepflicht (`orf_meldung_beispiele`).

## Nicht modelliert

* Die betriebliche Meldung (`ORFBeitrG.Verfahren`), die Höhe und die Befreiung.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p9/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p9/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p9/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p9/abs5/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p9/abs5/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p9/abs6: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 1, 5 ORF-Beitrags-Gesetz 2024 | `orf_meldung_beispiele`

namespace AustrianLawLean.ORFBeitrG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 9 Abs 1 und 5: Frist der An-, Abmeldung oder Änderung im privaten Bereich; `none`, wenn ein anderer Gesamtschuldner
    derselben Adresse gemeldet hat.
    @key p9/abs1, p9/abs5/satz1 -/
def meldeFrist (andererGesamtschuldnerGemeldet : Bool) : Option Meldefrist :=
  if andererGesamtschuldnerGemeldet then none else some .unverzueglich

theorem orf_meldung_beispiele : meldeFrist false = some .unverzueglich ∧ meldeFrist true = none := by decide

end AustrianLawLean.ORFBeitrG.Meldung
