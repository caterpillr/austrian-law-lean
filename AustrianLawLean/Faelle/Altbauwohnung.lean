import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.Abloese
import AustrianLawLean.MRG.Wertsicherung
import AustrianLawLean.RichtWG.Richtwert
import AustrianLawLean.Pruefungen.Mietzins

/-!
# Fall 3.2: Altbauwohnung in Wien, befristet

## Sachverhalt

Mia mietet zum 1. Mai 2023 eine Wohnung in einem Gründerzeithaus in Wien (Baubewilligung 1890, zwölf
Wohnungen, keine öffentlichen Mittel). Die Wohnung hat 60 m² Nutzfläche und entspricht der Ausstattungs-
kategorie A. Der Vertrag ist auf fünf Jahre befristet (bis 30. April 2028). Der Vermieter verlangt einen
Hauptmietzins von 650 Euro monatlich netto, wertgesichert nach dem Verbraucherpreisindex mit eigenen
Anpassungsterminen im Vertrag. Zur Berechnung
des Richtwertmietzinses: Richtwert Wien seit 1. April 2023 6,67 Euro je m² (Kundmachung BGBl. II Nr. 81/2023),
Zuschläge nach § 16 Abs 2 MRG 1,50 Euro, Abstriche 0,60 Euro und ein Lagezuschlag von 3,00 Euro (Lage besser
als durchschnittlich, die Umstände wurden Mia schriftlich bis zum Vertragsabschluss mitgeteilt; Grundkosten-
differenz 1000 Euro je m²). Der Vormieter hat von Mia für seine Küche (Wert 1 200 Euro) 3 000 Euro verlangt
und bekommen, dazu 200 Euro tatsächliche Übersiedlungskosten. Am 4. Dezember 2026 hat Mia 44 Monatsmieten
bezahlt (Mai 2023 bis Dezember 2026) und fragt, was sie verlangen kann.

Gilt für ihre Wohnung der Richtwert? Wie hoch ist der höchstzulässige Hauptmietzins, mit und ohne Befristung?
Kann sie zu viel bezahlte Miete zurückfordern, obwohl mehr als drei Jahre vergangen sind? Was ist mit der
Ablöse für die Küche? Und was bringt die Wertsicherung am 1. April 2026?

## Was der Fall zeigt

Vier Module greifen ineinander: Anwendungsbereich (`MRG.Anwendungsbereich`), Hauptmietzins
(`MRG.Mietzins`, `RichtWG.Richtwert`), verbotene Ablöse (`MRG.Abloese`) und Wertsicherung
(`MRG.Wertsicherung`).

* **Altbau: Vollanwendungsbereich:** Baubewilligung 1890, zwölf Wohnungen: Mietzinsbildung nach § 16 MRG
  (`mia_voll`).
* **Der Höchstzins halbiert sich nicht, er sinkt um ein Viertel:** 634,20 Euro ohne, 475,65 Euro mit
  Befristungsabschlag (`mia_hoechstzins`). Die vereinbarten 650 Euro liegen über beiden Werten.
* **Die Überprüfungsfrist ist wegen der Befristung noch offen:** Am 4. Dezember 2026 wäre die Dreijahresfrist
  beim unbefristeten Vertrag abgelaufen (gerechnet ab 1. Mai 2023), beim befristeten läuft sie mindestens bis sechs Monate nach
  Vertragsende; Mia kann alle 44 Monate zurückfordern (7 671,40 Euro ohne Zinsen), die Verjährung beträgt
  zehn Jahre (`mia_zuviel`).
* **Die Ablöse ist nur bis 1 400 Euro gültig:** Der Wert der Küche und die Übersiedlungskosten decken
  1 400 Euro; 1 600 Euro sind verboten und zurückzufordern (`mia_abloese`).
* **Die Wertsicherung wirkt nur auf den wirksamen Zins und wird gedeckelt, der Höchstzins bleibt die
  Grenze:** Bei angenommenen 3,6 Prozent Indexveränderung 2025 bleibt nach § 1 Abs 3 MieWeG ein Prozent;
  es wird nicht der vereinbarte Zins von 650 Euro, sondern der wirksame von 475,65 Euro erhöht (480,41
  Euro), und § 16 Abs 9 MRG schneidet alles über dem Höchstzins am 1. April 2026 (478,80 Euro) ab
  (`mia_wertsicherung`).
* **Prüfung 9 findet den Fehler im Vertrag:** `mia_pruefung`.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
MRG § 1 (`NOR40105099`), § 15a (`NOR40268862`), § 16 (`NOR40273694`), § 27 (`NOR40021888`); Richtwertgesetz
§§ 1, 2, 5 (`NOR40022132`, `NOR12037194`, `NOR40273703`) und Kundmachung BGBl. II Nr. 81/2023
(`NOR40251861`); Mieten-Wertsicherungsgesetz §§ 1, 4 (`NOR40274266`, `NOR40274269`).

## Nicht modelliert

* Der Richtwert Wien am 1. April 2026 steht nicht im RIS; nach der Verlautbarung der Statistik Austria sind es 6,74 Euro
  (`RichtWG.Richtwert.richtwertAb2026`, abgerufen am 22. Dezember 2026). Die Indexveränderung 2025 von 3,6 Prozent, mit der
  der Fall die Wertsicherung rechnet, ist angenommen (keine amtliche Zahl).
* Die zeitanteilige erste Valorisierung und die Übergangsregel für Verträge vor 2026 (§ 4 Abs 2 MieWeG)
  werden nicht gerechnet; mögliche Anpassungen am 1. April 2024 und 2025 bleiben außen vor.
* Gesetzliche Zinsen, Verfahren bei der Schlichtungsstelle oder dem Bezirksgericht (§ 37 MRG), der Beginn
  der Dreijahresfrist im Einzelnen, Betriebskosten und Umsatzsteuer, die Höhe der Zuschläge (hier
  Parameter), Strafbarkeit des Vormieters nach § 27 Abs 5 MRG, Kaution und die übrigen Klauseln des
  Vertrags (Prüfung 2, `Pruefungen.Mietvertrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.2: Altbauwohnung in Wien, befristet (MRG, RichtWG, Mieten-Wertsicherungsgesetz) | `mia_voll`, `mia_hoechstzins`, `mia_zuviel`, `mia_abloese`, `mia_wertsicherung`, `mia_pruefung`

namespace AustrianLawLean.Faelle.Altbauwohnung

open MRG.Anwendungsbereich MRG.Mietzins MRG.Abloese MRG.Wertsicherung RichtWG.Richtwert

/-- Das Mietobjekt für § 1 MRG: Gründerzeithaus, Baubewilligung 1890, zwölf Wohnungen. -/
def haus : Objekt := { selbstaendigeObjekte := 12 }

/-- Die Ausstattung: 60 m², Kategorie A. -/
def ausstattung : Ausstattung := { nutzflaecheM2 := 60 }

/-- Zuschläge, Abstriche und Lagezuschlag (Parameter, siehe Sachverhalt). -/
def zuschlaege : Zuschlaege :=
  { sonstigeZuschlaege := 150, sonstigeAbschlaege := 60, lagezuschlagBegehrt := 300
    lageBesserAlsDurchschnitt := true, lageSchriftlichBekanntgegeben := true
    grundkostenDifferenz := 100000 }

/-- Teil 1: Das Haus liegt im Vollanwendungsbereich, § 16 gilt, die Wohnung hat die Kategorie A. -/
theorem mia_voll :
    bereich haus = .voll ∧ gilt (bereich haus) .mietzins16 = some true ∧
    kategorie ausstattung = some .a ∧ freiVereinbart ausstattung {} = false := by
  decide

/-- Teil 2: Mit dem Richtwert Wien (6,67 Euro) und den Zu- und Abschlägen ergeben sich 10,57 Euro je m²,
    634,20 Euro im Monat; wegen der Befristung 25 vH weniger, also 475,65 Euro. Mia zahlt 650 Euro. -/
theorem mia_hoechstzins :
    richtwertAb2023 .wien = 667 ∧ richtwertzinsJeQm 667 zuschlaege = 1057 ∧
    hoechstzins .a true 6000 667 zuschlaege {} false = 63420 ∧
    hoechstzins .a true 6000 667 zuschlaege {} true = 47565 ∧
    obergrenze ausstattung {} 667 zuschlaege {} true = .hoechstens 47565 ∧
    ueberschreitet (.hoechstens 47565) 65000 = some true ∧
    ueberschreitet (.hoechstens 63420) 65000 = some true := by
  decide

/-- Teil 3: Zu viel sind 174,35 Euro im Monat, bei 44 Monaten 7 671,40 Euro. Am 4. Dezember
    2026 wäre die Frist bei einem unbefristeten Vertrag abgelaufen (Annahme: Vereinbarung am 1. Mai 2023, eine frühere änderte
    nichts); beim befristeten läuft sie noch, die Verjährung beträgt zehn Jahre. Würde der Vertrag unbefristet gelten, wären bei 634,20 Euro 15,80 Euro im Monat
    zu viel. -/
theorem mia_zuviel :
    mehrzahlungMonat 65000 47565 = 17435 ∧ rueckforderung 65000 47565 44 = 767140 ∧
    geltendmachungRechtzeitig (Grundlagen.Fristende.argKalender .offen) (some false) ⟨2023, 5, 1⟩ .laeuft ⟨2026, 12, 4⟩ false = .nein ∧
    geltendmachungRechtzeitig (Grundlagen.Fristende.argKalender .offen) (some true) ⟨2023, 5, 1⟩ .laeuft ⟨2026, 12, 4⟩ false = .ja ∧
    MRG.Mietzins.verjaehrungJahre true = 10 ∧ mehrzahlungMonat 65000 63420 = 1580 := by
  decide +kernel

/-- Teil 4: Die Ablöse von 3 000 Euro für eine Küche im Wert von 1 200 Euro zuzüglich 200 Euro
    Übersiedlungskosten ist bis 1 400 Euro zulässig, 1 600 Euro sind verboten; der Rückforderungsanspruch
    verjährt in zehn Jahren, die Geldstrafe für den Vormieter reicht bis 15 000 Euro. -/
theorem mia_abloese :
    let v : Vereinbarung :=
      { art := .uebernahmeAbloese, leistung := 300000, gegenleistung := 120000
        uebersiedlungskosten := 20000 }
    zulaessigerBetrag v = some 140000 ∧ verbotenerBetrag v = some 160000 ∧ verboten v = .ja ∧
    MRG.Abloese.verjaehrungJahre true = 10 ∧ strafeObergrenze 160000 false = 1500000 := by
  decide

/-- Teil 5: Die Wertsicherung wirkt nur auf den wirksamen Teil des Zinses (§ 16 Abs 8: der Überschuss über
    475,65 Euro ist unwirksam), nicht auf die vereinbarten 650 Euro. Bei 3,6 Prozent Indexveränderung 2025
    ergibt die Halbierung über drei Prozent 3,3 Prozent und der Deckel für 2025 ein Prozent: 475,65 Euro
    werden auf 480,41 Euro erhöht (Anwendung; die vertraglichen Termine des Falls sind nicht gerechnet).
    Der Richtwert Wien ist seit 1. April 2026 6,74 Euro (Verlautbarung der Statistik Austria, `richtwertAb2026`;
    ebenso ergibt es `richtwertNeu` mit angenommenen 3,6 Prozent); der Höchstzins
    beträgt dann 478,80 Euro, und nach § 16 Abs 9 MRG gilt der erhöhte Zins nur bis dahin (480,41 Euro
    werden auf 478,80 Euro gekappt). -/
theorem mia_wertsicherung :
    halbierung 360 = 330 ∧ wirksameVeraenderung 2025 360 true = 100 ∧
    valorisiere 47565 100 = 48041 ∧ richtwertNeu 667 2026 360 = 674 ∧ richtwertAb2026 .wien = 674 ∧
    hoechstzins .a true 6000 674 zuschlaege {} true = 47880 ∧
    wirksamerZins 48041 47880 = 47880 ∧ wirksamerZins 47565 47565 = 47565 := by
  decide

/-- Der Vertrag als Mietzinsklausel für Prüfung 9. -/
def vertrag : Pruefungen.Mietzins.Klausel :=
  { ausstattung := ausstattung, richtwertCent := some 667, zuschlaege := zuschlaege
    befristet := true, mietzinsCent := some 65000
    wertsicherung := .vertraglichAbweichend }

/-- Teil 6: Prüfung 9 meldet den zu hohen Zins und die Wertsicherung mit eigenen Terminen, die auf das
    Modell des Mieten-Wertsicherungsgesetzes begrenzt wird, außerdem den Hinweis, dass der unbefristete Zins
    nicht ausgewiesen ist (der Abschlag würde bei Umwandlung in einen unbefristeten Vertrag nicht
    entfallen). Mit 475,65 Euro, Ausweisung und gesetzlichem Wertsicherungsmodell gäbe es keinen Mangel.
    Ohne die schriftliche Mitteilung des Lagezuschlags sinkt der Höchstzins auf 340,65 Euro. -/
theorem mia_pruefung :
    Pruefungen.Mietzins.pruefe vertrag =
      [.hauptmietzinsUeberHoechstzins, .wertsicherungWeichtAb] ∧
    Pruefungen.Mietzins.hinweise vertrag = [.abschlagWegfallNichtAusgewiesen] ∧
    Pruefungen.Mietzins.pruefe { vertrag with mietzinsCent := some 47565
                                              unbefristeterZinsAusgewiesenCent := some 63420
                                              wertsicherung := .gesetzlichesModell } = [] ∧
    Pruefungen.Mietzins.hoechst
      { vertrag with zuschlaege := { zuschlaege with lageSchriftlichBekanntgegeben := false } } true
      = some 34065 ∧
    abschlagGilt true true false = true ∧ abschlagGilt true true true = false := by
  decide

end AustrianLawLean.Faelle.Altbauwohnung
