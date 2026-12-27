import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.AngG.Entgeltfortzahlung
import AustrianLawLean.AngG.AbfertigungAlt
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BAG.Aufloesung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Fragen: Krankenstand, Kündigung und Abfertigung

Beispielfragen an die Module von AP 12. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krankenstand

/-! ## Krankenstand und Entgelt -/

/-- **Frage:** Ich arbeite seit drei Jahren als Angestellte und bin wegen einer Krankheit im
    Krankenstand. Bekomme ich acht Wochen lang das volle Gehalt und danach vier Wochen das halbe?
    **Antwort:** Ja. Nach einem vollendeten Dienstjahr sind es acht Wochen volles Entgelt (§ 8 Abs 1
    AngG, für Arbeiter gleich nach § 2 Abs 1 EFZG), danach weitere vier Wochen das halbe Entgelt;
    erst ab dem 15. Jahr sind es zehn und ab dem 25. Jahr zwölf Wochen. Voraussetzung ist, dass Sie
    die Krankheit nicht vorsätzlich oder grob fahrlässig herbeigeführt haben und im selben Arbeitsjahr
    nicht schon Wochen verbraucht haben. -/
theorem frage_gehalt_nach_drei_jahren :
    AngG.Entgeltfortzahlung.volleWochenKrankheit 3 = 8 ∧
    EFZG.Krankenstand.halbeWochen .krankheit = 4 ∧
    EFZG.Krankenstand.anspruchInWoche { dienstjahre := 3 } 8 = .voll ∧
    EFZG.Krankenstand.anspruchInWoche { dienstjahre := 3 } 9 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche { dienstjahre := 3 } 12 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche { dienstjahre := 3 } 13 = .keiner := by
  decide

/-! ## Kündigung im Krankenstand -/

/-- **Frage:** Ich bin seit drei Wochen im Krankenstand und werde jetzt vom Arbeitgeber gekündigt.
    Verliere ich damit mein Gehalt bis zum Ende der gesetzlichen Dauer?
    **Antwort:** Nein. Wer während des Krankenstands gekündigt oder ohne wichtigen Grund entlassen
    wird, behält den Anspruch auf Entgeltfortzahlung für die volle gesetzliche Dauer (nicht länger),
    auch wenn das Arbeitsverhältnis früher endet (§ 9 Abs 1 AngG, § 5 EFZG). Anders ist es bei einer Kündigung,
    die schon vor dem Krankenstand ausgesprochen wurde: Dann erlischt der Anspruch für Angestellte
    mit dem Ende des Dienstverhältnisses (§ 9 Abs 3 AngG). -/
theorem frage_kuendigung_im_krankenstand :
    AngG.Entgeltfortzahlung.fortzahlungNachAngG (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    AngG.Entgeltfortzahlung.fortzahlungNachAngG .entlassungOhneWichtigenGrund = .bleibtBestehen ∧
    EFZG.Krankenstand.fortzahlungNachEfzg (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    AngG.Entgeltfortzahlung.fortzahlungNachAngG (.kuendigungDurchArbeitgeber false)
      = .erlischtMitEnde := by
  decide

/-! ## Abfertigung -/

/-- **Frage:** Ich habe nach vier Jahren in meinem Betrieb (Abfertigung neu, Beginn 2022) selbst
    gekündigt. Bekomme ich meine Abfertigung aus der Mitarbeitervorsorgekasse ausbezahlt?
    **Antwort:** Nein. Bei Kündigung durch die Arbeitnehmerin besteht kein Anspruch auf eine
    Verfügung über die Abfertigung (§ 14 Abs 2 Z 1 BMSVG); sie bleibt bei der Vorsorgekasse
    veranlagt und geht zum nächsten Arbeitgeber mit. Es gibt Ausnahmen, etwa bei Eigenpension, nach
    fünf Jahren ohne Beitrag oder bei Kündigung in der Elternteilzeit. -/
theorem frage_selbstkuendigung_abfertigung_neu :
    BMSVG.Abfertigung.systemFuer 2022 = .abfertigungNeu ∧
    BMSVG.Abfertigung.ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 47, pensionsfall := .keiner }
      = .nurWeiterveranlagung ∧
    BMSVG.Abfertigung.moeglicheVerfuegungen
      { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 47, pensionsfall := .keiner } = [] ∧
    BMSVG.Abfertigung.ergebnis { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 47, pensionsfall := .keiner }
      = .verfuegungMoeglich := by
  decide

/-- **Frage:** Ich bin seit 2001 im selben Betrieb, also 25 Jahre, und werde vom Arbeitgeber
    gekündigt. Habe ich dann Anspruch auf zwölf Monatsentgelte als Abfertigung?
    **Antwort:** Ja. Das Dienstverhältnis begann vor 2003, also gilt die Abfertigung alt: Nach 25
    Dienstjahren das Zwölffache des letzten Monatsentgelts (§ 23 Abs 1 AngG), bei einem letzten
    Monatsentgelt von 3 500 Euro also 42 000 Euro, davon höchstens das Dreifache sofort, der Rest kann in Raten gezahlt werden.
    Kündigen Sie selbst, entfällt der Anspruch grundsätzlich (§ 23 Abs 7 AngG). -/
theorem frage_abfertigung_alt_25_jahre :
    BMSVG.Abfertigung.systemFuer 2001 = .abfertigungAlt ∧
    AngG.AbfertigungAlt.monatsentgelte 25 = 12 ∧
    AngG.AbfertigungAlt.abfertigungCent 25 350000 = 4200000 ∧
    AngG.AbfertigungAlt.sofortFaellig 4200000 350000 = 1050000 ∧
    AngG.AbfertigungAlt.anspruch .kuendigungDurchArbeitgeber = .gebuehrt ∧
    AngG.AbfertigungAlt.anspruch .kuendigungDurchArbeitnehmer = .ausgeschlossenVorbehalt23a := by
  decide

/-! ## Kündigung anfechten -/

/-- **Frage:** Sie arbeiten seit vier Jahren in einem Betrieb mit Betriebsrat und bekommen die Kündigung, der Betriebsrat hat sich nicht
    geäußert. Haben Sie zwei Wochen ab Zugang Zeit, sie anzufechten?
    **Antwort:** Ja, Sie können die Kündigung binnen zwei Wochen ab Zugang selbst bei Gericht anfechten, am 15. Tag ist es zu spät. Fällt der
    14. Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder den 24. Dezember, läuft die Frist erst am nächsten Werktag ab. Hat der
    Betriebsrat ausdrücklich widersprochen, hat zuerst er eine Woche Zeit und danach Sie zwei weitere, aber nur, wenn Sie ihn zur Anfechtung
    aufgefordert haben. Hat er zugestimmt, können Sie nicht wegen Sozialwidrigkeit anfechten. -/
theorem frage_anfechtungsfrist :
    ArbVG.Kuendigungsanfechtung.rechtzeitig .keineStellungnahme .arbeitnehmer 0 14 = true ∧
    ArbVG.Kuendigungsanfechtung.rechtzeitig .keineStellungnahme .arbeitnehmer 0 15 = false ∧
    ArbVG.Kuendigungsanfechtung.letzterTag .widerspruch .betriebsrat 0 = some 7 ∧
    ArbVG.Kuendigungsanfechtung.letzterTag .widerspruch .arbeitnehmer 0 = some 21 ∧
    ArbVG.Kuendigungsanfechtung.arbeitnehmerLetzterTag .widerspruch true 0 = some 21 ∧
    ArbVG.Kuendigungsanfechtung.arbeitnehmerLetzterTag .widerspruch false 0 = none ∧
    ArbVG.Kuendigungsanfechtung.sozial
      { monateImBetrieb := 48, brStellung := .zustimmung, wesentlicheInteressenBeeintraechtigt := .ja }
      = .ausgeschlossenDurchZustimmung ∧
    (Grundlagen.Fristende.Regel.avg33.ende Grundlagen.Fristende.argKalender (Grundlagen.Datum.toTag ⟨2026, 12, 24⟩)).rechtzeitig
      (Grundlagen.Datum.toTag ⟨2026, 12, 28⟩) = .ja ∧
    (Grundlagen.Fristende.Regel.avg33.ende Grundlagen.Fristende.argKalender (Grundlagen.Datum.toTag ⟨2026, 12, 24⟩)).rechtzeitig
      (Grundlagen.Datum.toTag ⟨2026, 12, 29⟩) = .nein := by
  decide

/-! ## Lehre -/

/-- **Frage:** Mein Lehrbetrieb will mich nach vier Monaten Lehrzeit ohne Grund auflösen. Darf er
    das?
    **Antwort:** Nein. Nur in den ersten drei Monaten kann jede Seite das Lehrverhältnis jederzeit
    einseitig auflösen (§ 15 Abs 1 BAG). Danach geht es nur einvernehmlich (mit Amtsbestätigung oder
    Bescheinigung der Arbeiterkammer), aus einem der Gründe des § 15 Abs 3 und 4 BAG oder
    außerordentlich nach § 15a BAG zum Ende des 12. Monats (mit Mediation) und nur schriftlich. -/
theorem frage_lehrling_nach_vier_monaten :
    BAG.Aufloesung.pruefe
      { art := .jederzeitInProbe, vom := .lehrberechtigter, lehrmonateVollendet := 4 }
      = .probezeitAbgelaufen ∧
    BAG.Aufloesung.pruefe
      { art := .grundDurchLehrberechtigten .pflichtverletzungTrotzErmahnung, vom := .lehrberechtigter,
        lehrmonateVollendet := 4 } = .keinGrund ∧
    BAG.Aufloesung.pruefe
      { art := .jederzeitInProbe, vom := .lehrberechtigter, lehrmonateVollendet := 2 } = .wirksam := by
  decide

end AustrianLawLean.Fragen.Krankenstand
