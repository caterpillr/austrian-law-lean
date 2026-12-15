import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Burgenländische Gemeindewahlordnung 1992: Wahlrecht, Wohnsitz, Ausschluss und Wählbarkeit (§§ 16 bis 19a GWO Bgld)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Gemeindewahlordnung 1992 –
GWO Bgld, LGBl.Nr. 54/1992, zuletzt geändert durch LGBl.Nr. 92/2021 (Gesetzesnummer `10000304`), Fassung vom 15. Dezember 2026. Dokumentnummern (NOR): § 16
`LBG40024267`, § 17 `LBG40002783`, § 18 `LBG40027742`, § 19 `LBG40024269`, § 19a `LBG40027743`.

Zitate:
* **§ 16 Abs 1 GWO Bgld:** „Zur Wahl des Gemeinderats und des Bürgermeisters wahlberechtigt sind alle Personen, die die
  österreichische Staatsbürgerschaft besitzen oder einem anderen Mitgliedstaat der Europäischen Union angehören, sofern sie am
  Wahltag das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in der Gemeinde ihren Wohnsitz (§ 17)
  haben. Für Angehörige eines Mitgliedstaates der Europäischen Union gilt die Wahlberechtigung nur, sofern sie nach den
  Bestimmungen des Burgenländischen Wählerevidenz-Gesetzes, LGBl. Nr. 5/1996, in der jeweils geltenden Fassung, in die
  Gemeinde-Wählerevidenz eingetragen sind.“
* **§ 16 Abs 2 GWO Bgld (Satz 1):** „Ob die Voraussetzungen der österreichischen Staatsbürgerschaft, der Eintragung von
  Angehörigen eines anderen Mitgliedstaates der Europäischen Union in die Gemeinde-Wählerevidenz, des Nichtausschlusses vom
  Wahlrecht und des Wohnsitzes vorliegen, ist nach dem Stichtag (§ 3) zu beurteilen.“
* **§ 17 Abs 1 GWO Bgld:** „Der Wohnsitz einer Person im Sinne dieses Gesetzes ist jedenfalls an dem Ort begründet, an dem sie
  ihren Hauptwohnsitz hat.“
* **§ 17 Abs 2 GWO Bgld:** „Ein Wohnsitz im Sinne dieses Gesetzes ist auch an dem Ort begründet, an dem sich die Person in der
  erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat, diesen zu einem Mittelpunkt ihrer
  wirtschaftlichen, beruflichen, familiären oder gesellschaftlichen Lebensverhältnisse zu machen, wobei zumindest zwei dieser
  Kriterien erfüllt sein müssen.“
* **§ 17 Abs 3 GWO Bgld:** „Ein Wohnsitz gilt jedenfalls dann nicht als begründet, wenn 1. der Aufenthalt a) bloß der Erholung
  oder Wiederherstellung der Gesundheit dient, b) lediglich zu Urlaubszwecken gewählt wurde oder c) aus anderen Gründen
  offensichtlich nur vorübergehend ist; oder 2. die Person in der Gemeinde nach melderechtlichen Vorschriften nicht gemeldet ist.“
* **§ 18 Abs 1 GWO Bgld (Eingang und Z 1 bis 4):** „Wer durch ein inländisches Gericht wegen einer 1. nach dem 14., 15., 16., 17.,
  18., 24. oder 25. Abschnitt des Besonderen Teils des Strafgesetzbuches – StGB … strafbaren Handlung, 2. strafbaren Handlung gemäß
  §§ 278a bis 278e StGB, 3. strafbaren Handlung gemäß dem Verbotsgesetz 1947 …, 4. in Zusammenhang mit einer Wahl … begangenen
  strafbaren Handlung nach dem 22. Abschnitt des Besonderen Teils des StGB zu einer nicht bedingt nachgesehenen Freiheitsstrafe von
  mindestens einem Jahr oder wegen einer sonstigen mit Vorsatz begangenen strafbaren Handlung zu einer nicht bedingt nachgesehenen
  Freiheitsstrafe von mehr als fünf Jahren rechtskräftig verurteilt wird, kann vom Gericht … unter Zugrundelegung der Umstände des
  Einzelfalls vom Wahlrecht zum Gemeinderat und zum Bürgermeister ausgeschlossen werden.“
* **§ 19 Abs 1 GWO Bgld:** „Zum Gemeinderat wählbar sind alle Personen, die die österreichische Staatsbürgerschaft besitzen, oder
  einem anderen Mitgliedstaat der Europäischen Union angehören, sofern sie am Wahltag das 18. Lebensjahr vollendet haben, vom
  Wahlrecht oder von der Wählbarkeit nicht ausgeschlossen sind (§§ 18 und 19a) und in der Gemeinde ihren Wohnsitz (§ 17) haben.“
* **§ 19a Abs 1 GWO Bgld (Eingang):** „Von der Wählbarkeit ausgeschlossen ist, wer durch ein inländisches Gericht wegen einer oder
  mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig 1. zu einer
  nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein
  Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt
  wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu §§ 16 bis 19a ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Das Wahlalter am Wahltag selbst (`wahlalter_grenze`):** Nach dem Wortlaut „am Wahltag … vollendet“ ist das 16. Lebensjahr mit
  dem Geburtstag vollendet, der Tag nach dem Wahltag reicht nicht. Im Vergleich mit § 19 Abs 1 Z 1 des Salzburger Gesetzes
  (`SbgGWO.Wahlrecht`, dort bis zum Ende des Tages der Wahl) ist das ein Tag Unterschied; die Vergleichssätze stehen in
  `Fragen/Gemeindewahl`.
* **Wohnsitz ist nicht gleich Hauptwohnsitz (`wohnsitz_mittelpunkt`):** Ein Wohnsitz kann auch
  ohne Hauptwohnsitz bestehen, wenn die Absicht besteht und mindestens zwei der vier Lebensbereiche zusammentreffen. Der Ausschluss
  des § 17 Abs 3 (Erholung, Urlaub, offensichtlich vorübergehend, nicht gemeldet) gilt auch dann.
* **Der Ausschluss vom Wahlrecht ist Ermessen des Gerichts (`ausschluss_grenzen`):** Die Voraussetzungen sind
  Grenzen (ein Jahr unbedingt bei den Delikten der Z 1 bis 4, mehr als fünf Jahre sonst), das Gericht kann aber ausschließen. Das
  Modell macht daraus keine Wertung: Ob es ausgeschlossen hat, ist eine Tatsache.

## Annahmen (Lesarten)

(1) „am Wahltag das 16. Lebensjahr vollendet“ (§ 16 Abs 1): Vollendung mit dem Beginn des Geburtstags (`Datum.vollendetAmAnfang`,
§ 903 Satz 1 ABGB); Lesart: Die Rechtsprechung ist hier geteilt (VwGH 84/03/0354 gegen 95/08/0240, im Dateikopf von `Grundlagen/Lebensalter` vermerkt; im RIS nicht geprüft). Wer die Gegenlesart folgt, sieht die Wahlberechtigung am Tag nach dem Wahltag nicht.
(2) § 17 Abs 1 (Hauptwohnsitz: „jedenfalls“ begründet) und § 17 Abs 3 (Ausschluss: „jedenfalls dann nicht als begründet“) widersprechen sich nur scheinbar: Abs 3 ist
der Ausschluss und geht vor (Lesart). (3) § 18 Abs 1 und § 19a Abs 1 geben die Voraussetzungen; die gerichtliche Entscheidung ist eine
Tatsache. (4) Die Angaben zur EU-Wählerevidenz (§ 16 Abs 1 letzter Satz) und zur Gemeinde-Wählerevidenz sind Tatsachen; die
Mitgliedstaaten-Erklärung nach § 19 Abs 3 (Wählbarkeit) ist nicht modelliert. (5) Die Monate sind ganze Zahlen.

## Nicht modelliert

Die Stichtagsregel im Einzelnen (§ 3 Abs 2, Stichtag mindestens zwölf Wochen vor dem Wahltag: `stichtag_zwoelf_wochen` in
`BgldGWO.Wahlvorschlag`), die Wählerevidenz und die Eintragung (§§ 20 bis 30a), die Wahlbehörden (§§ 4 bis 10), das Wahlverfahren,
die Dauer des Ausschlusses nach § 18 Abs 2 und § 19a Abs 1 letzter Satz (sechs Monate, Vollstreckung), die Wirkung der Nachsicht nach
§ 19a Abs 2 Satz 2 (Widerruf), der Zusatz in § 17 Abs 2 Satz 2 („nur bis auf weiteres“ gewählt; `absichtMittelpunkt` fasst die Absicht ein), die Gemeinderatsgröße (in der Burgenländischen Gemeindeordnung 2003, nicht in dieser
Datei), die Mandatsverteilung, und die Bürgermeisterwahl nach § 72 ff.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldGWO.Wahlrecht

open AustrianLawLean.Grundlagen

/-- Staatsangehörigkeit für das Wahlrecht (§ 16 Abs 1): österreichisch, Staatsbürger eines anderen Mitgliedstaats der
    Europäischen Union oder anders. -/
inductive Staatsangehoerigkeit where
  | oesterreich
  | euMitgliedstaat
  | andere
  deriving DecidableEq, Repr

/-- § 16 Abs 1: österreichische Staatsbürgerschaft oder Staatsbürgerschaft eines anderen EU-Mitgliedstaats. -/
def staatsbuergerOderEu : Staatsangehoerigkeit → Bool
  | .oesterreich => true
  | .euMitgliedstaat => true
  | .andere => false

/-- § 16 Abs 1 Satz 1: das 16. Lebensjahr am Wahltag vollendet (Lesart 1, Vollendung mit dem Beginn des Geburtstags). -/
def wahlalter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburtstag wahltag 16

/-- § 19 Abs 1: das 18. Lebensjahr am Wahltag vollendet (Lesart 1). -/
def wahlbarAlter (geburtstag wahltag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburtstag wahltag 18

/-- § 17 Abs 2 und Abs 3: Wohnsitz (Lesart 2). Die vier Lebensbereiche sind wirtschaftlich, beruflich, familiär und
    gesellschaftlich; das Modell zählt nur, wie viele davon zutreffen. -/
structure Wohnsitzangaben where
  /-- § 17 Abs 1: Hauptwohnsitz in der Gemeinde. -/
  hauptwohnsitz : Bool
  /-- § 17 Abs 2: Absicht, den Ort zum Mittelpunkt der Lebensverhältnisse zu machen. -/
  absichtMittelpunkt : Bool
  /-- § 17 Abs 2: Zahl der zutreffenden Lebensbereiche (von vier). -/
  lebensbereiche : Fin 5
  /-- § 17 Abs 3 Z 1: der Aufenthalt dient nur der Erholung, ist ein Urlaub oder offensichtlich nur vorübergehend. -/
  nurVorübergehend : Bool
  /-- § 17 Abs 3 Z 2: in der Gemeinde nach melderechtlichen Vorschriften gemeldet. -/
  gemeldet : Bool

/-- § 17: der Wohnsitz in der Gemeinde ist begründet (Lesart 2: Abs 3 schließt aus). -/
def wohnsitzBegruendet (w : Wohnsitzangaben) : Bool :=
  !w.nurVorübergehend && w.gemeldet &&
    (w.hauptwohnsitz || (w.absichtMittelpunkt && decide (2 ≤ w.lebensbereiche.val)))

/-- Die Strafe, die § 18 Abs 1 und § 19a Abs 1 betrifft. Monate sind ganze Zahlen. -/
inductive Verurteilung where
  | keine
  /-- § 18 Abs 1 (Z 1 bis 4, Delikte, die in der Liste stehen) oder sonst; § 19a Abs 1 Z 1: unbedingte Freiheitsstrafe in Monaten. -/
  | unbedingt (listedDelikt : Bool) (monate : Nat)
  /-- § 19a Abs 1 Z 2: bedingt nachgesehene Freiheitsstrafe in Monaten. -/
  | bedingt (monate : Nat)
  /-- § 19a Abs 1 Z 3: Freiheitsstrafe wegen §§ 304 bis 307b StGB, in Monaten. -/
  | stgb304bis307b (monate : Nat)
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Die Verurteilung macht einen Ausschluss vom Wahlrecht möglich (ein Jahr unbedingt bei den Delikten der Z 1 bis 4,
    mehr als fünf Jahre bei sonstigen vorsätzlichen Taten). -/
def ausschlussMoeglich : Verurteilung → Bool
  | .keine => false
  | .unbedingt listed m => if listed then decide (12 ≤ m) else decide (60 < m)
  | .bedingt _ => false
  | .stgb304bis307b _ => false

/-- § 19a Abs 1 Z 1 bis 3: Ausschluss von der Wählbarkeit durch eine Verurteilung (Freiheitsstrafe in Monaten). -/
def wahlbarkeitAusVerurteilung : Verurteilung → Bool
  | .keine => false
  | .unbedingt _ m => decide (6 < m)
  | .bedingt m => decide (12 < m)
  | .stgb304bis307b m => decide (6 < m)

/-- Angaben über eine Person; alle Felder sind Tatsachen, es gibt keine Voreinstellung. -/
structure Person where
  /-- Geburtstag. -/
  geburtstag : Datum
  /-- Staatsangehörigkeit (§ 16 Abs 1). -/
  staatsangehoerigkeit : Staatsangehoerigkeit
  /-- Angabe der Eintragung in die Gemeinde-Wählerevidenz (§ 16 Abs 1 letzter Satz; für Unionsbürger nötig). -/
  inWaehlerevidenz : Bool
  /-- Wohnsitz (§ 17). -/
  wohnsitz : Wohnsitzangaben
  /-- Ein Gericht hat vom Wahlrecht zum Gemeinderat ausgeschlossen (§ 18 Abs 1, Entscheidung am Stichtag). -/
  gerichtlichAusgeschlossen : Bool
  /-- Verurteilung (§ 18 Abs 1, § 19a Abs 1). -/
  verurteilung : Verurteilung

/-- § 16 Abs 1: wahlberechtigt am Wahltag (Lesart 3: die Angaben gelten für den Stichtag, § 16 Abs 2). -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit
    && (p.staatsangehoerigkeit == .oesterreich || p.inWaehlerevidenz)
    && wahlalter p.geburtstag wahltag
    && !p.gerichtlichAusgeschlossen
    && wohnsitzBegruendet p.wohnsitz

/-- § 19 Abs 1: wählbar in den Gemeinderat am Wahltag. Wahlberechtigt nach dem Wahlrecht, 18 am Wahltag, nicht nach § 18 oder § 19a
    ausgeschlossen. Ausschluss nach § 18 gilt für das Wahlrecht und die Wählbarkeit. -/
def waehlbar (p : Person) (wahltag : Datum) : Bool :=
  staatsbuergerOderEu p.staatsangehoerigkeit
    && (p.staatsangehoerigkeit == .oesterreich || p.inWaehlerevidenz)
    && wahlbarAlter p.geburtstag wahltag
    && !p.gerichtlichAusgeschlossen
    && !wahlbarkeitAusVerurteilung p.verurteilung
    && wohnsitzBegruendet p.wohnsitz

/-! ## Sätze -/

/-- **Satz (Wahlalter am Wahltag, § 16 Abs 1):** Wer am Tag nach dem Wahltag 16 wird, ist nicht wahlberechtigt; am Geburtstag selbst
    schon. -/
theorem wahlalter_grenze :
    wahlalter ⟨2010, 12, 15⟩ ⟨2026, 12, 15⟩ = true ∧ wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Wählbarkeit mit 18, § 19 Abs 1):** Am Tag vor dem 18. Geburtstag ist nicht wählbar, am Geburtstag schon. -/
theorem wahlbar_alter_grenze :
    wahlbarAlter ⟨2008, 12, 15⟩ ⟨2026, 12, 15⟩ = true ∧ wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Wohnsitz, § 17 Abs 2 und 3):** Ohne Hauptwohnsitz genügen zwei zutreffende Lebensbereiche mit der Absicht, den Ort zum
    Mittelpunkt zu machen; ein Lebensbereich genügt nicht; und die Meldung fehlt, schließt alles aus. -/
theorem wohnsitz_mittelpunkt :
    wohnsitzBegruendet ⟨false, true, 2, false, true⟩ = true ∧
    wohnsitzBegruendet ⟨false, true, 1, false, true⟩ = false ∧
    wohnsitzBegruendet ⟨false, true, 4, false, false⟩ = false := by
  decide

/-- **Satz (Ausschluss vom Wahlrecht, § 18 Abs 1):** Bei den Delikten der Liste genügt ein Jahr unbedingt, bei sonstigen Taten
    erst mehr als fünf Jahre. Beide Grenzen sind scharf. -/
theorem ausschluss_grenzen :
    ausschlussMoeglich (.unbedingt true 12) = true ∧ ausschlussMoeglich (.unbedingt true 11) = false ∧
    ausschlussMoeglich (.unbedingt false 60) = false ∧ ausschlussMoeglich (.unbedingt false 61) = true := by
  decide

/-- **Satz (Ausschluss von der Wählbarkeit, § 19a Abs 1 Z 1 bis 3):** Sechs Monate unbedingt sind wählbar, sieben nicht; zwölf
    Monate bedingt sind wählbar, dreizehn nicht; §§ 304 bis 307b StGB schon ab sieben Monaten. -/
theorem wahlbarkeit_grenze :
    wahlbarkeitAusVerurteilung (.unbedingt false 6) = false ∧ wahlbarkeitAusVerurteilung (.unbedingt false 7) = true ∧
    wahlbarkeitAusVerurteilung (.bedingt 12) = false ∧ wahlbarkeitAusVerurteilung (.bedingt 13) = true ∧
    wahlbarkeitAusVerurteilung (.stgb304bis307b 6) = false ∧ wahlbarkeitAusVerurteilung (.stgb304bis307b 7) = true := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Person mit österreichischer Staatsbürgerschaft, Hauptwohnsitz, nicht ausgeschlossen. -/
def beispielWaehlbar : Person :=
  ⟨⟨1996, 5, 3⟩, .oesterreich, false, ⟨true, false, 0, false, true⟩, false, .keine⟩

example : waehlbar beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide
example : wahlberechtigt beispielWaehlbar ⟨2026, 12, 15⟩ = true := by decide

/-- Gleiche Person, aber mit Aufenthalt nur zur Erholung: nicht wahlberechtigt. -/
example : wahlberechtigt ⟨⟨1996, 5, 3⟩, .oesterreich, false, ⟨false, true, 4, true, true⟩, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- Eine Unionsbürgerin ohne Eintrag in die Gemeinde-Wählerevidenz ist nicht wahlberechtigt, mit Eintrag schon. -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, false, ⟨true, false, 0, false, true⟩, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by
  decide
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .euMitgliedstaat, true, ⟨true, false, 0, false, true⟩, false, .keine⟩ ⟨2026, 12, 15⟩ = true := by
  decide

/-- Ein gerichtlicher Ausschluss vom Wahlrecht trifft auch die Wahlberechtigung, die sonst gegeben wäre. -/
example : wahlberechtigt ⟨⟨1990, 1, 1⟩, .oesterreich, false, ⟨true, false, 0, false, true⟩, true, .keine⟩ ⟨2026, 12, 15⟩ = false := by
  decide

end AustrianLawLean.BgldGWO.Wahlrecht
