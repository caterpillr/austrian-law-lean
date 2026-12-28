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

/-- **Frage:** Sie sitzen im Gemeinderat einer Kärntner Gemeinde. Wie weit darf die Gemeinde ihr Konto 2027 höchstens überziehen?
    **Antwort:** Höchstens 50 Prozent der Abgaben des zweitvorangegangenen Jahres. Der Rahmen gilt nur für das laufende Jahr und muss neu
    festgesetzt werden. -/
theorem ueberziehung_2027 :
    Kasse.kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000000 ⟨2027, 1, 1⟩ = some true ∧
    Kasse.kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000001 ⟨2027, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** Ihre Kärntner Gemeinde will 2027 Geld aus den Rücklagen vorübergehend nehmen, um den Haushalt im Gleichgewicht zu halten. Ist
    das erlaubt, wenn der Gemeinderat es beschließt?
    **Antwort:** Ja. Ein solches inneres Darlehen ist auch für das finanzielle Gleichgewicht möglich. Die übrigen Bedingungen dafür müssen
    trotzdem erfüllt sein. -/
theorem inneres_darlehen_2027 :
    Kasse.innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2027, 3, 1⟩ = some true := by decide +kernel

/-! ## Budget -/

/-- **Frage:** Ihre Kärntner Gemeinde hat im Jänner 2027 noch kein Budget. Darf sie im Jänner für nicht terminlich gebundene Ausgaben ein
    Zehntel der Ausgaben aus dem Budget des Vorjahres ausgeben?
    **Antwort:** Nein. Im Monat ist höchstens ein Zwölftel erlaubt. Für Zahlungen mit festem Termin gilt diese Grenze nicht. -/
theorem provisorium_zehntel : Voranschlag.monatsZwoelftel .gemeinde 2027 1200 120 0 = some .nein := by decide +kernel

/-- **Frage:** Der Gemeinderat Ihrer Kärntner Gemeinde beschließt ein Nachtragsbudget, das am 2. Dezember 2027 in Kraft tritt. Ist das
    rechtzeitig?
    **Antwort:** Nein. Es muss spätestens am 1. Dezember des laufenden Jahres in Kraft treten. -/
theorem nachtrag_2_dezember : Voranschlag.nachtragRechtzeitig .gemeinde 2027 ⟨2027, 11, 20⟩ ⟨2027, 12, 2⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre Kärntner Gemeinde will ein Vorhaben um 120.000 Euro mit einem Darlehen bezahlen, die Abgaben betrugen vor zwei Jahren
    1.000.000 Euro. Muss das Land das Vorhaben genehmigen?
    **Antwort:** Ja. Ein einzelnes Vorhaben über zehn Prozent der Abgaben oder über 1.000.000 Euro braucht die Genehmigung der Landesregierung.
    Auch das Darlehen braucht sie in der Regel. -/
theorem vorhaben_genehmigung :
    Investition.genehmigungspflichtig .gemeinde 100000000 12000000 ⟨2027, 3, 1⟩ = some true := by decide +kernel

/-! ## Haftungen und Rechtsgeschäfte -/

/-- **Frage:** Ihre Kärntner Gemeinde will ohne Befristung für den Sportverein bürgen. Kann das Land das genehmigen?
    **Antwort:** Nein. Gemeinden dürfen nur befristet und mit bestimmtem Betrag haften. -/
theorem unbefristete_buergschaft (v : AustrianLawLean.KtnAGO.Genehmigung.Versagung) :
    AustrianLawLean.KtnAGO.Genehmigung.zuVersagen .haftung false true v ⟨2027, 3, 1⟩ = some .ja :=
  AustrianLawLean.KtnAGO.Genehmigung.haftung_unbefristet_versagt true v ⟨2027, 3, 1⟩ (by decide +kernel)

/-- **Frage:** Ihre Kärntner Gemeinde bekommt ein Förderdarlehen des Landes. Braucht sie dafür die Genehmigung der Landesregierung?
    **Antwort:** Nein. Darlehen von Bund, Land und deren Förderfonds sind davon ausgenommen. -/
theorem foerderdarlehen_ohne_genehmigung :
    AustrianLawLean.KtnAGO.Genehmigung.genehmigungNoetig (.darlehen false true false) ⟨2027, 3, 1⟩ = some false := by
  decide +kernel

/-! ## Unterlagen und Abschluss -/

/-- **Frage:** Der Rechnungsabschluss 2027 Ihrer Kärntner Gemeinde ist noch nicht beschlossen. Der 30. April 2028 ist ein Sonntag, der 1. Mai
    ein Feiertag. Ist ein Beschluss am 2. Mai rechtzeitig?
    **Antwort:** Offen. Beschlossen werden muss bis 30. April. Ob sich die Frist auf den nächsten Werktag verschiebt, sagt das Gesetz nicht. -/
theorem abschluss_2_mai_2028 : Abschluss.beschlussRechtzeitig .gemeinde 2028 ⟨2028, 5, 2⟩ = some .offen := by decide +kernel

/-- **Frage:** Darf Ihre Kärntner Gemeinde Belege über den Kauf eines Grundstücks nach zehn Jahren wegwerfen?
    **Antwort:** Nein. Belege über den Erwerb von Grundstücken müssen dauernd aufbewahrt werden. -/
theorem grundstuecksbeleg_nie (heute : AustrianLawLean.Grundlagen.Datum) :
    Abschluss.ausscheidbar .liegenschaftsbeleg .nein heute = .nein := rfl

/-! ## Aufsicht -/

/-- **Frage:** Sie beschweren sich anonym beim Land Kärnten über Ihre Gemeinde. Wird die Beschwerde weiter behandelt?
    **Antwort:** Nein. Anonyme Aufsichtsbeschwerden werden nicht weiter behandelt. -/
theorem anonyme_beschwerde :
    AustrianLawLean.KtnAGO.Aufsicht.weiterBehandeln ⟨true, true, true, false, false, false, .nein, .ja, .ja⟩ ⟨2027, 3, 1⟩ =
      some .nein := by decide +kernel

/-- **Frage:** Sie beschweren sich schriftlich und mit Namen bei der Kärntner Landesregierung über eine wesentliche Rechtsverletzung Ihrer
    Gemeinde. Dazu läuft und lief kein Gerichts- oder Verwaltungsverfahren. Wird die Beschwerde weiter behandelt?
    **Antwort:** Ja, wenn sie nicht offenbar mutwillig ist. Außerdem darf das Land die Sache noch nicht auf eine frühere Beschwerde von Ihnen
    erledigt haben, und sie darf keine Genehmigung brauchen. -/
theorem beschwerde_mit_namen :
    AustrianLawLean.KtnAGO.Aufsicht.weiterBehandeln ⟨true, true, false, false, false, false, .nein, .ja, .nein⟩ ⟨2027, 3, 1⟩ =
      some .ja := by decide +kernel

/-- **Frage:** Ein Bescheid Ihrer Kärntner Gemeinde wurde Ihnen am 10. Jänner 2024 zugestellt, die Behörde war unzuständig. Kann das Land ihn
    im Februar 2027 noch deshalb aufheben?
    **Antwort:** Nein. Nach drei Jahren ab Zustellung geht das nicht mehr. -/
theorem unzustaendig_nach_drei_jahren :
    AustrianLawLean.KtnAGO.Aufsicht.bescheidAufhebbar .zustaendigkeitOderZusammensetzung true .ja .ja ⟨2024, 1, 10⟩
      ⟨2027, 2, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Der Gemeinderat Ihrer Kärntner Gemeinde erledigt eine gesetzliche Aufgabe nicht. Kann das Land ihn deshalb sofort auflösen?
    **Antwort:** Nein. Zuerst muss das Land selbst für die Erledigung gesorgt haben, und das muss erfolglos geblieben sein. -/
theorem keine_sofortige_aufloesung :
    AustrianLawLean.KtnAGO.Aufsicht.aufloesungsgrund ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KtnGemeindehaushalt
