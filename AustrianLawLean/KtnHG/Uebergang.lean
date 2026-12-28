import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Heimgesetz (K-HG): Alte Einrichtungen (§ 22 K-HG, Artikel II LGBl Nr 9/2003 und 69/2005)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 27. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`. § 22 `LKT12003949`,
Übergangsbestimmungen der Änderungsgesetze in Anlage 1 (`LKT40019530`). Das Stammgesetz trat am 1. Februar 1996 in Kraft. Wann die
Novellen LGBl Nr 9/2003 und 69/2005 in Kraft traten, steht in diesem Text nicht als Datum (‚dem der Kundmachung folgenden
Monatsersten‘); es ist Eingabe.

Zitate (wörtlich nach dem RIS-Text):
* **§ 22 Abs 2 K-HG:** „gelten als bewilligte Einrichtungen im Sinne dieses Gesetzes, sofern der Träger der Einrichtung binnen einem Jahr nach dem Inkrafttreten dieses Gesetzes der Landesregierung gegenüber Verpflichtungserklärungen nach § 16 Abs 2 lit f abgibt“ „Tut er dies nicht, erlischt die Bewilligung nach Ablauf dieser Frist.“
* **§ 22 Abs 3 K-HG:** „haben innerhalb von sechs Monaten ab dem Inkrafttreten dieses Gesetzes um eine Bewilligung anzusuchen. Bis zum Abschluß des Bewilligungsverfahrens ist die Weiterführung im bisherigen Umfang zulässig, es sei denn, daß offenkundige Mängel vorliegen, durch die eine Gefährdung des Lebens oder der Gesundheit von Menschen eintreten kann“
* **Art II Abs 2 LGBl Nr 9/2003:** „sofern der Träger der Einrichtung innerhalb von drei Monaten nach dem Inkrafttreten dieses Gesetzes der Landesregierung gegenüber die Anzeige nach § 18a erstattet“
* **Art II Abs 3 LGBl Nr 69/2005:** „noch längstens fünf Jahre weiter betrieben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Fristen „binnen“ oder „innerhalb“ enden am gleichen Kalendertag des letzten Monats (`Datum.plusMonate`). Ob ein Ende an einem
    freien Tag rückt, ist offen: Das Ende von § 22 Abs 2 war Samstag, der 1. Februar 1997; der Montag danach ist `offen`.
(2) Ohne rechtzeitiges Ansuchen nach Abs 3 sagt der Text nichts über die Weiterführung: `offen`. Ebenso vor dem Ansuchen.

## Rechtsprechung

Abgefragt im RIS am 27. Dezember 2026 unter der RIS-Abkürzung ‚HeimG Krnt 1996‘ (VwGH und LVwG). Zu § 22: 0 Rechtssätze.

## Geltungsbeginn

Das Stammgesetz gilt seit 1. Februar 1996 (§ 22 Abs 1). Die Funktionen zu § 22 betreffen die Lage an diesem Tag und die Fristen
danach; sie nehmen keinen Stichtag, weil ihre Daten fest sind. Für die Novellen 2003 und 2005 ist der Tag des Inkrafttretens Eingabe
(`inkraft`).

## Befunde

* **Ohne Erklärung erlosch die alte Bewilligung (ausgewiesen, `altbewilligung_erloschen`).**
* **Eine Erklärung am Montag nach dem Fristende ist offen (`altbewilligung_wochenende`).**

## Nicht modelliert

Die Nachsicht einzelner Verpflichtungen und das Verfahren darüber (§ 22 Abs 2 Sätze 3 und 4), Art XXXIII LGBl Nr 65/2012 und die
Inkrafttretensregeln der übrigen Novellen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 K-HG, Artikel II LGBl Nr 9/2003 und 69/2005 (Altbestand; Landesrecht Kärnten) | `altbewilligung_wochenende`, `ansuchen_grenze`, `fuenf_jahre_grenze_ktnheim`

namespace AustrianLawLean.KtnHG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- `ja` bis zum Tag `ende`, `nein` nach dem Tag `verschoben`, dazwischen `offen`. -/
def bisTag (ende verschoben t : Datum) : Wertung :=
  if Datum.le t ende then .ja else if Datum.lt verschoben t then .nein else .offen

/-! ## Bewilligungen nach dem Sozialhilfegesetz 1981 (§ 22 Abs 2) -/

/-- § 22 Abs 2 K-HG: Gilt eine nach dem Sozialhilfegesetz 1981 bewilligte Einrichtung weiter als bewilligt (am Ende der Jahresfrist)?
    `erklaerung`: Tag der Verpflichtungserklärung, `none` ohne Erklärung; `vertraegeAngeboten`: die Vertragsänderungen wurden
    fristgerecht angeboten, soweit Verträge abweichen (`ja`, wenn keine abweichen oder keine bestehen). -/
def altbewilligungBleibt (erklaerung : Option Datum) (vertraegeAngeboten : Wertung) : Wertung :=
  match erklaerung with
  | none => .nein
  | some t => und (bisTag ⟨1997, 2, 1⟩ ⟨1997, 2, 3⟩ t) vertraegeAngeboten

/-- **Ohne Erklärung erloschen**, gleich was angeboten wurde (ausgewiesen: entfaltet die Definition). -/
theorem altbewilligung_erloschen (w : Wertung) : altbewilligungBleibt none w = .nein := rfl

/-- **Fristende am Samstag:** bis 1. Februar 1997 rechtzeitig, am Montag offen, am Dienstag zu spät. -/
theorem altbewilligung_wochenende :
    altbewilligungBleibt (some ⟨1997, 2, 1⟩) .ja = .ja ∧ altbewilligungBleibt (some ⟨1997, 2, 3⟩) .ja = .offen ∧
      altbewilligungBleibt (some ⟨1997, 2, 4⟩) .ja = .nein ∧ altbewilligungBleibt (some ⟨1996, 6, 3⟩) .nein = .nein ∧
      altbewilligungBleibt (some ⟨1996, 6, 3⟩) .offen = .offen := by
  decide +kernel

/-! ## Einrichtungen ohne Bewilligung (§ 22 Abs 3) -/

/-- § 22 Abs 3 K-HG: Wurde rechtzeitig angesucht (sechs Monate ab 1. Februar 1996, also bis 1. August 1996)? -/
def ansuchenRechtzeitig (ansuchen : Datum) : Wertung :=
  bisTag ⟨1996, 8, 1⟩ ⟨1996, 8, 1⟩ ansuchen

/-- **Grenze:** Donnerstag, 1. August 1996, rechtzeitig; der 2. August nicht. -/
theorem ansuchen_grenze :
    ansuchenRechtzeitig ⟨1996, 8, 1⟩ = .ja ∧ ansuchenRechtzeitig ⟨1996, 8, 2⟩ = .nein := by
  decide +kernel

/-- § 22 Abs 3 Satz 2 K-HG: Durfte die Einrichtung während des Verfahrens weitergeführt werden? Nach rechtzeitigem Ansuchen ja, im
    bisherigen Umfang (`imBisherigenUmfang`; für eine erweiterte Einrichtung sagt der Satz nichts: `offen`), außer bei offenkundigen
    Mängeln, die Leben oder Gesundheit gefährden können. Ohne rechtzeitiges Ansuchen offen (Annahme 2); nach Abschluss des
    Verfahrens gilt dessen Ergebnis, dazu sagt der Satz nichts (`offen`). -/
def weiterfuehrungZulaessig (verfahrenOffen : Bool) (ansuchen : Option Datum) (gefaehrlicheMaengel imBisherigenUmfang : Wertung) :
    Wertung :=
  if !verfahrenOffen then .offen else
  match ansuchen with
  | none => .offen
  | some t =>
      match ansuchenRechtzeitig t with
      | .nein => .offen
      | r => und (und r (nicht gefaehrlicheMaengel)) (if imBisherigenUmfang = .ja then .ja else .offen)

/-- **Gefährliche Mängel beenden die Weiterführung**, sonst läuft sie nach rechtzeitigem Ansuchen im bisherigen Umfang weiter. -/
theorem weiterfuehrung_grenzen :
    weiterfuehrungZulaessig true (some ⟨1996, 7, 1⟩) .nein .ja = .ja ∧
      weiterfuehrungZulaessig true (some ⟨1996, 7, 1⟩) .ja .ja = .nein ∧
      weiterfuehrungZulaessig true (some ⟨1996, 7, 1⟩) .offen .ja = .offen ∧
      weiterfuehrungZulaessig true (some ⟨1996, 7, 1⟩) .nein .nein = .offen ∧
      weiterfuehrungZulaessig true (some ⟨1996, 9, 2⟩) .nein .ja = .offen ∧
      weiterfuehrungZulaessig true none .nein .ja = .offen ∧
      weiterfuehrungZulaessig false (some ⟨1996, 7, 1⟩) .nein .ja = .offen := by
  decide +kernel

/-! ## Novellen 2003 und 2005 -/

/-- Art II Abs 2 LGBl Nr 9/2003: Durfte eine ohne Anzeige betriebene Einrichtung weiter betrieben werden? Anzeige binnen drei Monaten
    ab `inkraft`, keine Untersagung, und Vertragsänderungen angeboten, soweit nötig. -/
def weiterbetrieb2003 (inkraft anzeige : Datum) (untersagt : Bool) (vertraegeAngeboten : Wertung) : Wertung :=
  und (und (rechtzeitigMitOderOhneVerschiebung (inkraft.plusMonate 3) anzeige) (ofBool (!untersagt))) vertraegeAngeboten

example : weiterbetrieb2003 ⟨2003, 3, 1⟩ ⟨2003, 5, 30⟩ false .ja = .ja ∧
    weiterbetrieb2003 ⟨2003, 3, 1⟩ ⟨2003, 6, 4⟩ false .ja = .nein ∧
    weiterbetrieb2003 ⟨2003, 3, 1⟩ ⟨2003, 5, 30⟩ true .ja = .nein ∧
    weiterbetrieb2003 ⟨2003, 3, 1⟩ ⟨2003, 5, 30⟩ false .offen = .offen := by decide +kernel

/-- Die Art einer Einrichtung nach § 18a Abs 1 in der Fassung LGBl Nr 9/2003. -/
inductive AlteForm where
  | litA
  | litB
  deriving DecidableEq, Repr

/-- Art II Abs 2 und 3 LGBl Nr 69/2005: Darf eine am Inkrafttreten rechtmäßig betriebene Einrichtung am Tag `heute` **auf Grund dieser
    Übergangsregel** weiter betrieben werden? lit a: gilt als bewilligt nach § 16 Abs 2a; lit b: nach Maßgabe der Fassung LGBl Nr
    9/2003 (`nachMassgabe`) höchstens fünf Jahre ab `inkraft`. Ein späterer Entzug oder eine Untersagung oder Schließung ist nicht
    geprüft. Vor `inkraft` sagt die Regel nichts (`offen`). -/
def weiterbetrieb2005 (form : AlteForm) (rechtmaessig : Bool) (nachMassgabe : Wertung) (inkraft heute : Datum) : Wertung :=
  if !rechtmaessig || Datum.lt heute inkraft then .offen
  else match form with
    | .litA => .ja
    | .litB => und nachMassgabe
        (if Datum.lt heute (inkraft.plusJahre 5) then .ja
         else if Datum.lt (inkraft.plusJahre 5) heute then .nein else .offen)

/-- **Höchstens fünf Jahre (lit b):** ab 1. Jänner 2006 bis 31. Dezember 2010 ja, am 1. Jänner 2011 offen, danach nein; lit a hat
    keine Grenze. Vor dem Inkrafttreten offen. -/
theorem fuenf_jahre_grenze_ktnheim :
    weiterbetrieb2005 .litB true .ja ⟨2006, 1, 1⟩ ⟨2010, 12, 31⟩ = .ja ∧
      weiterbetrieb2005 .litB true .ja ⟨2006, 1, 1⟩ ⟨2011, 1, 1⟩ = .offen ∧
      weiterbetrieb2005 .litB true .ja ⟨2006, 1, 1⟩ ⟨2011, 1, 2⟩ = .nein ∧
      weiterbetrieb2005 .litB true .nein ⟨2006, 1, 1⟩ ⟨2007, 1, 1⟩ = .nein ∧
      weiterbetrieb2005 .litA true .offen ⟨2006, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
      weiterbetrieb2005 .litA true .ja ⟨2006, 1, 1⟩ ⟨2005, 12, 31⟩ = .offen ∧
      weiterbetrieb2005 .litB false .ja ⟨2006, 1, 1⟩ ⟨2007, 1, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KtnHG.Uebergang
