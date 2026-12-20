import AustrianLawLean.UStG.Veranlagung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Entfall der Voranmeldung und Meldezeitraum im Binnenmarkt

UStG § 21 Abs 1 und 2, BGBl II 206/1998 §§ 1, 2 und 4 Abs 4 idF II 401/2024,
Binnenmarkt Art 21 Abs 3, 7 bis 9 iVm BAO § 108 Abs 3 und § 135. Rechtsstand 20.12.2026.
Die Pflicht zur Zahlung bleibt eigenständig. Eine Aufforderung ist eine Tatsache,
keine automatisch aus früheren Verstößen abgeleitete Ermessensentscheidung.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 Art 21 (NOR40278432).

Art 21 Abs 3 Satz 3 (Auszug): „Unternehmer, für die das Kalendervierteljahr der Voranmeldungszeitraum ist (§ 21 Abs. 2), haben diese Meldung bis“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 21 (NOR40265464)
* Voranmeldungs-VO § 1 (NOR40267483)
* Voranmeldungs-VO § 2 (NOR12056698)
* Voranmeldungs-VO § 4 (NOR40267484)
* BAO § 108 (NOR12043881)
* BAO § 135 (NOR40043933)
* ARG § 7 (NOR40213419)

## Geprüfte Beträge

Die Beträge sind am 20.12.2026 gegen den RIS-Text gelesen: Umsatzgrenze 55 000 Euro „nicht überstiegen“ (Voranmeldungs-VO § 1 Satz 1), Ausklammerung der nach § 6 Abs 1 Z 7 bis 28 UStG steuerfreien Umsätze (§ 1 Satz 2), Verspätungszuschlag höchstens 1 % der Summe und höchstens 2 200 Euro (Art 21 Abs 9 Satz 2), Zuschläge, die 50 Euro „nicht erreichen“, sind nicht festzusetzen (BAO § 135 Satz 3: genau 50 Euro sind also festsetzbar). Nicht gelesen ist Art 263 Abs 1a der Richtlinie 2006/112/EG: Im abgerufenen Text der Richtlinie fehlt der Absatz, die Betragsgrenze der Quartalsbedingung ist daher eine Annahme.

## Verwaltungslesart

UStR 2000 Rz 2751 (Fassung Nr. 23, gültig ab 25.11.2026, abgerufen am 20.12.2026) nennt die Ausklammerung der steuerfreien Umsätze nur, ‚sofern sich für den Voranmeldungszeitraum weder eine Vorauszahlung noch ein Überschuss ergibt‘. Die Verordnung selbst sagt das nicht. Das Modell führt beide Sichten (Typ UmsatzLesart) und lässt den Entfall offen, wenn sie verschieden ausgehen. Ein Eintrag im Richtlinienregister fehlt noch.

## Rechtsprechung
VwGH 16.12.2003, 2000/15/0155 betrifft die Verrechnung bei einer Vorauszahlung. Keine Aussage zur heutigen Umsatzgrenze. EuGH C-580/16 betrifft die Dreieckskonstellation, keine allgemeine Heilung verspäteter Meldungen.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`, 20.12.2026): 111 Mutanten, 103 gültig, 99 getötet, 4 überlebt, 8 ungültig. Die Überlebenden sind gleichwertig: Tausch der Argumente von aufstellungNoetig (die Verknüpfung ist symmetrisch), die Notifikation des Karfreitags in der Fristregel (ohne Wirkung bei den Regeln avg33 und art5 mit Karfreitag frei) und der Tag 0 oder 2 statt 1 beim Monatsschritt der Meldefrist (nur der Monat geht ein).

## Nicht modelliert
Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004929/art21/t1, 10004929/art21/abs1-2, 10004929/art21/abs3/satz1-2, 10004929/art21/abs3/satz4-5, 10004929/art21/abs4, 10004929/art21/abs6: Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
@nicht-modelliert 10004929/art21/abs7/satz2-3, 10004929/art21/abs9/satz1, 10004929/art21/abs10-11, 10005119/p1/t1/satz1, 10005119/p4/abs1-3: Die Prüfung setzt qualifizierte Inlandsumsätze und gewöhnliche Lieferungen voraus. Andere Meldetatbestände und Zuständigkeit sind getrennt zu prüfen.
@nicht-modelliert 10003940/p135/t1/satz1-2: Nur die Untergrenze von 50 Euro aus Satz 3 und der Deckel des Art 21 Abs 9 Satz 2 sind gerechnet, nicht das Ermessen, die Entschuldbarkeit der Verspätung und der Höchstsatz von 10 Prozent.
## Befunde
Bei Zahllast oder Überschuss zieht die Verwaltungslesart die steuerfreien Umsätze anders als die Wortlautlesart der VO nicht ab. Der Entfall der Pflicht ersetzt keine UVA zur Geltendmachung eines Überschusses. Eine gemeldete Zahlung ist noch kein Nachweis der fristgerechten Gutschrift. Die ZM für Dreiecksgeschäfte folgt einer anderen Zeitregel. Art 263 Abs 1a MwStSystRL hat eine eigene Quartalsbedingung. Bei Überschreitung muss die Umstellung ab dem Überschreitungsmonat einschließlich der Vormonate des Quartals getrennt geprüft werden. Ob die Respirofrist für die Befreiung genügt, ist gesondert zu prüfen. Die ZM-Obergrenze ersetzt keine Prüfung des Mindestbetrags.

## Spannungen

* **Verordnung gegen Verwaltungslesart** (entfall) — Voranmeldungs-VO § 1 Satz 2 gegen UStR 2000 Rz 2751. Bei Zahllast oder Überschuss rechnet die Wortlautlesart die steuerfreien Umsätze heraus, die Verwaltungslesart nicht. Der Entfall bleibt dort offen, wo beide Sichten verschieden ausgehen.
-/
-- Modultabelle: UVA-Entfall und Quartals-ZM | `uva_aufstellung_gdw`, `uva_entfall_null_umsatzgrenze`, `uva_entfall_aufgefordert`, `zm_festsetzbar_gdw`, `zm_grenze_deckel`, `zm_korrektur_nach_abgabe`
namespace AustrianLawLean.UStG.Meldepflicht
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Veranlagung (Zeitraum aufstellungNoetig)

/-- Saldo des Voranmeldungszeitraums. Eine Zahllast von 0 Cent ist unmöglich und wird als null eingegeben. -/
inductive Saldo where
  | zahlung (sollCent : Nat) (fristgerechtCent : Option Nat)
  | null
  | ueberschuss
  deriving Repr, DecidableEq

/-- Wie die Umsatzgrenze der Voranmeldungs-VO gerechnet wird: nach dem Wortlaut der Verordnung (steuerfreie Umsätze
    stets heraus) oder nach der Verwaltungslesart UStR 2000 Rz 2751 (nur heraus, wenn weder Vorauszahlung noch
    Überschuss entsteht). -/
inductive UmsatzLesart where
  | verordnung | verwaltung
  deriving Repr, DecidableEq

/-- Nur die Ausnahme der VO, ein Entfall nach § 1, nie eine Aussage über die Pflicht außerhalb der Verordnung (dort gilt
    § 21 Abs 1 UStG, also keine Befreiung). Das Voranmeldungsjahr ist das Jahr des Voranmeldungszeitraums, der
    Umsatz ist der des Vorjahrs (Voranmeldungs-VO § 1 Satz 1: „im vorangegangenen Kalenderjahr“), ebenso die davon
    nach § 6 Abs 1 Z 7 bis 28 UStG befreiten Umsätze (Satz 2), alles in Cent. Vor 2025 gilt eine ältere Fassung der
    Verordnung (§ 4 Abs 4): none heißt dort nicht modelliert. none ist auch die Antwort auf unmögliche Eingaben
    (befreite Umsätze über dem Gesamtumsatz, eine Zahllast von 0 Cent statt null, auch bei einer Aufforderung nach § 2) und
    auf eine noch offene fristgerechte Entrichtung. some false heißt: kein Entfall nach der VO.
    @key 10005119/p1/t1/satz2, 10005119/p2, 10005119/p4/abs4 -/
def entfallNach (lesart : UmsatzLesart) (voranmeldungsjahr umsatzVorjahr befreitVorjahr : Nat)
    (aufgefordert : Bool) (s : Saldo) : Option Bool :=
  if voranmeldungsjahr < 2025 ∨ befreitVorjahr > umsatzVorjahr then none
  else if (match s with | .zahlung 0 _ => true | _ => false) then none
  else if aufgefordert ||
      decide (umsatzVorjahr - (if lesart == .verordnung || s == .null then befreitVorjahr else 0) > 5500000)
    then some false
  else match s with
    | .zahlung n bezahlt => bezahlt.map (fun p => decide (n ≤ p))
    | _ => some true

/-- Voranmeldungs-VO § 1 Satz 1: Eine fristgerechte Zahlung der Vorauszahlung zur Gänze oder keine Vorauszahlung, und ein
    Vorjahresumsatz von höchstens 55 000 Euro. Ohne Vorgabe der Lesart bleibt der Entfall offen, wenn die Wortlautlesart
    der Verordnung und die Verwaltungslesart verschieden ausgehen.
    @key 10005119/p1/t1/satz1 -/
def entfall (voranmeldungsjahr umsatzVorjahr befreitVorjahr : Nat) (aufgefordert : Bool) (s : Saldo) : Option Bool := do
  let a ← entfallNach .verordnung voranmeldungsjahr umsatzVorjahr befreitVorjahr aufgefordert s
  let b ← entfallNach .verwaltung voranmeldungsjahr umsatzVorjahr befreitVorjahr aufgefordert s
  guard (a == b)
  return a

/-- Eine Aufstellung der Besteuerungsgrundlagen ist nötig, wenn die Voranmeldung entfällt und sich eine Zahllast oder
    ein Überschuss ergibt (UStG § 21 Abs 1 Satz 9). -/
def aufstellung (s : Saldo) (entfaellt : Bool) : Bool :=
  aufstellungNoetig entfaellt (match s with | .null | .zahlung 0 _ => false | _ => true)

/-- Ohne Zahllast und ohne Überschuss ist keine Aufstellung nötig, sonst (bei entfallender Voranmeldung) schon. Das gilt
    auch für den Überschuss. -/
theorem uva_aufstellung_gdw (s : Saldo) :
    aufstellung s true = false ↔ (s = .null ∨ ∃ f, s = .zahlung 0 f) := by
  cases s with
  | zahlung n f => cases n <;> simp [aufstellung, aufstellungNoetig]
  | null => simp [aufstellung, aufstellungNoetig]
  | ueberschuss => simp [aufstellung, aufstellungNoetig]

/-- Ohne Zahllast und ohne Überschuss entscheidet allein die Umsatzgrenze von 55 000 Euro, und genau 55 000 Euro genügen
    (nicht überstiegen). Gilt für beide Lesarten, wenn nichts befreit ist. -/
theorem uva_entfall_null_umsatzgrenze (l : UmsatzLesart) (j u : Nat) (h : 2025 ≤ j) :
    entfallNach l j u 0 false .null = some (decide (u ≤ 5500000)) := by
  simp [entfallNach, Nat.not_lt.mpr h]
  by_cases hu : u ≤ 5500000 <;> simp [hu] <;> omega

/-- Eine Aufforderung nach § 2 der Verordnung schließt den Entfall aus, unabhängig von der Umsatzgrenze und von der
    Lesart (bei möglichen Eingaben). -/
theorem uva_entfall_aufgefordert (l : UmsatzLesart) (j u b : Nat) (s : Saldo) (hj : 2025 ≤ j) (hb : b ≤ u)
    (hs : ∀ f, s ≠ .zahlung 0 f) : entfallNach l j u b true s = some false := by
  cases s with
  | zahlung n f => cases n with
    | zero => exact absurd rfl (hs f)
    | succ n => simp [entfallNach, Nat.not_lt.mpr hj, Nat.not_lt.mpr hb]
  | null => simp [entfallNach, Nat.not_lt.mpr hj, Nat.not_lt.mpr hb]
  | ueberschuss => simp [entfallNach, Nat.not_lt.mpr hj, Nat.not_lt.mpr hb]

/-- Art 21 Abs 9 Satz 2: Obergrenze des Verspätungszuschlags. Die Summe der Bemessungsgrundlagen in Cent; 1 % davon sind
    ebenso viele Hundertstelcent, die Obergrenze ist der kleinere Wert aus 1 % der Summe und 2 200 Euro (22 000 000
    Hundertstelcent). Nur Obergrenze des Ermessens, nicht die Höhe des Zuschlags.
    @key 10004929/art21/abs9/satz2 -/
def zmGrenze (summeBemessungsgrundlagenCent : Nat) : Nat := min summeBemessungsgrundlagenCent 22000000

/-- BAO § 135 Satz 3: Zuschläge, die 50 Euro (500 000 Hundertstelcent) „nicht erreichen“, sind nicht festzusetzen; genau 50
    Euro sind festsetzbar. Rundet erst § 204 Abs 1 BAO den Höchstbetrag auf 50 Euro auf (499 950 bis 499 999
    Hundertstelcent), ist die Rundung des Zuschlags nicht entschieden: none. Mögliche Festsetzung nach der
    Betragsprüfung, ohne Ermessensentscheidung.
    @key 10003940/p135/t1/satz3 -/
def zmFestsetzbar (summeBemessungsgrundlagenCent : Nat) : Option Bool :=
  if zmGrenze summeBemessungsgrundlagenCent < 499950 then some false
  else if zmGrenze summeBemessungsgrundlagenCent < 500000 then none else some true

/-- Festsetzbar genau ab 50 Euro der Obergrenze; unter 49,995 Euro nie; dazwischen offen. -/
theorem zm_festsetzbar_gdw (s : Nat) :
    (zmFestsetzbar s = some true ↔ 500000 ≤ zmGrenze s) ∧
    (zmFestsetzbar s = some false ↔ zmGrenze s < 499950) := by
  unfold zmFestsetzbar
  by_cases h1 : zmGrenze s < 499950
  · simp [h1]; omega
  · by_cases h2 : zmGrenze s < 500000 <;> simp [h1, h2] <;> omega

/-- Die Obergrenze liegt nie über 1 % der Summe (in Hundertstelcent die Summe in Cent) und nie über 2 200 Euro. -/
theorem zm_grenze_deckel (s : Nat) : zmGrenze s ≤ s ∧ zmGrenze s ≤ 22000000 := by
  unfold zmGrenze; omega

example : zmFestsetzbar 499949 = some false ∧ zmFestsetzbar 499950 = none ∧
    zmFestsetzbar 500000 = some true := by decide

example : aufstellung (.zahlung 0 none) true = false ∧ zmGrenze 22000001 = 22000000 := by decide

example : entfallNach .verordnung 2026 5500001 1 false (.zahlung 100 (some 100)) = some true ∧
    entfallNach .verwaltung 2026 5500001 1 false (.zahlung 100 (some 100)) = some false ∧
    entfall 2026 5500001 1 false (.zahlung 100 (some 100)) = none ∧
    entfall 2026 5500001 1 false .ueberschuss = none ∧
    entfall 2026 5500001 1 false .null = some true ∧
    entfall 2026 5500001 0 false .null = some false ∧
    entfall 2026 5500000 0 false (.zahlung 100 (some 99)) = some false ∧
    entfall 2026 5500000 0 false (.zahlung 100 none) = none ∧
    entfall 2026 0 0 true .ueberschuss = some false ∧
    entfall 2024 0 0 false .null = none := by decide

/-- Letzter Monat des Meldezeitraums für einen bereits zugeordneten Umsatz. -/
def letzter (z : Zeitraum) (m : Nat) : Nat :=
  match z with | .monat => m | .quartal => ((m + 2) / 3) * 3

/-- Fristende nach dem Rahmen der Verschiebung, der ein Parameter ist. Für Fristen nach Abgabenvorschriften gilt BAO § 108
    Abs 3 (Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember rücken auf den nächsten Tag); diese Regel ist die
    des § 33 Abs 2 AVG (BAO.Fristen.bao_wie_avg), im Modell die Regel avg33. Der Kalender kennt die Feiertage jedes Jahres
    (ARG § 7 über argKalender). -/
def fristende (rahmen : Fristende.Regel) (rechnerisch : Datum) : Datum :=
  Datum.ofTag (rahmen.verschiebe (Fristende.argKalender .offen) true rechnerisch.toTag)

/-- Ergebnis der Zeitbestimmung der Zusammenfassenden Meldung. -/
inductive Meldezeit where
  /-- Ein Datum ist unmöglich oder die Ausführung liegt vor 2020 (diese Fassung des Art 21 ist nicht modelliert). -/
  | ungueltig
  /-- Die Rechnung ist vor der Ausführung ausgestellt (Vorabrechnung): Art 21 Abs 7 Satz 1 ist dafür nicht gerechnet. -/
  | vorabrechnungNichtModelliert
  /-- Ende des Meldezeitraums und letzter Tag der Meldefrist. -/
  | zeitraum (ende frist : Datum)
  deriving DecidableEq, Repr

/-- Gewöhnliche innergemeinschaftliche Lieferung. Ausgabe sind Periodenende und Frist. Art 21 Abs 7 Satz 1: Meldezeitraum
    der Rechnung, spätestens der, in dem der auf die Ausführung folgende Monat endet; ohne Rechnung gilt Letzterer.
    Art 21 Abs 3 Satz 1 und 3: Frist bis zum Ablauf des folgenden Kalendermonats, verschoben nach dem Rahmen. Andere
    Tatbestände gesondert zuordnen. Lieferungen vor 2020 sind nicht modelliert.
    @key 10004929/art21/abs3/satz3, 10004929/art21/abs7/satz1
    -/
def meldung (rahmen : Fristende.Regel) (z : Zeitraum) (lieferung : Datum) (rechnung : Option Datum) : Meldezeit :=
  if !lieferung.gueltig || lieferung.jahr < 2020 || rechnung.any (fun r => !r.gueltig) then .ungueltig
  else
    let grenze := lieferung.plusMonate 1
    let ergebnis := fun (d : Datum) =>
      let m := letzter z d.monat
      let folge := Datum.plusMonate ⟨d.jahr, m, 1⟩ 1
      Meldezeit.zeitraum ⟨d.jahr, m, Datum.tageImMonat d.jahr m⟩
        (fristende rahmen ⟨folge.jahr, folge.monat, Datum.tageImMonat folge.jahr folge.monat⟩)
    match rechnung with
    | none => ergebnis grenze
    | some r => if lieferung.le r then ergebnis (if r.le grenze then r else grenze) else .vorabrechnungNichtModelliert

/-- Ergebnis der Berichtigung einer Zusammenfassenden Meldung. -/
inductive Berichtigung where
  /-- Ein Datum ist unmöglich, das Periodenende stimmt nicht oder die Abgabe liegt vor dem Periodenende. -/
  | ungueltig
  /-- Die Kenntnis liegt vor der Abgabe: Es gibt noch keine „abgegebene“ Meldung, die zu berichtigen wäre. -/
  | nochNichtAbgegeben
  /-- Periodenende der Meldung und letzter Tag der Frist von einem Monat ab Kenntnis. -/
  | frist (ende frist : Datum)
  deriving DecidableEq, Repr

/-- Art 21 Abs 8: Berichtigung der ursprünglichen, bereits eingereichten ZM innerhalb eines Monats ab dem nachträglichen
    Erkennen (BAO § 108 Abs 1 und 2, Verschiebung nach dem Rahmen). Das Periodenende muss das Ende des Meldezeitraums
    sein; Vorgänge vor 2020 sind nicht modelliert.
    @key 10004929/art21/abs8
    -/
def korrektur (rahmen : Fristende.Regel) (z : Zeitraum) (ende abgabe kenntnis : Datum) : Berichtigung :=
  if !(ende.gueltig && abgabe.gueltig && kenntnis.gueltig) || ende.jahr < 2020 ||
      !(ende.monat == letzter z ende.monat && ende.tag == Datum.tageImMonat ende.jahr ende.monat) ||
      !ende.le abgabe then .ungueltig
  else if !abgabe.le kenntnis then .nochNichtAbgegeben
  else .frist ende (fristende rahmen (kenntnis.plusMonate 1))

/-- Kenntnis vor der Abgabe ist keine Berichtigung nach Art 21 Abs 8, sondern noch die Abgabe der Meldung selbst. -/
theorem zm_korrektur_nach_abgabe (rahmen : Fristende.Regel) (z : Zeitraum) (ende abgabe kenntnis : Datum)
    (h : korrektur rahmen z ende abgabe kenntnis ≠ .ungueltig) (hk : abgabe.le kenntnis = false) :
    korrektur rahmen z ende abgabe kenntnis = .nochNichtAbgegeben := by
  unfold korrektur at h ⊢
  split at h
  · exact absurd rfl h
  · rename_i hc
    simp only [hc, Bool.not_eq_true']
    simp [hk]

example : meldung .avg33 .quartal ⟨2027,2,1⟩ (some ⟨2027,2,3⟩) =
    .zeitraum ⟨2027,3,31⟩ ⟨2027,4,30⟩ := by decide +kernel
example : meldung .avg33 .quartal ⟨2026,12,30⟩ none =
    .zeitraum ⟨2027,3,31⟩ ⟨2027,4,30⟩ := by decide +kernel
-- Monatsmelder: Lieferung am 31.12.2026 ohne Rechnung, Periode Jänner 2027, Frist 28.2.2027 (Sonntag) verschoben auf 1.3.2027.
example : meldung .avg33 .monat ⟨2026,12,31⟩ none = .zeitraum ⟨2027,1,31⟩ ⟨2027,3,1⟩ := by decide +kernel
-- Rechnung am letzten Tag des Folgemonats zählt noch für den Folgemonat, am Tag danach gilt die Grenze.
example : meldung .avg33 .monat ⟨2026,12,31⟩ (some ⟨2027,1,31⟩) = .zeitraum ⟨2027,1,31⟩ ⟨2027,3,1⟩ ∧
    meldung .avg33 .monat ⟨2026,12,31⟩ (some ⟨2027,2,1⟩) = .zeitraum ⟨2027,1,31⟩ ⟨2027,3,1⟩ ∧
    meldung .avg33 .monat ⟨2026,12,31⟩ (some ⟨2026,12,1⟩) = .vorabrechnungNichtModelliert ∧
    meldung .avg33 .monat ⟨2019,12,31⟩ none = .ungueltig := by decide +kernel
example : korrektur .avg33 .monat ⟨2026,1,31⟩ ⟨2026,1,31⟩ ⟨2026,2,1⟩ =
    .frist ⟨2026,1,31⟩ ⟨2026,3,2⟩ := by decide +kernel
example : korrektur .avg33 .quartal ⟨2026,9,30⟩ ⟨2026,10,5⟩ ⟨2026,12,6⟩ =
    .frist ⟨2026,9,30⟩ ⟨2027,1,7⟩ := by decide +kernel
example : korrektur .avg33 .monat ⟨2026,1,31⟩ ⟨2026,2,10⟩ ⟨2026,2,9⟩ = .nochNichtAbgegeben ∧
    korrektur .avg33 .monat ⟨2026,1,30⟩ ⟨2026,2,10⟩ ⟨2026,2,11⟩ = .ungueltig ∧
    korrektur .keine .monat ⟨2026,1,31⟩ ⟨2026,1,31⟩ ⟨2026,2,1⟩ = .frist ⟨2026,1,31⟩ ⟨2026,3,1⟩ := by decide +kernel

/-- Getrennte EU-Prüfung für Warenmeldungen nach Art 263 Abs 1a MwStSystRL. Der Absatz selbst ist nicht gelesen (im
    abgerufenen Richtlinientext fehlt er): Die Betragsgrenze von 50 000 Euro je Quartal („nicht übersteigt“) und die
    Zählung des laufenden und der vier vorangegangenen Quartale sind eine Annahme. Das laufende Quartal zählt kumuliert
    bis zum Prüfmonat. Nur die Betragsbedingung, keine automatische Änderung der österreichischen Periode. -/
def quartalsbedingung (laufend : Nat) (vor : List Nat) : Option Bool := do
  guard (vor.length == 4)
  return (laufend :: vor).all (· ≤ 5000000)

example : quartalsbedingung 5000000 [0,0,0,0] = some true ∧
    quartalsbedingung 1 [0,5000001,0,0] = some false ∧
    quartalsbedingung 1 [0] = none := by decide

-- Grenzen der Gültigkeit (2020), einzeln ungültige Daten und der Karfreitag nach Art 5 EuFrÜb (2027: Ostermontag am 29.3.).
example : entfallNach .verordnung 2026 0 0 false (.zahlung 0 (some 0)) = none ∧
    entfallNach .verordnung 2026 0 0 false (.zahlung 0 none) = none := by decide
example : meldung .avg33 .monat ⟨2020,1,15⟩ none = .zeitraum ⟨2020,2,29⟩ ⟨2020,3,31⟩ ∧
    korrektur .avg33 .monat ⟨2020,1,31⟩ ⟨2020,1,31⟩ ⟨2020,2,1⟩ = .frist ⟨2020,1,31⟩ ⟨2020,3,2⟩ ∧
    korrektur .avg33 .monat ⟨2019,12,31⟩ ⟨2019,12,31⟩ ⟨2020,1,1⟩ = .ungueltig ∧
    korrektur .avg33 .monat ⟨2026,13,31⟩ ⟨2027,1,5⟩ ⟨2027,1,6⟩ = .ungueltig ∧
    korrektur .avg33 .monat ⟨2026,1,31⟩ ⟨2026,2,40⟩ ⟨2026,3,1⟩ = .ungueltig ∧
    korrektur .avg33 .monat ⟨2026,1,31⟩ ⟨2026,2,1⟩ ⟨2026,3,40⟩ = .ungueltig := by decide +kernel
example : fristende .art5 ⟨2027,3,26⟩ = ⟨2027,3,30⟩ ∧ fristende .avg33 ⟨2027,3,26⟩ = ⟨2027,3,30⟩ := by decide +kernel

end AustrianLawLean.UStG.Meldepflicht
