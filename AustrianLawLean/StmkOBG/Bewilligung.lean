import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Steiermärkisches Ortsbildgesetz 1977: Erhaltung, Bewilligung und Anzeige im Schutzgebiet

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000161, abgerufen am 16. Dezember 2026. § 1 (`LST40013479`), § 3
(`LST40002401`), § 5 (`LST40002403`), § 7 (`LST40002405`), § 8 (`LST40013480`).

**Geltungsbeginn (`geltungsbeginn`, 1. Jänner 2014):** die §§ 1, 8 und 18 in der verwendeten Fassung (LGBl Nr 87/2013) gelten
laut RIS seit diesem Tag, §§ 3, 5 und 7 seit früheren. Für einen Sachverhalt davor geben alle Funktionen dieses Moduls und von
`StmkOBG.Strafen` `none`; frühere Fassungen sind nicht modelliert.

**Graz:** Nach § 1 Abs 1 ist die Landeshauptstadt Graz ausgenommen. Für Schutzgebiete in Graz gilt das Grazer
Altstadterhaltungsgesetz 2008 (in VwGH Ra 2021/06/0232 genannt); es ist nicht modelliert.

Zitate:
* **§ 1 Abs 1:** „Der örtliche Geltungsbereich dieses Gesetzes erstreckt sich auf jene Teile von Gemeinden - ausgenommen die
  Landeshauptstadt Graz -“ […] „(Schutzgebiete).“
* **§ 3 Abs 2:** „Maßnahmen. die der Instandsetzung oder Verbesserung eines Gebäudes dienen und auf dessen äußere Gestaltung
  Einfluß haben“ […] „sowie Bauveränderungen, die der Behebung von Beeinträchtigungen des Erscheinungsbildes, die durch
  frühere Umgestaltung des Gebäudes oder Teilen desselben eingetreten sind, dienen, bedürfen einer Bewilligung -, diese ist -
  unbeschadet der sonstigen hiefür geltenden Vorschriften - zu erteilen, wenn sich die Maßnahme auf das äußere
  Erscheinungsbild des Gebäudes (Abs. 1) nicht nachteilig auswirkt und dem Ortsbildkonzept nicht widerspricht.“
* **§ 3 Abs 3:** „Für geschützte Gebäude ist die Erteilung einer Abbruchbewilligung nach dem Steiermärkischen Baugesetz
  unzulässig. Unterliegen nur Teile von Gebäuden einem Schutz nach diesem Gesetz, so ist eine Abbruchbewilligung für die
  nicht geschützten Teile zulässig.“
* **§ 5:** „Im Schutzgebiet ist - unbeschadet einer allfälligen Bewilligungspflicht nach § 3 Abs.2 - eine Nutzungsänderung in
  Gebäuden vor Durchführung derselben der Behörde unter Angabe der Gründe anzuzeigen.“
* **§ 8 Abs 2:** „Im Widerspruch zu den Bestimmungen dieses Gesetzes getätigte Maßnahmen sind, sofern eine nachträgliche
  Bewilligung nicht erteilt wird, zu beseitigen bzw. rückgängig zu machen. Ohne Bewilligung oder Auftrag abgebrochene Gebäude
  oder Teile derselben sowie Objekte sind wieder in einer der früheren äußeren Gestaltung entsprechenden Ausführung zu
  errichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Ab 1. Jänner 2027 (EABG):** Eine Solaranlage auf oder an einem Gebäude unterliegt in der Regel keiner Genehmigungs-,
Anzeige- oder Meldepflicht mehr, auch wenn dieses Gesetz eine vorsieht (§ 13 Abs 4 EABG, `EABG.Verfahren.verfahren`; Ausnahmen
etwa Denkmalschutz). Anträge, die vor 2027 eingeleitet wurden, laufen nach altem Recht (§ 63 Abs 1 EABG). Das Modul rechnet
das nicht nach.

## Rechtsprechung

Abgefragt am 23. 12. 2026: `OrtsbildG Stmk` bei `Vwgh` 5 Treffer, bei `Lvwg` 3 Dokumente; Volltextsuche „Ortsbildgesetz“ bei
`Lvwg` 8 Treffer (die beiden folgenden LVwG-Entscheidungen gelesen; die übrigen betreffen nach den angegebenen Normen das
Baugesetz, das AVG oder das Naturschutzgesetz und sind nicht gelesen).

* LVwG Steiermark 14. 6. 2023, LVwG 50.32-794/2023, ECLI:AT:LVWGST:2023:LVwG.50.32.794.2023: Eine Photovoltaikanlage ist eine
  Verbesserung nach § 3 Abs 2 und bewilligungspflichtig (unter Berufung auf Ra 2021/06/0232); die Beschwerde wurde mangels
  Beschwerdelegitimation zurückgewiesen. Der Rechtssatz betrifft den Nachweis der Zustimmung von Miteigentümern (nicht
  modelliert). Am Modell ändert sich nichts.
* LVwG Steiermark 3. 3. 2026, LVwG 90.38-914/2026, ECLI:AT:LVWGST:2026:LVwG.90.38.914.2026: Antrag an den VfGH auf Aufhebung
  von Bestimmungen eines Ortsbildkonzepts (§ 2 Abs 3); die Verordnungsebene ist nicht modelliert. Den Ausgang habe ich nicht
  geprüft.

* VwGH 29. 6. 2022, Ra 2021/06/0232, ECLI:AT:VWGH:2022:RA2021060232.L01: Von der Erhaltungspflicht des § 3 bestehen (neben
  Abs 3 letzter Satz) Ausnahmen nur für Maßnahmen nach § 3 Abs 2, die sich nicht nachteilig auswirken und dem Ortsbildkonzept
  nicht widersprechen (`andere_veraenderung_nie_zulaessig`). Die Entscheidung betraf eine Photovoltaikanlage auf dem Dach; diese ist
  nach ECLI:AT:VWGH:2022:RA2021060232.L04 eine Verbesserung nach § 3 Abs 2 (also `instandsetzungVerbesserung`).

## Befunde

* **Außerhalb der Abs-2-Maßnahmen gibt es keine Bewilligung (`andere_veraenderung_nie_zulaessig`):** Eine Veränderung des
  geschützten Äußeren, die keine Instandsetzung, Verbesserung oder Behebung ist, lässt sich nach dem Rechtssatz auch dann
  nicht bewilligen, wenn sie nicht nachteilig wäre.
* **Was nicht bewilligt werden kann, wird rückgängig gemacht (`unzulaessiger_eingriff_wird_rueckgaengig`, Lesart, ausgewiesen):** Ein
  abgebrochenes Gebäude ist dann wieder zu errichten.

## Nicht modelliert

* § 2 (Verordnung der Schutzgebiete, Konzept), § 3 Abs 1, 4 und 5 (Erhaltungspflicht als solche, Feststellungsbescheid,
  Unterlagen), § 4 (Kennzeichnung), § 6 (öffentliche Flächen), § 7 Abs 2 und 3 (Gestaltungsregeln im Einzelnen), § 8 Abs 1
  (Einstellung, nur die Folge genannt), § 9 bis § 17, § 19 bis § 21. § 19 (Rechtsvermutung bis zu den Bescheiden nach § 3 Abs 4):
  Ob ein Gebäude geschützt ist, ist eine Eingabe. Abbruchaufträge nach § 39
  Abs 4 Steiermärkisches Baugesetz (§ 3 Abs 3 letzter Satz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 5, 7, 8 Steiermärkisches Ortsbildgesetz 1977 | `unzulaessiger_eingriff_wird_rueckgaengig`, `erteilung_ja_gdw`

namespace AustrianLawLean.StmkOBG.Bewilligung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Datum)

/-- Ab diesem Tag gelten alle verwendeten Fassungen (§§ 1, 8, 18 nach LGBl Nr 87/2013, siehe Modulkopf). -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-- Die Antwort, wenn der Sachverhalt am oder nach `geltungsbeginn` liegt, sonst `none` (nicht geregelt). -/
def geltend {α} (tag : Datum) (antwort : α) : Option α :=
  if tag.toTag < geltungsbeginn.toTag then none else some antwort

/-- Der Ort (§ 1 Abs 1). -/
inductive Ort where
  /-- In einem verordneten Schutzgebiet außerhalb von Graz. -/
  | schutzgebiet
  /-- Außerhalb eines Schutzgebiets dieses Gesetzes. -/
  | ausserhalb
  /-- In der Landeshauptstadt Graz (dort gilt das Gesetz nicht). -/
  | graz
  deriving DecidableEq, Repr
/-- Was soll geschehen? -/
inductive Vorhaben where
  /-- § 3 Abs 2: Instandsetzung oder Verbesserung mit Einfluss auf die äußere Gestaltung, oder Behebung früherer
  Beeinträchtigungen. -/
  | instandsetzungVerbesserung
  /-- Andere Veränderung des äußeren Erscheinungsbildes eines geschützten Gebäudes. -/
  | andereVeraenderung
  | abbruch
  /-- § 5: Nutzungsänderung in Gebäuden. -/
  | nutzungsaenderung
  /-- § 7 Abs 1: Neubau, Wiederaufbau, oder Zu- und Umbau eines nicht geschützten Gebäudes. -/
  | neubau
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Verfahren where
  | bewilligung
  | anzeige
  /-- § 3 Abs 3 (Abbruchbewilligung unzulässig) oder, bei Veränderungen, § 3 Abs 1 und 2 mit Ra 2021/06/0232. -/
  | unzulaessig
  /-- § 7: Die Gestaltung muss sich einfügen. -/
  | gestaltungsregel
  /-- Nach den modellierten Bestimmungen keine Anforderung dieses Gesetzes. -/
  | keine
  /-- Der Ort ist kein Schutzgebiet oder liegt in Graz: das Gesetz gilt nicht. -/
  | nichtAnwendbar
  /-- Offen: § 3 Abs 2 nennt Maßnahmen an einem Gebäude „(Abs. 1)“; ob sie auch nicht geschützte Gebäude erfassen, ist offen.
  Ebenso, ob eine andere Veränderung eines nicht geschützten Gebäudes ein Zu- oder Umbau nach § 7 Abs 1 ist. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 1, 3, 5, 7 ohne Zeitprüfung (Hilfsdefinition). -/
def verfahrenInhalt (ort : Ort) (geschuetzt : Bool) (v : Vorhaben) : Verfahren :=
  match ort with
  | .ausserhalb | .graz => .nichtAnwendbar
  | .schutzgebiet =>
    match v with
    | .nutzungsaenderung => .anzeige
    | .neubau => .gestaltungsregel
    | .instandsetzungVerbesserung => if geschuetzt then .bewilligung else .offen
    | .andereVeraenderung => if geschuetzt then .unzulaessig else .offen
    | .abbruch => if geschuetzt then .unzulaessig else .keine

/-- §§ 1, 3, 5, 7: Welches Verfahren am Tag `tag`? `geschuetzt`: ein nach § 3 zu erhaltendes Gebäude (bei Abbruch oder
Veränderung: der betroffene Teil). `none`: vor `geltungsbeginn`. -/
def verfahren (tag : Datum) (ort : Ort) (geschuetzt : Bool) (v : Vorhaben) : Option Verfahren :=
  geltend tag (verfahrenInhalt ort geschuetzt v)

/-- § 3 Abs 2 ohne Zeitprüfung (Hilfsdefinition). -/
def erteilungInhalt (nachteilig widersprichtKonzept : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht nachteilig) (Wertung.nicht widersprichtKonzept)

/-- § 3 Abs 2: Die Bewilligung ist zu erteilen, wenn sich die Maßnahme nicht nachteilig auswirkt und dem Ortsbildkonzept nicht
widerspricht. `none`: vor `geltungsbeginn`. -/
def erteilung (tag : Datum) (nachteilig widersprichtKonzept : Wertung) : Option Wertung :=
  geltend tag (erteilungInhalt nachteilig widersprichtKonzept)

/-- Ra 2021/06/0232 ohne Zeitprüfung (Hilfsdefinition). -/
def eingriffInhalt (abs2 : Bool) (nachteilig widersprichtKonzept : Wertung) : Wertung :=
  if abs2 then erteilungInhalt nachteilig widersprichtKonzept else .nein

/-- Ob ein Eingriff in das äußere Erscheinungsbild eines geschützten Gebäudes zulässig ist (Ra 2021/06/0232). `abs2`: Maßnahme
nach § 3 Abs 2. `none`: vor `geltungsbeginn`. -/
def eingriffZulaessig (tag : Datum) (abs2 : Bool) (nachteilig widersprichtKonzept : Wertung) : Option Wertung :=
  geltend tag (eingriffInhalt abs2 nachteilig widersprichtKonzept)

/-- Ausgewiesen (entfaltet die Definition, die den Rechtssatz abbildet). **Ra 2021/06/0232:** Keine Maßnahme nach Abs 2, keine
Ausnahme von der Erhaltungspflicht, gleich wie sie sich auswirkt. -/
theorem andere_veraenderung_nie_zulaessig (n w : Wertung) : eingriffInhalt false n w = .nein := rfl

/-- Ausgewiesen (entfaltet die Definition). **Abs 2:** Zulässig ist die Maßnahme genau dann, wenn beides ausgeschlossen ist. -/
theorem erteilung_ja_gdw (n w : Wertung) : eingriffInhalt true n w = .ja ↔ n = .nein ∧ w = .nein := by
  cases n <;> cases w <;> decide

/-- Folge einer ohne die nötige Bewilligung getätigten Maßnahme (§ 8 Abs 2). `nachtraeglich`: wird eine nachträgliche
Bewilligung erteilt? -/
inductive Folge where
  | bleibt
  | beseitigen
  | wiederErrichten
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 2 Satz 1 und 2 ohne Zeitprüfung (Hilfsdefinition). -/
def folgeInhalt (abgebrochen aufAuftrag : Bool) (nachtraeglich : Wertung) : Folge :=
  if abgebrochen && aufAuftrag then .offen
  else match nachtraeglich with
  | .ja => if abgebrochen then .offen else .bleibt
  | .nein => if abgebrochen then .wiederErrichten else .beseitigen
  | .offen => .offen

/-- § 8 Abs 2 Satz 1 und 2. `aufAuftrag`: auf behördlichen Auftrag abgebrochen; Satz 2 erfasst nur „ohne Bewilligung oder
Auftrag“ Abgebrochenes, und was für den Auftragsfall gilt, ist offen. Den Vorbehalt der nachträglichen Bewilligung trägt nur
Satz 1; ob er das Wiedererrichtungsgebot des Satzes 2 verdrängt, ist offen. `none`: vor `geltungsbeginn`. -/
def folge (tag : Datum) (abgebrochen aufAuftrag : Bool) (nachtraeglich : Wertung) : Option Folge :=
  geltend tag (folgeInhalt abgebrochen aufAuftrag nachtraeglich)

/-- Ausgewiesen: **§ 8 Abs 2:** Ohne nachträgliche Bewilligung Abgebrochenes ist wieder zu errichten, nicht bloß zu
beseitigen. -/
theorem abbruch_wiedererrichten :
    folgeInhalt true false .nein = .wiederErrichten ∧ folgeInhalt false false .nein = .beseitigen := ⟨rfl, rfl⟩

/-- Ausgewiesen (folgt aus der Definition). **Was nicht bewilligt werden kann, wird rückgängig gemacht** (Lesart: eine
nachträgliche Bewilligung wird genau dann erteilt, wenn der Eingriff zulässig ist): Steht die Unzulässigkeit fest, ist zu
beseitigen oder wieder zu errichten. -/
theorem unzulaessiger_eingriff_wird_rueckgaengig (abgebrochen abs2 : Bool) (n w : Wertung)
    (h : n = .ja ∨ w = .ja ∨ abs2 = false) :
    folgeInhalt abgebrochen false (eingriffInhalt abs2 n w) = if abgebrochen then .wiederErrichten else .beseitigen := by
  have hz : eingriffInhalt abs2 n w = .nein := by
    rcases h with rfl | rfl | rfl
    · cases abs2 <;> cases w <;> rfl
    · cases abs2 <;> cases n <;> rfl
    · rfl
  cases abgebrochen <;> simp [hz, folgeInhalt]

example : folgeInhalt false false (eingriffInhalt true .ja .offen) = .beseitigen :=
  unzulaessiger_eingriff_wird_rueckgaengig false true .ja .offen (Or.inl rfl)

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    verfahren t .schutzgebiet true .instandsetzungVerbesserung = some .bewilligung ∧
    verfahren t .schutzgebiet true .nutzungsaenderung = some .anzeige ∧
    verfahren t .schutzgebiet true .abbruch = some .unzulaessig ∧
    verfahren t .schutzgebiet false .abbruch = some .keine ∧
    verfahren t .schutzgebiet false .neubau = some .gestaltungsregel ∧
    verfahren t .ausserhalb true .abbruch = some .nichtAnwendbar ∧
    verfahren t .graz true .abbruch = some .nichtAnwendbar ∧
    verfahren t .schutzgebiet false .instandsetzungVerbesserung = some .offen ∧
    verfahren t .schutzgebiet false .andereVeraenderung = some .offen ∧
    verfahren t .schutzgebiet true .andereVeraenderung = some .unzulaessig ∧
    erteilung t .nein .nein = some .ja ∧ erteilung t .nein .offen = some .offen ∧ erteilung t .ja .offen = some .nein ∧
    eingriffZulaessig t true .nein .nein = some .ja ∧ eingriffZulaessig t false .nein .nein = some .nein ∧
    folge t true false .ja = some .offen ∧ folge t false false .ja = some .bleibt ∧ folge t false false .offen = some .offen ∧
    folge t true true .nein = some .offen ∧ folge t true false .nein = some .wiederErrichten := by decide +kernel

/-- Grenztage: am 31. Dezember 2013 nicht geregelt, am 1. Jänner 2014 geregelt. -/
theorem stmk_ortsbild_geltungsbeginn_grenze :
    verfahren ⟨2013, 12, 31⟩ .schutzgebiet true .abbruch = none ∧
    verfahren ⟨2014, 1, 1⟩ .schutzgebiet true .abbruch = some .unzulaessig ∧
    erteilung ⟨2013, 12, 31⟩ .nein .nein = none ∧ eingriffZulaessig ⟨2013, 12, 31⟩ true .nein .nein = none ∧
    folge ⟨2013, 12, 31⟩ true false .nein = none := by decide +kernel

/-- Beispiel zu `erteilung_ja_gdw` und `andere_veraenderung_nie_zulaessig`. -/
example : eingriffInhalt true .nein .nein = .ja := (erteilung_ja_gdw _ _).mpr ⟨rfl, rfl⟩

example : eingriffInhalt false .nein .nein = .nein := andere_veraenderung_nie_zulaessig _ _

end AustrianLawLean.StmkOBG.Bewilligung
