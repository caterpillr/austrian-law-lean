import AustrianLawLean.AUeG.Begriff
import AustrianLawLean.AUeG.Entgelt
import AustrianLawLean.AUeG.Grenzueberschreitend
import AustrianLawLean.LAG.Elternkarenz

/-!
# Landarbeitsgesetz 2021: Überlassung von Arbeitnehmerinnen und Arbeitnehmern (§§ 69 bis 81 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 69 (`NOR40232688`), § 70 (`NOR40232689`), § 71 (`NOR40232690`), § 72 (`NOR40232691`), § 73 (`NOR40232692`), § 74 (`NOR40232693`), § 75 (`NOR40232694`), § 76 (`NOR40232695`), § 77 (`NOR40232696`), § 78 (`NOR40232697`), § 79 (`NOR40232698`), § 80 (`NOR40232699`), § 81 (`NOR40232700`).

Zitate:
* **§ 69 Abs 1 LAG:** „Eine Überlassung im Sinne dieses Bundesgesetzes liegt vor, wenn Arbeitnehmerinnen und Arbeitnehmer Dritten zur Verfügung gestellt werden, um für sie und unter deren Kontrolle zu arbeiten.“
* **§ 73 Abs 1 Satz 3 LAG:** „Bei der Beurteilung der Angemessenheit ist für die Dauer der Überlassung auf das im Beschäftigerbetrieb vergleichbaren Arbeitnehmerinnen und Arbeitnehmern für vergleichbare Tätigkeiten zu zahlende kollektivvertragliche oder gesetzlich festgelegte Entgelt Bedacht zu nehmen.“
* **§ 73 Abs 2 LAG:** „Sind Arbeitnehmerinnen und Arbeitnehmer nachweislich zur Leistung bereit und können sie nicht oder nur unter dem vereinbarten Ausmaß beschäftigt werden, gebührt das Entgelt auf Basis der vereinbarten Arbeitszeit.“
* **§ 77 LAG:** „sobald die Überlassung drei Wochen pro Kalenderjahr überschreitet, wobei auch die Zeiten nacheinander folgender Überlassungen verschiedener Arbeitnehmerinnen und Arbeitnehmer zusammenzuzählen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §69“ bis „LAG §81“ (Justiz, erste 10 Treffer): keine Treffer. Die Judikatur zum AÜG, die das Modul `AUeG.Entgelt` für das Grundentgelt heranzieht (RS0050789), ist zum AÜG ergangen; auf das LAG übertragen ist sie eine Lesart.

## Vergleich mit dem AÜG

§ 69 Abs 5 Z 1 bis 4 entspricht § 4 Abs 2 AÜG (`AUeG.Begriff.beurteilung`). § 71 Abs 2 und 3 entspricht § 16 Abs 4 und 5 AÜG (`AUeG.Grenzueberschreitend.pruefeBewilligung`). § 73 Abs 1 hat denselben Wortlaut zur Angemessenheit wie § 10 Abs 1 AÜG (`AUeG.Entgelt.mindestentgelt`). Abweichend: § 69 Abs 1 verlangt Arbeit „unter deren Kontrolle“ und erfasst keine arbeitnehmerähnlichen Personen (`lag_ueberlassung_ohne_kontrolle`); § 71 Abs 6 nimmt neben EU und EWR auch die Schweiz aus (§ 16a AÜG nennt nur den EWR, `lag_bewilligung_schweiz`); § 73 Abs 2 kennt keinen 13-Wochen-Durchschnitt wie § 10 Abs 2 AÜG (`lag_ohne_durchschnitt`).

## Annahmen und Lesarten

1. Eine Woche in § 73 Abs 6 sind sieben, drei Wochen 21 Kalendertage; § 77 zählt die Tage aufeinanderfolgender Überlassungen zusammen.
2. Der Vergleich mit dem Heimatrecht beim Urlaub (§ 74 Abs 1) rechnet in 365stel Werktagen, ohne Rundung.
3. Erheblich, sachlich und unumgänglich sind Wertungen des Aufrufers.

## Nicht modelliert

* `@nicht-modelliert p73/abs5/satz1: Zugang zu Wohlfahrtseinrichtungen zu gleichen Bedingungen, außer sachliche Gründe rechtfertigen Unterschiede`
* `@nicht-modelliert p74/abs2/satz1: zwingender Anspruch der aus dem Ausland Überlassenen, Günstigkeitsvergleich der Z 1 bis 3`
* `@nicht-modelliert p69/abs2: Begriff der Überlasserin bzw. des Überlassers`
* `@nicht-modelliert p69/abs3: Begriff der Beschäftigerin bzw. des Beschäftigers`
* `@nicht-modelliert p69/abs4: wahrer wirtschaftlicher Gehalt, Wertung im Einzelfall`
* `@nicht-modelliert p69/abs6/satz1: Geltung für aus dem Ausland Überlassene unbeschadet des sonst anzuwendenden Rechts`
* `@nicht-modelliert p69/abs6/satz2: Schweiz wie EWR, in `lag_bewilligungNoetig` berücksichtigt`
* `@nicht-modelliert p70/abs3: zwingende Ansprüche, keine Rechtsfolge zu rechnen`
* `@nicht-modelliert p70/abs4: Verbot von Umgehungsvereinbarungen, Wertung`
* `@nicht-modelliert p71/abs4: Bewilligung nur für bestimmte Zahl und Zeit`
* `@nicht-modelliert p71/abs5: Widerruf bei Wegfall der Voraussetzungen`
* `@nicht-modelliert p72/abs1/satz1: Arbeitgeberpflichten im Sozialversicherungsrecht bleiben`
* `@nicht-modelliert p72/abs1/satz2: Information über Nachtschwer- und Schwerarbeit`
* `@nicht-modelliert p72/abs1/satz3: Mitteilung erstatteter Meldungen`
* `@nicht-modelliert p72/abs3: Geltung von DHG und OrgHG, `DHG``
* `@nicht-modelliert p72/abs4: Verweis auf §§ 332, 333 ASVG`
* `@nicht-modelliert p73/abs1/satz1: monatliche Auszahlung und schriftliche Abrechnung`
* `@nicht-modelliert p73/abs1/satz2: Kollektivverträge der Überlasserin bleiben unberührt`
* `@nicht-modelliert p73/abs3: Geltung von Regeln des Beschäftigerbetriebs zu Urlaub und Arbeitszeit`
* `@nicht-modelliert p73/abs4: Kriterien der Vergleichbarkeit`
* `@nicht-modelliert p73/abs5/satz2: Beispiele für Wohlfahrtseinrichtungen`
* `@nicht-modelliert p74/abs2/z1: Entgeltfortzahlung, Günstigkeitsvergleich mit dem Heimatrecht`
* `@nicht-modelliert p74/abs2/z2: Kündigungsfristen und besonderer Schutz, Günstigkeitsvergleich`
* `@nicht-modelliert p74/abs2/z3: Kündigungsentschädigung, Günstigkeitsvergleich`
* `@nicht-modelliert p74/abs2/s1: Günstigkeitsvergleich je Anspruch`
* `@nicht-modelliert p74/abs3: Ansprüche nach § 73 bleiben`
* `@nicht-modelliert p75/t1: Informationspflicht über Kollektivvertrag, Einstufung und Grundlohn`
* `@nicht-modelliert p76/abs1: Beschäftiger als Arbeitgeber im Gleichbehandlungsrecht`
* `@nicht-modelliert p76/abs2: Reichweite, Auswahl und Arbeitsbedingungen`
* `@nicht-modelliert p76/abs4: Anfechtung nach § 142 Abs 7 (anderes Paket)`
* `@nicht-modelliert p76/abs5: Aufwandersatz der Überlasserin`
* `@nicht-modelliert p78/abs2/satz1: Verträge bleiben von der Untersagung unberührt`
* `@nicht-modelliert p79/abs1: Zuständigkeit für den Antrag`
* `@nicht-modelliert p79/abs2: Verfahren und Anhörung`
* `@nicht-modelliert p80/abs1: Überwachung durch die Behörden`
* `@nicht-modelliert p80/abs2/satz1: Auskunftspflichten gegenüber Behörden`
* `@nicht-modelliert p80/abs2/z1: Auskünfte`
* `@nicht-modelliert p80/abs2/z2: Unterlagen`
* `@nicht-modelliert p80/abs2/z3: Abschriften`
* `@nicht-modelliert p80/abs3: Zutritt und Einsicht`
* `@nicht-modelliert p80/abs4: Sozialversicherungsträger`
* `@nicht-modelliert p81/abs1: Amtshilfe`
* `@nicht-modelliert p81/abs2/satz1: Umfang der Unterstützung`
* `@nicht-modelliert p81/abs2/z1: Daten der Überlassenen`
* `@nicht-modelliert p81/abs2/z2: Daten der Überlasserin`
* `@nicht-modelliert p81/abs2/z3: Daten der Beschäftigerin`
* `@nicht-modelliert p81/abs2/s1: Übermittlung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69 bis 81 LAG (Überlassung: Begriff, Zustimmung, Bewilligung, Entgelt, Urlaub, Meldung, Untersagung) | `lag_bewilligung_schweiz`, `lag_ohne_durchschnitt`, `lag_meldung_grenze`

namespace AustrianLawLean.LAG.Ueberlassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AUeG

/-! ### § 69: Begriff -/

/-- § 69 Abs 1: Dritten zur Verfügung gestellt, um für sie und unter deren Kontrolle zu arbeiten.

    @key p69/abs1 -/
def lag_ueberlassungAbs1 (anDritteZurVerfuegung fuerDritte unterDerenKontrolle : Bool) : Bool :=
  anDritteZurVerfuegung && fuerDritte && unterDerenKontrolle

/-- § 69 Abs 5: Werkvertrag im Betrieb der Werkbestellerin, geprüft wie nach § 4 Abs 2 AÜG. Der Absatz gilt neben Abs 1 („insbesondere auch“): Trifft eine der Ziffern zu, liegt eine Überlassung vor, auch wenn `lag_ueberlassungAbs1` allein `false` gibt.

    @key p69/abs5/satz1, p69/abs5/z1, p69/abs5/z2, p69/abs5/z3, p69/abs5/z4 -/
def lag_werkvertragBeurteilung (w : Begriff.Werkvertrag) : Begriff.Beurteilung :=
  Begriff.beurteilung w

/-- Abweichung: Ohne Kontrolle der Dritten liegt nach § 69 Abs 1 keine Überlassung vor, nach § 3 AÜG genügt die Zurverfügungstellung zur Arbeitsleistung. -/
theorem lag_ueberlassung_ohne_kontrolle :
    lag_ueberlassungAbs1 true true false = false ∧
    Begriff.istUeberlassung { person := { arbeitsverhaeltnis := true }, anDrittenZurVerfuegung := true, betriebseigeneAufgaben := true } = true ∧
    lag_ueberlassungAbs1 true true true = true := by decide

/-- Beispiel: Ein einziges Merkmal genügt; ein echter Werkvertrag ist nur „kein Indiz“. -/
theorem lag_werkvertrag_beispiele :
    lag_werkvertragBeurteilung { unterscheidbaresWerk := true, vorwiegendEigenesMaterial := true, eingegliedertUnterAufsicht := false, haftetFuerErfolg := false } = .ueberlassung [4] ∧
    lag_werkvertragBeurteilung { unterscheidbaresWerk := true, vorwiegendEigenesMaterial := true, eingegliedertUnterAufsicht := false, haftetFuerErfolg := true } = .keinIndiz := by decide

/-! ### § 70: Zustimmung und Streik -/

/-- Gründe, aus denen die Überlassung nach § 70 nicht erfolgen darf. -/
inductive Hindernis where
  /-- Abs 1: keine ausdrückliche Zustimmung. -/
  | ohneZustimmung
  /-- Abs 2: der Betrieb ist von Streik oder Aussperrung betroffen. -/
  | streikOderAussperrung
  deriving DecidableEq, Repr

/-- § 70 Abs 1 und 2: Die Liste ist leer, wenn nach diesen Absätzen nichts entgegensteht.

    @key p70/abs1, p70/abs2 -/
def lag_ueberlassungshindernisse (ausdruecklichZugestimmt betriebImStreik : Bool) : List Hindernis :=
  (if ausdruecklichZugestimmt then [] else [.ohneZustimmung]) ++
  (if betriebImStreik then [.streikOderAussperrung] else [])

/-- Auch mit Zustimmung darf nicht in einen bestreikten Betrieb überlassen werden. -/
theorem lag_streik_trotz_zustimmung :
    lag_ueberlassungshindernisse true true = [.streikOderAussperrung] ∧
    lag_ueberlassungshindernisse false false = [.ohneZustimmung] ∧
    lag_ueberlassungshindernisse true false = [] := by decide

/-! ### § 71: Bewilligung der Überlassung vom Ausland nach Österreich -/

/-- Herkunft der Überlassung. -/
inductive Herkunft where
  | eu
  | ewr
  | schweiz
  | drittstaat
  deriving DecidableEq, Repr

/-- § 71 Abs 1 und 6: Eine Bewilligung braucht nur die Überlassung aus einem Drittstaat.

    @key p71/abs1, p71/abs6 -/
def lag_bewilligungNoetig : Herkunft → Bool
  | .drittstaat => true
  | _ => false

/-- § 71 Abs 2 und 3: Voraussetzungen und Ausschlussgründe wie § 16 Abs 4 und 5 AÜG; `none`, wenn keine Bewilligung nötig ist. „Kann erteilt
    werden“: `erteilbar` heißt nicht, dass ein Anspruch auf die Bewilligung besteht.

    @key p71/abs2/satz1, p71/abs2/z1, p71/abs2/z2, p71/abs2/z3, p71/abs3/satz1, p71/abs3/z1, p71/abs3/z2, p71/abs3/z3 -/
def lag_bewilligung (h : Herkunft) (antrag : Grenzueberschreitend.Antrag) : Option Grenzueberschreitend.Bewilligung :=
  if lag_bewilligungNoetig h then some (Grenzueberschreitend.pruefeBewilligung antrag) else none

/-- Abweichung: Aus der Schweiz braucht es nach § 71 Abs 6 keine Bewilligung; § 16a AÜG nimmt nur den EWR aus. -/
theorem lag_bewilligung_schweiz :
    lag_bewilligungNoetig .schweiz = false ∧ lag_bewilligungNoetig .eu = false ∧ lag_bewilligungNoetig .ewr = false ∧
    lag_bewilligungNoetig .drittstaat = true ∧
    Grenzueberschreitend.pruefe16 { richtung := .insInland } = .unzulaessig := by decide

/-- Beispiele: erteilbar nur mit allen drei Voraussetzungen und ohne Ausschlussgrund. -/
theorem lag_bewilligung_beispiele :
    lag_bewilligung .drittstaat { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true, keineGefaehrdungInlaendischer := true, erheblicheVerletzung := .nein } = some .erteilbar ∧
    lag_bewilligung .drittstaat { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := false, keineGefaehrdungInlaendischer := true, erheblicheVerletzung := .nein } = some .voraussetzungFehlt ∧
    lag_bewilligung .drittstaat { qualifizierteFachkraefteNotwendig := true, nurDurchUeberlassungVerfuegbar := true, keineGefaehrdungInlaendischer := true, unzulaessigeVermittlung := true } = some .ausgeschlossen ∧
    lag_bewilligung .schweiz { qualifizierteFachkraefteNotwendig := false, nurDurchUeberlassungVerfuegbar := false, keineGefaehrdungInlaendischer := false } = none := by decide

/-! ### § 72: Sozialversicherung -/

/-- Beschäftigungsort nach § 72 Abs 2. -/
inductive Ort where
  | betriebDerUeberlasserin
  | betriebDerBeschaeftigerin
  deriving DecidableEq, Repr

/-- § 72 Abs 2: Bei inländischer Überlasserin deren Betrieb, bei ausländischer der Beschäftigerbetrieb.

    @key p72/abs2/satz1, p72/abs2/z1, p72/abs2/z2 -/
def lag_beschaeftigungsort (ueberlasserinInlaendisch : Bool) : Ort :=
  if ueberlasserinInlaendisch then .betriebDerUeberlasserin else .betriebDerBeschaeftigerin

/-- Beide Fälle. -/
theorem lag_beschaeftigungsort_faelle :
    lag_beschaeftigungsort true = .betriebDerUeberlasserin ∧ lag_beschaeftigungsort false = .betriebDerBeschaeftigerin := by decide

/-! ### § 73: Entgelt und Gleichbehandlung -/

/-- § 73 Abs 1: Mindestentgelt je Stunde (Cent) aus Grundentgelt und Kollektivvertrag des Beschäftigerbetriebs, gerechnet wie `AUeG.Entgelt.mindestentgelt`
    (Lesart aus der AÜG-Judikatur, siehe Dateikopf).

    @key p73/abs1/satz3 -/
def lag_mindestentgelt (grundentgelt : Nat) (kvBeschaeftiger : Option Nat) : Nat :=
  Entgelt.mindestentgelt grundentgelt kvBeschaeftiger

/-- Beispiele: Der höhere Wert des Beschäftigerbetriebs gilt, ohne ihn das Grundentgelt (14,00 und 16,50 Euro je Stunde). -/
theorem lag_mindestentgelt_beispiele :
    lag_mindestentgelt 1400 (some 1650) = 1650 ∧ lag_mindestentgelt 1650 (some 1400) = 1650 ∧ lag_mindestentgelt 1400 none = 1400 := by decide

/-- § 73 Abs 2: Bei nachweislicher Leistungsbereitschaft und Beschäftigung unter dem vereinbarten Ausmaß wird auf Basis der vereinbarten Stunden
    bezahlt; `none`, wenn Abs 2 nichts sagt.

    @key p73/abs2 -/
def lag_bezahlteStunden (nachweislichBereit : Bool) (vereinbart beschaeftigt : Nat) : Option Nat :=
  if nachweislichBereit && beschaeftigt < vereinbart then some vereinbart else none

/-- Abweichung: Auch wer zuletzt mehr gearbeitet hat, bekommt nach § 73 Abs 2 nur die vereinbarten 20 Stunden (§ 10 Abs 2 AÜG: 14 Tage lang den Durchschnitt, hier 30). -/
theorem lag_ohne_durchschnitt :
    lag_bezahlteStunden true 20 0 = some 20 ∧ Entgelt.entgeltstunden 20 30 10 true false = 30 ∧
    lag_bezahlteStunden false 20 0 = none ∧ lag_bezahlteStunden true 20 20 = none := by decide

/-- § 73 Abs 6: Ob ein Kollektivvertrag Ausnahmen von Abs 1 vorsehen kann: nicht derselbe Kollektivvertrag in beiden Betrieben, diese Überlassung höchstens
    eine Woche und die Überlassungen im Kalenderjahr insgesamt höchstens drei Wochen. Ob er es tut, sagt der Kollektivvertrag.

    @key p73/abs6 -/
def lag_kvAusnahmeMoeglich (derselbeKollektivvertrag : Bool) (tageDieseUeberlassung tageImKalenderjahr : Nat) : Bool :=
  !derselbeKollektivvertrag && tageDieseUeberlassung ≤ 7 && tageImKalenderjahr ≤ 21

/-- Grenzen: sieben und 21 Tage reichen, acht oder 22 nicht mehr. -/
theorem lag_kvAusnahme_grenzen :
    lag_kvAusnahmeMoeglich false 7 21 = true ∧ lag_kvAusnahmeMoeglich false 8 21 = false ∧
    lag_kvAusnahmeMoeglich false 7 22 = false ∧ lag_kvAusnahmeMoeglich true 7 21 = false := by decide

/-! ### § 74: Überlassung aus dem Ausland -/

/-- § 74 Abs 1: Ist der österreichische Urlaub höher als der des Heimatstaats, bleibt der der Dauer der Überlassung entsprechende Teil der Differenz
    erhalten, hier in 365steln von Werktagen.

    @key p74/abs1/satz1, p74/abs1/satz2 -/
def lag_urlaubsDifferenz365 (werktageOesterreich werktageHeimat tageUeberlassen : Nat) : Nat :=
  (werktageOesterreich - werktageHeimat) * tageUeberlassen

/-- Beispiele: 30 statt 20 Werktage, 73 Tage überlassen: 730/365, also zwei Werktage; ist der Heimaturlaub höher, ist nichts offen. -/
theorem lag_urlaub_beispiele :
    lag_urlaubsDifferenz365 30 20 73 = 730 ∧ 730 = 2 * 365 ∧ lag_urlaubsDifferenz365 25 30 100 = 0 := by decide

/-! ### § 76 Abs 3: Abhilfe -/

/-- § 76 Abs 3: Die Überlasserin muss für Abhilfe sorgen, sobald sie weiß oder wissen muss, dass die Beschäftigerin Gleichbehandlungsvorschriften
    oder Diskriminierungsverbote nicht einhält.

    @key p76/abs3 -/
def lag_abhilfePflicht (weissOderMussWissen beschaeftigerinHaeltNichtEin : Wertung) : Wertung :=
  weissOderMussWissen.und beschaeftigerinHaeltNichtEin

/-- Beide Voraussetzungen sind nötig. -/
theorem lag_abhilfe_faelle :
    lag_abhilfePflicht .ja .ja = .ja ∧ lag_abhilfePflicht .nein .ja = .nein ∧ lag_abhilfePflicht .ja .nein = .nein ∧
    lag_abhilfePflicht .offen .ja = .offen := by decide

/-! ### § 77: Meldung -/

/-- § 77: Meldepflicht an die Bezirksverwaltungsbehörde, sobald die aufeinanderfolgenden Überlassungen im Kalenderjahr zusammen mehr als drei Wochen
    (21 Tage) dauern.

    @key p77/t1 -/
def lag_meldepflicht (tageJeUeberlassung : List Nat) : Bool :=
  decide (21 < tageJeUeberlassung.sum)

/-- Grenze: 21 Tage lösen noch nichts aus, 22 schon, auch mit verschiedenen Personen nacheinander. -/
theorem lag_meldung_grenze :
    lag_meldepflicht [10, 11] = false ∧ lag_meldepflicht [10, 12] = true ∧ lag_meldepflicht [7, 7, 7] = false ∧
    lag_meldepflicht [22] = true ∧ lag_meldepflicht [] = false := by decide

/-! ### § 78: Untersagung und Austritt -/

/-- § 78 Abs 1: Untersagung, wenn Pflichten erheblich oder wiederholt verletzt wurden und trotz schriftlicher Androhung der Untersagung neuerlich
    verletzt werden.

    @key p78/abs1 -/
def lag_untersagung (erheblich : Wertung) (wiederholt schriftlichAngedroht neuerlichVerletzt : Bool) : Wertung :=
  (erheblich.oder (Wertung.ofBool wiederholt)).und (Wertung.ofBool (schriftlichAngedroht && neuerlichVerletzt))

/-- Ohne schriftliche Androhung keine Untersagung; Wiederholung genügt auch ohne Erheblichkeit. -/
theorem lag_untersagung_faelle :
    lag_untersagung .nein true true true = .ja ∧ lag_untersagung .ja false true true = .ja ∧
    lag_untersagung .ja true false true = .nein ∧ lag_untersagung .ja true true false = .nein ∧
    lag_untersagung .offen false true true = .offen ∧ lag_untersagung .nein false true true = .nein := by decide

/-- § 78 Abs 2 Satz 2: Die Untersagung ist binnen drei Monaten ab Kenntnis ein wichtiger Grund für den Austritt (§ 109 Abs 1). Eine Erklärung vor der Kenntnis ist `offen`.

    @key p78/abs2/satz2 -/
def lag_austrittUntersagung (kenntnis erklaerung : Datum) : Wertung :=
  if Datum.lt erklaerung kenntnis then .offen else Elternkarenz.bisZum (kenntnis.plusMonate 3) erklaerung

/-- Grenztage: Kenntnis am 15. März 2027, rechtzeitig bis 15. Juni, am 16. nicht mehr. Kenntnis am 30. November 2027: Ende Februar 2028 (Schaltjahr). -/
theorem lag_austritt_grenzen :
    lag_austrittUntersagung ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧ lag_austrittUntersagung ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .nein ∧
    lag_austrittUntersagung ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧ lag_austrittUntersagung ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    lag_austrittUntersagung ⟨2027, 11, 30⟩ ⟨2028, 2, 29⟩ = .ja ∧ lag_austrittUntersagung ⟨2027, 11, 30⟩ ⟨2028, 3, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.LAG.Ueberlassung
