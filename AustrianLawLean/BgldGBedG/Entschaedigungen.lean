import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Kilometergeld und Vergütung der Disziplinarkommission (§ 3 Abs 8, § 18a Abs 3)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). Fassung (RIS, Abruf 31. Dezember 2026):
* § 18a (`LBG40028126`, in Kraft mit dem auf die Kundmachung folgenden Tag, nach dem RIS-Index ab 24. Mai 2025, LGBl. Nr. 35/2025). Vor
  dieser Fassung gab es nach dem RIS keinen Vorgänger dieser Vorschrift.
* § 3 Abs 8 (Fassung LGBl. Nr. 44/2026, rückwirkend ab 1. Juli 2025 nach § 47 Abs 14). Die frühere Fassung ist nicht gelesen.

## Geltungsbeginn

Die Vergütung nach § 18a Abs 3 antwortet im Modell nie mit einem gesicherten Betrag (`verguetungAm` ist `none`): Nach Abs 4 ändert sich der Betrag mit dem Gehalt der Gehaltsstufe 2,
Dienstklasse V; ob der Betrag im Text der Fassung 2025 noch gilt, ist nicht nachgeprüft. `verguetungCent` rechnet den Betrag des Textes.
Das Kilometergeld gilt im Modell ab 1. Juli 2025; für früher liegende Fahrten `none`.
Der LGBl. Nr. 88/2026 (Änderung des LBBG 2001, des LBedG 2020 und des GemBG 2014, kundgemacht 21. Dezember 2026) ist im
Titel nicht genannt; sein Text ist nicht gelesen. Er kann den Referenzbetrag des § 18a Abs 4 berühren, daher bleibt das Modell ab 2026 bei `none`.

## Lesarten

* **Angefangene Stunde (§ 18a Abs 3):** „für jede angefangene Stunde der Sitzung oder Verhandlung“ zählt eine begonnene Stunde voll. Die
  Vor- und Nachbereitung ist nicht eingerechnet, weil der Text die Vergütung an die Sitzung oder Verhandlung knüpft (Lesart).
* **Fahrkilometer (§ 3 Abs 8):** Gezählt werden ganze Kilometer; die Reisegebühren nach § 18a Abs 2 (Kilometergeld für die Fahrt zur
  Sitzung) richten sich nach den Bestimmungen für Landesbeamte und sind hier nicht gerechnet.

## Rechtsprechung

Keine Rechtsprechung zu § 3 Abs 8 oder § 18a Abs 3 (siehe `Dienstverhaeltnis`, Kopf: Abfrage für das Gesetz insgesamt, kein Treffer).

## Befunde

* **Die Vergütung ist für jede begonnene Stunde voll** (`bgld_verguetung_angefangene_stunde`): 61 Minuten Sitzung zahlen zwei Stunden.
* **Die Vergütung ist im Modell nie gesichert** (`bgld_verguetung_nach_2025_offen`): Die Anpassung nach Abs 4 ist nicht nachgeprüft, daher `none`.

## Nicht modelliert

* § 3 Abs 1 bis 7: Verweise auf andere Landesgesetze (LBBG 2001, Bgld. GemBG 2014, LBDG 1997), Leistungsfeststellung, Pensionskasse und
  Trauungsentschädigung; eigene Regeln, keine Rechenregel dieser Datei.
* § 18a Abs 1, 2, 4 und 5: Anspruch, Reisegebühren nach den Landesbeamtenregeln, Anpassung nach dem Gehalt, Kostentragung durch das Land.
-/
-- Modultabelle: § 3 Abs 8 und § 18a Abs 3 GBedG Bgld (Kilometergeld, Vergütung Disziplinarkommission) | `bgld_verguetung_angefangene_stunde`, `bgld_verguetung_nach_2025_offen`

namespace AustrianLawLean.BgldGBedG.Entschaedigungen

open AustrianLawLean.Grundlagen (Datum)

/-- Betrag je angefangene Stunde nach § 18a Abs 3: 46 Euro, in Cent.
@key 10000095/p18a@LBG40028126/abs3 -/
def stundenBetragCent : Nat := 4600

/-- Vergütung in Cent für eine Sitzung mit `sitzungsMinuten` Minuten: jede begonnene Stunde voll (Kopf, Lesarten).
@key 10000095/p18a@LBG40028126/abs3 -/
def verguetungCent (sitzungsMinuten : Nat) : Nat :=
  stundenBetragCent * ((sitzungsMinuten + 59) / 60)

/-- Vergütung am Stichtag: stets `none`. Der Betrag 46 Euro steht im Text der Fassung ab 24. Mai 2025, aber die Anpassung nach Abs 4 ist
nicht nachgeprüft; daher wird kein Betrag als gesichert angegeben. `verguetungCent` rechnet den Betrag, wenn er gilt.
@key 10000095/p18a@LBG40028126/abs3
@nicht-modelliert 10000095/p18a@LBG40028126/abs1: Anspruch der Mitglieder des beamteten Ruhestandes; die Rechnung setzt die Teilnahme voraus.
@nicht-modelliert 10000095/p18a@LBG40028126/abs2: Reisegebühren nach den Landesbeamtenregeln; nicht gerechnet.
@nicht-modelliert 10000095/p18a@LBG40028126/abs4: Anpassung des Betrags mit dem Gehalt der Gehaltsstufe 2, Dienstklasse V; nicht nachgeprüft, daher ab 2026 `none`.
@nicht-modelliert 10000095/p18a@LBG40028126/abs5: Aufwand trägt das Land; keine Rechenregel.
@nicht-modelliert 10000095/p18a@LBG40028126/t1: Überschrift und Kopf der Vorschrift, ohne Rechenregel. -/
def verguetungAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2025, 5, 24⟩ then none
  else none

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

/-- Beispiel: Sitzung von 61 Minuten zahlt zwei begonnene Stunden, 9.200 Cent (Betrag nach dem Text, Anpassung offen).
@key 10000095/p18a@LBG40028126/abs3 -/
theorem bgld_verguetung_beispiel :
    verguetungCent 61 = 9200 ∧ verguetungCent 0 = 0 := by
  decide

/-- Eine begonnene Stunde zählt voll: 60 n + 1 Minuten zahlen n + 1 Stunden.
@key 10000095/p18a@LBG40028126/abs3 -/
theorem bgld_verguetung_angefangene_stunde (n : Nat) :
    verguetungCent (60 * n + 1) = stundenBetragCent * (n + 1) := by
  unfold verguetungCent
  congr 1
  omega

/-- Der Betrag wird nie als gesichert angegeben, weil die Anpassung nach Abs 4 nicht nachgeprüft ist.
@key 10000095/p18a@LBG40028126/abs4 -/
theorem bgld_verguetung_nach_2025_offen :
    verguetungAm ⟨2025, 6, 10⟩ = none ∧ verguetungAm ⟨2026, 1, 15⟩ = none := by
  decide

/-- Beispiel Kilometergeld: 100 Pkw-Kilometer und 10 Motorradkilometer am 1. Juli 2025 ergeben 5.250 Cent; vor dem 1. Juli 2025 `none`.
@key 10000095/p3@LBG40029389/abs8 -/
theorem bgld_kilometergeld_beispiel :
    kilometergeldCent ⟨2025, 7, 1⟩ 100 10 = some 5250 ∧ kilometergeldCent ⟨2025, 6, 30⟩ 100 10 = none := by
  decide

end AustrianLawLean.BgldGBedG.Entschaedigungen
