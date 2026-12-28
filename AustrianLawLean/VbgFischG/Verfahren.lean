import AustrianLawLean.VbgFischG.Revier
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Vorarlberger Fischereigesetz: Fischereiverband, Beirat, Veröffentlichung, Beschwerde der Umweltorganisationen und Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer 20000571, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; RIS, geltende Fassung und, wo genannt,
Vorfassungen, abgerufen am 28. Dezember 2026. § 28 (`LVB40038853`, ab 4. September 2019), § 29 (`LVB40042194`, ab 1. Jänner 2022), § 29a (`LVB40042195`, ab
1. Juli 2022), § 29b (`LVB40045091`, ab 16. Juli 2025), § 31 (`LVB40021292`), § 32a (`LVB40038858`, ab 4. September 2019),
§ 33 (`LVB40042197`).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 28 Abs 3 Satz 3:** „Der Landesregierung sind auf Verlangen unverzüglich, längstens aber binnen zwei Wochen, alle zur Erfüllung
  ihrer Aufgaben erforderlichen Auskünfte zu erteilen“
* **§ 29a Abs 4:** „Die Unterlassung der Übermittlung bzw. Anhörung nach Abs. 1 und der Veröffentlichung nach Abs. 2 hat auf die
  Wirksamkeit der Verordnung keinen Einfluss.“
* **§ 29b Abs 1 lit b:** „eine Bewilligung nach § 16 Abs. 2 im Anwendungsbereich der Verordnung (EU) Nr. 1143/2014.“
* **§ 29b Abs 2 Satz 2:** „Zwei Wochen nach Beginn der Veröffentlichung gilt die Entscheidung gegenüber anerkannten
  Umweltorganisationen (Abs. 3) als zugestellt.“
* **§ 32a Satz 2:** „Die Beschwerde ist binnen sechs Wochen ab dem Inkrafttreten der Novelle LGBl.Nr. 67/2019 einzureichen und hat
  keine aufschiebende Wirkung.“

## Geltungsbeginn

§ 29a Abs 2 und § 29b Abs 2 mit dem Veröffentlichungsportal gelten seit 1. Juli 2022 (§ 33 Abs 2), § 29b Abs 1
in der geltenden Fassung seit 16. Juli 2025; davor verlangten beide Entscheidungsarten eine nach der FFH-Richtlinie geschützte Art.
§ 29 in der gelesenen Fassung seit 1. Jänner 2022. Funktionen mit einem Tag der Handlung oder Entscheidung geben davor `none`. Die Funktionen zum Beirat (§ 29) und zur
Dauer der Veröffentlichung nehmen keinen Tag und rechnen nur die gelesene Fassung.

## Lesarten

* **Auskunftsfrist (§ 28 Abs 3):** ‚Unverzüglich‘ ist eine Wertung; die zwei Wochen sind die Obergrenze (§ 32 AVG). Ob ein Ende an
  einem freien Tag nach § 33 Abs 2 AVG verschoben wird, ist offen: Zwischen rechnerischem und verschobenem Ende `offen`. Für die
  Unterbrechung der Fristen vom 22. März bis 30. April 2020 gibt das Modell `none`.
* **Vier Wochen Veröffentlichung (§ 29a Abs 2):** Ob der Tag des Beginns mitzählt, sagt der Text nicht: Bei 27 Tagen Abstand `offen`.
* **Beschwerdefrist:** Vier Wochen nach der Zustellfiktion (§ 7 VwGVG), zusammen sechs Wochen ab Beginn der Veröffentlichung.
* **§ 32a:** Die sechs Wochen laufen ab dem 4. September 2019, dem Inkrafttretensdatum, das das RIS für § 32a führt. Dass die Beschwerde keine aufschiebende Wirkung hat, ist nicht modelliert.
* **Fassung von § 29b Abs 1:** Das Modell wählt sie nach dem Tag des Bescheids.

## Rechtsprechung

Keine Entscheidung zu §§ 28 bis 33 gefunden (Abfragen am 28. Dezember 2026: VwGH und Landesverwaltungsgerichte zur Norm
‚Vlbg FischereiG‘, Landesverwaltungsgerichte Volltext ‚Fischereigesetz‘, Justiz Volltext ‚Vorarlberg Fischereigesetz‘; VfGH nicht
abgefragt).

## Befunde

* **Umweltbeschwerde seit Juli 2025 anders (`bewilligung16_wechsel_2025`):** Bei Bewilligungen nach § 16 Abs 2 kommt es nicht mehr
  auf eine FFH-Art an, sondern auf die Verordnung (EU) Nr. 1143/2014.
* **Sechs Wochen (`beschwerde_sechs_wochen_nach_beginn`):** Zum Beispiel: Bei Veröffentlichung ab 1. Juni 2026 läuft die Beschwerde
  der Umweltorganisation bis 13. Juli.
* **Mangel der Anhörung schadet der Verordnung nicht (§ 29a Abs 4, `verordnungsmangel_unerheblich`):** Das gilt für unterlassene
  Übermittlung, Anhörung und Veröffentlichung, nicht für andere Fehler.

## Nicht modelliert

* § 29 Abs 2 lit a bis f nur als Zahl der Sitze; § 29 Abs 4 nur die Pflicht zum Ersatzmitglied; § 29a Abs 1 (Anhörung), § 29b Abs 2
  Satz 1 und 3 (Veröffentlichung, Akteneinsicht), § 33 Abs 1 und 2 (Inkrafttreten, als Stichtage verwendet).
* § 28 Abs 1, 2 und 4 (Interessenvertretung, Aufgaben, Landwirtschaftskammergesetz) und die Weisungen nach Abs 3 Satz 2.
* § 29 Abs 1, 6 und 7 (Befassung, Geschäftsführung, Geschäftsordnung), Abs 8 (Entschädigung durch Verordnung).
* § 24 (Beitragspflicht des Bewirtschafters; Höhe und Termin in `VbgFischG.Revier`), § 32 Abs 2 bis 7 und § 34 Abs 1.
-/

-- Modultabelle: Fischereigesetz §§ 28, 29, 29a, 29b, 31, 32a, 33 (Verband, Beirat, Umweltbeschwerde, Übergang) | `beschwerdeberechtigt`, `beschwerdeEnde`, `ueberleitung`

namespace AustrianLawLean.VbgFischG.Verfahren

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Kalender)

/-- Beginn der gelesenen Fassung der §§ 29a Abs 2 und 29b Abs 2 (§ 33 Abs 2). -/
def standPortal : Datum := ⟨2022, 7, 1⟩
/-- Beginn der Fassungen der §§ 28 und 32a nach LGBl Nr 67/2019. -/
def standNovelle2019 : Datum := ⟨2019, 9, 4⟩
/-- Beginn der Neufassung von § 29b Abs 1 (LGBl Nr 37/2025). -/
def standBeschwerde2025 : Datum := ⟨2025, 7, 16⟩

/-! ## Auskunftspflicht des Verbandes (§ 28 Abs 3) -/

/-- § 28 Abs 3 Satz 3: Wurde die Auskunft der Landesregierung rechtzeitig erteilt? „unverzüglich, längstens aber binnen zwei Wochen“:
nach Ablauf der zwei Wochen `nein`; bis dahin die Wertung `unverzueglich`. Endet die Frist an einem freien Tag, ist offen, ob § 33
Abs 2 AVG sie verlängert: zwischen dem rechnerischen und dem verschobenen Ende höchstens `offen`. `none` vor dem 4. September 2019
(Vorfassung nicht gelesen), bei einer Antwort vor dem Verlangen und wenn die Frist die COVID-19-Unterbrechung vom 22. März bis 30.
April 2020 berührt.

@key 20000571/p28/abs3/satz3
@nicht-modelliert 20000571/p28/abs3/satz1-2: Aufsicht und Weisungsrecht ohne Rechenfolge. -/
def auskunftRechtzeitig (verlangen erteilt : Datum) (unverzueglich : Wertung) : Option Wertung :=
  if Datum.lt verlangen standNovelle2019 || Datum.lt erteilt verlangen || verlangen.jahr < 2000 ||
      GrundverkehrFrist.beruehrt2020 verlangen (Datum.plusTage verlangen 14) then none else
    some (und (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verlangen 14) erteilt) unverzueglich)

example : auskunftRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja = some ja ∧
    auskunftRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ ja = some nein ∧
    auskunftRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ nein = some nein ∧
    auskunftRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ offen = some offen ∧
    auskunftRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 13⟩ ja = some ja ∧
    auskunftRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 15⟩ ja = some offen ∧
    auskunftRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 16⟩ ja = some nein ∧
    auskunftRechtzeitig ⟨2019, 9, 3⟩ ⟨2019, 9, 4⟩ ja = none ∧
    auskunftRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ ja = none ∧
    auskunftRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 3, 21⟩ ja = none := by decide +kernel

/-! ## Fischereibeirat (§ 29) -/

/-- § 29 Abs 2: die stimmberechtigten Mitglieder nach lit a bis f mit ihrer Zahl. -/
def beiratSitze : List (String × Nat) :=
  [("Vorsitz: zuständiges Mitglied der Landesregierung", 1), ("Fischereiverband", 2), ("Landwirtschaftskammer", 1),
    ("Naturschutzanwalt", 1), ("Fischereiberechtigte", 2), ("Bewirtschafter", 2)]

/- Der Beirat hat neun stimmberechtigte Mitglieder. -/
example : (beiratSitze.map (·.2)).sum = 9 := by decide

/-- § 29 Abs 3 Satz 1: Werden die Mitglieder dieser Gruppe (Index in `beiratSitze`) auf fünf Jahre bestellt? Nur lit b, c, e und f.

@key 20000571/p29/abs3 -/
def aufFuenfJahreBestellt (i : Nat) : Bool := i == 1 || i == 2 || i == 4 || i == 5

example : aufFuenfJahreBestellt 0 = false ∧ aufFuenfJahreBestellt 1 = true ∧ aufFuenfJahreBestellt 2 = true ∧
    aufFuenfJahreBestellt 3 = false ∧ aufFuenfJahreBestellt 4 = true ∧ aufFuenfJahreBestellt 5 = true ∧
    aufFuenfJahreBestellt 6 = false := by decide

/-- § 29 Abs 5: Vor Ablauf der Amtsperiode erlischt die Mitgliedschaft der Bestellten durch Verzicht, Tod oder Abberufung. -/
inductive Grund where
  | verzicht | tod | abberufung | verhinderung
  deriving DecidableEq, Repr

/-- § 29 Abs 4 Satz 2: Für welche Gruppen (Index in `beiratSitze`) ist in gleicher Weise ein Ersatzmitglied zu bestellen? lit b, c, e
und f.

@key 20000571/p29/abs4
@nicht-modelliert 20000571/p28/abs1: Bestimmung der Interessenvertretung.
@nicht-modelliert 20000571/p28/abs2: Aufgaben des Verbandes und Verordnungsermächtigung.
@nicht-modelliert 20000571/p28/abs4: Verweis auf das unberührte Landwirtschaftskammergesetz.
@nicht-modelliert 20000571/p29/abs1: Befassung des Beirats.
@nicht-modelliert 20000571/p29/abs2: Zusammensetzung; als Liste `beiratSitze` geführt.
@nicht-modelliert 20000571/p29/abs6: Geschäftsführung.
@nicht-modelliert 20000571/p29/abs7: Verordnung über die Geschäftsordnung.
@nicht-modelliert 20000571/p29/abs8: Entschädigung nach Verordnung.
@nicht-modelliert 20000571/p29a/abs1: Anhörung vor Erlassung; die Folge ihres Unterbleibens steht in Abs 4.
@nicht-modelliert 20000571/p33/abs1: Inkrafttreten.
@nicht-modelliert 20000571/p33/abs2: Inkrafttreten; als Stichtag `standPortal` verwendet. -/
def ersatzmitgliedZuBestellen (i : Nat) : Bool := aufFuenfJahreBestellt i

example : ersatzmitgliedZuBestellen 1 = true ∧ ersatzmitgliedZuBestellen 0 = false := by decide

/-- § 29 Abs 5: Erlischt die Mitgliedschaft vor Ablauf der Amtsperiode? Für die Mitglieder nach Abs 2 lit b, c, e und f durch
Verzicht, Tod oder Abberufung; Verhinderung führt zur Vertretung durch das Ersatzmitglied (Abs 4). `none` für andere Mitglieder,
über die Abs 5 nichts sagt.
@key 20000571/p29/abs5 -/
def erlischtVorzeitig (i : Nat) (g : Grund) : Option Bool :=
  if aufFuenfJahreBestellt i then some (g != .verhinderung) else none

example : erlischtVorzeitig 1 .verzicht = some true ∧ erlischtVorzeitig 2 .tod = some true ∧
    erlischtVorzeitig 5 .abberufung = some true ∧ erlischtVorzeitig 1 .verhinderung = some false ∧ erlischtVorzeitig 0 .tod = none := by decide

/-! ## Verordnungserlassung (§ 29a) -/

/-- § 29a Abs 2 und 3: Muss der Entwurf veröffentlicht werden? Bei einer Verordnung nach § 15 Abs 3 oder 4 oder § 16 Abs 2
(`erfassteVerordnung`), deren Gegenstand eine nach der FFH-Richtlinie geschützte Art ist; bei einer Ausnahmeverordnung nach § 15
Abs 4, die nur dem Artenschutz dient und deren Zweck das Anhörungsverfahren vereiteln könnte, kann die Veröffentlichung entfallen
(`darfEntfallen = ja`): dann besteht keine Pflicht (`nein`), veröffentlicht werden darf trotzdem.

@key 20000571/p29a/abs2/satz1
@nicht-modelliert 20000571/p29a/abs2/satz2: Hinweis in der Veröffentlichung auf das Recht zur Stellungnahme.
@key 20000571/p29a/abs3 -/
def veroeffentlichungPflicht (stichtag : Datum) (erfassteVerordnung ffhArt : Bool) (darfEntfallen : Wertung) : Option Wertung :=
  if Datum.lt stichtag standPortal then none else some (und (ofBool (erfassteVerordnung && ffhArt)) (nicht darfEntfallen))

example : veroeffentlichungPflicht ⟨2026, 3, 1⟩ true true nein = some ja ∧
    veroeffentlichungPflicht ⟨2026, 3, 1⟩ true true ja = some nein ∧
    veroeffentlichungPflicht ⟨2026, 3, 1⟩ false true nein = some nein ∧
    veroeffentlichungPflicht ⟨2026, 3, 1⟩ true false nein = some nein ∧
    veroeffentlichungPflicht ⟨2022, 7, 1⟩ true true offen = some offen ∧
    veroeffentlichungPflicht ⟨2022, 6, 30⟩ true true nein = none := by decide

/-- § 29a Abs 2 Satz 1: Dauert die Veröffentlichung mindestens vier Wochen? Ab 28 Tagen Abstand ja; bei 27 Tagen `offen` (ob der
Tag des Beginns mitzählt, sagt der Text nicht), darunter nein. -/
def veroeffentlichungLangGenug (beginn ende : Datum) : Wertung :=
  if Datum.le (Datum.plusTage beginn 28) ende then ja else if Datum.le (Datum.plusTage beginn 27) ende then offen else nein

example : veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = ja ∧
    veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 3, 29⟩ = offen ∧
    veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 3, 28⟩ = nein := by decide +kernel

/-- § 29a Abs 4: Ist die Verordnung trotz eines Mangels wirksam? `sonstWirksam`: ihre Wirksamkeit aus allen anderen Gründen; ob
Übermittlung, Anhörung oder Veröffentlichung unterblieben sind (`verfahrensmangel`), ändert daran nichts. `none` vor dem 1. Juli 2022
(Vorfassung nicht gelesen). `stichtag`: Tag der Kundmachung.

@key 20000571/p29a/abs4 -/
def verordnungWirksam (stichtag : Datum) (sonstWirksam : Wertung) (verfahrensmangel : Bool) : Option Wertung :=
  if Datum.lt stichtag standPortal then none else some (if verfahrensmangel then sonstWirksam else sonstWirksam)

/-- Der Mangel ist für die Wirksamkeit unerheblich. -/
theorem verordnungsmangel_unerheblich (tag : Datum) (w : Wertung) :
    verordnungWirksam tag w true = verordnungWirksam tag w false := by
  simp [verordnungWirksam]

example : verordnungWirksam ⟨2026, 3, 1⟩ ja true = some ja ∧ verordnungWirksam ⟨2026, 3, 1⟩ nein false = some nein ∧
    verordnungWirksam ⟨2022, 6, 30⟩ ja true = none := by decide

/-! ## Beschwerde anerkannter Umweltorganisationen (§ 29b) -/

/-- Die Entscheidungen, um die es geht. -/
inductive Entscheidung where
  /-- Ausnahme nach § 15 Abs 4 mit Bescheid. -/
  | ausnahme15 (ffhArt : Bool)
  /-- Bewilligung nach § 16 Abs 2. -/
  | bewilligung16 (ffhArt unterVerordnung1143 : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 29b Abs 1: Kann eine anerkannte Umweltorganisation Beschwerde erheben (wegen Verletzung unionsrechtlich bedingter
Umweltschutzvorschriften)? `anerkannt`: nach § 19 Abs 7 UVP-G 2000 anerkannt und in Vorarlberg parteienberechtigt (Abs 3).
`entschieden`: Tag des Bescheids. Bis 15. Juli 2025 ging es bei beiden Entscheidungsarten um eine nach der FFH-Richtlinie
geschützte Art; seit 16. Juli 2025 kommt es bei der Bewilligung nach § 16 Abs 2 auf den Anwendungsbereich der VO (EU) 1143/2014 an.
`none` vor dem 1. Juli 2022 (Vorfassung nicht gelesen).

@key 20000571/p29b/abs1
@key 20000571/p29b/abs3 -/
def beschwerdeberechtigt (entschieden : Datum) (anerkannt : Bool) (e : Entscheidung) : Option Bool :=
  if Datum.lt entschieden standPortal then none else
    some <| anerkannt && match e with
    | .ausnahme15 ffh => ffh
    | .bewilligung16 ffh vo => if Datum.lt entschieden standBeschwerde2025 then ffh else vo
    | .andere => false

example : beschwerdeberechtigt ⟨2026, 3, 1⟩ true (.ausnahme15 true) = some true ∧
    beschwerdeberechtigt ⟨2026, 3, 1⟩ true (.ausnahme15 false) = some false ∧
    beschwerdeberechtigt ⟨2026, 3, 1⟩ true (.bewilligung16 false true) = some true ∧
    beschwerdeberechtigt ⟨2026, 3, 1⟩ true (.bewilligung16 true false) = some false ∧
    beschwerdeberechtigt ⟨2026, 3, 1⟩ true .andere = some false ∧
    beschwerdeberechtigt ⟨2026, 3, 1⟩ false (.ausnahme15 true) = some false := by decide

/-- Die Neufassung wechselt die Voraussetzung bei der Bewilligung nach § 16 Abs 2: Am 15. Juli 2025 zählt die FFH-Art, am 16. Juli
die Verordnung 1143/2014. -/
theorem bewilligung16_wechsel_2025 :
    beschwerdeberechtigt ⟨2025, 7, 15⟩ true (.bewilligung16 true false) = some true ∧
    beschwerdeberechtigt ⟨2025, 7, 16⟩ true (.bewilligung16 true false) = some false ∧
    beschwerdeberechtigt ⟨2025, 7, 15⟩ true (.bewilligung16 false true) = some false ∧
    beschwerdeberechtigt ⟨2025, 7, 16⟩ true (.bewilligung16 false true) = some true ∧
    beschwerdeberechtigt ⟨2022, 6, 30⟩ true (.ausnahme15 true) = none := by decide


/-- § 29b Abs 2 Satz 2: Der Tag, mit dem die Entscheidung den anerkannten Umweltorganisationen als zugestellt gilt: zwei Wochen nach
Beginn der Veröffentlichung (ohne Verschiebung auf einen Werktag, weil daran keine Handlung hängt; Lesart). -/
def zustellfiktion (beginn : Datum) : Datum := Datum.plusTage beginn 14

/-- § 29b Abs 2 mit § 7 Abs 4 VwGVG: Letzter Tag der Beschwerdefrist von vier Wochen ab der Zustellfiktion. `none` vor dem 1. Juli
2022.

@key 20000571/p29b/abs2/satz2
@nicht-modelliert 20000571/p29b/abs2/satz1: Pflicht der Behörde zur Veröffentlichung.
@nicht-modelliert 20000571/p29b/abs2/satz3: Akteneinsicht ab Beginn der Veröffentlichung. -/
def beschwerdeEnde (k : Kalender) (beginn : Datum) : Option AustrianLawLean.AVG.Fristen.Tag :=
  if Datum.lt beginn standPortal || beginn.jahr < 2000 then none else
    some (VwGVG.Beschwerde.beschwerdefristEnde k .bescheid (Datum.toTag (zustellfiktion beginn)))

/-- Veröffentlicht ab Montag, 1. Juni 2026: zugestellt mit 15. Juni, Beschwerde bis Montag, 13. Juli. -/
theorem beschwerde_sechs_wochen_nach_beginn :
    zustellfiktion ⟨2026, 6, 1⟩ = ⟨2026, 6, 15⟩ ∧
    beschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 6, 1⟩ = some (Datum.toTag ⟨2026, 7, 13⟩) ∧
    beschwerdeEnde AustrianLawLean.AVG.Fristen.kalender2026 ⟨2022, 6, 30⟩ = none := by decide +kernel

/-! ## Übergang zur Novelle LGBl Nr 67/2019 (§ 32a) -/

/-- Ein Bescheid nach § 15 Abs 4 oder § 16 Abs 2 aus der Zeit vor der Novelle. `rechtskraft = none`: noch nicht rechtskräftig. -/
structure AltBescheid where
  erlassen : Datum
  rechtskraft : Option Datum
  ffhArt : Bool

/-- § 32a Satz 2: Die Beschwerde war binnen sechs Wochen ab dem Inkrafttreten der Novelle LGBl Nr 67/2019 (4. September 2019,
Inkrafttretensdatum des § 32a laut RIS) einzubringen. Ende nach § 32 Abs 2 AVG. -/
def altBeschwerdeEnde : Datum := Datum.plusTage standNovelle2019 42

/-- Der letzte Tag war Mittwoch, der 16. Oktober 2019. (Ausgewiesen: rechnet die Frist aus.)

@key 20000571/p32a/t1/satz2 -/
theorem altBeschwerdeEnde_oktober : altBeschwerdeEnde = ⟨2019, 10, 16⟩ := by decide +kernel

/-- § 32a Satz 1: War einer anerkannten Umweltorganisation (§ 29b Abs 3) gegen den Altbescheid die nachträgliche Beschwerde eröffnet
(bis `altBeschwerdeEnde`)? Rechtskraft nach dem 20. Dezember 2017, oder damals erlassen und noch nicht rechtskräftig; nur bei
FFH-Art. Ein nach dem 20. Dezember 2017 erlassener, noch nicht rechtskräftiger Bescheid ist `offen`: „zu diesem Zeitpunkt“ kann den
20. Dezember 2017 oder das Inkrafttreten meinen. `none`: kein Altbescheid (ab der Novelle erlassen) oder Rechtskraft vor Erlassung.

@key 20000571/p32a/t1/satz1
@nicht-modelliert 20000571/p32a/t1/satz3: keine aufschiebende Wirkung der Beschwerde.
@nicht-modelliert 20000571/p32a/t1/satz4-6: Akteneinsicht bis zum Ende der Beschwerdefrist; Vermerk der Fassung. -/
def altBescheidAnfechtbar (anerkannt : Bool) (b : AltBescheid) : Option Wertung :=
  if Datum.le standNovelle2019 b.erlassen || (b.rechtskraft.any fun r => Datum.lt r b.erlassen) then none else
    some <| if !anerkannt || !b.ffhArt then nein else
      match b.rechtskraft with
      | some r => ofBool (Datum.lt ⟨2017, 12, 20⟩ r)
      | none => if Datum.le b.erlassen ⟨2017, 12, 20⟩ then ja else offen

example : altBescheidAnfechtbar true ⟨⟨2017, 1, 1⟩, some ⟨2017, 12, 21⟩, true⟩ = some ja ∧
    altBescheidAnfechtbar true ⟨⟨2017, 1, 1⟩, some ⟨2017, 12, 20⟩, true⟩ = some nein ∧
    altBescheidAnfechtbar true ⟨⟨2017, 12, 20⟩, none, true⟩ = some ja ∧
    altBescheidAnfechtbar true ⟨⟨2018, 1, 1⟩, none, true⟩ = some offen ∧
    altBescheidAnfechtbar true ⟨⟨2017, 1, 1⟩, some ⟨2018, 1, 1⟩, false⟩ = some nein ∧
    altBescheidAnfechtbar false ⟨⟨2017, 12, 20⟩, none, true⟩ = some nein ∧
    altBescheidAnfechtbar true ⟨⟨2024, 1, 1⟩, some ⟨2024, 3, 1⟩, true⟩ = none ∧
    altBescheidAnfechtbar true ⟨⟨2017, 1, 1⟩, some ⟨2016, 1, 1⟩, true⟩ = none := by decide

/-! ## Alte Verfahren und alte Reviere (§ 31 Abs 1 bis 3, § 33 Abs 3) -/

/-- § 33 Abs 3: Nach welcher Fassung ist eine Veröffentlichung nach § 29a Abs 2 oder § 29b Abs 2 zu beenden? `true`: nach der alten
(vor LGBl Nr 4/2022), wenn sie vor dem 1. Juli 2022 begonnen wurde.

@key 20000571/p33/abs3 -/
def nachAlterFassungZuBeenden (beginn : Datum) : Bool := Datum.lt beginn standPortal

example : nachAlterFassungZuBeenden ⟨2022, 6, 30⟩ = true ∧ nachAlterFassungZuBeenden ⟨2022, 7, 1⟩ = false := by decide

/-- Die Einstufung nach der Verordnung ABl Nr 33/1949 (Fassung ABl Nr 10/1980). -/
inductive Alt where
  | eigenrevier | pachtrevierZuBilden | zurMitbewirtschaftungZugewiesen
  deriving DecidableEq, Repr

/-- Was daraus nach dem Gesetz geworden ist. -/
inductive Neu where
  | eigenrevier | gemeinschaftsrevier | zugewiesenNach6Abs3
  deriving DecidableEq, Repr

/-- § 31 Abs 1 bis 3: Überleitung der alten Einstufungen.

@key 20000571/p31/abs1
@key 20000571/p31/abs2
@key 20000571/p31/abs3 -/
def ueberleitung : Alt → Neu
  | .eigenrevier => .eigenrevier
  | .pachtrevierZuBilden => .gemeinschaftsrevier
  | .zurMitbewirtschaftungZugewiesen => .zugewiesenNach6Abs3

example : ueberleitung .eigenrevier = .eigenrevier ∧ ueberleitung .pachtrevierZuBilden = .gemeinschaftsrevier ∧
    ueberleitung .zurMitbewirtschaftungZugewiesen = .zugewiesenNach6Abs3 := by decide

end AustrianLawLean.VbgFischG.Verfahren
