import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KAKuG.Gebuehren
import AustrianLawLean.KAKuG.VerwaltungUndKontrolle

/-!
# Wer das Spital bezahlt und wann es schließen darf (§§ 27b, 28 Abs 2, 31, 33 bis 36 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 27b (`NOR40211930`), § 28 (`NOR40060879`), § 31 (`NOR12130385`), § 33 (`NOR12130387`), § 34 (`NOR40060883`), § 35 (`NOR40060884`), § 36 (`NOR12130390`).

* **Versicherte im Fondsspital:** Das Spital rechnet mit dem Landesgesundheitsfonds ab, nicht mit dem Patienten. Ausgenommen sind Sondergebühren.
* **Verluste:** Spitalsbezirk, Sprengel und Land müssen zusammen mindestens die Hälfte des Betriebsabgangs decken.
* **Schließen:** Ein öffentliches Spital muss ohne Unterbrechung offen sein. Steht es unter wirtschaftlicher Aufsicht, brauchen Pause und Schließung eine Genehmigung der Landesregierung.
* **Öffentlicher Status:** Fällt eine Voraussetzung weg, muss das Land ihn entziehen. Mit der Bewilligung des Spitals geht er von selbst verloren.
* **Private Spitäler:** § 40 nennt aus diesen Paragrafen nur § 35 Abs 3, die Anzeige vor einer Schließung. § 28 Abs 2 gilt nach seinem Wortlaut auch für gemeinnützige private.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 27b gilt in dieser Fassung seit 16. Jänner 2019, §§ 28, 34 und 35 seit 31. Dezember 2004, § 36 seit 31. Dezember 1996, §§ 31 und 33 seit 8. Jänner 1957. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §27b`, `§28`, `§31` und `§33` bis `§36`, dazu Entscheidungstexte im Volltext.

* **VwGH 29. 6. 2023, Ro 2022/11/0007:** Der Landesgesundheitsfonds gilt alle ambulanten Leistungen der Fondsspitäler für Versicherte ab. Davon darf das Land nicht abweichen. Gegen den Versicherten hat das Spital dafür keinen Anspruch.
* **OGH 8. 10. 2024, 10 ObS 6/24s:** Lehnt die Krankenkasse die Kosten zu Unrecht ab und hat der Versicherte schon bezahlt, muss das Spital das Geld zurückzahlen und rechnet nach § 27b ab. Die Kasse muss dem Versicherten die Kosten nicht ersetzen.
* **VwGH 24. 10. 2011, 2009/10/0203:** Ein Anspruch des Spitals gegen die Sozialhilfe (Steiermark) fällt nicht weg, wenn die Patientin später durch Nachzahlung versichert ist.
* **VfGH 29. 9. 2009, G 54/09:** Das Land darf beim Betriebsabgang die Leistungen für Patienten aus anderen Ländern nicht abziehen.

## Zweifel

* **Gemeinnützige private Fondsspitäler:** § 40 nennt § 27b für sie nicht. § 28 Abs 2 regelt aber für sie nur, was nicht über den Fonds abgerechnet wird. Das Modell wendet § 27b Abs 1 deshalb auch auf sie an. Zu den Voraussetzungen für Mittel (Abs 5) sagt § 28 Abs 2 nichts, dort ist das Ergebnis `offen`.
* **Unterbrechung ohne Genehmigung:** § 35 Abs 2 verlangt sie nur bei Spitälern unter wirtschaftlicher Aufsicht. Für andere kann das Land eine Anzeige vorsehen. Ohne solche Regel ist das Ergebnis `offen`.
* **Private Spitäler unter wirtschaftlicher Aufsicht:** § 35 Abs 2 spricht von allen Spitälern unter dieser Aufsicht, § 40 nennt für private aber nur Abs 3. Das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p27b/abs2/satz1: Grundsatz der Abrechnung nach Punkten. Die Rechnung selbst steht in `KAKuG/Gebuehren.lean`.
* @nicht-modelliert 10010285/p27b/abs2/z1: Punkte nach dem bundesweiten Katalog, dessen Text nicht im Gesetz steht.
* @nicht-modelliert 10010285/p27b/abs2/z2/satz1: Zuschläge für besondere Aufgaben, reine Möglichkeit des Fonds.
* @nicht-modelliert 10010285/p27b/abs2/z2/satz2: Einleitung der Liste besonderer Aufgaben.
* @nicht-modelliert 10010285/p27b/abs2/z2/lita: Zentralversorgung, nur Eintrag der Liste.
* @nicht-modelliert 10010285/p27b/abs2/z2/litb: Schwerpunktversorgung, nur Eintrag der Liste.
* @nicht-modelliert 10010285/p27b/abs2/z2/litc: Besondere fachliche Aufgaben, nur Eintrag der Liste.
* @nicht-modelliert 10010285/p27b/abs2/z2/litd: Besondere regionale Aufgaben, nur Eintrag der Liste.
* @nicht-modelliert 10010285/p27b/abs2/s1: Zuordnung zur Versorgungsstufe nach einzelnen Abteilungen, reine Berücksichtigung.
* @nicht-modelliert 10010285/p27b/abs3/satz1: Auftrag an das Land, die Form der Zahlung für Ambulanzen zu regeln.
* @nicht-modelliert 10010285/p27b/abs3/satz2: Pflicht zum Punktesystem für Ambulanzen, betrifft nur Land und Fonds.
* @nicht-modelliert 10010285/p27b/abs3/satz3: Übertragung dieser Aufgabe an den Fonds, reine Möglichkeit.
* @nicht-modelliert 10010285/p27b/abs4: Ausgleichszahlungen des Fonds, reine Möglichkeit.
* @nicht-modelliert 10010285/p27b/abs5/satz2: Verweis auf das Gesundheitsqualitätsgesetz.
* @nicht-modelliert 10010285/p31/t1: Auftrag an das Land, die Kontrolle durch die Fürsorge zu regeln.
* @nicht-modelliert 10010285/p33/abs1: Auftrag an das Land, Beitragsbezirke und Sprengel zu bilden.
* @nicht-modelliert 10010285/p33/abs2: Bezirk und Sprengel bestehen aus ihren Gemeinden, reine Zuordnung.
* @nicht-modelliert 10010285/p33/abs3: Ganzes Land als Bezirk und Sprengel, reine Möglichkeit.
* @nicht-modelliert 10010285/p34/abs3: Verteilung über den Landesgesundheitsfonds, reine Möglichkeit.
* @nicht-modelliert 10010285/p35/abs2/satz2: Meldung der Landesregierung an das Ministerium, nur unter Behörden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27b, 28 Abs 2, 33 bis 36 KAKuG: Abrechnung über den Landesgesundheitsfonds, Betriebsabgang, Schließung, Verlust des Öffentlichkeitsrechts, OGH 10 ObS 6/24s, VfGH G 54/09 | `versicherte_ueber_den_fonds`, `haelfte_des_abgangs`, `spital_schliessen`, `oeffentlicher_status_weg`

namespace AustrianLawLean.KAKuG.Finanzierung

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Abrechnung (§§ 27b, 28 Abs 2) -/

/-- Wie die Leistung in der allgemeinen Klasse abgegolten wird. -/
inductive Abrechnung where
  /-- Das Spital bekommt das Geld vom Landesgesundheitsfonds. -/
  | landesgesundheitsfonds
  /-- LKF-Gebühr nach Punkten. -/
  | lkfGebuehr
  /-- Pflegegebühr je Tag. -/
  | pflegegebuehr
  /-- Entgelt nach § 27 Abs 4, etwa für die Sonderklasse. -/
  | sondergebuehr
  deriving DecidableEq, Repr

/-- Was das Landesgesetz festlegt. -/
structure Landesregel where
  /-- Auch Leistungen für nicht Versicherte rechnet das Fondsspital über den Fonds ab. -/
  nichtVersicherteUeberFonds : Bool
  /-- Ohne Abrechnung über den Fonds gilt die LKF-Gebühr, sonst die Pflegegebühr. -/
  lkfOhneFonds : Bool
  deriving DecidableEq, Repr

/-- § 27b Abs 1 und § 28 Abs 2: Wie rechnet das Spital ab? `none`: Für private Spitäler, die nicht gemeinnützig sind, sagen §§ 27b und 28 es nicht. Bei gemeinnützigen ist die Abrechnung über den Fonds eine Lesart: § 40 nennt § 27b nicht, § 28 Abs 2 setzt sie aber voraus. `fondsspital`: Der Landesgesundheitsfonds finanziert es. `sozialversichert`: der Patient. `sonderleistung`: Es geht um eine Leistung, für die eine Sondergebühr vorgesehen ist.
    * @key 10010285/p27b/abs1/satz1
    * @key 10010285/p27b/abs1/satz2
    * @key 10010285/p28/abs2 -/
def abrechnung (s : Gebuehren.Spital) (l : Landesregel) (fondsspital sozialversichert sonderleistung : Bool) : Option Abrechnung :=
  if s = .sonstigesPrivat then none
  else if sonderleistung then some .sondergebuehr
  else if fondsspital && (sozialversichert || l.nichtVersicherteUeberFonds) then some .landesgesundheitsfonds
  else some (if l.lkfOhneFonds then .lkfGebuehr else .pflegegebuehr)

/-- **Versichert im Fondsspital:** Das Spital rechnet mit dem Fonds ab, egal was das Land für andere vorsieht. Nur Sondergebühren sind ausgenommen. -/
theorem versicherte_ueber_den_fonds (s : Gebuehren.Spital) (hs : s ≠ .sonstigesPrivat) (l : Landesregel) :
    abrechnung s l true true false = some .landesgesundheitsfonds ∧ abrechnung s l true true true = some .sondergebuehr := by
  simp [abrechnung, hs]

/-- **Nicht versichert oder kein Fondsspital:** Das Land entscheidet zwischen Fonds, Punkten und Tagessatz. -/
theorem nicht_versichert_entscheidet_land :
    abrechnung .oeffentlich ⟨true, false⟩ true false false = some .landesgesundheitsfonds ∧ abrechnung .oeffentlich ⟨false, true⟩ true false false = some .lkfGebuehr ∧ abrechnung .oeffentlich ⟨false, false⟩ true false false = some .pflegegebuehr ∧
    abrechnung .oeffentlich ⟨true, true⟩ false true false = some .lkfGebuehr ∧ abrechnung .oeffentlich ⟨true, false⟩ false true false = some .pflegegebuehr ∧ abrechnung .sonstigesPrivat ⟨true, true⟩ false true false = none := by decide

/-- § 27b Abs 5 Satz 1: Sind diese Voraussetzungen erfüllt, damit das Spital Geld nach der Vereinbarung über die Gesundheitsfinanzierung bekommt? `planung`: Es entspricht den Zielen des Österreichischen Strukturplans und den Verordnungen dazu. `dokumentation`: Es erfüllt die Pflichten nach dem Dokumentationsgesetz. Für private Spitäler ist es `offen`, auch für gemeinnützige, weil § 40 den § 27b nicht nennt.
    * @key 10010285/p27b/abs5/satz1 -/
def mittelVoraussetzungen (s : Gebuehren.Spital) (planung dokumentation : Wertung) : Wertung :=
  if s = .oeffentlich then und planung dokumentation else .offen

/-- **Geld nur mit Plan und Daten:** Fehlt eines von beiden, bekommt das öffentliche Spital keine Mittel. -/
theorem geld_nur_mit_plan_und_daten :
    mittelVoraussetzungen .oeffentlich .ja .ja = .ja ∧ mittelVoraussetzungen .oeffentlich .nein .ja = .nein ∧ mittelVoraussetzungen .oeffentlich .ja .nein = .nein ∧
    mittelVoraussetzungen .gemeinnuetzig .nein .ja = .offen ∧ mittelVoraussetzungen .sonstigesPrivat .ja .ja = .offen := by decide

/-! ## Betriebsabgang (§ 34) -/

/-- Wer welchen Teil des Betriebsabgangs trägt, in Euro. -/
structure Anteile where
  /-- Rechtsträger des Spitals oder an seiner Stelle die Sitzgemeinde (Abs 2). -/
  traeger : Nat
  beitragsbezirk : Nat
  sprengel : Nat
  land : Nat
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Entspricht die Aufteilung beim öffentlichen Spital den Vorgaben? Für private ist es `offen`. Der ganze Abgang (Betriebs- und Erhaltungskosten minus Einnahmen) ist zu decken, und Bezirk, Sprengel und Land tragen zusammen mindestens die Hälfte.
    * @key 10010285/p34/abs1/satz1
    * @key 10010285/p34/abs1/satz2 -/
def aufteilungZulaessig (oeffentlich : Bool) (kosten einnahmen : Nat) (a : Anteile) : Wertung :=
  let abgang := kosten - einnahmen
  let gemeinsam := a.beitragsbezirk + a.sprengel + a.land
  if oeffentlich then ofBool (a.traeger + gemeinsam == abgang && decide (abgang ≤ 2 * gemeinsam)) else .offen

/-- **Mindestens die Hälfte:** Bei 100 Millionen Euro Kosten und 90 Millionen Einnahmen fehlen 10 Millionen. Das Spital selbst darf davon höchstens 5 Millionen tragen. -/
theorem haelfte_des_abgangs :
    aufteilungZulaessig true 100000000 90000000 ⟨5000000, 1000000, 1000000, 3000000⟩ = .ja ∧ aufteilungZulaessig true 100000000 90000000 ⟨5000001, 1000000, 1000000, 2999999⟩ = .nein ∧
    aufteilungZulaessig true 100000000 90000000 ⟨4000000, 1000000, 1000000, 3000000⟩ = .nein ∧ aufteilungZulaessig false 100000000 90000000 ⟨5000000, 1000000, 1000000, 3000000⟩ = .offen := by decide

/-- § 34 Abs 2: Kann beim öffentlichen Spital die Sitzgemeinde statt des Rechtsträgers zahlen? `spitalDesLandes`: Ein Bundesland betreibt es. `gemeindeEinverstanden`: Die Gemeinde, in der es steht, hat zugestimmt.
    * @key 10010285/p34/abs2 -/
def sitzgemeindeKannZahlen (spitalDesLandes gemeindeEinverstanden : Bool) : Wertung :=
  if spitalDesLandes then ofBool gemeindeEinverstanden else .offen

/-- **Sitzgemeinde:** Bei einem Landesspital geht es nur mit ihrer Zustimmung. -/
theorem sitzgemeinde_nur_mit_zustimmung :
    sitzgemeindeKannZahlen true true = .ja ∧ sitzgemeindeKannZahlen true false = .nein ∧ sitzgemeindeKannZahlen false true = .offen := by decide

/-! ## Schließung (§ 35) -/

/-- Was der Betreiber vorhat. -/
inductive Vorhaben where
  /-- Auf den Status als öffentliches Spital verzichten. -/
  | verzichtAufStatus
  /-- Den Betrieb freiwillig unterbrechen. -/
  | unterbrechung
  /-- Das Spital auflassen. -/
  | schliessung
  deriving DecidableEq, Repr

/-- Was der Betreiber dafür braucht. -/
inductive Erfordernis where
  /-- Genehmigung der Landesregierung. -/
  | genehmigung
  /-- Anzeige an die Landesregierung, so lange vorher, wie das Landesgesetz sagt. -/
  | anzeige
  /-- § 35 sagt es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 35: Was braucht der Betreiber? `aufsicht`: Das Spital steht unter wirtschaftlicher Aufsicht (§ 11 Abs 2, `KAKuG/VerwaltungUndKontrolle.lean`). `landVerlangtAnzeige`: Das Landesgesetz sieht für Spitäler ohne diese Aufsicht eine Anzeige vor. Ein öffentliches Spital muss sonst ohne Unterbrechung offen sein (Abs 1).
    * @key 10010285/p35/abs1
    * @key 10010285/p35/abs2/satz1
    * @key 10010285/p35/abs3 -/
def erfordernis (oeffentlich : Bool) (aufsicht : Wertung) (landVerlangtAnzeige : Bool) : Vorhaben → Erfordernis
  | .verzichtAufStatus => if oeffentlich then .genehmigung else .offen
  | .unterbrechung | .schliessung => match aufsicht with
    | .ja => if oeffentlich then .genehmigung else .offen
    | .nein => if landVerlangtAnzeige then .anzeige else .offen
    | .offen => .offen

/-- **Spital schließen:** Bekommt ein öffentliches Spital öffentliches Geld, braucht der Betreiber für Pause und Schließung eine Genehmigung. Ohne wirtschaftliche Aufsicht genügt eine Anzeige, wenn das Land sie vorsieht. -/
theorem spital_schliessen :
    [Vorhaben.unterbrechung, .schliessung].all (fun v => erfordernis true (VerwaltungUndKontrolle.wirtschaftlichKontrolliert false true) false v == .genehmigung && erfordernis false .nein true v == .anzeige && erfordernis true .nein true v == .anzeige && erfordernis false .nein false v == .offen && erfordernis false .ja true v == .offen && erfordernis true .offen true v == .offen) = true ∧
    erfordernis true .nein false .verzichtAufStatus = .genehmigung ∧ erfordernis false .nein false .verzichtAufStatus = .offen := by decide

/-! ## Verlust des Öffentlichkeitsrechts (§ 36) -/

/-- Was beim öffentlichen Spital fehlt. -/
inductive Mangel where
  /-- Eine Voraussetzung nach § 15 ist weggefallen, etwa die Gemeinnützigkeit. -/
  | voraussetzungWeggefallen
  /-- Ein Mangel von Anfang an kommt erst später hervor. `bestehtNoch`: Er dauert fort. -/
  | vonAnfangAn (bestehtNoch : Bool)
  /-- Das Land hat die Bewilligung zur Errichtung oder zum Betrieb des Spitals zurückgenommen (§ 12). -/
  | bewilligungZurueckgenommen
  deriving DecidableEq, Repr

/-- Folge für den Status als öffentliches Spital. -/
inductive Status where
  /-- Er geht von selbst verloren, gleichzeitig mit der Bewilligung. -/
  | verlorenVonSelbst
  /-- Die Behörde muss ihn entziehen. -/
  | zuEntziehen
  /-- § 36 nennt keine Folge. -/
  | bleibt
  deriving DecidableEq, Repr

/-- § 36: Was geschieht mit dem Status als öffentliches Spital?
    * @key 10010285/p36/abs1
    * @key 10010285/p36/abs2 -/
def status (m : List Mangel) : Status :=
  if m.contains .bewilligungZurueckgenommen then .verlorenVonSelbst
  else if m.contains .voraussetzungWeggefallen || m.contains (.vonAnfangAn true) then .zuEntziehen
  else .bleibt

/-- **Öffentlicher Status weg:** Fehlt eine Voraussetzung, muss die Behörde ihn entziehen. Ein Mangel, der schon behoben ist, genügt nicht. Ohne Bewilligung endet er von selbst. -/
theorem oeffentlicher_status_weg :
    status [.voraussetzungWeggefallen] = .zuEntziehen ∧ status [.vonAnfangAn true] = .zuEntziehen ∧ status [.vonAnfangAn false] = .bleibt ∧ status [] = .bleibt ∧
    status [.voraussetzungWeggefallen, .bewilligungZurueckgenommen] = .verlorenVonSelbst := by decide

end AustrianLawLean.KAKuG.Finanzierung
