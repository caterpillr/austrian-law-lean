import AustrianLawLean.StmkGPVG.Wahlverfahren

/-!
# Steiermärkische Gemeinde-Personalvertretungs-Wahlordnung 1994: Auflage, Briefwahl, Einbringung des Wahlvorschlages

@nicht-modelliert p8/abs2: Einwendungen innerhalb der Auflagefrist; die Frist selbst steht in `auflageRechtzeitig`
@nicht-modelliert p8/abs3-6: Entscheidung (Frist in `Wahlverfahren.entscheidungRechtzeitig`), Berufung an den Zentralwahlausschuss, Berichtigungen
@nicht-modelliert p9/abs2-10: Inhalt des Wahlvorschlages, Bezeichnung, Vertreter, Koppelung
@nicht-modelliert p11/abs2-5: Entscheidung über die Briefwahl, Wahlbehelfe, Briefwählervermerk
@nicht-modelliert p23/abs1: Übermittlung im Wahlkuvert und Briefumschlag
@nicht-modelliert p23/abs3-4: Vermerk und Behandlung der Briefumschläge

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gemeinde-Personalvertretungs-Wahlordnung 1994 (Steiermark, Gesetzesnummer `20000415`), § 8 (`LST40006720`), § 9
(`LST40006721`), § 11 (`LST40006723`), § 23 (`LST40006735`), § 33 (`LST40006745`), geltende Fassungen am 31. Dezember 2026. CC BY 4.0.

## Geltungsbeginn

Die Paragraphen stehen seit der Fassung 1994 im Index. Das Modul rechnet Kalendertage erst ab dem 1. Jänner 2000; frühere Ereignisse
beantwortet es mit `offen`.

## Zitate

* **§ 8 Abs 1:** „Die Wählerliste ist spätestens vier Wochen vor dem Wahltag durch sieben Arbeitstage in der Zeit von 8 Uhr bis 12 Uhr an
  dem in der Kundmachung genannten Ort zur Einsichtnahme durch die Wahlberechtigten aufzulegen.“
* **§ 9 Abs 1:** „sie sind dem Vorsitzenden des Wahlausschusses oder dem vom Vorsitzenden beauftragten Mitglied des Wahlausschusses
  persönlich zu übergeben oder auf dem Postweg mittels einer bescheinigten Postsendung einzubringen. Wird ein Wahlvorschlag auf dem
  Postweg eingebracht, so hat der zustellungsbevollmächtigte Vertreter (Abs.2) den Vorsitzenden des Wahlausschusses innerhalb der
  Einreichfrist davon fernmündlich in Kenntnis zu setzen.“
* **§ 11 Abs 1:** „Der Antrag kann schriftlich oder persönlich ab dem Tag der Wahlkundmachung bis spätestens am dritten Arbeitstag vor dem
  Wahltag gestellt werden.“
* **§ 23 Abs 2:** „daß er spätestens bis zum Ablauf der für die Stimmabgabe festgesetzten Zeit bei der zuständigen Wahlkommission einlangt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Vier Wochen Auflage (§ 8 Abs 1):** Die Auflage muss spätestens vier Wochen vor dem Wahltag beginnen (Gegenlesart: die sieben Tage
  müssen dann beendet sein).
* **Post (§ 9 Abs 1):** Für den Wahlvorschlag zählt das Einlangen, nicht die Aufgabe (§ 33 Abs 5 Wahlordnung). Andere Wege
  (§ 33 Abs 7) sind `offen`, weil § 9 Abs 1 zwei Wege nennt.
* **Uhrzeit beim Briefwahlantrag (§ 33 Abs 5):** „Anbringen sind rechtzeitig eingebracht, wenn sie an Arbeitstagen in der Zeit zwischen
  8 Uhr und 12 Uhr einlangen.“ Am letzten Tag ist ein Antrag außerhalb dieser Zeit deshalb nicht sicher rechtzeitig (`offen`).

## Nicht modelliert

* §§ 10 (Zulassung, Mängelbehebung, Zurückziehung), 12 bis 22 (Wahlhandlung), 24 bis 30 (Ergebnis, Wahlzeugen), 31 und 32 (Zentralausschuss,
  Fristen stehen teils in `Wahlverfahren`).
-/

-- Modultabelle: §§ 8 Abs 1, 9 Abs 1, 11 Abs 1, 23 Abs 2 Gemeinde-Personalvertretungs-Wahlordnung 1994, Steiermark (Auflage, Briefwahl, Wahlvorschlag) | `auflageRechtzeitig`, `briefwahlAntragRechtzeitig`, `briefumschlagRechtzeitig`, `stmkgpvwo_briefwahl`

namespace AustrianLawLean.StmkGPVG.Wahlordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl
open AustrianLawLean.StmkGPVG.Wahlverfahren

/-- § 8 Abs 1: Die Auflage der Wählerliste beginnt spätestens vier Wochen vor dem Wahltag. @key p8/abs1 -/
def auflageRechtzeitig (wahltag beginn : Datum) : Wertung :=
  if Datum.lt wahltag inkraft then .offen else spaetestensVor wahltag beginn 28

/-- § 9 Abs 1: Ist der Wahlvorschlag auf einem genannten Weg eingebracht: persönlich übergeben, oder als bescheinigte Postsendung mit
    Anruf beim Vorsitzenden innerhalb der Frist? Sonst `offen`. Die Uhrzeit steht in `Wahl.wahlvorschlagSpaetestens`. @key p9/abs1 -/
def wahlvorschlagFormGewahrt (persoenlich bescheinigtePost angerufen : Wertung) : Wertung :=
  match Wertung.oder persoenlich (Wertung.und bescheinigtePost angerufen) with
  | .ja => .ja
  | _ => .offen

/-- § 11 Abs 1: Antrag auf Briefwahl ab dem Tag der Wahlkundmachung bis spätestens am dritten Arbeitstag (§ 33 Abs 6) vor dem Wahltag.
    Am letzten Tag ist der Antrag zwischen 8 und 12 Uhr sicher rechtzeitig (§ 33 Abs 5; `minute` ab Mitternacht), sonst oder ohne
    Uhrzeit `offen`.
    @key p11/abs1 -/
def briefwahlAntragRechtzeitig (wahltag kundmachung antrag : Datum) (minute : Option Nat) : Wertung :=
  if Datum.lt wahltag inkraft ∨ Datum.lt wahltag kundmachung = true then .offen
  else
    let uhrzeit : Wertung :=
      if antrag.toTag = woArbeitstagVor wahltag.toTag 3 then
        match minute with
        | some m => if 480 ≤ m ∧ m ≤ 720 then .ja else .offen
        | none => .offen
      else .ja
    Wertung.und (Wertung.und (Wertung.ofBool (Datum.le kundmachung antrag)) (spaetestensWoArbeitstagVor wahltag antrag 3)) uhrzeit

/-- § 23 Abs 2: Der Briefumschlag muss bis zum Ablauf der Wahlzeit bei der Wahlkommission einlangen. `minute` und `wahlzeitEnde` sind
    Minuten nach Mitternacht. @key p23/abs2 -/
def briefumschlagRechtzeitig (wahltag einlangen : Datum) (minute wahlzeitEnde : Nat) : Wertung :=
  if Datum.lt wahltag inkraft then .offen
  else if Datum.lt einlangen wahltag then .ja
  else if Datum.lt wahltag einlangen then .nein
  else Wertung.ofBool (decide (minute ≤ wahlzeitEnde))

set_option maxRecDepth 100000 in
/-- Wahltag Sonntag, 6. Juni 2027, Kundmachung am 25. Mai: Antrag am 2. Juni zwischen 8 und 12 Uhr rechtzeitig (dritter Arbeitstag
    vor dem Wahltag), davor und danach `offen`, am 1. ohne Uhrzeit rechtzeitig, am 3. zu spät; vor der Kundmachung zu früh. Briefumschlag am Wahltag um 14:00 bei Wahlzeit bis 14:00 rechtzeitig, um 14:01 nicht. -/
theorem stmkgpvwo_briefwahl :
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ (some 480) = .ja ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ (some 720) = .ja ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ (some 479) = .offen ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ (some 721) = .offen ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ none = .offen ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 1⟩ none = .ja ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 6, 3⟩ none = .nein ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 5, 24⟩ none = .nein ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ none = .offen ∧
    briefumschlagRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 6, 6⟩ 840 840 = .ja ∧
    briefumschlagRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 6, 6⟩ 841 840 = .nein ∧
    briefumschlagRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 6, 7⟩ 0 840 = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- Auflage: spätestens am 7. Mai 2027 (28 Tage vor dem 4. Juni, Freitag); Wege der Einbringung. -/
theorem stmkgpvwo_auflage_und_form :
    auflageRechtzeitig ⟨2027, 6, 4⟩ ⟨2027, 5, 7⟩ = .ja ∧ auflageRechtzeitig ⟨2027, 6, 4⟩ ⟨2027, 5, 8⟩ = .nein ∧
    wahlvorschlagFormGewahrt .ja .nein .nein = .ja ∧ wahlvorschlagFormGewahrt .nein .ja .ja = .ja ∧
    wahlvorschlagFormGewahrt .nein .ja .nein = .offen ∧ wahlvorschlagFormGewahrt .nein .nein .nein = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- Ab dem 1. Jänner 2000 gerechnet; Antrag am Tag der Kundmachung; Umschlag vor dem Wahltag. -/
theorem stmkgpvwo_raender :
    auflageRechtzeitig ⟨1999, 12, 31⟩ ⟨1999, 12, 31⟩ = .offen ∧
    auflageRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .nein ∧
    briefwahlAntragRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ none = .nein ∧
    briefwahlAntragRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 5, 25⟩ ⟨2027, 5, 25⟩ none = .ja ∧
    briefumschlagRechtzeitig ⟨1999, 12, 31⟩ ⟨1999, 12, 31⟩ 0 840 = .offen ∧
    briefumschlagRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ 0 840 = .ja ∧
    briefumschlagRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 6, 5⟩ 900 840 = .ja := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Wahlordnung
