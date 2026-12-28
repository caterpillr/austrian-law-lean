import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Räume, Fluchtwege, Brandschutz und Erste Hilfe im Betrieb (§§ 20 bis 26 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 20 (`NOR40144422`), § 21 (`NOR12115190`), § 22 (`NOR12108919`), § 23 (`NOR40144423`), § 24 (`NOR12108921`), § 25 (`NOR40166426`), § 26 (`NOR40079666`).

Dazu aus der Arbeitsstättenverordnung (BGBl. II Nr. 368/1998): § 40 (`NOR40109329`), § 41 (`NOR12115163`).

* **Fluchtwege:** immer frei halten und gut sichtbar kennzeichnen.
* **Tageslicht:** Ein Raum mit ständigem Arbeitsplatz braucht Tageslicht und Sicht ins Freie, soweit Zweck und Arbeit das zulassen.
* **Ersthelfer:** mindestens einer ab dem ersten Beschäftigten, ab 20 gleichzeitig Beschäftigten zwei, in Büros erst ab 30. Das kann auch der Chef selbst sein. Kurs: 16 Stunden, danach spätestens alle vier Jahre eine Auffrischung.
* **Sanitätsraum:** ab 251 Beschäftigten immer, bei besonderer Unfallgefahr schon ab 101.
* **Seit wann:** § 25 gilt in dieser Fassung seit 1. Jänner 2015, die §§ 20 und 23 seit 1. Jänner 2013. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §20` bis `§26`.

* **VwGH 2005/02/0307, 11. 8. 2006** (`ECLI:AT:VWGH:2006:2005020307.X01`, `X02`): Die Regeln für Arbeitsstätten gelten auch für Arbeitsräume. Tageslicht und Sicht ins Freie müssen nicht nur gebaut sein, sondern auch während der Arbeit bestehen.
* **VwGH 2007/02/0004, 9. 10. 2007** (`ECLI:AT:VWGH:2007:2007020004.X04`): Fluchtwege müssen im ganzen Gebäude bis zum Endausgang passen, nicht nur in der eigenen Abteilung.
* **OGH 5 Ob 270/08d** (RS0124816, zuletzt 5 Ob 138/17f vom 21. 12. 2017): Kosten, die aus diesen Pflichten entstehen, kann der Vermieter nicht als Kosten nach § 23 Abs 2 lit a MRG auf die Mieter überwälzen.

## Zweifel

* **Ersthelfer ab 30:** Die Verordnung verlangt „bei je 10 weiteren“ Beschäftigten einen mehr. Ob der dritte schon ab 30 nötig ist oder erst ab 39, sagt sie nicht klar. Das Modell nennt beide Zahlen. Sicher ist die höhere.
* **Alte Gebäude:** Für Arbeitsstätten, die es schon vor bestimmten Stichtagen gab, hat die Verordnung Ausnahmen (§ 47). Sie sind nicht geprüft. Beim Sanitätsraum ist das Ergebnis dann `offen`, wenn erst die Verordnung ihn verlangt.
* **Abweichung von der Straßenverkehrsordnung nicht bekannt gemacht:** § 20 Abs 4 verlangt, sie bekannt zu machen, sagt aber nicht, ob sie sonst trotzdem gilt. Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p20/abs1: allgemeine Pflicht zu Einrichtung und Betrieb.
* @nicht-modelliert 10008910/p20/abs3: elektrische Anlagen.
* @nicht-modelliert 10008910/p20/abs5: Lagerungen.
* @nicht-modelliert 10008910/p20/abs7: Alarmsysteme im Bergbau.
* @nicht-modelliert 10008910/p21/abs1: Festigkeit des Gebäudes.
* @nicht-modelliert 10008910/p21/abs2: Tageslicht und Beleuchtung im Gebäude, soweit möglich.
* @nicht-modelliert 10008910/p21/abs3: Beschaffenheit der Ausgänge und Verkehrswege.
* @nicht-modelliert 10008910/p21/abs4/satz1: schnelles Verlassen der Arbeitsplätze.
* @nicht-modelliert 10008910/p21/abs4/satz2: Zahl und Maße der Fluchtwege.
* @nicht-modelliert 10008910/p21/abs5: behindertengerechte Gestaltung.
* @nicht-modelliert 10008910/p21/abs6: teilweise genutzte Gebäude.
* @nicht-modelliert 10008910/p22/abs2: Eignung für den Aufenthalt.
* @nicht-modelliert 10008910/p22/abs3: Luft und Raumklima.
* @nicht-modelliert 10008910/p22/abs4: Lärm, Gerüche, Nässe.
* @nicht-modelliert 10008910/p22/abs5: Fläche und Höhe.
* @nicht-modelliert 10008910/p22/abs6/satz2: Lage der Arbeitsplätze.
* @nicht-modelliert 10008910/p22/abs7: künstliche Beleuchtung.
* @nicht-modelliert 10008910/p23/abs2: Eignung sonstiger Betriebsräume.
* @nicht-modelliert 10008910/p23/abs3: Luft und Raumklima dort.
* @nicht-modelliert 10008910/p23/abs4: Beleuchtung dort.
* @nicht-modelliert 10008910/p24/abs2: schnelle Hilfe im Freien.
* @nicht-modelliert 10008910/p24/abs3: Wege im Freien.
* @nicht-modelliert 10008910/p24/abs4: Verweise für Gebäude auf Baustellen.
* @nicht-modelliert 10008910/p25/abs1: Vorkehrungen gegen Brand.
* @nicht-modelliert 10008910/p25/abs2: Maßnahmen zur Evakuierung.
* @nicht-modelliert 10008910/p25/abs6: Schutz vor Explosionen.
* @nicht-modelliert 10008910/p25/abs7: Blitzschutz.
* @nicht-modelliert 10008910/p25/abs8: Umstände, die zu berücksichtigen sind.
* @nicht-modelliert 10008910/p25/abs9: Brandschutz auf Baustellen.
* @nicht-modelliert 10008910/p26/abs1: allgemeine Vorkehrungen für Erste Hilfe.
* @nicht-modelliert 10008910/p26/abs4/satz2: Ausstattung des Sanitätsraums.
* @nicht-modelliert 10008910/p26/abs4/satz3: Kennzeichnung des Sanitätsraums.
* @nicht-modelliert 10008910/p26/abs5: Umstände, die zu berücksichtigen sind.
* @nicht-modelliert 10008910/p26/abs6/satz1: Erste Hilfe auf Baustellen.
* @nicht-modelliert 10008910/p26/abs6/satz3: Ausstattung auf Baustellen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 20 bis 26 ASchG, §§ 40, 41 Arbeitsstättenverordnung: Fluchtwege, Tageslicht, Brandschutz, Zahl der Ersthelfer, Sanitätsraum | `fluchtweg_immer_frei`, `ersthelfer_nach_groesse`, `sanitaetsraum_ab_251`

namespace AustrianLawLean.ASchG.Arbeitsraeume

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- § 21 Abs 4 Satz 3 und 4: Ist der Fluchtweg in Ordnung?
    * @key 10008910/p21/abs4/satz3
    * @key 10008910/p21/abs4/satz4 -/
def fluchtwegOk (freigehalten gekennzeichnet : Bool) : Bool := freigehalten && gekennzeichnet

/-- § 20 Abs 2: Ist ein Gefahrenbereich in Ordnung, etwa mit Absturzgefahr? `absperrungMoeglich`: Eine Vorrichtung gegen unbefugtes Betreten ist möglich. Gekennzeichnet sein muss er immer.
    * @key 10008910/p20/abs2/satz1
    * @key 10008910/p20/abs2/satz2
    * @key 10008910/p20/abs2/satz3 -/
def gefahrenbereichOk (absperrungMoeglich : Wertung) (abgesperrt gekennzeichnet : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool gekennzeichnet) (Wertung.oder (Wertung.ofBool abgesperrt) absperrungMoeglich.nicht)

/-- § 20 Abs 4 Satz 1 und 2: Gilt eine Regel der Straßenverkehrsordnung zur Verkehrssicherheit auch am Betriebsgelände? Sie gilt sinngemäß, außer eine Abweichung ist betrieblich notwendig. Ist die Abweichung nicht bekannt gemacht, ist es `offen` (siehe Zweifel).
    * @key 10008910/p20/abs4/satz1
    * @key 10008910/p20/abs4/satz2 -/
def strassenregelGilt (abweichungNotwendig : Wertung) (bekanntgemacht : Bool) : Wertung := if bekanntgemacht then abweichungNotwendig.nicht else Wertung.oder abweichungNotwendig.nicht .offen

/-- § 20 Abs 4: Hat der Betrieb mit einer Abweichung von der Straßenverkehrsordnung alles richtig gemacht? Sie muss notwendig und bekannt gemacht sein.
    * @key 10008910/p20/abs4/satz3 -/
def abweichungOk (notwendig : Wertung) (bekanntgemacht : Bool) : Wertung := Wertung.und notwendig (Wertung.ofBool bekanntgemacht)

/-- § 20 Abs 6, § 24 Abs 1: Welches Licht braucht der Ort zusätzlich? `besondersGefaehrlichOhneLicht`: Fällt das künstliche Licht aus, wäre es besonders gefährlich. `imFreien`: im Freien oder auf der Baustelle. Ergebnis: Sicherheitsbeleuchtung, künstliche Beleuchtung im Freien.
    * @key 10008910/p20/abs6
    * @key 10008910/p24/abs1 -/
def zusatzlicht (besondersGefaehrlichOhneLicht imFreien tageslichtReicht : Bool) : Bool × Bool := (besondersGefaehrlichOhneLicht, imFreien && !tageslichtReicht)

/-- Raum in einer Arbeitsstätte. -/
inductive Raum where
  /-- Mindestens ein ständiger Arbeitsplatz. -/
  | arbeitsraum
  /-- Dort wird nur vorübergehend gearbeitet, etwa im Lager. -/
  | sonstigerBetriebsraum
  /-- Dort wird nicht gearbeitet. -/
  | keines
  deriving DecidableEq, Repr

/-- § 22 Abs 1, § 23 Abs 1: Was für ein Raum ist es?
    * @key 10008910/p22/abs1
    * @key 10008910/p23/abs1 -/
def raumart (staendigerArbeitsplatz voruebergehendeArbeit : Bool) : Raum := if staendigerArbeitsplatz then .arbeitsraum else if voruebergehendeArbeit then .sonstigerBetriebsraum else .keines

/-- § 22 Abs 6 Satz 1: Braucht der Raum Tageslicht und Sicht ins Freie? `zweckLaesstZu`: Zweck des Raums und Art der Arbeit lassen es zu. Für sonstige Betriebsräume verlangt das Gesetz es nicht.
    * @key 10008910/p22/abs6/satz1 -/
def tageslichtNoetig (r : Raum) (zweckLaesstZu : Wertung) : Wertung := Wertung.und (Wertung.ofBool (r == .arbeitsraum)) zweckLaesstZu

/-- § 22 Abs 8, § 23 Abs 5: Ist der Fußboden in Ordnung? `eben`: ohne Unebenheiten, Löcher oder gefährliche Neigungen. `trittsicher`: befestigt oder fest, trittsicher und rutschfest. `warm`: am festen Arbeitsplatz genug isoliert. `isolierungAusgeschlossen`: aus arbeitstechnischen Gründen nicht möglich. Für Räume, in denen nicht gearbeitet wird, nennen diese Absätze keine Regel (`offen`).
    * @key 10008910/p22/abs8/satz1
    * @key 10008910/p22/abs8/satz2
    * @key 10008910/p22/abs8/satz3
    * @key 10008910/p23/abs5/satz1
    * @key 10008910/p23/abs5/satz2 -/
def bodenOk (r : Raum) (eben trittsicher warm isolierungAusgeschlossen : Bool) : Wertung := match r with
  | .arbeitsraum => Wertung.ofBool (eben && trittsicher && (warm || isolierungAusgeschlossen))
  | .sonstigerBetriebsraum => Wertung.ofBool (eben && trittsicher)
  | .keines => .offen

/-- § 25 Abs 3 und 4: Ist für den Brandfall vorgesorgt? `melderNoetig`: Brandmelder und Alarm sind erforderlich.
    * @key 10008910/p25/abs3/satz1
    * @key 10008910/p25/abs3/satz2
    * @key 10008910/p25/abs4/satz1
    * @key 10008910/p25/abs4/satz2 -/
def brandschutzOk (loescherVorhanden gekennzeichnet personenBestellt genugGeschult melder : Bool) (melderNoetig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (loescherVorhanden && gekennzeichnet && personenBestellt && genugGeschult)) (Wertung.oder (Wertung.ofBool melder) melderNoetig.nicht)

/-- § 26 Abs 2: Ist der Erste-Hilfe-Kasten in Ordnung?
    * @key 10008910/p26/abs2/satz1
    * @key 10008910/p26/abs2/satz2 -/
def ersteHilfeKastenOk (ausreichend anleitung gutErreichbar gekennzeichnet : Bool) : Bool := ausreichend && anleitung && gutErreichbar && gekennzeichnet

/-- § 26 Abs 3 mit § 40 Abs 1 der Verordnung: Wie viele Ersthelfer braucht der Betrieb? `n`: regelmäßig gleichzeitig Beschäftigte. `buero`: Büro oder ähnlich geringe Unfallgefahr. Ergebnis: Zahl nach der milderen und nach der strengeren Lesart (siehe Zweifel).
    * @key 10008910/p26/abs3/satz1
    * @key 10008910/p26/abs3/satz2
    * @key 10008910/p26/abs3/satz3 -/
def ersthelfer (buero : Bool) (n : Nat) : Nat × Nat :=
  let schritt := if buero then 20 else 10
  let ersteGrenze := if buero then 29 else 19
  let zweiteGrenze := if buero then 49 else 29
  if n = 0 then (0, 0) else if n ≤ ersteGrenze then (1, 1) else if n ≤ zweiteGrenze then (2, 2)
  else (2 + (n - zweiteGrenze) / schritt, 2 + (n - zweiteGrenze + schritt - 1) / schritt)

/-- § 40 Abs 4 Satz 2 der Verordnung: Hat der Betrieb genug Ersthelfer? `beschaeftigte`: Zahl der ausgebildeten Beschäftigten. `chefAusgebildet`: Der Arbeitgeber hat selbst die Ausbildung; er zählt mit. Zwischen milderer und strengerer Zahl ist es `offen`. -/
def genugErsthelfer (buero : Bool) (n beschaeftigte : Nat) (chefAusgebildet : Bool) : Wertung :=
  let da := beschaeftigte + (if chefAusgebildet then 1 else 0)
  if (ersthelfer buero n).2 ≤ da then .ja else if (ersthelfer buero n).1 ≤ da then .offen else .nein

/-- § 40 Abs 2 der Verordnung: Wie viele Stunden muss die Ausbildung zum Ersthelfer mindestens dauern? `n`: regelmäßig gleichzeitig Beschäftigte. Bis vier Leute genügt eine Unterweisung von sechs Stunden (nach dem 1. Jänner 1998), dazu die Auffrischung. Eine gleichwertige Ausbildung zählt auch, etwa die beim Bundesheer. -/
def kursStunden (n : Nat) : Nat := if n < 5 then 6 else 16

/-- § 40 Abs 3 der Verordnung: Tag, bis zu dem die nächste Auffrischung nötig ist. Alle vier Jahre acht Stunden oder, `geteilt`, alle zwei Jahre vier Stunden. `letzte`: Tag des Kurses oder der letzten Auffrischung. Auf einen freien Tag am Ende sollte man sich nicht verlassen. -/
def auffrischungBis (letzte : Datum) (geteilt : Bool) : Datum := letzte.plusJahre (if geteilt then 2 else 4)

/-- § 26 Abs 4 Satz 1 mit § 41 Abs 1 der Verordnung: Braucht die Arbeitsstätte einen Sanitätsraum? `n`: regelmäßig Beschäftigte. `erforderlich`: Für rasche Erste Hilfe ist er wegen besonderer Verhältnisse nötig. `besondereUnfallgefahr`: wegen der Arbeit, der Stoffe oder der Maschinen. `altbestand`: Für die Arbeitsstätte könnte eine Ausnahme der Verordnung gelten.
    * @key 10008910/p26/abs4/satz1 -/
def sanitaetsraum (n : Nat) (erforderlich besondereUnfallgefahr : Wertung) (altbestand : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (250 < n))) (Wertung.oder erforderlich (Wertung.und (Wertung.ofBool (decide (100 < n))) (if altbestand then Wertung.und besondereUnfallgefahr .offen else besondereUnfallgefahr)))

/-- § 26 Abs 6 Satz 2: Braucht die Baustelle einen Sanitätsraum oder Ähnliches? Nur wenn Lage und Zahl der Beschäftigten es notwendig machen. Eine feste Zahl gibt es nicht.
    * @key 10008910/p26/abs6/satz2 -/
def sanitaetsraumBaustelle (wegenLage wegenAnzahl : Wertung) : Wertung := Wertung.und wegenLage wegenAnzahl

/-- **Fluchtweg:** Er muss frei und gekennzeichnet sein. Eines allein genügt nicht. -/
theorem fluchtweg_immer_frei : fluchtwegOk true true = true ∧ fluchtwegOk false true = false ∧ fluchtwegOk true false = false := by decide

/-- **Absturzgefahr:** Der Bereich muss gekennzeichnet und, wenn möglich, abgesperrt sein. -/
theorem gefahrenbereich_absperren :
    gefahrenbereichOk .ja true true = .ja ∧ gefahrenbereichOk .ja false true = .nein ∧ gefahrenbereichOk .nein false true = .ja ∧ gefahrenbereichOk .nein false false = .nein ∧ gefahrenbereichOk .offen false true = .offen := by decide

/-- **Verkehr am Betriebsgelände:** Die Straßenverkehrsordnung gilt sinngemäß, außer der Betrieb muss davon abweichen. Eine Abweichung muss er bekannt machen; ob sie sonst trotzdem gilt, ist offen. -/
theorem stvo_am_betriebsgelaende :
    strassenregelGilt .nein true = .ja ∧ strassenregelGilt .nein false = .ja ∧ strassenregelGilt .ja true = .nein ∧ strassenregelGilt .ja false = .offen ∧
    abweichungOk .ja true = .ja ∧ abweichungOk .ja false = .nein ∧ abweichungOk .nein true = .nein ∧ abweichungOk .offen true = .offen := by decide

/-- **Licht:** Wo es ohne Licht gefährlich wird, braucht es eine Sicherheitsbeleuchtung. Im Freien braucht es Lampen, wenn das Tageslicht nicht reicht. -/
theorem licht_bei_gefahr : zusatzlicht true false true = (true, false) ∧ zusatzlicht false true false = (false, true) ∧ zusatzlicht false true true = (false, false) ∧ zusatzlicht false false false = (false, false) := by decide

/-- **Tageslicht:** Ein Büro braucht Tageslicht und Sicht ins Freie. Ein Lager ohne ständigen Arbeitsplatz nicht, ebenso wenig ein Raum, dessen Zweck es ausschließt. -/
theorem buero_mit_fenster :
    tageslichtNoetig (raumart true false) .ja = .ja ∧ tageslichtNoetig (raumart false true) .ja = .nein ∧ tageslichtNoetig (raumart true false) .nein = .nein ∧ tageslichtNoetig (raumart true true) .offen = .offen ∧ raumart false false = .keines ∧ raumart false true = .sonstigerBetriebsraum := by decide

/-- **Boden:** Löcher und rutschige Stellen sind überall verboten, wo gearbeitet wird. Eine Isolierung gegen Kälte braucht nur der feste Arbeitsplatz. -/
theorem boden_eben_und_rutschfest :
    bodenOk .arbeitsraum true true true false = .ja ∧ bodenOk .arbeitsraum true true false false = .nein ∧ bodenOk .arbeitsraum true true false true = .ja ∧ bodenOk .arbeitsraum false true true false = .nein ∧ bodenOk .arbeitsraum true false true false = .nein ∧
    bodenOk .sonstigerBetriebsraum true true false false = .ja ∧ bodenOk .sonstigerBetriebsraum false true true true = .nein ∧ bodenOk .sonstigerBetriebsraum true false true true = .nein ∧ bodenOk .keines true true true true = .offen := by decide

/-- **Brandschutz:** Ein Feuerlöscher allein genügt nicht. Es braucht auch zuständige Personen, geschulte Leute und die Kennzeichnung. -/
theorem feuerloescher_allein_reicht_nicht :
    brandschutzOk true true true true false .nein = .ja ∧ brandschutzOk true true true true false .ja = .nein ∧ brandschutzOk true true true true true .ja = .ja ∧ brandschutzOk true true true true false .offen = .offen ∧
    brandschutzOk false true true true true .nein = .nein ∧ brandschutzOk true false true true true .nein = .nein ∧ brandschutzOk true true false true true .nein = .nein ∧ brandschutzOk true true true false true .nein = .nein := by decide

/-- **Erste-Hilfe-Kasten:** Er braucht ausreichenden Inhalt, eine Anleitung, einen gut erreichbaren Platz und ein Schild. -/
theorem erste_hilfe_kasten :
    ersteHilfeKastenOk true true true true = true ∧ ersteHilfeKastenOk false true true true = false ∧ ersteHilfeKastenOk true false true true = false ∧ ersteHilfeKastenOk true true false true = false ∧ ersteHilfeKastenOk true true true false = false := by decide

/-- **Ersthelfer:** In der Werkstatt einer bis 19 Leute, zwei bis 29. Im Büro einer bis 29, zwei bis 49. Darüber je 10, im Büro je 20 weitere Leute einer mehr. -/
theorem ersthelfer_nach_groesse :
    ersthelfer false 0 = (0, 0) ∧ ersthelfer false 1 = (1, 1) ∧ ersthelfer false 19 = (1, 1) ∧ ersthelfer false 20 = (2, 2) ∧ ersthelfer false 29 = (2, 2) ∧ ersthelfer false 30 = (2, 3) ∧ ersthelfer false 39 = (3, 3) ∧ ersthelfer false 40 = (3, 4) ∧
    ersthelfer true 29 = (1, 1) ∧ ersthelfer true 30 = (2, 2) ∧ ersthelfer true 49 = (2, 2) ∧ ersthelfer true 50 = (2, 3) ∧ ersthelfer true 69 = (3, 3) ∧ ersthelfer true 70 = (3, 4) := by decide

/-- **Ersthelfer-Kurs:** In der Tischlerei mit sechs Leuten genügt es, wenn der Chef selbst einen Kurs von 16 Stunden hat. Nach einem Kurs am 11. Jänner 2027 ist die Auffrischung bis 11. Jänner 2031 fällig, geteilt schon bis 11. Jänner 2029. -/
theorem ersthelfer_kurs_und_auffrischung :
    genugErsthelfer false 6 0 true = .ja ∧ genugErsthelfer false 6 0 false = .nein ∧ genugErsthelfer false 30 2 false = .offen ∧ genugErsthelfer false 30 2 true = .ja ∧ genugErsthelfer false 30 1 false = .nein ∧ genugErsthelfer true 30 2 false = .ja ∧ genugErsthelfer false 30 1 true = .offen ∧ genugErsthelfer false 25 1 false = .nein ∧
    kursStunden 4 = 6 ∧ kursStunden 5 = 16 ∧ auffrischungBis ⟨2027, 1, 11⟩ false = ⟨2031, 1, 11⟩ ∧ auffrischungBis ⟨2027, 1, 11⟩ true = ⟨2029, 1, 11⟩ := by decide +kernel

/-- **Sanitätsraum:** ab 251 Beschäftigten immer. Ab 101, wenn die Arbeit besonders unfallgefährlich ist. In kleineren Betrieben nur, wenn rasche Hilfe ihn erfordert. -/
theorem sanitaetsraum_ab_251 :
    sanitaetsraum 251 .nein .nein false = .ja ∧ sanitaetsraum 250 .nein .nein false = .nein ∧ sanitaetsraum 101 .nein .ja false = .ja ∧ sanitaetsraum 100 .nein .ja false = .nein ∧ sanitaetsraum 100 .ja .nein false = .ja ∧
    sanitaetsraum 101 .nein .ja true = .offen ∧ sanitaetsraum 101 .nein .nein true = .nein ∧ sanitaetsraum 251 .nein .nein true = .ja ∧
    sanitaetsraumBaustelle .ja .ja = .ja ∧ sanitaetsraumBaustelle .ja .nein = .nein ∧ sanitaetsraumBaustelle .nein .ja = .nein := by decide

end AustrianLawLean.ASchG.Arbeitsraeume
