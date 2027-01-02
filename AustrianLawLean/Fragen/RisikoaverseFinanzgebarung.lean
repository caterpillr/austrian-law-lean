import AustrianLawLean.SbgFinGebG.Finanzgeschaeft
import AustrianLawLean.NOeFinMindest.Risikoaversion
import AustrianLawLean.BgldHStG.Haushaltsstabilitaet

/-!
# Fragen: Risikoaverse Finanzgebarung der Länder (Salzburg, Niederösterreich, Burgenland)

Beispielfragen an die Module `SbgFinGebG.Finanzgeschaeft`, `NOeFinMindest.Risikoaversion` und `BgldHStG.Haushaltsstabilitaet`. Die
Antworten gelten für die Fassungen am 2. Jänner 2027 (Stichtage im Kopf der Module). Beträge sind in Cent angegeben. Die niederösterreichische
Verordnung gilt für das Land und dem Sektor Länder zugerechnete Rechtsträger, nicht für Gemeinden.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RisikoaverseFinanzgebarung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Darf eine Gemeinde in Salzburg einen Kredit aufnehmen, um ihn mittelfristig gewinnbringend anzulegen?
    **Antwort:** Nein: Das ist nach dem
Salzburger Finanzgebarungsgesetz § 3 Abs 2 unzulässig. Vorausgesetzt: Die Aufnahme dient der Veranlagung und ist nach dem 1. Juli 2013 ergriffen. -/
theorem frage_sbg_kredit_zur_veranlagung :
    AustrianLawLean.SbgFinGebG.abs2 20240101 false true = nein := by decide

/-- **Frage:** Darf ein Salzburger Rechtsträger ein Derivat ohne Grundgeschäft abschließen?
    **Antwort:** Nein (§ 3 Abs 2). Ob das Geschäft sonst zulässig
ist, beantwortet § 3 Abs 3 und ist hier nicht mitgeprüft. -/
theorem frage_sbg_derivat_ohne_grundgeschaeft :
    AustrianLawLean.SbgFinGebG.abs2 20240101 true false = nein := by decide

/-- **Frage:** Gilt das Salzburger Finanzgebarungsgesetz für eine Maßnahme vom 1. Juli 2013 selbst?
    **Antwort:** Offen: Das Gesetz tritt an diesem Tag in Kraft,
sagt aber „nach diesem Zeitpunkt“ (§ 8 Abs 1). -/
theorem frage_sbg_stichtag_selbst :
    AustrianLawLean.SbgFinGebG.anwendbar 20130701 = offen := by decide

/-- **Frage:** Stand einer Salzburger Gemeinde im Herbst 2013 die fehlende Verordnung einem Geschäft entgegen?
    **Antwort:** Nein: Bis zum Inkrafttreten der
Verordnung am 21. Dezember 2013 war keine Zulässigkeitserklärung nötig (§ 8 Abs 5 Salzburger Finanzgebarungsgesetz). Das Geschäft musste
risikoavers sein und die übrigen Voraussetzungen des § 3 erfüllen. -/
theorem frage_sbg_zulassung_2013 :
    AustrianLawLean.SbgFinGebG.zulassungVerordnung 20131001 nein = ja := by decide

/-- **Frage:** Darf in Niederösterreich eine Kassenveranlagung zwölf volle Monate laufen?
    **Antwort:** Ja, was die Laufzeit angeht (§ 1 Z 2 der Verordnung).
Zweck, Instrument und Bonität sind eigene Voraussetzungen. Gefragt ist eine Veranlagung des Landes, nicht einer Gemeinde. -/
theorem frage_noe_kasse_zwoelf_monate :
    AustrianLawLean.NOeFinMindest.kassenRestlaufzeit 20240101 12 false = some ja := by decide

/-- **Frage:** Darf in Niederösterreich eine Kassenveranlagung dreizehn Monate laufen?
    **Antwort:** Nein (§ 1 Z 2 der Verordnung). Gefragt ist eine Veranlagung des Landes, nicht einer Gemeinde. -/
theorem frage_noe_kasse_dreizehn_monate :
    AustrianLawLean.NOeFinMindest.kassenRestlaufzeit 20240101 13 false = some nein := by decide

/-- **Frage:** Darf das Land Niederösterreich einen neuen Fremdwährungskredit ohne Währungstausch aufnehmen?
    **Antwort:** Nein (§ 3 Z 4 der Verordnung).
Anschlussfinanzierungen zu Fremdwährungsfinanzierungen von vor dem 1. Juni 2014 können zulässig sein (§ 6 Abs 4 NÖ GRFG). -/
theorem frage_noe_fremdwaehrung_ohne_tausch :
    AustrianLawLean.NOeFinMindest.fremdwaehrung 20240101 false nein nein = some nein := by decide

/-- **Frage:** Darf das Land Burgenland Ende 2028 genau 600 Millionen Euro Schulden haben?
    **Antwort:** Nein: § 7 Abs 3 verlangt, die Grenze zu unterschreiten.
Bei genau 600 Millionen Euro im Jahr 2026 ist dieselbe Summe nach § 7 Abs 1 zulässig. Vorausgesetzt: keine Krankenanstalten-Schulden
nach Abs 2. -/
theorem frage_bgld_schulden_ende_2028 :
    AustrianLawLean.BgldHStG.schuldenEnde 2028 AustrianLawLean.BgldHStG.hoechstgrenzeCent = some nein ∧
      AustrianLawLean.BgldHStG.schuldenObergrenze 2026 AustrianLawLean.BgldHStG.hoechstgrenzeCent 0 = some ja := by decide

/-- **Frage:** Genügt dem Land Burgenland im Jahr 2027 ein Überschuss von vier Prozent der Bezugsgröße?
    **Antwort:** Nein (§ 4 Abs 1: mindestens fünf Prozent).
Die Bezugsgröße nennt das Gesetz nicht. Die Antwort gilt für jede Bezugsgröße über null (Beispiel: 100000 Cent). -/
theorem frage_bgld_saldo_vier_prozent :
    AustrianLawLean.BgldHStG.saldo1 2027 4000 100000 = some nein := by decide

end AustrianLawLean.Fragen.RisikoaverseFinanzgebarung
