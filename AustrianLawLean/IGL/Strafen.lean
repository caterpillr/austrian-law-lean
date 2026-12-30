import AustrianLawLean.VStG.Strafverfahren

/-!
# Immissionsschutzgesetz – Luft: Verwaltungsstrafen (§ 30 IG-L)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft (IG-L, Gesetzesnummer 10011027) § 30 (`NOR40208922`). Beträge in Cent. Diese Fassung ist die letzte.

**Außer Kraft seit 29. Dezember 2026.** Das Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, kundgemacht am 28. Dezember 2026) ist seit dem Tag nach der Kundmachung in Kraft. Dieses Modul gilt für Sachverhalte bis 28. Dezember 2026; Es bleibt für diese Zeit und für § 55 Abs 4 IG-L 2027 (bestimmte Änderungsverfahren) von Bedeutung. Das neue Recht samt Übergang rechnen `IGL2027.Grenzwerte`, `IGL2027.Plaene`, `IGL2027.Massnahmen`, `IGL2027.Genehmigung`, `IGL2027.Strafen` und `IGL2027.Rechtsschutz` (RIS-Nummer 20013372). Wortlaut laut Kundmachung:
* **§ 54 Abs 1 IG-L 2027:** *Dieses Bundesgesetz tritt mit dem der Kundmachung folgenden Tag in Kraft.* **Abs 2 Z 1:** außer Kraft treten *Art. I und Art. VII des Bundesgesetzes […] (Immissionsschutzgesetz – Luft, IG-L), BGBl. I Nr. 115/1997, in der Fassung BGBl. I Nr. 73/2018, unbeschadet § 55 Abs. 4*.
* Geltung als Datum: `IGL.Grenzwerte.altesRechtGilt`.

Zitate:
* **§ 30 Abs 1 Z 1 IG-L (Einleitung und Z 1):** „Sofern die Tat nicht den Tatbestand einer mit gerichtlicher Strafe bedrohten Handlung bildet, begeht eine Verwaltungsübertretung und ist zu bestrafen 1. mit Geldstrafe bis zu 36 340 Euro, wer einen gemäß § 13a Abs. 2 erteilten Auftrag nicht oder nicht fristgerecht befolgt oder eine Anlage gemäß § 21a Abs. 1 oder eine Anlage gemäß einer Verordnung nach § 21 ohne Genehmigung errichtet oder eine wesentliche Änderung vornimmt;“
* **§ 30 Abs 1 Z 2:** „2. mit Geldstrafe bis zu 7 270 Euro, wer einer Anordnung in einer Verordnung nach § 10, ausgenommen Anordnungen gemäß §§ 14 und 16 Abs. 1 Z 4, oder nach § 13 Abs. 3, den Bestimmungen des § 21a Abs. 4 und 6 oder einer Anordnung gemäß § 26b Abs. 2 zuwiderhandelt oder wer zur Erlangung einer Ausnahmegenehmigung gemäß § 14 Abs. 2 Z 4 falsche Angaben macht oder eine Kennzeichnung gemäß § 14 Abs. 4 oder § 14a Abs. 4 missbräuchlich verwendet;“
* **§ 30 Abs 1 Z 3 (Einleitung und lit a bis c):** „3. mit Geldstrafe bis zu 3 630 Euro, wer a) einem Auftrag der Behörde zur Vorlage eines Sanierungskonzepts gemäß § 13a Abs. 1 nicht oder nicht fristgerecht nachkommt, b) die Erteilung von Auskünften gemäß §§ 9 Abs. 3 und 25 verweigert oder die Auskünfte nicht fristgerecht erteilt, c) eine gemäß § 25 vorgesehene Emissionserklärung nicht oder nicht fristgerecht abgibt, …“
* **§ 30 Abs 1 Z 4 und Schlusssatz:** „4. mit Geldstrafe bis zu 2 180 Euro, wer einer gemäß §§ 14 oder 16 Abs. 1 Z 4 erlassenen und entsprechend kundgemachten Anordnung in einer Verordnung gemäß § 10 zuwiderhandelt, wovon insbesondere die fehlende, falsche oder fehlerhafte Kennzeichnung gemäß einer aufgrund von § 14a Abs. 4 erlassenen Verordnung umfasst ist. Bei einer Verwaltungsübertretung im Sinne der Z 4 kann im Fall von Überschreitungen einer Geschwindigkeitsbeschränkung, sofern die Überschreitung nicht mehr als 30 km/h beträgt, sowie im Fall von Übertretungen von zeitlichen und räumlichen Beschränkungen eine Organstrafverfügung (§ 50 VStG) in Höhe von bis zu 90 Euro verhängt werden.“
* **§ 30 Abs 3 IG-L:** „Beim begründeten Verdacht einer Übertretung der Vorschriften dieses Bundesgesetzes oder der aufgrund dieses Bundesgesetzes erlassenen Verordnungen, insbesondere des § 14, kann von Organen des öffentlichen Sicherheitsdienstes und der Straßenaufsicht als vorläufige Sicherheit gemäß § 37a VStG ein Betrag bis zu 1.500 Euro festgesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 2007/07/0076, 24. 4. 2008, Rechtssatz `X01`** (IG-L 1997 § 30 Abs 1 Z 4): „Nach § 30 Abs 1 Z 4 IG-L 1997 begeht eine Verwaltungsübertretung, wer einer gemäß § 14 und § 16 Abs 1 Z 4 erlassenen und entsprechend kundgemachten Anordnung des Maßnahmenkatalogs gemäß § 10 zuwider handelt.“ Das Modell folgt dem: Ist die Anordnung nicht entsprechend kundgemacht, gibt es weder eine Strafe nach Z 4 noch nach Z 2 (Z 2 nimmt §§ 14 und 16 Abs 1 Z 4 aus).
* **VwGH Ra 2025/11/0105, 31. 3. 2026, Rechtssatz `L01`:** »Zwar hat der Verwaltungsgerichtshof - auch unter Bezugnahme auf die Regelung des § 14 Abs. 2a Z 2 IG-L - ausgeführt, dass sich der Straftatbestand des § 30 Abs. 1 Z 4 IG-L einerseits und der Straftatbestand des § 20 Abs. 2 StVO 1960 andererseits in ihren wesentlichen Merkmalen voneinander unterscheiden und unterschiedliche Regelungsabsichten verfolgen.« Die Verwaltungsübertretung nach dem IG-L und die nach der StVO sind danach verschiedene Taten; das Modell rechnet nur den Rahmen des IG-L.

## Befunde

* **Je ernster der Verstoß, desto höher der Höchstbetrag (`hoechststrafe_geordnet`):** 36 340 € (Z 1: Auftrag nicht befolgt, Anlage ohne Genehmigung), 7 270 € (Z 2), 3 630 € (Z 3) und 2 180 € (Z 4); `Ziffer.hoechststrafe` rechnet in Cent (3 634 000, 727 000, 363 000, 218 000).
* **Fahrverbote und Beschränkungen: nur bei Kundmachung strafbar (`nicht_kundgemacht_nicht_strafbar`):** Z 2 nimmt die Anordnungen nach §§ 14 und 16 Abs 1 Z 4 aus, Z 4 verlangt die entsprechende Kundmachung; fehlt sie, ist die Tat nach IG-L nicht strafbar.
* **Organstrafverfügung nur bei Z 4 (`organstrafverfuegung_beispiele`):** bis 90 €, bei Geschwindigkeit nur bis einschließlich 30 km/h Überschreitung (31 km/h: nicht), bei zeitlichen und räumlichen Beschränkungen immer; die fehlende Kennzeichnung ist nicht ausdrücklich genannt und wird nicht erfasst.
* **Vorläufige Sicherheit bis 1 500 € (`vorlaeufige_sicherheit`):** Sie liegt unter dem Höchstbetrag der Z 4 (2 180 €) und weit über dem der Organstrafverfügung (90 €); sie ist keine Strafe, sondern eine Sicherheit nach § 37a VStG.

**Annahmen:** (1) Die Zuordnung des Verhaltens zu einer Ziffer und die Kundmachung sind Eingaben. (2) Die Subsidiarität („sofern die Tat nicht den Tatbestand einer mit gerichtlicher Strafe bedrohten Handlung bildet“) ist Eingabe. (3) Die Organstrafverfügung setzt zusätzlich die Voraussetzungen des § 50 VStG voraus (siehe `VStG.Strafverfahren.organstrafverfuegungMoeglich`); hier wird nur der Betrag und der Tatbestand nach Z 4 geprüft. (4) „Bis zu“ bedeutet: höchstens, einschließlich des Betrags; einen Mindestbetrag nennt § 30 nicht.

## Nicht modelliert

* Die Verteilung der Geldstrafen (Abs 2), die Ersatzfreiheitsstrafe, die Verjährung (siehe `VStG.Verjaehrung`), die Strafbemessung nach § 19 VStG, die einzelnen Tatbestände der Z 1 bis 3 im Detail (§§ 13a, 21, 21a, 25, 26, 26b), die Verantwortlichkeit nach § 9 VStG, die Verhängung der vorläufigen Sicherheit im Einzelnen (§ 37a VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30 IG-L (Rahmen, Kundmachung, Organstrafverfügung, vorläufige Sicherheit) | `hoechststrafe_geordnet`, `nicht_kundgemacht_nicht_strafbar`, `organstrafverfuegung_beispiele`, `vorlaeufige_sicherheit`

namespace AustrianLawLean.IGL.Strafen

/-- Die Ziffern des § 30 Abs 1 IG-L. -/
inductive Ziffer where
  | z1
  | z2
  | z3
  | z4
  deriving DecidableEq, Repr

/-- Die Art der Maßnahme, gegen die verstoßen wird (nur für die Abgrenzung von Z 2 und Z 4). -/
inductive Anordnung where
  /-- Anordnung in einer Verordnung nach § 10, ausgenommen §§ 14 und 16 Abs 1 Z 4 (Z 2). -/
  | verordnungSonstige
  /-- Anordnung nach § 14 oder § 16 Abs 1 Z 4 (zeitliche und räumliche Beschränkungen, Geschwindigkeit, Fahrverbote) in einer Verordnung nach § 10 (Z 4). -/
  | fahrbeschraenkung
  deriving DecidableEq, Repr

/-- Der Strafrahmen in Cent: Höchstbetrag der Geldstrafe der Ziffer. -/
def Ziffer.hoechststrafe : Ziffer → Nat
  | .z1 => 3634000
  | .z2 => 727000
  | .z3 => 363000
  | .z4 => 218000

/-- Ausgang der Beurteilung. -/
inductive Beurteilung where
  /-- Verwaltungsübertretung: Geldstrafe bis zu diesem Höchstbetrag in Cent. -/
  | geldstrafeBis (cent : Nat)
  /-- Die Verwaltungsübertretung tritt zurück: Die Tat bildet eine mit gerichtlicher Strafe bedrohte Handlung. -/
  | nachrangig
  /-- Keine Verwaltungsübertretung nach § 30 (Anordnung nach §§ 14 oder 16 Abs 1 Z 4 nicht entsprechend kundgemacht). -/
  | nichtStrafbar
  deriving DecidableEq, Repr

/-- Die Ziffer für den Verstoß gegen eine Anordnung in einer Verordnung nach § 10: Fahrbeschränkungen Z 4, alle anderen Anordnungen Z 2. -/
def Anordnung.ziffer : Anordnung → Ziffer
  | .verordnungSonstige => .z2
  | .fahrbeschraenkung => .z4

/-- § 30 Abs 1: Beurteilung eines Verstoßes gegen eine Anordnung nach § 10. Der Parameter gerichtlichStrafbar ist wahr, wenn die Tat eine mit gerichtlicher Strafe bedrohte Handlung bildet; der Parameter kundgemacht, wenn die Anordnung nach §§ 14 oder 16 Abs 1 Z 4 entsprechend kundgemacht ist (nur für Fahrbeschränkungen von Bedeutung). -/
def beurteileAnordnung (a : Anordnung) (kundgemacht gerichtlichStrafbar : Bool) : Beurteilung :=
  if gerichtlichStrafbar then .nachrangig
  else if a == .fahrbeschraenkung && !kundgemacht then .nichtStrafbar
  else .geldstrafeBis a.ziffer.hoechststrafe

/-- Beurteilung der übrigen Ziffern (Z 1 und Z 3, sowie Z 2 für die Tatbestände außerhalb von Verordnungsanordnungen): nur die Subsidiarität. -/
def beurteileZiffer (z : Ziffer) (gerichtlichStrafbar : Bool) : Beurteilung :=
  if gerichtlichStrafbar then .nachrangig else .geldstrafeBis z.hoechststrafe

/-- Die Art des Verstoßes gegen eine Fahrbeschränkung (für die Organstrafverfügung). -/
inductive Verstoss where
  /-- Geschwindigkeitsüberschreitung um so viele km/h. -/
  | geschwindigkeit (kmh : Nat)
  /-- Übertretung zeitlicher oder räumlicher Beschränkungen. -/
  | zeitlichRaeumlich
  /-- Fehlende, falsche oder fehlerhafte Kennzeichnung. -/
  | kennzeichnung
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Z 4 Schlusssatz: Eine Organstrafverfügung bis 90 € (9 000 Cent) kann verhängt werden bei Geschwindigkeitsüberschreitungen bis einschließlich 30 km/h und bei Übertretungen von zeitlichen und räumlichen Beschränkungen; betragCent ist der verlangte Betrag. -/
def organstrafverfuegung (v : Verstoss) (betragCent : Nat) : Bool :=
  decide (betragCent ≤ 9000) &&
    (match v with
     | .geschwindigkeit kmh => decide (kmh ≤ 30)
     | .zeitlichRaeumlich => true
     | .kennzeichnung => false)

/-- § 30 Abs 3: Die vorläufige Sicherheit nach § 37a VStG darf höchstens 1 500 € (150 000 Cent) betragen. -/
def vorlaeufigeSicherheit (betragCent : Nat) : Bool := decide (betragCent ≤ 150000)

/-- Der Höchstbetrag nimmt von Z 1 bis Z 4 ab. -/
theorem hoechststrafe_geordnet :
    Ziffer.z1.hoechststrafe = 3634000 ∧ Ziffer.z2.hoechststrafe = 727000 ∧ Ziffer.z3.hoechststrafe = 363000 ∧
    Ziffer.z4.hoechststrafe = 218000 ∧ Ziffer.z4.hoechststrafe < Ziffer.z3.hoechststrafe ∧
    Ziffer.z3.hoechststrafe < Ziffer.z2.hoechststrafe ∧ Ziffer.z2.hoechststrafe < Ziffer.z1.hoechststrafe := by
  decide

/-- Ohne Kundmachung der Fahrbeschränkung gibt es keine Strafbarkeit nach dem IG-L; mit Kundmachung Z 4 (21,80 €), und andere Anordnungen einer Verordnung nach § 10 fallen in Z 2 (72,70 €). Gerichtliche Strafbarkeit verdrängt die Verwaltungsübertretung. -/
theorem nicht_kundgemacht_nicht_strafbar :
    beurteileAnordnung .fahrbeschraenkung false false = .nichtStrafbar ∧
    beurteileAnordnung .fahrbeschraenkung true false = .geldstrafeBis 218000 ∧
    beurteileAnordnung .verordnungSonstige false false = .geldstrafeBis 727000 ∧
    beurteileAnordnung .fahrbeschraenkung true true = .nachrangig ∧
    beurteileAnordnung .fahrbeschraenkung false true = .nachrangig := by
  decide

/-- Die anderen Ziffern: Rahmen und Subsidiarität. -/
theorem ziffern_beispiele :
    beurteileZiffer .z1 false = .geldstrafeBis 3634000 ∧ beurteileZiffer .z3 false = .geldstrafeBis 363000 ∧
    beurteileZiffer .z1 true = .nachrangig := by
  decide

/-- Ein Verstoß gegen die Fahrbeschränkung wird nie höher bestraft als nach Z 2. -/
theorem fahrbeschraenkung_nie_hoeher (k g : Bool) (c : Nat) (h : beurteileAnordnung .fahrbeschraenkung k g = .geldstrafeBis c) :
    c ≤ Ziffer.z2.hoechststrafe := by
  unfold beurteileAnordnung at h
  cases g <;> cases k <;> simp [Anordnung.ziffer, Ziffer.hoechststrafe] at h ⊢ <;> omega

/-- Organstrafverfügung: Geschwindigkeit bis 30 km/h Überschreitung und 90 €: ja; 31 km/h: nein; 90,01 €: nein; zeitlich/räumlich: ja; fehlende Kennzeichnung: nein. -/
theorem organstrafverfuegung_beispiele :
    organstrafverfuegung (.geschwindigkeit 30) 9000 = true ∧ organstrafverfuegung (.geschwindigkeit 31) 9000 = false ∧
    organstrafverfuegung (.geschwindigkeit 30) 9001 = false ∧ organstrafverfuegung .zeitlichRaeumlich 5000 = true ∧
    organstrafverfuegung .kennzeichnung 1000 = false := by
  decide

/-- Der Betrag der Organstrafverfügung liegt im Strafrahmen der Z 4 und passt zur Grenze von 90 Euro im VStG (§ 50 VStG): für das dienstlich wahrgenommene Delikt mit Verordnung und ermächtigtem Organ ist die Organstrafverfügung nach dem VStG bei 90 Euro möglich, bei 91 nicht. -/
theorem organstrafverfuegung_vstg :
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 90 = true ∧
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 91 = false ∧
    VStG.Strafverfahren.imStrafrahmen 0 2180 90 = true := by
  decide

/-- Die vorläufige Sicherheit: bis 1 500 € zulässig, 1 500,01 € nicht; sie liegt unter dem Höchstbetrag der Z 4 (2 180 €), aber über dem der Organstrafverfügung. -/
theorem vorlaeufige_sicherheit :
    vorlaeufigeSicherheit 150000 = true ∧ vorlaeufigeSicherheit 150001 = false ∧
    150000 < Ziffer.z4.hoechststrafe ∧ 9000 < 150000 := by
  decide

end AustrianLawLean.IGL.Strafen
