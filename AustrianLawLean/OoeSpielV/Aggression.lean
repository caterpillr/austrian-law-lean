import AustrianLawLean.OoeJSchG.Gefaehrdung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreich: aggressionsfördernde Spielprogramme (§ 1 Verordnung über aggressionsfördernde Arten von Spielapparaten und -automaten)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000194 (Verordnung), Fassung in Kraft am 31. Dezember 2026.
Stammfassung LGBl. Nr. 73/2002 (69. Stück, Kundmachung 30. August 2002); die Verordnung ist auf § 9 Abs 2 des Oö. Jugendschutzgesetzes 2001 (LGBl. Nr. 93) gestützt (Eingang laut RIS).
Dokumentnummer: § 1 `LOO40003706` (seit 31. August 2002); § 2 `LOO40003707` (Inkrafttreten).

Zitat (wörtlich, mit der Gliederung des RIS):
* **§ 1** (LOO40003706): „Spielprogramme sowie Spielapparate und -automaten im Sinn des § 2 Abs. 1 Oö. Spielapparategesetz 1999 in Verbindung mit deren Spielprogrammen gelten jedenfalls als Gegenstände, die Jugendliche in ihrer Entwicklung gefährden können, wenn auf dem Bildschirm kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen verherrlicht werden, indem durch aktiven Spieleingriff ein Spielerfolg etwa in Form von Punkten 1. durch die gezielte Verletzung oder Tötung von Menschen, Tieren oder Fantasiewesen durch symbolische Angriffs- oder Verteidigungshandlungen oder 2. durch die gezielte Zerstörung oder Beschädigung von Sachwerten (etwa von Gebäuden, Fahrzeugen, Flugobjekten) durch symbolische Gewaltanwendung erzielt wird.“
  Der Schlussteil „erzielt wird“ gehört nach dem RIS zu allen Punkten davor (Z 1 und Z 2).
* **§ 2** (LOO40003707): „Diese Verordnung tritt mit Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt für Oberösterreich in Kraft.“

## Geltungsbeginn

Beantwortet wird die Fassung vom 31. Dezember 2026. Die Verordnung gilt nach § 2 ab dem Tag nach ihrer Kundmachung (Ablauf des Tages
der Kundmachung). Die Kundmachung ist vom 30. August 2002 (LGBl. Nr. 73/2002); nach § 2 gilt die Verordnung ab dem 31. August 2002, eine
frühere Fassung gibt es im RIS nicht. `gegenstandAm` sagt für Stichtage vor dem 31. August 2002 `offen`.

## Lesarten

* **„Erfolg etwa in Form von Punkten“**: die Form des Spielerfolgs ist nur ein Beispiel. Das Modell verlangt keine Form (kein Feld).
* **Schlussteil „zu allen Punkten davor“**: Der Spielerfolg wird durch Z 1 oder durch Z 2 erzielt; Z 1 und Z 2 sind alternativ.
* **Verherrlichung** (‚kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen‘ werden verherrlicht) ist eine Wertung und wird nicht vom Modell entschieden.
* **„gelten jedenfalls als“**: Die Verordnung ordnet die Eigenschaft als Gegenstand an, der Jugendliche gefährden kann. Die Folge steht
  im Oö. Jugendschutzgesetz 2001 (`OoeJSchG/Gefaehrdung.lean`): Unter 18 darf man solche Sachen weder erwerben, besitzen noch
  benutzen (§ 9 Abs 3a), und niemand darf sie Jugendlichen anbieten oder zugänglich machen (§ 9 Abs 1); Anbieter müssen Jugendliche
  ausschließen (§ 9 Abs 3). Erwachsene: Geldstrafe bis 7.000 Euro (§ 12 Abs 1); Jugendliche: Verwaltungsübertretung (§ 13 Abs 1 Z 8).

## Das verwiesene Gesetz

§ 1 verweist auf § 2 Abs 1 Oö. Spielapparategesetz 1999, LGBl. Nr. 53. Dieses Gesetz ist mit 1. Jänner 2008 außer Kraft getreten
(§ 17 Abs 1 Oö. Spielapparate- und Wettgesetz, LGBl. Nr. 106/2007, `LOO40008121`); jenes Gesetz wiederum mit dem Inkrafttreten des
Oö. Wettgesetzes (§ 16 Abs 1, `LOO40016726`). Die Verordnung selbst steht im geltenden Recht. Welche Geräte „im Sinn des § 2 Abs 1“
gemeint sind, ergibt sich nur aus der aufgehobenen Fassung; das Modell nimmt die Eigenschaft als Tatsache (Feld `gegenstand`).

## Rechtsprechung

Abgefragt am 31. Dezember 2026: Keine Entscheidung zu § 1 der Verordnung gefunden (VwGH, VfGH, OGH; beim Landesverwaltungsgericht
Oberösterreich wurden nicht alle Treffer zum Suchwort ‚Spielapparate‘ gesichtet).

## Befunde

* Ohne aktiven Spieleingriff erfasst der Fall des § 1 das Programm nicht, auch bei Gewaltdarstellung (`ohne_eingriff_nein`). „Jedenfalls“
  nennt nur einen hinreichenden Fall: Nicht erfasst heißt für die Eigenschaft als Gegenstand `offen`, nie „kein Gegenstand“
  (`nicht_erfasst_offen`).
* Z 1 und Z 2 sind alternativ (Eingriff und Verherrlichung bleiben nötig) (`zerstoerung_allein`, `verletzung_allein`).
* Offen bleibt die Verherrlichung, und mit ihr das Ergebnis (`verherrlichung_offen`).

## Nicht modelliert

* Die Spielapparate-Bewilligung der Oberösterreicher und ihre Pflichten (nicht in dieser Verordnung).
* Ob die Verordnung zu Recht auf § 9 Abs 2 des Oö. Jugendschutzgesetzes 2001 gestützt ist: nicht geprüft.
-/
-- Modultabelle: § 1 Oö Verordnung 20000194 | `ohne_eingriff_nein`, `nicht_erfasst_offen`, `gegenstandAm_vor_2002`, `erfasst_unter_achtzehn_verboten`

namespace AustrianLawLean.OoeSpielV.Aggression

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Spielprogramm oder ein Gerät nach § 1 (Spielprogramme sowie Spielapparate und -automaten in Verbindung mit ihren
Spielprogrammen). Die Tatsachen sind Pflichtfelder, die Verherrlichung eine Wertung ohne Voreinstellung. -/
structure Programm where
  /-- Spielprogramm oder Spielapparat oder -automat im Sinn des § 2 Abs 1 Oö. Spielapparategesetz 1999 (§ 1 Satz 1). Tatsache. -/
  gegenstand : Bool
  /-- Der Spielerfolg wird durch aktiven Spieleingriff erzielt (§ 1, „indem durch aktiven Spieleingriff“). Tatsache. -/
  aktiverEingriff : Bool
  /-- Der Spielerfolg wird durch gezielte Verletzung oder Tötung von Menschen, Tieren oder Fantasiewesen durch symbolische Angriffs- oder Verteidigungshandlungen erzielt (§ 1 Z 1). Tatsache. -/
  erfolgVerletzungOderToetung : Bool
  /-- Der Spielerfolg wird durch gezielte Zerstörung oder Beschädigung von Sachwerten durch symbolische Gewaltanwendung erzielt (§ 1 Z 2). Tatsache. -/
  erfolgZerstoerungSachwerte : Bool
  /-- Kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen werden auf dem Bildschirm verherrlicht
  (§ 1). Wertung. -/
  verherrlichung : Wertung

/-- Ein Gegenstand nach § 1 der Verordnung (aggressionsfördernd): alle Voraussetzungen zusammen. Ein feststehender Mangel
ist `nein` (feststehend schlägt offen); die Verherrlichung allein kann `offen` lassen. -/
def aggressionsfoerdernd (p : Programm) : Wertung :=
  und (ofBool p.gegenstand)
    (und (ofBool p.aktiverEingriff)
      (und (ofBool (p.erfolgVerletzungOderToetung || p.erfolgZerstoerungSachwerte)) p.verherrlichung))

/-- Die Verordnung gilt seit 31. August 2002 (RIS-Index, siehe Geltungsbeginn). -/
def fassungAb2002 : Datum := ⟨2002, 8, 31⟩

/-- Gegenstand am Stichtag: vor dem 31. August 2002 ist es `offen` (die Verordnung war nicht in Kraft). -/
def gegenstandAm (stichtag : Datum) (p : Programm) : Wertung :=
  if Datum.le fassungAb2002 stichtag then (if aggressionsfoerdernd p = ja then ja else offen) else offen

/-- Folge für Personen unter 18 (§ 9 Abs 3a Oö. JSchG 2001): Erwerb, Besitz und Gebrauch sind verboten, wenn die Verordnung das
Programm erfasst. Ein nicht erfasstes Programm ist `offen`, nicht „erlaubt“. -/
def jugendlichVerboten (tag : Datum) (p : Programm) (alter : Nat) : Wertung :=
  AustrianLawLean.OoeJSchG.Gefaehrdung.erwerbBesitzGebrauchVerboten tag (gegenstandAm tag p) alter

/-! ## Beispiele -/

/-- Beispiel: ein Spielprogramm mit aktivem Eingriff, bei dem Gegner durch symbolische Angriffe getötet werden. -/
def beispielKampf : Programm :=
  { gegenstand := true, aktiverEingriff := true, erfolgVerletzungOderToetung := true,
    erfolgZerstoerungSachwerte := false, verherrlichung := ja }

/-! ## Sätze -/

/-- Ohne aktiven Spieleingriff ist ein Programm vom Fall des § 1 nicht erfasst, auch bei Gewaltdarstellung. -/
theorem ohne_eingriff_nein (p : Programm) (h : p.aktiverEingriff = false) :
    aggressionsfoerdernd p = nein := by
  cases hg : p.gegenstand <;> simp [aggressionsfoerdernd, h, hg, ofBool, und]

/-- Die Zerstörung von Sachwerten allein genügt für Z 2 (Schlussteil: Z 1 oder Z 2). Beispiel: ein Spiel, bei dem Gebäude zerstört werden. -/
theorem zerstoerung_allein :
    aggressionsfoerdernd { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := true } = ja := by
  decide

/-- Die Verletzung von Lebewesen allein genügt für Z 1 (Schlussteil: Z 1 oder Z 2). -/
theorem verletzung_allein : aggressionsfoerdernd beispielKampf = ja := by
  decide

/-- Ohne Erfolg durch Verletzung oder Zerstörung ist das Programm nicht aggressionsfördernd nach § 1. Beispiel. -/
example :
    aggressionsfoerdernd { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := false } = nein := by
  decide

/-- Vor dem 31. August 2002 ist es am Stichtag `offen`; ab dem Tag danach gilt die Antwort des Moduls. -/
theorem gegenstandAm_vor_2002 : gegenstandAm ⟨2002, 8, 30⟩ beispielKampf = offen := by decide
theorem gegenstandAm_ab_2002 : gegenstandAm ⟨2002, 8, 31⟩ beispielKampf = ja := by decide

/-- Ein vom Fall des § 1 nicht erfasstes Programm ist damit nicht schon „kein Gegenstand“: `offen`. -/
theorem nicht_erfasst_offen : gegenstandAm ⟨2026, 12, 31⟩ { beispielKampf with aktiverEingriff := false } = offen := by decide

/-- Was weder Spielprogramm noch Gerät nach § 1 ist, erfasst § 1 nicht. Beispiel. -/
example : aggressionsfoerdernd { beispielKampf with gegenstand := false } = nein := by decide

/-- Ein erfasstes Spiel dürfen Personen unter 18 weder erwerben noch besitzen oder benutzen, ab 18 ist dieses Verbot nicht
anwendbar; ein nicht erfasstes Spiel ist offen. -/
theorem erfasst_unter_achtzehn_verboten :
    jugendlichVerboten ⟨2026, 12, 31⟩ beispielKampf 17 = ja ∧ jugendlichVerboten ⟨2026, 12, 31⟩ beispielKampf 18 = nein ∧
      jugendlichVerboten ⟨2026, 12, 31⟩ { beispielKampf with aktiverEingriff := false } 17 = offen := by decide

/-- Eine offene Verherrlichung lässt das Ergebnis offen, es wird nicht zu „nicht gefährdend“. -/
theorem verherrlichung_offen : aggressionsfoerdernd { beispielKampf with verherrlichung := offen } = offen := by
  decide

end AustrianLawLean.OoeSpielV.Aggression
