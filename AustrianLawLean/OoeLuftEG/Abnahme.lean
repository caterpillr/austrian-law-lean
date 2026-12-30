import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Abnahme vor der Inbetriebnahme (§ 22)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208), § 22 `LOO40026796` (seit 1. Mai 2026), § 30 `LOO40019066` (seit 1. September 2018; Abs 2 nach der Anmerkung aus LGBl. Nr. 29/2012).
Die Vorfassung `LOO40015429` (abgerufen mit Stand 1. Jänner 2019) wurde verglichen.

Zitate (wörtlich, gekürzt mit […]):
* **§ 22 Abs 1** (`LOO40026796`, gekürzt): „Eine derartige Überprüfung ist auch erforderlich, wenn die Heizungsanlage länger als ein Jahr stillgelegt war; bei Heizungsanlagen für feste Brennstoffe mit einer Nennwärmeleistung von weniger als 50 kW ist eine solche Überprüfung nur erforderlich, wenn die Anlage länger als drei Jahre stillgelegt war.“
* **§ 22 Abs 1a** (`LOO40026796`): „Abs. 1 gilt nicht für elektrische Widerstandsheizungen, die nicht als Hauptheizungsanlage verwendet werden.“
* **§ 30 Abs 2 dritter Satz** (`LOO40019066`, gekürzt): „Vor dem Vorliegen eines positiven Abnahmebefundes dürfen Heizungsanlagen, die an die Leitungen (Rohrnetz) eines Erdgasunternehmens angeschlossen sind, nur für Zwecke der Einstellung und Prüfung (Probebetrieb) mit Erdgas versorgt werden.“
* **§ 22 Abs 5** (`LOO40026796`, gekürzt): „Eine neu errichtete oder wesentlich geänderte Heizungsanlage darf erst dann in Betrieb genommen werden, wenn ein Abnahmebefund (Abs. 2) oder zumindest eine vorläufige Bestätigung über das Vorliegen der Voraussetzungen des Abs. 2 erster Satz erstellt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 22 Abs 1 stimmt mit der Vorfassung `LOO40015429` (seit 1. August 2014) überein: `ueberpruefungNoetig` rechnet ab diesem Tag. Abs 1a ist neu; vor dem 1. Mai 2026 gibt es die Ausnahme für elektrische Widerstandsheizungen nicht (`offen`, weil nicht geprüft ist, ob sie als Heizungsanlage galten). Abs 5 verlangte bis 30. April 2026 einen Abnahmebefund, dem gemäß die Voraussetzungen vorliegen; seit 1. Mai 2026 genügt auch eine vorläufige Bestätigung. Für einen Zeitpunkt vor dem 1. August 2014 kommt `none`. Die Novelle LGBl. Nr. 30/2026 tritt nach ihrem Art II Abs 1 (Ende der Gesamtfassung) am zweitfolgenden Monatsersten nach der Kundmachung in Kraft, wirkt also nicht zurück; Art II Abs 3 bis 6 betreffen Datenblätter und das spätere Entfallen von Sätzen (Abs 5: § 29a Abs 7 nach sechs Jahren).

## Fristen

‚Länger als‘ ein Jahr (drei Jahre): Am Jahrestag der Stilllegung ist die Anlage noch nicht länger stillgelegt (§ 902 Abs 2 ABGB, § 903 Satz 1 ABGB, Lesart); am Tag danach schon. Kein Tag wird wegen eines Wochenendes verschoben: Es ist ein Zustand, keine Handlung.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (‚LuftREnTG OÖ 2002‘, Gerichte Vwgh und Lvwg, und Entscheidungstexte): 0 Treffer. Keine Rechtsprechungsaussage.

## Befunde

* **Kleine Holzheizungen dürfen länger stehen.** Feste Brennstoffe unter 50 kW: erst nach mehr als drei Jahren Stillstand neu überprüfen, sonst nach mehr als einem Jahr (`ooelufteg_stillstand_grenze`).
* **Statt des Abnahmebefunds genügt seit Mai 2026 die vorläufige Bestätigung** (`vorlaeufig_seit_2026`), außer bei Anschluss an das Netz eines Erdgasunternehmens: Dort braucht die Versorgung über den Probebetrieb hinaus einen positiven Befund (§ 30 Abs 2, `erdgas_braucht_befund`).

## Nicht modelliert

* § 22 Abs 2 (Inhalt der Abnahme, Probebetrieb), Abs 3 (wer berechtigt ist), Abs 4 (Verordnung); § 43 (Lagerstätten, sinngemäß).
* Ob § 22 Abs 5 auch für die nach Abs 1a ausgenommenen elektrischen Nebenheizungen gilt (Abs 1a nimmt nur Abs 1 aus; `betriebZulaessigNachNachweis` beantwortet das nicht).
* Die Einhaltung der Auflagen aus Bewilligung oder Anzeige (Eingabe `Befund`).
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 22 Oö. LuftEG 2002 (Abnahme) | `ooelufteg_stillstand_grenze`, `vorlaeufig_seit_2026`

namespace AustrianLawLean.OoeLuftEG.Abnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geprüften Fassung des § 22 Abs 1. -/
def inkraftAbs1 : Datum := ⟨2014, 8, 1⟩

/-- Inkrafttreten der Fassung mit Abs 1a und der vorläufigen Bestätigung. -/
def inkraft2026 : Datum := ⟨2026, 5, 1⟩

/-- Die Heizungsanlage, so weit § 22 Abs 1 und 1a sie unterscheidet. `festUnter50kW`: für feste Brennstoffe mit weniger als 50 kW Nennwärmeleistung. `elektroNebenheizung`: elektrische Widerstandsheizung, die nicht Hauptheizung ist. -/
structure Anlage where
  festUnter50kW : Bool
  elektroNebenheizung : Bool
  deriving DecidableEq, Repr

/-- Warum eine Überprüfung in Betracht kommt. -/
inductive Anlass where
  | erstinbetriebnahme
  | wiederinbetriebnahme (stillgelegtSeit : Datum)
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Ab welchem Stillstand die Überprüfung nötig ist („länger als“ ein bzw. drei Jahre). -/
def stillstandJahre (a : Anlage) : Nat := if a.festUnter50kW then 3 else 1

/-- § 22 Abs 1 und 1a: Ist vor der Inbetriebnahme am Tag `tag` eine Überprüfung durch eine berechtigte Person nötig? `none` vor dem 1. August 2014. -/
def ueberpruefungNoetig (tag : Datum) (a : Anlage) (anlass : Anlass) : Option Wertung :=
  if Datum.lt tag inkraftAbs1 then none
  else
    let abs1 : Bool := match anlass with
      | .erstinbetriebnahme => true
      | .wiederinbetriebnahme seit => Datum.lt (Datum.plusJahre seit (stillstandJahre a)) tag
    if !abs1 then some .nein
    else if a.elektroNebenheizung then
      if Datum.lt tag inkraft2026 then some .offen else some .nein
    else some .ja

/-- § 22 Abs 1: Am ersten Jahrestag der Stilllegung ist keine Überprüfung nötig, am Tag danach schon; bei fester Kleinheizung dasselbe nach drei Jahren. -/
theorem ooelufteg_stillstand_grenze :
    ueberpruefungNoetig ⟨2026, 6, 1⟩ ⟨false, false⟩ (.wiederinbetriebnahme ⟨2025, 6, 1⟩) = some .nein ∧
    ueberpruefungNoetig ⟨2026, 6, 2⟩ ⟨false, false⟩ (.wiederinbetriebnahme ⟨2025, 6, 1⟩) = some .ja ∧
    ueberpruefungNoetig ⟨2026, 6, 1⟩ ⟨true, false⟩ (.wiederinbetriebnahme ⟨2023, 6, 1⟩) = some .nein ∧
    ueberpruefungNoetig ⟨2026, 6, 2⟩ ⟨true, false⟩ (.wiederinbetriebnahme ⟨2023, 6, 1⟩) = some .ja := by
  decide +kernel

/-- Die Ausnahme für Elektro-Nebenheizungen gilt erst seit dem 1. Mai 2026. -/
theorem elektro_nebenheizung_ab_2026 :
    ueberpruefungNoetig ⟨2026, 4, 30⟩ ⟨false, true⟩ .erstinbetriebnahme = some .offen ∧
    ueberpruefungNoetig ⟨2026, 5, 1⟩ ⟨false, true⟩ .erstinbetriebnahme = some .nein := by
  decide

/-- Was vor der Inbetriebnahme vorliegt. -/
inductive Nachweis where
  | keiner
  | vorlaeufigeBestaetigung
  | befundEntspricht
  | befundMangelhaft
  deriving DecidableEq, Repr

/-- § 22 Abs 5 und § 30 Abs 2 dritter Satz: Darf die neu errichtete oder wesentlich geänderte Heizungsanlage in Betrieb genommen werden, soweit es auf den Nachweis ankommt (für elektrische Nebenheizungen nach Abs 1a nicht entschieden)? `erdgasNetz`: an die Leitungen eines Erdgasunternehmens angeschlossen; dann darf vor einem positiven Abnahmebefund nur zum Probebetrieb versorgt werden. Ein Befund, der Mängel ausweist, ist sonst nach dem neuen Wortlaut offen (er spricht nur vom erstellten Befund). `none` vor dem 1. August 2014. -/
def betriebZulaessigNachNachweis (tag : Datum) (erdgasNetz : Bool) (n : Nachweis) : Option Wertung :=
  if Datum.lt tag inkraftAbs1 then none
  else if erdgasNetz then some (if n = .befundEntspricht then .ja else .nein)
  else some (match n with
    | .keiner => .nein
    | .befundEntspricht => .ja
    | .vorlaeufigeBestaetigung => if Datum.lt tag inkraft2026 then .nein else .ja
    | .befundMangelhaft => if Datum.lt tag inkraft2026 then .nein else .offen)

/-- § 22 Abs 5: Die vorläufige Bestätigung genügt erst seit dem 1. Mai 2026; ohne Nachweis ist der Betrieb nie zulässig. -/
theorem vorlaeufig_seit_2026 :
    betriebZulaessigNachNachweis ⟨2026, 4, 30⟩ false .vorlaeufigeBestaetigung = some .nein ∧
    betriebZulaessigNachNachweis ⟨2026, 5, 1⟩ false .vorlaeufigeBestaetigung = some .ja ∧
    betriebZulaessigNachNachweis ⟨2026, 5, 1⟩ false .keiner = some .nein := by
  decide

/-- § 30 Abs 2: Beim Erdgasanschluss reicht die vorläufige Bestätigung nicht. -/
theorem erdgas_braucht_befund :
    betriebZulaessigNachNachweis ⟨2026, 12, 30⟩ true .vorlaeufigeBestaetigung = some .nein ∧
    betriebZulaessigNachNachweis ⟨2026, 12, 30⟩ true .befundEntspricht = some .ja := by
  decide

/-- § 22 Abs 5: Ohne jeden Nachweis ist die Inbetriebnahme in keiner Fassung zulässig. -/
theorem ohne_nachweis_nie (tag : Datum) (g : Bool) : betriebZulaessigNachNachweis tag g .keiner ≠ some .ja := by
  unfold betriebZulaessigNachNachweis
  cases g <;> split <;> simp

example : betriebZulaessigNachNachweis ⟨2026, 12, 30⟩ false .keiner ≠ some .ja := ohne_nachweis_nie _ _

end AustrianLawLean.OoeLuftEG.Abnahme
