import AustrianLawLean.StGG.Geheimnis

/-!
# Beschlagnahme von Briefen, Auskunft über Daten und Überwachung von Nachrichten: Zuständigkeit (§§ 134, 135, 137, 138 StPO)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975 (BGBl. Nr. 631/1975).

Zitate (wörtlich):

* **§ 134 StPO** (`NOR40258330`): die „Beschlagnahme von Briefen“ ist „das Öffnen und Zurückbehalten von Telegrammen, Briefen oder anderen Sendungen, die der Beschuldigte abschickt oder die an ihn gerichtet werden“; […] die „Überwachung von Nachrichten“ ist „das Überwachen von Nachrichten und Informationen, die von einer natürlichen Person über ein Kommunikationsnetz (§ 4 Z 1 TKG 2021) oder einen Dienst der Informationsgesellschaft (§ 1 Abs. 1 Z 2 des Notifikationsgesetzes) gesendet, übermittelt oder empfangen werden“. (Z 3a ist durch den VfGH aufgehoben, BGBl. I Nr. 113/2019.)
* **§ 135 Abs 1 StPO** (`NOR40258331`): „Beschlagnahme von Briefen ist zulässig, wenn sie zur Aufklärung einer vorsätzlich begangenen Straftat, die mit mehr als einjähriger Freiheitsstrafe bedroht ist, erforderlich ist.“
* **§ 135 Abs 1a StPO:** „Auskunft über Stammdaten und Auskunft über Zugangsdaten sind zulässig, wenn sie zur Aufklärung eines konkreten Verdachts einer Straftat erforderlich erscheinen.“
* **§ 135 Abs 2 und 3 StPO** (Auskunft über Daten einer Nachrichtenübermittlung, Überwachung von Nachrichten): nur genannt (Voraussetzungen in mehreren Fällen, nicht modelliert; Abs 3 Z 3: „wenn dies zur Aufklärung einer vorsätzlich begangenen Straftat, die mit Freiheitsstrafe von mehr als einem Jahr bedroht ist, erforderlich erscheint oder die Aufklärung oder Verhinderung von im Rahmen einer kriminellen oder terroristischen Vereinigung […] begangenen oder geplanten Straftaten ansonsten wesentlich erschwert wäre und […]“).
* **§ 137 Abs 1 StPO** (`NOR40258333`): „Eine Auskunft über Stammdaten nach § 135 Abs. 1a erster Fall ist auf Ersuchen von Kriminalpolizei, Staatsanwaltschaft oder Gericht zu erteilen. Eine Auskunft über Zugangsdaten nach § 135 Abs. 1a zweiter Fall sowie eine Anlassdatenspeicherung nach § 135 Abs. 2b ist von der Staatsanwaltschaft anzuordnen (§ 102). Die übrigen Ermittlungsmaßnahmen nach den §§ 135 bis 136 sind von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen, wobei das Eindringen in Räume nach § 136 Abs. 2 jeweils im Einzelnen einer gerichtlichen Bewilligung bedarf.“
* **§ 138 Abs 5 StPO** (`NOR40258337`): „Nach Beendigung einer Ermittlungsmaßnahme nach § 135 Abs. 1a zweiter Fall und Abs. 2b hat die Staatsanwaltschaft ihre Anordnung, in den übrigen Fällen von Ermittlungsmaßnahmen nach den §§ 135 bis 136 samt deren gerichtlicher Bewilligung, dem Beschuldigten und den von der Durchführung der Ermittlungsmaßnahme Betroffenen unverzüglich zuzustellen. Die Zustellung kann jedoch aufgeschoben werden, solange durch sie der Zweck dieses oder eines anderen Verfahrens gefährdet wäre.“

## Rechtsprechung

* **VfGH G72/2019 ua, 11. 12. 2019** (siehe `StGG.Hausrecht`): § 134 Z 3a und § 135a StPO idF BGBl I 27/2018 (Überwachung verschlüsselter Nachrichten, „Bundestrojaner“) als verfassungswidrig aufgehoben; die geltende Fassung des § 134 enthält Z 3a nicht mehr (Anmerkung im RIS-Text: „Z 3a aufgehoben durch VfGH, BGBl. I Nr. 113/2019“).
* **OGH RS0075214, RS0075294** (siehe `StGG.Geheimnis`): Die §§ 149a ff StPO (heute §§ 134 ff) seien die gesetzliche Ausnahmeregelung zum Fernmeldegeheimnis.

## Modell

* **Zuständigkeit als geschlossene Liste (`Zustaendigkeit`, `zustaendigkeit`):** Nach § 137 Abs 1 gibt es drei Arten: Auskunft auf Ersuchen von Kriminalpolizei, Staatsanwaltschaft oder Gericht (Stammdaten), Anordnung der Staatsanwaltschaft (Zugangsdaten) und Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung (die übrigen Maßnahmen: Briefe, Daten einer Nachrichtenübermittlung, Überwachung von Nachrichten).
* **Prüfung (`pruefe`):** Form (Ersuchen, Anordnung oder Anordnung mit Bewilligung) und Voraussetzung der Maßnahme; bei der Beschlagnahme von Briefen rechnet das Modell die Voraussetzung des § 135 Abs 1 aus (vorsätzlich, mit **mehr als** einjähriger Freiheitsstrafe bedroht, `mehrAlsEinJahr`: genau 12 Monate genügen nicht, 13 Monate schon). Bei den übrigen Maßnahmen ist die Voraussetzung (`erforderlich`) eine **Wertung des Aufrufers**; die Voraussetzungen des § 135 Abs 2 und 3 (mehrere alternative Fälle) sind nicht im Einzelnen modelliert, ein Mangel der Voraussetzung kann daher bei ihnen nicht aus der Strafdrohung abgeleitet werden.
* **Brücke zu Art 10 und 10a (`befehlAusStPO`):** Die Anordnung der Staatsanwaltschaft mit gerichtlicher Bewilligung gilt als „richterlicher Befehl“ der Art 10 und 10a StGG (**Lesart**, nicht Rechtssatz; die Verfassungsbestimmungen sagen „richterlicher Befehl“, die StPO „gerichtliche Bewilligung“ und Anordnung der Staatsanwaltschaft).
* **Zustellung nach Beendigung (`zustellungGenuegt`):** § 138 Abs 5: unverzüglich zuzustellen, Aufschub, „solange durch sie der Zweck dieses oder eines anderen Verfahrens gefährdet wäre“ (Wertungen, Kleene-„oder“).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `erforderlich`, `zustellungUnverzueglich`, `aufschubGeboten` sind `Wertung` mit der Voreinstellung `offen`. **Offen ist nie zulässig** (`offen_nicht_zulaessig`); ein feststehender Mangel der Form schlägt das Offen der Voraussetzung (`form_mangel_schlaegt_offen`).

## Befunde

* **Auch Daten, die Art 10a nicht schützt, brauchen nach der StPO eine gerichtliche Bewilligung (`verkehrsdaten_trotzdem_bewilligung`):** Die Auskunft über Daten einer Nachrichtenübermittlung (Verkehrsdaten) fällt nach der Rechtsprechung nicht in Art 10a (`StGG.Geheimnis.verkehrsdaten_nicht_art10a`), verlangt aber nach § 137 Abs 1 eine Anordnung mit Bewilligung. Die StPO ist hier strenger als der Verfassungstext.
* **Stammdaten brauchen keinen Befehl:** Auf Ersuchen von Kriminalpolizei, Staatsanwaltschaft oder Gericht (`stammdaten_ersuchen`).
* **Die Schwelle „mehr als einjährig“ liegt bei 13 Monaten (`schwelle_beidseitig`):** Die Strafdrohung ist die Obergrenze der angedrohten Freiheitsstrafe in Monaten.

## Nicht modelliert

* Die Voraussetzungen des § 135 Abs 2, 2a, 2b, 3 im Einzelnen, optische und akustische Überwachung (§ 136), der Inhalt der Anordnung (§ 138 Abs 1), die Mitwirkung der Anbieter (§ 138 Abs 2 und 3), die Prüfung und Verwertung der Ergebnisse (§ 138 Abs 4, §§ 140, 144), die Befristung (§ 137 Abs 3).
* Die Überwachung, die die Kriminalpolizei „von sich aus“ durchführen kann (§ 137 Abs 1 erster Satz, § 136 Abs 1 Z 1; § 136 nicht gelesen).
* Sicherstellung von Datenträgern (siehe `StPO.Sicherstellung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Ueberwachung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGG

/-- Die Maßnahmen des 5. Abschnitts, soweit modelliert. -/
inductive Massnahme where
  /-- Beschlagnahme von Briefen (§ 135 Abs 1). -/
  | briefBeschlagnahme
  /-- Auskunft über Stammdaten (§ 135 Abs 1a erster Fall). -/
  | stammdatenAuskunft
  /-- Auskunft über Zugangsdaten (§ 135 Abs 1a zweiter Fall). -/
  | zugangsdatenAuskunft
  /-- Auskunft über Daten einer Nachrichtenübermittlung (§ 135 Abs 2), etwa Verkehrsdaten. -/
  | verkehrsdatenAuskunft
  /-- Überwachung von Nachrichten (§ 135 Abs 3). -/
  | nachrichtenUeberwachung
  deriving DecidableEq, Repr

/-- Wer muss mitwirken? Die drei Arten des § 137 Abs 1 (geschlossene Liste). -/
inductive Zustaendigkeit where
  /-- Auf Ersuchen von Kriminalpolizei, Staatsanwaltschaft oder Gericht. -/
  | ersuchen
  /-- Anordnung der Staatsanwaltschaft. -/
  | anordnungStaatsanwaltschaft
  /-- Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung. -/
  | anordnungMitBewilligung
  deriving DecidableEq, Repr

/-- § 137 Abs 1: Wer ist für die Maßnahme zuständig? -/
def zustaendigkeit : Massnahme → Zustaendigkeit
  | .stammdatenAuskunft => .ersuchen
  | .zugangsdatenAuskunft => .anordnungStaatsanwaltschaft
  | _ => .anordnungMitBewilligung

/-- „mehr als einjähriger Freiheitsstrafe“: Die Strafdrohung (Obergrenze in Monaten) übersteigt zwölf Monate. -/
def mehrAlsEinJahr (strafdrohungMonate : Nat) : Bool := decide (12 < strafdrohungMonate)

/-- Die Lage einer Maßnahme nach den §§ 134, 135. -/
structure Lage where
  /-- Die Maßnahme. -/
  massnahme : Massnahme
  /-- Auf Ersuchen von Kriminalpolizei, Staatsanwaltschaft oder Gericht (Tatsache). -/
  ersuchen : Bool := false
  /-- Die Staatsanwaltschaft hat angeordnet (Tatsache). -/
  angeordnet : Bool := false
  /-- Das Gericht hat bewilligt (Tatsache). -/
  bewilligt : Bool := false
  /-- Die Straftat ist vorsätzlich begangen (Tatsache; nur für die Beschlagnahme von Briefen modelliert). -/
  vorsaetzlich : Bool := false
  /-- Obergrenze der Freiheitsstrafe in Monaten (nur für die Beschlagnahme von Briefen modelliert). -/
  strafdrohungMonate : Nat := 0
  /-- Die Voraussetzung der Maßnahme liegt vor (`erforderlich ist`, `erforderlich erscheinen`, Fälle des Abs 2 und 3): Wertung des Aufrufers. -/
  erforderlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Woran die Maßnahme scheitert. -/
inductive Mangel where
  /-- Die Form (Ersuchen, Anordnung, Bewilligung) fehlt. -/
  | formFehlt
  /-- Die Voraussetzung fehlt (bei Briefen: nicht vorsätzlich oder keine mehr als einjährige Strafdrohung, oder `erforderlich = nein`). -/
  | voraussetzungFehlt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig (grund : Mangel)
  /-- Nicht entschieden: weder zulässig noch unzulässig. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Anordnung mit gerichtlicher Bewilligung gilt als „richterlicher Befehl“ der Art 10 und 10a StGG (Lesart des Modells). -/
def befehlAusStPO (l : Lage) : Bool := l.angeordnet && l.bewilligt

/-- Ist die Form des § 137 Abs 1 gewahrt? -/
def formGewahrt (l : Lage) : Bool :=
  match zustaendigkeit l.massnahme with
  | .ersuchen => l.ersuchen
  | .anordnungStaatsanwaltschaft => l.angeordnet
  | .anordnungMitBewilligung => l.angeordnet && l.bewilligt

/-- Die Voraussetzung der Maßnahme: bei Briefen wird die Strafdrohung gerechnet (vorsätzlich und mehr als ein Jahr), sonst die Wertung `erforderlich`. -/
def voraussetzung (l : Lage) : Wertung :=
  match l.massnahme with
  | .briefBeschlagnahme =>
    if l.vorsaetzlich = true ∧ mehrAlsEinJahr l.strafdrohungMonate = true then l.erforderlich else .nein
  | _ => l.erforderlich

/-- Die Prüfung: ein feststehender Mangel der Form, dann der Voraussetzung, schlägt das Offen; sonst zulässig bei `ja`, sonst offen. -/
def pruefe (l : Lage) : Ergebnis :=
  if formGewahrt l = false then .unzulaessig .formFehlt
  else match voraussetzung l with
    | .nein => .unzulaessig .voraussetzungFehlt
    | .ja => .zulaessig
    | .offen => .offen

/-- Die Lage in der Sprache von Art 10 und 10a StGG für `StGG.Geheimnis.pruefe`: Der Staat handelt, der Befehl ist die Anordnung mit Bewilligung (Lesart), die gesetzliche Grundlage ist die Wertung der StPO-Prüfung (`ja` bei zulässig, `nein` bei unzulässig, sonst `offen`). -/
def geheimnisLage (l : Lage) (daten : Geheimnis.Datenart) : Geheimnis.Lage :=
  { akteur := .staat, daten := daten, richterlicherBefehl := befehlAusStPO l,
    gesetzlicheGrundlage := match pruefe l with
      | .zulaessig => .ja
      | .unzulaessig _ => .nein
      | .offen => .offen }

/-- § 138 Abs 5: Die Zustellung nach Beendigung genügt, wenn sie unverzüglich erfolgt oder der Aufschub geboten ist (Zweck des Verfahrens gefährdet): Kleene-„oder“. -/
def zustellungGenuegt (zustellungUnverzueglich aufschubGeboten : Wertung) : Wertung :=
  Wertung.oder zustellungUnverzueglich aufschubGeboten

/-! ## Sätze -/

/-- **Satz (Offen ist nie zulässig):** Ist das Ergebnis `offen`, ist es weder zulässig noch unzulässig. Das ist eine Setzung des Modells (folgt aus der Definition), kein Befund aus dem Gesetz. -/
theorem offen_nicht_zulaessig (l : Lage) (h : pruefe l = .offen) :
    pruefe l ≠ .zulaessig ∧ (∀ m, pruefe l ≠ .unzulaessig m) := by
  rw [h]; exact ⟨by simp, fun m => by simp⟩

/-- **Satz (Form-Mangel schlägt Offen):** Fehlt die Form (etwa die gerichtliche Bewilligung), ist die Maßnahme unzulässig, auch wenn die Voraussetzung offen ist. -/
theorem form_mangel_schlaegt_offen (l : Lage) (h : formGewahrt l = false) : pruefe l = .unzulaessig .formFehlt := by
  simp [pruefe, h]

/-- **Satz (Verkehrsdaten trotzdem mit Bewilligung):** Die Auskunft über Daten einer Nachrichtenübermittlung braucht Anordnung und Bewilligung, obwohl Verkehrsdaten nach der Rechtsprechung nicht von Art 10a geschützt sind. -/
theorem verkehrsdaten_trotzdem_bewilligung (l : Lage) (h : l.massnahme = .verkehrsdatenAuskunft) (hb : l.bewilligt = false) :
    pruefe l = .unzulaessig .formFehlt := by
  apply form_mangel_schlaegt_offen
  simp [formGewahrt, zustaendigkeit, h, hb]

/-- **Satz (Stammdaten auf Ersuchen):** Die Auskunft über Stammdaten braucht weder Anordnung noch Bewilligung, nur das Ersuchen. -/
theorem stammdaten_ersuchen (l : Lage) (h : l.massnahme = .stammdatenAuskunft) (he : l.ersuchen = true)
    (hv : l.erforderlich = .ja) : pruefe l = .zulaessig := by
  simp [pruefe, formGewahrt, zustaendigkeit, voraussetzung, h, he, hv]

/-- **Satz (Schwelle beidseitig):** Genau zwölf Monate sind nicht „mehr als einjährig“, dreizehn Monate schon. -/
theorem schwelle_beidseitig : mehrAlsEinJahr 12 = false ∧ mehrAlsEinJahr 13 = true := by decide

/-- **Satz (Briefe: Strafdrohung entscheidet):** Bei einer Straftat mit Strafdrohung von höchstens einem Jahr ist die Beschlagnahme von Briefen unzulässig (bei vorhandener Form), auch wenn die Erforderlichkeit `ja` ist. -/
theorem brief_schwelle (l : Lage) (h : l.massnahme = .briefBeschlagnahme) (hf : formGewahrt l = true)
    (hs : l.strafdrohungMonate ≤ 12) : pruefe l = .unzulaessig .voraussetzungFehlt := by
  have : mehrAlsEinJahr l.strafdrohungMonate = false := by simp [mehrAlsEinJahr]; omega
  simp [pruefe, hf, voraussetzung, h, this]

/-- **Satz (Anschluss an Art 10a):** Hat die Auskunft über Daten einer Nachrichtenübermittlung keine Bewilligung, ist sie nach der StPO unzulässig; für Inhaltsdaten wäre dann auch Art 10a verletzt (Staat, kein Befehl, gesetzliche Grundlage `nein`). -/
theorem ohne_bewilligung_art10a_verletzt (l : Lage) (h : l.massnahme = .nachrichtenUeberwachung) (hb : l.bewilligt = false) :
    Geheimnis.pruefe (geheimnisLage l .nachrichtInhalt) = .verletzt := by
  have hf : formGewahrt l = false := by simp [formGewahrt, zustaendigkeit, h, hb]
  have hp := form_mangel_schlaegt_offen l hf
  simp [Geheimnis.pruefe, geheimnisLage, hp, befehlAusStPO, hb, Geheimnis.Datenart.schutz, Geheimnis.befehlsweg,
    Geheimnis.verhaftungsweg, Geheimnis.kriegsweg]

/-- **Satz (Zustellung nach Beendigung):** Ist die Zustellung nicht unverzüglich (`nein`) und der Aufschub nicht geboten (`nein`), genügt sie nicht; ist eines `ja`, genügt sie; sonst offen. -/
theorem zustellung_ausgaenge :
    zustellungGenuegt .nein .nein = .nein ∧ zustellungGenuegt .ja .nein = .ja ∧ zustellungGenuegt .nein .ja = .ja ∧
    zustellungGenuegt .offen .nein = .offen := by decide

/-! ## Beispiele -/

/-- Beispiel (Überwachung von Nachrichten): Anordnung mit Bewilligung und Voraussetzung `ja`: zulässig; Anordnung ohne Bewilligung: unzulässig (Form); Voraussetzung offen: offen. Für Inhaltsdaten ergibt `geheimnisLage` den Weg des richterlichen Befehls. -/
example :
    pruefe { massnahme := .nachrichtenUeberwachung, angeordnet := true, bewilligt := true, erforderlich := .ja } = .zulaessig ∧
    pruefe { massnahme := .nachrichtenUeberwachung, angeordnet := true, erforderlich := .ja } = .unzulaessig .formFehlt ∧
    pruefe { massnahme := .nachrichtenUeberwachung, angeordnet := true, bewilligt := true } = .offen ∧
    Geheimnis.pruefe (geheimnisLage { massnahme := .nachrichtenUeberwachung, angeordnet := true, bewilligt := true, erforderlich := .ja } .nachrichtInhalt) =
      .zulaessig .richterlicherBefehl := by decide

/-- Beispiel (Briefe, Schwelle beidseitig): Vorsätzliche Tat mit Strafdrohung von 12 Monaten: unzulässig; von 13 Monaten: zulässig (mit Anordnung und Bewilligung und Erforderlichkeit); nicht vorsätzlich: unzulässig. -/
example :
    pruefe { massnahme := .briefBeschlagnahme, angeordnet := true, bewilligt := true, vorsaetzlich := true, strafdrohungMonate := 12, erforderlich := .ja } =
      .unzulaessig .voraussetzungFehlt ∧
    pruefe { massnahme := .briefBeschlagnahme, angeordnet := true, bewilligt := true, vorsaetzlich := true, strafdrohungMonate := 13, erforderlich := .ja } =
      .zulaessig ∧
    pruefe { massnahme := .briefBeschlagnahme, angeordnet := true, bewilligt := true, strafdrohungMonate := 13, erforderlich := .ja } =
      .unzulaessig .voraussetzungFehlt := by decide

/-- Beispiel (Stammdaten und Zugangsdaten): Stammdaten auf Ersuchen: zulässig; Zugangsdaten ohne Anordnung: unzulässig. -/
example :
    pruefe { massnahme := .stammdatenAuskunft, ersuchen := true, erforderlich := .ja } = .zulaessig ∧
    pruefe { massnahme := .zugangsdatenAuskunft, ersuchen := true, erforderlich := .ja } = .unzulaessig .formFehlt := by decide

end AustrianLawLean.StPO.Ueberwachung
