import AustrianLawLean.FeiertagsruheG.Feiertage
import AustrianLawLean.LAG.Ruhezeit
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Welcher Tag zählt wofür: die Feiertagsbegriffe nebeneinander

Fassung: RIS, geltende Fassungen am 24. Dezember 2026, CC BY 4.0: ARG § 7 (`NOR40213419`), Feiertagsruhegesetz 1957 Art 1 § 1
(`NOR40213432`), Schulzeitgesetz 1985 § 2 (`NOR40244978`), Geschäftsordnung für die Gerichte I. und II. Instanz § 25 (`NOR40159490`),
AVG § 33 (`NOR40254631`), BAO § 108 (`NOR12043881`), ZPO § 126 (`NOR40138482`), StPO § 84 (`NOR40124598`), Wechselgesetz 1955 Art 72
(`NOR12025884`), Scheckgesetz 1955 Art 55 (`NOR12025970`), ZPO § 222 (`NOR40124564`), ABGB § 903 (`NOR12018627`). Schulzeit der Länder: Burgenland § 48 (`LBG40024839`), Kärnten § 74
(`LKT40016992`), Niederösterreich § 83 (`LNO40062503`), Oberösterreich § 2 (`LOO40023614`), Salzburg § 2 (`LSB40025996`), Steiermark
§ 2 (`LST40029542`), Tirol § 110 (`LTI40047584`), Vorarlberg § 3 (`LVB40042855`), Wien § 56 (`LWI40015345`).

Zitate:
* **§ 2 Abs 4 Z 2 Schulzeitgesetz 1985:** „die Sonntage und gesetzlichen Feiertage, der Allerseelentag, in jedem Bundesland der Festtag des Landespatrons sowie der Landesfeiertag, wenn ein solcher in dem betreffenden Bundesland arbeitsfrei begangen wird;“
* **§ 222 Abs 1 ZPO:** „Zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren gehemmt.“
* **§ 25 Abs 3 Geschäftsordnung für die Gerichte:** „Als Feiertage im Sinne der §§ 100, 126 und 221 ZPO., des § 30 EO. und des § 84 StPO. gelten die im Feiertagsruhegesetz in seiner jeweiligen Fassung genannten Feiertage.“
* **Art 72 Abs 3 Wechselgesetz 1955:** „Feiertage im Sinne der vorstehenden Absätze sind außer den Sonntagen die nach dem Feiertagsruhegesetz 1957, BGBl. Nr. 153, in der jeweils geltenden Fassung als Feiertage bestimmten Tage; Samstage, der Karfreitag und der 24. Dezember werden den Feiertagen gleichgestellt.“
* **Schulzeit der Länder** (schulfreie Tage der Pflichtschulen):
  * Burgenland: „der Allerseelentag, der 11. November;“
  * Kärnten: „der 19. März, der 10. Oktober und der Allerseelentag“
  * Niederösterreich: „der Allerseelentag, sowie der 15. November (Landesfeiertag);“
  * Oberösterreich: „der Allerseelentag und der 4. Mai;“
  * Steiermark: „der 19. März als Festtag des Landespatrons und der Allerseelentag;“
  * Tirol: „der 19. März (Festtag des Landespatrons),“
  * Wien: „der Allerseelentag sowie der 15. November;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesem Vergleich nicht abgefragt.

## Befunde

* **Gerichte und Feiertagsruhegesetz (`gericht_wie_arbeit`):** Was die Geschäftsordnung der Gerichte „Feiertag“ nennt, sind dieselben Tage
  wie im Arbeitsrecht; der Karfreitag gehört nicht dazu (`karfreitag_getrennt`).
* **Fristen rechnen anders (`fristen_2026`):** Ob eine Frist weiterrückt, hängt vom Verfahren ab: am 24. Dezember im Verwaltungs- und
  Abgabenverfahren und bei Wechsel und Scheck ja, in der Zivil- und Strafprozessordnung nein (`heiligerAbend_getrennt`).
* **Rechtsmittelfristen im Zivilprozess (`rechtsmittelfrist_weihnachten`):** Eine Berufungsfrist, die am 24. oder 31. Dezember 2026 enden
  würde, endet wegen der Hemmung nach § 222 ZPO erst im Jänner 2027; eine vom Gericht gesetzte Frist nicht.
* **Verträge (`vertrag_2026`):** Am Karfreitag ist offen, ob das Fristende rückt, am Samstag kommt es darauf an, ob § 903 ABGB oder das
  Europäische Fristenübereinkommen gilt.
* **Landestage (`landestage_gegen_landarbeit`):** Die schulfreien Landestage sind nicht dieselben wie die sonstigen Feiertage der
  Landarbeit (`AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag`): in Oberösterreich Mai statt Juni, in Salzburg, Tirol und Wien gibt es nur
  den Schultag.

**Annahmen:**

* Der Vergleich fragt je Zweck: Zählt der Tag so wie ein Feiertag (arbeitsfrei nach dem Gesetz, schulfrei, oder Fristende rückt)? Die
  Antworten `jeNachSchulart`, `jeNachGrundlage` und `nichtGenannt` sind verschiedene Ergebnisse.
* Beim Landespatron in Verwaltungs-, Abgaben- und Vertragsfristen ist offen, ob er „gesetzlicher“ bzw. „anerkannter Feiertag“ ist; die
  Bestimmungen nennen ihn nicht.
* Spalte „Zivil- und Strafprozess“ meint das Verschieben des Fristendes (§ 126 ZPO, § 84 StPO). Die Hemmung der Notfristen im
  Rechtsmittelverfahren der ZPO kommt dazu (`AustrianLawLean.ZPO.Fristberechnung125`).
* „Vertrag“: eine Frist zur Abgabe einer Erklärung oder für eine Leistung; „vorbehaltlich gegenteiliger Vereinbarung“ (§ 903 ABGB).
* Die Tage der Länder stehen für die allgemeinbildenden Pflichtschulen (Burgenland, Wien, Kärnten, Niederösterreich, Oberösterreich,
  Salzburg, Steiermark, Tirol, Vorarlberg).

## Nicht modelliert

* Ersatztage, die nur in manchen Jahren frei sind (Salzburg: 25. September, wenn er auf einen Samstag fällt), Allerseelen, Ferien.
* Berufsschulen, Landwirtschaftsschulen, Verordnungen der Bildungsdirektionen und Kollektivverträge.
* § 222 Abs 2 ZPO (Ausnahmen von der Hemmung) steht in `ZPO.Fristberechnung125`; im Außerstreitverfahren gilt § 222 nicht (§ 23 AußStrG,
  `AussStrG.Fristen`). Für die Verfahren vor den Verwaltungsgerichten und Höchstgerichten ist eine Hemmung nicht untersucht.
* Grenzen einzelner Spalten: § 43 LDG gilt nicht für Berufsschullehrpersonen; § 148 Abs 2 StVG gilt für jeden Tag ohne Amtsstunden, nicht nur
  für die genannten; § 210 Abs 3 BAO nimmt Eingangs- und Ausgangsabgaben aus; in der Landarbeit kann der Kollektivvertrag statt der sonstigen
  Feiertage einen Ersatz festlegen (§ 163 Abs 8 LAG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Feiertagsbegriffe in ARG, FRG, SchZG, Geo, AVG, BAO, ZPO, StPO, WechselG, ScheckG, ABGB und den Schulzeitgesetzen der Länder | `gericht_wie_arbeit`, `karfreitag_getrennt`, `heiligerAbend_getrennt`, `rechtsmittelfrist_weihnachten`, `fristen_2026`, `vertrag_2026`, `landestage_gegen_landarbeit`

namespace AustrianLawLean.FeiertagsruheG.Vergleich

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage notfristEndeTag)

/-- Wofür nach dem Tag gefragt wird. -/
inductive Zweck where
  /-- Arbeitsfreier Feiertag nach § 7 Abs 2 ARG und dem Feiertagsruhegesetz. -/
  | arbeit
  /-- Schulfrei an Bundesschulen (§ 2 Abs 4 Schulzeitgesetz 1985). -/
  | schule
  /-- „Feiertag“ bei Gericht (§ 25 Abs 3 Geschäftsordnung: Zustellung, Tagsatzungen, Exekution). -/
  | gericht
  /-- Fristende im Verwaltungsverfahren (§ 33 Abs 2 AVG). -/
  | verwaltungsfrist
  /-- Fristende und Fälligkeit bei Abgaben (§ 108 Abs 3, § 210 Abs 3 BAO). -/
  | abgabenfrist
  /-- Fristende im Zivilprozess (§ 126 Abs 2 ZPO). -/
  | zivilprozessfrist
  /-- Fristende im Strafprozess (§ 84 Abs 1 Z 5 StPO). -/
  | strafprozessfrist
  /-- Wechsel und Scheck (Art 72 Wechselgesetz, Art 55 Scheckgesetz). -/
  | wechselScheck
  /-- Frist aus einem Vertrag (§ 903 ABGB, Europäisches Fristenübereinkommen). -/
  | vertrag
  deriving DecidableEq, Repr

/-- Die Tage, über die man stolpert. -/
inductive Streittag where
  | karfreitag
  | samstag
  | heiligerAbend
  | silvester
  | mariaeEmpfaengnis
  | landespatron
  deriving DecidableEq, Repr

/-- Ob der Tag für den Zweck zählt. -/
inductive Antwort where
  | ja
  | nein
  /-- Offen: ob der Karfreitag nach dem Europäischen Fristenübereinkommen noch zählt. -/
  | offen
  /-- Das Schulzeitgesetz regelt es je nach Schulart verschieden. -/
  | jeNachSchulart
  /-- Es kommt darauf an, ob § 903 ABGB oder das Europäische Fristenübereinkommen gilt. -/
  | jeNachGrundlage
  /-- Die Bestimmung nennt den Tag nicht. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Ja oder nein aus einem Wahrheitswert. -/
def Antwort.ofBool (b : Bool) : Antwort := if b then .ja else .nein

/-- Zählt der Tag für diesen Zweck? -/
def zaehlt : Zweck → Streittag → Antwort
  | .arbeit, .mariaeEmpfaengnis => .ja
  | .arbeit, _ => .nein
  | .gericht, .mariaeEmpfaengnis => .ja
  | .gericht, _ => .nein
  | .schule, .samstag => .jeNachSchulart
  | .schule, _ => .ja
  | .verwaltungsfrist, .silvester => .nein
  | .verwaltungsfrist, .landespatron => .nichtGenannt
  | .verwaltungsfrist, _ => .ja
  | .abgabenfrist, .silvester => .nein
  | .abgabenfrist, .landespatron => .nichtGenannt
  | .abgabenfrist, _ => .ja
  | .zivilprozessfrist, .heiligerAbend => .nein
  | .zivilprozessfrist, .silvester => .nein
  | .zivilprozessfrist, .landespatron => .nein
  | .zivilprozessfrist, _ => .ja
  | .strafprozessfrist, .heiligerAbend => .nein
  | .strafprozessfrist, .silvester => .nein
  | .strafprozessfrist, .landespatron => .nein
  | .strafprozessfrist, _ => .ja
  | .wechselScheck, .silvester => .nein
  | .wechselScheck, .landespatron => .nein
  | .wechselScheck, _ => .ja
  | .vertrag, .karfreitag => .offen
  | .vertrag, .samstag => .jeNachGrundlage
  | .vertrag, .heiligerAbend => .nein
  | .vertrag, .silvester => .nein
  | .vertrag, .mariaeEmpfaengnis => .ja
  | .vertrag, .landespatron => .nichtGenannt

/-- Die Gerichte meinen mit „Feiertag“ dieselben Tage wie das Arbeitsrecht. -/
theorem gericht_wie_arbeit (t : Streittag) : zaehlt .gericht t = zaehlt .arbeit t := by
  cases t <;> rfl

/-- Der Karfreitag: kein Feiertag für die Arbeit, aber schulfrei und für die Verfahrens- und Wechselfristen ein freier Tag. -/
theorem karfreitag_getrennt :
    zaehlt .arbeit .karfreitag = .nein ∧ zaehlt .schule .karfreitag = .ja ∧
    ∀ z, z ≠ .arbeit → z ≠ .gericht → z ≠ .vertrag → zaehlt z .karfreitag = .ja := by
  refine ⟨rfl, rfl, fun z h₁ h₂ h₃ => ?_⟩
  cases z <;> first | rfl | exact absurd rfl h₁ | exact absurd rfl h₂ | exact absurd rfl h₃

/-- Der 24. Dezember verschiebt eine Frist im Verwaltungsverfahren, im Zivil- und Strafprozess nicht. -/
theorem heiligerAbend_getrennt :
    zaehlt .verwaltungsfrist .heiligerAbend = .ja ∧ zaehlt .zivilprozessfrist .heiligerAbend = .nein ∧
    zaehlt .strafprozessfrist .heiligerAbend = .nein := by decide

/-- Der 31. Dezember ist nur schulfrei. -/
theorem silvester_nur_schule (z : Zweck) : zaehlt z .silvester = .ja ↔ z = .schule := by
  cases z <;> simp [zaehlt]

/-- Außerhalb der Schule sagt jede Bestimmung zum 31. Dezember nein; zum Samstag sagt das Schulzeitgesetz je nach Schulart Verschiedenes. -/
theorem silvester_nein_samstag_je_schulart :
    zaehlt .schule .samstag = .jeNachSchulart ∧ ∀ z, z ≠ .schule → zaehlt z .silvester = .nein := by
  refine ⟨rfl, fun z h => ?_⟩
  cases z <;> first | rfl | exact absurd rfl h

/-- Der 8. Dezember zählt für jeden Zweck. -/
theorem mariaeEmpfaengnis_ueberall (z : Zweck) : zaehlt z .mariaeEmpfaengnis = .ja := by
  cases z <;> rfl

/-- Der Landespatron ist schulfrei, sonst nirgends ein Feiertag; Verwaltungs-, Abgaben- und Vertragsrecht nennen ihn nicht. -/
theorem landespatron_nur_schule :
    zaehlt .schule .landespatron = .ja ∧ zaehlt .arbeit .landespatron = .nein ∧
    zaehlt .gericht .landespatron = .nein ∧ zaehlt .verwaltungsfrist .landespatron = .nichtGenannt ∧
    zaehlt .abgabenfrist .landespatron = .nichtGenannt ∧ zaehlt .zivilprozessfrist .landespatron = .nein ∧
    zaehlt .strafprozessfrist .landespatron = .nein ∧ zaehlt .wechselScheck .landespatron = .nein ∧
    zaehlt .vertrag .landespatron = .nichtGenannt := by decide

/-- Ein Beispieltag aus dem Jahr 2026 je Streittag (der Landespatron hat keinen gemeinsamen Tag). -/
def beispiel2026 : Streittag → Option Datum
  | .karfreitag => some ⟨2026, 4, 3⟩
  | .samstag => some ⟨2026, 12, 19⟩
  | .heiligerAbend => some ⟨2026, 12, 24⟩
  | .silvester => some ⟨2026, 12, 31⟩
  | .mariaeEmpfaengnis => some ⟨2026, 12, 8⟩
  | .landespatron => none

/-- Die Spalte „Arbeit“ ist die Feiertagsliste des Feiertagsruhegesetzes, die Spalten der Verwaltung und des Zivilprozesses sind die
    freien Tage der Fristenrechnung (`Grundlagen.Fristende`). -/
theorem fristen_2026 (s : Streittag) (d : Datum) (h : beispiel2026 s = some d) :
    zaehlt .arbeit s = Antwort.ofBool (AustrianLawLean.FeiertagsruheG.Feiertage.istFeiertag d) ∧
    zaehlt .verwaltungsfrist s = Antwort.ofBool (Regel.avg33.frei (argKalender .offen) true d.toTag) ∧
    zaehlt .zivilprozessfrist s = Antwort.ofBool (Regel.zpo126.frei (argKalender .offen) true d.toTag) := by
  cases s <;> simp only [beispiel2026, Option.some.injEq, reduceCtorEq] at h <;> subst h <;> decide +kernel

/-- Die Vertragsspalte folgt aus den beiden Regeln: § 903 ABGB (`abgb903`) und dem Europäischen Fristenübereinkommen (`art5`), das beim
    Karfreitag mit und ohne ihn gerechnet wird. Karfreitag: offen; Samstag: je nach Regel; 24. und 31. Dezember: nein; 8. Dezember: ja. -/
theorem vertrag_2026 :
    zaehlt .vertrag .karfreitag = .offen ∧ zaehlt .vertrag .samstag = .jeNachGrundlage ∧
    zaehlt .vertrag .heiligerAbend = .nein ∧ zaehlt .vertrag .silvester = .nein ∧
    zaehlt .vertrag .mariaeEmpfaengnis = .ja ∧
    (Regel.abgb903.frei (argKalender .offen) true (tagNr 2026 4 3) = false ∧
      Regel.art5.frei (argKalender .offen) false (tagNr 2026 4 3) = false ∧
      Regel.art5.frei (argKalender .offen) true (tagNr 2026 4 3) = true) ∧
    (Regel.abgb903.frei (argKalender .offen) true (tagNr 2026 12 19) = false ∧
      Regel.art5.frei (argKalender .offen) true (tagNr 2026 12 19) = true) ∧
    (Regel.abgb903.frei (argKalender .offen) true (tagNr 2026 12 24) = false ∧
      Regel.art5.frei (argKalender .offen) true (tagNr 2026 12 24) = false ∧
      Regel.abgb903.frei (argKalender .offen) true (tagNr 2026 12 31) = false ∧
      Regel.art5.frei (argKalender .offen) true (tagNr 2026 12 31) = false ∧
      Regel.abgb903.frei (argKalender .offen) true (tagNr 2026 12 8) = true ∧
      Regel.art5.frei (argKalender .offen) true (tagNr 2026 12 8) = true) := by decide +kernel

/-- Zivilprozess zu Weihnachten: Die Berufung nach Zustellung am 26. November 2026 liefe rechnerisch am 24. Dezember ab; wegen der Hemmung
    nach § 222 ZPO endet sie am 7. Jänner 2027, bei Zustellung am 3. Dezember (rechnerisch 31. Dezember) am 14. Jänner 2027. Eine vom
    Gericht gesetzte Frist endet am 24. bzw. 31. Dezember selbst. Bei Ausnahmen des § 222 Abs 2 (Beispiel: einstweilige Verfügung) bleibt
    auch die Rechtsmittelfrist beim 24. Dezember. -/
theorem rechtsmittelfrist_weihnachten :
    notfristEndeTag (argKalender .offen) .berufung Notfristlage.gewoehnlich (tagNr 2026 11 26) 28 = tagNr 2027 1 7 ∧
    notfristEndeTag (argKalender .offen) .berufung Notfristlage.gewoehnlich (tagNr 2026 12 3) 28 = tagNr 2027 1 14 ∧
    notfristEndeTag (argKalender .offen) .berufung Notfristlage.ohneHemmung (tagNr 2026 11 26) 28 = tagNr 2026 12 24 ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2026 12 24) = .am (tagNr 2026 12 24) ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2026 12 31) = .am (tagNr 2026 12 31) := by decide +kernel

/-! ## Die schulfreien Landestage -/

/-- Die schulfreien Tage je Bundesland als (Monat, Tag), die es nur dort gibt. -/
def landesSchultage : Bundesland → List (Nat × Nat)
  | .burgenland => [(11, 11)]
  | .kaernten => [(3, 19), (10, 10)]
  | .niederoesterreich => [(11, 15)]
  | .oberoesterreich => [(5, 4)]
  | .salzburg => [(9, 24)]
  | .steiermark => [(3, 19)]
  | .tirol => [(3, 19)]
  | .vorarlberg => [(3, 19)]
  | .wien => [(11, 15)]

/-- Ist der Tag im Bundesland ein schulfreier Landestag der Pflichtschulen? -/
def schulfreiLandestag (land : Bundesland) (d : Datum) : Bool := (landesSchultage land).contains (d.monat, d.tag)

/-- Die Tage, wie sie in den zitierten Bestimmungen stehen, als (Monat, Tag). -/
theorem landestage_tabelle :
    landesSchultage .burgenland = [(11, 11)] ∧ landesSchultage .kaernten = [(3, 19), (10, 10)] ∧
    landesSchultage .niederoesterreich = [(11, 15)] ∧ landesSchultage .oberoesterreich = [(5, 4)] ∧
    landesSchultage .salzburg = [(9, 24)] ∧ landesSchultage .steiermark = [(3, 19)] ∧ landesSchultage .tirol = [(3, 19)] ∧
    landesSchultage .vorarlberg = [(3, 19)] ∧ landesSchultage .wien = [(11, 15)] := by decide

/-- Jedes Land hat einen oder zwei solche Tage, Kärnten als einziges zwei. -/
theorem landestage_anzahl (l : Bundesland) :
    (landesSchultage l).length = if l = .kaernten then 2 else 1 := by
  cases l <;> rfl

/-- Keiner dieser Tage liegt 2026 auf einem Feiertag des Feiertagsruhegesetzes. -/
theorem landestage_2026_kein_feiertag (l : Bundesland) :
    ∀ md ∈ landesSchultage l, AustrianLawLean.FeiertagsruheG.Feiertage.istFeiertag ⟨2026, md.1, md.2⟩ = false := by
  cases l <;> decide +kernel

/-- Schultag gegen Landarbeit: In Oberösterreich ist der 4. Mai schulfrei, der sonstige Feiertag der Landarbeit aber der 29. Juni; in
    Salzburg, Tirol und Wien hat die Landarbeit keinen solchen Tag; in der Steiermark kennt sie zusätzlich den 29. Juni. -/
theorem landestage_gegen_landarbeit :
    schulfreiLandestag .oberoesterreich ⟨2026, 5, 4⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .oberoesterreich false ⟨2026, 5, 4⟩ = some false ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .oberoesterreich false ⟨2026, 6, 29⟩ = some true ∧
    schulfreiLandestag .oberoesterreich ⟨2026, 6, 29⟩ = false ∧
    schulfreiLandestag .salzburg ⟨2026, 9, 24⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .salzburg false ⟨2026, 9, 24⟩ = some false ∧
    schulfreiLandestag .tirol ⟨2026, 3, 19⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .tirol false ⟨2026, 3, 19⟩ = some false ∧
    schulfreiLandestag .wien ⟨2026, 11, 15⟩ = true ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .wien false ⟨2026, 11, 15⟩ = some false ∧
    AustrianLawLean.LAG.Ruhezeit.sonstigerFeiertag .steiermark false ⟨2026, 6, 29⟩ = some true ∧
    schulfreiLandestag .steiermark ⟨2026, 6, 29⟩ = false := by decide +kernel

end AustrianLawLean.FeiertagsruheG.Vergleich
