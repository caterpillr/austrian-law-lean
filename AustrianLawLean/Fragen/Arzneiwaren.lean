import AustrianLawLean.AWEG.Einfuhr
import AustrianLawLean.AWEG.Meldung
import AustrianLawLean.ArzneibuchG.Pflichten

/-!
# Fragen: Arzneiwaren-Einfuhr und Arzneibuch

Beispielfragen an `AWEG.Einfuhr`, `AWEG.Meldung` und `ArzneibuchG.Pflichten`. Die Antworten gelten im Modell (Fassung am 31. Dezember 2026, ab 1. Jänner 2024;
Beträge in Cent, Daten nach dem Kalender, Fristen mit der Lesart der Verschiebung nach Art 5 EuFrÜb oder § 33 AVG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arzneiwaren

open AustrianLawLean.Grundlagen AustrianLawLean.AWEG AustrianLawLean.ArzneibuchG Grundlagen.Wertung

/-- **Frage:** Ich wohne in Österreich und habe in Italien vier Packungen einer Arzneispezialität gekauft. Kann ich sie ohne Einfuhrverfahren als Reisender mitnehmen?
    **Antwort:** Nein, sofern die Spezialität nicht in Österreich oder zentral in der EU zugelassen ist (dann gelten die §§ 3 bis 10 nicht, § 11 Abs 1 Z 1). Die Reiseausnahme des § 11 Abs 1 Z 6 gilt für im Ausland erworbene Spezialitäten von Reisenden mit Wohnsitz im Inland nicht, wenn mehr als drei
    Handelspackungen mitgeführt werden (§ 11 Abs 2 Z 1 Arzneiwareneinfuhrgesetz 2010). Ob der Bezug über eine inländische öffentliche Apotheke (§ 11 Abs 4) hilft, ist
    im Modell nicht geprüft. -/
theorem frage_reise_vier_packungen :
    Einfuhr.reiseAusnahmeAusgeschlossen true true 4 = true ∧ Einfuhr.reiseAusnahmeAusgeschlossen true true 3 = false := by
  decide

/-- **Frage:** Eine Apotheke in Österreich will am 10. Februar 2027 einen im österreichischen Impfplan empfohlenen Impfstoff, der nur in einem anderen EWR-Staat (nicht zentral) zugelassen ist, zur Überbrückung eines
    Lieferengpasses aus der EU holen. Muss die Meldung bis dahin erstattet sein?
    **Antwort:** Ja, spätestens am 20. Jänner 2027, wenn keine Ausnahme des § 11 Abs 1 greift (zentral zugelassene Spezialitäten fallen unter § 11 Abs 1 Z 1): Die Meldung hat mindestens drei Wochen vor dem Verbringen zu erfolgen (§ 7 Abs 2). Ob sie bis zu diesem Tag beim
    Bundesamt eingelangt sein muss oder schon abgesendet sein darf, sagt das Gesetz nicht; das Modell nimmt das Einlangen an. -/
theorem frage_impfstoff_vorlauf :
    Meldung.vorlauf ⟨2027, 1, 20⟩ ⟨2027, 2, 10⟩ 21 = .ja ∧ Meldung.vorlauf ⟨2027, 1, 21⟩ ⟨2027, 2, 10⟩ 21 = .nein := by
  decide

/-- **Frage:** Ich habe in Österreich am 4. Jänner 2027 meine Meldung für einen Impfstoff beim Bundesamt eingereicht, und bis dahin wurde nichts untersagt. Gilt das Verbringen am
    26. Jänner 2027 als bewilligt?
    **Antwort:** Ja, wenn bis zu diesem Tag keine Untersagung ergangen ist (§ 7 Abs 4): Die drei Wochen enden am Montag, 25. Jänner 2027. Am 25. Jänner selbst ist es
    noch offen, ab dem 26. Jänner gilt es als bewilligt. Eine Untersagung nach dem 25. Jänner gilt nicht als fristgerecht (Lesart). -/
theorem frage_impfstoff_fiktion :
    Meldung.bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 21 .nein = .offen ∧ Meldung.bewilligt ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 21 .nein = .ja := by
  decide

/-- **Frage:** Gebe ich in Österreich in meiner Apotheke eine Arzneispezialität an Endkunden ab, muss ich ihre Identität prüfen?
    **Antwort:** Nein. Bei der Abgabe von Arzneispezialitäten sind Identitätsprüfungen nicht erforderlich (§ 5 Abs 3 Satz 3 Arzneibuchgesetz 2012). Bei anderen Arzneimitteln an Endkunden gilt die Prüfpflicht. -/
theorem frage_identitaet_spezialitaet :
    Pflichten.identitaetspruefungFaellig true true = false ∧ Pflichten.identitaetspruefungFaellig true false = true := by
  decide

/-- **Frage:** Kann mir in Österreich eine Strafe von bis zu 3 600 Euro drohen, wenn ich Prüfaufzeichnungen nach dem Arzneibuchgesetz nicht führe?
    **Antwort:** Ja, bis zu 3 600 Euro (§ 7 Abs 1 Arzneibuchgesetz 2012), im Wiederholungsfall bis zu 7 200 Euro. Ob eine gerichtlich strafbare Handlung vorliegt,
    die dann vorgeht, ist im Modell nicht geprüft. Der Versuch ist strafbar (§ 7 Abs 2). -/
theorem frage_strafe_aufzeichnung :
    Pflichten.hoechstbetragCent .nein = some 360000 ∧ Pflichten.hoechstbetragCent .ja = some 720000 := by
  decide

end AustrianLawLean.Fragen.Arzneiwaren
