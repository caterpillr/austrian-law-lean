import AustrianLawLean.TNG.Zahlung

/-!
# Fall: Die Ferienwoche am See (fiktiver Fall)

## Sachverhalt

Ein Ehepaar aus Linz (beide Verbraucher) besucht am 10. Juli 2027 im Urlaub eine Verkaufsveranstaltung eines
Ferienclubs (Unternehmer). Es unterschreibt dort einen Teilzeitnutzungsvertrag: jedes Jahr die erste Augustwoche in einem
Appartement am See, vom 1. August 2028 an für zwanzig Jahre, Gesamtentgelt 18 000 €. Die Informationen samt Formblatt
erhält das Paar vor der Unterschrift, das Vertragsdokument noch am selben Tag. Das ausgefüllte Formblatt für den
Rücktritt fehlt aber im Vertragsdokument. Gleichzeitig wird dem Paar die Mitgliedschaft in einer Tauschbörse angeboten
(Tauschsystemvertrag), die es am 15. Juli 2027 per Post unterschreibt. Finanziert wird das Entgelt zur Hälfte mit einem
Kredit einer Bank, mit der der Ferienclub ständig zusammenarbeitet. Noch am 10. Juli kassiert der Verkäufer eine
„Reservierungsgebühr“ von 2 000 € in bar.

Am 1. September 2027 schickt der Ferienclub das fehlende Rücktrittsformular nach. Das Paar überlegt es sich anders und
schickt am 10. September 2027 einen eingeschriebenen Brief mit dem Rücktritt ab.

Gilt das Gesetz, ist der Rücktritt rechtzeitig, was wird aus Tauschbörse und Kredit, und bekommt das Paar die 2 000 €
zurück?

## Was der Fall zeigt

* **Anwendungsbereich:** Zwanzig Jahre sind „mehr als ein Jahr“; der Vertrag ist ein Teilzeitnutzungsvertrag, und weil
  er nach dem 23. Februar 2011 geschlossen wurde, gilt das TNG 2011 (`anwendbar`).
* **Frist:** Ohne Formblatt beginnt die Frist erst mit dessen Erhalt am 1. September 2027 und endet am 15. September
  2027. Der Brief vom 10. September ist rechtzeitig, denn es zählt das Absenden (§ 10 Abs 1). Ohne den Mangel hätte die
  Frist am Samstag, 24. Juli 2027 geendet (ob sie sich auf den Montag verschiebt, entscheidet das Modell nicht); hätte
  der Club das Formblatt nie geschickt, liefe sie bis Montag, 24. Juli 2028 (`frist`).
* **Tauschbörse und Kredit:** Die Tauschbörse wurde gleichzeitig angeboten, ihre Frist richtet sich allein nach dem
  Teilzeitnutzungsvertrag (§ 8 Abs 3); der Rücktritt gilt für sie mit (§ 13) und für den Kredit der verbundenen Bank
  (§ 14), die nur nicht rückforderbare Zahlungen an öffentliche Stellen ersetzt bekommt (`nebenvertraege`).
* **Die 2 000 €:** Am 10. Juli lief die Rücktrittsfrist; der Club durfte nichts annehmen (§ 12 Abs 1). Unter der
  Annahme des Falls, dass die „Reservierungsgebühr“ eine vereinbarte Gegenleistung im Sinn des § 12 Abs 1 ist, kann das
  Paar die 2 000 € zurückfordern, verzinst ab dem Zahlungstag mit 6 Prozentpunkten über dem Basiszinssatz (§ 12 Abs 3);
  die Annahme ist eine Verwaltungsübertretung mit Geldstrafe bis 7 260 € (§ 18 Abs 2 Z 2), sofern die Tat nicht
  gerichtlich strafbar oder mit strengerer Strafe bedroht ist (`anzahlung`).

## Verwendete Normen

RIS, Fassung vom 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: TNG 2011 § 1
(`NOR40126614`), § 2 (`NOR40126615`), § 8 (`NOR40126621`), § 9 (`NOR40126622`), § 10 (`NOR40126623`), § 12
(`NOR40126625`), § 13 (`NOR40126626`), § 14 (`NOR40126627`), § 18 (`NOR40126631`), § 19 (`NOR40182076`); siehe
`TNG/Begriffe.lean`, `TNG/Ruecktritt.lean`, `TNG/Zahlung.lean`.

## Nicht modelliert

* Die Höhe der Zinsen (nur der Zinssatz; der Basiszinssatz ist ein Parameter) und die Rückabwicklung des Kredits im
  Einzelnen.
* Ob die „Reservierungsgebühr“ eine vereinbarte Gegenleistung im Sinn des § 12 Abs 1 ist: im Fall angenommen.
* Strafbemessung und Subsidiarität nach § 18.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Timesharing

open AustrianLawLean.Grundlagen
open AustrianLawLean.TNG.Begriffe
open AustrianLawLean.TNG.Ruecktritt
open AustrianLawLean.TNG.Zahlung

/-- Der Teilzeitnutzungsvertrag: erste Augustwoche, zwanzig Jahre ab 1. August 2028. -/
def vertrag : Vertrag :=
  { art := .teilzeitnutzung, unternehmerUndVerbraucher := true, entgeltlich := true, nutzungsobjektPasst := true,
    beginn := ⟨2028, 8, 1⟩, letzterTag := ⟨2048, 7, 31⟩ }

/-- Die Lage: Abschluss und Dokument am 10. Juli 2027, Informationen vorher, Rücktrittsformular am 1. September 2027. -/
def lage : Fristlage :=
  { abschluss := ⟨2027, 7, 10⟩, dokument := ⟨2027, 7, 10⟩, informationen := some ⟨2027, 7, 1⟩,
    ruecktrittsformular := some ⟨2027, 9, 1⟩ }

/-- Der Vertrag fällt unter das TNG 2011 (§ 2 Abs 1 Z 1, § 19 Abs 1). -/
theorem anwendbar : imAnwendungsbereich vertrag = true ∧ fassung vertrag.art lage.abschluss = some .tng2011 := by decide

/-- § 9 Abs 2: Frist bis 15. September 2027; Absenden am 10. September rechtzeitig, am 16. September nicht mehr. Ohne den
    Mangel Ende 24. Juli 2027, ohne Nachholen 24. Juli 2028. -/
theorem frist :
    fristende lage.lage = .am (tag 2027 9 15) ∧
    rechtzeitig lage.lage (tag 2027 9 10) true = some true ∧
    rechtzeitig lage.lage (tag 2027 9 16) true = some false ∧
    fristende { lage with ruecktrittsformular := some ⟨2027, 7, 10⟩ }.lage = .am (tag 2027 7 24) ∧
    fristende { lage with ruecktrittsformular := none }.lage = .am (tag 2028 7 24) := by decide

/-- §§ 8 Abs 3, 13, 14: Die Tauschbörse (unterschrieben am 15. Juli) hat dieselbe Frist und fällt mit; der verbundene
    Kredit fällt mit; die Bank bekommt Zahlungen an öffentliche Stellen ersetzt, aber keine Zinsen (Zahlen frei gewählt:
    150 € Gebühren, 1 200 € Zinsen). -/
theorem nebenvertraege :
    fristende (lageTausch lage { lage with abschluss := ⟨2027, 7, 15⟩, dokument := ⟨2027, 7, 15⟩ } true).lage =
      .am (tag 2027 9 15) ∧
    erstreckungAngeordnet .teilzeitnutzung .tauschsystem = true ∧
    erstreckungAngeordnet .teilzeitnutzung (.kredit true) = true ∧
    ersatzKreditgeber 15000 120000 0 = 15000 := by decide

/-- § 12: Am 10. Juli 2027 war die Annahme gesperrt, die 2 000 € sind ganz zurückzufordern (§ 12 Abs 3); der Zinssatz bei einem (erfundenen) Basiszinssatz von 1,50 % beträgt
    7,50 %; Strafrahmen bis 7 260 €. -/
theorem anzahlung :
    annahme .teilzeitnutzung lage.lage (tag 2027 7 10) false = .gesperrt ∧
    rueckforderbarNach12 (annahme .teilzeitnutzung lage.lage (tag 2027 7 10) false) 200000 = some 200000 ∧
    rueckzahlungszinssatzBp 150 = 750 ∧
    hoechststrafeEuro .zahlungsverbot = 7260 := by decide

end AustrianLawLean.Faelle.Timesharing
