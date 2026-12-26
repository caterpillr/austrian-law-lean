import AustrianLawLean.AsylG.Schutzstatus
import AustrianLawLean.AsylG.Aufenthaltsberechtigung
import AustrianLawLean.AsylG.Familienverfahren
import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.NAG.DauerFamilie

/-!
# Fall 7.10: Asyl, subsidiärer Schutz und Bleiberecht in einer Familie

## Sachverhalt

Amira kam im Dezember 2019 nach Österreich. Im Dezember 2021 wurde ihr nach altem Recht der Status der
Asylberechtigten zuerkannt; ihre befristete Aufenthaltsberechtigung (drei Jahre, § 3 Abs 4 AsylG in der Fassung
vor BGBl. I Nr. 39/2026) wurde im Dezember 2024 unbefristet. Heute ist der 5. Dezember 2026. Sie fragt, wie lange
ihr Titel jetzt gilt, wann sie Staatsbürgerin werden kann und ob ihr Mann Samir, der im Herbst 2026 einreiste und
einen Antrag auf internationalen Schutz stellt, dasselbe bekommt und für wie lange.

Ihr Bruder Karim hat nur den Status des subsidiär Schutzberechtigten (zuerkannt im Oktober 2026; Annahme: Sein Antrag wurde erst nach dem 12. Juni 2026 gestellt, sonst wäre nach § 75 Abs 32 AsylG die alte Rechtslage zu Ende zu führen). Gegen ihn
wurde Anklage wegen einer Vorsatztat erhoben. Droht ihm der Entzug, und wie ist das Verfahren?

Bojana, eine Nachbarin, wurde im Asylverfahren zweimal abgelehnt und lebt seit sechs Jahren (72 Monate)
durchgängig in Österreich, davon 40 Monate rechtmäßig. Eine Rückkehrentscheidung wäre wegen ihres
Familien- und Privatlebens unverhältnismäßig. Sie hat das Modul 1 der Integrationsvereinbarung erfüllt.
Dragan lebt seit fünf Jahren durchgängig im Bundesgebiet, davon 36 Monate rechtmäßig, hat aber weder
Modul 1 noch ein Einkommen über der Geringfügigkeitsgrenze.

## Was der Fall zeigt

Das AsylG ist seit 12. Juni 2026 weitgehend ein Durchführungsgesetz zur EU-Statusverordnung; die
Voraussetzungen des Schutzes sind Parameter. Geregelt sind im AsylG die Dauer der Titel, die Entzugs- und
Rückkehrschranken und der Weg zum Bleiberecht (§§ 54 bis 59).

* **Amiras Altfall (Übergangsrecht, `ersttitel`):** Der Stichtag ist der 12. Juni 2026 (§ 75 Abs 33 bis 36
  AsylG, BGBl. I Nr. 39/2026; die Statusverordnung gilt nach ihrem Art 42 ab 1. Juli 2026). Amira war an diesem
  Tag Asylberechtigte: Ihr gilt die Flüchtlingseigenschaft nach Art 3 Z 1 der Statusverordnung als zuerkannt (§ 75
  Abs 33 Satz 1); ein Entzug nach Art 14 oder 19 bleibt möglich (Satz 3). Weil ihre Aufenthaltsberechtigung
  schon vor dem Stichtag unbefristet war, ist § 75 Abs 34 Satz 1 („zum 12. Juni 2026 befristete
  Aufenthaltsberechtigung […] gilt ab diesem Stichtag unbefristet weiter“) für sie nicht einmal nötig. Ihre Karte
  für Asylberechtigte nach altem § 51a gilt als Aufenthaltstitel nach Art 24 der Statusverordnung (Abs 34 Satz 2);
  auf Antrag bekommt sie gegen Rückgabe einen neuen Titel (Satz 3, gilt als Verlängerungsantrag, Satz 4). Die
  Erläuterungen (ErläutRV 444 BlgNR XXVIII. GP, zu § 75 Abs 33 und 34) sagen dasselbe. Das Modell ordnet den Übergang mit
  `ersttitel` ein (`amira_uebergang`) und rechnet im Übrigen das neue Schema.
* **Titelkette (neues Recht):** Der Titel nach Asyl wird zuerst für drei Jahre erteilt, bei der ersten
  Verlängerung um drei Jahre, dann jeweils um fünf Jahre verlängert (§ 3 Abs 1 AsylG; Art 24 Abs 4 UAbs 1 der
  Verordnung sagt dazu „mindestens drei Jahre“, die 36 Monate beruhen auf § 3 Abs 1 AsylG und der ErläutRV): Für
  Samir, falls er Asyl bekommt, ergibt das 36 + 36 = 72 Monate bis zur zweiten Verlängerung und danach 60 Monate
  mehr. Der subsidiäre Titel (Karim) hat 12 + 36 Monate und danach je 60 (`samir_und_karim_titel`).
* **Staatsbürgerschaft:** Für Flüchtlinge verlangt § 11a Abs 7 StbG zehn Jahre rechtmäßigen Aufenthalt.
  Amira hat seit ihrer Ankunft im Dezember 2019 84 Monate (Annahme: Die Zeit des Asylverfahrens zählt voll als rechtmäßiger Aufenthalt); in 36 Monaten (Dezember 2029) wären es 120, sofern sie nicht zu lange im Ausland
  war (`amira_staatsbuergerschaft`). Ob und wie weit die Asylverfahrenszeit tatsächlich als rechtmäßiger Aufenthalt zählt, ist nicht modelliert (Annahme des Falls).
* **Familienverfahren:** Samirs Antrag gilt als Antrag auf denselben Schutz wie Amira (§ 34 Abs 1); er
  bekommt Asyl, wenn die Voraussetzungen des Art 23 Statusverordnung vorliegen und gegen Amira kein
  Entzugsverfahren läuft. Bei einem Verfahren gegen sie wird sein eigener Antrag geprüft
  (`samir_familienverfahren`).
* **Karims Entzugsverfahren:** Die Anklage macht das Verfahren nur vordringlich (§ 9 Abs 2 Z 2); über den
  Entzug entscheidet die Statusverordnung. Wird ihm der subsidiäre Schutz entzogen, prüft das Bundesamt von
  Amts wegen einen Titel nach § 54a (§ 58 Abs 1 Z 3), und die Duldung ist mit dem Ausschluss verbunden, wenn
  die Abschiebung unzulässig ist (`karim_entzug`).
* **Art 8 EMRK und Bleiberecht:** Bojanas Fall zeigt den Anschluss an die EMRK: weil die
  Rückkehrentscheidung nach dem Schema des Art 8 EMRK unverhältnismäßig wäre, ist ein Titel nach § 55
  geboten, wegen Modul 1 die „Aufenthaltsberechtigung plus“. Sie gilt zwölf Monate, hat freien
  Arbeitsmarktzugang wie die „Rot-Weiß-Rot – Karte plus“, ist aber nicht verlängerbar; die zwölf Monate auf ihr
  zählen bei einem unmittelbar folgenden Titel nach dem NAG zur Gänze auf die Fünfjahresfrist des § 45 NAG
  (`bojana_art8_titel`, `bojana_daueraufenthalt`). **Angenommene Wertungen:** Schutzbereich eröffnet (Privat- und Familienleben) und
  Rückkehrentscheidung unverhältnismäßig (`bojanaSachverhalt`); wäre die Abwägung nicht entschieden, wäre auch die Gebotenheit eines Titels offen
  und es folgte weder ein Titel noch die Aussage „kein Titel“ (`bojana_abwaegung_offen`, `Anspruch55.offen`).
* **Dragan:** Nach § 56 kommen nur die Zeiten der Z 1 und 2 zusammen; ohne Modul 1 und ohne Einkommen gibt es
  die „Aufenthaltsberechtigung“ ohne freien Arbeitsmarktzugang (`dragan_paragraph_56`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
AsylG 2005 § 3 (`NOR40278090`), § 7 (`NOR40278095`), § 8 (`NOR40278096`), § 9 (`NOR40278098`), § 34
(`NOR40278124`), § 54 (`NOR40278135`), § 54a (`NOR40278139`), § 55 (`NOR40205461`), § 56
(`NOR40278136`), § 58 (`NOR40278137`); StbG § 11a (`NOR40278074`); NAG § 45 (`NOR40277996`); Art 8
EMRK über `EMRK.Eingriff`.

## Nicht modelliert

* Alle Voraussetzungen der Statusverordnung und der Verfahrensverordnung (Verfolgung, Ausschluss, Entzug,
  Folgeanträge, Rechtsmittel), die Versagungsgründe des § 60 AsylG, § 9 BFA-VG und das FPG.
* Wie viel der Asylverfahrenszeit auf die zehn Jahre nach § 11a Abs 7 StbG zählt, die übrigen
  Voraussetzungen des StbG (Deutsch, Lebensunterhalt, Mitteilung des Bundesamts nach § 11a Abs 7).
* Der Arbeitsmarktzugang im Einzelnen (AuslBG), die Grundversorgung (Grundversorgungsvereinbarung nach
  Art 15a B-VG und GVG-B 2005), Gebühren und Fristen im Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.10: Asyl, subsidiärer Schutz und Bleiberecht in einer Familie | `samir_und_karim_titel`, `amira_staatsbuergerschaft`, `samir_familienverfahren`, `karim_entzug`, `bojana_art8_titel`, `bojana_daueraufenthalt`, `dragan_paragraph_56`

namespace AustrianLawLean.Faelle.Bleiberecht

open AsylG Schutzstatus Aufenthaltsberechtigung Familienverfahren

/-- Teil 1: Titelkette nach neuem Recht. Samirs Asyltitel (falls er Asyl bekommt): 36 Monate, bei der ersten
    Verlängerung 36, dann je 60; insgesamt 72 Monate nach der ersten Verlängerung und mit der nächsten
    Verlängerung 132 Monate. Karims subsidiärer Titel: 12 Monate, dann 36, dann 60. Amiras unbefristeter
    Altfall (§ 75 Abs 33 und 34 AsylG) steht in `amira_uebergang`. -/
theorem samir_und_karim_titel :
    gueltigkeitMonate .asyl 0 = some 36 ∧ gueltigkeitMonate .asyl 1 = some 36 ∧ gesamtMonate 36 1 = 72 ∧ gesamtMonate 36 2 = 132 ∧
    gueltigkeitMonate .subsidiaer 0 = some 12 ∧ gueltigkeitMonate .subsidiaer 1 = some 36 ∧
    gueltigkeitMonate .subsidiaer 2 = some 60 ∧ gesamtMonate 12 1 = 48 := by
  decide

/-- Teil 1b: Übergangsrecht (§ 75 Abs 33 und 34 AsylG). Amira war am 12. Juni 2026 Asylberechtigte; ihren Antrag
    setzt das Beispiel bei der Ankunft im Dezember 2019 an (Annahme; für den Altfall ohne Bedeutung). Hätte sie am Stichtag noch eine befristete Aufenthaltsberechtigung gehabt, gälte sie
    „unbefristet weiter“; war sie schon unbefristet, regelt Abs 34 Satz 1 nichts (`offen`). Karim und Samir
    (Antrag nach dem Stichtag, noch ohne Status) bekommen das neue Schema (12 bzw. 36 Monate); hätte Karim den
    Antrag vor dem Stichtag gestellt, wäre die Dauer nach dem Wortlaut offen. -/
theorem amira_uebergang :
    ersttitel .asyl 20191201 true true = .unbefristetWeiter ∧
    ersttitel .asyl 20191201 true false = .offen ∧
    ersttitel .asyl 20261001 false false = .monate 36 ∧
    ersttitel .subsidiaer 20261001 false false = .monate 12 ∧
    ersttitel .subsidiaer 20260401 false false = .offen := by
  decide

/-- Teil 2: Für Asylberechtigte verlangt § 11a Abs 7 StbG zehn Jahre rechtmäßigen Aufenthalt, ohne
    Niedergelassenheit. Mit 84 Monaten fehlt Amira die Frist, nach 36 weiteren Monaten (120) nicht;
    mit zu viel Auslandszeit (25 von 120 Monaten) wäre auch das nicht genug. -/
theorem amira_staatsbuergerschaft :
    StbG.Verleihung.Weg.fluechtling.frist = 120 ∧
    StbG.Verleihung.aufenthaltErfuellt .fluechtling
      { rechtmaessigMonate := 84, niedergelassenMonate := 0, auslandMonate := 0 } = false ∧
    StbG.Verleihung.aufenthaltErfuellt .fluechtling
      { rechtmaessigMonate := 120, niedergelassenMonate := 0, auslandMonate := 0 } = true ∧
    StbG.Verleihung.aufenthaltErfuellt .fluechtling
      { rechtmaessigMonate := 120, niedergelassenMonate := 0, auslandMonate := 25 } = false := by
  decide

/-- Teil 3: Samirs Antrag gilt als Antrag auf denselben Schutz. Er erhält Asyl wie Amira, solange gegen
    Amira kein Entzugsverfahren anhängig ist; sonst ist sein eigener Antrag zu prüfen. Wäre Amira nur
    subsidiär geschützt (wie Karim) und Samir selbst Flüchtling, bekäme er Asyl. -/
theorem samir_familienverfahren :
    familienverfahren .asyl true false false = .gleicherSchutz ∧
    (familienverfahren .asyl true false false).status .asyl = some .asyl ∧
    familienverfahren .asyl true true false = .eigenerAntrag ∧
    familienverfahren .subsidiaer true false true = .asylStattSubsidiaer := by
  decide

/-- Teil 4: Die Anklage gegen Karim (Vorsatztat) macht das Entzugsverfahren vordringlich. Wird ihm der
    Schutz wegen eines Ausschlussgrundes entzogen, aber seine Abschiebung ist unzulässig, ist der Entzug
    mit einer Duldung zu verbinden; das Bundesamt prüft dann von Amts wegen einen Titel nach § 54a, der
    (ohne Ausschluss nach Art 17 Statusverordnung) zur „Aufenthaltsberechtigung plus“ führt. Die
    Rückkehrschranke des § 7 Abs 2 gilt nur nach Asyl und fünf Jahren: bei 24 Monaten Schutz nicht. -/
theorem karim_entzug :
    vordringlich { anklage := true } = true ∧
    mitDuldung true true = true ∧
    amtswegig54a .subsidiaerEntzogen = true ∧
    titel54a (amtswegig54a .subsidiaerEntzogen) true false = some .plus ∧
    titel54a (amtswegig54a .subsidiaerEntzogen) true true = none ∧
    schrankeNachFuenfJahren 24 false true = false ∧
    schrankeNachFuenfJahren 60 false true = true := by
  decide

/-- Bojana: Eingriff in Art 8 EMRK durch eine Rückkehrentscheidung. **Angenommene Wertungen (Sachverhalt des Falls):** Der
    Schutzbereich ist eröffnet (Privat- und Familienleben bestehen), und die Rückkehrentscheidung ist unverhältnismäßig. -/
def bojanaSachverhalt : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel := rueckkehr .ja .nein

/-- Teil 5: Bojanas Rückkehrentscheidung wäre eine Verletzung von Art 8 EMRK, ein Titel nach § 55 ist
    geboten; mit Modul 1 ist es die „Aufenthaltsberechtigung plus“ (12 Monate, freier Arbeitsmarkt wie
    die „Rot-Weiß-Rot – Karte plus“, nicht verlängerbar). Ohne Modul 1 und ohne Einkommen wäre es die
    „Aufenthaltsberechtigung“. -/
theorem bojana_art8_titel :
    gebotenNachArt8 bojanaSachverhalt = .ja ∧
    titel55 (gebotenNachArt8 bojanaSachverhalt) true = .titel .plus ∧
    titel55 (gebotenNachArt8 bojanaSachverhalt) false = .titel .normal ∧
    Titel.plus.dauerMonate = 12 ∧
    NAG.Titel.Titel.rwrKartePlus.erwerb = some Titel.plus.erwerb ∧
    Grundlage.art8.verlaengerbar = false ∧
    antragsart .art8 .rechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ false false = .nichtVerlaengerbar := by
  decide

/-- Teil 5a: Ist die Abwägung (Verhältnismäßigkeit) in Bojanas Fall nicht entschieden, ist die Gebotenheit offen und es folgt
    weder ein Titel noch die Aussage „kein Titel“; die Annahme des Falls (unverhältnismäßig) trägt den Titel. -/
theorem bojana_abwaegung_offen :
    gebotenNachArt8 { bojanaSachverhalt with verhaeltnismaessig := .offen } = .offen ∧
    titel55 (gebotenNachArt8 { bojanaSachverhalt with verhaeltnismaessig := .offen }) true = .offen ∧
    titel55 (gebotenNachArt8 { bojanaSachverhalt with verhaeltnismaessig := .offen }) false = .offen := by
  decide

/-- Teil 5b: Nach dem Titel kann Bojana einen Titel nach dem NAG erhalten; die zwölf Monate auf der
    „Aufenthaltsberechtigung plus“ (nicht verlängerbar, § 54 Abs 2) zählen zur Gänze auf die
    Fünfjahresfrist für den „Daueraufenthalt – EU“ (§ 45 Abs 2 NAG). Mit 48 Monaten Niederlassung nach
    dem NAG ergibt das 60; ohne die Anrechnung fehlte die Zeit. -/
theorem bojana_daueraufenthalt :
    NAG.DauerFamilie.daueraufenthaltPruefen .erteilbar { gesamtMonate := 1, laengsteMonate := 1 }
      { niederlassung := 48, aufenthaltsberechtigung := 12 } true false = .kannErteilt ∧
    NAG.DauerFamilie.daueraufenthaltPruefen .erteilbar { gesamtMonate := 1, laengsteMonate := 1 }
      { niederlassung := 48 } true false = .zeitFehlt := by
  decide

/-- Teil 6: Dragans Zeiten genügen für § 56 Abs 1 Z 1 und 2 (60 und 36 Monate, 36 ≤ 60 ≤ 72); ohne Modul 1
    und Einkommen (Z 3) ist es die „Aufenthaltsberechtigung“, die nur die unselbständige Erwerbstätigkeit mit
    AuslBG-Berechtigung erlaubt. Mit nur 35 rechtmäßigen Monaten gäbe es keinen Titel. -/
theorem dragan_paragraph_56 :
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 36, modul1OderErwerb := false }
      = some .normal ∧
    Titel.normal.erwerb.unselbstaendig = .gebunden ∧
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 35, modul1OderErwerb := false } = none ∧
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 36, modul1OderErwerb := true }
      = some .plus := by
  decide

end AustrianLawLean.Faelle.Bleiberecht
