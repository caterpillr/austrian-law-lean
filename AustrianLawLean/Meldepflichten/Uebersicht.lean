import AustrianLawLean.MeldeG.Meldepflicht
import AustrianLawLean.MeldeG.Amtswege
import AustrianLawLean.KFG.Meldungen
import AustrianLawLean.FSG.Meldungen
import AustrianLawLean.ORFBeitrG.Meldung
import AustrianLawLean.AlVG.KontrollmeldungAuszahlung
import AustrianLawLean.AlVG.Ruhen
import AustrianLawLean.ASVG.Meldungen
import AustrianLawLean.PStG.Anzeige
import AustrianLawLean.PStG.Vornamen
import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.FLAG.Rueckforderung
import AustrianLawLean.KBGG.Antrag
import AustrianLawLean.KBGG.MitteilungBerichtigungRueckforderung
import AustrianLawLean.FamZeitbG.Anspruch
import AustrianLawLean.VKG.Meldungen
import AustrianLawLean.MSchG.Meldungen
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung
import AustrianLawLean.StudFG.Meldung
import AustrianLawLean.PassG.Versagung
import AustrianLawLean.PassG.Meldung
import AustrianLawLean.WaffG.Meldungen
import AustrianLawLean.NAG.Meldungen
import AustrianLawLean.ABGB.Fund
import AustrianLawLean.BAO.Schenkungsmeldung

/-!
# Meldepflichten im Überblick: die Zeilen der Übersichtsseite

Die Seite `meldepflichten.html` ordnet nach dem Ereignis (Umzug, Geburt, Heirat, Arbeit, Leistungen, Todesfall, Fund und
Verlust), wem was bis wann zu melden ist. Dieses Modul rechnet nichts neu: Jeder Satz wertet die Funktion des Gesetzesmoduls
an den Grenzen aus, auf die sich die Zelle „Bis wann“ stützt. Quellen mit Wortlaut und RIS-Nummer stehen in den
Gesetzesmodulen. Zeilen, deren Inhalt nur ein RIS-Verweis ist (Führerschein beim Umzug, Personenstandsbehörde beim Umzug
des Namens, Abmeldung nach einem Tod, Tod des Zulassungsbesitzers), haben hier keinen Satz.

## Nicht modelliert

* Die Zeilen ohne Satz (siehe oben) und die Seitentexte selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Meldepflichten quer über Gesetze (Übersichtsseite) | `umzug_anmelden`, `kind_anzeige`, `leistungen_fristen`

namespace AustrianLawLean.Meldepflichten.Uebersicht

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)

/-! ## Umzug -/

/-- Anmelden: drei Tage ab Einzug (MeldeG § 3 Abs 1). -/
theorem umzug_anmelden :
    MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧
    MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet := by decide

/-- Abmelden: drei Tage davor oder danach (MeldeG § 4 Abs 1). -/
theorem umzug_abmelden :
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 - 3) = true ∧
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 3) = true ∧
    MeldeG.Meldepflicht.abmeldungRechtzeitig 10 (10 + 4) = false := by decide

/-- Unterkunftgeber: 14 Tage (MeldeG § 8 Abs 2). -/
theorem umzug_unterkunftgeber :
    MeldeG.Amtswege.unterkunftgeberFrist true false = some (.tage 14) := by decide

/-- Auto: eine Woche bei derselben Behörde mit anderer Behördenbezeichnung; andere Behörde: abmelden (KFG §§ 42, 43). -/
theorem umzug_auto :
    KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) ∧
    KFG.Meldungen.aenderungsFolge false true = .keine ∧
    KFG.Meldungen.aenderungsFolge true false = .abmelden := by decide

/-- ORF-Beitrag: unverzüglich, außer jemand anderer an der Adresse hat gemeldet (ORF-Beitrags-Gesetz § 9). -/
theorem umzug_orf :
    ORFBeitrG.Meldung.meldeFrist false = some .unverzueglich ∧ ORFBeitrG.Meldung.meldeFrist true = none := by decide

/-- AMS: Wohnungsänderung spätestens eine Woche nach dem Ereignis (AlVG § 50 Abs 1), Montag 7. 12. 2026 bis Montag 14. 12. -/
theorem umzug_ams :
    AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 := by
  decide +kernel

/-- Versicherungsträger: neuer Wohnsitz binnen zwei Wochen (ASVG § 40 Abs 1). -/
theorem umzug_versicherung : ASVG.Meldungen.frist false = .wochen 2 := by decide

/-! ## Kind -/

/-- Geburtsanzeige: eine Woche (PStG § 9 Abs 1). -/
theorem kind_anzeige : PStG.Anzeige.geburtsanzeigeEnde 100 = 100 + 7 := by decide

/-- Vornamen: 40 Tage, dann verständigt die Behörde das Pflegschaftsgericht (PStG § 13 Abs 3). -/
theorem kind_vornamen : PStG.Vornamen.vornamenFristTage = 40 := by decide

/-- Meldezettel des Kindes: drei Tage wie bei jeder Anmeldung (MeldeG § 3 Abs 1). -/
theorem kind_meldezettel :
    MeldeG.Meldepflicht.anmeldung 10 (10 + 3) = .rechtzeitig ∧
    MeldeG.Meldepflicht.anmeldung 10 (10 + 4) = .verspaetet := by decide

/-- Familienbeihilfe: rückwirkend höchstens fünf Jahre, als 60 Monate (FLAG § 10 Abs 3). -/
theorem kind_familienbeihilfe : FLAG.Familienbeihilfe.ersterBezugsmonat 100 0 = 100 - 60 := by decide

/-- Kinderbetreuungsgeld: rückwirkend höchstens 182 Tage (KBGG § 4 Abs 2). -/
theorem kind_kbg : KBGG.Antrag.ersterTag (182 + 1) = 1 ∧ KBGG.Antrag.ersterTag 182 = 0 := by decide

/-- Familienzeitbonus: 121 Tage ab der Geburt (FamZeitbG § 3 Abs 3). -/
theorem kind_familienzeit :
    FamZeitbG.Anspruch.antragRechtzeitig 121 = true ∧ FamZeitbG.Anspruch.antragRechtzeitig 122 = false := by decide

/-- Papamonat: drei Monate vorher ankündigen, Geburt unverzüglich, Antritt binnen einer Woche (VKG § 1a Abs 3). -/
theorem kind_papamonat :
    VKG.Meldungen.frist .vorankuendigungPapamonat = .monate 3 ∧ VKG.Meldungen.frist .geburt = .unverzueglich ∧
    VKG.Meldungen.frist .antrittPapamonat = .wochen 1 := by decide

/-- Karenz: Mutter bis zum Ende der Schutzfrist (8, bei Kaiserschnitt 12 Wochen), Vater acht Wochen (MSchG § 15 Abs 3,
    VKG § 2 Abs 5). -/
theorem kind_karenz :
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧
    MSchG.Meldungen.karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧
    VKG.Meldungen.frist .karenz = .wochen 8 := by decide +kernel

/-! ## Heirat, Scheidung, Name -/

/-- In Österreich geändert: keine Frist für Sie; im Ausland: ein Monat (MeldeG § 11 Abs 1a, 2). -/
theorem heirat_melderegister :
    MeldeG.Amtswege.aenderungsFrist false = none ∧ MeldeG.Amtswege.aenderungsFrist true = some (.monate 1) := by decide

/-- Name und Zulassung: wie beim Umzug (KFG § 42 Abs 1, 1a). -/
theorem heirat_auto :
    KFG.Meldungen.aenderungsFolge false true = .keine ∧
    KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) := by decide

/-- Unrichtig gewordene Eintragung: Grund zur Entziehung des Passes (PassG § 15 Abs 2 Z 2). -/
theorem heirat_reisepass :
    PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ { eintragungUnrichtig := true }
      ⟨2027, 1, 1⟩ = true ∧
    PassG.Versagung.entziehungReisepass ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ {} ⟨2027, 1, 1⟩ = false := by
  decide

/-- Familienbeihilfe: ein Monat ab Bekanntwerden (FLAG § 25); hier 4. 11. bis 4. 12. 2026. -/
theorem familienbeihilfe_meldefrist :
    FLAG.Rueckforderung.meldefristEnde kalender2026 ⟨2026, 11, 4⟩ = some (tagNr 2026 12 4) := by decide +kernel

/-- Witwen- oder Witwerpension und neue Ehe: zwei Wochen (ASVG § 40 Abs 1). -/
theorem heirat_pension : ASVG.Meldungen.frist false = .wochen 2 := by decide

/-! ## Arbeit und Krankheit -/

/-- Säumnis bei der Krankmeldung kostet Entgelt für die Dauer der Säumnis (EFZG § 4 Abs 4). -/
theorem arbeit_krankmeldung : EFZG.Krankenstand.entgeltTageNachSaeumnis 10 3 = 7 := by decide

/-- Schwangerschaft: sobald bekannt (MSchG § 3 Abs 4). -/
theorem arbeit_schwanger : MSchG.Meldungen.schwangerschaftsFrist = .unverzueglich := by decide

/-- Beginn der Achtwochenfrist: in der vierten Woche davor (MSchG § 3 Abs 4 Satz 2); Termin 10. 3. 2027. -/
theorem arbeit_achtwochen :
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 20⟩ = true ∧
    MSchG.Schutzfristen.hinweisRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2026, 12, 15⟩ = false := by
  decide +kernel

/-- Tätigkeit beim AMS-Bezug: unverzüglich; ohne Anzeige ist es nicht erfüllt (AlVG § 50 Abs 1 Satz 1). -/
theorem arbeit_zuverdienst :
    AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt false .ja = .nein ∧
    AlVG.KontrollmeldungAuszahlung.taetigkeitAngezeigt true .ja = .ja := by decide

/-- Andere Änderungen beim AMS-Bezug: spätestens eine Woche (AlVG § 50 Abs 1 Satz 2). -/
theorem arbeit_aenderung :
    AlVG.KontrollmeldungAuszahlung.anzeigeFristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 14 := by
  decide +kernel

/-- Auslandsaufenthalt: Nachsicht nur auf Antrag und nur bis drei Monate (AlVG § 16 Abs 3). -/
theorem arbeit_ausland :
    AlVG.Ruhen.auslandNachsicht false .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nein ∧
    AlVG.Ruhen.auslandNachsicht true .ja 0 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel

/-! ## Änderungen bei Leistungen -/

/-- Kinderbetreuungsgeld: zwei Wochen nach dem Ereignis (KBGG § 29). -/
theorem leistungen_kbg :
    KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 14) .ja = .ja ∧
    KBGG.MitteilungBerichtigungRueckforderung.anzeigeRechtzeitig .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 15) .ja = .nein := by decide +kernel

/-- Pflegegeld: vier Wochen ab Kenntnis (BPGG § 10); Mittwoch 2. 12. 2026 bis Mittwoch 30. 12. -/
theorem leistungen_pflegegeld :
    BPGG.AnrechnungRuhenRueckforderung.anzeigeEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30) := by
  decide +kernel

/-- Erwerbseinkommen bei Pension: sieben Tage (ASVG § 40 Abs 1 Satz 2). -/
theorem leistungen_pension : ASVG.Meldungen.frist true = .tage 7 := by decide

/-- Ausgleichszulage: zwei Wochen, Erwerbseinkommen sieben Tage (ASVG § 298 Abs 1 mit § 40). -/
theorem leistungen_ausgleichszulage :
    ASVG.Meldungen.ausgleichszulageFrist false = .wochen 2 ∧
    ASVG.Meldungen.ausgleichszulageFrist true = .tage 7 := by decide

/-- Studienbeihilfe: zwei Wochen ab Kenntnis (StudFG § 48 Abs 4). -/
theorem leistungen_studienbeihilfe : StudFG.Meldung.meldeFrist false false true = some (.wochen 2) := by decide

/-- Die Fristen der Zeilen „Änderungen bei Leistungen“ nebeneinander. -/
theorem leistungen_fristen :
    ASVG.Meldungen.frist false = .wochen 2 ∧ StudFG.Meldung.meldeFrist true false false = some (.wochen 2) := by decide

/-! ## Todesfall -/

/-- Todesanzeige: am folgenden Werktag (PStG § 28 Abs 1); ob der Samstag zählt, sagt das Gesetz nicht. -/
theorem tod_anzeige :
    PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoFr kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7) = true ∧
    PStG.Anzeige.todesanzeigeRechtzeitig (AustrianLawLean.AVG.Fristen.werktagMoSa kalender2026) (tagNr 2026 12 4) (tagNr 2026 12 7)
      = false := by decide

/-- Waffen im Nachlass: unverzüglich (WaffG § 43 Abs 1). -/
theorem tod_waffen : WaffG.Meldungen.erbfallFrist true false false = some .unverzueglich := by decide

/-- Kind stirbt: Meldung binnen 31 Tagen, dann keine Rückforderung des Kinderbetreuungsgeldes (KBGG § 31 Abs 3a). -/
theorem tod_kind :
    KBGG.MitteilungBerichtigungRueckforderung.absehenTod .art5 (Grundlagen.Fristende.argKalender .nein)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis)
      (KBGG.MitteilungBerichtigungRueckforderung.beispielEreignis + 31) false = .abzusehen := by decide +kernel

/-! ## Fund, Schenkung, Verlust -/

/-- Fund: über zehn Euro (ABGB §§ 390, 391). -/
theorem fund_anzeige :
    ABGB.Fund.anzeigepflicht 1001 false false = true ∧ ABGB.Fund.anzeigepflicht 1000 false false = false := by decide

/-- Schenkung: drei Monate; Grenzen 50 000 Euro (Angehörige) und 15 000 Euro (sonst) (BAO § 121a). -/
theorem fund_schenkung :
    BAO.Schenkungsmeldung.grenzeCent (.ehegatte false) = 5000000 ∧ BAO.Schenkungsmeldung.grenzeCent .sonstige = 1500000 := by
  decide

/-- Führerschein, Kennzeichen, Reisepass, Aufenthaltstitel, Schusswaffe: jeweils unverzüglich. -/
theorem verlust_unverzueglich :
    FSG.Meldungen.verlustFrist = .unverzueglich ∧ KFG.Meldungen.verlustFrist = .unverzueglich ∧
    PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = some .unverzueglich ∧
    NAG.Meldungen.verlustFrist = .unverzueglich ∧ WaffG.Meldungen.verlustFrist = .unverzueglich := by decide

end AustrianLawLean.Meldepflichten.Uebersicht
