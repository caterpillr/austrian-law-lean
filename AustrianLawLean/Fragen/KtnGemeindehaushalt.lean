import AustrianLawLean.KtnGHG.Kasse
import AustrianLawLean.KtnGHG.Abschluss
import AustrianLawLean.KtnAGO.Aufsicht
import AustrianLawLean.KtnAGO.Genehmigung

/-!
# Fragen: Gemeindehaushalt und Gemeindeaufsicht in Kärnten

Beispielfragen zum Kärntner Gemeindehaushaltsgesetz und zur Aufsicht nach der Kärntner Allgemeinen Gemeindeordnung. Die Antworten
gelten im Modell (siehe Dateikopf der Module); Klagenfurt und Villach haben eigene Regeln. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnGemeindehaushalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnGHG

/-! ## Schulden und Überziehung -/

/-- **Frage:** Eine Kärntner Gemeinde hat 2026 ihr Konto bis zu 40 Prozent der Abgaben des zweitvorangegangenen Jahres überzogen.
Darf sie das auch noch am 1. Jänner 2027?
**Antwort:** Ja, was die Höchstgrenze betrifft, wenn auch die Abgaben des dann maßgeblichen Jahres so hoch sind: Sie bleibt bei 50 Prozent (§ 37 Abs 2 K-GHG). Die
Rückkehr zu 33 Prozent, die die Novelle LGBl. Nr. 78/2023 für 2027 vorsah, hat LGBl. Nr. 72/2026 aufgehoben. -/
theorem ueberziehung_2027 :
    Kasse.kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 40000000 ⟨2027, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Darf eine Kärntner Gemeinde Geld aus ihren Rücklagen vorübergehend nehmen, um 2027 das Budget im Gleichgewicht zu
halten, wenn der Gemeinderat es beschließt?
**Antwort:** Ja, was den Zweck angeht: Ein inneres Darlehen ist auch für das finanzielle Gleichgewicht möglich (§ 39 Abs 1 K-GHG).
Zwischen 2022 und November 2023 war das nicht so. -/
theorem inneres_darlehen_2027 :
    Kasse.innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2027, 3, 1⟩ = some true := by decide +kernel

/-! ## Budget -/

/-- **Frage:** Das Budget einer Kärntner Gemeinde für 2027 ist im Jänner noch nicht beschlossen. Darf die Gemeinde im Jänner für nicht
termingebundene Ausgaben ein Zehntel der im Voranschlag des Vorjahres
beschlossenen Mittelverwendungen ausgeben?
**Antwort:** Nein. Im Monat ist höchstens ein Zwölftel erlaubt (§ 10 Abs 2 K-GHG); für Zahlungen mit festem Termin gilt die Grenze nicht.
-/
theorem provisorium_zehntel : Voranschlag.monatsZwoelftel .gemeinde 2027 1200 120 0 = some .nein := by decide +kernel

/-- **Frage:** Der Gemeinderat einer Kärntner Gemeinde beschließt den Nachtragsvoranschlag so, dass er am 2. Dezember 2027 in Kraft tritt. Ist das
rechtzeitig?
**Antwort:** Nein. Er muss spätestens am 1. Dezember des laufenden Jahres in Kraft treten (§ 8 Abs 2 K-GHG). -/
theorem nachtrag_2_dezember : Voranschlag.nachtragRechtzeitig .gemeinde 2027 ⟨2027, 11, 20⟩ ⟨2027, 12, 2⟩ = some .nein := by decide +kernel

/-- **Frage:** Eine Kärntner Gemeinde will ein Vorhaben um 120 000 Euro als Darlehen finanzieren, die Abgaben betrugen vor zwei Jahren
1 000 000 Euro. Muss das Land das Vorhaben genehmigen?
**Antwort:** Ja. Ein investives Einzelvorhaben über zehn Prozent der Abgaben oder über 1 000 000 Euro braucht die Genehmigung der
Landesregierung (§ 104 Abs 6 K-AGO); auch das Darlehen selbst braucht sie in der Regel (Abs 1 lit a, Ausnahmen in Abs 2, etwa
Förderdarlehen). -/
theorem vorhaben_genehmigung :
    Investition.genehmigungspflichtig .gemeinde 100000000 12000000 ⟨2027, 3, 1⟩ = some true := by decide +kernel

/-! ## Haftungen und Rechtsgeschäfte -/

/-- **Frage:** Eine Kärntner Gemeinde will für ihren Sportverein ohne Befristung bürgen. Kann das Land das genehmigen?
**Antwort:** Nein. Gemeinden dürfen Haftungen nur befristet und mit bestimmtem Betrag übernehmen; sonst ist die Genehmigung zu
versagen (§ 104 Abs 3a und 4 Z 3 K-AGO). -/
theorem unbefristete_buergschaft (v : AustrianLawLean.KtnAGO.Genehmigung.Versagung) :
    AustrianLawLean.KtnAGO.Genehmigung.zuVersagen .haftung false true v ⟨2027, 3, 1⟩ = some .ja :=
  AustrianLawLean.KtnAGO.Genehmigung.haftung_unbefristet_versagt true v ⟨2027, 3, 1⟩ (by decide +kernel)

/-- **Frage:** Braucht ein Förderdarlehen des Landes an eine Kärntner Gemeinde die Genehmigung der Landesregierung?
**Antwort:** Nein. Darlehen von Bund, Land oder deren Förderfonds sind ausgenommen (§ 104 Abs 2 lit a K-AGO). -/
theorem foerderdarlehen_ohne_genehmigung :
    AustrianLawLean.KtnAGO.Genehmigung.genehmigungNoetig (.darlehen false true false) ⟨2027, 3, 1⟩ = some false := by
  decide +kernel

/-! ## Unterlagen und Abschluss -/

/-- **Frage:** Der Rechnungsabschluss 2027 einer Kärntner Gemeinde ist noch nicht beschlossen, der 30. April 2028 ist ein Sonntag. Ist ein Beschluss am
2. Mai 2028 rechtzeitig?
**Antwort:** Offen. Der Abschluss ist bis spätestens 30. April zu beschließen; ob die Frist bei einem Sonntag auf den nächsten
Werktag fällt, sagt das Gesetz nicht (§ 54 Abs 1 K-GHG). -/
theorem abschluss_2_mai_2028 : Abschluss.beschlussRechtzeitig .gemeinde 2028 ⟨2028, 5, 2⟩ = some .offen := by decide +kernel

/-- **Frage:** Darf eine Kärntner Gemeinde Belege über den Kauf eines Grundstücks nach zehn Jahren wegwerfen?
**Antwort:** Nein. Belege über den Erwerb unbeweglicher Sachen sind dauernd aufzubewahren (§ 51 Abs 2 K-GHG). -/
theorem grundstuecksbeleg_nie (heute : AustrianLawLean.Grundlagen.Datum) :
    Abschluss.ausscheidbar .liegenschaftsbeleg .nein heute = .nein := rfl

/-! ## Aufsicht -/

/-- **Frage:** Sie beschweren sich anonym beim Land über die Amtsführung Ihrer Kärntner Gemeinde. Wird die Beschwerde weiter behandelt?
**Antwort:** Nein. Anonyme Aufsichtsbeschwerden werden nicht weiter behandelt (§ 104a Abs 2 Z 7 K-AGO). -/
theorem anonyme_beschwerde :
    AustrianLawLean.KtnAGO.Aufsicht.weiterBehandeln ⟨true, true, true, false, false, false, .nein, .ja, .ja⟩ ⟨2027, 3, 1⟩ =
      some .nein := by decide +kernel

/-- **Frage:** Sie beschweren sich schriftlich und mit Namen beim Amt der Kärntner Landesregierung über eine wesentliche Rechtsverletzung,
die keine Genehmigung braucht und zu der kein Gerichts- oder
Verwaltungsverfahren läuft oder gelaufen ist. Wird die Beschwerde weiter behandelt?
**Antwort:** Ja, wenn sie nicht offenbar mutwillig ist und das Land die Angelegenheit nicht schon auf eine
frühere Beschwerde von Ihnen hin erledigt hat (§ 104a Abs 2 K-AGO). -/
theorem beschwerde_mit_namen :
    AustrianLawLean.KtnAGO.Aufsicht.weiterBehandeln ⟨true, true, false, false, false, false, .nein, .ja, .nein⟩ ⟨2027, 3, 1⟩ =
      some .ja := by decide +kernel

/-- **Frage:** Ein Bescheid einer Kärntner Gemeinde wurde am 10. Jänner 2024 zugestellt, die Behörde war unzuständig. Kann die Aufsicht ihn im
Februar 2027 noch deshalb aufheben?
**Antwort:** Nein. Nach drei Jahren ab Zustellung geht das nicht mehr (§ 100 Abs 2 K-AGO). -/
theorem unzustaendig_nach_drei_jahren :
    AustrianLawLean.KtnAGO.Aufsicht.bescheidAufhebbar .zustaendigkeitOderZusammensetzung true .ja .ja ⟨2024, 1, 10⟩
      ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Der Gemeinderat einer Kärntner Gemeinde erledigt eine gesetzliche Aufgabe nicht. Kann das Land ihn deshalb sofort auflösen?
**Antwort:** Nein. Zuerst muss das Land die Ersatzvornahme versucht haben und sie muss erfolglos geblieben sein (§ 103 Abs 1 lit a
K-AGO). -/
theorem keine_sofortige_aufloesung :
    AustrianLawLean.KtnAGO.Aufsicht.aufloesungsgrund ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KtnGemeindehaushalt
