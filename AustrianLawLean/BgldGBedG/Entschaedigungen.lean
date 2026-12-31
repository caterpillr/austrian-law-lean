import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Kilometergeld und Vergütung der Disziplinarkommission (§ 3 Abs 8, § 18a Abs 3)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). Fassung (RIS, Abruf 31. Dezember 2026):
* § 18a (`LBG40028126`, in Kraft mit dem auf die Kundmachung folgenden Tag, nach dem RIS-Index ab 24. Mai 2025, LGBl. Nr. 35/2025). Vor
  dieser Fassung gab es nach dem RIS keinen Vorgänger dieser Vorschrift.
* § 3 Abs 8 (Fassung LGBl. Nr. 44/2026, rückwirkend ab 1. Juli 2025 nach § 47 Abs 14). Die frühere Fassung ist nicht gelesen.

## Geltungsbeginn

`verguetungCent` gilt ab 24. Mai 2025; davor `none`. Der Text nennt 46 Euro (`stundenBetragCent`); nach Abs 4 ändert sich der Betrag mit
dem Gehalt der Gehaltsstufe 2, Dienstklasse V, bzw. dem Referenzbetrag nach § 4 Abs 4 LBBG 2001, „erstmals mit 1. Jänner 2011“. Ein
kundgemachter angepasster Betrag für 2026 oder 2027 wurde nicht gefunden (RIS, Bezügeanpassungsgesetz 2026, LGBl. Nr. 50/2026: nennt
§ 18a nicht); der Aufrufer gibt den angepassten Stundensatz ein (`stundensatzCent`), sonst ist das Ergebnis `none`.

Personenkreis: Der I. Teil des Gesetzes (mit §§ 3 und 18a) gilt nicht für die Beamtinnen und Beamten der Freistädte Eisenstadt und Rust
(§ 1 Abs 2). Das Modell setzt das als Annahme voraus.
Das Kilometergeld gilt im Modell ab 1. Juli 2025; für früher liegende Fahrten `none`.
Der Text des LGBl. Nr. 88/2026 (kundgemacht 21. Dezember 2026) ist nicht gelesen.

## Lesarten

* **Angefangene Stunde (§ 18a Abs 3):** „für jede angefangene Stunde der Sitzung oder Verhandlung“ zählt eine begonnene Stunde voll. Die
  Vor- und Nachbereitung ist nicht eingerechnet, weil der Text die Vergütung an die Sitzung oder Verhandlung knüpft (Lesart).
* **Fahrkilometer (§ 3 Abs 8):** Gezählt werden ganze Kilometer; die Reisegebühren nach § 18a Abs 2 (Kilometergeld für die Fahrt zur
  Sitzung) richten sich nach den Bestimmungen für Landesbeamte und sind hier nicht gerechnet.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Die Vergütung ist für jede begonnene Stunde voll** (`bgld_verguetung_angefangene_stunde`): 61 Minuten Sitzung zahlen zwei Stunden.

## Nicht modelliert

* § 3 Abs 1 bis 7: Verweise auf andere Landesgesetze (LBBG 2001, Bgld. GemBG 2014, LBDG 1997), Leistungsfeststellung, Pensionskasse und
  Trauungsentschädigung; eigene Regeln, keine Rechenregel dieser Datei.
* § 18a Abs 1, 2 und 5: Anspruch, Reisegebühren nach den Landesbeamtenregeln, Kostentragung durch das Land.
* § 18a Abs 4: Die Anpassung wird nicht berechnet; der angepasste Stundensatz ist eine Eingabe.
-/
-- Modultabelle: § 3 Abs 8 und § 18a Abs 3 GBedG Bgld (Kilometergeld, Vergütung Disziplinarkommission) | `bgld_verguetung_angefangene_stunde`, `bgld_kilometergeld_beispiel`

namespace AustrianLawLean.BgldGBedG.Entschaedigungen

open AustrianLawLean.Grundlagen (Datum)

/-- Betrag je angefangene Stunde nach § 18a Abs 3: 46 Euro, in Cent.
@key 10000095/p18a@LBG40028126/abs3
@nicht-modelliert 10000095/p18a@LBG40028126/abs1: Anspruch der Mitglieder des beamteten Ruhestandes; die Rechnung setzt die Teilnahme voraus.
@nicht-modelliert 10000095/p18a@LBG40028126/abs2: Reisegebühren nach den Landesbeamtenregeln; nicht gerechnet.
@nicht-modelliert 10000095/p18a@LBG40028126/abs4: Anpassung des Betrags mit dem Gehalt; nicht berechnet, der angepasste Satz ist Eingabe.
@nicht-modelliert 10000095/p18a@LBG40028126/abs5: Aufwand trägt das Land; keine Rechenregel.
@nicht-modelliert 10000095/p18a@LBG40028126/t1: Überschrift und Kopf der Vorschrift, ohne Rechenregel. -/
def stundenBetragCent : Nat := 4600

/-- Vergütung in Cent für eine Sitzung mit `sitzungsMinuten` Minuten am Tag `stichtag`: jede begonnene Stunde voll (Kopf, Lesarten).
`stundensatzCent` ist der nach Abs 4 angepasste Betrag je Stunde (Tatsache; `none`, wenn er nicht bekannt ist). `none` vor dem
24. Mai 2025 und ohne bekannten Satz.
@key 10000095/p18a@LBG40028126/abs3 -/
def verguetungCent (stichtag : Datum) (stundensatzCent : Option Nat) (sitzungsMinuten : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2025, 5, 24⟩ then none
  else stundensatzCent.map (fun satz => satz * ((sitzungsMinuten + 59) / 60))

/-- Kilometergeld in Cent: 0,50 Euro je Fahrkilometer für Personen- und Kombinationskraftwagen, 0,25 Euro für Motorfahrräder und Motorräder.
Gilt ab 1. Juli 2025 (rückwirkende Fassung); vorher `none`.
@key 10000095/p3@LBG40029389/abs8
@nicht-modelliert 10000095/p3@LBG40029389/abs1: Verweis auf die Gehaltsgesetze des Landes; keine Rechenregel dieser Datei.
@nicht-modelliert 10000095/p3@LBG40029389/abs2: Leistungsfeststellung ist nicht anzuwenden; keine Rechenregel.
@nicht-modelliert 10000095/p3@LBG40029389/abs3: Pensionskassenzusage nach § 35a LBBG 2001; Regel für den Dienstgeber, keine Zahl.
@nicht-modelliert 10000095/p3@LBG40029389/abs4: Trauungsentschädigung; eigener Gebührenanspruch, nicht gerechnet.
@nicht-modelliert 10000095/p3@LBG40029389/abs5: Verweis auf § 33 Abs 4 Bgld. GemBG 2014; keine Rechenregel dieser Datei.
@nicht-modelliert 10000095/p3@LBG40029389/abs6: § 33a LBBG 2001 findet keine Anwendung; keine Rechenregel.
@nicht-modelliert 10000095/p3@LBG40029389/abs7: Verweise auf LBBG 2001 und LBDG 1997; keine Rechenregel dieser Datei. -/
def kilometergeldCent (stichtag : Datum) (pkwKm motorKm : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2025, 7, 1⟩ then none
  else some (50 * pkwKm + 25 * motorKm)

/-- Beispiel: Sitzung von 61 Minuten zum Betrag des Textes (46 Euro) zahlt zwei begonnene Stunden, 9.200 Cent; ohne bekannten
angepassten Satz und vor dem 24. Mai 2025 `none`.
@key 10000095/p18a@LBG40028126/abs3 -/
theorem bgld_verguetung_beispiel :
    verguetungCent ⟨2025, 5, 24⟩ (some stundenBetragCent) 61 = some 9200 ∧
      verguetungCent ⟨2025, 5, 24⟩ (some stundenBetragCent) 0 = some 0 ∧
      verguetungCent ⟨2025, 5, 23⟩ (some stundenBetragCent) 61 = none ∧ verguetungCent ⟨2026, 1, 1⟩ none 61 = none := by
  decide

/-- Eine begonnene Stunde zählt voll: 60 n + 1 Minuten zahlen n + 1 Stunden, zu jedem bekannten Satz.
@key 10000095/p18a@LBG40028126/abs3 -/
theorem bgld_verguetung_angefangene_stunde (satz n : Nat) :
    verguetungCent ⟨2026, 1, 1⟩ (some satz) (60 * n + 1) = some (satz * (n + 1)) := by
  have h : (60 * n + 1 + 59) / 60 = n + 1 := by omega
  have hd : Datum.lt ⟨2026, 1, 1⟩ ⟨2025, 5, 24⟩ = false := by decide
  simp [verguetungCent, hd, h]

/-- Beispiel Kilometergeld: 100 Pkw-Kilometer und 10 Motorradkilometer am 1. Juli 2025 ergeben 5.250 Cent; vor dem 1. Juli 2025 `none`.
@key 10000095/p3@LBG40029389/abs8 -/
theorem bgld_kilometergeld_beispiel :
    kilometergeldCent ⟨2025, 7, 1⟩ 100 10 = some 5250 ∧ kilometergeldCent ⟨2025, 6, 30⟩ 100 10 = none := by
  decide

end AustrianLawLean.BgldGBedG.Entschaedigungen
