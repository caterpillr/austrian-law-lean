import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Krankenanstalten.Anstaltsart

/-!
# Salzburger Krankenanstaltengesetz 2000: Aufnahme und Strafen (§§ 54 und 93 SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000045): § 54 (`LSB40023176`, ab 1. Dezember 2019),
§ 93 (`LSB40002482`, ab 1. Jänner 2002). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 54 Abs 2:** „Die Aufnahme von Patienten ist auf anstaltsbedürftige Personen beschränkt. Außer solchen aufnahmebedürftigen
  Personen können auch Patienten aufgenommen werden, die sich einem operativen Eingriff unterziehen.“ „Unabweisbare Kranke müssen
  in Anstaltspflege genommen werden. Öffentliche Krankenanstalten sind weiters verpflichtet, Personen, für die Leistungsansprüche
  aus der sozialen Krankenversicherung bestehen, als Patienten aufzunehmen.“
* **§ 93 Abs 1:** „Wer eine Krankenanstalt entgegen den Bestimmungen dieses Gesetzes errichtet oder betreibt, begeht eine
  Verwaltungsübertretung und ist mit Geld bis zu 7.300 € und im Fall der Uneinbringlichkeit mit Freiheitsstrafe bis zu sechs
  Wochen zu bestrafen.“
* **§ 93 Abs 2:** „Andere Übertretungen dieses Gesetzes und Übertretungen der auf Grund dieses Gesetzes erlassenen Verordnungen
  sind, sofern die Handlung nicht gerichtlich strafbar oder nach einer anderen Vorschrift mit strengerer Strafe bedroht ist, als
  Verwaltungsübertretungen mit Geld bis zu 2.200 €, im Fall der Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen zu
  bestrafen.“

**Öffentlich oder privat:** § 54 steht im Abschnitt über öffentliche Krankenanstalten; § 80 SKAG (private) nennt ihn in keiner
Fassung. Für private Anstalten gibt `aufnahme` `offen`, weder eine Pflicht noch ein Verbot. Die Erste Hilfe gilt dagegen für alle
Krankenanstalten (§ 27 Abs 1, `LSB40028704`: „Unbedingt notwendige erste ärztliche Hilfe darf in Krankenanstalten niemanden
verweigert werden.“); außerdem darf nach § 48 ÄrzteG (`NOR12142686`) der Arzt „die Erste Hilfe im Falle drohender Lebensgefahr
nicht verweigern“.

**Gerichtlich strafbare Taten:** Für die Zeit ab 1. Juli 2013 ist eine Tat keine Verwaltungsübertretung, wenn sie den Tatbestand
einer gerichtlich strafbaren Handlung bildet (§ 22 Abs 1 VStG, `NOR40147707`: „Soweit die Verwaltungsvorschriften nicht anderes
bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit
der Gerichte fallenden strafbaren Handlung bildet.“). Davor galten die Strafen nebeneinander (§ 22 VStG, `NOR12063105`), außer
wo das Gesetz selbst die Subsidiarität anordnet (Abs 2).

## Stichtage

* **Aufnahme (`aufnahme`):** der Tag der Entscheidung, ab 1. Dezember 2019; davor `offen`.
* **Strafrahmen (`strafrahmen`):** der Tag der Tat (§ 1 Abs 2 VStG), ab 1. Jänner 2002; davor Schilling-Beträge, die nicht
  modelliert sind.

## Rechtsprechung

Keine Entscheidung zu § 54 SKAG gefunden (RIS am 25. Dezember 2026: Norm ‚SKAG § 54‘ bei Justiz, VwGH und Landesverwaltungsgerichten
ohne Treffer). § 93 ist nicht eigens abgefragt.

## Befunde

* **Pflicht zur Aufnahme (`aufnahmepflicht_sozialversichert`):** Öffentliche Anstalten müssen auch nicht unabweisbare Personen mit
  Leistungsansprüchen aus der sozialen Krankenversicherung aufnehmen; für private sagt § 54 nichts. Ohne Wohnsitz in Österreich
  kann bei einem Ablehnungsgrund abgelehnt werden, wer nicht unabweisbar ist (§ 54 Abs 8).

**Annahmen (Lesarten):** (1) ‚Unabweisbar‘ und ‚anstaltsbedürftig‘ sind Wertungen. (2) Wer auf Grund besonderer Vorschriften von einer Behörde eingewiesen wird, ist einem Unabweisbaren gleichzuhalten
(§ 54 Abs 5); der Aufrufer gibt ihn als unabweisbar an. (3) Die Aufnahmepflicht für
Sozialversicherte ist sicher nur für anstaltsbedürftige Personen; wer nur einen operativen Eingriff will, ‚kann‘ aufgenommen
werden (§ 54 Abs 2 Satz 2), ob die Pflicht auch ihn erfasst, bleibt `offen`. (4) „Bei der Aufnahme ist auf den Zweck der Krankenanstalt und auf
den Umfang der Anstaltseinrichtung Bedacht zu nehmen.“ (§ 54 Abs 2 Satz 3) Steht das der Aufnahme entgegen (falsches Fach, kein Platz),
sagt das Gesetz nicht, ob die Pflicht gegenüber Sozialversicherten weicht: `offen`. Unabweisbare sind trotzdem aufzunehmen.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Der Aufnahmevorgang und die tagesklinische Aufnahme (§ 54 Abs 1), die Definition der Unabweisbarkeit im Einzelnen
(§ 54 Abs 4), die Sonderklasse bei Platzmangel (§ 54 Abs 6), die Beschränkungen für Personen ohne Wohnsitz (§ 54 Abs 7 und die Voraussetzungen des Abs 8 im Einzelnen (Eingabe `ablehnbarOhneWohnsitz`)),
das Nebeneinander von Geld- und Freiheitsstrafe (§ 93 Abs 3), die Anzeige bei Werbeverstößen (§ 93 Abs 4), Verjährung und Tilgung.

@nicht-modelliert 20000045/p54/abs1: Aufnahme durch die Anstaltsleitung und tagesklinische Aufnahme, Verfahren.
@nicht-modelliert 20000045/p54/abs3: wer als anstaltsbedürftig gilt, geht als Wertung in `aufnahme` ein.
@nicht-modelliert 20000045/p54/abs4: Begriff der Unabweisbarkeit, geht als Wertung in `aufnahme` ein.
@nicht-modelliert 20000045/p54/abs5: behördlich Eingewiesene: der Aufrufer gibt sie als unabweisbar an (Lesart im Kopf).
@nicht-modelliert 20000045/p54/abs6: Sonderklasse bei Platzmangel.
@nicht-modelliert 20000045/p54/abs7: Verordnung zur Beschränkung bei Personen ohne Wohnsitz nicht erhoben; bei Unkenntnis ist `ablehnbarOhneWohnsitz` mit `offen` anzugeben.
@nicht-modelliert 20000045/p54/abs8: Ablehnungsrecht bei Personen ohne Wohnsitz, die Voraussetzungen gehen als Wertung `ablehnbarOhneWohnsitz` ein.
@nicht-modelliert 20000045/p54/abs9: Zurechnung bei dislozierten Betriebsformen.
@nicht-modelliert 20000045/p93/abs3: Geld- und Freiheitsstrafe nebeneinander bei erschwerenden Umständen, Strafbemessung.
@nicht-modelliert 20000045/p93/abs4: Anzeige von Verstößen gegen die Werbebeschränkung.
-/

-- Modultabelle: §§ 54 und 93 SKAG (Aufnahme, Strafrahmen) | `aufnahmepflicht_sozialversichert`

namespace AustrianLawLean.SKAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten

/-! ## Aufnahme (§ 54) -/

inductive Aufnahme where
  | muss
  | darf
  | darfNicht
  | offen
  deriving DecidableEq, Repr

structure Person where
  anstaltsbeduerftig : Wertung
  operativerEingriff : Bool
  unabweisbar : Wertung
  /-- Leistungsansprüche aus der sozialen Krankenversicherung. -/
  sozialversichert : Bool
  /-- Die Person hat keinen Wohnsitz in Österreich, und ein Ablehnungsgrund liegt vor (§ 54 Abs 8 SKAG: Versorgungsauftrag, oder
  eine Verordnung nach § 54 Abs 7, die nicht erhoben ist: dann `offen`; § 82
  Abs 1 StKAG: Versorgungsauftrag oder fehlende Sicherstellung der Gebühren). `nein` bei Wohnsitz in Österreich. -/
  ablehnbarOhneWohnsitz : Wertung
  /-- Zweck der Krankenanstalt oder Umfang ihrer Einrichtungen stehen der Aufnahme entgegen (§ 54 Abs 2 Satz 3 SKAG, § 67 Abs 2 Satz 2
  StKAG). -/
  zweckOderUmfangEntgegen : Wertung

/-- Die Grundregel des § 54 Abs 2 für öffentliche Anstalten ohne Stichtag (`StKAG` §§ 67 und 87 sagen in diesen Punkten dasselbe). -/
def aufnahmeRegel (p : Person) : Aufnahme :=
  match p.unabweisbar with
  | .ja => .muss
  | u =>
    match Wertung.oder p.anstaltsbeduerftig (Wertung.ofBool p.operativerEingriff) with
    | .nein => if u == .nein then .darfNicht else .offen
    | .ja =>
      if p.sozialversichert then
        match p.ablehnbarOhneWohnsitz with
        | .nein => if p.anstaltsbeduerftig == .ja && p.zweckOderUmfangEntgegen == .nein then .muss else .offen
        | .ja => if u == .nein then .darf else .offen
        | .offen => .offen
      else if u == .nein then .darf else .offen
    | .offen => .offen

/-- § 54 Abs 2. Private Anstalten: `offen` (§ 80 übernimmt § 54 nicht).
@key 20000045/p54/abs2 -/
def aufnahme (stichtag : Datum) (art : Anstaltsart) (p : Person) : Aufnahme :=
  if Datum.lt stichtag ⟨2019, 12, 1⟩ then .offen
  else if art != .oeffentlich then .offen
  else aufnahmeRegel p

theorem unabweisbar_muss (s : Datum) (h : Datum.lt s ⟨2019, 12, 1⟩ = false) (b : Wertung) (e v : Bool) (w z : Wertung) :
    aufnahme s .oeffentlich ⟨b, e, .ja, v, w, z⟩ = .muss := by
  have hb : (Anstaltsart.oeffentlich != Anstaltsart.oeffentlich) = false := by decide
  simp [aufnahme, aufnahmeRegel, h]

theorem aufnahmepflicht_sozialversichert :
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, true, .nein, .nein⟩ = .muss ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, false, .nein, .nein⟩ = .darf ∧
      aufnahme ⟨2026, 1, 7⟩ .privat ⟨.ja, false, .nein, true, .nein, .nein⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .privatGemeinnuetzig ⟨.nein, false, .ja, false, .nein, .nein⟩ = .offen := by
  decide +kernel

/-- Stehen Zweck oder Umfang der Anstalt entgegen oder ist das nicht geklärt, bleibt die Pflicht gegenüber Sozialversicherten `offen`;
bei Unabweisbaren ändert es nichts. -/
theorem aufnahme_zweck_umfang :
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, true, .nein, .ja⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, true, .nein, .offen⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .ja, true, .nein, .ja⟩ = .muss := by
  decide +kernel

theorem aufnahme_faelle_sbg :
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .nein, true, .nein, .nein⟩ = .darfNicht ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, true, .nein, false, .nein, .nein⟩ = .darf ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, true, .nein, true, .nein, .nein⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.offen, false, .nein, true, .nein, .nein⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .offen, false, .nein, .nein⟩ = .offen ∧
      aufnahme ⟨2019, 11, 30⟩ .oeffentlich ⟨.ja, false, .ja, true, .nein, .nein⟩ = .offen := by
  decide +kernel

/-! ## Strafrahmen (§ 93) -/

/-- Höchststrafe: Geld in Euro, Ersatzfreiheitsstrafe in Wochen. -/
structure Rahmen where
  geldEuro : Nat
  wochen : Nat
  deriving DecidableEq, Repr

inductive Strafbarkeit where
  | rahmen (r : Rahmen)
  /-- gerichtlich strafbar oder nach einer anderen Vorschrift strenger bedroht: § 93 Abs 2 greift nicht. -/
  | verdraengt
  /-- Tat vor 2002: Schilling-Fassung, nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 93 samt § 22 Abs 1 VStG. `entgegenGesetz`: Errichten oder Betreiben entgegen den Bestimmungen des Gesetzes (Abs 1);
`gerichtlichStrafbar`: die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung; `strengerBedroht`: nach einer anderen
Vorschrift mit strengerer Strafe bedroht (nur für Abs 2).
@key 20000045/p93/abs1
@key 20000045/p93/abs2 -/
def strafrahmen (tattag : Datum) (entgegenGesetz gerichtlichStrafbar strengerBedroht : Bool) : Strafbarkeit :=
  if Datum.lt tattag ⟨2002, 1, 1⟩ then .nichtModelliert
  else if gerichtlichStrafbar && !Datum.lt tattag ⟨2013, 7, 1⟩ then .verdraengt
  else if entgegenGesetz then .rahmen ⟨7300, 6⟩
  else if gerichtlichStrafbar || strengerBedroht then .verdraengt else .rahmen ⟨2200, 2⟩

/-- Die strengere Bedrohung nach einer anderen Vorschrift verdrängt nur Abs 2, nicht den Rahmen des Abs 1. -/
theorem abs1_ohne_subsidiaritaet (t : Datum) (g s s' : Bool) : strafrahmen t true g s = strafrahmen t true g s' := by
  cases g <;> cases s <;> cases s' <;> simp [strafrahmen]

theorem strafrahmen_faelle_sbg :
    strafrahmen ⟨2026, 1, 7⟩ true false false = .rahmen ⟨7300, 6⟩ ∧
      strafrahmen ⟨2026, 1, 7⟩ true true false = .verdraengt ∧
      strafrahmen ⟨2026, 1, 7⟩ false false false = .rahmen ⟨2200, 2⟩ ∧
      strafrahmen ⟨2026, 1, 7⟩ false false true = .verdraengt ∧
      strafrahmen ⟨2013, 7, 1⟩ true true false = .verdraengt ∧
      strafrahmen ⟨2013, 6, 30⟩ true true false = .rahmen ⟨7300, 6⟩ ∧
      strafrahmen ⟨2013, 6, 30⟩ false true false = .verdraengt ∧
      strafrahmen ⟨2001, 12, 31⟩ true false false = .nichtModelliert := by
  decide +kernel

example : aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, false, .nein, .nein⟩ = .muss :=
  unabweisbar_muss _ (by decide +kernel) _ _ _ _ _
example : strafrahmen ⟨2026, 1, 7⟩ true false true = strafrahmen ⟨2026, 1, 7⟩ true false false := abs1_ohne_subsidiaritaet _ _ _ _
/-- Liegt der Ablehnungsgrund ohne Wohnsitz vor und ist die Person nicht unabweisbar: `darf`. -/
example : aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, true, .ja, .nein⟩ = .darf ∧
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .offen, true, .ja, .nein⟩ = .offen := by decide +kernel

end AustrianLawLean.SKAG.Betrieb
