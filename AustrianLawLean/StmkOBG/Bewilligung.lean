import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Ortsbildgesetz 1977: Erhaltung, Bewilligung und Anzeige im Schutzgebiet

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000161, abgerufen am 16. Dezember 2026. § 1 (`LST40013479`), § 3
(`LST40002401`), § 5 (`LST40002403`), § 7 (`LST40002405`), § 8 (`LST40013480`).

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

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`OrtsbildG Stmk` bei `Vwgh`, 5 Treffer; `OrtsbildG Stmk 1977` bei `Lvwg` 0 Treffer).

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
  /-- Der Ort ist kein Schutzgebiet (oder liegt in Graz): das Gesetz gilt nicht. -/
  | nichtAnwendbar
  /-- Offen: § 3 Abs 2 nennt Maßnahmen an einem Gebäude „(Abs. 1)“; ob sie auch nicht geschützte Gebäude erfassen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 1, 3, 5, 7: `schutzgebiet`: in einem verordneten Schutzgebiet außerhalb von Graz; `geschuetzt`: ein nach § 3 zu
erhaltendes Gebäude (bei Abbruch oder Veränderung: der betroffene Teil). -/
def verfahren (schutzgebiet geschuetzt : Bool) (v : Vorhaben) : Verfahren :=
  if !schutzgebiet then .nichtAnwendbar
  else match v with
    | .nutzungsaenderung => .anzeige
    | .neubau => .gestaltungsregel
    | .instandsetzungVerbesserung => if geschuetzt then .bewilligung else .offen
    | .andereVeraenderung => if geschuetzt then .unzulaessig else .keine
    | .abbruch => if geschuetzt then .unzulaessig else .keine

/-- § 3 Abs 2: Die Bewilligung ist zu erteilen, wenn sich die Maßnahme nicht nachteilig auswirkt und dem Ortsbildkonzept nicht
widerspricht. -/
def erteilung (nachteilig widersprichtKonzept : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht nachteilig) (Wertung.nicht widersprichtKonzept)

/-- Ob ein Eingriff in das äußere Erscheinungsbild eines geschützten Gebäudes zulässig ist (Ra 2021/06/0232). `abs2`: Maßnahme
nach § 3 Abs 2. -/
def eingriffZulaessig (abs2 : Bool) (nachteilig widersprichtKonzept : Wertung) : Wertung :=
  if abs2 then erteilung nachteilig widersprichtKonzept else .nein

/-- Ausgewiesen (entfaltet die Definition, die den Rechtssatz abbildet). **Ra 2021/06/0232:** Keine Maßnahme nach Abs 2, keine Ausnahme von der Erhaltungspflicht, gleich wie sie sich auswirkt. -/
theorem andere_veraenderung_nie_zulaessig (n w : Wertung) : eingriffZulaessig false n w = .nein := rfl

/-- Ausgewiesen (entfaltet die Definition). **Abs 2:** Zulässig ist die Maßnahme genau dann, wenn beides ausgeschlossen ist. -/
theorem erteilung_ja_gdw (n w : Wertung) : eingriffZulaessig true n w = .ja ↔ n = .nein ∧ w = .nein := by
  cases n <;> cases w <;> decide

/-- Folge einer ohne die nötige Bewilligung getätigten Maßnahme (§ 8 Abs 2). `nachtraeglich`: wird eine nachträgliche
Bewilligung erteilt? -/
inductive Folge where
  | bleibt
  | beseitigen
  | wiederErrichten
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 2 Satz 1 und 2. `aufAuftrag`: auf behördlichen Auftrag abgebrochen; Satz 2 erfasst nur „ohne Bewilligung oder
Auftrag“ Abgebrochenes, und was für den Auftragsfall gilt, ist offen. Den Vorbehalt der nachträglichen Bewilligung trägt nur
Satz 1; ob er das Wiedererrichtungsgebot des Satzes 2 verdrängt, ist offen. -/
def folge (abgebrochen aufAuftrag : Bool) (nachtraeglich : Wertung) : Folge :=
  if abgebrochen && aufAuftrag then .offen
  else match nachtraeglich with
  | .ja => if abgebrochen then .offen else .bleibt
  | .nein => if abgebrochen then .wiederErrichten else .beseitigen
  | .offen => .offen

/-- Ausgewiesen: **§ 8 Abs 2:** Ohne nachträgliche Bewilligung Abgebrochenes ist wieder zu errichten, nicht bloß zu beseitigen. -/
theorem abbruch_wiedererrichten :
    folge true false .nein = .wiederErrichten ∧ folge false false .nein = .beseitigen := ⟨rfl, rfl⟩

/-- Ausgewiesen (folgt aus der Definition). **Was nicht bewilligt werden kann, wird rückgängig gemacht** (Lesart: eine nachträgliche Bewilligung wird genau dann
erteilt, wenn der Eingriff zulässig ist): Steht die Unzulässigkeit fest, ist zu beseitigen oder wieder zu errichten. -/
theorem unzulaessiger_eingriff_wird_rueckgaengig (abgebrochen abs2 : Bool) (n w : Wertung)
    (h : n = .ja ∨ w = .ja ∨ abs2 = false) :
    folge abgebrochen false (eingriffZulaessig abs2 n w) = if abgebrochen then .wiederErrichten else .beseitigen := by
  have hz : eingriffZulaessig abs2 n w = .nein := by
    rcases h with rfl | rfl | rfl
    · cases abs2 <;> cases w <;> rfl
    · cases abs2 <;> cases n <;> rfl
    · rfl
  cases abgebrochen <;> simp [hz, folge]

example : folge false false (eingriffZulaessig true .ja .offen) = .beseitigen :=
  unzulaessiger_eingriff_wird_rueckgaengig false true .ja .offen (Or.inl rfl)

/-- Beispiele: je ein Fall für jeden Ausgang. -/
example : verfahren true true .instandsetzungVerbesserung = .bewilligung ∧
    verfahren true true .nutzungsaenderung = .anzeige ∧
    verfahren true true .abbruch = .unzulaessig ∧
    verfahren true false .abbruch = .keine ∧
    verfahren true false .neubau = .gestaltungsregel ∧
    verfahren false true .abbruch = .nichtAnwendbar ∧
    erteilung .nein .nein = .ja ∧ erteilung .nein .offen = .offen ∧ erteilung .ja .offen = .nein ∧
    folge true false .ja = .offen ∧ folge false false .ja = .bleibt ∧ folge false false .offen = .offen ∧ folge true true .nein = .offen ∧
    verfahren true false .instandsetzungVerbesserung = .offen ∧ verfahren true false .andereVeraenderung = .keine := by decide

/-- Beispiel zu `erteilung_ja_gdw` und `andere_veraenderung_nie_zulaessig`. -/
example : eingriffZulaessig true .nein .nein = .ja := (erteilung_ja_gdw _ _).mpr ⟨rfl, rfl⟩

example : eingriffZulaessig false .nein .nein = .nein := andere_veraenderung_nie_zulaessig _ _

end AustrianLawLean.StmkOBG.Bewilligung
