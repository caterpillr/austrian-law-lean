import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KtnDRG.Freistellungen

/-!
# Kärntner Dienstrechtsgesetz 1994: Erholungsurlaub der Landesbeamten (§§ 69 bis 77)

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 1. Jänner 2027. § 69 (LKT40013452), § 70 (LKT40020605, im
RIS ab 1. Dezember 2025), § 71 (LKT40013454), § 72 (LKT40013455), § 73 (LKT40017414, ab 1. Jänner 2023), § 74 (LKT40015355,
ab 1. März 2021), § 75 (LKT40013459), § 76 (LKT40015359, ab 1. März 2021), § 77 (LKT40015357, ab 1. März 2021). Gelesen wurden
die früheren Fassungen LKT40018558 und LKT40013453 (§ 70), LKT40014608 und LKT40013456 (§ 73), LKT40013457 (§ 74),
LKT40013460 (§ 76) und LKT40013461 (§ 77).

Das Gesetz gilt für Beamte des Landes Kärnten, nicht für Vertragsbedienstete und nicht für Landeslehrer (§ 1 Abs 4).

## Geltungsbeginn

Das RIS führt Landesrecht erst ab 2020 historisch; frühere Jahre sind hier nicht modelliert. Die reinen Rechenschritte
(Zwölftel, Beschäftigungsausmaß, Anrechnung, Verbrauchsgrenze) haben kein eigenes Datum und gelten für Jahre ab 2020. Die
übrigen Funktionen nehmen das Urlaubsjahr und geben davor `none` oder `offen`:

* Urlaubsausmaß (§ 70): ab dem Urlaubsjahr 2020. Die Stufen 224 und 264 Stunden stehen unverändert in allen gelesenen
  Fassungen. Anders gerechnet wird seit 2026 nur das Dienstalter (§ 70 Abs 6); es ist hier eine Eingabe.
* Kürzung nach § 70 Abs 3: ab 2024. § 82 (Sabbatical) steht erst seit 1. Dezember 2023 in der Aufzählung; für 2023 wäre
  zu teilen, das ist nicht modelliert.
* Verfall (§ 74): ab dem Urlaubsjahr 2020. Ältere Urlaubsjahre sind nicht
  modelliert. Für Urlaub, der bis 31. Dezember 2019 nicht verbraucht werden konnte, gibt es eine Sonderregel zur COVID-19-Krise
  (Anlage 11, Art. XXVII Abs 12, LGBl Nr 29/2020 iVm 117/2020).
* Krankheit und Pflege im Urlaub (§ 76) und Behinderung (§ 77): ab 2022, dem ersten vollen Kalenderjahr der gelesenen Fassungen.

## Quellen

§ 69: „Der Beamte hat in jedem Kalenderjahr Anspruch auf Erholungsurlaub.“

§ 70 Abs 1: „224 Stunden bei einem Dienstalter von weniger als 28 Jahren“, „264 Stunden“ „bei einem Dienstalter von 28 Jahren“ und
„für den Beamten der Allgemeinen Verwaltung der Dienstklasse VIII oder IX“.

§ 70 Abs 2: „beträgt das Urlaubsausmaß für jeden begonnenen Monat des Dienstverhältnisses ein Zwölftel des jährlichen
Ausmaßes“.

§ 70 Abs 3: „in dem Ausmaß, das dem um die Dauer dieser Zeiten verkürzten Kalenderjahr entspricht“.

§ 70 Abs 4: „Ergeben sich bei der Ermittlung des Urlaubsausmaßes gemäß Abs. 2 und 3 Teile von Stunden, so sind sie auf ganze
Stunden aufzurunden.“

§ 70 Abs 5: „Stichtag für die Ermittlung des Urlaubsausmaßes ist jeweils der 1. Juli. Das für das höhere Urlaubsausmaß
maßgebende Dienstalter gilt auch dann als am 1. Juli erreicht, wenn es vor Ablauf des dem Stichtag folgenden 30. September
vollendet wird.“

§ 72 Abs 1: „abweichend von § 70 Abs. 2 und § 73 Abs. 2, der volle Erholungsurlaub“.

§ 73 Abs 2: „ein Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat des Dienstverhältnisses nicht übersteigen“.

§ 74 Abs 1: „Der Anspruch auf Erholungsurlaub verfällt, wenn der Beamte den Erholungsurlaub nicht bis zum 31. Dezember des dem
Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“ … „so tritt der Verfall erst mit Ablauf des folgenden Kalenderjahres ein“
… „so wird der Verfallstermin um den Zeitraum der Karenz hinausgeschoben“.

§ 74 Abs 2: „Der Verfall tritt nicht ein, wenn es der Vorgesetzte oder die Dienstbehörde unterlassen hat“.

§ 76 Abs 1: „wenn die Erkrankung länger als drei Kalendertage gedauert hat, so viele Stunden auf das Urlaubsausmaß nicht
anzurechnen, wie der Beamte während der Tage seiner Erkrankung nach dem Dienstplan Dienst zu leisten hätte“.

§ 76 Abs 5: „Die Abs. 1 und 2 gelten auch für die notwendige Pflege eines Angehörigen gemäß § 80 Abs. 1 lit. a, Abs. 2a und
Abs. 6 während des Erholungsurlaubes mit der Maßgabe, dass die in Abs. 2 geregelte Nachweiserbringung im Hinblick auf den
Pflegebedarf des Angehörigen zu erfolgen hat.“

§ 71 Abs 2 Satz 2: „Nicht verfallene Ansprüche auf Erholungsurlaub aus vorangegangenen Kalenderjahren bleiben davon
unberührt.“ § 73 Abs 2 Satz 2: „so ist dieser nicht rückzuerstatten“.

§ 77 Abs 1 und 2: „um 16 Stunden, wenn am 1. Juli des jeweiligen Kalenderjahres eine der folgenden Voraussetzungen gegeben ist“;
„40 v.H. auf 32 Stunden“, „50 v.H. auf 40 Stunden“, „60 v.H. auf 48 Stunden“. Abs 3: „Der blinde Beamte hat jedenfalls Anspruch
auf Erhöhung des Urlaubsausmaßes um 48 Stunden.“

## Lesarten

* **§ 70 Abs 3 nach Kalendertagen.** ‚Dem verkürzten Kalenderjahr entspricht‘ wird als Anteil der Kalendertage gerechnet
  (Jahr mit 365 oder 366 Tagen). Eine Rechnung nach Monaten oder Arbeitstagen nennt das Gesetz nicht.
* **Vor Ablauf des 30. September.** Wird das Dienstalter am 30. September selbst vollendet, zählt das höhere Ausmaß noch für
  dieses Jahr.
* **Verfall ohne Verschiebung.** Der Verfall ist ein Zeitablauf, an dem keine Handlung hängt; das Ende des Jahres wird nicht auf
  einen Werktag verschoben. Die Gegenlesart (§ 903 ABGB) ändert nur, ob der Anspruch an den ersten Tagen des neuen Jahres noch
  besteht.
* **§ 73 Abs 2 ungerundet.** Die Verbrauchsgrenze nennt ‚ein Zwölftel des jährlichen Ausmaßes für jeden begonnenen Monat‘
  ohne Aufrundung; das Urlaubsausmaß des Eintritts- oder Austrittsjahres rundet dagegen auf ganze Stunden auf (§ 70 Abs 4,
  der nur Abs 2 und 3 nennt). Lesart: die ungerundete Grenze; Gegenlesart: die aufgerundete Zahl, weil man sonst das
  gebührende Ausmaß nicht verbrauchen dürfte. Zwischen beiden ist das Ergebnis offen.
* **§ 76 Abs 5, Angehörige.** Abs 5 verlangt ‚Pflege eines Angehörigen‘. Wer nach § 80 Abs 1 lit a im gemeinsamen Haushalt
  lebt, aber kein naher Angehöriger ist, ist als Angehöriger zweifelhaft (offen). Das Verschulden nach Abs 1 gilt
  sinngemäß mit. Die Erwerbstätigkeit nach Abs 3 nennt Abs 5 nicht.
* **Karenz in Tagen.** Der ‚Zeitraum der Karenz‘ wird in Tagen an den Verfallstermin angehängt.
* **Erhöhung nach § 77 Abs 2.** Die höheren Stufen setzen die Voraussetzung nach Abs 1 voraus, weil Abs 2 ‚das im Abs. 1
  genannte Ausmaß‘ erhöht. Die Blindenstufe (Abs 3) gilt ohne sie.

## Befunde

* Wer im Urlaub vier Tage krank ist, bekommt alle vier Tage zurück, nicht nur den vierten, wenn er nicht vorsätzlich oder
  grob fahrlässig krank wurde, gemeldet und nachgewiesen hat und keine dem Erholungszweck widersprechende Erwerbstätigkeit die
  Krankheit verursacht hat; bei
  drei Tagen bekommt er nichts zurück.
* Dasselbe gilt, wenn man im Urlaub mehr als drei Kalendertage notwendig einen nahen Angehörigen pflegt (Nachweis über den
  Pflegebedarf).
* Das höhere Urlaubsausmaß von 264 Stunden zählt schon im laufenden Jahr, wenn die 28 Dienstjahre bis 30. September voll werden.

## Spannungen

### Urlaub bei Änderung des Beschäftigungsausmaßes

* **Art:** Unionsrecht.
* **Wortlaut:** § 71 Abs 2 rechnet das Ausmaß ‚für das jeweilige Kalenderjahr‘ nach dem durchschnittlichen
  Beschäftigungsausmaß des ganzen Jahres neu; unberührt bleiben nur nicht verfallene Ansprüche aus früheren Jahren.
* **Rechtsprechung:** EuGH 22. April 2010, C-486/08 (Zentralbetriebsrat der Landeskrankenhäuser Tirols),
  ECLI:EU:C:2010:215. Nach Tenor 1 steht das Unionsrecht (Rahmenvereinbarung über Teilzeitarbeit, Richtlinie 97/81) einer
  Regelung entgegen, nach der beim Wechsel von Vollzeit zu Teilzeit der in der Vollzeit »erworbene Anspruch auf bezahlten Jahresurlaub, dessen Ausübung dem Arbeitnehmer während dieser Zeit nicht möglich war, reduziert wird«. EuGH
  11. November 2015, C-219/14 (Greenfield), Rn 35 und Tenor: Ansprüche sind für jeden Zeitraum getrennt nach dem damaligen
  Arbeitsrhythmus zu berechnen; bei einer Erhöhung der Stunden ist nur der Zeitraum danach nachzurechnen.
* **Modell:** `anteilig` rechnet den Durchschnitt des Jahres nach dem Wortlaut. Ob für die im selben Jahr vor der
  Herabsetzung erworbenen, noch nicht verbrauchten Stunden mehr gebührt, entscheidet das Modul nicht.

## Rechtsprechung

Gesucht am 1. Jänner 2027 im RIS: Rechtssätze von VwGH und LVwG zu K-DRG §§ 70, 73, 74, 76 und 77 (je 0 Treffer) und
Entscheidungstexte des VwGH zu ‚K-DRG‘ mit ‚Erholungsurlaub‘ (0 Treffer). VwGH Ro 2016/12/0019 und Ro 2016/12/0029 vom
21. Februar 2017 nennen § 70 nur im Zusammenhang mit dem Vorrückungsstichtag und dem Dienstalter (§ 70 Abs 6); das Modell
rechnet das Dienstalter nicht und stützt sich auf keine Entscheidung.

## Nicht modelliert

@key 20000360/p69
@nicht-modelliert 20000360/p70/abs6: Das Dienstalter (Vorrückung, Überstellung, Studienzeiten) ist eine Eingabe; seine Berechnung steht in §§ 143 bis 146.
@nicht-modelliert 20000360/p70/abs7: Welche Stunden der Dienstplan enthält, ist eine Tatsache.
@nicht-modelliert 20000360/p71/abs1/z2: Welche Freistellungen, Außerdienststellungen und Teilzeiten das Beschäftigungsausmaß ändern, ist in der Eingabe `anteilig` enthalten.
@nicht-modelliert 20000360/p71/abs1/z3: Die Erhöhung bei verlängertem Dienstplan wird nicht gerechnet (`anteilig` gibt über dem vollen Ausmaß `none`).
@nicht-modelliert 20000360/p72/abs2: Verbrauch eines Guthabens aus dem Vertragsdienstverhältnis und sein Verfall nach dessen Recht.
@nicht-modelliert 20000360/p73/abs1: Festlegung des Zeitpunkts mit Rücksicht auf dienstliche und persönliche Interessen, ungeteilte Hälfte: kein Rechenwert.
@nicht-modelliert 20000360/p75: Vorgriff auf künftige Ansprüche ist Ermessen.
@nicht-modelliert 20000360/p76/abs2/satz4: Ausländisches Zeugnis und Bestätigung gehören zur Eingabe `pflichtenErfuellt`.
-/

-- Modultabelle: §§ 69 bis 77 K-DRG (Erholungsurlaub der Kärntner Landesbeamten) | `jahresausmass_grenzen`, `krank_ab_viertem_tag`, `verfall_frueheste`, `behinderung_monoton`

namespace AustrianLawLean.KtnDRG.Erholungsurlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ausmaß -/

/-- Aufgerundete Division (§ 70 Abs 4).
    @key 20000360/p70/abs4 -/
def aufrunden (zaehler nenner : Nat) : Nat := (zaehler + nenner - 1) / nenner

/-- Die 28 Jahre Dienstalter gelten als am 1. Juli des Urlaubsjahres erreicht, wenn sie bis zum 30. September vollendet
    werden (§ 70 Abs 5).
    @key 20000360/p70/abs5 -/
def dienstalterErreicht (jahr : Nat) (vollendet28 : Datum) : Bool :=
  Datum.le vollendet28 ⟨jahr, 9, 30⟩

/-- Urlaubsausmaß in Stunden je Kalenderjahr (§ 70 Abs 1): 264 Stunden ab 28 Jahren Dienstalter oder in den Dienstklassen
    VIII und IX der Allgemeinen Verwaltung (am 1. Juli), sonst 224. Vor 2020 `none`.
    `vollendet28` ist der Tag, an dem die 28 Jahre Dienstalter voll werden.
    @key 20000360/p70/abs1 -/
def jahresausmass (jahr : Nat) (vollendet28 : Datum) (dienstklasseAchtOderNeun : Bool) : Option Nat :=
  if jahr < 2020 then none
  else if dienstalterErreicht jahr vollendet28 || dienstklasseAchtOderNeun then some 264
  else some 224

/-- Urlaubsausmaß im Jahr des Eintritts, des Austritts oder der Pensionierung (§ 70 Abs 2 und 4): je begonnenem Monat ein
    Zwölftel, auf ganze Stunden aufgerundet. Mehr als zwölf Monate gibt es in einem Jahr nicht.
    @key 20000360/p70/abs2 -/
def begonneneMonate (ausmass monate : Nat) : Option Nat :=
  if 12 < monate then none else some (aufrunden (ausmass * monate) 12)

/-- Urlaubsausmaß bei Karenz, Präsenz- oder Zivildienst, ungerechtfertigter Abwesenheit und ähnlichen Zeiten
    (§ 70 Abs 3 und 4): Anteil der nicht ausgefallenen Kalendertage, auf ganze Stunden aufgerundet. Vor 2024 `none`.
    @key 20000360/p70/abs3/satz1 -/
def gekuerzt (jahr ausmass ausfallTage : Nat) : Option Nat :=
  let tage := if Datum.schaltjahr jahr then 366 else 365
  if jahr < 2024 then none
  else if tage < ausfallTage then none
  else some (aufrunden (ausmass * (tage - ausfallTage)) tage)

/-- Was nach der Kürzung noch zu verbrauchen ist (‚soweit er noch nicht verbraucht worden ist‘, § 70 Abs 3): Bereits
    Verbrauchtes wird nicht zurückgefordert. -/
def restNachKuerzung (gekuerztesAusmass verbraucht : Nat) : Nat := gekuerztesAusmass - verbraucht

/-- Änderung des Ausmaßes mit dem Beschäftigungsausmaß (§ 71 Abs 1): `teil` von `voll` Wochenstunden (Durchschnitt des
    Jahres, Abs 2). Das Gesetz ordnet hier keine Rundung an: Geht es nicht auf, ist das Ergebnis `none`.
    `teil` ist der Durchschnitt des Kalenderjahres (§ 71 Abs 2 Satz 1); für das laufende Jahr siehe auch die Spannung zum
    Unionsrecht im Kopf.
    @key 20000360/p71/abs1/satz1
    @key 20000360/p71/abs1/z1
    @key 20000360/p71/abs2/satz1 -/
def anteilig (ausmass teil voll : Nat) : Option Nat :=
  if voll = 0 ∨ voll < teil then none
  else if ausmass * teil % voll = 0 then some (ausmass * teil / voll) else none

/-- Gesamtanspruch nach einer Änderung des Beschäftigungsausmaßes (§ 71 Abs 2): das neu berechnete Ausmaß des laufenden
    Jahres (`anteilig`) und die nicht verfallenen Ansprüche aus früheren Jahren (`altRest`), die unverändert bleiben.
    `none`, wo `anteilig` keine Zahl nennt.
    @key 20000360/p71/abs2/satz2 -/
def ktnUrlaubNachAenderung (ausmass teil voll altRest : Nat) : Option Nat :=
  (anteilig ausmass teil voll).map (· + altRest)

/-- Erstes Jahr als Beamter nach unmittelbar vorangegangenem Vertragsdienstverhältnis zum Land (§ 72 Abs 1): der volle
    Urlaub, abzüglich dessen, was im Vertragsdienstverhältnis für dasselbe Jahr schon verbraucht wurde.
    @key 20000360/p72/abs1 -/
def nachVertragsdienst (vollesAusmass schonVerbraucht : Nat) : Nat := vollesAusmass - schonVerbraucht

/-- Darf in den ersten zwölf Monaten des Dienstverhältnisses oder im Jahr seines Endes so viel verbraucht werden
    (§ 73 Abs 2)? `monate` sind die begonnenen Monate, höchstens zwölf (sonst `none`). Zwischen der ungerundeten und der auf
    ganze Stunden aufgerundeten Grenze ist die Antwort `offen` (Lesarten im Kopf). Nach § 72 Abs 1 gilt die Grenze im ersten
    Kalenderjahr nicht für Beamte, die unmittelbar vorher Vertragsbedienstete des Landes waren.
    @key 20000360/p73/abs2/satz1 -/
def verbrauchGrenzeEingehalten (ausmass monate verbrauch : Nat)
    (vorherVertragsbediensteter erstesKalenderjahr : Bool) : Option Wertung :=
  if 12 < monate then none
  else some <|
    if (vorherVertragsbediensteter && erstesKalenderjahr) || decide (verbrauch * 12 ≤ ausmass * monate) then .ja
    else if verbrauch ≤ aufrunden (ausmass * monate) 12 then .offen
    else .nein

/-- Muss ein Bezug, der im Jahr des Endes des Dienstverhältnisses für Urlaub über das anteilige Ausmaß hinaus ausgezahlt
    wurde, zurückgezahlt werden (§ 73 Abs 2 letzter Satz)? Endet das Dienstverhältnis in diesem Jahr, nein; sonst sagt der
    Satz nichts (`offen`).
    @key 20000360/p73/abs2/satz2 -/
def ktnUrlaubsbezugRueckforderung (endetImJahr : Bool) : Wertung :=
  if endetImJahr then .nein else .offen

/-! ## Verfall -/

/-- Letzter Tag, an dem der Urlaub eines Urlaubsjahres verbraucht werden kann (§ 74 Abs 1): 31. Dezember des Folgejahres,
    ein Jahr später, wenn der Verbrauch aus dienstlichen Gründen, wegen Krankheit, Unfalls oder Gebrechens (§ 56 Abs 2) oder
    wegen eines Beschäftigungsverbots nicht möglich war, und um die Tage einer Karenz hinausgeschoben. Vor dem Urlaubsjahr 2020 `none`.
    @key 20000360/p74/abs1 -/
def verfallEnde (urlaubsjahr : Nat) (verbrauchNichtMoeglich : Bool) (karenzTage : Nat) : Option Datum :=
  if urlaubsjahr < 2020 then none
  else
    let j := if verbrauchNichtMoeglich then urlaubsjahr + 2 else urlaubsjahr + 1
    some (Datum.plusTage ⟨j, 12, 31⟩ karenzTage)

/-- Ist der Anspruch am `stichtag` verfallen (§ 74)? `hingewirkt`: Hat Vorgesetzter oder Dienstbehörde rechtzeitig,
    unmissverständlich und nachweislich auf den Verbrauch hingewirkt (§ 45 Abs 1a)? Wenn nicht, tritt kein Verfall ein.
    @key 20000360/p74/abs2 -/
def verfallen (urlaubsjahr : Nat) (verbrauchNichtMoeglich : Bool) (karenzTage : Nat) (hingewirkt : Wertung)
    (stichtag : Datum) : Wertung :=
  match verfallEnde urlaubsjahr verbrauchNichtMoeglich karenzTage with
  | none => .offen
  | some ende => if Datum.le stichtag ende then .nein else hingewirkt

/-! ## Krankheit im Urlaub -/

/-- Stunden, die bei einer Erkrankung im Urlaub nicht auf das Urlaubsausmaß angerechnet werden (§ 76 Abs 1 bis 4): alle
    Dienstplanstunden der Krankheitstage, wenn die Erkrankung länger als drei Kalendertage dauert. Keine Rückrechnung, wenn
    vorsätzlich oder grob fahrlässig herbeigeführt, die Melde- und Nachweispflichten verletzt oder die Erkrankung durch eine
    dem Erholungszweck widersprechende Erwerbstätigkeit verursacht wurde. Abs 4: gilt auch für den Unfall.
    @key 20000360/p76/abs1
    @key 20000360/p76/abs2/satz1-3
    @key 20000360/p76/abs2/satz5-6
    @key 20000360/p76/abs3
    @key 20000360/p76/abs4 -/
def gutschrift (jahr kalendertage dienstplanStunden : Nat)
    (verschuldet pflichtenErfuellt durchErwerbVerursacht : Wertung) : Option Nat :=
  if jahr < 2022 then none
  else if kalendertage ≤ 3 then some 0
  else if verschuldet = .ja ∨ pflichtenErfuellt = .nein ∨ durchErwerbVerursacht = .ja then some 0
  else if verschuldet = .nein ∧ pflichtenErfuellt = .ja ∧ durchErwerbVerursacht = .nein then some dienstplanStunden
  else none

/-- Stunden, die bei notwendiger Pflege eines Angehörigen während des Urlaubs nicht auf das Urlaubsausmaß angerechnet
    werden (§ 76 Abs 5 mit Abs 1 und 2): alle Dienstplanstunden der Pflegetage, wenn die Pflege länger als drei Kalendertage
    dauert und Meldung und Nachweis (über den Pflegebedarf) erfüllt sind. `person` und `haushalt` beschreiben, wer gepflegt
    wird (§ 80 Abs 1 Schlussteil); wer im Haushalt lebt, aber kein naher Angehöriger ist, macht die Antwort offen, wer
    weder das noch das ist, zählt nicht. Vor 2022 `none`.
    @key 20000360/p76/abs5 -/
def gutschriftPflege (jahr kalendertage dienstplanStunden : Nat) (person : Freistellungen.Person) (haushalt : Bool)
    (pflegeNotwendig verschuldet pflichtenErfuellt : Wertung) : Option Nat :=
  if jahr < 2022 then none
  else if kalendertage ≤ 3 then some 0
  else if !(Freistellungen.naherAngehoeriger person || haushalt) then some 0
  else if pflegeNotwendig = .nein ∨ verschuldet = .ja ∨ pflichtenErfuellt = .nein then some 0
  else if Freistellungen.naherAngehoeriger person ∧ pflegeNotwendig = .ja ∧ verschuldet = .nein ∧ pflichtenErfuellt = .ja then
    some dienstplanStunden
  else none

/-! ## Behinderung -/

/-- Erhöhung des Urlaubsausmaßes wegen Behinderung (§ 77), in Stunden. `voraussetzung`: eine der vier Voraussetzungen des
    Abs 1 liegt am 1. Juli vor (Rente, Entscheidung oder Bescheinigung); `minderung` ist die Minderung der Erwerbsfähigkeit
    in Prozent am 1. Juli. Vor 2022 `none`.
    @key 20000360/p77/abs1
    @key 20000360/p77/abs2
    @key 20000360/p77/abs3 -/
def behinderungStunden (jahr : Nat) (voraussetzung : Bool) (minderung : Nat) (blind : Bool) : Option Nat :=
  if jahr < 2022 then none
  else
    let stufe :=
      if !voraussetzung then 0
      else if 60 ≤ minderung then 48
      else if 50 ≤ minderung then 40
      else if 40 ≤ minderung then 32
      else 16
    some (if blind then max stufe 48 else stufe)

/-! ## Sätze -/

/-- Das Ausmaß ist ab 2020 immer 224 oder 264 Stunden. -/
theorem jahresausmass_grenzen (jahr : Nat) (d : Datum) (k : Bool) (h : 2020 ≤ jahr) :
    jahresausmass jahr d k = some 224 ∨ jahresausmass jahr d k = some 264 := by
  unfold jahresausmass
  rw [ite_eq_right (by omega)]
  split
  · exact .inr rfl
  · exact .inl rfl

/-- Die Dienstklassen VIII und IX geben 264 Stunden unabhängig vom Dienstalter. -/
theorem dienstklasse_immer_hoch (jahr : Nat) (d : Datum) (h : 2020 ≤ jahr) : jahresausmass jahr d true = some 264 := by
  unfold jahresausmass
  rw [ite_eq_right (by omega), Bool.or_true]
  rfl

/-- Grenze am 30. September (Abs 5): Vollendung am 30. September zählt für das Jahr, am 1. Oktober nicht. -/
theorem stichtag_september :
    jahresausmass 2027 ⟨2027, 9, 30⟩ false = some 264 ∧ jahresausmass 2027 ⟨2027, 10, 1⟩ false = some 224 := by decide

example : jahresausmass 2027 ⟨2030, 1, 1⟩ false = some 224 ∨ jahresausmass 2027 ⟨2030, 1, 1⟩ false = some 264 :=
  jahresausmass_grenzen 2027 ⟨2030, 1, 1⟩ false (by decide)
example : jahresausmass 2027 ⟨2040, 1, 1⟩ true = some 264 := dienstklasse_immer_hoch 2027 ⟨2040, 1, 1⟩ (by decide)
example : jahresausmass 2019 ⟨2000, 1, 1⟩ false = none := by decide

example : begonneneMonate 224 12 = some 224 := by decide
example : begonneneMonate 224 1 = some 19 := by decide
example : begonneneMonate 264 5 = some 110 := by decide
example : begonneneMonate 224 13 = none := by decide

example : gekuerzt 2027 224 0 = some 224 := by decide
example : gekuerzt 2027 224 365 = some 0 := by decide
example : gekuerzt 2027 224 366 = none := by decide
example : gekuerzt 2028 224 366 = some 0 := by decide
example : gekuerzt 2027 224 182 = some 113 := by decide
example : gekuerzt 2023 224 10 = none := by decide
example : restNachKuerzung 113 150 = 0 ∧ restNachKuerzung 113 100 = 13 := by decide

example : anteilig 224 20 40 = some 112 := by decide
example : anteilig 224 30 40 = some 168 := by decide
example : anteilig 264 25 40 = some 165 := by decide
example : anteilig 224 25 35 = some 160 := by decide
example : anteilig 224 17 40 = none := by decide
example : anteilig 224 41 40 = none := by decide

example : nachVertragsdienst 224 80 = 144 := by decide

/-- Bis zur Grenze des § 73 Abs 2 ja, zwischen ihr und der aufgerundeten Zahl offen, darüber nein; für frühere
    Vertragsbedienstete gilt die Grenze nur im ersten Kalenderjahr nicht. -/
theorem ktn_verbrauch_grenze :
    verbrauchGrenzeEingehalten 224 6 112 false false = some .ja ∧ verbrauchGrenzeEingehalten 224 6 113 false true = some .nein
      ∧ verbrauchGrenzeEingehalten 224 1 18 false false = some .ja ∧ verbrauchGrenzeEingehalten 224 1 19 false false = some .offen
      ∧ verbrauchGrenzeEingehalten 224 1 20 false false = some .nein
      ∧ verbrauchGrenzeEingehalten 224 6 113 true true = some .ja
      ∧ verbrauchGrenzeEingehalten 224 6 113 true false = some .nein
      ∧ verbrauchGrenzeEingehalten 224 24 448 false false = none := by decide

/-- Wer am Ende des Dienstverhältnisses schon mehr Urlaubsbezug bekommen hat, muss ihn nicht zurückzahlen. -/
theorem ktn_urlaubsbezug_kein_rueckersatz :
    ktnUrlaubsbezugRueckforderung true = .nein ∧ ktnUrlaubsbezugRueckforderung false = .offen := by decide

/-- Alte, nicht verfallene Urlaubsstunden bleiben bei einer Änderung des Beschäftigungsausmaßes in voller Höhe. -/
theorem ktn_alturlaub_unveraendert (ausmass teil voll alt neu : Nat) (h : anteilig ausmass teil voll = some neu) :
    ktnUrlaubNachAenderung ausmass teil voll alt = some (neu + alt) := by
  simp [ktnUrlaubNachAenderung, h]

example : ktnUrlaubNachAenderung 224 20 40 80 = some 192 := ktn_alturlaub_unveraendert _ _ _ _ _ (by decide)
example : ktnUrlaubNachAenderung 224 17 40 80 = none := by decide

/-- Ohne Verschiebungsgrund (`verbrauchNichtMoeglich = false`) und ohne Karenz ist der Urlaub eines Jahres an keinem Tag bis
    zum Ende des Folgejahres verfallen. -/
theorem verfall_frueheste (u : Nat) (h : 2020 ≤ u) (w : Wertung) (s : Datum)
    (hs : Datum.le s ⟨u + 1, 12, 31⟩ = true) : verfallen u false 0 w s = .nein := by
  unfold verfallen verfallEnde
  rw [ite_eq_right (by omega)]
  have e : Datum.plusTage ⟨u + 1, 12, 31⟩ 0 = ⟨u + 1, 12, 31⟩ :=
    Datum.ofTag_toTag ⟨u + 1, 12, 31⟩ (by simp [Datum.gueltig, Datum.tageImMonat]) (by simp; omega)
  simp [e, hs]

example : verfallen 2026 false 0 .ja ⟨2027, 6, 1⟩ = .nein := verfall_frueheste 2026 (by decide) .ja _ (by decide)
example : verfallen 2026 false 0 .ja ⟨2027, 12, 31⟩ = .nein := by decide +kernel
example : verfallen 2026 false 0 .ja ⟨2028, 1, 1⟩ = .ja := by decide +kernel
/-- Ohne Hinwirken des Vorgesetzten verfällt nichts, auch Jahre später. -/
theorem ohne_hinwirken_kein_verfall (u : Nat) (m : Bool) (k : Nat) (s : Datum) :
    verfallen u m k .nein s ≠ .ja := by
  unfold verfallen
  split
  · decide
  · split <;> decide

example : verfallen 2026 true 0 .ja ⟨2028, 12, 31⟩ = .nein := by decide +kernel
example : verfallen 2026 true 0 .ja ⟨2029, 1, 1⟩ = .ja := by decide +kernel
example : verfallEnde 2026 false 30 = some ⟨2028, 1, 30⟩ := by decide +kernel
example : verfallEnde 2019 false 0 = none := by decide
example : verfallen 2019 false 0 .ja ⟨2027, 1, 1⟩ = .offen := by decide
example : verfallen 2026 false 0 .offen ⟨2028, 1, 1⟩ = .offen := by decide +kernel

/-- Krankheit im Urlaub 2027 ohne Verschulden, mit erfüllten Pflichten und ohne schädliche Erwerbstätigkeit: bis drei
    Kalendertage kommt nichts zurück, ab vier Tagen alle Dienstplanstunden. -/
theorem krank_ab_viertem_tag (tage stunden : Nat) :
    gutschrift 2027 tage stunden .nein .ja .nein = some (if tage ≤ 3 then 0 else stunden) := by
  unfold gutschrift
  by_cases h : tage ≤ 3 <;> simp [h]

example : gutschrift 2027 3 24 .nein .ja .nein = some 0 ∧ gutschrift 2027 4 32 .nein .ja .nein = some 32 := by decide

example : gutschrift 2027 10 60 .ja .ja .nein = some 0 := by decide
example : gutschrift 2027 10 60 .nein .nein .nein = some 0 := by decide
example : gutschrift 2027 10 60 .nein .ja .ja = some 0 := by decide
example : gutschrift 2027 10 60 .offen .ja .nein = none := by decide
example : gutschrift 2027 10 60 .nein .offen .nein = none := by decide
example : gutschrift 2027 10 60 .nein .ja .offen = none := by decide
example : gutschrift 2021 10 60 .nein .ja .nein = none := by decide

/-- Pflege eines nahen Angehörigen im Urlaub 2027 mit Meldung und Nachweis: ab vier Kalendertagen kommen alle
    Dienstplanstunden zurück, bis drei Tage nichts. -/
theorem ktn_pflege_im_urlaub (tage stunden : Nat) :
    gutschriftPflege 2027 tage stunden .geradeLinie false .ja .nein .ja = some (if tage ≤ 3 then 0 else stunden) := by
  unfold gutschriftPflege
  by_cases h : tage ≤ 3 <;> simp [h, Freistellungen.naherAngehoeriger]

example : gutschriftPflege 2027 3 24 .geradeLinie false .ja .nein .ja = some 0
    ∧ gutschriftPflege 2027 4 32 .geradeLinie false .ja .nein .ja = some 32 := by decide
example : gutschriftPflege 2027 10 60 .sonstige false .ja .nein .ja = some 0 := by decide
example : gutschriftPflege 2027 10 60 .sonstige true .ja .nein .ja = none := by decide
example : gutschriftPflege 2027 10 60 .geradeLinie false .nein .nein .ja = some 0 := by decide
example : gutschriftPflege 2027 10 60 .geradeLinie false .ja .ja .ja = some 0 := by decide
example : gutschriftPflege 2027 10 60 .geradeLinie false .ja .nein .nein = some 0 := by decide
example : gutschriftPflege 2027 10 60 .geradeLinie false .offen .nein .ja = none
    ∧ gutschriftPflege 2027 10 60 .geradeLinie false .ja .offen .ja = none
    ∧ gutschriftPflege 2027 10 60 .geradeLinie false .ja .nein .offen = none := by decide
example : gutschriftPflege 2021 10 60 .geradeLinie false .ja .nein .ja = none := by decide

/-- Bei gleicher Lage gibt eine höhere Minderung der Erwerbsfähigkeit nie weniger Stunden. -/
theorem behinderung_monoton (j : Nat) (v b : Bool) (m n : Nat) (h : m ≤ n) (a c : Nat)
    (ha : behinderungStunden j v m b = some a) (hc : behinderungStunden j v n b = some c) : a ≤ c := by
  unfold behinderungStunden at ha hc
  split at ha
  · cases ha
  · rename_i hj
    rw [ite_eq_right hj] at hc
    cases v <;> cases b <;> simp at ha hc <;> subst ha <;> subst hc <;> (try omega) <;>
      (repeat' split) <;> omega

example : (16 : Nat) ≤ 32 := behinderung_monoton 2027 true false 39 40 (by decide) 16 32 (by decide) (by decide)
example : behinderungStunden 2027 true 39 false = some 16 := by decide
example : behinderungStunden 2027 true 40 false = some 32 := by decide
example : behinderungStunden 2027 true 49 false = some 32 := by decide
example : behinderungStunden 2027 true 50 false = some 40 := by decide
example : behinderungStunden 2027 true 59 false = some 40 := by decide
example : behinderungStunden 2027 true 60 false = some 48 := by decide
example : behinderungStunden 2027 false 70 false = some 0 := by decide
example : behinderungStunden 2027 false 0 true = some 48 := by decide
example : behinderungStunden 2027 true 100 true = some 48 := by decide
example : behinderungStunden 2021 true 40 false = none := by decide

-- Grenze der zwölf Monate; 200 Stunden und fünf Monate ergeben 83⅓, die 84. Stunde ist offen.
example : verbrauchGrenzeEingehalten 200 12 200 false false = some .ja ∧ verbrauchGrenzeEingehalten 200 13 0 false false = none
    ∧ verbrauchGrenzeEingehalten 200 5 84 false false = some .offen := by decide +kernel
-- Die Pflege im Urlaub zählt ab 2022.
example : gutschriftPflege 2022 4 32 .geradeLinie false .ja .nein .ja = some 32
    ∧ gutschriftPflege 2021 4 32 .geradeLinie false .ja .nein .ja = none := by decide +kernel

end AustrianLawLean.KtnDRG.Erholungsurlaub
